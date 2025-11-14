#INCLUDE "MNTA985.ch"
#INCLUDE "DBINFO.CH"
#include "Protheus.ch"
#include "hbutton.ch"
#INCLUDE "FOLDER.CH"

#DEFINE _nVERSAO 36

#DEFINE ANTERIOR 1
#DEFINE PROXIMO  2

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTA985  ³ Autor ³ Felipe N. Welter      ³ Data ³ 18/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Controle de Portaria                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabelas   ³ DA4 - Motoristas           ³ TPA - Etapas Genericas        ³±±
±±³          ³ SB1 - Des.Gen. do Produto  ³ TPE - Segundo Contador do Bem ³±±
±±³          ³ SC2 - Ordens de Producao   ³ TPQ - Opcoes Etapas da O.S.   ³±±
±±³          ³ SH4 - Ferramentas          ³ TQY - Status do Bem           ³±±
±±³          ³ ST0 - Especialidades       ³ TS0 - Taxas do Gestao de Doc. ³±±
±±³          ³ ST4 - Serv. de Manutencao  ³ TS2 - Documentos a pagar      ³±±
±±³          ³ ST9 - Bem                  ³ TTB - Sintomas                ³±±
±±³          ³ STD - Area de Manutencao   ³ TTC - Sintomas da O.S.        ³±±
±±³          ³ STE - Tipo de Manutencao   ³ TTI - Entrada/Saida de Veic.  ³±±
±±³          ³ STF - Manutencao           ³ TTK - Entrada/Saida de Visit. ³±±
±±³          ³ STI - Plano de Manutencao  ³ TTM - Veiculos do Grupo       ³±±
±±³          ³ STJ - O.S. de Manutencao   ³ TTS - Percursos da Rota do MNT³±±
±±³          ³ STL - Detalhes da O.S.     ³ TTT - Rotas do MNT            ³±±
±±³          ³ STQ - Etapas Executadas    ³                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA985()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guarda conteudo e declara variaveis padroes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)
Local nX

Private asMenu, asMenuVis, bKeyF5

Private cNextPrev  := ""
Private nPagAtu    := 1
Private nTotalPag  := 0
Private cVeiculo   := ""
Private cFilialV   := ""
Private cEmpVeic   := ""
Private nRegPerPag := 50
Private aPgsIniFim := {}
Private cRecTTIIni := ""
Private cRecTTIFim := ""

// Bloco de código para atualizar a variável cNextPrev
Private bAtuNextPrev := { || ;
						     If ( !oPanel1:lVisible,cNextPrev := STR0201 + cValToChar( nPagAtu ) + STR0202 + cValToChar( nTotalPag ),; // " Página " ## " de "
							 cNextPrev := "" ) }

// Bloco de código para esconder/exibir botões de next/prev
Private bAtuBtnNxPr  := { || If( !oPanel1:lVisible,Eval( { || oBtnNext:Show(),oBtnPrev:Show() } ),;
							 Eval( { || oBtnNext:Hide(),oBtnPrev:Hide() } ) )  }

aSM0Emp := NGArrayEmp( {||.T.} )
CursorWait()
For nX := 1 To Len(aSM0Emp)
	NGABRESX("SX6",aSM0Emp[nX,1])
	//Cria parametro SX6 compartilhado para empresa
	If !Empty(Alias())
		If !GetMV("MV_NGROTAS",.T.)
			RecLock("SX6",.T.)
			SX6->X6_FIL     := Space(Len(SX6->X6_FIL))
			SX6->X6_VAR     := "MV_NGROTAS"
			SX6->X6_TIPO    := "C"
			#IFDEF SPANISH
				SX6->X6_DSCSPA  := STR0161  //"Indica se utiliza rotas para realizar viagens a-"
				SX6->X6_DSCSPA1 := STR0162  //"traves do Controle de Portaria (1=Sim;2=Nao)."
				SX6->X6_DSCSPA2 := ""
				SX6->X6_CONTSPA := "1"
			#ELSE
				#IFDEF ENGLISH
					SX6->X6_DSCENG  := STR0161  //"Indica se utiliza rotas para realizar viagens a-"
					SX6->X6_DSCENG1 := STR0162  //"traves do Controle de Portaria (1=Sim;2=Nao)."
					SX6->X6_DSCENG2 := ""
					SX6->X6_CONTENG := "1"
				#ELSE
					SX6->X6_DESCRIC := STR0161  //"Indica se utiliza rotas para realizar viagens a-"
					SX6->X6_DESC1   := STR0162  //"traves do Controle de Portaria (1=Sim;2=Nao)."
					SX6->X6_DESC2   := ""
					SX6->X6_CONTEUD := "1"
				#ENDIF
			#ENDIF
			SX6->X6_PROPRI := "S"
			SX6->X6_PYME   := "N"
			SX6->(MsUnlock())
		EndIf
	EndIf
	If nX == Len(aSM0Emp)
		NGABRESX("SX6",SM0->M0_CODIGO)
	EndIf
Next nX

//Altera SX3
For nX := 1 To Len(aSM0Emp)
	NGABRESX("SX3",aSM0Emp[nX,1])
	If !Empty(Alias())
		dbSetOrder(02)
		If dbSeek("TTI_NOMMOT") .And. AllTrim(SX3->X3_RELACAO) != 'M985RELAC("TTI_NOMMOT")'
			RecLock("SX3",.F.)
			SX3->X3_RELACAO := 'M985RELAC("TTI_NOMMOT")'
			MsUnLock("SX3")
		EndIf
	EndIf
	If nX == Len(aSM0Emp)
		NGABRESX("SX3",SM0->M0_CODIGO)
	EndIf
Next nX
CursorArrow()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PE para alteracoes no dicionario e validacoes para incializacao       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("MNTA9851")
	If !ExecBlock("MNTA9851",.F.,.F.)
		NGRETURNPRM(aNGBEGINPRM)
		Return .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ DEFINICOES DE VARIAVEIS DE PARAMETROS (GLOBAIS)                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lMultEmp := If(GetNewPar("MV_NGMULEM","N")$"S/P",.T.,.F.) //Trabalha com Multiplas Empresas (TTM)
Private lMVROTAS := If(GetNewPar("MV_NGROTAS","1")=="1",.T.,.F.)  //Trabalha com utilizacao de Rotas
Private cMVEntIn := GetNewPar("MV_NGENTIN","")
Private nMVATUPORT := GetNewPar("MV_NGATUPT",5)*60
Private nMVVARSHES := GetNewPar("MV_NGVDMES",7)
Private INCLUI := .F.
Private ALTERA := .F.
Private lVIRADA:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes basicas para iniciar a rotina                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !M985VLDIN()
	NGRETURNPRM(aNGBEGINPRM)
	Return .F.
EndIf

bKeyF5 := {|| Processa({|lEnd|MNT985VEI(cDeEF,cAteEF,cTipList)},STR0001),; //"Aguarde... Atualizando Veículos"
					  MNT985SEL((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA),;
					  Processa({|lEnd|MNT985VIS()},STR0002)} //"Aguarde... Atualizando Visitantes"
SETKEY(VK_F5,bKeyF5)

asMenuVis := {{STR0003,"VldVisSai((cTRBVis)->PLACA,'')"},; //"Saída do Visitante"
				  {STR0004,"MNT985LUPA('TTK',(cTRBVis)->FILIAL+(cTRBVis)->PLACA+DTOS((cTRBVis)->DTENT)+(cTRBVis)->HRENT)"}} //"Visualizar Visitante"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Variaveis                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Variaveis genericas (Globais)
Private cPrograma := "MNTA985"

//--Variaveis para Filtro
Private cDeEF := M985LoadEF(1)
Private cAteEF := M985LoadEF(2)
Private cTipList := "1"
Private aGlbSave := {cDeEF,cAteEF,cTipList}

//--Variaveis para Pesquisa
Private cPesqEF := xFilial("ST9")
Private cBoxEF := ""

//Variaveis para montagem de tela
Private oDlg
Private oPanelF, oPanel1, oSplitter, oPanel11, oPnl11, oPnl12
Private oPnlBtn, oBtnEnt, oBtnSai, oBtnCns, oBtnLoc, oBtnHOS, oBtnFtr
Private oPanel2, oSplitter2
Private oPanel21, oPnlLgnd21, oPnlBtn21, oBtnOS, oBtnIOS, oBtnSin, oBtnLgOs, oBtnTrasOS
Private oPanel22, oPnlLgnd22, oPnlBtn22
Private oPnlBtnES, oBntESVis, oBntESInc, oBntESAlt, oBntESExc, oBntESOk, oBntESHis

Private oPanel3, oPnlBtn3
Private oBtnVisV, oBtnEntV, oBtnSaiV

Private aTITLES := {OemToAnsi(STR0005),OemToAnsi(STR0006)} //"Frota"###"Visitantes"
Private aPAGES  := {"HEADER 1","HEADER 2"}

Private oFont12  := TFont():New("Arial",,-12,,.F.,,,,.T.,.F.)
Private oFont12B := TFont():New("Arial",,-12,,.T.,,,,.T.,.F.)
Private oFont09  := TFont():New("Arial",,-09,,.F.,,,,.T.,.F.)
Private oFont10  := TFont():New("Arial",,-10,,.F.,,,,.T.,.F.)
Private oFont10B := TFont():New("Arial",,-10,,.T.,,,,.T.,.F.)
Private oFont14  := TFont():New("Arial",, 14,,.T.,,,,.F.,.F.)
Private oFont16  := TFont():New("Arial",, 16,,.T.,,,,.F.,.F.)

Private aSize := MsAdvSize()
Private nLeft := 0

Private cCADASTRO := Oemtoansi(STR0007) //"Controle de Portaria"
Private aUserBtn, aNgButton := {{"TK_REFRESH" ,{||M985RFRSH()},STR0008,STR0008}} //"Atualizar"###"Atualizar"
Private oMenu, oMenuVis
Private oTimer

//Variaveis de Controle
Private lENTRADA := .F. //Indica estado de Entrada de Veiculo (menos Visitantes)
Private lSAIDA := .F. //Indica estado de Saida de Veiculo (menos Visitantes)
Private lROTA := .T. //Indica possibilidade de informar ROTA na Entrada/Saida
Private lESCALA := .T. //Indica possibilidade de informar ESCALA na Entrada/Saida
Private lBTN := .T. //Habilita botoes da tela
//Private lTrasOS := .F. //Habilita botao de trazer O.S. Preventiva

//Variaveis para Arquivo Temporario
Private aDBFVei := {}, aDBFOS := {}, aDBFES := {}, aDBFVIS := {}
Private oListVei, oListOS, oListES, oListVis
Private oFolder

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PE destinado a inclusao de botoes extras no controle de portaria      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("MNTA9854")
	aUserBtn := aClone(ExecBlock("MNTA9854",.F.,.F., aTITLES))
EndIf

//Adiciona botoes de usuario na EnchoiceBar //MNTA9854
If Type("aUserBtn[1]") == "A" .And. Len(aUserBtn[1]) > 0
	For nX := 1 To Len(aUserBtn[1])
		aUserBtn[1,nX,1] := If(aSCan(GetResArray(''),{|x| aUserBtn[1,nX,1]+'.' $ x})==0,"RPMFUNC",aUserBtn[1,nX,1])
		aAdd(aNgButton,{aUserBtn[1,nX,1],aUserBtn[1,nX,2],aUserBtn[1,nX,3],aUserBtn[1,nX,3]})
	Next nX
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao das Tabelas Temporarias                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Alias: cTRBVei (Veiculos)
Aadd(aDBFVei,{"EMPRESA" ,"C", 02,0})											//02,0 //Empresa do veiculo
Aadd(aDBFVei,{"FILIAL"  ,"C", TAMSX3("T9_FILIAL")[1],TAMSX3("T9_FILIAL")[2]})   //02,0 //Filial do veiculo
Aadd(aDBFVei,{"CODBEM"  ,"C", TAMSX3("T9_CODBEM")[1],TAMSX3("T9_CODBEM")[2]})   //16,0 //Codigo do Veiculo
Aadd(aDBFVei,{"PLACA"   ,"C", TAMSX3("T9_PLACA")[1],TAMSX3("T9_PLACA")[2]})     //08,0 //Placa
Aadd(aDBFVei,{"LOCAL"   ,"C", MAX(TAMSX3("TTT_NMROTA")[1],15),0})				//40,0 //Local - Rota ou Filial
Aadd(aDBFVei,{"TIPMOV"  ,"C", TAMSX3("TTI_TIPMOV")[1],0})						//40,0 //Local - Rota ou Filial
Aadd(aDBFVei,{"EMPTTI"  ,"C", 02,0})											//02,0 //Empresa do veiculo
Aadd(aDBFVei,{"FILTTI"  ,"C", TAMSX3("TTI_FILIAL")[1],TAMSX3("TTI_FILIAL")[2]}) //02,0 //Filial do veiculo
Aadd(aDBFVei,{"STATUS"  ,"C", TAMSX3("T9_STATUS")[1],TAMSX3("T9_STATUS")[2]})   //02,0 //Status
Aadd(aDBFVei,{"DESTAT"  ,"C", TAMSX3("TQY_DESTAT")[1],TAMSX3("TQY_DESTAT")[2]}) //30,0 //Desc. Status
Aadd(aDBFVei,{"BLOQPT"  ,"C", TAMSX3("T4_BLOQPT")[1],TAMSX3("T4_BLOQPT")[2]})   //02,0 //Filial do veiculo

//Alias: cTRBOS (Ordens de Servico do Veiculo)
Aadd(aDBFOS,{"EMPRESA" ,"C", 02,0})												//02,0 //Empresa
Aadd(aDBFOS,{"FILIAL"  ,"C", TAMSX3("TJ_FILIAL")[1],TAMSX3("TJ_FILIAL")[2]})	//02,0 //Filial
Aadd(aDBFOS,{"CODBEM"  ,"C", TAMSX3("T9_CODBEM")[1],TAMSX3("T9_CODBEM")[2]})	//16,0 //Codigo do Veiculo
Aadd(aDBFOS,{"ORDEM"   ,"C", TAMSX3("TJ_ORDEM")[1],TAMSX3("TJ_ORDEM")[2]})		//06,0 //OS
Aadd(aDBFOS,{"CODAREA" ,"C", TAMSX3("TJ_CODAREA")[1],TAMSX3("TJ_CODAREA")[1]})	//06,0 //Codigo da Area de Manutencao
Aadd(aDBFOS,{"NOMAREA" ,"C", TAMSX3("TJ_NOMAREA")[1],TAMSX3("TJ_NOMAREA")[1]})	//20,0 //Codigo da Area de Manutencao
Aadd(aDBFOS,{"TIPO"    ,"C", 01,0}) //01,0 //Tipo do Servico da OS (P/C/O)
Aadd(aDBFOS,{"DESTIPO" ,"C", 10,0}) //10,0 //Descricao do Tipo do Servico da OS (Prev./Corr./Outros)
Aadd(aDBFOS,{"DTMPINI" ,"D", TAMSX3("TJ_DTORIGI")[1],TAMSX3("TJ_DTORIGI")[2]})	//08,0 //Data de Abertura da OS
Aadd(aDBFOS,{"HOMPINI"  ,"C", TAMSX3("TJ_HORACO1")[1],TAMSX3("TJ_HORACO1")[2]})	//05,0 //Hora de Abertura da OS
Aadd(aDBFOS,{"DTPREV"  ,"D", TAMSX3("TJ_DTMPINI")[1],TAMSX3("TJ_DTMPINI")[2]})	//08,0 //Data Prevista para Fim
Aadd(aDBFOS,{"HRPREV"  ,"C", TAMSX3("TJ_DTMPINI")[1],TAMSX3("TJ_DTMPINI")[2]})	//05,0 //Hora Prevista para Fim
Aadd(aDBFOS,{"SERVIC"  ,"C", TAMSX3("TJ_SERVICO")[1],TAMSX3("TJ_SERVICO")[1]})	//06,0 //Servico
Aadd(aDBFOS,{"OBSERV"  ,"C", 99,0}) //99,0 //Observacao
Aadd(aDBFOS,{"BLOQPT"  ,"C", 01,0}) //01,0 //Bloqueia Portaria?
If NGCADICBASE("TJ_EMPORIG","A","STJ",.F.)
	Aadd(aDBFOS,{"EMPORI" ,"C", 02,0})														  //02,0 //Empresa
	Aadd(aDBFOS,{"FILORI"  ,"C", TAMSX3("TJ_FILIAL")[1],TAMSX3("TJ_FILIAL")[2]}) //02,0 //Filial
	Aadd(aDBFOS,{"OSORIG"  ,"C", TAMSX3("TJ_ORDEM")[1],TAMSX3("TJ_ORDEM")[2]}) //06,0 //O.S.
EndIf

//Alias: cTRBES (Entradas e Saidas do Veiculo)
Aadd(aDBFES,{"EMPTTI"  ,"C", 02,0}) //02,0 //Empresa da Entrada/Saida
Aadd(aDBFES,{"FILTTI"  ,"C", TAMSX3("TTI_FILVEI")[1],TAMSX3("TTI_FILVEI")[2]}) //Filial da Entrada da Entrada/Saida
Aadd(aDBFES,{"EMPST9"  ,"C", 02,0})	//02,0 //Empresa do Veiculo
Aadd(aDBFES,{"FILST9"  ,"C", TAMSX3("TTI_FILVEI")[1],TAMSX3("TTI_FILVEI")[2]}) //02,0 //Filial do Veiculo
Aadd(aDBFES,{"CODVEI"  ,"C", TAMSX3("TTI_CODVEI")[1],TAMSX3("TTI_CODVEI")[2]}) //16,0 //Codigo do Veiculo
Aadd(aDBFES,{"DTMOV"   ,"D", TAMSX3("TTI_DTENT")[1],TAMSX3("TTI_DTENT")[2]}) //08,0 //Data
Aadd(aDBFES,{"HRMOV"   ,"C", TAMSX3("TTI_HRENT")[1],TAMSX3("TTI_HRENT")[2]}) //05,0 //Hora
Aadd(aDBFES,{"TIPO"    ,"C", TAMSX3("TTI_TIPMOV")[1],TAMSX3("TTI_TIPMOV")[2]}) //01,0 //Tipo de Movimento (Entrada/Saida)
Aadd(aDBFES,{"MOTORI"  ,"C", TAMSX3("TTI_MOTENT")[1],TAMSX3("TTI_MOTENT")[2]}) //06,0 //Motorista
Aadd(aDBFES,{"NOME"    ,"C", TAMSX3("TTI_NOMMOT")[1],TAMSX3("TTI_NOMMOT")[2]}) //40,0 //Nome do Motorista
Aadd(aDBFES,{"POS1"    ,"N", TAMSX3("TTI_POS1EN")[1],TAMSX3("TTI_POS1EN")[2]}) //09,0 //Posicao do Contador 1
Aadd(aDBFES,{"POS2"    ,"N", TAMSX3("TTI_POS2EN")[1],TAMSX3("TTI_POS2EN")[2]}) //09,0 //Posicao do Contador 2
Aadd(aDBFES,{"OBS"     ,"C", TAMSX3("TTI_OBSENT")[1],TAMSX3("TTI_OBSENT")[2],}) //80,0 //Observacoes
Aadd(aDBFES,{"DESTINO" ,"C", 46,0}) //Rota/Filial
Aadd(aDBFES,{"ORD"     ,"N", 05,0}) //Ordem (Tela)
Aadd(aDBFES,{"RECNUM"  ,"N", 09,0}) //R_E_C_N_O_

//Alias: cTRBVis (Visitantes)
Aadd(aDBFVis,{"FILIAL"  ,"C", If(FindFunction("FWSizeFilial"),FwSizeFilial(),02),0}) //Filial
Aadd(aDBFVis,{"PLACA"   ,"C", 08,0}) //Placa do Veiculo
Aadd(aDBFVis,{"DTENT"   ,"D", 08,0}) //Data de Entrada
Aadd(aDBFVis,{"HRENT"   ,"C", 05,0}) //Hora de Entrada
Aadd(aDBFVis,{"NOMMOT"  ,"C", 40,0}) //Nome do Motorista
Aadd(aDBFVis,{"DOCMOT"  ,"C", 40,0}) //Nome do Motorista
Aadd(aDBFVis,{"VEICUL"  ,"C", 40,0}) //Veiculo
Aadd(aDBFVis,{"DESCOR"  ,"C", 30,0}) //Cor do Veiculo
Aadd(aDBFVis,{"BITMAP"  ,"C", 08,0}) //Foto do Visitante

If ExistBlock("MNTA985C") //Executa ponto de entrada para criar campos na TRB da rotina de portaria.
	ExecBlock("MNTA985C",.F.,.F.,{@aDBFVei,@aDBFOS,@aDBFES})
EndIf

//Alias: cTRBVei (Veiculos)
cArqTrabVei := CriaTrab(aDBFVei)
cTRBVei := GetNextAlias()
dbUseArea(.T.,,cArqTrabVei,(cTRBVei),.F.)
cIndVeiA := Left(cArqTrabVei,7)+"A"
cIndVeiB := Left(cArqTrabVei,7)+"B"
cIndVeiC := Left(cArqTrabVei,7)+"C"
cIndVeiD := Left(cArqTrabVei,7)+"D"
IndRegua(cTRBVei,cIndVeiA,"FILIAL+CODBEM",,,STR0009) //"Selecionando Registros..."
IndRegua(cTRBVei,cIndVeiB,"CODBEM",,,STR0009) //"Selecionando Registros..."
IndRegua(cTRBVei,cIndVeiC,"EMPRESA+FILIAL+CODBEM",,,STR0009) //"Selecionando Registros..."
IndRegua(cTRBVei,cIndVeiD,"PLACA",,,STR0009) //"Selecionando Registros..."
dbClearIndex()
dbSetIndex(cIndVeiA + OrdBagExt())
dbSetIndex(cIndVeiB + OrdBagExt())
dbSetIndex(cIndVeiC + OrdBagExt())
dbSetIndex(cIndVeiD + OrdBagExt())

//Alias: cTRBOS (Ordens de Servico do Veiculo)
cArqTrabOS := CriaTrab(aDBFOS)
cTRBOS := GetNextAlias()
dbUseArea(.T.,,cArqTrabOS,(cTRBOS),.F.)
cIndOSA := Left(cArqTrabOS,7)+"A"
cIndOSB := Left(cArqTrabOS,7)+"B"
IndRegua(cTRBOS,cIndOSA,"EMPRESA+FILIAL+ORDEM",,,STR0009) //"Selecionando Registros..."
IndRegua(cTRBOS,cIndOSB,"BLOQPT",,,STR0009) //"Selecionando Registros..."
dbClearIndex()
dbSetIndex(cIndOSA + OrdBagExt())
dbSetIndex(cIndOSB + OrdBagExt())

//Alias: cTRBES (Entradas e Saidas do Veiculo)
cArqTrabES := CriaTrab(aDBFES)
cTRBES := GetNextAlias()
dbUseArea(.T.,,cArqTrabES,(cTRBES),.F.)
cIndESA := Left(cArqTrabES,7)+"A"
cIndESB := Left(cArqTrabES,7)+"B"
IndRegua(cTRBES,cIndESA,"FILTTI+CODVEI+DTOS(DTMOV)+HRMOV",,,STR0009) //"Selecionando Registros..."
IndRegua(cTRBES,cIndESB,"ORD",,,STR0009) //"Selecionando Registros..."
dbClearIndex()
dbSetIndex(cIndESA + OrdBagExt())
dbSetIndex(cIndESB + OrdBagExt())

//Alias: cTRBVis (Visitantes)
cArqTrabVis := CriaTrab(aDBFVis)
cTRBVis := GetNextAlias()
dbUseArea(.T.,,cArqTrabVis,(cTRBVis),.F.)
cIndVis1 := Left(cArqTrabVis,7)+"A"
cIndVis2 := Left(cArqTrabVis,7)+"B"
IndRegua(cTRBVis,cIndVis1,"FILIAL+PLACA+DTOS(DTENT)",,,STR0009) //"Selecionando Registros..."
IndRegua(cTRBVis,cIndVis2,"FILIAL+DOCMOT",,,STR0009) //"Selecionando Registros..."
dbClearIndex()
dbSetIndex(cIndVis1 + OrdBagExt())
dbSetIndex(cIndVis2 + OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao de Array (como se fosse TRB) para armaz. ultima/corrente viagem ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTRAVEL := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem visual do Folder 01 - oFolder:aDIALOGS[1]   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
     oSplitter oPnlBtn21
ÚÄÄÄÄÄÄÄÄÄÄÄÄ³Ä³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³±           ³±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±³Ä> oPnlLgnd21
³±           ³±                                                    ³
³±    o      ³±                                              o     ³
³±    P      ³±                                              P     ³
³±    a      :±     oPanel21                                 a     ³
³±    n      ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ..Ä..ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄnÄÄÄÄÄ³Ä oSplitter2
³±    e      :±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±e±±±±±³Ä> oPnlLgnd22
³±    l      ³±                                              l     ³
³±    1      ³±                                              2     ³
³±           ³±                                                    ³
³±           ³±     oPanel22                                       ³
À³ÄÄÄÄÄÄÄÄÄÄÄÁ³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 ³oPnlBtn     ³oPnlBtn22
*/

If !(Alltrim(GetTheme()) == "FLAT") .And. !SetMdiChild() .And. "10" $ cVersao
	aSize[7] -= 50
	aSize[6] -= 30
ElseIf SetMdiChild()
	aSize[5] -= 03
EndIf

Define MsDialog oDlg From aSize[7],nLeft to aSize[6],aSize[5] Title cCADASTRO Pixel

oDlg:lEscClose := .F.

oFOLDER := TFOLDER():New(11,0,aTITLES,aPAGES,oDlg,,,,.T.,,(aSize[3]),(aSize[4]),)
oFOLDER:aDIALOGS[1]:oFONT := oDLG:oFONT
oFOLDER:aDIALOGS[2]:oFONT := oDLG:oFONT
oFOLDER:Align := CONTROL_ALIGN_ALLCLIENT

oSplitter := tSplitter():New( 0,0,oFOLDER:aDIALOGS[1],100,100,0 )
	oSplitter:Align := CONTROL_ALIGN_ALLCLIENT

oPanel1 := TPanel():New(01,01,,oSplitter,,,,,,2,2,.F.,.T.)
	oPanel1:Align := CONTROL_ALIGN_LEFT

	oPanel11 := TPanel():New(01,01,,oPanel1,,,,,,2,2,.F.,.T.)
		oPanel11:Align := CONTROL_ALIGN_ALLCLIENT

		//Painel de Filtro
		oPnl11:=TPanel():New(00,00,,oPanel11,,,,,RGB(67,70,87),16,46,.F.,.F.)
			oPnl11:Align := CONTROL_ALIGN_TOP
			oPnl11:Hide()

			oPnl111:=TPanel():New(00,00,,oPnl11,,,,,RGB(67,70,87),2,2,.F.,.F.)
				oPnl111:Align := CONTROL_ALIGN_ALLCLIENT

			oPnl112:=TPanel():New(00,00,,oPnl11,,,,,RGB(67,70,87),34,16,.F.,.F.)
				oPnl112:Align := CONTROL_ALIGN_RIGHT

		//Painel de Pesquisa
		oPnl12:=TPanel():New(00,00,,oPanel11,,,,,RGB(67,70,87),16,46,.F.,.F.)
			oPnl12:Align := CONTROL_ALIGN_TOP
		  	oPnl12:Hide()

			oPnl121:=TPanel():New(00,00,,oPnl12,,,,,RGB(67,70,87),2,2,.F.,.F.)
				oPnl121:Align := CONTROL_ALIGN_ALLCLIENT

			oPnl122:=TPanel():New(00,00,,oPnl12,,,,,RGB(67,70,87),34,16,.F.,.F.)
				oPnl122:Align := CONTROL_ALIGN_RIGHT

	oPnlBtn:=TPanel():New(00,00,,oPanel1,,,,,RGB(67,70,87),12,12,.F.,.F.)
		oPnlBtn:Align := CONTROL_ALIGN_LEFT

		oBtnEnt  := TBtnBmp():NewBar("ng_ico_entrada","ng_ico_entrada",,,,{||lENTRADA:=.T.,M985Pesq(0)},,oPnlBtn,,{||lBTN},"",,,,,"")
		oBtnEnt:cToolTip := STR0010 //"Entrada"
		oBtnEnt:Align  := CONTROL_ALIGN_TOP

		oBtnSai  := TBtnBmp():NewBar("ng_ico_saida","ng_ico_saida",,,,{||lSAIDA:=.T.,M985Pesq(0)},,oPnlBtn,,{||lBTN},"",,,,,"")
		oBtnSai:cToolTip := STR0011 //"Saída"
		oBtnSai:Align  := CONTROL_ALIGN_TOP

		oBtnCns  := TBtnBmp():NewBar("ng_os_troca","ng_os_troca",,,,{||lENTRADA:=.T.,lSAIDA:=.T.,M985Pesq(0)},,oPnlBtn,,{||lBTN},"",,,,,"")
		oBtnCns:cToolTip := "Movimentações E/S"
		oBtnCns:Align  := CONTROL_ALIGN_TOP

		oBtnLoc  := TBtnBmp():NewBar("ng_ico_localizar","ng_ico_localizar",,,,{|| M985Pesq(0)},,oPnlBtn,,{||lBTN},"",,,,,"")
		oBtnLoc:cToolTip := STR0012 //"Localizar Veículo"
		oBtnLoc:Align  := CONTROL_ALIGN_TOP
		oBtnLoc:brClicked := {||MNT985FIND()}

		oBtnHOS  := TBtnBmp():NewBar("ng_ico_historico","ng_ico_historico",,,,{|| MNT985HOS((cTRBVei)->FILIAL,(cTRBVei)->CODBEM) },,oPnlBtn,,{||lBTN},"",,,,,"")
		oBtnHOS:cToolTip := STR0013 //"Histórico de O.S."
		oBtnHOS:Align  := CONTROL_ALIGN_TOP

		oBtnFtr  := TBtnBmp():NewBar("ng_ico_filtro1","ng_ico_filtro1",,,,{|| M985Filtro(0)},,oPnlBtn,,{||lBTN},"",,,,,"")
		oBtnFtr:cToolTip := STR0014 //"Filtrar Veículos"
		oBtnFtr:Align  := CONTROL_ALIGN_TOP

		//Adiciona botoes de usuario no painel //MNTA9854
		If Type("aUserBtn[2]") == "A" .And. Len(aUserBtn[2]) > 0
			For nX := 1 To Len(aUserBtn[2])
				cVar := "oUsrBtn2"+StrZero(nX,2)
				aUserBtn[2,nX,1] := If(aSCan(GetResArray(''),{|x| aUserBtn[2,nX,1]+'.' $ x})==0,"RPMFUNC",aUserBtn[2,nX,1])
				&(cVar) := TBtnBmp():NewBar(aUserBtn[2,nX,1],,,,,aUserBtn[2,nX,2],,oPnlBtn,,{||lBTN},"",,,,,"")
				&(cVar):cToolTip := aUserBtn[2,nX,3]
				&(cVar):Align  := CONTROL_ALIGN_TOP
			Next nX
		EndIf

		oBtnOpt := TBtnBmp():NewBar("ng_ico_ferramentas_01","ng_ico_ferramentas_01",,,,;
					{||MNTA985CFG()},,oPnlBtn,,{||lBTN},"",,,,,"")
		oBtnOpt:cToolTip := STR0163  //"Configurações"
		oBtnOpt:Align  := CONTROL_ALIGN_BOTTOM

oPanel2 := TPanel():New(01,01,,oSplitter,,,,,,5,5,.F.,.T.)
	oPanel2:Align := CONTROL_ALIGN_RIGHT

oSplitter2 := tSplitter():New( 0,0,oPanel2,100,100,1 )
oSplitter2:Align := CONTROL_ALIGN_ALLCLIENT

	oPanel21 := TPanel():New(01,01,,oSplitter2,,,,,,10,10,.F.,.T.)
	oPanel21:Align := CONTROL_ALIGN_TOP

			oPnlLgnd21:=TPanel():New(00,00,,oPanel21,,,,,RGB(67,70,87),16,16,.F.,.F.)
			oPnlLgnd21:Align := CONTROL_ALIGN_TOP

			oPnlBtn21:=TPanel():New(00,00,,oPanel21,,,,,RGB(67,70,87),12,12,.F.,.F.)
			oPnlBtn21:Align := CONTROL_ALIGN_LEFT

				oBtnOS  := TBtnBmp():NewBar("ng_ico_iosco","ng_ico_iosco",,,,;
				{||NGPrepTBL({{"ST9"},{"TPE"}},(cTRBVei)->EMPRESA), MNT985IOS(), NGPrepTBL({{"ST9"},{"TPE"}},cEmpAnt)},,oPnlBtn21,,{||lBTN},"",,,,,"")
				oBtnOS:cToolTip := STR0015 //"Abrir O.S. Corretiva"
				oBtnOS:Align  := CONTROL_ALIGN_TOP

				oBtnIOS  := TBtnBmp():NewBar("ng_ico_imp","ng_ico_imp",,,,{||MNT985IMP((cTRBOS)->ORDEM,(cTRBOS)->EMPRESA,(cTRBOS)->FILIAL)},,oPnlBtn21,,{||lBTN},"",,,,,"")
				oBtnIOS:cToolTip := STR0016 //"Imprimir O.S."
				oBtnIOS:Align  := CONTROL_ALIGN_TOP

				oBtnLgOs  := TBtnBmp():NewBar("ng_ico_lgndos","ng_ico_lgndos",,,,{|| M985LEG()},,oPnlBtn21,,{||lBTN},"",,,,,"")
				oBtnLgOs:cToolTip := STR0017 //"Legenda"
				oBtnLgOs:Align  := CONTROL_ALIGN_TOP

				If GetNewPar("MV_NGMULEM","N") == "S"  //lMultEmp
					oBtnTrasOS  := TBtnBmp():NewBar("ng_os_transf","ng_os_transf",,,,{|| M985TRASOS((cTRBOS)->ORDEM,(cTRBOS)->FILIAL,(cTRBOS)->EMPRESA)},,oPnlBtn21,,{||lBTN},"",,,,,"")
					oBtnTrasOS:cToolTip := STR0018 //"Trazer O.S. Preventiva"
					oBtnTrasOS:Align  := CONTROL_ALIGN_TOP
				EndIf

				//Adiciona botoes de usuario no painel //MNTA9854
				If Type("aUserBtn[3]") == "A" .And. Len(aUserBtn[3]) > 0
					For nX := 1 To Len(aUserBtn[3])
						cVar := "oUsrBtn3"+StrZero(nX,2)
						aUserBtn[3,nX,1] := If(aSCan(GetResArray(''),{|x| aUserBtn[3,nX,1]+'.' $ x})==0,"RPMFUNC",aUserBtn[3,nX,1])
						&(cVar) := TBtnBmp():NewBar(aUserBtn[3,nX,1],,,,,aUserBtn[3,nX,2],,oPnlBtn21,,{||lBTN},"",,,,,"")
						&(cVar):cToolTip := aUserBtn[3,nX,3]
						&(cVar):Align  := CONTROL_ALIGN_TOP
					Next nX
				EndIf

	oPanel22 := TPanel():New(01,01,,oSplitter2,,,,,,10,10,.F.,.T.)
		oPanel22:Align := CONTROL_ALIGN_TOP

			oPnlLgnd22:=TPanel():New(00,00,,oPanel22,,,,,RGB(67,70,87),16,16,.F.,.F.)
			oPnlLgnd22:Align := CONTROL_ALIGN_TOP

			oPnlBtn22:=TPanel():New(00,00,,oPanel22,,,,,RGB(67,70,87),12,12,.F.,.F.)
			oPnlBtn22:Align := CONTROL_ALIGN_LEFT

			oPnlBtnES:=TPanel():New(00,00,,oPanel22,,,,,RGB(67,70,87),12,12,.F.,.F.)
			oPnlBtnES:Align := CONTROL_ALIGN_LEFT
			oPnlBtnES:Hide()

				oBntESVis  := TBtnBmp():NewBar("ng_ico_visual","ng_ico_visual",,,,{|| MNTA985MOV(2)},,oPnlBtnES,,{||lBTN},"",,,,,"")
				oBntESVis:cToolTip := "Visualizar"
				oBntESVis:Align  := CONTROL_ALIGN_TOP

				oBntESInc  := TBtnBmp():NewBar("ng_ico_incluir","ng_ico_inclui",,,,{|| MNTA985MOV( 3 ),fCountTTI( ( cTRBVei )->CODBEM,nPagAtu ),fAtuTRBVeic( ( cTRBVei )->CODBEM ) },,oPnlBtnES,,{||lBTN},"",,,,,"")
				oBntESInc:cToolTip := "Incluir"
				oBntESInc:Align  := CONTROL_ALIGN_TOP

				oBntESAlt  := TBtnBmp():NewBar("bpm_ico_editar","bpm_ico_editar",,,,{|| MNTA985MOV( 4 ),fCountTTI( ( cTRBVei )->CODBEM,nPagAtu ),fAtuTRBVeic( ( cTRBVei )->CODBEM ) },,oPnlBtnES,,{||lBTN},"",,,,,"")
				oBntESAlt:cToolTip := "Alterar"
				oBntESAlt:Align  := CONTROL_ALIGN_TOP

				oBntESExc  := TBtnBmp():NewBar("ng_ico_excluir","ng_ico_excluir",,,,{|| MNTA985MOV( 5 ),fCountTTI( ( cTRBVei )->CODBEM,nPagAtu ),fAtuTRBVeic( ( cTRBVei )->CODBEM ) },,oPnlBtnES,,{||lBTN},"",,,,,"")
				oBntESExc:cToolTip := "Excluir"
				oBntESExc:Align  := CONTROL_ALIGN_TOP

				oBntESHis  := TBtnBmp():NewBar("ng_ico_histes","ng_ico_histes",,,,{|| MNTA985MOV( 6 ),fCountTTI( ( cTRBVei )->CODBEM,nPagAtu ),fAtuTRBVeic( ( cTRBVei )->CODBEM ) },,oPnlBtnES,,{||lBTN},"",,,,,"")
				oBntESHis:cToolTip := "Inclusão Histórico Retroativo"
				oBntESHis:Align  := CONTROL_ALIGN_TOP

				oBntESOk  := TBtnBmp():NewBar("ng_ico_final","ng_ico_final",,,,;
								{|| MNTA985CNS(2),MNT985SEL((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA) },,oPnlBtnES,,{||lBTN},"",,,,,"" )

				oBntESOk:cToolTip := "Portaria"
				oBntESOk:Align  := CONTROL_ALIGN_TOP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PAINEL PARA FILTRO  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLenPict := If(FindFunction("FWSizeFilial"),FwSizeFilial(),Len(xFilial("ST9")))
@ 03,05 SAY If(lMultEmp,STR0019,STR0020) Pixel Of oPnl111 FONT oFont10B Color CLR_WHITE //"De Empresa/Filial"###"De Filial"
@ 10,05 MsGet oDeEF Var cDeEF Picture "@S"+cValToChar(If(lMultEmp,2,0)+nLenPict)+"!" Size 30,08 Pixel Of oPnl111 F3 "EMPMUL" HASBUTTON Valid M985VldEF(cDeEF,cAteEF)
@ 23,05 SAY If(lMultEmp,STR0021,STR0022) Pixel Of oPnl111 FONT oFont10B Color CLR_WHITE //"Até Empresa/Filial"###"Até Filial"
@ 30,05 MsGet oAteEF Var cAteEF Picture "@S"+cValToChar(If(lMultEmp,2,0)+nLenPict)+"!" Size 30,08 Pixel Of oPnl111 F3 "EMPMUL" HASBUTTON Valid M985VldEF(cDeEF,cAteEF)

aTipList := {STR0063,STR0064,STR0065} //'1=Todos'##'2=Em Viagem'##'3=Em Filial'
@ 13,60 Say STR0023 Pixel Of oPnl111 FONT oFont10B Color CLR_WHITE //"Listar"
oComboTip:= tComboBox():New(20,60,{|u|if(PCount()>0,cTipList:=u,cTipList)},aTipList,50,20,oPnl111,,{||.T.},,,,.T.,,,,{||(.T.)},,,,,'cTipList')

oButtonF1 := tButton():New(10,03,STR0024,oPnl112,{||M985Filtro(1)},26,11,,,,.T.)  //"OK"
oButtonF2 := tButton():New(26,03,STR0025,oPnl112,{||M985Filtro(2)},26,11,,,,.T.)  //"Cancelar"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PAINEL PARA PESQUISA   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nODlgWid := 0

aCombo := {STR0026,STR0027} //"Codigo"###"Placa"
cCombo := aCombo[1]
@ 01,05  SAY STR0028 Of oPnl121 Pixel Font oFont10B Color CLR_WHITE //"Localizar por:"
oCombo:= tComboBox():New(08,05,{|u|if(PCount()>0,cCombo:=u,cCombo)},aCombo,55,20,oPnl121,,{||.T.},,,,.T.,,,,{||.T.},,,,,'cCombo')
oCombo:bLostFocus := { ||cBoxEF :=  If(cCombo == aCombo[1],(cTRBVei)->CODBEM,(cTRBVei)->PLACA)}

If (!lMultEmp .And. NGSX2MODO("ST9") == "E")
	@ 22,05 SAY STR0029 Of oPnl121 Pixel Font oFont10 Color CLR_WHITE //"Filial:"
	@ 29,05 MsGet oPesqEF Var cPesqEF Picture "@!" Size 33,08 Pixel Of oPnl121 F3 "EMPMUL" HASBUTTON WHEN (cCombo == aCombo[1])
	nODlgWid := 30
EndIf

cBoxEF := Replicate(" ",TAMSX3("T9_CODBEM")[1])
@ 22,09+nODlgWid SAY cCombo+":" Of oPnl121 Pixel Font oFont10 Color CLR_WHITE
@ 29,09+nODlgWid MsGet oBoxEF Var cBoxEF Picture "@!" Size 55,08 Pixel Of oPnl121

oButtonL1 := tButton():New(10,03,STR0024,oPnl122,{||M985Pesq(1)},26,11,,,,.T.)  //"OK"
oButtonL2 := tButton():New(26,03,STR0025,oPnl122,{||M985Pesq(2)},26,11,,,,.T.)  //"Cancelar"

//---------------------
// LISTBOX - VEICULOS
//---------------------
DbSelectArea((cTRBVei))
DbGoTop()
If ExistBlock("MNTA9859") // Executa o ponto de entrada, que é utilizado para adicionar novos campos na tela de Veículos.
	ExecBlock("MNTA9859",.F.,.F.,{@aDBFVei,@oPanel11, @oFolder})
Else
	If lMultEmp
		@ 0,0 Listbox oListVei Fields ((cTRBVei)->EMPRESA+If(NGSX2MODO("ST9")=="E","/"+(cTRBVei)->FILIAL,"")) ,;
									(cTRBVei)->CODBEM		,;
		                     (cTRBVei)->LOCAL               ,;
		                     ((cTRBVei)->STATUS+If(Empty((cTRBVei)->DESTAT)," "," - "+(cTRBVei)->DESTAT));
		                     FieldSizes 40,56,65,102         ;
		                     Size 140,290 Pixel Of oPanel11  ;
		                     HEADERS STR0030+If(NGSX2MODO("ST9")=="E",STR0031,"") ,; //"Empresa"###"/Filial"
		                             STR0032                ,; //"Veículos"
		                             STR0033                ,; //"Local"
		                             STR0034                   //"Status"


	Else
			@ 0,0 Listbox oListVei Fields (cTRBVei)->CODBEM ,;
		                     (cTRBVei)->LOCAL               ,;
		                     ((cTRBVei)->STATUS+If(Empty((cTRBVei)->DESTAT)," "," - "+(cTRBVei)->DESTAT));
		                     FieldSizes 56,65,102            ;
		                     Size 140,290 Pixel Of oPanel11  ;
		                     HEADERS STR0032                ,; //"Veículos"
		                             STR0033                ,; //"Local"
		                             STR0034                   //"Status"
	EndIf
EndIf

oListVei:Align := CONTROL_ALIGN_ALLCLIENT
oListVei:bChange := { || MNT985SEL((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA,;
								 cPesqEF:=If(lMultEmp,cPesqEF,(cTRBVei)->FILIAL),cBoxEF:=If(cCombo==aCombo[1],(cTRBVei)->CODBEM,(cTRBVei)->PLACA)), oListOS:SetFocus()}

//----------------
// LISTBOX - O.S.
//----------------
oOS1 := LoadBitmap(GetResources(),'br_verde')
oOS2 := LoadBitmap(GetResources(),'br_amarelo')
oOS3 := LoadBitmap(GetResources(),'br_vermelho')

DbSelectArea((cTRBOS))
DbGoTop()
If ExistBlock("MNTA985A") // Executa o ponto de entrada, que é utilizado para adicionar novos campos na tela de Ordens de Serviço.
	ExecBlock("MNTA985A",.F.,.F.,{@aDBFOS,@oPanel21,@oFolder})
Else
	@ 004,010 Say STR0035 Pixel Of oPnlLgnd21 FONT oFont12B Color CLR_WHITE //"Ordens de Serviço"
	If lMultEmp
		@ 0,0 Listbox oListOS Fields If(DTOS(dDataBase)+Time() < DTOS((cTRBOS)->DTMPINI)+(cTRBOS)->HOMPINI,oOS1,;
										    If(DTOS(dDataBase)+Time() < DTOS((cTRBOS)->DTPREV)+(cTRBOS)->HRPREV,oOS2,oOS3)) ,;
								(cTRBOS)->EMPRESA+"/"+(cTRBOS)->FILIAL,;
								(cTRBOS)->ORDEM  	 ,;
	                     (cTRBOS)->NOMAREA           ,;
	                     (cTRBOS)->DESTIPO           ,;
	                     (cTRBOS)->DTMPINI           ,;
	                     (cTRBOS)->HOMPINI           ,;
	                     (cTRBOS)->DTPREV            ,;
	                     (cTRBOS)->HRPREV            ,;
	                     (cTRBOS)->SERVIC            ,;
	                     (cTRBOS)->OBSERV             ;
	                     FieldSizes 05,20,25,75,45,40,40,40,40,30,110  ;
	                     Size 470,125 Pixel Of oPanel21;
	                     HEADERS ""                  ,;
	                             STR0036             ,; //"Abert."
	                             STR0037             ,; //"O.S."
	                             STR0038             ,; //"Área"
	                             STR0039             ,; //"Tipo"
	                             STR0040             ,; //"Dt. Prev. Inicio"
	                             STR0041             ,; //"Hr. Prev. Inicio"
	                             STR0042             ,; //"Previsão Saída"
	                             STR0043             ,; //"Hora Prevista"
	                             STR0044             ,; //"Serviço"
	                             STR0045                //"Observação"
	Else
		@ 0,0 Listbox oListOS Fields If(DTOS(dDataBase)+Time() < DTOS((cTRBOS)->DTMPINI)+(cTRBOS)->HOMPINI,oOS1,;
										    If(DTOS(dDataBase)+Time() < DTOS((cTRBOS)->DTPREV)+(cTRBOS)->HRPREV,oOS2,oOS3)) ,;
						 (cTRBOS)->ORDEM		  	 ,;
	                     (cTRBOS)->NOMAREA           ,;
	                     (cTRBOS)->DESTIPO           ,;
	                     (cTRBOS)->DTMPINI           ,;
	                     (cTRBOS)->HOMPINI           ,;
	                     (cTRBOS)->DTPREV            ,;
	                     (cTRBOS)->HRPREV            ,;
	                     (cTRBOS)->SERVIC            ,;
	                     (cTRBOS)->OBSERV             ;
	                     FieldSizes 05,25,75,45,40,40,40,40,30,110  ;
	                     Size 450,125 Pixel Of oPanel21;
	                     HEADERS ""					 ,;
	                             STR0037             ,; //"O.S."
	                             STR0038             ,; //"Área"
	                             STR0039             ,; //"Tipo"
	                             STR0040             ,; //"Dt. Prev. Inicio"
	                             STR0041             ,; //"Hr. Prev. Inicio"
	                             STR0046             ,; //"Previsão. Saída"
	                             STR0043             ,; //"Hora Prevista"
	                             STR0044             ,; //"Serviço"
	                             STR0045                //"Observação"
	EndIf
EndIf

oListOS:Align := CONTROL_ALIGN_ALLCLIENT
//oListOS:bChange := {|| lTrasOS := ((cTRBOS)->TIPO == "P")}

//---------------
// LISTBOX - E/S
//---------------
If ExistBlock("MNTA985B") // Executa o ponto de entrada, que é utilizado para adicionar novos campos na tela de Entrada e Saída de Veículos.
	ExecBlock("MNTA985B",.F.,.F.,{@aDBFES,@oPanel22})
Else

	@ 004,010 Say STR0047 + cNextPrev Pixel Of oPnlLgnd22 FONT oFont12B Color CLR_WHITE //"Entradas e Saídas"

	// Botão 'Próxima Página'
	oBtnNext := TBtnBmp():NewBar( "next","next",,,,;
	     						  { || fNextPrev( 2 ) },,oPnlLgnd22,,{ || lBTN },"",,,,,"" )
	oBtnNext:cToolTip := "Próxima Página"
	oBtnNext:Align := CONTROL_ALIGN_RIGHT

	// Botão 'Página Anterior'
	oBtnPrev := TBtnBmp():NewBar( "prev","prev",,,,;
								  { || fNextPrev( 1 ) },,oPnlLgnd22,,{ || lBTN },"",,,,,"" )
	oBtnPrev:cToolTip := "Página Anterior"
	oBtnPrev:Align := CONTROL_ALIGN_RIGHT

	Eval( bAtuBtnNxPr ) // Esconde botões de Prev/Next

	DbSelectArea((cTRBES))
	DbSetOrder(02)
	DbGoTop()
	@ 0,0 Listbox oListES Fields If((cTRBES)->TIPO == "1",STR0010,STR0011),; //"Entrada"###"Saída"
	                     Transform((cTRBES)->POS1,"@E 999,999,999"),;
	                     (cTRBES)->DTMOV             ,;
	                     (cTRBES)->HRMOV             ,;
	                     (cTRBES)->DESTINO           ,;
	                     (cTRBES)->OBS               ,;
	                     (cTRBES)->MOTORI            ,;
	                     (cTRBES)->NOME               ;
	                     FieldSizes 35,40,40,30,55,110,55,110 ;
	                     Size 387,130 Pixel Of oPanel22    ;
	                     HEADERS STR0039              ,; //"Tipo"
	                             STR0048              ,; //"Contador"
	                             STR0049              ,; //"Data"
	                             STR0050              ,; //"Hora"
	                             STR0051              ,; //"Destino"
	                             STR0045              ,; //"Observação"
	                             STR0052              ,; //"Motorista"
	                             STR0053                 //"Nome"
EndIf

oListES:Align := CONTROL_ALIGN_ALLCLIENT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem visual do Folder 02 - oFolder:aDIALOGS[2]   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*           oSplitter3
ÚÄÄÄÄÄÄÄÄÄÄÄÄ³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³±oPnlBtn3±±±³±±±±±±±±±±±±±±±±±oPnlBtn4±±±±±±±±±±±±±o±±±±±±±±±±±±±±³
³±±±±±±±±±±±±³                                      P              ³
³±±±±o±±±±±±±³                                      a              ³
³ÄÄÄÄPÄÄÄÄÄÄÄÄoSpliiter4                            n              ³
³    a       ³                                      e              ³
³    n       ³                 oPanel41             l              ³
³    e       ³                                      4              ³
³    l       ³                                                     ³
³    3       ³                                                     ³
³            ³                                                     ³
³ oPnlBmp    ³                                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

 oPanel3:=TPanel():New(00,00,,oFOLDER:aDIALOGS[2],,,,,RGB(67,70,87),160,160,.F.,.F.)
 oPanel3:Align := CONTROL_ALIGN_ALLCLIENT

 oPnlBtn3:=TPanel():New(00,00,,oFOLDER:aDIALOGS[2],,,,,RGB(67,70,87),12,12,.F.,.F.)
 oPnlBtn3:Align := CONTROL_ALIGN_LEFT

		oBtnVisV := TBtnBmp():NewBar("ng_ico_visualizar","ng_ico_visualizar",,,,{||MNT985LUPA("TTK",(cTRBVis)->FILIAL+(cTRBVis)->PLACA+DTOS((cTRBVis)->DTENT)+(cTRBVis)->HRENT)},,oPnlBtn3,,{||.T.},"",,,,,"")
		oBtnVisV:cToolTip := STR0004 //"Visualizar Visitante"
		oBtnVisV:Align  := CONTROL_ALIGN_TOP

		oBtnEntV := TBtnBmp():NewBar("ng_ico_entrada","ng_ico_entrada",,,,{|| lENTRADA:=.T., lSAIDA:=.F., M985VISENT()},,oPnlBtn3,,{||.T.},"",,,,,"")
		oBtnEntV:cToolTip := STR0010 //"Entrada"
		oBtnEntV:Align  := CONTROL_ALIGN_TOP

		oBtnSaiV := TBtnBmp():NewBar("ng_ico_saida","ng_ico_saida",,,,{|| lENTRADA:=.F., lSAIDA:=.T., M985VISSAI() },,oPnlBtn3,,{||.T.},"",,,,,"")
		oBtnSaiV:cToolTip := STR0054 //"Saida"
		oBtnSaiV:Align  := CONTROL_ALIGN_TOP

DbSelectArea((cTRBVis))
DbGoTop()
@ 0,0 Listbox oListVis Fields (cTRBVis)->DTENT     ,;
                     (cTRBVis)->HRENT              ,;
                     (cTRBVis)->NOMMOT             ,;
                     (cTRBVis)->VEICUL             ,;
                     (cTRBVis)->PLACA              ,;
                     (cTRBVis)->DESCOR              ;
                     FieldSizes 45,40,105,105,50,80 ;
                     Size 440,290 Pixel Of oPanel3  ;
                     HEADERS STR0055               ,; //"Data Entrada"
                             STR0050               ,; //"Hora"
                             STR0053               ,; //"Nome"
                             STR0056               ,; //"Veículo"
                             STR0027               ,; //"Placa"
                             STR0057               ,; //"Cor"
                             STR0034                  //"Status"

oListVis:Align := CONTROL_ALIGN_ALLCLIENT
oListVis:bldblclick := {||MNT985LUPA("TTK",(cTRBVis)->FILIAL+(cTRBVis)->PLACA+DTOS((cTRBVis)->DTENT)+(cTRBVis)->HRENT)}

NGPOPUP(asMenuVis,@oMenuVis)
oListVis:brClicked := { |o,x,y| oMenuVis:Activate(x,y,oListVis)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configuracoes da oDLG ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGPOPUP(asMenu,@oMenu)
oDlg:brClicked := { |o,x,y| oMenu:Activate(x,y,oDlg)}

/*oPanelF := TPanel():New(01,01,,oDlg,,,,,RGB(67,70,87),12,12,.F.,.T.)
oPanelF:Align := CONTROL_ALIGN_BOTTOM*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizacao Automatica de Tela                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Tempo, em minutos, que a rotina irá auto-atualizar os registros na tela
oTimer := TTimer():New( nMVATUPORT * 1000, {|| Processa({|lEnd|MNT985VEI(cDeEF,cAteEF,cTipList)},STR0001),; //"Aguarde... Atualizando Veículos"
															  MNT985SEL((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA),;
															  Processa({|lEnd|MNT985VIS()},STR0002)}, oDlg) //"Aguarde... Atualizando Visitantes"

If nMVATUPORT > 0
	oTimer:Activate()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregamento Inicial                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({ |lEnd| MNT985VEI(cDeEF,cAteEF,cTipList)},STR0001) //"Aguarde... Atualizando Veículos"
Processa({ |lEnd| MNT985VIS()},STR0002) //"Aguarde... Atualizando Visitantes"


Activate Dialog oDlg On Init (ENCHOICEBAR(oDlg,{||If(APMSGYESNO(STR0058),oDlg:End(),)},; //"Deseja realmente finalizar o Controle de Portaria?"
										  {||If(APMSGYESNO(STR0058),oDlg:End(),)},,aNgButton)) //"Deseja realmente finalizar o Controle de Portaria?"

//EXEMPLO DE LISTA DE EVENTOS
//oList:bchange := {|| alert("bchange"+CODBEM)} //AO CLICAR/TROCAR
//oList:blclicked := {|| alert("blclicked"+CODBEM)} //MAO
//oList:bldblclick := {|| alert("bldblclick"+CODBEM)} //DUPLO CLICK
//oList:brclicked := {|| alert("brclicked"+CODBEM)} //CLIQUE DA DIREITA

Dbselectarea(cTRBOS)
USE
FErase(cArqTrabOS + GetDbExtension())
FErase(cIndOSA + OrdBagExt())
FErase(cIndOSB + OrdBagExt())

Dbselectarea(cTRBES)
USE
FErase(cArqTrabES + GetDbExtension())
FErase(cIndESA + OrdBagExt())
FErase(cIndESB + OrdBagExt())

Dbselectarea(cTRBVei)
USE
FErase(cArqTrabVei + GetDbExtension())
FErase(cIndVeiA + OrdBagExt())
FErase(cIndVeiB + OrdBagExt())
FErase(cIndVeiC + OrdBagExt())
FErase(cIndVeiD + OrdBagExt())

Dbselectarea(cTRBVis)
USE
FErase(cArqTrabVis + GetDbExtension())
FErase(cIndVis1 + OrdBagExt())
FErase(cIndVis2 + OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985VLDIN ³ Autor ³ Felipe N. Welter      ³ Data ³ 04/06/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacoes basicas para iniciar a rotina                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M985VLDIN()

Local nX, nY
Local lRet := .T.
Local lMultEmp := If(GetNewPar("MV_NGMULEM","N")$"S/P",.T.,.F.) //Trabalha com Multiplas Empresas (TTM)
Local lMVROTAS := If(GetNewPar("MV_NGROTAS",1)=="1",.T.,.F.)  //Trabalha com utilizacao de Rotas
Local bBloc :=  {|| AllTrim(NGRETCPEMP("SX6",01,"X6_CONTEUD",Space(02)+"MV_NGMULEM",SM0->M0_CODIGO))$"S/P"}
Local aSM0Emp := NGArrayEmp(bBloc)

//TTI, TTT, TTS, SH4, ST0 e SB1 devem ser compartilhadas entre empresas
//Quanto aos motoristas: recomenda-se cadastrar copias dos motoristas que farao viagens multiempresa para que possam
//ser visualizados em outras empresas
If lMultEmp
	aTBLS := If(lMVROTAS,{"TTI","TTT","TTS"},{"TTI"})
	If GetNewPar("MV_NGMULEM","N") == "S"
		aAdd(aTBLS,"SH4"); aAdd(aTBLS,"ST0"); aAdd(aTBLS,"SB1")
	EndIf
	For nX := 1 To Len(aTBLS)
		cX2Emp := SubStr(NGRETCPEMP("SX2",01,"X2_ARQUIVO",aTBLS[nX],SM0->M0_CODIGO),4,2)
		For nY := 1 To Len(aSM0Emp)
			If (cX2Emp != SubStr(NGRETCPEMP("SX2",01,"X2_ARQUIVO",aTBLS[nX],aSM0Emp[nY,1]),4,2))
				lRet := .F.
			EndIf
		Next nY
	Next nX
	If !lRet
		MsgAlert(STR0059+CHR(13)+; //"Para utilizar a rotina no ambiente multiempresa é necessário que as tabelas"
				   If(lMVROTAS,"TTI/TTT/TTS","TTI")+If(GetNewPar("MV_NGMULEM","N")=="S","/SH4/ST0/SB1","") +STR0061,STR0062) //" estejam compartilhadas entre as empresas!"###"Atenção"
		Return .F.
	EndIf
EndIf

//Tratamento
If !lMultEmp
	aTBLS := If(lMVROTAS,{"TTI","TTT","TTS"},{"TTI"})
	For nY := 1 To Len(aTBLS)
		If !(FWModeAccess(aTBLS[nY],3) == "C" .And. FWModeAccess(aTBLS[nY],2) == "C")
			lRet := .F.
			Exit
		EndIf
	Next nY
	If !lRet
		MsgAlert(STR0171+CHR(13)+;  //"Para utilizar a rotina de controle de portaria é necessário que a(s) tabela(s)"
				If(lMVROTAS,"TTI/TTT/TTS","TTI")+STR0172,STR0062)  //" esteja(m) compartilhada(s) por filial e unidade de negocio."###"Atenção"
		Return .F.
	EndIf
EndIf

/*//Valida parametro de utilizacao de rotas (evita inconsistencias)
cRotas := NGRETCPEMP("SX6",01,"X6_CONTEUD",Space(02)+"MV_NGROTAS",SM0->M0_CODIGO)
For nY := 1 To Len(aSM0Emp)
	If (cRotas != NGRETCPEMP("SX6",01,"X6_CONTEUD",Space(02)+"MV_NGROTAS",aSM0Emp[nY,1]))
		lRet := .F.
	EndIf
Next nY
If !lRet
	MsgAlert(STR0164,STR0062)  //"O parâmetro MV_NGROTAS deve estar configurado igualmente entre as empresas."##"Atenção"
	Return .F.
EndIf*/

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNT985VEI
Processa/grava veículos para montar o browse inicial

@param String cEF1: De Empresa/Filial
@param String cEF2: Até Empresa/Filial
@param String cTPL: Tipo/Situação dos veículos para listar
@param String cCodBem: Indica código do bem que deseja filtrar na query
@author Felipe N. Welter
@since 19/02/2009
@return Nil
/*/
//---------------------------------------------------------------------

Function MNT985VEI( cEF1,cEF2,cTPL,cCodBR )
Local _cGetDB := TcGetDb()
Local cAliasQry := GetNextAlias()
Local bBloc := {|| AllTrim(NGRETCPEMP("SX6",01,"X6_CONTEUD",Space(02)+"MV_NGMULEM",SM0->M0_CODIGO))$"S/P"}
Local nX
Local lEptcCodBR := Empty( cCodBR )

cEF1 := If(lMultEmp, SubStr(cEF1,1,2)+NGTROCAFILI("ST9",SubStr(cEF1,3,Len(cEF1)),SubStr(cEF1,1,Len(cEF1))) , NGTROCAFILI("ST9",cEF1))
cEF2 := If(lMultEmp, SubStr(cEF2,1,2)+NGTROCAFILI("ST9",SubStr(cEF2,3,Len(cEF1)),SubStr(cEF2,1,Len(cEF2))) , NGTROCAFILI("ST9",cEF2))

DbSelectArea( cTRBVei )
cSeek := If( lMultEmp,( cTRBVei )->CODBEM,( cTRBVei )->FILIAL + ( cTRBVei )->CODBEM )

If lEptcCodBR
	ZAP
EndIf

If lMultEmp
	cQuery  := ""
	aSM0Emp := NGArrayEmp(bBloc)
	For nX := 1 To Len(aSM0Emp)
		If M985ChkTbl({"TTM","ST9","TQY"},aSM0Emp[nX][1]) .And. (If(lMVROTAS,M985ChkTbl({"TTT"},aSM0Emp[nX][1]),.T.))
			cQuery += "SELECT TTM.TTM_EMPROP AS EMPST9, TTM.TTM_FILPRO AS FILST9, TTI.TTI_EMPMOV AS EMPTTI, TTI.TTI_FILMOV AS FILTTI,"
			cQuery += " ST9.T9_FILIAL, ST9.T9_CODBEM, ST9.T9_PLACA, ST9.T9_STATUS, TQY.TQY_DESTAT, TQY.TQY_FILIAL, TTI.TTI_TIPMOV"
			If lMVROTAS
				cQuery += ", TTT.TTT_CODROT, TTT.TTT_NMROTA"
			EndIf
			cQuery += " FROM "+RetSQLName("TTM")+" TTM"
			cQuery += " JOIN "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","ST9",aSM0Emp[nX,1])+" ST9 ON TTM.TTM_CODBEM = ST9.T9_CODBEM"
			cQuery += " LEFT JOIN "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","TQY",aSM0Emp[nX,1])+" TQY ON ST9.T9_STATUS = TQY.TQY_STATUS"
			If NGRETCPEMP("SX2",01,"X2_MODO","ST9",aSM0Emp[nX,1]) == NGRETCPEMP("SX2",01,"X2_MODO","TQY",aSM0Emp[nX,1])
				cQuery += " AND (TQY.TQY_FILIAL IS NULL OR TQY.TQY_FILIAL = ST9.T9_FILIAL)"
			EndIf
			cQuery += " LEFT JOIN "+RetSQLName("TTI")+" TTI ON ST9.T9_FILIAL = TTI.TTI_FILVEI"
			cQuery += " AND ST9.T9_CODBEM = TTI.TTI_CODVEI"

			If lMVROTAS
				cQuery += " LEFT JOIN "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","TTT",aSM0Emp[nX,1])+" TTT ON TTI.TTI_TIPMOV='2' AND TTI.TTI_ROTASA = TTT.TTT_CODROT"
			EndIf
			cQuery += " WHERE  (T9_CATBEM = '2' OR T9_CATBEM = '4') AND T9_SITBEM = 'A' AND T9_ESTRUTU = 'N'"
			If (cTPL == '2') //Em Viagem
				cQuery += " AND TTI.TTI_TIPMOV = '2'"
			ElseIf (cTPL == '3') //Na Garagem
				cQuery += " AND TTI.TTI_TIPMOV = '1'"
			EndIf
			cQuery += " AND (TTM.TTM_EMPROP||TTM.TTM_FILPRO >= '"+cEF1+"')"
			cQuery += " AND (TTM.TTM_EMPROP||TTM.TTM_FILPRO <= '"+cEF2+"')"

			cQuery += " AND ( (TTI.TTI_DTENT||TTI.TTI_HRENT) = "

			cQuery += " (SELECT MAX(A.TTI_DTENT||A.TTI_HRENT) FROM "+RetSQLName("TTI")+" A"
			cQuery += " WHERE A.TTI_EMPVEI = TTI.TTI_EMPVEI AND A.TTI_FILVEI = TTI.TTI_FILVEI "
			cQuery += " AND A.TTI_CODVEI = TTI.TTI_CODVEI AND A.D_E_L_E_T_ <> '*' ))"

			cQuery += " AND (TQY.D_E_L_E_T_ IS NULL OR TQY.D_E_L_E_T_ <> '*')  AND ST9.D_E_L_E_T_ <> '*'"
			cQuery += " AND (TTI.D_E_L_E_T_ IS NULL OR TTI.D_E_L_E_T_ <> '*')"
			If lMVROTAS
				cQuery += " AND (TTT.D_E_L_E_T_ IS NULL OR TTT.D_E_L_E_T_ <> '*')"
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ PE para alterar o filtro do carregamento do browse inicial            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("MNTA9856")
				//cQuery := U_MNTA9856(cQuery)
				cQuery := ExecBlock("MNTA9856",.F.,.F.,{cQuery,aSM0Emp[nX,1]})
			EndIf

			// Filtra pelo código do bem caso o mesmo tenha sido informado
			If !lEptcCodBR
				cQuery += " AND T9_CODBEM = '" + PadR( cCodBR,TAMSX3( "T9_CODBEM" )[1] ) + "'"
			EndIf

			If nX == Len(aSM0Emp)
				cQuery += " ORDER BY EMPST9, FILST9, T9_CODBEM"
			Else
				cQuery += " UNION "
			EndIf
		EndIf
	Next nX
Else
	cQuery := "SELECT '"+SM0->M0_CODIGO+"' AS EMPST9, ST9.T9_FILIAL AS FILST9, TTI.TTI_EMPMOV AS EMPTTI,TTI.TTI_FILMOV AS FILTTI,"
	cQuery += " ST9.T9_FILIAL,ST9.T9_CODBEM,ST9.T9_PLACA,ST9.T9_STATUS,TQY.TQY_DESTAT,TQY.TQY_FILIAL,TTI.TTI_TIPMOV"
	If lMVROTAS
		cQuery += ", TTT.TTT_CODROT, TTT.TTT_NMROTA"
	EndIf
	cQuery += " FROM "+RetSQLName("ST9")+" ST9"
	cQuery += " LEFT JOIN "+RetSQLName("TQY")+" TQY ON ST9.T9_STATUS = TQY.TQY_STATUS"
	If NGRETCPEMP("SX2",01,"X2_MODO","ST9",SM0->M0_CODIGO) == NGRETCPEMP("SX2",01,"X2_MODO","TQY",SM0->M0_CODIGO)
		cQuery += " AND (TQY.TQY_FILIAL IS NULL OR TQY.TQY_FILIAL = ST9.T9_FILIAL)"
	EndIf
	cQuery += " LEFT JOIN "+RetSQLName("TTI")+" TTI ON ST9.T9_FILIAL = TTI.TTI_FILVEI AND ST9.T9_CODBEM = TTI.TTI_CODVEI"

	If lMVROTAS
		cQuery += " LEFT JOIN "+RetSQLName("TTT")+" TTT ON TTI.TTI_TIPMOV='2' AND TTI.TTI_ROTASA = TTT.TTT_CODROT "
		cQuery += " AND TTT.TTT_EMPROP = '"+SM0->M0_CODIGO+"' AND TTT.TTT_FILPRO = '"+xFilial("TTT")+"'"
	EndIf
	cQuery += " WHERE (T9_CATBEM = '2' OR T9_CATBEM = '4') AND T9_SITBEM = 'A' AND T9_ESTRUTU = 'N'"
	If (cTPL == '2') //Em Viagem
		cQuery += " AND TTI.TTI_TIPMOV = '2' "
	ElseIf (cTPL == '3') //Na Garagem
		cQuery += " AND TTI.TTI_TIPMOV = '1' "
	EndIf
	cQuery += " AND (ST9.T9_FILIAL >= '"+cEF1+"') AND (ST9.T9_FILIAL <= '"+cEF2+"')"

	cQuery += " AND ( (TTI.TTI_DTENT||TTI.TTI_HRENT) = "
	cQuery += " (SELECT MAX(A.TTI_DTENT||A.TTI_HRENT) FROM "+RetSQLName("TTI")+" A"
	cQuery += " WHERE A.TTI_FILVEI = TTI.TTI_FILVEI"
	cQuery += " AND TTI.TTI_EMPVEI IS NULL OR TTI.TTI_EMPVEI = '"+SM0->M0_CODIGO+"'"
	cQuery += " AND A.TTI_CODVEI = TTI.TTI_CODVEI AND A.D_E_L_E_T_ <> '*' ))"

	cQuery += " AND (TQY.D_E_L_E_T_ IS NULL OR TQY.D_E_L_E_T_ <> '*')  AND ST9.D_E_L_E_T_ <> '*'"
	cQuery += " AND (TTI.D_E_L_E_T_ IS NULL OR TTI.D_E_L_E_T_ <> '*')"
	If lMVROTAS
		cQuery += " AND (TTT.D_E_L_E_T_ IS NULL OR TTT.D_E_L_E_T_ <> '*')"
	EndIf

	// Filtra pelo código do bem caso o mesmo tenha sido informado
	If !lEptcCodBR
		cQuery += " AND T9_CODBEM = '" + PadR( cCodBR,TAMSX3( "T9_CODBEM" )[1] ) + "'"
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PE para alterar o filtro do carregamento do browse inicial            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("MNTA9856")
		cQuery := ExecBlock("MNTA9856",.F.,.F.,{cQuery,SM0->M0_CODIGO})
	EndIf

	cQuery += " ORDER BY EMPST9, FILST9, T9_CODBEM"
EndIf

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

dbSelectArea(cAliasQry)
ProcRegua(M985RecCnt(cAliasQry))

DbSelectArea( cAliasQry )
DbGoTop()

While !EoF()

	IncProc()

	If !lEptcCodBR
		NGDBAREAORDE( cTRBVei,If( lMultEmp,02,01 ) )
		DbSeek( If( lMultEmp,( cAliasQry )->T9_CODBEM,( cAliasQry )->FILST9 + ( cAliasQry )->T9_CODBEM ) )
	EndIf

	RecLock( cTRBVei,lEptcCodBR )
	(cTRBVei)->EMPRESA := (cAliasQry)->EMPST9
	(cTRBVei)->FILIAL  := (cAliasQry)->FILST9
	(cTRBVei)->CODBEM  := (cAliasQry)->T9_CODBEM
	(cTRBVei)->PLACA   := (cAliasQry)->T9_PLACA

	(cTRBVei)->TIPMOV	 := (cAliasQry)->TTI_TIPMOV
	If (cAliasQry)->TTI_TIPMOV = '1' //Filial
		(cTRBVei)->LOCAL  := NGSEEKSM0((cAliasQry)->EMPTTI+(cAliasQry)->FILTTI,{"M0_NOME"})[1]
	ElseIf (cAliasQry)->TTI_TIPMOV = '2' //Rota
		(cTRBVei)->LOCAL  := If(lMVROTAS,(cAliasQry)->TTT_NMROTA,STR0165)  //"Em Viagem"
 	EndIf
	(cTRBVei)->EMPTTI  := (cAliasQry)->EMPTTI
	(cTRBVei)->FILTTI  := (cAliasQry)->FILTTI

	(cTRBVei)->STATUS  := (cAliasQry)->T9_STATUS
	(cTRBVei)->DESTAT  := (cAliasQry)->TQY_DESTAT
	(cTRBVei)->BLOQPT  := "F" // False

	MsUnLock( cTRBVei )

	NGDBSELSKIP( cAliasQry )

End While

(cAliasQry)->(dbCloseArea())

//Busca os veiculos que não tiveram entrada na portaria
fBusVeic(cEF1,cEF2,cTPL,cCodBR)

NGDBAREAORDE((cTRBVei),If(lMultEmp,02,01))
If !dbSeek(cSeek)
	dbGoTop()
EndIf

oListVei:Refresh()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SAC100SEL ³ Autor ³ Felipe N. Welter      ³ Data ³ 19/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ao selecionar um veiculo, atualiza OS, e E/S                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cCODVei- Codigo do Bem (Veiculo) selecionado      - Obrig.³±±
±±³          ³2.cFILVei - Filial do Bem (Veiculo) selecionado     - Obrig.³±±
±±³          ³3.cEMPVei - Empresa do Bem (Veiculo) selecionado    - Obrig.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT985SEL(cCODVei,cFILVei,cEMPVei)

Processa({ |lEnd| MNT985OS(cCODVei,cFILVei,cEMPVei)},STR0066) //"Aguarde... Atualizando O.S."
Processa({ |lEnd| MNT985ES(cCODVei,cFILVei,cEMPVei)},STR0067) //"Aguarde... Atualizando E/S"

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT985OS  ³ Autor ³ Felipe N. Welter      ³ Data ³ 19/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza O.S. mostradas no browse                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cCODVei - Codigo do Veiculo selecionado           - Obrig.³±±
±±³          ³2.cFILVei - Filial do Veiculo selecionado           - Obrig.³±±
±±³          ³3.cEMPVei - Empresa do Veiculo selecionado          - Obrig.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT985OS(cCODVei,cFILVei,cEMPVei)

Local cTempo := '0:00'
Local nDias := 0
Local nHoras := 0
Local lBloq := .F.
Local cAliasQry := GetNextAlias()
Local bBloc := {|| AllTrim(NGRETCPEMP("SX6",01,"X6_CONTEUD",Space(02)+"MV_NGMULEM",SM0->M0_CODIGO))$"S/P"}
Local nX

//Limpa OS's da tabela
dbSelectArea((cTRBOS))
cSeek := (cTRBOS)->EMPRESA+(cTRBOS)->FILIAL+(cTRBOS)->ORDEM
ZAP

If GetNewPar("MV_NGMULEM","N") == "S"  //lMultEmp
	cQuery := ""
	aSM0Emp := NGArrayEmp(bBloc)
	For nX := 1 To Len(aSM0Emp)
		If M985ChkTbl({"STJ","STD","STE","ST4"},aSM0Emp[nX][1])
			//SELECT
			cQuery += "SELECT "
			cQuery += " STJ.TJ_FILIAL, STJ.TJ_CODBEM, STJ.TJ_ORDEM, STJ.TJ_CODAREA, STJ.TJ_DTORIGI, STJ.TJ_HORACO1, STJ.TJ_HOMPINI,"
			cQuery += " STJ.TJ_SERVICO, STJ.TJ_DTMPINI, STJ.TJ_DTMPFIM, STJ.TJ_HOMPFIM, STD.TD_NOME, STE.TE_CARACTE, ST4.T4_BLOQPT,"
			If NGCADICBASE("TJ_EMPORIG","A","STJ",.F.)
				cQuery += " STJ.TJ_EMPORIG, STJ.TJ_FILORIG, STJ.TJ_OSORIG,"
			EndIf
			cQuery += " '"+aSM0Emp[nX,1]+"' AS EMPRESA, STJ.TJ_FILIAL AS FILIAL"
			//JOINS
			cQuery += " FROM "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","STJ",aSM0Emp[nX,1])+" STJ"
			cQuery += " LEFT JOIN "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","STD",aSM0Emp[nX,1])+" STD"
			cQuery += " ON STJ.TJ_CODAREA = STD.TD_CODAREA"
			cQuery += " LEFT JOIN "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","STE",aSM0Emp[nX,1])+" STE"
			cQuery += " ON STJ.TJ_TIPO = STE.TE_TIPOMAN"
			cQuery += " LEFT JOIN "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","ST4",aSM0Emp[nX,1])+" ST4"
			cQuery += " ON STJ.TJ_SERVICO = ST4.T4_SERVICO"
			//WHERE
			cQuery += " WHERE "
			cQuery += " (STJ.TJ_TIPOOS = 'B' OR STJ.TJ_TIPOOS = 'M') AND STJ.TJ_CODBEM = '"+cCODVei+"' AND STJ.TJ_SITUACA = 'L' AND STJ.TJ_TERMINO = 'N'"
			//VERIFICA FILIAIS
			cModSTJ := NGRETCPEMP("SX2",01,"X2_MODO","STJ",aSM0Emp[nX,1])
			If NGRETCPEMP("SX2",01,"X2_MODO","STD",aSM0Emp[nX,1]) == cModSTJ
				cQuery += " AND STD.TD_FILIAL = STJ.TJ_FILIAL "
			Else
				If NGRETCPEMP("SX2",01,"X2_MODO","STD",aSM0Emp[nX,1]) == "C"
					cQuery += " AND STD.TD_FILIAL = '' "
				EndIf
			EndIf
			If NGRETCPEMP("SX2",01,"X2_MODO","STE",aSM0Emp[nX,1]) == cModSTJ
				cQuery += " AND STE.TE_FILIAL = STJ.TJ_FILIAL"
			Else
				If NGRETCPEMP("SX2",01,"X2_MODO","STE",aSM0Emp[nX,1]) == "C"
					cQuery += " AND STE.TE_FILIAL = '' "
				EndIf
			EndIf
			If NGRETCPEMP("SX2",01,"X2_MODO","ST4",aSM0Emp[nX,1]) == cModSTJ
				cQuery += " AND ST4.T4_FILIAL = STJ.TJ_FILIAL"
			Else
				If NGRETCPEMP("SX2",01,"X2_MODO","ST4",aSM0Emp[nX,1]) == "C"
					cQuery += " AND ST4.T4_FILIAL = '' "
				EndIf
			EndIf
			//VERIFICA DELETE
			cQuery += " AND STJ.D_E_L_E_T_ <> '*'"
			cQuery += " AND (STD.D_E_L_E_T_ IS NULL OR STD.D_E_L_E_T_ <> '*')"
			cQuery += " AND (STE.D_E_L_E_T_ IS NULL OR STE.D_E_L_E_T_ <> '*')"
			cQuery += " AND (ST4.D_E_L_E_T_ IS NULL OR ST4.D_E_L_E_T_ <> '*')"
			//ORDER BY // UNION
			If nX == Len(aSM0Emp)
				cQuery += " ORDER BY TJ_FILIAL, TJ_ORDEM"
			Else
				cQuery += " UNION "
			EndIf
		EndIf
	Next nX
Else
	//SELECT
	cQuery := "SELECT "
	cQuery += " STJ.TJ_FILIAL, STJ.TJ_CODBEM, STJ.TJ_ORDEM, STJ.TJ_CODAREA, STJ.TJ_DTORIGI, STJ.TJ_HORACO1, STJ.TJ_HOMPINI,"
	cQuery += " STJ.TJ_SERVICO, STJ.TJ_DTMPINI, STJ.TJ_DTMPFIM, STJ.TJ_HOMPFIM, STD.TD_NOME, STE.TE_CARACTE, ST4.T4_BLOQPT,"
	If NGCADICBASE("TJ_EMPORIG","A","STJ",.F.)
		cQuery += " STJ.TJ_EMPORIG, STJ.TJ_FILORIG, STJ.TJ_OSORIG,"
	EndIf
	cQuery += " '"+SM0->M0_CODIGO+"' AS EMPRESA, STJ.TJ_FILIAL AS FILIAL"
	//JOINS
	cQuery += " FROM "+RetSQLName("STJ")+" STJ"
	cQuery += " LEFT JOIN "+RetSQLName("STD")+" STD"
	cQuery += " ON STJ.TJ_CODAREA = STD.TD_CODAREA"
	cQuery += " LEFT JOIN "+RetSQLName("STE")+" STE"
	cQuery += " ON STJ.TJ_TIPO = STE.TE_TIPOMAN"
	cQuery += " LEFT JOIN "+RetSQLName("ST4")+" ST4"
	cQuery += " ON STJ.TJ_SERVICO = ST4.T4_SERVICO"
	//WHERE
	cQuery += " WHERE"
	cQuery += " STJ.TJ_TIPOOS = 'B' AND STJ.TJ_CODBEM = '"+cCODVei+"' AND STJ.TJ_SITUACA = 'L' AND STJ.TJ_TERMINO = 'N'"
	//VERIFICA FILIAIS
	If NGSX2MODO("STD") == NGSX2MODO("STJ")
		cQuery += " AND STD.TD_FILIAL = STJ.TJ_FILIAL"
	ElseIf NGSX2MODO("STD") == "C"
		cQuery += " AND STD.TD_FILIAL = '  '"
	EndIf
	If NGSX2MODO("STE") == NGSX2MODO("STJ")
		cQuery += " AND STE.TE_FILIAL = STJ.TJ_FILIAL"
	ElseIf NGSX2MODO("STE") == "C"
		cQuery += " AND STE.TE_FILIAL = '  '"
	EndIf
	If NGSX2MODO("ST4") == NGSX2MODO("STJ")
		cQuery += " AND ST4.T4_FILIAL = STJ.TJ_FILIAL"
	ElseIf NGSX2MODO("ST4") == "C"
		cQuery += " AND ST4.T4_FILIAL = '  '"
	EndIf
	//VERIFICA DELETE
	cQuery += " AND STJ.D_E_L_E_T_ <> '*'"
	cQuery += " AND (STD.D_E_L_E_T_ IS NULL OR STD.D_E_L_E_T_ <> '*')"
	cQuery += " AND (STE.D_E_L_E_T_ IS NULL OR STE.D_E_L_E_T_ <> '*')"
	cQuery += " AND (ST4.D_E_L_E_T_ IS NULL OR ST4.D_E_L_E_T_ <> '*')"
	//ORDER BY
	cQuery += " ORDER BY TJ_FILIAL, TJ_ORDEM"
EndIf

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

//Recria tabela de OS para bem selecionado
dbSelectArea(cAliasQry)
ProcRegua(M985RecCnt(cAliasQry))

While !Eof()

	IncProc()

	dbSelectArea((cTRBOS))
	(cTRBOS)->(dbAppend())
	(cTRBOS)->EMPRESA := (cAliasQry)->EMPRESA
	(cTRBOS)->FILIAL  := (cAliasQry)->FILIAL
	(cTRBOS)->CODBEM  := (cAliasQry)->TJ_CODBEM
	(cTRBOS)->ORDEM   := (cAliasQry)->TJ_ORDEM
	(cTRBOS)->CODAREA := (cAliasQry)->TJ_CODAREA
	(cTRBOS)->NOMAREA := (cAliasQry)->TD_NOME
	(cTRBOS)->TIPO    := (cAliasQry)->TE_CARACTE

	If (cAliasQry)->TE_CARACTE == "P"
		(cTRBOS)->DESTIPO := STR0068  //"PREVENTIVA"
	ElseIf (cAliasQry)->TE_CARACTE == "C"
		(cTRBOS)->DESTIPO := STR0069  //"CORRETIVA"
	ElseIf (cAliasQry)->TE_CARACTE == "O"
		(cTRBOS)->DESTIPO := STR0070  //"OUTROS"
	EndIf

	(cTRBOS)->DTMPINI := STOD((cAliasQry)->TJ_DTMPINI)
	(cTRBOS)->HOMPINI := (cAliasQry)->TJ_HOMPINI
	(cTRBOS)->SERVIC  := (cAliasQry)->TJ_SERVICO
	If (STJ->(FieldPos('TJ_MMSYP')) > 0)
		cObserva := AllTrim(NGSEEK("STJ",(cAliasQry)->TJ_ORDEM,1,"NGMEMOSYP(STJ->TJ_MMSYP)",(cAliasQry)->TJ_FILIAL,(cAliasQry)->EMPRESA))
	Else
		cObserva := AllTrim(NGSEEK("STJ",(cAliasQry)->TJ_ORDEM,1,"TJ_OBSERVA",(cAliasQry)->TJ_FILIAL,(cAliasQry)->EMPRESA))
	EndIf
	(cTRBOS)->OBSERV  := SubStr(cObserva,1,99)

	If NGCADICBASE("TJ_EMPORIG","A","STJ",.F.)
		(cTRBOS)->EMPORI  := (cAliasQry)->TJ_EMPORIG
		(cTRBOS)->FILORI  := (cAliasQry)->TJ_FILORIG
		(cTRBOS)->OSORIG  := (cAliasQry)->TJ_OSORIG
	EndIf

	//Bloqueia saida (S/N) - Servico
	If (cAliasQry)->T4_BLOQPT == "1"
		lBloq := .T.
	Else
		//Bloqueia saida (S/N) - Etapa
		NGPrepTBL({{"STQ",01},{"TPA",01}},(cAliasQry)->EMPRESA)
		dbSeek((cAliasQry)->FILIAL+(cAliasQry)->TJ_ORDEM,.T.)
		While !Eof() .And. STQ->TQ_FILIAL == (cAliasQry)->FILIAL .And. STQ->TQ_ORDEM == (cAliasQry)->TJ_ORDEM
			If NGSEEK("TPA",STQ->TQ_ETAPA,1,"TPA_BLOQPT",(cAliasQry)->FILIAL,(cAliasQry)->EMPRESA,(cAliasQry)->EMPRESA) == "1"
				lBloq := .T.
				Exit
			EndIf
			dbSelectArea("STQ")
			dbSkip()
		EndDo
		NGPrepTBL({{"STQ",01},{"TPA",01}},SM0->M0_CODIGO)
		//Bloqueia saida (S/N) - Sintoma
		If !lBloq
			NGPrepTBL({{"TTC",01},{"TTB",01}},(cAliasQry)->EMPRESA)
			dbSeek((cAliasQry)->FILIAL+(cAliasQry)->TJ_ORDEM,.T.)
			While !Eof() .And. TTC->TTC_FILIAL == (cAliasQry)->FILIAL .And. TTC->TTC_ORDEM == (cAliasQry)->TJ_ORDEM
			   If NGSEEK("TTB",TTC->TTC_CDSINT,1,'TTB_BLOQPT',(cAliasQry)->FILIAL,(cAliasQry)->EMPRESA,(cAliasQry)->EMPRESA) == "1"
					lBloq := .T.
					Exit
				EndIf
				dbSelectArea("TTC")
				dbSkip()
			EndDo
			NGPrepTBL({{"TTC",01},{"TTB",01}},SM0->M0_CODIGO)
		EndIf
	EndIf
	(cTRBOS)->BLOQPT := If(lBloq,"T","F")

	//Acumula tempo medio para O.S. - Etapa
	NGPrepTBL({{"STQ",01},{"TPA",01}},(cAliasQry)->EMPRESA)
	dbSeek((cAliasQry)->FILIAL+(cAliasQry)->TJ_ORDEM,.T.)
	While !Eof() .And. STQ->TQ_FILIAL == (cAliasQry)->FILIAL .And. STQ->TQ_ORDEM == (cAliasQry)->TJ_ORDEM
		cTempo := NGSOMAHCAR(NGSEEK("TPA",STQ->TQ_ETAPA,1,'TPA_TEMPOM',(cAliasQry)->FILIAL,(cAliasQry)->EMPRESA,(cAliasQry)->EMPRESA),cTempo)
		dbSkip()
	EndDo
	NGPrepTBL({{"STQ",01},{"TPA",01}},SM0->M0_CODIGO)

	//Acumula tempo medio para O.S. - Sintoma
	NGPrepTBL({{"TTB",01},{"TTC",01}},(cAliasQry)->EMPRESA)
	dbSeek((cAliasQry)->FILIAL+(cAliasQry)->TJ_ORDEM,.T.)
	While !Eof() .And. TTC->TTC_FILIAL == (cAliasQry)->FILIAL .And. TTC->TTC_ORDEM == (cAliasQry)->TJ_ORDEM
		cTempo := NGSOMAHCAR(NGSEEK("TTB",TTC->TTC_CDSINT,1,'TTB_TEMPOM',(cAliasQry)->FILIAL,(cAliasQry)->EMPRESA,(cAliasQry)->EMPRESA),cTempo)
		dbSkip()
	EndDo
	NGPrepTBL({{"TTB",01},{"TTC",01}},SM0->M0_CODIGO)

	//Calcula previsao de termino com base em tempo medio
	If !Empty((cAliasQry)->TJ_HOMPINI) .And. !Empty((cAliasQry)->TJ_DTMPINI)
		nHoras := NGSOMAHCAR((cAliasQry)->TJ_HOMPINI,If(Empty(cTempo),'00:00',cTempo))
		nHoras := HTOM(nHoras)
		While nHoras >= 1440 //Equivalente a 24h
			nHoras -= 1440
			nDias++
		EndDo

		//Verifica qual maior previsao saida entre calculado por insumos (STJ) e calculo por etapa/sintoma
		cDtPrSai := STOD(((cAliasQry)->TJ_DTMPINI))+nDias
		cHrPrSai := MTOH(nHoras)
		If ((cAliasQry)->TJ_DTMPFIM+(cAliasQry)->TJ_HOMPFIM  > DTOS(cDtPrSai)+cHrPrSai)
			cDtPrSai := STOD((cAliasQry)->TJ_DTMPFIM)
			cHrPrSai := (cAliasQry)->TJ_HOMPFIM
		EndIf

		(cTRBOS)->DTPREV  := cDtPrSai
		(cTRBOS)->HRPREV  := cHrPrSai
	EndIf

	cTempo := '00:00'
	nDias := nHoras := 0
	dbSelectArea(cAliasQry)
	dbSkip()
EndDo
(cAliasQry)->(dbCloseArea())

NGDBAREAORDE((cTRBOS),02)
If dbSeek("T")
	RecLock((cTRBVei),.F.)
	(cTRBVei)->BLOQPT := "T"
	MsUnLock((cTRBVei))
EndIf

NGDBAREAORDE((cTRBOS),01)
If !dbSeek(cSeek)
	dbGoTop()
EndIf

oListOS:Refresh()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT985ES  ³ Autor ³ Felipe N. Welter      ³ Data ³ 19/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza Entradas e Saidas mostradas no browse              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cCODVei - Codigo do Veiculo selecionado           - Obrig.³±±
±±³          ³2.cFILVei - Filial do Veiculo selecionado           - Obrig.³±±
±±³          ³3.cEMPVei - Empresa do Veiculo selecionado          - Obrig.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT985ES( cCODVei,cFILVei,cEMPVei )

Local cAliasQry := GetNextAlias()
Local _cGetDB   := TCGetDb()
Local bBloc     := {|| AllTrim(NGRETCPEMP("SX6",01,"X6_CONTEUD",Space(02)+"MV_NGMULEM",SM0->M0_CODIGO))$"S/P"}
Local nX, nReg  := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega ultima/corrente viagem em aTRAVEL            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTRAVEL := If(lMVROTAS,M985Viagem(cCODVei,cFILVei,cEMPVei),{})

//Limpa E/S da tabela
dbSelectArea((cTRBES))
cSeek := (cTRBES)->FILTTI+(cTRBES)->CODVEI+DTOS((cTRBES)->DTMOV)+(cTRBES)->HRMOV
ZAP

If lMultEmp
	//SELECT
	cQuery := " SELECT TTI.* FROM "
	cQuery += RetSQLName("TTI")+" TTI "
	//WHERE
	cQuery += " WHERE TTI.TTI_CODVEI = '" + cCODVei + "'"

	If oPanel1:lVisible //na consulta de E/S nao filtra por data
		cQuery += " AND (TTI.TTI_DTENT >= '"+DTOS(dDataBase - nMVVARSHES)+"' OR TTI.TTI_DTSAI >= '"+DTOS(dDataBase - nMVVARSHES)+"') "
	EndIf
Else
	//SELECT
	cQuery := " SELECT TTI.* FROM "
	cQuery += RetSQLName("TTI")+" TTI "
	//WHERE
	cQuery += " WHERE TTI.TTI_CODVEI = '" + cCODVei + "'"

	cQuery += " AND TTI.TTI_EMPMOV = TTI.TTI_EMPVEI AND TTI.TTI_EMPMOV = '"+SM0->M0_CODIGO+"' "
	If oPanel1:lVisible //na consulta de E/S nao filtra por data
		cQuery += " AND (TTI.TTI_DTENT >= '"+DTOS(dDataBase - nMVVARSHES)+"' OR TTI.TTI_DTSAI >= '"+DTOS(dDataBase - nMVVARSHES)+"') "
	EndIf
EndIf

If !oPanel1:lVisible
	cQuery += " AND TTI.TTI_DTENT||TTI.TTI_HRENT >= '" + cRecTTIIni + "' AND TTI.TTI_DTENT||TTI.TTI_HRENT <= '" + cRecTTIFim +"'"
EndIf

//VERIFICA DELETE
cQuery += " AND TTI.D_E_L_E_T_ <> '*' "
//ORDER BY
cQuery += " ORDER BY TTI.TTI_DTENT||TTI.TTI_HRENT DESC"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

DbSelectArea( cAliasQry )
ProcRegua( M985RecCnt( cAliasQry ) )

While !EoF()

	IncProc()

	If ((cAliasQry)->TTI_TIPMOV) == "1"
																								 //na consulta de E/S nao filtra por data
		If (STOD((cAliasQry)->TTI_DTENT) >= (dDataBase - nMVVARSHES)) .Or. !oPanel1:lVisible
			(cTRBES)->(dbAppend())
			(cTRBES)->EMPTTI := (cAliasQry)->TTI_EMPMOV
			(cTRBES)->FILTTI := (cAliasQry)->TTI_FILMOV
			(cTRBES)->EMPST9 := (cAliasQry)->TTI_EMPVEI
			(cTRBES)->FILST9 := (cAliasQry)->TTI_FILVEI
			(cTRBES)->CODVEI := (cAliasQry)->TTI_CODVEI
			(cTRBES)->DTMOV  := STOD((cAliasQry)->TTI_DTENT)
			(cTRBES)->HRMOV  := (cAliasQry)->TTI_HRENT
			(cTRBES)->TIPO   := "1"
			(cTRBES)->MOTORI := (cAliasQry)->TTI_MOTENT
			(cTRBES)->NOME   := NGSEEK("DA4",(cAliasQry)->TTI_MOTENT,1,"DA4->DA4_NOME")
			(cTRBES)->POS1   := (cAliasQry)->TTI_POS1EN
			(cTRBES)->POS2   := (cAliasQry)->TTI_POS2EN
			(cTRBES)->OBS    := (cAliasQry)->TTI_OBSENT
			(cTRBES)->DESTINO:= NGSEEKSM0((cAliasQry)->TTI_EMPMOV+(cAliasQry)->TTI_FILMOV,{"M0_NOME"})[1]
			(cTRBES)->ORD    := nReg++
			//(cTRBES)->RECNUM := (cAliasQry)->R_E_C_N_O_
		EndIf

	Else
																								//na consulta de E/S nao filtra por data
		If (STOD((cAliasQry)->TTI_DTSAI) >= (dDataBase - nMVVARSHES)) .Or. !oPanel1:lVisible
			(cTRBES)->(dbAppend())
			(cTRBES)->EMPTTI := (cAliasQry)->TTI_EMPMOV
			(cTRBES)->FILTTI := (cAliasQry)->TTI_FILMOV
			(cTRBES)->EMPST9 := (cAliasQry)->TTI_EMPVEI
			(cTRBES)->FILST9 := (cAliasQry)->TTI_FILVEI
			(cTRBES)->CODVEI := (cAliasQry)->TTI_CODVEI
			(cTRBES)->DTMOV  := STOD((cAliasQry)->TTI_DTSAI)
			(cTRBES)->HRMOV  := (cAliasQry)->TTI_HRSAI
			(cTRBES)->TIPO   := "2"
			(cTRBES)->MOTORI := (cAliasQry)->TTI_MOTSAI
			(cTRBES)->NOME   := NGSEEK("DA4",(cAliasQry)->TTI_MOTSAI,1,"DA4->DA4_NOME")
			(cTRBES)->POS1   := (cAliasQry)->TTI_POS1SA
			(cTRBES)->POS2   := (cAliasQry)->TTI_POS2SA
			(cTRBES)->OBS    := (cAliasQry)->TTI_OBSSAI
			If lMVROTAS
				nIndic := If(lMultEmp,02,01)
				cChave := If(!lMultEmp,SM0->M0_CODIGO+xFilial("TTI"),"")+(cAliasQry)->TTI_ROTASA
				(cTRBES)->DESTINO:= NGSEEK('TTT',cChave,nIndic,'TTT_NMROTA')
			EndIf
			(cTRBES)->ORD    := nReg++
			//(cTRBES)->RECNUM := (cAliasQry)->R_E_C_N_O_
		EndIf
																								//na consulta nao filtra por data
		If (STOD((cAliasQry)->TTI_DTENT) >= (dDataBase - nMVVARSHES)) .Or. !oPanel1:lVisible
			(cTRBES)->(dbAppend())
			(cTRBES)->EMPTTI := (cAliasQry)->TTI_EMPMOV
			(cTRBES)->FILTTI := (cAliasQry)->TTI_FILMOV
			(cTRBES)->EMPST9 := (cAliasQry)->TTI_EMPVEI
			(cTRBES)->FILST9 := (cAliasQry)->TTI_FILVEI
			(cTRBES)->CODVEI := (cAliasQry)->TTI_CODVEI
			(cTRBES)->DTMOV  := STOD((cAliasQry)->TTI_DTENT)
			(cTRBES)->HRMOV  := (cAliasQry)->TTI_HRENT
			(cTRBES)->TIPO   := "1"
			(cTRBES)->MOTORI := (cAliasQry)->TTI_MOTENT
			(cTRBES)->NOME   := NGSEEK("DA4",(cAliasQry)->TTI_MOTENT,1,"DA4->DA4_NOME")
			(cTRBES)->POS1   := (cAliasQry)->TTI_POS1EN
			(cTRBES)->POS2   := (cAliasQry)->TTI_POS2EN
			(cTRBES)->OBS    := (cAliasQry)->TTI_OBSENT
			(cTRBES)->DESTINO:= NGSEEKSM0((cAliasQry)->TTI_EMPMOV+(cAliasQry)->TTI_FILMOV,{"M0_NOME"})[1]
			(cTRBES)->ORD    := nReg++
			//(cTRBES)->RECNUM := (cAliasQry)->R_E_C_N_O_
		EndIf

	EndIf

	dbSelectArea(cAliasQry)
	dbSkip()

EndDo
(cAliasQry)->(dbCloseArea())

dbSelectArea(cTRBES)
dbGoTop()

//Atualiza no browse a localizacao atual
If (cTRBVei)->(!Eof())
	If (cTRBES)->(!Eof())
		dbSelectArea(cTRBVei)
		Reclock((cTRBVei),.F.)
		(cTRBVei)->LOCAL := If((cTRBES)->TIPO == "2" .And. !lMVROTAS,STR0165,(cTRBES)->DESTINO)  //"Em Viagem"
		(cTRBVei)->TIPMOV := (cTRBES)->TIPO
		(cTRBVei)->EMPTTI := (cTRBES)->EMPTTI
		(cTRBVei)->FILTTI := (cTRBES)->FILTTI
		MsUnLock((cTRBVei))
		oListVei:Refresh()
	Else
		aUltTTI := M985UltTTI(cCODVei,cFILVei,cEMPVei,1,{"TTI_DTSAI","TTI_ROTASA"})
		If !Empty(aUltTTI)
			nIndic := If(lMultEmp,02,01)
			cChave := If(!lMultEmp,SM0->M0_CODIGO+xFilial("TTI"),"")+aULTTTI[6]
			dbSelectArea(cTRBVei)
			Reclock((cTRBVei),.F.)
			(cTRBVei)->LOCAL := If(Empty(aULTTTI[5]),;
																 NGSEEKSM0(aUltTTI[1]+aUltTTI[2],{"M0_NOME"})[1],;
																 If(lMVROTAS,NGSEEK('TTT',cChave,nIndic,'TTT_NMROTA'),STR0165))  //"Em Viagem"
			(cTRBVei)->TIPMOV := If(Empty(aUltTTI[5]),"1","2")
			(cTRBVei)->EMPTTI := aUltTTI[1]
			(cTRBVei)->FILTTI := aUltTTI[2]
			MsUnLock((cTRBVei))
			oListVei:Refresh()
		Else
			Reclock((cTRBVei),.F.)
			(cTRBVei)->LOCAL  := ""
			(cTRBVei)->TIPMOV := ""
			(cTRBVei)->EMPTTI := ""
			(cTRBVei)->FILTTI := ""
			MsUnLock((cTRBVei))
			oListVei:Refresh()
		EndIf
	EndIf
EndIf

NGDBAREAORDE((cTRBES),01)
If !dbSeek(cSeek)
	dbGoTop()
EndIf

//Ordena para apresentacao na tela
dbSelectArea(cTRBES)
dbSetOrder(2)
dbGoTop()

oListES:Refresh()

Return Nil

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNT985LUPA³ Autor ³Felipe N. Welter       ³ Data ³ 20/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina para Visualizacao                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cTABELA - Tabela que se deseja visualizar         - Obrig.³±±
±±³          ³2.cCHAVE  - Chave de busca                       - N. Obrig.³±±
±±³          ³3.nORD    - Ordem de busca                       - N. Obrig.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³A rotina trata especificamente cada uma das tabelas aceitas,³±±
±±³          ³sendo que para algumas alguns parametros tornam-se obrigat. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT985LUPA(cTABELA,cCHAVE,nORD)

Local cArea := GetArea()
Local aOldMenu := ACLONE(asMenu)
Local cOldCad := If(Type("cCADASTRO") <> "U",cCADASTRO,"")
Local aOldNgBtn := ACLONE(aNgButton)
Local lVIS := .T.

Default nORD := 01

Private aNgButton := {}

If cTABELA == "TTK"
	cCADASTRO := Oemtoansi(STR0071) //"[Controle de Portaria] - Visualizar Visitante"
ElseIf cTABELA == "TTI" .And. lENTRADA
	cCADASTRO := Oemtoansi(STR0072) //"[Controle de Portaria] - Visualizar Entrada"
ElseIf cTABELA == "TTI" .And. lSAIDA
	cCADASTRO := Oemtoansi(STR0073) //"[Controle de Portaria] - Visualizar Saida"
EndIf

If cCHAVE != NIL
	dbSelectArea(cTABELA)
	dbSetOrder(nORD)
	If !dbSeek(cCHAVE)
		lVIS := .F.
	EndIf
EndIf

If lVIS
	INCLUI := .F.
	NGCAD01(cTABELA,Recno(),2)
EndIf

RestArea(cArea)
asMenu := ACLONE(aOldMenu)
cCADASTRO := cOldCad
aNgButton := ACLONE(aOldNgBtn)

Return

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M985RFRSH ³ Autor ³Felipe N. Welter       ³ Data ³ 24/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualizacao (reprocessamento) dos registros                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M985RFRSH()

If(oFolder:aDIALOGS[1]:lVisibleControl) //FOLDER FROTA esta ativo
	Processa({|lEnd| MNT985VEI(cDeEF,cAteEF,cTipList)},STR0001)  //"Aguarde... Atualizando Veículos"
	MNT985SEL((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA)
ElseIf(oFolder:aDIALOGS[2]:lVisibleControl) //FOLDER VISITANTES esta ativo
	Processa({ |lEnd| MNT985VIS()},STR0002)  //"Aguarde... Atualizando Visitantes"
EndIf

Return

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNT985HOS ³ Autor ³Felipe N. Welter       ³ Data ³ 18/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Historico de ordem de servico do Bem                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cCODFil - Filial do Veiculo                        -Obrig.³±±
±±³          ³2.cCODVei - Codigo do Veiculo                        -Obrig.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT985HOS(cCODFil,cCODVei)

Private aRotina := {}

dbSelectArea("ST9")
dbSetOrder(01)
If dbSeek(cCODFIL+cCODVei)
	MNA080CON(cCODVei)
EndIf

Return

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNT985IMP ³ Autor ³Felipe N. Welter       ³ Data ³ 19/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Impressao da ordem de servico                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cOrdSer - Ordem de Servico                         -Obrig.³±±
±±³          ³2.cEmpOS  - Codigo da Empresa da O.S.                -Obrig.³±±
±±³          ³3.cFilOS  - Codigo da Filial da O.S.                 -Obrig.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT985IMP(cOrdSer,cEmpOS,cFilOS)
Local OldProg  := cPrograma
Local cDefEmp := If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO)
Local cDefFil := If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL)

Default cEmpOS := cDefEmp
Default cFilOS := cDefFil

If !Empty(cEmpOS) .And. !Empty(cFilOS)
	NgPrepTbl({{"AC9"},{"ACB"},{"SA2"},{"SB1"},{"SH4"},{"SH7"},{"SHB"},{"SI3"},{"ST0"},{"ST1"},{"ST4"},{"STC"},;
				  {"STD"},{"STE"},{"STF"},{"STI"},{"STJ"},{"STL"},{"STQ"},{"SYP"},{"TAF"},{"TPR"},{"TPA"},{"TPL"},{"TQB"}},cEmpOS,cFilOS)
	NGPrepTBL({{"ST9"},{"STB"},{"ST5"}},(cTRBVei)->EMPRESA)
	dbSelectArea("STJ")
	If dbSeek(cFilOS+cOrdSer,.F.)
		NGABRESX("SX1",cEmpOS)
		NGABRESX("SIX",cEmpOS)
		NGABRESX("SX6",cEmpOS)
		NGIMP675(STJ->TJ_ORDEM,STJ->TJ_PLANO,.F.,STJ->TJ_FILIAL,STJ->(RECNO()))
		NGABRESX("SX6",cDefEmp)
		NGABRESX("SIX",cDefEmp)
		NGABRESX("SX1",cDefEmp)
	Else
		ShowHelpDlg("OSNAOEXISTE",{STR0160,""},2,;  //"A O.S. que se deseja imprimir não existe."
					  {STR0060,""},2)  //"Selecione uma Ordem de Serviço válida."
	EndIf
	NgPrepTbl({{"AC9"},{"ACB"},{"SA2"},{"SB1"},{"SH4"},{"SH7"},{"SHB"},{"SI3"},{"ST0"},{"ST1"},{"ST4"},{"STC"},;
				  {"STD"},{"STE"},{"STF"},{"STI"},{"STJ"},{"STL"},{"STQ"},{"SYP"},{"TAF"},{"TPR"},{"TPA"},{"TPL"},{"TQB"}},cDefEmp,cDefFil)
	NGPrepTBL({{"ST9"},{"STB"},{"ST5"}},cEmpAnt)
EndIf
cPrograma := OldProg
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT985VIS ³ Autor ³ Felipe N. Welter      ³ Data ³ 23/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Processa/Grava Visitantes para montar o browse inicial      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT985VIS()

Local cAliasQry := GetNextAlias()

dbSelectArea((cTRBVis))
dbGoTop()
ZAP

//SELECT
cQuery := " SELECT TTK.* "
//JOINS
cQuery += " FROM "+RetSQLName("TTK")+" TTK "
//WHERE
cQuery += " WHERE "
cQuery += " TTK_DTSAI = '' "
//VERIFICA FILIAIS
cQuery += " AND TTK.TTK_FILIAL = '"+xFilial("TTK")+"' "
//VERIFICA DELETE
cQuery += " AND TTK.D_E_L_E_T_ <> '*' "
//ORDER BY
cQuery += " ORDER BY TTK.TTK_FILIAL, TTK.TTK_PLACA "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

dbSelectArea(cAliasQry)
ProcRegua(RecCount())
dbGoTop()

While !Eof()

	IncProc()

	dbSelectArea((cTRBVis))
	(cTRBVis)->(dbAppend())
	(cTRBVis)->FILIAL := (cAliasQry)->TTK_FILIAL
	(cTRBVIs)->PLACA  := (cAliasQry)->TTK_PLACA
	(cTRBVis)->DTENT  := STOD((cAliasQry)->TTK_DTENT)
	(cTRBVis)->HRENT  := (cAliasQry)->TTK_HRENT
	(cTRBVis)->NOMMOT := (cAliasQry)->TTK_NOMMOT
	(cTRBVis)->DOCMOT := (cAliasQry)->TTK_DOCMOT
	(cTRBVis)->VEICUL := (cAliasQry)->TTK_VEICUL
	(cTRBVis)->DESCOR := Tabela("M7",(cAliasQry)->TTK_CORVEI,.F.)
	(cTRBVis)->BITMAP := (cAliasQry)->TTK_BITMAP

	dbSelectArea(cAliasQry)
	dbSkip()

EndDo
(cAliasQry)->(dbCloseArea())

dbSelectArea(cTRBVis)
dbGoTop()

oListVis:Refresh()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985VISENT³ Autor ³ Felipe N. Welter      ³ Data ³ 23/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Entrada de Visitantes                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M985VISENT()

Local aOldNgBtn := ACLONE(aNgButton)
Local cOldCad := If(Type("cCADASTRO") <> "U",cCADASTRO,"")

aNgButton := {}
cCADASTRO := OemtoAnsi(STR0074)  //"[Controle de Portaria] - Entrada de Visitantes"

INCLUI := .T.

//Variveis para montagem da tela
Private aCOLS := {}
Private aRELAC := {}
Private aVARNAO := {}
Private aCHOICE := {}
Private bNGGRAVA := {}

//Executa o ponto de entrada, que é utilizado para adicionar novos campos e validações na tela de Entrada de Visitantes.
If ExistBlock("MNTA985E")
	bNGGRAVA := {|| ExecBlock("MNTA985E", .F., .F., {lEntrada, lSaida, {(cTRBVis)->FILIAL, (cTRBVis)->PLACA, (cTRBVis)->DOCMOT}}), VldVisEnt()}
Else
	bNGGRAVA := {|| VldVisEnt() }
EndIf

Private lRefresh := .T.
Private aCHKDEL := {}

aAdd(aRELAC,{"TTK_DTENT","dDataBase"})
aAdd(aRELAC,{"TTK_HRENT","Time()"})

aAdd(aVARNAO,'TTK_DTSAI')
aAdd(aVARNAO,'TTK_HRSAI')

// Ponto de Entrada que ao ser executado vai apresentar em tela o campo criado de Entrada.
If ExistBlock("MNTA985I")
	ExecBlock("MNTA985I",.F.,.F.,{lENTRADA,lSAIDA,{(cTRBVis)->FILIAL, (cTRBVis)->PLACA, (cTRBVis)->DOCMOT}})
EndIf

aCHOICE := NGCAMPNSX3("TTK",aVARNAO)
aAdd(aCHOICE,'NOUSER')  //mantem apenas campos de usuario de aCHOICE

dbSelectArea("TTK")
dbSetOrder(01)

nRet := NGCAD01("TTK",Recno(),3)

If nRet > 0
	Processa({ |lEnd| MNT985VIS()},STR0002)  //"Aguarde... Atualizando Visitantes"
EndIf

aNgButton := ACLONE(aOldNgBtn)
cCADASTRO := cOldCad

Return .T.


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VldVisEnt ³ Autor ³Felipe N. Welter       ³ Data ³ 23/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Faz a consistencia antes de gravar a entrada do Visitante   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³M985VISENT                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VldVisEnt()

lRet := .T.

If (M->TTK_DTENT > dDataBase)
	lRet := .F.
	Help(" ",1,"NGATENCAO",,STR0075,3,1)  //"Data de Entrada não pode ser maior do que a data atual"
EndIf

If (M->TTK_DTENT == dDataBase) .And. (M->TTK_HRENT >= Time())
	lRet := .F.
	Help(" ",1,"NGATENCAO",,STR0076,3,1)  //"Hora de Entrada não pode ser maior do que a hora atual"
EndIf

If lRet
	dbSelectArea("TTK")
	dbSetOrder(01)
	If dbSeek(xFilial("TTK")+M->TTK_PLACA)
		If Empty(TTK->TTK_HRSAI)
			MsgInfo(STR0077+CHR(13)+STR0078,STR0062)  //"Não é possível incluir uma entrada para este veículo pois já existe"##"uma entrada em aberto cadastrada no sistema!"##"Atenção"
			lRet := .F.
		EndIf
		If lRet
			If dbSeek(xFilial("TTK")+M->TTK_PLACA+DTOS(M->TTK_DTENT))
				While !Eof() .And. TTK->TTK_FILIAL == xFilial("TTK") .And. TTK->TTK_PLACA == M->TTK_PLACA .And. DTOS(TTK->TTK_DTENT) == DTOS(M->TTK_DTENT)
					If (TTK->TTK_HRENT == SubStr(M->TTK_HRENT,0,5))
						MsgInfo(STR0079,STR0062)  //"Não é permitido duplicar a entrada para um veículo!"##"Atenção"
						lRet := .F.
						Exit
					EndIf
					dbSkip()
				EndDo
			EndIf
		EndIf
	EndIf
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985VISSAI³ Autor ³ Felipe N. Welter      ³ Data ³ 24/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Saida de Visitantes                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M985VISSAI()

Local aOldNgBtn := ACLONE(aNgButton)
Local cOldCad := If(Type("cCADASTRO") <> "U",cCADASTRO,"")

Local oDlgSai
Local cPlaca := Replicate(" ",TAMSX3("TTK_PLACA")[1])
Local cDoc := Replicate(" ",TAMSX3("TTK_DOCMOT")[1])

aNgButton := {}
cCADASTRO := OemtoAnsi(STR0080)  //"Saída de Visitantes"

INCLUI := .F.

DEFINE MSDIALOG oDlgSai TITLE cCADASTRO From 6.5,0 To 13,58 OF oDlg

oPnlScr := TPanel():New(00,00,,oDlgSai,,,,,,230,230,.F.,.F.)
	oPnlScr:Align := CONTROL_ALIGN_ALLCLIENT

@ 00,00 SCROLLBOX oScr VERTICAL SIZE 51,230 OF oPnlScr BORDER

@ 10.0,5.0  SAY STR0027 Of oScr Pixel //"Placa"
@ 00.8,04 MSGET cPlaca Picture '@!' Size 50,10 Of oScr
@ 10.0,103 Say STR0081 Of oScr Pixel  //"Documento"
@ 00.8,18 MSGET cDoc Picture '@!' Size 70,10 Of oScr

ACTIVATE MSDIALOG oDlgSai ON INIT EnchoiceBar(oDlgSai,{||If(VldVisSai(cPlaca,cDoc),oDlgSai:End(),.T.)},{||oDlgSai:End()}) CENTERED

aNgButton := ACLONE(aOldNgBtn)
cCADASTRO := cOldCad

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldVisSai ³ Autor ³ Felipe N. Welter      ³ Data ³ 24/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava a saída de Visitantes                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cPlaca - Placa do Veiculo                         - Obrig.³±±
±±³          ³2.cDoc  - Documento apresentado                     - Obrig.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³M985VISSAI                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VldVisSai(cPlaca,cDoc)

Local aOldNgBtn := ACLONE(aNgButton)
Local cOldCad := If(Type("cCADASTRO") <> "U",cCADASTRO,"")

Local lAchou := .F.

Private aCHOICE := {}
Private aVARNAO := {}

//Executa o ponto de entrada, que é utilizado para adicionar novos campos e validações na tela de Saída de Visitantes.
If ExistBlock("MNTA985E")
	bNGGRAVA := {|| ExecBlock("MNTA985E", .F., .F., {lEntrada, lSaida, {(cTRBVis)->FILIAL, (cTRBVis)->PLACA, (cTRBVis)->DOCMOT}})}
EndIf

aBkpVar := {ALTERA , INCLUI} //Backup das variáveis ALTERA e INCLUI

SetAltera()

aNgButton := {}
cCADASTRO := OemtoAnsi(STR0082)  //"[Controle de Portaria] - Saída de Visitantes"

dbSelectArea("TTK")
Set Filter To Empty(TTK->TTK_DTSAI)

If !Empty(cPlaca)
	dbSelectArea("TTK")
	dbSetOrder(01)
	If dbSeek(xFilial("TTK")+cPlaca,.F.)
		If AllTrim(cPlaca) == AllTrim(TTK->TTK_PLACA)
			lAchou := .T.
		EndIf
	EndIf
EndIf

If !Empty(cDoc) .And. !lAchou
	dbSelectArea("TTK")
	dbSetOrder(02)
	If dbSeek(xFilial("TTK")+cDoc,.F.)
		If AllTrim(cDoc) == AllTrim(TTK->TTK_DOCMOT)
			lAchou := .T.
		EndIf
	EndIf
EndIf

If Empty(cPlaca) .And. Empty(cDoc)
	MsgInfo(STR0083,STR0080)  //"Preencha pelo menos um dos campos Placa/Documento."##"Saída de Visitantes"
Else
	If lAchou

		// Ponto de Entrada que ao ser executado vai apresentar em tela o campo criado de Entrada.
		If ExistBlock("MNTA985I")
			ExecBlock("MNTA985I",.F.,.F.,{lENTRADA,lSAIDA,{(cTRBVis)->FILIAL, (cTRBVis)->PLACA, (cTRBVis)->DOCMOT}})
		EndIf

		aCHOICE := NGCAMPNSX3("TTK",aVARNAO)
		aAdd(aCHOICE,'NOUSER')  //mantem apenas campos de usuario de aCHOICE

		RecLock("TTK",.F.)
		TTK->TTK_DTSAI := dDataBase
		TTK->TTK_HRSAI := Time()
		MsUnLock("TTK")

		nRet := NGCAD01("TTK",Recno(),4)

		ALTERA := aBkpVar [1]
		INCLUI := aBkpVar [2]

		If (nRet == 0)
			RecLock("TTK",.F.)
			TTK->TTK_DTSAI := STOD('  /  /  ')
			TTK->TTK_HRSAI := '     '
			MsUnLock("TTK")
		Else
			Processa({ |lEnd| MNT985VIS()},STR0002)  //"Aguarde... Atualizando Visitantes"
		EndIf
	Else
		MsgInfo(STR0084+CHR(13)+STR0085,STR0080)  //"Não existe registro para essa pessoa/placa."##"Favor registrar sua entrada."##"Saída de Visitantes"
	EndIf
EndIf

dbSelectArea("TTK")
Set Filter To

aNgButton := ACLONE(aOldNgBtn)
cCADASTRO := cOldCad

Return lAchou

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985LEG   ³ Autor ³ Felipe N. Welter      ³ Data ³ 04/06/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria uma janela contendo a legenda da mBrowse               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M985LEG()
Local aLegenda := {{"br_verde",STR0086},;  //"Normal"
						 {"br_amarelo",STR0087},;  //"Em Execucao Prevista"
						 {"br_vermelho",STR0088}}  //"Atrasada"
Local cCADASTRO := Oemtoansi(STR0089) //"[Controle de Portaria] - Ordens de Serviço"
BrwLegenda(cCADASTRO,STR0017,aLegenda) //"Legenda"
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985TRASOS³ Autor ³ Felipe N. Welter      ³ Data ³ 04/06/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria 'copia' de uma O.S. preventiva entre empresas/filiais  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cOS - Numero da O.S. preventiva para transferencia        ³±±
±±³          ³2.cFilOS - Filial da O.S. original                          ³±±
±±³          ³3.cEmpOS - Empresa da O.S. original                         ³±±
±±³          ³4.cFilDes - Filial de destino para tranferencia da O.S.     ³±±
±±³          ³5.cEmpDes - Empresa de destino para transferencia da O.S.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Processo baseado na criacao de O.S. Preventiva e NGCOPIAOS  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M985TRASOS(cOS,cFilOS,cEmpOS,cFilDes,cEmpDes)

Local lMultEmp := If(GetNewPar("MV_NGMULEM","N")$"S/P",.T.,.F.) //Trabalha com Multiplas Empresas (TTM)
Local cUsaIntPc := AllTrim(GetMV("MV_NGMNTPC"))
Local lRet := .T.
Local nCont, nCont2
Local aTBLChk := {"STJ","STL","STQ","TPQ"}
Local cMsg := ""
Local aEFAnt := {cFilAnt,cEmpAnt}
Local cPlanoOri := ""

Default cFilDes := If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL)
Default cEmpDes := If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO)

Private AVETINR := {}

dbSelectArea("STJ")
cEmpInfo := SM0->M0_CODIGO//Substr(DBINFO(DBI_FULLPATH),4,2)

//Valida MultiEmpresa
If GetNewPar("MV_NGMULEM","N") != "S"  //!lMultEmp
	ShowHelpDlg("NAOMULTI",{STR0090,""},2,;  //"O ambiente nao esta configurado para trabalhar com multiempresa."
				  {STR0091,""},2)  //"Configurar o ambiente utilizando o conceito multiempresa - parametro MV_NGMULEM."
	Return .F.
EndIf

//Valida Dicionario
aDiffCps := {}
For nCont := 1 To Len(aTBLChk)
	aArray := NGEMPFIELDS(aTBLChk[nCont],{cEmpOS,cEmpDes},.F.)
	For nCont2 := 1 To Len(aArray)
		aAdd(aDiffCps,aArray[nCont2])
	Next nCont2
Next nCont
If Len(aDiffCps) > 0
	For nCont := 1 To Len(aDiffCps)
		cMsg += aDiffCps[nCont]+CHR(13)
	Next nCont
	MsgAlert(STR0092+CHR(13)+cMsg,STR0062)  //"Os seguintes campos estão incompatíveis entre os dicionários:"##"Atenção"
	Return .F.
EndIf

dbSelectArea((cTRBOS))
If Eof()
	ShowHelpDlg("SEMOS",{STR0093,""},2,;  //"O veiculo selecionado nao possui Ordens de Serviço."
				  {STR0094,""},2)  //"Selecionar um veiculo que possua Ordens de Serviço."
	Return .F.
EndIf
cSeek := (cTRBOS)->EMPRESA+(cTRBOS)->FILIAL+(cTRBOS)->ORDEM

aTBLPrp := {{"STJ"},{"STL"},{"STQ"},{"TPQ"},{"STF"},{"ST9"},{"ST4"},{"STI"}}
NGPrepTBL(aTBLPrp,cEmpOS)

NGDBAREAORDE("STJ",01)
If dbSeek(cFilOS+cOS)
	If lRet .And. STJ->TJ_SITUACA <> 'L' .Or. STJ->TJ_TERMINO <> 'N'
		lRet := .F.
		ShowHelpDlg("INVALIDO",{STR0095,""},2,{STR0096,""},2)  //"O.S. não está liberada ou já foi terminada."##"Selecione uma O.S. válida."
	EndIf
	If lRet .And. NGSEEK("STE",STJ->TJ_TIPO,1,"TE_CARACTE",cFilOS,cEmpOS) != "P"
		ShowHelpDlg("INVALIDO",{STR0097,""},2,{STR0098,""},2)  //"O.S. não é do tipo 'Preventiva'."##"Selecione uma O.S. do tipo 'Preventiva'."
		lRet := .F.
	EndIf

	If lRet .And. cEmpOS == cEmpDes .And. (cFilOS == cFilDes .Or. NGSX2MODO("STJ") == "C" )
		lRet := .F.
		ShowHelpDlg("INVALIDO",{STR0099,""},2,{STR0100,""},2)  //"Empresa e filial de origem são a mesma do destino da transferência."##"Selecione uma O.S. com origem e destino diferentes."
	EndIf
	If lRet .And. (NGRETCPEMP("SX3",2,"X3_CAMPO","TJ_EMPORIG",cEmpOS) != NIL)
		dbSelectArea(cTRBOS)
		dbGoTop()
		While !Eof()
			If (cTRBOS)->EMPORI == cEmpOS .And. (cTRBOS)->FILORI == cFilOS .And. (cTRBOS)->OSORIG == cOS
				ShowHelpDlg("INVALIDO",{STR0101,""},2,{STR0102,""},2) //"A O.S. selecionada já foi transferida."##"Selecione uma O.S. que ainda não tenha sido transferida."
				lRet := .F.
			EndIf
			dbSkip()
		EndDo
	EndIf

	If lRet
		cMsg := STR0037+" "+cOS+STR0103+CHR(13)+CHR(13) //O.S.##" foi selecionada para transferência:"
		cMsg += "- "+STR0104+": "+cEmpOS+" - "+AllTrim(NGSEEKSM0(cEmpOS+cFilOS,{"M0_NOMECOM"})[1])+" / "+cFilOS+" - "+AllTrim(NGSEEKSM0(cEmpOS+cFilOS,{"M0_NOME"})[1])+CHR(13)  //"Origem"
		cMsg += "- "+STR0105+": "+cEmpDes+" - "+AllTrim(NGSEEKSM0(cEmpDes+cFilDes,{"M0_NOMECOM"})[1])+" / "+cFilDes+" - "+AllTrim(NGSEEKSM0(cEmpDes+cFilDes,{"M0_NOME"})[1])+CHR(13)+CHR(13)  //"Destino"
		cMsg += STR0106+CHR(13)+STR0107  //"O processo irá criar uma cópia da Ordem de Serviço "##"para execução na filial corrente. Confirma ?"
		lRet := APMSGYESNO(cMsg,STR0108)  //"Transferência de O.S."
	EndIf

	If lRet

		//Copia Ordem de Servico
		dbSelectArea("STJ")
		dbSetOrder(01)
		cPlanoOri := STJ->TJ_PLANO

		dbSelectArea("STF")
		dbSetOrder(01)
	   If dbSeek(NGTROCAFILI("STF",cFilOS,cEmpOS)+STJ->TJ_CODBEM+STJ->TJ_SERVICO+STJ->TJ_SEQRELA)
			aCampos  := DbStruct()
			//AAdd(aCAMPOS,{"PRIOBEM"   ,"C",1,0})
			//AAdd(aCAMPOS,{"CCUSTO"    ,"C",Len(STJ->TJ_CCUSTO) ,0})
			//AAdd(aCAMPOS,{"FERRAMENTA","C",1,0})

			vINDCOP   := {"TF_FILIAL+DESCEND(TF_PRIORID)"}
			cARQTRCOP := NGCRIATRB(aCampos,vINDCOP,"TRB")

			TRB->(DbAppend())
			For nCont := 1 To STF->(FCount())
				x := "STF->" +STF->(FieldName(nCont))
				y := "TRB->" + STF->(FieldName(nCont))
				Replace &y. with &x.
			Next nCont

			dbSelectArea("ST9")
			dbSeek((cTRBVei)->FILIAL+(cTRBVei)->CODBEM)

			//TRB->PRIOBEM    := STJ->TJ_PRIORID
			//TRB->CCUSTO     := STJ->TJ_CCUSTO
			//TRB->FERRAMENTA := ST9->T9_FERRAME

			dbSelectArea("TRB")
			dbGoTop()
			While !TRB->(Eof())

				dbSelectArea("TRB")

				//Carrega insumos e etapas da O.S. Original
				aTAREFA := MNT985STL(STJ->TJ_ORDEM,STJ->TJ_PLANO,cFilOS,cEmpOS)
				aETAPAS := MNT985STQ(STJ->TJ_ORDEM,STJ->TJ_PLANO,cFilOS,cEmpOS)

				dINI1 := STJ->TJ_DTMPINI
				HINI1 := STJ->TJ_HOMPINI
				dFIM1 := STJ->TJ_DTMPFIM
				hFIM1 := STJ->TJ_HOMPFIM
				dPRE1 := STJ->TJ_DTPPINI
				hPRE1 := STJ->TJ_HOPPINI
				dPOS1 := STJ->TJ_DTPPFIM
				hPOS1 := STJ->TJ_HOPPFIM

				//Cria O.S. na Empresa/Filial destino
				cFilAnt := cFilDes
				cNewPlano := "000001"
				cNewOS := GETSXENUM("STJ","TJ_ORDEM")

				//Tratamento para evitar duplicação de número de O.S. em base
				DbSelectArea("STJ")
				DbSetOrder(1)

				If DbSeek(xFilial("STJ") + cNewOS)
					ConfirmSX8()
					M->TJ_ORDEM := GETSXENUM("STJ","TJ_ORDEM")
				EndIf

				If M985GERAOS(cOS,STJ->TJ_PLANO,cFilOS,cEmpOS,cNewOS,cNewPlano,cFilDes,cEmpDes)
					ConfirmSX8()
					cFilAnt := aEFAnt[1]
				Else
					RollBackSX8()
					cFilAnt := aEFAnt[1]
					NGPrepTBL(aTBLPrp,cEmpInfo)  //Restaura tabelas
					Return .F.
				EndIf

				NgPrepTbl({{"STJ"}},cEmpDes)
				dbSeek(NGTROCAFILI("STJ",cFilDes,cEmpDes)+cNewOS)

				dINIREAL  := If(Empty(dPRE1),dINI1,dPRE1)
				hINIREAL  := IF(Empty(hPRE1),hINI1,hPRE1)
				dFIMREAL  := If(Empty(dPOS1),dFIM1,dPOS1)
				hFIMREAL  := If(Empty(hPOS1),hFIM1,hPOS1)

			 /*If TRB->TF_PARADA == "S" .Or. TRB->TF_PARADA == "T"
					a330BEM(dINIREAL,hINIREAL,dFIMREAL,hFIMREAL)
				EndIf

				If TRB->FERRAMENTA == "F"
					cCodFer := NGSEEK("ST9",TRB->TF_CODBEM,1,"T9_RECFERR")
					If !Empty(cCodFer)
						aFER := {}
						AAdd(aFER,{"0",cCodFer,1,dINIREAL,hINIREAL,dFIMREAL,hFIMREAL,cORDEM,cPLANOOS,TRB->CCUSTO})
						a330FER(aFER[1],TRB->TF_CODBEM)
					EndIf
				EndIf*/

				//INTEGRACAO COM PCP - Geracao de O.P.
				If cUsaIntPc == "S" .And. STJ->TJ_SITUACA = "L"
					cCODPRO := If(FindFunction("NGProdMNT"), NGProdMNT("M")[1], GetMV("MV_PRODMNT") ) //Ira verificar apenas o primeiro Produto Manutencao do parametro
					cOP 	  := cNewOS + "OS001"
					GERAOP(cCODPRO,1,cOP,dINI1,dFIM1)
					dbSelectArea("SC2")
					RecLock("SC2",.F.)
					SC2->C2_CC      := NGRETPARSX6('MV_NGCCGEN')//TRB->CCUSTO
					SC2->C2_EMISSAO := MNT420DTOP(dINI1)
					SC2->C2_STATUS  := "U"
					SC2->C2_OBS     := "PLANO "+ "000001"
					MsUnlock('SC2')
				EndIf

				//Grava etapas e insumos e verifica o bloqueio de insumos
				aBLO := M985STLSTQ(cOS,cPlanoOri,aTAREFA,aETAPAS,AllTrim(NGRETPARSX6('MV_NGCCGEN')),cNewOS,cNewPlano,cFilOS,cEmpOS,cFilDes,cEmpDes)

				dbSelectArea("TRB")
				dbSkip()

			EndDo

			//Bloqueio de Insumos
			If STJ->TJ_SITUACA = "L"
				dbSelectArea("STI")
				If dbSeek(NGTROCAFILI("STI",cFilOS,cEmpOs)+cPlanoOri)
					RegToMemory("STI",.F.,.F.)
					Processa({ |lEnd| NGBLOQINS(aBLO,STJ->TJ_PLANO,STJ->TJ_CODBEM) },STR0109)  //"Aguarde ..Bloqueando Insumos.."
				EndIf
			EndIf

			//Deleta o arquivo temporario fisicamente
			NGDELETRB("TRB",cARQTRCOP)
		Else
			lRet := .F.
		EndIf
	EndIf

Else
	lRet := .F.
EndIf

NGPrepTBL(aTBLPrp,cEmpInfo)

NGDBAREAORDE((cTRBOS),01)
If !dbSeek(cSeek)
	dbGoTop()
EndIf

If lRet
	cMsg := STR0037+" "+cOS+STR0110+CHR(13)+STR0111+cNewOS+"."  //"O.S."##" foi transferida com sucesso!"##"O.S gerada: "
	MsgInfo(cMsg,STR0112)  //"Transferência de O.S."
	Processa({ |lEnd| MNT985OS((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA)},STR0066) //"Aguarde... Atualizando O.S."
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985GERAOS³ Autor ³ Felipe N. Welter      ³ Data ³ 04/06/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria copia de uma O.S. preventiva entre empresas/filiais    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cOS - Numero da O.S. preventiva para transferencia        ³±±
±±³          ³2.cPlano - Plano da O.S. original                           ³±±
±±³          ³3.cFilOS - Filial da O.S. original                          ³±±
±±³          ³4.cEmpOS - Empresa da O.S. original                         ³±±
±±³          ³5.cNewOS - Numero da O.S. preventiva a ser gerada           ³±±
±±³          ³6.cNewPlano - Plano da O.S. a ser gerada                    ³±±
±±³          ³7.cFilDes - Filial de destino para tranferencia da O.S.     ³±±
±±³          ³8.cEmpDes - Empresa de destino para transferencia da O.S.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M985GERAOS(cOS,cPlano,cFilOS,cEmpOS,cNewOS,cNewPlano,cFilDes,cEmpDes)

Local nCont
Local lRet := .T.

dbSelectArea("STJ")
Private cEmpInfo := SM0->M0_CODIGO//Substr(DBINFO(DBI_FULLPATH),4,2)

//******** COPIA STJ ORIGEM ********//
NGPrepTBL({{"STJ"}},cEmpOS)
cFilSTJ := NGTROCAFILI("STJ",cFilOS,cEmpOS)

aCampos := dbStruct()
cArqSTJ := CriaTrab(aCampos)
cAliSTJ := GetNextAlias()
dbUseArea(.T.,,cArqSTJ,(cAliSTJ),.F.)
cIndSTJ := Left(cArqSTJ,7)+"A"
IndRegua(cAliSTJ,cIndSTJ,"TJ_FILIAL+TJ_ORDEM+TJ_PLANO+TJ_TIPOOS+TJ_CODBEM+TJ_SERVICO+TJ_SEQRELA",,,STR0009)  //"Selecionando Registros..."
dbClearIndex()
dbSetIndex(cIndSTJ+OrdBagExt())

dbSelectArea("STJ")
dbSeek(cFilSTJ+cOS+cPlano)
(cAliSTJ)->(DbAppend())
For nCont := 1 to Fcount()
	ny := "(cAliSTJ)->"+FieldName(nCont)
	nx := "STJ->"+FieldName(nCont)
	&ny. := &nx.
Next nCont
(cAliSTJ)->(MsUnlock())

//******** GRAVA STJ DESTINO ********//
NGPrepTBL({{"STJ"},{"ST4"},{"ST9"}},cEmpDes)
NGABRESX("SX6",cEmpDes)

dbSelectArea(cAliSTJ)
If !Eof()

	If AllTrim(GetNewPar("MV_NGINTER","N")) == "M"  //Mensagem Unica
		M->TJ_CODBEM  := (cAliSTJ)->TJ_CODBEM
		M->TJ_OBSERVA := If( NGCADICBASE("TJ_MMSYP","A","STJ",.F.),	MSMM((cAliSTJ)->TJ_MMSYP,80), (cAliSTJ)->TJ_OBSERVA )
		M->TJ_SITUACA := (cAliSTJ)->TJ_SITUACA
		M->TJ_TERMINO := (cAliSTJ)->TJ_TERMINO
		M->TJ_POSCONT := (cAliSTJ)->TJ_POSCONT
		M->TJ_POSCON2 := (cAliSTJ)->TJ_POSCON2
		M->TJ_USUARIO := (cAliSTJ)->TJ_USUARIO
		M->TJ_DTORIGI := (cAliSTJ)->TJ_DTORIGI
		M->TJ_SERVICO := (cAliSTJ)->TJ_SERVICO
		M->TJ_INTPRJ  := ''
		M->TJ_INTTSK  := ''
		lRet := NGMUMntOrd(STJ->(RecNo()),3,.T.)
	EndIf

	If lRet
		dbSelectArea("STJ")
		RecLock("STJ",.T.)
		dbSelectArea("STJ")
		For nCont := 1 To Fcount()
			ny := "STJ->" + FieldName(nCont)
			nx := "(cAliSTJ)->" + FieldName(nCont)
			If "TJ_FILIAL" $ ny
				STJ->TJ_FILIAL := NGTROCAFILI("STJ",cFilDes,cEmpDes)
			ElseIf "TJ_ORDEM" $ ny
				STJ->TJ_ORDEM := cNewOS
			ElseIf "TJ_PLANO" $ ny
				STJ->TJ_PLANO := cNewPlano
			ElseIf "TJ_TIPOOS" $ ny
				STJ->TJ_TIPOOS := "M"
			ElseIf "TJ_LUBRIFI" $ ny
				STJ->TJ_LUBRIFI := NGSEEK('ST4',(cAliSTJ)->TJ_SERVICO,1,'T4_LUBRIFI')
			ElseIf "TJ_CCUSTO" $ ny
				STJ->TJ_CCUSTO := NGRETPARSX6('MV_NGCCGEN')
			ElseIf "TJ_EMPORIG" $ ny
				STJ->TJ_EMPORIG := cEmpOS
			ElseIf "TJ_FILORIG" $ ny
				STJ->TJ_FILORIG := cFilOS
			ElseIf "TJ_OSORIG" $ ny
				STJ->TJ_OSORIG := cOS
			ElseIf "TJ_OBSERVA" $ ny
				STJ->TJ_OBSERVA := STR0113+;  //"O.S. foi transferida: "
				STR0114+" - "+cEmpOS+" "+;  //"Empresa Origem"
				STR0115+"  - "+cFilOS+" "+;  //"Filial Origem"
				STR0116+"  - "+cOS  //"O.S. Original"
			Else
				&ny. := &nx.
			EndIf
		Next nCont
	   STJ->(MsUnlock())
   EndIf

	/*//Gera Nao-Conformidade
	If Val(STJ->TJ_PLANO) == 0 .And. FindFunction("NGGERAFNC")
		NGGERAFNC(STJ->TJ_ORDEM,STJ->TJ_CODBEM,STJ->TJ_SERVICO,STJ->TJ_DTORIGI)
	EndIf*/
Else
	lRet := .F.
EndIf

NGPrepTBL({{"STJ"},{"ST4"},{"ST9"}},cEmpInfo)
NGABRESX("SX6",cEmpAnt)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT985STL ³ Autor ³ Felipe N. Welter      ³ Data ³ 07/07/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava a array com os insumos da Ordem de Servico            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cORDEMSTL - Numero da O.S. Original                       ³±±
±±³          ³2.cPLANOSTL - Numero do Plano da O.S.                       ³±±
±±³          ³3.cFIL - Filial da O.S. Original                            ³±±
±±³          ³4.cEMP - Empresa da O.S. Original                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   |aINSUMSTL - Array com os insumos previstos da O.S.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT985STL(cORDEMSTL,cPLANOSTL,cFIL,cEMP)

Local aINSUMSTL := {}

dbSelectArea("STL")
dbSetOrder(01)
If dbSeek(NGTROCAFILI("STL",cFIL,cEMP)+cORDEMSTL+cPLANOSTL)
	While !Eof() .And. STL->TL_ORDEM = cORDEMSTL .And. STL->TL_PLANO = cPLANOSTL

		If STL->TL_TIPOREG $ "EFP" .And. AllTrim(STL->TL_SEQRELA) == '0'
			aAdd(aINSUMSTL,{STL->TL_TAREFA  ,; //01
								STL->TL_TIPOREG  ,; //02
								STL->TL_CODIGO   ,; //03
								STL->TL_QUANREC  ,; //04
								STL->TL_QUANTID  ,; //05
								STL->TL_UNIDADE  ,; //06
								STL->TL_DESTINO  ,; //07
								STL->TL_DTINICI  ,; //08
								STL->TL_HOINICI  ,; //09
								STL->TL_DTFIM    ,; //10
								STL->TL_HOFIM    ,; //11
								STL->TL_LOCAL    ,; //12
								STL->TL_TIPOHOR  ,; //13
								STL->TL_USACALE  ,; //14
								STL->TL_CUSTO })    //15
		EndIf
		dbSelectArea("STL")
		dbSkip()
	End
EndIf

Return aINSUMSTL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT985STQ ³ Autor ³ Felipe N. Welter      ³ Data ³ 07/07/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava a array com as etapas da Ordem de Servico             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cORDEMSTQ - Numero da O.S. Original                       ³±±
±±³          ³2.cPLANOSTQ - Numero do Plano da O.S.                       ³±±
±±³          ³3.cFIL - Filial da O.S. Original                            ³±±
±±³          ³4.cEMP - Empresa da O.S. Original                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   |aINSUMSTQ - Array com os etapas                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT985STQ(cORDEMSTQ,cPLANOSTQ,cFIL,cEMP)

Local aINSUMSTQ := {}
dbSelectArea("STQ")
dbSetOrder(01)
If dbSeek(NGTROCAFILI("STQ",cFIL,cEMP)+cORDEMSTQ+cPLANOSTQ)
	While !Eof() .And. STQ->TQ_ORDEM = cORDEMSTQ .And. STQ->TQ_PLANO = cPLANOSTQ

		If Empty(STQ->TQ_OK)

			If !NGMODOEMP("TPA",cEMP,cFIL,;
				If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO),;
				If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL))
				dbSelectArea("STQ")
				dbSkip()
				Loop
			EndIf

			aAdd(aINSUMSTQ,{STQ->TQ_TAREFA ,; //01
	                      STQ->TQ_ETAPA  ,; //02
	                      STQ->TQ_SEQETA})  //03
		EndIf
		dbSelectArea("STQ")
		dbSkip()
	EndDo
EndIf
Return aINSUMSTQ

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985STLSTQ³ Autor ³ Felipe N. Welter      ³ Data ³ 07/07/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava as etapas e insumos previstos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|1.cORDEM  - Numero da Ordem de Servico Origem               ³±±
±±³          |2.cPLANOOS - Numero do plano da Ordem de Servico Origem     ³±±
±±³          |3.aTAREFA - Array contendo os insumos para gravar           ³±±
±±³          |4.aETAPAS - Array contendo as etapas para gravar            ³±±
±±³          |5.cCENTCUS - Codigo do centro de custo                      ³±±
±±³          |6.cNewOS - Numero da Ordem de Servico Destino               ³±±
±±³          |7.cNewPlano - Numero do plano da Ordem de Servico Destino   ³±±
±±³          |8.cFilOri - Filial da Ordem de Servico Origem               ³±±
±±³          |9.cEmpOri - Empresa da Ordem de Servico Origem              ³±±
±±³          |10.cFilDes - Filial da Ordem de Servico Destino             ³±±
±±³          |11.cFilOri - Empresa de Ordem de Servico Destino            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   |aBLO - Array com os insumos para fazer bloqueio             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M985STLSTQ(cORDEM,cPLANOOS,aTAREFA,aETAPAS,cCENTCUS,cNewOS,cNewPlano,cFilOri,cEmpOri,cFilDes,cEmpDes)

Local aBLO := { {},{},{},{},{}}, i, n

dbSelectArea("STL")
Private cEmpInfo := SM0->M0_CODIGO//Substr(DBINFO(DBI_FULLPATH),4,2)

NgPrepTbl({{"STL"},{"STI"},{"STQ"},{"TPQ"}},cEmpOri)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Copia insumos Especialidade/Ferramenta/Produto em Tabela Temporaria    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGDBAREAORDE("STL",01)
cFilSTL := NGTROCAFILI("STL",cFilOri,cEmpOri)

aCampos := dbStruct()
cArqSTL := CriaTrab(aCampos)
cAliSTL := GetNextAlias()
dbUseArea(.T.,,cArqSTL,(cAliSTL),.F.)
cIndSTL := Left(cArqSTL,7)+"A"
IndRegua(cAliSTL,cIndSTL,"TL_ORDEM+TL_CODIGO",,,STR0009)  //"Selecionando Registros..."
dbClearIndex()
dbSetIndex(cIndSTL+OrdBagExt())

For i := 1 to Len(aTAREFA)

	dbSelectArea("STL")
	If dbSeek(cFilSTL+cORDEM+cPLANOOS+aTAREFA[i,1]+aTAREFA[i,2]+aTAREFA[i,3])
		If STL->TL_TIPOREG == "E"
			cAliMd := "ST0"
		ElseIf STL->TL_TIPOREG == "P"
			cAliMd := "SB1"
		ElseIf STL->TL_TIPOREG == "F"
			cAliMd := "SH4"
		EndIf

		If !NGMODOEMP(cAliMd,cEmpOri,cFilOri,cEmpDes,cFilDes)
			Loop
		EndIf

		(cAliSTL)->(DbAppend())
		For n := 1 to Fcount()
			ny := "(cAliSTL)->"+FieldName(n)
			nx := "STL->"+FieldName(n)
			&ny. := &nx.
		Next n
		(cAliSTL)->(MsUnlock())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica Bloqueio ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("STI")
		If dbSeek(NGTROCAFILI("STI",cFilOri,cEmpOri)+cPLANOOS)
			nTIP := 0
			If aTAREFA[i][2] == "E"
				nTIP := If(STI->TI_BLOQFUN == "S",3,0)
			ElseIf aTAREFA[i][2] == "F"
				nTIP := If(STI->TI_BLOQFER == "S",1,0)
			ElseIf aTAREFA[i][2] == "P"
				nTIP := If(STI->TI_BLOQITE == "S",4,0)
			EndIf
			If nTIP > 0
				lGrvBLO := .T.
				If nTIP == 4
		      	//Aglutina produto igual
			      nPosBlo := aScan(aBLO[nTIP],{|x| x[2]+x[11] = aTAREFA[i][3]+aTAREFA[i][12]})
			      If nPosBlo > 0
			      	aBLO[nTIP][nPosBlo][3] += If(aTAREFA[i][2]$"E/F",aTAREFA[i][4],aTAREFA[i][5])
			      	lGrvBLO := .F.
					Else
				   	lGrvBLO := .T.
				 	EndIf
				EndIf
				If lGrvBLO
				   AAdd(aBLO[nTIP], {aTAREFA[i][1]   ,;
				                     aTAREFA[i][3]   ,;
				                     If(aTAREFA[i][2]$"E/F",aTAREFA[i][4],aTAREFA[i][5]),;
				                     aTAREFA[i][8]   ,;
				                     aTAREFA[i][9]   ,;
				                     aTAREFA[i][10]  ,;
				                     aTAREFA[i][11]  ,;
				                     cNewOS          ,;
				                     cNewPlano       ,;
				                     cCENTCUS        ,;
				                     aTAREFA[i][12]  ,;
				                     aTAREFA[i][6]  })
				EndIf
			EndIf
		EndIf
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Copia Etapas Executadas e Opcoes das Etapas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGDBAREAORDE("STQ",01)
cFilSTQ := NGTROCAFILI("STQ",cFilOri,cEmpOri)

aCampos := dbStruct()
cArqSTQ := CriaTrab(aCampos)
cAliSTQ := GetNextAlias()
dbUseArea(.T.,,cArqSTQ,(cAliSTQ),.F.)
cIndSTQ := Left(cArqSTQ,7)+"A"
IndRegua(cAliSTQ,cIndSTQ,"TQ_ORDEM+TQ_PLANO+TQ_TAREFA+TQ_ETAPA",,,STR0009)  //"Selecionando Registros..."
dbClearIndex()
dbSetIndex(cIndSTQ+OrdBagExt())

NGDBAREAORDE("TPQ",01)
cFilTPQ := NGTROCAFILI("STQ",cFilOri,cEmpOri)

aCampos := dbStruct()
cArqTPQ := CriaTrab(aCampos)
cAliTPQ := GetNextAlias()
dbUseArea(.T.,,cArqTPQ,(cAliTPQ),.F.)
cIndTPQ := Left(cArqTPQ,7)+"A"
IndRegua(cAliTPQ,cIndTPQ,"TPQ_ORDEM+TPQ_PLANO+TPQ_TAREFA+TPQ_ETAPA+TPQ_OPCAO",,,STR0009)  //"Selecionando Registros..."
dbClearIndex()
dbSetIndex(cIndTPQ+OrdBagExt())

For i := 1 to Len(aETAPAS)

	dbSelectArea("STQ")
	If dbSeek(cFilSTQ+cORDEM+cPLANOOS+aETAPAS[i,1]+aETAPAS[i,2])

		If !NGMODOEMP("TPA",cEmpOri,cFilOri,cEmpDes,cFilDes)
			Loop
		EndIf

		(cAliSTQ)->(DbAppend())
		For n := 1 to Fcount()
			ny := "(cAliSTQ)->"+FieldName(n)
			nx := "STQ->"+FieldName(n)
			&ny. := &nx.
		Next n
		(cAliSTQ)->(MsUnlock())

		dbSelectArea("TPQ")
		If dbSeek(cFilTPQ+cORDEM+cPLANOOS+aETAPAS[i,1]+aETAPAS[i,2])
			While !Eof() .And. TPQ->TPQ_FILIAL == cFilTPQ .And. TPQ->TPQ_ORDEM == cORDEM .And. TPQ->TPQ_PLANO == cPLANOOS .And. ;
				TPQ->TPQ_TAREFA == STQ->TQ_TAREFA .And. TPQ->TPQ_ETAPA == STQ->TQ_ETAPA

				(cAliTPQ)->(DbAppend())
				For n := 1 to Fcount()
					ny := "(cAliTPQ)->"+FieldName(n)
					nx := "TPQ->"+FieldName(n)
					&ny. := &nx.
				Next n
				(cAliTPQ)->(MsUnlock())
				dbSelectArea("TPQ")
				dbSkip()
			End
		EndIf
	EndIf
Next i

NgPrepTbl({{"STL"},{"STI"},{"STQ"},{"TPQ"}},cEmpDes)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava STL         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAliSTL)
dbGoTop()
While !Eof()
	dbSelectArea("STL")
	RecLock("STL",.T.)
	dbSelectArea("STL")
	For i := 1 To Fcount()
		ny := "STL->" + FieldName(i)
		nx := "(cAliSTL)->" + FieldName(i)
		If "TL_FILIAL" $ ny
			STL->TL_FILIAL := NGTROCAFILI("STL",cFilDes,cEmpDes)
		ElseIf "TL_ORDEM" $ ny
			STL->TL_ORDEM := cNewOS
		ElseIf "TL_PLANO" $ ny
			STL->TL_PLANO := cNewPlano
		Else
			&ny. := &nx.
		EndIf
	Next i
   STL->(MsUnlock())
   dbSelectArea(cAliSTL)
   dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava STQ         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAliSTQ)
dbGoTop()
While !Eof()
	dbSelectArea("STQ")
	RecLock("STQ",.T.)
	dbSelectArea("STQ")
	For i := 1 To Fcount()
		ny := "STQ->" + FieldName(i)
		nx := "(cAliSTQ)->" + FieldName(i)
		If "TQ_FILIAL" $ ny
			STQ->TQ_FILIAL := NGTROCAFILI("STQ",cFilDes,cEmpDes)
		ElseIf "TQ_ORDEM" $ ny
			STQ->TQ_ORDEM := cNewOS
		ElseIf "TQ_PLANO" $ ny
			STQ->TQ_PLANO := cNewPlano
		Else
			&ny. := &nx.
		EndIf
	Next i
   STQ->(MsUnlock())
	dbSelectArea(cAliSTQ)
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava TPQ         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAliTPQ)
dbGoTop()
While !Eof()
	dbSelectArea("TPQ")
	RecLock("TPQ",.T.)
	dbSelectArea("TPQ")
	For i := 1 To Fcount()
		ny := "TPQ->" + FieldName(i)
		nx := "(cAliTPQ)->" + FieldName(i)
		If "TPQ_FILIAL" $ ny
			TPQ->TPQ_FILIAL := NGTROCAFILI("TPQ",cFilDes,cEmpDes)
		ElseIf "TPQ_ORDEM" $ ny
			TPQ->TPQ_ORDEM := cNewOS
		ElseIf "TPQ_PLANO" $ ny
			TPQ->TPQ_PLANO := cNewPlano
		Else
			&ny. := &nx.
		EndIf
	Next i
   TPQ->(MsUnlock())
	dbSelectArea(cAliTPQ)
	dbSkip()
EndDo

NgPrepTbl({{"STL"},{"STI"},{"STQ"},{"TPQ"}},cEmpInfo)

Return aBLO

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985Filtro³ Autor ³ Felipe N. Welter      ³ Data ³ 02/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Realiza todos os processos relacionados a filtro de veiculos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.nOpcao - Numero do processo a ser executado       - Obrig.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³M985VISSAI                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M985Filtro(nOpcao)

Do Case
	//0 - Na abertura do Panel de Filtro
	Case nOpcao == 0
		lBTN := .F.
		oPnl11:Show()
		oDeEF:SetFocus()
	//1 - Botao OK
	Case nOpcao == 1
		Processa({|lEnd|MNT985VEI(cDeEF,cAteEF,cTipList)},STR0001)  //"Aguarde... Atualizando Veículos"
		MNT985SEL((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA)
		lBTN := .T.
		aGlbSave := {cDeEF,cAteEF,cTipList}
		oPnl11:Hide()
	//2 - Botao Cancela
	Case nOpcao == 2
		lBTN := .T.
		cDeEF := aGlbSave[1]
		cAteEF := aGlbSave[2]
		cTipList := aGlbSave[3]
		oPnl11:Hide()
	   oListVei:Refresh()
		oPanel1:Refresh()
		oSplitter:Refresh()
		oDlg:Refresh()
Endcase
//Forca a atualizacao do ListVei para correcao de um 'bug'
//que ocorre ao fazer o Hide()
cursorwait();cursorarrow()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985Pesq   ³ Autor ³Felipe N. Welter      ³ Data ³ 03/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a tela para Localizar Veiculo pelo Codigo ou Placa    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.nOpcao - Numero do processo a ser executado       - Obrig.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M985Pesq(nOpcao)

Do Case
	//0 - Na abertura do Panel de Pesquisa
	Case nOpcao == 0
		lBTN := .F.
		cPesqEF := If(lMultEmp,cPesqEF,(cTRBVei)->FILIAL)
		cBoxEF:= If(cCombo==aCombo[1],(cTRBVei)->CODBEM,(cTRBVei)->PLACA)
		oPnl12:Show()
		oBoxEF:SetFocus()
		dbSelectArea("SM0")
	//1 - Botao OK
	Case nOpcao == 1
		aVei := MNT985PESQ(cCombo,If(lMultEmp,"",cPesqEF),cBoxEF)
		If aVei != NIL

			//Carrega ultima/corrente viagem em aTRAVEL
			aTRAVEL := If(lMVROTAS,M985Viagem(aVei[3],aVei[2],aVei[1]),{})

			If lENTRADA .And. lSAIDA
				lENTRADA := .F.
				lSAIDA := .F.
				MNTA985CNS(1)
			ElseIf lENTRADA
				If MNT985ENT(3)
					MNT985SEL((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA)
				EndIf
				lENTRADA := .F.
			ElseIf lSAIDA
				If MNT985SAI(3)
					MNT985SEL((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA)
				EndIf
				lSAIDA := .F.
			Else
				MNT985SEL(aVei[3],aVei[2],aVei[1])
			EndIf
		Else
			MsgInfo(STR0117,STR0062)  //"Veículo não localizado!"##"Atenção"
		EndIf
		lBTN := .T.
		oPnl12:Hide()
		dbSelectArea("SM0")
		Set Filter To
	//2 - Botao Cancela
	Case nOpcao == 2
		lENTRADA := .F.
		lSAIDA := .F.
		lBTN := .T.
		oPnl12:Hide()
EndCase
//Forca a atualizacao do ListVei para correcao de um 'bug'
//que ocorre ao fazer o Hide()
cursorwait();cursorarrow()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT985PESQ³ Autor ³ Felipe N. Welter      ³ Data ³ 05/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pesquisa e posiciona um veiculo no listbox de veiculos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cCrit - Criterio para pesquisa (um dos contidos em aCombo)³±±
±±³          ³2.cEmpFil - Empresa                                         ³±±
±±³          ³3.cCont - Conteudo                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT985PESQ(cCrit,cEmpFil,cCont)
/*
Se for MultiEmpresa pesquisa direto pelo codigo do bem
Se nao for, pesquisa por filial+codbem [(xFilial("ST9").or.cPesqEF)]
*/
Local lAchou := .F.
Local aRet := NIL

dbSelectArea(cTRBVei)
nRec := RecNo()

If cCrit == aCombo[1] //CODIGO
	nIND := If(lMultEmp,02,01)
	cCON := If(lMultEmp,cCont,cEmpFil+cCont)
	dbSelectArea(cTRBVei)
	dbSetOrder(nIND)
	If dbSeek(cCON)
		lAchou := .T.
	EndIf
ElseIf cCrit == aCombo[2] //PLACA
	dbSelectArea(cTRBVei)
	dbSetOrder(04)
	If dbSeek(cCont)
		lAchou := .T.
	EndIf
EndIf

If lAchou
	aRet := {(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}
Else
	dbGoTo(nRec)
EndIf

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT985ENT ³ Autor ³ Felipe N. Welter      ³ Data ³ 05/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Entrada de Veiculos                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT985ENT(nOpcX)

Local lRet := .T.
Local aOldNgBtn := ACLONE(aNgButton)
Local lAbriuOS := .F.
Local cOldEmp := cEmpAnt

//Variaveis para NGCAD01 (TTI)
Private cCADASTRO := Oemtoansi(STR0118)  //"[Controle de Portaria] - Entrada de Veículo"
Private aRELAC := {}
Private aVARNAO := {}
Private aCHOICE := {}
Private bNGGRAVA := {|| GravEnt985()}
Private aNgButton := {{"PARAMETROS" ,{||lAbriuOS := MNT985IOS()},STR0119,STR0120}} //"Abrir O.S. Corretiva"##"Abrir O.S."
Private cROTA := ""
Private nOpc := nOpcX  //variavel acessivel pelos PE's
Private vDadoAtu := {}

//Variaveis para contadores
Private cHORCON1 := cHORCON2 := '  :  '
Private TIPOACOM := TIPOACOM2 := .F.
Private lCHKCON1 := lCHKCON2 := .F.

//Prepara ALIAS's
NGPrepTBL({{"ST9"},{"STP"},{"TPE"},{"TPP"},{"TQS"},{"TT8"},{"STZ"}},(cTRBVei)->EMPRESA)

//WHEN dos campos de Contador
dbSelectArea("ST9")
dbSetOrder(01)
dbSeek((cTRBVei)->FILIAL+(cTRBVei)->CODBEM)
TIPOACOM := If(ST9->T9_TEMCONT = "S",.T.,.F.)
dbSelectArea("TPE")
dbSetOrder(01)
TIPOACOM2 := If(dbSeek(NGTROCAFILI("TPE",(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA)+(cTRBVei)->CODBEM),.T.,.F.)

If nOpcX != 3
	dbSelectArea("TTI")
	dbGoTo((cTRBES)->RECNUM)
	If !TIPOACOM2
		vDadoAtu := {If(NGSX2MODO("STP")=="E",TTI->TTI_FILVEI,xFilial("STP")),TTI->TTI_EMPVEI,TTI->TTI_FILVEI,TTI->TTI_CODVEI,DTOS(TTI->TTI_DTENT),TTI->TTI_HRENT,TTI->TTI_POS1EN}
	Else
		vDadoAtu := {If(NGSX2MODO("STP")=="E",TTI->TTI_FILVEI,xFilial("STP")),TTI->TTI_EMPVEI,TTI->TTI_FILVEI,TTI->TTI_CODVEI,DTOS(TTI->TTI_DTENT),TTI->TTI_HRENT,TTI->TTI_POS1EN,TTI->TTI_POS2EN}
	EndIf
EndIf

//WHEN dos campos de Rota/Escala
If lMVROTAS
	lROTA := .F.
	lESCALA := If(Empty(aTRAVEL) .Or. (nOpcX != 3), .F. , .T. ) //primeira Entrada
EndIf

If nOpcX == 3
	aAdd(aRELAC,{"TTI_EMPMOV","SM0->M0_CODIGO"})
	aAdd(aRELAC,{"TTI_FILMOV","FWCodFil()"})
	aAdd(aRELAC,{"TTI_EMPVEI","(cTRBVei)->EMPRESA"})
	aAdd(aRELAC,{"TTI_FILVEI","(cTRBVei)->FILIAL"})
	aAdd(aRELAC,{"TTI_CODVEI","(cTRBVei)->CODBEM"})
	aAdd(aRELAC,{"TTI_DTENT","Date()"})
	aAdd(aRELAC,{"TTI_HRENT","Time()"})
	aAdd(aRELAC,{"TTI_TIPMOV","'1'"})
	aAdd(aRELAC,{"TTI_POS1EN","ST9->T9_POSCONT"})
	aAdd(aRELAC,{"TTI_POS2EN","TPE->TPE_POSCON"})
EndIf

aAdd(aRELAC,{"TTI_USUENT","SubStr(cUserName,1,25)"})

//seleciona dados referente a movimentacao anterior
If nOpcX == 3
	dData := dDataBase
	cHora := Substr(Time(),1,5)
	aUltTTI := M985UltTTI((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA,1,{"TTI_ROTAEN","TTI_ESCENT"},dData,cHora,1)
	aNxtTTI := M985UltTTI((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA,1,{"TTI_ROTAEN","TTI_ESCENT"},dData,cHora,2)
	If Empty(aUltTTI) .And. !Empty(aNxtTTI)
		ShowHelpDlg("INVALIDO",{"Data/hora é anterior ao intervalo de movimentações.",""},2,{"Altere data/hora maiores que a entrada inicial.",""},2)
		lRet := .F.
	EndIf
EndIf

//If !NGIFDBSEEK("TTI",(cTRBVei)->EMPRESA+(cTRBVei)->FILIAL+(cTRBVei)->CODBEM,3)
If lMVROTAS
	If nOpcX == 3 .And. Empty(aTRAVEL)
		aAdd(aRELAC,{"TTI_ROTAEN","cMVEntIn"})
		aAdd(aRELAC,{'TTI_OBSENT',"'ENTRADA INICIAL NO SISTEMA'+Space(TAMSX3('TTI_OBSENT')[1]-25)"})
		aAdd(aRELAC,{'TTI_ESCENT',"'000'"})
		aAdd(aRELAC,{'TTI_DESESC',"NGRETSX3BOX('TTS_TIPESC','4')"})
	Else

		cROTA := If(nOpcX == 3 .Or. nOpcX == 4,aTRAVEL[1,4],TTI->TTI_ROTAEN)

		aAdd(aRELAC,{"TTI_ROTAEN","cROTA"})

		nIndic := If(lMultEmp,06,05)
		cChave := If(!lMultEmp,SM0->M0_CODIGO+xFilial("TTI"),"")+cROTA+;
					If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO)+;
					If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL)
		cChave1 := If(!Empty(NGSEEK('TTS',cChave,nIndic,'TTS_DESCRI')) .And. NGSEEK('TTS',cChave,nIndic,'TTS_TIPESC') != "1",;
		           cChave,SubStr(cChave,1,Len(cChave)-2-Len(TTS->TTS_FILESC))+Replicate('0',Len(TTS->TTS_FILESC)))
		aAdd(aRELAC,{'TTI_ESCENT',"If(cROTA==cMVEntIn,'000',NGSEEK('TTS',cChave1,nIndic,'TTS_CODIGO'))"})
		aAdd(aRELAC,{'TTI_DESESC',"If(cROTA==cMVEntIn,NGRETSX3BOX('TTS_TIPESC','4'),NGSEEK('TTS',cChave1,nIndic,'TTS_DESCRI'))"})
	EndIf
EndIf

aAdd(aVARNAO,'TTI_ROTASA')
aAdd(aVARNAO,'TTI_ESCSAI')
aAdd(aVARNAO,'TTI_MOTSAI')
aAdd(aVARNAO,'TTI_DTSAI')
aAdd(aVARNAO,'TTI_HRSAI')
aAdd(aVARNAO,'TTI_POS1SA')
aAdd(aVARNAO,'TTI_POS2SA')
aAdd(aVARNAO,'TTI_OBSSAI')
aAdd(aVARNAO,'TTI_USUENT')
aAdd(aVARNAO,'TTI_USUSAI')
If !lMVROTAS
	aAdd(aVARNAO,'TTI_ROTAEN')
	aAdd(aVARNAO,'TTI_DESROT')
	aAdd(aVARNAO,'TTI_ESCENT')
	aAdd(aVARNAO,'TTI_DESESC')
EndIf

// Ponto de Entrada que ao ser executado vai apresentar em tela o campo criado de Entrada.
If ExistBlock("MNTA9858")
	ExecBlock("MNTA9858",.F.,.F.,{lENTRADA,lSAIDA,{(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}})
EndIf

//Valida se pode realizar a ENTRADA
If nOpcX == 3
	If (cTRBVei)->TIPMOV == "1"
		NGDBAREAORDE("TTI",01)
		dbSeek(xFilial("TTI")+(cTRBVei)->EMPTTI+(cTRBVei)->FILTTI+(cTRBVei)->EMPRESA+(cTRBVei)->FILIAL+(cTRBVei)->CODBEM+"1")
		cMsg := STR0121+AllTrim(TTI->TTI_CODVEI)+", "+CHR(13)  //"Não é possível cadastrar uma entrada para o veículo "
		cMsg += STR0122+CHR(13)+CHR(13)  //"pois já existe uma entrada informada no sistema."
		cMsg += STR0123+CHR(13)  //"Entrada realizada em: "
		cMsg += STR0049+": "+DTOC(TTI->TTI_DTENT)+CHR(13)  //"Data"
		cMsg += STR0050+": "+TTI->TTI_HRENT+CHR(13)+CHR(13)  //"Hora"
		cMsg += STR0124  //"Deseja visualizar esse registro?"
		If MsgNoYes(cMsg,STR0062)  //"Atenção"
			aCHOICE := NGCAMPNSX3("TTI",aVARNAO)
			aAdd(aCHOICE,'NOUSER')  //mantem apenas campos de usuario de aCHOICE
			MNT985LUPA("TTI")
		EndIf
		lRet := .F.
	EndIf
ElseIf nOpcX == 5
	//nao pode haver saida associada
	If TTI->TTI_TIPMOV == '2'
		ShowHelpDlg("INVALIDO",{STR0177,""},2,{STR0178,""},2)  //"Não é possível excluir entrada com saída associada."##"Realize a exclusão da saída anteriormente."
		lRet := .F.
	EndIf
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PE para tratamento de variaveis antes da montagem da tela             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("MNTA9852")
		U_MNTA9852({lENTRADA,lSAIDA,{(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}})
		//-> Permite a inclusao de variaveis por _SetOwnerPrvt
		//ExecBlock("MNTA9852",.F.,.F.,{lENTRADA,lSAIDA,{(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}})
	EndIf
	aCHOICE := NGCAMPNSX3("TTI",aVARNAO)
	aAdd(aCHOICE,'NOUSER')  //mantem apenas campos de usuario de aCHOICE
	//Realiza a ENTRADA
	If nOpcX == 3
		SetInclui()
	ElseIf nOpcX == 4
		SetAltera()
	EndIf
	If nOpcX <> 3
		dbSelectArea( "TTI" )
		dbSetOrder( 1 )
		dbSeek( xFilial( "TTI" ) + (cTRBVei)->EMPTTI + (cTRBVei)->FILTTI + (cTRBVei)->EMPRESA + (cTRBVei)->FILIAL +;
			(cTRBVei)->CODBEM + (cTRBVei)->TIPMOV )
	EndIf
	lRet := ( NGCAD01("TTI",Recno(),nOpcX) > 0)

	//Exclui registros de exclusao para manter base de dados consistente
	If lRet .And. nOpcX == 5
		cQuery := ""
		cQuery += "DELETE FROM "+RetSqlName("TTI")
		cQuery += " WHERE TTI_CODVEI = '"+(cTRBVei)->CODBEM+"' AND TTI_EMPVEI = '"+(cTRBVei)->EMPRESA+"' AND TTI_FILVEI = '"+(cTRBVei)->FILIAL+"'"
		cQuery += " AND D_E_L_E_T_ = '*'"
		TcSqlExec(cQuery)
	EndIf

	INCLUI := .F.
	ALTERA := .F.
EndIf

//Retorna ALIAS's original
NGPrepTBL({{"ST9"},{"STP"},{"TPE"},{"TPP"},{"TQS"},{"TT8"},{"STZ"}},cOldEmp)
aNgButton := ACLONE(aOldNgBtn)

Return (lRet .Or. lAbriuOS) //retorno indica se deve atualizar browse

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT985SAI ³ Autor ³ Felipe N. Welter      ³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Saida de Veiculos                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT985SAI(nOpcX)

Local lRet := .T.
Local aOldNgBtn := ACLONE(aNgButton)
Local cOldEmp := cEmpAnt
Local dData, cHora

//Variaveis para NGCAD01 (TTI)
Private cCADASTRO := Oemtoansi(STR0125)  //"[Controle de Portaria] - Saída de Veículo"
Private aRELAC := {}
Private aVARNAO := {}
Private aCHOICE := {}
Private bNGGRAVA := {|| GravSai985()}
Private INCLUI := .F.
Private aNgButton := {}
Private nOpc := nOpcX  //Variavel acessivel pelos PE's

//Variaveis para contadores
Private cHORCON1 := cHORCON2 := '  :  '
Private TIPOACOM := TIPOACOM2 := .F.
Private lCHKCON1 := lCHKCON2 := .F.

//Prepara ALIAS's
NGPrepTBL({{"ST9"},{"STP"},{"TPE"},{"TPP"},{"TQS"},{"TT8"},{"STZ"}},(cTRBVei)->EMPRESA)

//WHEN dos campos de Contador
dbSelectArea("ST9")
dbSetOrder(01)
dbSeek((cTRBVei)->FILIAL+(cTRBVei)->CODBEM)
TIPOACOM := If(ST9->T9_TEMCONT = "S",.T.,.F.)
dbselectarea("TPE")
dbsetorder(01)
TIPOACOM2 := If(dbSeek(NGTROCAFILI("TPE",(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA)+(cTRBVei)->CODBEM),.T.,.F.)

If nOpcX != 3
	dbSelectArea("TTI")
	dbGoTo((cTRBES)->RECNUM)
	If !TIPOACOM2
		vDadoAtu := {If(NGSX2MODO("STP")=="E",TTI->TTI_FILVEI,xFilial("STP")),TTI->TTI_EMPVEI,TTI->TTI_FILVEI,TTI->TTI_CODVEI,DTOS(TTI->TTI_DTSAI),TTI->TTI_HRSAI,TTI->TTI_POS1SA}
	Else
		vDadoAtu := {If(NGSX2MODO("STP")=="E",TTI->TTI_FILVEI,xFilial("STP")),TTI->TTI_EMPVEI,TTI->TTI_FILVEI,TTI->TTI_CODVEI,DTOS(TTI->TTI_DTSAI),TTI->TTI_HRSAI,TTI->TTI_POS1SA,TTI->TTI_POS2SA}
	EndIf
EndIf

//seleciona dados referente a movimentacao anterior
dData := If(nOpcX==3,dDataBase,TTI->TTI_DTSAI)
cHora := If(nOpcX==3,Substr(Time(),1,5),TTI->TTI_HRSAI)
aUltTTI := M985UltTTI((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA,1,{"TTI_ROTAEN","TTI_ESCENT"},dData,cHora,1)
aNxtTTI := M985UltTTI((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA,1,{"TTI_ROTAEN","TTI_ESCENT"},dData,cHora,2)
If Empty(aUltTTI) .And. !Empty(aNxtTTI) .And. nOpcX <> 2
	ShowHelpDlg("INVALIDO",{STR0183,""},2,{STR0184,""},2) //"Data/hora é anterior ao intervalo de movimentações."##"Altere data/hora maiores que a entrada inicial."
	lRet := .F.
EndIf

//WHEN dos campos de Rota/Escala
If lRet .And. !Empty(aTRAVEL) //em decorrencia de lMVROTAS

	If !Empty(aUltTTI)
		nIndic := If(lMultEmp,02,01)
		cChave := If(!lMultEmp,SM0->M0_CODIGO+xFilial("TTI"),"")+aUltTTI[5]+aUltTTI[6]
		aAdd(aUltTTI,NGSEEK("TTS",cChave,nIndic,"TTS_TIPESC"))
		lROTA := If(aUltTTI[5] == cMVEntIn .Or. aUltTTI[7] == "3", .T. , .F. ) //Entrada Inicial .Or. Fim de Viagem
		lESCALA := .F.
	Else
		lROTA := .T.
		lESCALA := .F.
	EndIF

	//Se a rota ja estiver sendo usada em outra movimentacao da mesma viagem, nao permite alterar
	If lRet .And. nOpcX != 3
		aNxtTTI := M985UltTTI((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA,1,{"TTI_ROTAEN","TTI_ESCENT"},dData,cHora,2)
		lROTA := !Empty(aNxtTTI) .And. TTI->TTI_ROTASA != aNxtTTI[5]
	EndIf

	If lRet .And. !lROTA
		If nOpcX != 3
			nIndiS := If(lMultEmp,02,01)
			cChavS := If(!lMultEmp,SM0->M0_CODIGO+xFilial("TTI"),"")+TTI->TTI_ROTASA+TTI->TTI_ESCSAI
			aAdd(aRELAC,{"TTI_DESESC","NGSEEK('TTS',cChavS,nIndiS,'TTS_DESCRI')"})
		Else
			aAdd(aRELAC,{"TTI_ROTASA","aUltTTI[5]"})
			aAdd(aRELAC,{"TTI_ESCSAI","TTI->TTI_ESCENT"})
			nIndiS := If(lMultEmp,02,01)
			cChavS := If(!lMultEmp,SM0->M0_CODIGO+xFilial("TTI"),"")+aUltTTI[5]+aUltTTI[6]
			aAdd(aRELAC,{"TTI_DESESC","NGSEEK('TTS',cChavS,nIndiS,'TTS_DESCRI')"})
		EndIf
	EndIf
EndIf

If lRet .And. nOpcX == 3
	aAdd(aRELAC,{"TTI_DTSAI","dDataBase"})
	aAdd(aRELAC,{"TTI_HRSAI","Time()"})
	aAdd(aRELAC,{"TTI_TIPMOV","'2'"})
	aAdd(aRELAC,{"TTI_POS1SA","ST9->T9_POSCONT"})
	aAdd(aRELAC,{"TTI_POS2SA","TPE->TPE_POSCON"})
EndIf

aAdd(aRELAC,{"TTI_USUSAI","SubStr(cUserName,1,25)"})

aAdd(aVARNAO,'TTI_ROTAEN')
aAdd(aVARNAO,'TTI_ESCENT')
aAdd(aVARNAO,'TTI_MOTENT')
aAdd(aVARNAO,'TTI_DTENT')
aAdd(aVARNAO,'TTI_HRENT')
aAdd(aVARNAO,'TTI_POS1EN')
aAdd(aVARNAO,'TTI_POS2EN')
aAdd(aVARNAO,'TTI_OBSENT')
aAdd(aVARNAO,'TTI_USUENT')
aAdd(aVARNAO,'TTI_USUSAI')
If !lMVROTAS
	aAdd(aVARNAO,'TTI_ROTASA')
	aAdd(aVARNAO,'TTI_DESROT')
	aAdd(aVARNAO,'TTI_ESCSAI')
	aAdd(aVARNAO,'TTI_DESESC')
EndIf

// Ponto de Entrada que ao ser executado vai apresentar em tela o campo criado de saída.
If ExistBlock("MNTA9858")
	ExecBlock("MNTA9858",.F.,.F.,{lENTRADA,lSAIDA,{(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}})
EndIf

If lRet
	If nOpcX == 3
		dbSelectArea((cTRBOS))
		If Eof() .Or. (!Eof() .And. (cTRBOS)->CODBEM != (cTRBVei)->CODBEM)
			MNT985SEL((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA)
		EndIf

		If (cTRBVei)->BLOQPT == "T"
			MsgAlert(STR0126+CHR(13)+;  //"Existe pelo menos um Servico / Sintoma / Etapa nas Ordens de Servico"
						 STR0127,STR0128)  //"que bloqueia a saida deste veículo!"##"Bloqueio de Saída"
			lRet := .F.
		EndIf

		//Ponto de entrada para disconciderar a validação de documentos vencidos
		If ExistBlock("MNTA985D")
			lRet := ExecBlock("MNTA985D",.F.,.F.,{lENTRADA,lSAIDA,{(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}})
		ElseIf lRet //Valida documentos vencidos
			lRet := M985TS2VEN((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA)
		EndIf

	ElseIf nOpcX == 5
		//nao pode haver entrada pendente no sistema
		cAliasQry := GetNextAlias()
		cQuery := "SELECT * FROM "+RetSQLName("TTI")
		cQuery += " WHERE TTI_CODVEI = '"+(cTRBVei)->CODBEM+"' AND TTI_FILVEI = '"+(cTRBVei)->FILIAL+"' AND TTI_EMPVEI = '"+(cTRBVei)->EMPRESA+"'"
		cQuery += " AND TTI_TIPMOV = '1' AND D_E_L_E_T_ <> '*'"
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		If (cAliasQry)->(!Eof())
			ShowHelpDlg("INVALIDO",{STR0179,""},2,{STR0180,""},2)  //"Não é possível excluir saída se houver entrada pendente para o bem."##"Conclua as operações de entrada/saída pendentes."
			lRet := .F.
		EndIf
		(cAliasQry)->(dbCloseArea())

		//quando usa rotas, so pode excluir se for a saida mais recente
		If lRet .And. lMVROTAS
			aNxtTTI := M985UltTTI((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA,1,{"TTI_ROTAEN","TTI_ESCENT"},TTI->TTI_DTSAI,TTI->TTI_HRSAI,2)
			If !Empty(aNxtTTI)
				ShowHelpDlg("INVALIDO",{STR0181,""},2,{STR0182,""},2)  //"Não é possível excluir saída em viagem já iniciada."##"Necessário excluir movimentações posteriores a essa saída."
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

//Valida se pode realizar a SAIDA
If nOpcX == 3
	If lRet
		If (cTRBVei)->TIPMOV == "1"
			NGDBAREAORDE("TTI",01)
			If dbSeek(xFilial("TTI")+(cTRBVei)->EMPTTI+(cTRBVei)->FILTTI+(cTRBVei)->EMPRESA+(cTRBVei)->FILIAL+(cTRBVei)->CODBEM+"1")
				If (TTI->TTI_EMPMOV != cEmpAnt .Or. TTI->TTI_FILMOV != cFilAnt)
					ShowHelpDlg("INVALIDO",{STR0129,""},2,;  //"Empresa/Filial correntes não correspondem à última entrada do veículo."
					{STR0130,"("+TTI->TTI_EMPMOV+" - "+AllTrim(NGSEEKSM0(TTI->TTI_EMPMOV+TTI->TTI_FILMOV,{"M0_NOMECOM"})[1])+" / "+;  //"O reporte deve ser feito em: "
					TTI->TTI_FILMOV+" - "+AllTrim(NGSEEKSM0(TTI->TTI_EMPMOV+TTI->TTI_FILMOV,{"M0_NOME"})[1])+")"},2)
					lRet := .F.
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ PE para tratamento de variaveis antes da montagem da tela             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ExistBlock("MNTA9852")
						U_MNTA9852({lENTRADA,lSAIDA,{(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}})
						//-> Permite a inclusao de variaveis por _SetOwnerPrvt
						//ExecBlock("MNTA9852",.F.,.F.,{lENTRADA,lSAIDA,{(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}})
					EndIf
					aCHOICE := NGCAMPNSX3("TTI",aVARNAO)
					aAdd(aCHOICE,'NOUSER')  //mantem apenas campos de usuario de aCHOICE
					//Realiza a SAIDA
					SetAltera()
					nRet := NGCAD01("TTI",Recno(),4)
					lRet := (nRet > 0)
					INCLUI := .F.
					ALTERA := .F.
				EndIf
			EndIf
		Else
			lRet := .F.
			cMsg := STR0131+AllTrim((cTRBVei)->CODBEM)+", "+CHR(13)  //"Não é possível informar uma saida para o veículo "
			cMsg += STR0132  //"pois não existe uma entrada pendente no sistema. "
			If (cTRBVei)->TIPMOV == "2"
				NGDBAREAORDE("TTI",01)
				dbSeek(xFilial("TTI")+(cTRBVei)->EMPTTI+(cTRBVei)->FILTTI+(cTRBVei)->EMPRESA+(cTRBVei)->FILIAL+(cTRBVei)->CODBEM+"2")
				cMsg += STR0133+CHR(13)  //"Última saída realizada em: "
				cMsg += STR0049+": "+DTOC(TTI->TTI_DTSAI)+CHR(13)  //"Data"
				cMsg += STR0050+": "+TTI->TTI_HRSAI+CHR(13)+CHR(13)  //"Hora"
				cMsg += STR0124 //"Deseja visualizar esse registro?"
				If MsgNoYes(cMsg,STR0062)  //"Atenção"
					aCHOICE := NGCAMPNSX3("TTI",aVARNAO)
					aAdd(aCHOICE,'NOUSER')  //mantem apenas campos de usuario de aCHOICE
					MNT985LUPA("TTI")
				EndIf
			Else
				MsgAlert(cMsg,STR0062)  //"Atenção"
			EndIf
		EndIf
	EndIf
Elseif lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PE para tratamento de variaveis antes da montagem da tela             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("MNTA9852")
		U_MNTA9852({lENTRADA,lSAIDA,{(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}})
		//-> Permite a inclusao de variaveis por _SetOwnerPrvt
		//ExecBlock("MNTA9852",.F.,.F.,{lENTRADA,lSAIDA,{(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}})
	EndIf
	aCHOICE := NGCAMPNSX3("TTI",aVARNAO)
	aAdd(aCHOICE,'NOUSER')  //mantem apenas campos de usuario de aCHOICE
	//Realiza a SAIDA
	If nOpcX != 2 .And. nOpcX != 5
		SetAltera()
		nRet := NGCAD01("TTI",Recno(),4)
	Else
		dbSelectArea( "TTI" )
		dbSetOrder( 2 )
		dbSeek( (cTRBES)->EMPST9 + (cTRBES)->FILST9 + (cTRBES)->EMPTTI + (cTRBES)->FILTTI + DTOS((cTRBES)->DTMOV) + (cTRBES)->HRMOV )
		nRet := NGCAD01("TTI",Recno(),2)
	EndIf
	lRet := (nRet > 0)
	INCLUI := .F.
	ALTERA := .F.
EndIf

If nOpcX == 5 .And. lRet
	RecLock("TTI",.F.)
	TTI->TTI_TIPMOV := '1'
	TTI->TTI_DTSAI  := CTOD("")
	TTI->TTI_HRSAI  := ''
	TTI->TTI_MOTSAI := ''
	TTI->TTI_ROTASA := ''
	TTI->TTI_ESCSAI := ''
	TTI->TTI_POS1SA := 0
	TTI->TTI_POS2SA := 0
	TTI->TTI_OBSSAI := ''
	TTI->TTI_USUSAI := ''
	MsUnLock("TTI")
EndIf

//Retorna ALIAS's original
NGPrepTBL({{"ST9"},{"STP"},{"TPE"},{"TPP"},{"TQS"},{"TT8"},{"STZ"}},cOldEmp)
aNgButton := ACLONE(aOldNgBtn)

Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GravEnt985³ Autor ³Felipe N. Welter       ³ Data ³ 11/05/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Faz a consistencia antes de gravar a entrada do Veículo     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GravEnt985()

Local lRet := .T.
Local cAliasQry := GetNextAlias()

If nOpc == 3 .Or.;
	(nOpc == 4 .And. (M->TTI_DTENT != TTI->TTI_DTENT .Or.;
						M->TTI_HRENT != TTI->TTI_HRENT))

	If nOpc == 3
		lRet := M985DtHr("TTI_DTENT")
	EndIf

	If lRet
		cQuery := "SELECT TTI.TTI_EMPVEI, TTI.TTI_CODVEI, TTI.TTI_FILIAL, TTI.TTI_HRENT, TTI.TTI_DTENT, TTI.TTI_HRSAI, TTI.TTI_DTSAI "
		cQuery += " FROM "+RetSQLName("TTI")+" TTI"
		cQuery += " WHERE"
		cQuery += " '"+DTOS(M->TTI_DTENT)+If(Len(M->TTI_HRENT)>5,SubStr(M->TTI_HRENT,1,5),M->TTI_HRENT)+"' >= (TTI.TTI_DTENT||TTI.TTI_HRENT)"
		cQuery += " AND '"+DTOS(M->TTI_DTENT)+If(Len(M->TTI_HRENT)>5,SubStr(M->TTI_HRENT,1,5),M->TTI_HRENT)+"' <= (TTI.TTI_DTSAI||TTI.TTI_HRSAI)"
		cQuery += " AND TTI.TTI_CODVEI = '"+(cTRBVei)->CODBEM+"' AND TTI.TTI_EMPVEI = '"+(cTRBVei)->EMPRESA+"' AND TTI.TTI_FILVEI = '"+(cTRBVei)->FILIAL+"'"
		If nOpc != 3
			cQuery += " AND R_E_C_N_O_ <> '"+cValToChar(TTI->(RecNo()))+"'"
		EndIf
		cQuery += " AND TTI.D_E_L_E_T_ <> '*'"

		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

		//Verifica se o veiculo esta disponivel
		dbSelectArea(cAliasQry)
		dbGoTop()
		If !Eof()
			cMsg := STR0134+CHR(13)  //"O veículo já possui uma entrada para o intervalo de tempo:"
			cMsg += STR0010+": "+DTOC(STOD((cAliasQry)->TTI_DTENT))+STR0135+(cAliasQry)->TTI_HRENT+CHR(13)  //"Entrada"##" às "
			cMsg += STR0011+": "+DTOC(STOD((cAliasQry)->TTI_DTSAI))+STR0135+(cAliasQry)->TTI_HRSAI  //"Saida"##" às "
			MsgInfo(cMsg,STR0062)  //"Atenção"
			lRet := .F.
		EndIf
	EndIf
EndIf

If lRet .And. nOpc == 3
	//CONSISTENCIA DOS CONTADORES
	dbSelectArea("TTI")
	If lRet
		If TIPOACOM .And. !lCHKCON1
			If M->TTI_POS1EN > 0
				lRet := M985CCO(M->TTI_CODVEI,M->TTI_POS1EN,M->TTI_DTENT,M->TTI_HRENT,M->TTI_FILVEI,1,.T.)
			Else
				MsgInfo(STR0136,STR0062)  //"Contador 1 é obrigatório!"##"Atenção"
				lRet := .F.
			EndIf
		EndIf

		If lRet .And. TIPOACOM2 .And. !lCHKCON2
			If M->TTI_POS2EN > 0
				lRet := M985CCO(M->TTI_CODVEI,M->TTI_POS2EN,M->TTI_DTENT,M->TTI_HRENT,M->TTI_FILVEI,2,.T.)
			Else
				MsgInfo(STR0137,STR0062)  //"Contador 2 é obrigatório!"##"Atenção"
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PE para validacoes de cliente na entrada/saida de veiculos            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	BEGIN TRANSACTION

	If lRet
		If ExistBlock("MNTA9855")
			lRet := ExecBlock("MNTA9855",.F.,.F.,{lENTRADA,lSAIDA,{(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}})
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PE para gravar reporte de contador especifico                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If ExistBlock("MNTA9857")
			lRet := ExecBlock("MNTA9857",.F.,.F.,{lENTRADA,lSAIDA,{(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}})
		Else
			lRet := M985RetCN(1)
		EndIf
	EndIf

	If !lRet
		//END TRANSACTION
	//Else
		DisarmTransaction()
	EndIf
	END TRANSACTION
EndIf

Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GravSai985³ Autor ³Felipe N. Welter       ³ Data ³ 11/05/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Faz a consistencia antes de gravar a saida do Veiculo       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GravSai985()

Local lRet := .T.

//CONSISTENCIA DOS CONTADORES
dbSelectArea("TTI")
If nOpc == 3

	lRet := M985DtHr("TTI_DTSAI")

	//Se chamado pelo botão de Inclusão Histórico Retroativo
	//Efetua cosistências necessarias.
	If IsInCallStack("MNT985HRET")
		lRet := fVldIncHis()
	EndIf

	If lRet
		If TIPOACOM .And. !lCHKCON1
			If M->TTI_POS1SA > 0
				lRet := M985CCO(M->TTI_CODVEI,M->TTI_POS1SA,M->TTI_DTSAI,M->TTI_HRSAI,M->TTI_FILVEI,1,.T.)
			Else
				MsgInfo(STR0136,STR0062)  //"Contador 1 é obrigatório!"##"Atenção"
				lRet := .F.
			EndIf
		EndIf

		If lRet .And. TIPOACOM2 .And. !lCHKCON2
			If M->TTI_POS2SA > 0
				lRet := M985CCO(M->TTI_CODVEI,M->TTI_POS2SA,M->TTI_DTSAI,M->TTI_HRSAI,M->TTI_FILVEI,2,.T.)
			Else
				MsgInfo(STR0137,STR0062)  //"Contador 2 é obrigatório!"##"Atenção"
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PE para validacoes de cliente na entrada/saida de veiculos            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	BEGIN TRANSACTION

	If lRet
		If ExistBlock("MNTA9855")
			lRet := ExecBlock("MNTA9855",.F.,.F.,{lENTRADA,lSAIDA,{(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}})
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PE para gravar reporte de contador especifico                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If ExistBlock("MNTA9857")
			lRet := ExecBlock("MNTA9857",.F.,.F.,{lENTRADA,lSAIDA,{(cTRBVei)->EMPRESA,(cTRBVei)->FILIAL,(cTRBVei)->CODBEM}})
		Else
			lRet := M985RetCN(2)
		EndIf
	EndIf

	If !lRet
		//END TRANSACTION
	//Else
		DisarmTransaction()
	EndIf
	END TRANSACTION
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985RetCN ³ Autor ³Felipe Nathan Welter   ³ Data ³ 15/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Realiza gravacao/alteracao/exclusao de contador pelo CDP    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cTipMov - Tipo de Movimentacao (1=Entrada;2=Saida)   -Obrg³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M985RetCN(nTipMov)

	Local cGERAPREV := AllTrim(GETMv("MV_NGGERPR"))
	Local lRet1Cont := .F.
	Local lRet2Cont := .F.
	Local vTTIArr := {}

	If nTipMov == 1  //entrada
		vTTIArr := {M->TTI_DTENT,M->TTI_HRENT,M->TTI_POS1EN,M->TTI_POS2EN}
	ElseIf nTipMov == 2 // saida
		vTTIArr := {M->TTI_DTSAI,M->TTI_HRSAI,M->TTI_POS1SA,M->TTI_POS2SA}
	EndIf

	//Retorna a filial do Bem no periodo
	cFilBem := M->TTI_FILVEI
	cFROTA985 := M->TTI_CODVEI
	aRetTPN := NgFilTPN(M->TTI_CODVEI,vTTIArr[1]/*dt*/,vTTIArr[2]/*hr*/)
	If !Empty(aRetTPN[1]) .And. !Empty(aRetTPN[2])
		cFilBem  := aRetTPN[1]
	EndIf

	If nOpc == 3
		//GRAVA HISTORICO DE CONTADOR
		If TIPOACOM .And. vTTIArr[3] > 0  //pos1
			NGTRETCON(M->TTI_CODVEI,vTTIArr[1]/*dt*/,vTTIArr[3]/*pos1*/,vTTIArr[2]/*hr*/,1,,.F.,,M->TTI_FILVEI)
			//GERA O.S AUTOMATICA POR CONTADOR
			If (cGERAPREV = "S" .Or. cGERAPREV = "C") .And. (!Empty(vTTIArr[3]))
   				If NGCONFOSAUT(cGERAPREV)
      				NGGEROSAUT(M->TTI_CODVEI,vTTIArr[3])
   				EndIf
			EndIf
		EndIf
		If TIPOACOM2 .And. vTTIArr[4] > 0  //pos2
			NGTRETCON(M->TTI_CODVEI,vTTIArr[1]/*dt*/,vTTIArr[4]/*pos2*/,vTTIArr[2]/*hr*/,2,,.F.,,M->TTI_FILVEI)
			//GERA O.S AUTOMATICA POR CONTADOR
			If (cGERAPREV = "S" .Or. cGERAPREV = "C") .And. (!Empty(vTTIArr[4]))
   				If NGCONFOSAUT(cGERAPREV)
      				NGGEROSAUT(M->TTI_CODVEI,vTTIArr[4])
   				EndIf
			EndIf
		EndIf
	ElseIf nOpc == 4
		Begin Transaction
			If TIPOACOM .And. (vTTIArr[3] <> vDadoAtu[7] .Or.;  //contador 1
									 DTOS(vTTIArr[1])  <> vDadoAtu[5] .Or.;  //data
									 vTTIArr[2]  <> vDadoAtu[6])  //hora
				aARALTC :=  {'STP','STP->TP_FILIAL','STP->TP_CODBEM',;
								 'STP->TP_DTLEITU','STP->TP_HORA','STP->TP_POSCONT',;
								 'STP->TP_ACUMCON','STP->TP_VARDIA','STP->TP_VIRACON'}
				aARABEM := {'ST9','ST9->T9_POSCONT','ST9->T9_CONTACU',;
								'ST9->T9_DTULTAC','ST9->T9_VARDIA'}
				dbSelectArea("STP")
				dbSetOrder(5)
				If dbSeek(xFilial("STP",vDadoAtu[1])+vDadoAtu[4]+vDadoAtu[5]+vDadoAtu[6])
					nDifCont := vTTIArr[3] - STP->TP_POSCONT
					nAcum655 := (STP->TP_ACUMCON - STP->TP_POSCONT) + vTTIArr[3]
					nRECNSTP := Recno()
					lULTIMOP := .T.
					nACUMFIP := 0
					nCONTAFP := 0
					nVARDIFP := 0
					dDTACUFP := CTOD('  /  /  ')
					dbSkip(-1)
					If !Eof() .And. !Bof() .And. &(aARALTC[2]) = xFilial(aARALTC[1],vDadoAtu[1]) .And.;
						&(aARALTC[3]) == vDadoAtu[4]
						nACUMFIP := &(aARALTC[7])
						dDTACUFP := &(aARALTC[4])
						nCONTAFP := &(aARALTC[6])
						nVARDIFP := &(aARALTC[8])
					EndIf
					dbGoTo(nRECNSTP)
					nACUMDEL := STP->TP_ACUMCON
					RecLock("STP",.F.)
					dbDelete()
					MsUnLock("STP")
				  /*	dbSkip()
				  	If Eof() .Or. STP->TP_CODBEM <> vDadoAtu[4]
						dbSkip(-1)
						If vDadoAtu[4] == STP->TP_CODBEM
							RecLock("ST9",.F.)
							ST9->T9_POSCONT += nDifCont
							ST9->T9_CONTACU += nDifCont
							MsUnLock("ST9")
						EndIf
					EndIf */
					MNTA875ADEL(vDadoAtu[4],StoD(vDadoAtu[5]),vDadoAtu[6],1,cFilBem,cFilBem)
				EndIf
				If !MNT985HOD(1,nTipMov)
					DisarmTransaction()
					Return .F.
				EndIf
				If !lVIRADA
					If !NGCHKHISTO(cFROTA985,vTTIArr[1]/*dt*/,vTTIArr[3]/*pos1*/,vTTIArr[2]/*hr*/,1,,.t.,cFilBem)
						DisarmTransaction()
						Return .F.
					EndIf
					If !NGVALIVARD(cFROTA985,vTTIArr[3]/*pos1*/,vTTIArr[1]/*dt*/,vTTIArr[2]/*hr*/,1,.t.,,cFilBem)
						DisarmTransaction()
						Return .F.
					EndIf
					lRet1Cont := .T.
				EndIf
	      EndIf

			If TIPOACOM2 .And. (vTTIArr[4] <> vDadoAtu[8] .Or.; //contador 2
									  DTOS(vTTIArr[1])  <> vDadoAtu[5] .Or.;  //data
									  vTTIArr[2]  <> vDadoAtu[6])  //hora
				aARALTC := {'TPP','TPP->TPP_FILIAL','TPP->TPP_CODBEM',;
				'TPP->TPP_DTLEIT','TPP->TPP_HORA','TPP->TPP_POSCON',;
				'TPP->TPP_ACUMCO','TPP->TPP_VARDIA','TPP->TPP_VIRACO'}
				aARABEM := {'TPE','TPE->TPE_POSCON','TPE->TPE_CONTAC',;
				'TPE->TPE_DTULTA','TPE->TPE_VARDIA'}
				dbSelectArea("TPP")
				dbsetorder(5)
				If dbSeek(xFilial("TPP",vDadoAtu[1])+vDadoAtu[4]+vDadoAtu[5]+vDadoAtu[6])
					nAcu6552 := (TPP->TPP_ACUMCO - TPP->TPP_POSCON) + vTTIArr[4]
					nRECNTPP := Recno()
					lULTIMOP := .T.
					nACUMFIP := 0
					nCONTAFP := 0
					nVARDIFP := 0
					dDTACUFP := CTOD('  /  /  ')
					dbSkip(-1)
					If !Eof() .And. !Bof() .And. &(aARALTC[2]) = xFilial(aARALTC[1],cFilBem) .And.;
						&(aARALTC[3]) == vDadoAtu[4]
						nACUMFIP := &(aARALTC[7])
						dDTACUFP := &(aARALTC[4])
						nCONTAFP := &(aARALTC[6])
						nVARDIFP := &(aARALTC[8])
					EndIf
					dbGoTo(nRECNTPP)
					nACUMDEL := TPP->TPP_ACUMCO
					RecLock("TPP",.F.)
					dbDelete()
					MsUnLock("TPP")
					MNTA875ADEL(vDadoAtu[4],StoD(vDadoAtu[5]),vDadoAtu[6],2,cFilBem,cFilBem)
				EndIf
				If !MNT985HOD(2,nTipMov)
					DisarmTransaction()
					Return .F.
				EndIf
				If !lVIRADA
					If !NGCHKHISTO(cFROTA985,vTTIArr[1]/*dt*/,vTTIArr[4]/*pos2*/,vTTIArr[2]/*hr*/,2,,.t.,cFilBem)
						Return .F.
					EndIf
					If !NGVALIVARD(cFROTA985,vTTIArr[4]/*pos2*/,vTTIArr[1]/*dt*/,vTTIArr[2]/*hr*/,2,.t.,,cFilBem)
						DisarmTransaction()
						Return .F.
					EndIf
					lRet2Cont := .T.
				EndIf
			EndIf
		End Transaction

		If lRet1Cont
			NGTRETCON(cFROTA985,vTTIArr[1]/*dt*/,vTTIArr[3]/*pos1*/,vTTIArr[2]/*hr*/,1,,.F.,,cFilBem)
			//GERA O.S AUTOMATICA POR CONTADOR
			If (cGERAPREV = "S" .Or. cGERAPREV = "C") .And. (!Empty(vTTIArr[3]))
   				If NGCONFOSAUT(cGERAPREV)
      				NGGEROSAUT(M->TTI_CODVEI,vTTIArr[3])
   				EndIf
			EndIf
		EndIf
		If lRet2Cont
			NGTRETCON(cFROTA985,vTTIArr[1]/*dt*/,vTTIArr[4]/*pos2*/,vTTIArr[2]/*hr*/,2,,.F.,,cFilBem)
			//GERA O.S AUTOMATICA POR CONTADOR
			If (cGERAPREV = "S" .Or. cGERAPREV = "C") .And. (!Empty(vTTIArr[3]))
   				If NGCONFOSAUT(cGERAPREV)
      				NGGEROSAUT(M->TTI_CODVEI,vTTIArr[4])
   				EndIf
			EndIf
		EndIf

	ElseIf nOpc == 5

		//Referentes ao primeiro contador
		aARALTC :=  {'STP','STP->TP_FILIAL','STP->TP_CODBEM',;
						 'STP->TP_DTLEITU','STP->TP_HORA','STP->TP_POSCONT',;
						 'STP->TP_ACUMCON','STP->TP_VARDIA','STP->TP_VIRACON'}
		aARABEM := {'ST9','ST9->T9_POSCONT','ST9->T9_CONTACU',;
						 'ST9->T9_DTULTAC','ST9->T9_VARDIA'}
		dbSelectArea(aARALTC[1])
		dbSetOrder(5)
		If dbSeek(xFilial(aARALTC[1],vDadoAtu[1])+vDadoAtu[4]+vDadoAtu[5]+vDadoAtu[6])  //filial+frota+data+hora
			nRECNSTP := RecNo()
			lULTIMOP := .T.
			nACUMFIP := 0
			nCONTAFP := 0
			nVARDIFP := 0
			dDTACUFP := Ctod('  /  /  ')
			cHRACU   := "  :  "
			dbSkip(-1)
			If !Eof() .And. !Bof() .And. &(aARALTC[2]) = xFilial(aARALTC[1],cFilBem) .And.;
				&(aARALTC[3]) = vDadoAtu[4]
				nACUMFIP := &(aARALTC[7])
				dDTACUFP := &(aARALTC[4])
				nCONTAFP := &(aARALTC[6])
				nVARDIFP := &(aARALTC[8])
				cHRACU   := &(aARALTC[5])
			EndIf
			dbGoTo(nRECNSTP)

			nACUMDEL := STP->TP_ACUMCON

			dbSelectArea(aARALTC[1])
			RecLock(aARALTC[1],.F.)
			dbDelete()
			MsUnlock(aARALTC[1])

			MNTA875ADEL(vDadoAtu[4],StoD(vDadoAtu[5]),vDadoAtu[6],1,cFilBem,cFilBem)
			If ExistBlock("NGUTIL4C")
				ExecBlock("NGUTIL4C",.f.,.f.,{vDadoAtu[4],dDTACUFP,cHRACU,nCONTAFP,nACUMFIP})
			EndIf
		EndIf

		//Referentes ao segundo contador
		dbSelectArea("TPE")
		dbSetOrder(1)
		If dbSeek(If(NGSX2MODO("TPE")="E",cFilBem,xFilial("TPE"))+vDadoAtu[4])

			aARALTC := {'TPP','TPP->TPP_FILIAL','TPP->TPP_CODBEM',;
							'TPP->TPP_DTLEIT','TPP->TPP_HORA','TPP->TPP_POSCON',;
							'TPP->TPP_ACUMCO','TPP->TPP_VARDIA','TPP->TPP_VIRACO'}
			aARABEM := {'TPE','TPE->TPE_POSCON','TPE->TPE_CONTAC',;
							'TPE->TPE_DTULTA','TPE->TPE_VARDIA'}
			dbSelectArea(aARALTC[1])
			dbSetOrder(5)
			If dbSeek(xFilial(aARALTC[1],vDadoAtu[1])+vDadoAtu[4]+vDadoAtu[5]+vDadoAtu[6])
				nRECNSTP := RecNo()
				lULTIMOP := .T.
				nACUMFIP := 0
				nCONTAFP := 0
				nVARDIFP := 0
				dDTACUFP := Ctod('  /  /  ')
				cHRACU   := "  :  "
				dbSkip(-1)
				If !Eof() .And. !Bof() .And. &(aARALTC[2]) = xFilial(aARALTC[1],cFilBem) .And.;
					&(aARALTC[3]) = vDadoAtu[4]
					nACUMFIP := &(aARALTC[7])
					dDTACUFP := &(aARALTC[4])
					nCONTAFP := &(aARALTC[6])
					nVARDIFP := &(aARALTC[8])
					cHRACU   := &(aARALTC[5])
				EndIf
				dbGoTo(nRECNSTP)

				nACUMDEL := TPP->TPP_ACUMCO

				dbSelectArea(aARALTC[1])
				RecLock(aARALTC[1],.F.)
				dbDelete()
				MsUnlock(aARALTC[1])

				MNTA875ADEL(vDadoAtu[4],StoD(vDadoAtu[5]),vDadoAtu[6],2,cFilBem,cFilBem)
				If ExistBlock("NGUTIL4C")
					ExecBlock("NGUTIL4C",.f.,.f.,{vVDadoE[1],dDTACUFP,cHRACU,nCONTAFP,nACUMFIP})
				EndIf
			EndIf
		EndIf
	EndIf

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985TS2VEN³ Autor ³Felipe N. Welter       ³ Data ³ 09/07/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o veiculo possui documentos vencidos (TS2)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cCODVei - Codigo do Veiculo                               ³±±
±±³          ³2.cFILVei - Filial do Veiculo                               ³±±
±±³          ³3.cEMPVei - Empresa do Veiculo                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M985TS2VEN(cCODVei,cFILVei,cEMPVei)
Local cAliasTS2 := GetNextAlias()
Local lRet := .T.

If M985ChkTbl({"TS2","TS0"},cEMPVei)
	cQuery := " SELECT TS2.TS2_FILIAL, TS2.TS2_PLACA, TS2.TS2_CODBEM, TS2.TS2_DOCTO, TS0.TS0_NOMDOC,"
	cQuery += " TS2.TS2_DTPGTO, TS2.TS2_DTVENC, TS2.TS2_PARCEL, TS2.TS2_VALOR, TS2.TS2_NOTFIS"
	cQuery += " FROM "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","TS2",cEMPVei)+" TS2"
	cQuery += " JOIN "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","TS0",cEMPVei)+" TS0 ON TS0.TS0_FILIAL = '"+NGTROCAFILI("TS0",cFILVei,cEMPVei)+"'"
	cQuery += " AND TS0.TS0_DOCTO = TS2.TS2_DOCTO "
	cQuery += " AND TS0.D_E_L_E_T_ <> '*' "
	cQuery += " WHERE TS2.TS2_FILIAL = '"+NGTROCAFILI("TS2",cFILVei,cEMPVei)+"'"
	cQuery += " AND TS2.TS2_CODBEM = '"+cCODVei+"'"
	cQuery += " AND TS2.TS2_DTVENC <= '"+DTOS(dDataBase)+"'"
	cQuery += " AND TS2.TS2_DTPGTO = ' '"
	cQuery += " AND TS2.D_E_L_E_T_ <> '*'"
	cQuery += " ORDER BY TS2.TS2_FILIAL, TS2.TS2_DTVENC, TS2.TS2_DOCTO, TS2.TS2_PARCEL"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTS2, .F., .T.)

	If (cAliasTS2)->(!Eof())
		(cAliasTS2)->(dbGoTop())
		cMsg := STR0138+AllTrim(cCodVei)+", "+CHR(13)  //"Não é possível realizar a saída do veículo "
		cMsg += STR0139+CHR(13)+CHR(13)  //"pois existe um documento vencido."
		cMsg += STR0081+": "+AllTrim((cAliasTS2)->TS2_DOCTO)+" - "+(cAliasTS2)->TS0_NOMDOC+CHR(13)  //"Documento"
		cMsg += STR0140+": ("+AllTrim(If(Valtype(TS2->TS2_PARCEL)=='C',(cAliasTS2)->TS2_PARCEL,Str((cAliasTS2)->TS2_PARCEL)))+") - "+MV_SIMB1+" "+AllTrim(STR(Round((cAliasTS2)->TS2_VALOR,2)))+CHR(13) //"Parcela"
		cMsg += STR0141+": "+DTOC(STOD((cAliasTS2)->TS2_DTVENC))  //"Vencimento"
		MsgAlert(cMsg,STR0062)  //"Atenção"
		lRet := .F.
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ M985CCO  ³ Autor ³Felipe N. Welter       ³ Data ³ 12/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Consiste os contadores (final)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cCODBEM - Codigo do Veiculo                               ³±±
±±³          ³2.nCONTAD - Posicao do Contador                             ³±±
±±³          ³3.dDATACON - Data do Reporte                                ³±±
±±³          ³4.cHORCON - Hora do Reporte                                 ³±±
±±³          ³5.cFIL - Filial do Veiculo                                  ³±±
±±³          ³6.nTIP - Tipo de Contador (1/2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M985CCO(cCODBEM,nCONTAD,dDATACON,cHORCON,cFIL,nTIP,lCHKTIP)

//VALIDACOES COM CONTADOR 1
If TIPOACOM .And. !lCHKCON1 .And. nTIP == 1
   If nCONTAD > 0
      If !NGCHKHISTO(cCODBEM,dDATACON,nCONTAD,cHORCON,1,,.T.,cFIL)
			Return .F.
      Endif
      If !NGVALIVARD(cCODBEM,nCONTAD,dDATACON,cHORCON,1,.T.,,cFIL)
			Return .F.
      Endif
      If !NGCHKTMS(cCODBEM,dDATACON,cHORCON)
			Return .F.
      Endif
   Endif
Endif
//VALIDACOES COM CONTADOR 2
If TIPOACOM2 .And. nCONTAD > 0 .And. nTIP == 2
   If !NGCHKHISTO(cCODBEM,dDATACON,nCONTAD,cHORCON,2,,.T.,cFIL)
		Return .F.
   Endif
   If !NGVALIVARD(cCODBEM,nCONTAD,dDATACON,cHORCON,2,.T.,,cFIL)
		Return .F.
   Endif
EndIf

If lCHKTIP
   If nTIP = 1
      lCHKCON1 := .T.
   Elseif nTIP = 2
      lCHKCON2 := .T.
   Endif
Endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT985VCO ³ Autor ³Felipe N. Welter       ³ Data ³ 12/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o contador na digitacao (Get)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.nCONTADOR - Posicao do Contador                           ³±±
±±³          ³2.nTIPO - Tipo de Contador                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT985VCO(nCONTADOR,nTIPO)

lCHKCON1 := If(nTIPO = 1,.F.,lCHKCON1)
lCHKCON2 := If(nTIPO = 2,.F.,lCHKCON2)
dbSelectArea("TTI")
If !Positivo(nCONTADOR) .Or. !Naovazio(nCONTADOR) .Or. !CHKPOSLIM(M->TTI_CODVEI,nCONTADOR,nTIPO,M->TTI_FILVEI)
   Return .F.
End

Return .T.

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNT985IOS ³ Autor ³Felipe N. Welter       ³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Inclusao de ordem de servico Corretiva                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT985IOS()

Local lRet := .F.

If (Type("bNGGRAVA") == "B")
	bNGGRAVAOld := bNGGRAVA
EndIf

Private cCADASTRO := Oemtoansi(STR0142)  //"[Controle de Portaria] - O.S. Corretiva"

//Variaveis para NG420INC
Private lCORRET := .T.
Private aTrocaF3  := {} //F3 - Tipo de Insumo


//Private asMenu := {}
Private aRotina := {{ " ", " "     , 0 , 1},;
                   { " " , " "    , 0 , 2},;
                   { " " , " "    , 0 , 3},;
                   { " " , " "    , 0 , 4,0},;
                   { " " , " "    , 0 , 5,3}}

Private cCCGen   := NGRETPARSX6('MV_NGCCGEN')
Private lMultEmp := If(GetNewPar("MV_NGMULEM","N")=="S",.T.,.F.) //Trabalha com Multiplas Empresas (TTM)

If !lMultEmp .And. ((cTRBVei)->EMPRESA != If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO) .Or.;
                     (NGSX2MODO("ST9") <> "C" .AND. (cTRBVei)->FILIAL != If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL)))
	ShowHelpDlg("INVALIDO",{STR0143,""},2,{STR0144,""},2)  //"O veículo selecionado não pertence à empresa/filial corrente."##"Altere para a empresa/filial do veículo."
	lRet := .F.
Else
	dbSelectArea("ST9")
	cEmpInfo := SM0->M0_CODIGO//Substr(DBINFO(DBI_FULLPATH),4,2)
	lRet := NG420INC('STJ',1,3,(cTRBVei)->CODBEM,(cTRBVei)->FILIAL)
	nOpca := 0 //NG420INC X NGUTIL
	NGPrepTBL({{"ST9"},{"TPE"}},cEmpInfo)
EndIf

If (Type("bNGGRAVAOld") == "B")
	bNGGRAVA := bNGGRAVAOld
EndIf

If lRet .And. oPanel1:lVisible
	MNT985SEL((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA)
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA985CNS³ Autor ³Felipe Nathan Welter   ³ Data ³ 03/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta/desmonta tela de consulta de E/S para manipulacao     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.nOpCNS - 1=monta/2=desmonta tela de consulta      -obrigat³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNTA985CNS(nOpCNS)

	If nOpCNS == 1 //monta tela para consulta

		//desabilita atualizacoes
		bKeyF5 := SetKey(VK_F5)
		If oTimer:lActive
			oTimer:DeActivate()
		EndIf

		//maximiza e ajusta painel de entradas/saidas
		oPanel1:Hide()
		oPanel21:Hide()
		oPnlBtn22:Hide()
		oPnlBtnES:Show()

		fCountTTI( ( cTRBVei )->CODBEM ) // Carrega variáveis de paginação
		Eval( bAtuBtnNxPr )// Exibe botões de Next/Prev
		Eval( bAtuNextPrev ) // Exibe string de contador de página

		cVeiculo := ( cTRBVei )->CODBEM
		cFilialV := ( cTRBVei )->FILIAL
		cEmpVeic := ( cTRBVei )->EMPRESA

		MNT985ES( ( cTRBVei )->CODBEM,( cTRBVei )->FILIAL,( cTRBVei )->EMPRESA )

	ElseIf nOpCNS == 2 //desmonta tela de consulta

		//ajusta tela com todos os paineis
		oPanel1:Show()
		oPanel21:Show()
		oPnlBtn22:Show()
		oPnlBtnES:Hide()

		Eval( bAtuBtnNxPr )// Esconde botões de Next/Prev
		Eval( bAtuNextPrev ) // Esconde string de contador de página

		//habilita atualizacoes
		SetKey(VK_F5,bKeyF5)
		If nMVATUPORT > 0
			oTimer:Activate()
		EndIf

	EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA985MOV³ Autor ³Felipe Nathan Welter   ³ Data ³ 03/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta/desmonta tela de consulta de E/S para manipulacao     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.nOpCNS - 1=monta/2=desmonta tela de consulta      -obrigat³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNTA985MOV(nOpcX)

	Local lRet := .F.

	//verifica registro selecionado
	lENTRADA := ((cTRBES)->TIPO == '1')
	lSAIDA   := ((cTRBES)->TIPO == '2')

	//verifica arquivo vazio
	If (cTRBES)->(RecCount()) == 0 .And. nOpcX != 3
		Help(" ",1,"ARQVAZIO")
	EndIf

	//realiza operacao solicitada
	If nOpcX == 2  //visualizar
		If lENTRADA
			MNT985ENT(2)
		ElseIf lSAIDA
			MNT985SAI(2)
		EndIf
	ElseIf nOpcX == 3  //inclusao
		If Empty((cTRBVei)->TIPMOV) .Or. (cTRBVei)->TIPMOV == "2"
			lENTRADA := .T.
			lSAIDA   := .F.
			lRet := MNT985ENT(3)
		ElseIf (cTRBVei)->TIPMOV == "1"
			lENTRADA := .F.
			lSAIDA   := .T.
			lRet := MNT985SAI(3)
		EndIf
	ElseIf nOpcX == 4  //alteracao
		If lENTRADA
			lRet := MNT985ENT(4)
		ElseIf lSAIDA
			lRet := MNT985SAI(4)
		EndIf
	ElseIf nOpcX == 5  //exclusao
		If lENTRADA
			lRet := MNT985ENT(5)
		ElseIf lSAIDA
			lRet := MNT985SAI(5)
		EndIf
	ElseIf nOpcX == 6  //Inclusão Histórico
		lRet := MNT985HRET( 3 )
	EndIf

	lENTRADA := .F.
	lSAIDA   := .F.

	If lRet
		MNT985SEL((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA)
	EndIf

Return Nil






/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985VldEF ³ Autor ³Felipe N. Welter       ³ Data ³ 04/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida parametros de/ate Empresa/Filial                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cEF1 - Empresa/Filial 01                                  ³±±
±±³          ³2.cEF2 - Empresa/Filial 02                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M985VldEF(cEF1,cEF2)

Local lRet := .F.
Local lMultEmp := If(GetNewPar("MV_NGMULEM","N")$"S/P",.T.,.F.) //Trabalha com Multiplas Empresas (TTM)

If Empty(cEF1) .Or. Empty(cEF2)
	If !Empty(cEF1) .And. ExistCpo("SM0",If(lMultEmp,"",SM0->M0_CODIGO)+cEF1)
		lRet := .T.
	EndIf
	If !Empty(cEF2) .And. ExistCpo("SM0",If(lMultEmp,"",SM0->M0_CODIGO)+cEF2)
		lRet := .T.
	EndIf
Else
	If ExistCpo("SM0",If(lMultEmp,"",SM0->M0_CODIGO)+cEF1) .And. ExistCpo("SM0",If(lMultEmp,"",SM0->M0_CODIGO)+cEF2)
		If cEF2 >= cEF1
			lRet := .T.
		EndIf
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985RELAC ³ Autor ³Felipe N. Welter       ³ Data ³ 14/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o X3_RELAC para alguns campos utilizados.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cCampo - Campo                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M985RELAC(cCampo)

Local xRet := ""
Local cTipMov := ""

If ValType( (cTRBES)->TIPO ) == "C"
	cTipMov := (cTRBES)->TIPO
Else
	 cTipMov := M->TTI_TIPMOV
EndIf

Do Case
	Case cCampo == "TTI_NOMMOT"
		If cTipMov == '1'
			xRet := If(!Empty(M->TTI_MOTENT),NGSEEK("DA4",M->TTI_MOTENT,01,"DA4_NOME",(cTRBVei)->FILTTI,(cTRBVei)->EMPTTI),"")
		Else
			xRet := If(!Empty(M->TTI_MOTSAI),NGSEEK("DA4",M->TTI_MOTSAI,01,"DA4_NOME",(cTRBVei)->FILTTI,(cTRBVei)->EMPTTI),"")
		EndIf
Endcase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PE para carregar campos (X3_RELAC) em tela atraves da funcao M985RELAC³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("MNTA9853")
	xRetPE := ExecBlock("MNTA9853",.F.,.F.,{cCampo,(cTRBVei)->FILTTI,(cTRBVei)->EMPTTI})
	xRet := If(xRetPE == Nil,xRet,xRetPE)
EndIf

Return xRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985Viagem³ Autor ³Felipe N. Welter       ³ Data ³ 13/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta array com as escalas da ultima/corrente viagem realiza³±±
±±³          ³da por um veiculo (quando sistema utiliza rotas: MV_NGROTAS)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cCODV - Codigo do Veiculo                                 ³±±
±±³          ³2.cFILV - Filial proprietaria do Veiculo (cadastro)   -N.Obr³±±
±±³          ³3.cEMPV - Empresa proprietaria do Veiculo (cadastro)  -N.Obr³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³O retorno e' um array contendo os seguintes campos:         ³±±
±±³          ³[1]- Data de Movimentacao (entrada/saida) [TTI]             ³±±
±±³          ³[2]- Hora de Movimentacao (entrada/saida) [TTI]             ³±±
±±³          ³[3]- Tipo de Movimentacao (1=Entrada/2=Saida) [TTI]         ³±±
±±³          ³[4]- Rota Utilizada na Movimentacao [TTI]                   ³±±
±±³          ³[5]- Escala Utilizada na Movimentacao [TTI]                 ³±±
±±³          ³[6]- Tipo Escala (1=Saida/2=Interm./3=Entr./4=Nao-Prog)[TTS]³±±
±±³          ³[7]- Empresa/Filial da Escala [TTS]                         ³±±
±±³          ³[8]- Horario programado para Escala [TTS]                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M985Viagem(cCODV,cFILV,cEMPV)

Local cAliasQry := GetNextAlias()
Local aArray := {}

Default cFILV := If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL)
Default cEMPV := If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO)

Private lMultEmp := If(GetNewPar("MV_NGMULEM","N")$"S/P",.T.,.F.) //Trabalha com Multiplas Empresas (TTM)
Private cMVEntIn := GetNewPar("MV_NGENTIN","")

// As variáveis nomeadas como EMPFIL1 e EMPFIL2 foram desmembradas para EMP1 e EMP2
// devido à inconsistência em ambiente com banco de dados POSTGRES
cQuery := "SELECT "
cQuery += " TTS1.TTS_TIPESC AS TIPO1, TTS1.TTS_EMPESC AS EMP1 ,TTS1.TTS_FILESC AS FIL1,TTS1.TTS_HORARI AS HORARI1,"
cQuery += " TTS2.TTS_TIPESC AS TIPO2, TTS2.TTS_EMPESC AS EMP2 ,TTS2.TTS_FILESC AS FIL2,TTS2.TTS_HORARI AS HORARI2,"
cQuery += " TTI.*,TTT1.*,TTS1.*,TTT2.*,TTS2.*"
cQuery += " FROM "+RetSQLName("TTI")+" TTI"
cQuery += " LEFT JOIN "+RetSQLName("TTT")+" TTT1 ON (TTI.TTI_TIPMOV = '2' OR TTI.TTI_TIPMOV = '1') AND TTI.TTI_ROTAEN = TTT1.TTT_CODROT"
If !lMultEmp
//	cQuery += " AND TTI.TTI_EMPVEI = TTT1.TTT_EMPROP"
EndIf
cQuery += " LEFT JOIN "+RetSQLName("TTS")+" TTS1 ON (TTI.TTI_TIPMOV = '2' OR TTI.TTI_TIPMOV = '1') AND TTI.TTI_ESCENT = TTS1.TTS_CODIGO AND TTI.TTI_ROTAEN = TTS1.TTS_CODROT"
If !lMultEmp
//	cQuery += " AND TTS1.TTS_EMPROP = TTT1.TTT_EMPROP AND TTS1.TTS_FILPRO = TTT1.TTT_FILPRO"
EndIf
cQuery += " LEFT JOIN "+RetSQLName("TTT")+" TTT2 ON (TTI.TTI_TIPMOV = '2') AND TTI.TTI_ROTASA = TTT2.TTT_CODROT"
If !lMultEmp
//	cQuery += " AND TTI.TTI_EMPVEI = TTT2.TTT_EMPROP"
EndIf
cQuery += " LEFT JOIN "+RetSQLName("TTS")+" TTS2 ON (TTI.TTI_TIPMOV = '2') AND TTI.TTI_ESCSAI = TTS2.TTS_CODIGO AND TTI.TTI_ROTASA = TTS2.TTS_CODROT"
If !lMultEmp
 //	cQuery += " AND TTI.TTI_EMPVEI = TTT2.TTT_EMPROP AND TTI.TTI_FILVEI = TTT2.TTT_FILPRO"
EndIf
cQuery += " WHERE"

cQuery += "  ((TTI.TTI_DTSAI||TTI.TTI_HRSAI) = '' OR (TTI.TTI_DTSAI||TTI.TTI_HRSAI) >= "
cQuery += "  (SELECT MAX(TTI.TTI_DTSAI||TTI.TTI_HRSAI) FROM "+RetSQLName("TTI")+" TTI"

cQuery += " LEFT JOIN "+RetSQLName("TTT")+" TTT3 ON (TTI.TTI_TIPMOV = '2') AND TTI.TTI_ROTASA = TTT3.TTT_CODROT"
cQuery += " LEFT JOIN "+RetSQLName("TTS")+" TTS3 ON (TTI.TTI_TIPMOV = '2') AND TTI.TTI_ESCSAI = TTS3.TTS_CODIGO AND TTI.TTI_ROTASA = TTS3.TTS_CODROT"
cQuery += " WHERE"
cQuery += " TTI.TTI_CODVEI = '"+cCODV+"'"
cQuery += " AND TTI.TTI_EMPVEI = '"+cEMPV+"' AND TTI.TTI_FILVEI = '"+cFILV+"'"
cQuery += " AND TTS3.TTS_TIPESC = '1'"
cQuery += " AND TTI.D_E_L_E_T_ <> '*' AND TTS3.D_E_L_E_T_ <> '*' ))"

cQuery += " AND TTI.TTI_CODVEI = '"+cCODV+"' AND TTI.TTI_FILVEI = '"+cFILV+"' AND TTI.TTI_EMPVEI = '"+cEMPV+"'"
cQuery += " AND TTI.D_E_L_E_T_ <> '*' AND (TTT1.D_E_L_E_T_ IS NULL OR TTT1.D_E_L_E_T_ <> '*') AND (TTS1.D_E_L_E_T_ IS NULL OR TTS1.D_E_L_E_T_ <> '*')"
cQuery += " AND (TTT2.D_E_L_E_T_ IS NULL OR TTT2.D_E_L_E_T_ <> '*')  AND (TTS2.D_E_L_E_T_ IS NULL OR TTS2.D_E_L_E_T_ <> '*')"

cQuery += " ORDER BY TTI.TTI_DTENT||TTI.TTI_HRENT DESC"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

While !Eof()
	If (cAliasQry)->TTI_TIPMOV == "1"
		If !Empty((cAliasQry)->EMP1 + (cAliasQry)->FIL1) .Or. ((cAliasQry)->TTI_ROTAEN == cMVEntIn) //validacoes em EMPFIL<n> considera apenas registros com controle de rota
			aAdd(aArray,{(cAliasQry)->TTI_DTENT,(cAliasQry)->TTI_HRENT,"1",(cAliasQry)->TTI_ROTAEN,(cAliasQry)->TTI_ESCENT,;
							If((cAliasQry)->TTI_ROTAEN == cMVEntIn,"4",(cAliasQry)->TIPO1),(cAliasQry)->EMP1 + (cAliasQry)->FIL1,(cAliasQry)->HORARI1})
		EndIf
	Else
		If (cAliasQry)->TIPO2 != "1"
			If !Empty((cAliasQry)->EMP2 + (cAliasQry)->FIL2)
				aAdd(aArray,{(cAliasQry)->TTI_DTSAI,(cAliasQry)->TTI_HRSAI,"2",(cAliasQry)->TTI_ROTASA,(cAliasQry)->TTI_ESCSAI,;
								(cAliasQry)->TIPO2,(cAliasQry)->EMP2 + (cAliasQry)->FIL2,(cAliasQry)->HORARI2})
			EndIf
			If !Empty((cAliasQry)->EMP1 + (cAliasQry)->FIL1)
				aAdd(aArray,{(cAliasQry)->TTI_DTENT,(cAliasQry)->TTI_HRENT,"1",(cAliasQry)->TTI_ROTAEN,(cAliasQry)->TTI_ESCENT,;
								(cAliasQry)->TIPO1,(cAliasQry)->EMP1 + (cAliasQry)->FIL1,(cAliasQry)->HORARI1})
			EndIf
		Else
			If !Empty((cAliasQry)->EMP2 + (cAliasQry)->FIL2)
				aAdd(aArray,{(cAliasQry)->TTI_DTSAI,(cAliasQry)->TTI_HRSAI,"2",(cAliasQry)->TTI_ROTASA,(cAliasQry)->TTI_ESCSAI,;
								(cAliasQry)->TIPO2,(cAliasQry)->EMP2 + (cAliasQry)->FIL2,(cAliasQry)->HORARI2})
			EndIf
		EndIf
	EndIf
	dbSkip()
EndDo

(cAliasQry)->(dbCloseArea())

Return aArray

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985UltTTI³ Autor ³Felipe N. Welter       ³ Data ³ 13/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna uma movimentacao especifica de veiculo na portaria  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cCODV - Codigo do Bem (Veiculo - ST9)               -Obrig³±±
±±³          ³2.cFILV - Filial do Bem                               -Obrig³±±
±±³          ³3.cEMPV - Empresa do Bem                              -Obrig³±±
±±³          ³4.nTP - (1-Entrada/2-Saida) Tipo de Movimentacao            ³±±
±±³          ³5.aCPOS - Campos para adicionar ao retorno (tabela TTI)     ³±±
±±³          ³6.dDtLim - Data limite para selecao                         ³±±
±±³          ³7.cHrLim - Hora limite para selecao                         ³±±
±±³          ³8.nTmp - (1-anterior/2-posterior) em relacao a data passada ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array + aCPOS                                               ³±±
±±³          ³[1]-TTI_EMPMOV [2]-TTI_FILMOV [3]-TTI_EMPVEI [4]-TTI_FILVEI ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M985UltTTI(cCODV,cFILV,cEMPV,nTP,aCPOS,dDtLim,cHrLim,nTmp)

Local aArea := GetArea()
Local bBloc := {|| AllTrim(NGRETCPEMP("SX6",01,"X6_CONTEUD",Space(02)+"MV_NGMULEM",SM0->M0_CODIGO))$"S/P"}
Local nX, nY
Local aCPRet := {}
Local _cGetDB := TcGetDb()
Local cAliasQry := GetNextAlias()

Default nTP := 1
Default aCPOS := {}
Default dDtLim := dDataBase
Default cHrLim := SubStr(Time(),1,5)
Default nTmp := 1

If lMultEmp

	aSM0Emp := {}
	aSM0 := NGArrayEmp(bBloc)
	For nX := 1 To Len(aSM0)
		If M985ChkTbl({"TTM"},aSM0[nX][1])
			aAdd(aSM0Emp,aSM0[nX])
		EndIf
	Next nX

	cQuery := "SELECT "+If(nTmp==1,"MAX","MIN")
	cQuery += If(nTP==1,"(TTI_DTENT||TTI_HRENT) AS DTHR,","(TTI_DTSAI||TTI_HRSAI) AS DTHR,")
	cQuery += " TTI_EMPMOV AS EMPTTI, TTI_FILMOV AS FILTTI, TTI_EMPVEI AS EMPST9, TTI_FILVEI AS FILST9"
	For nX := 1 To Len(aCPOS)
		cQuery += ", "+aCPOS[nX]
	Next nX
	cQuery += " FROM ("
	For nY := 1 To Len(aSM0Emp)
		cQuery += " SELECT * FROM "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","TTI",aSM0Emp[nY,1])+" WHERE "
		cQuery += If(nTP==1,"TTI_DTENT||TTI_HRENT = ","TTI_DTSAI||TTI_HRSAI = ")
		If nTP == 1
			cQuery += "( SELECT "+If(nTmp==1,"MAX","MIN")+"(TTI_DTENT||TTI_HRENT) AS DTHR "
		ElseIf nTP == 2
			cQuery += "( SELECT "+If(nTmp==1,"MAX","MIN")+"(TTI_DTSAI||TTI_HRSAI) AS DTHR "
		EndIf
		cQuery += " FROM "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","TTI",aSM0Emp[nY,1])
		cQuery += " WHERE TTI_CODVEI = '"+cCODV+"' AND TTI_FILVEI = '"+cFILV+"' AND TTI_EMPVEI = '"+cEMPV+"' AND TTI_EMPMOV = '"+aSM0Emp[nY,1]+"'"
		If nTP == 1
			cQuery += " AND TTI_DTENT||TTI_HRENT "+If(nTmp==1,"<",">")+" '"+DTOS(dDtLim)+cHrLim+"'"
		ElseIf nTP == 2
			cQuery += " AND TTI_DTSAI||TTI_HRSAI "+If(nTmp==1,"<",">")+" '"+DTOS(dDtLim)+cHrLim+"'"
			cQuery += " AND TTI_DTSAI||TTI_HRSAI <> ''"
		EndIf
		cQuery += " AND D_E_L_E_T_ <> '*')"
		cQuery += " AND TTI_CODVEI = '"+cCODV+"' AND D_E_L_E_T_ <> '*'"
		If nY != Len(aSM0Emp)
			cQuery += " UNION "
		EndIf
	Next nX
	cQuery += ") TBL"
	cQuery += " GROUP BY TTI_EMPMOV, TTI_FILMOV, TTI_EMPVEI, TTI_FILVEI"
	For nX := 1 To Len(aCPOS)
		cQuery += ", "+aCPOS[nX]
	Next nX
	cQuery += " ORDER BY DTHR DESC"

Else
	cQuery := "SELECT "+If(nTmp==1,"MAX","MIN")
	cQuery += If(nTP==1,"(TTI_DTENT||TTI_HRENT) AS DTHR,","(TTI_DTSAI||TTI_HRSAI) AS DTHR,")
	cQuery += "'"+SM0->M0_CODIGO+"' AS EMPTTI, TTI_FILMOV AS FILTTI,"
	cQuery += "'"+SM0->M0_CODIGO+"' AS EMPST9, TTI_FILVEI AS FILST9 "
	For nX := 1 To Len(aCPOS)
		cQuery += ", "+aCPOS[nX]
	Next nX
	cQuery += " FROM "+RetSQLName("TTI")+" TTI "
	cQuery += " WHERE TTI_CODVEI = '"+cCODV+"' AND TTI_FILVEI = '"+cFILV+"' AND TTI_EMPVEI = '"+cEMPV+"' AND TTI_EMPMOV = '"+SM0->M0_CODIGO+"'"
	If nTP == 1
		cQuery += " AND TTI_DTENT||TTI_HRENT "+If(nTmp==1,"<",">")+" '"+DTOS(dDtLim)+cHrLim+"'"
	ElseIf nTP == 2
		cQuery += " AND TTI_DTSAI||TTI_HRSAI "+If(nTmp==1,"<",">")+" '"+DTOS(dDtLim)+cHrLim+"'"
		cQuery += " AND TTI_DTSAI||TTI_HRSAI <> ''"
	EndIf
	cQuery += " AND TTI.D_E_L_E_T_ <> '*'
	cQuery += " GROUP BY TTI_FILMOV, TTI_EMPVEI, TTI_FILVEI"
	For nX := 1 To Len(aCPOS)
		cQuery += ", "+aCPOS[nX]
	Next nX
	cQuery += " ORDER BY DTHR DESC"

EndIf

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

(cAliasQry)->(dbGoTop())
If (cAliasQry)->(!Eof())
	aCPRet := {(cAliasQry)->EMPTTI,(cAliasQry)->FILTTI,(cAliasQry)->EMPST9,(cAliasQry)->FILST9}
	For nX := 1 To Len(aCPOS)
		aAdd(aCPRet,(cAliasQry)->&(aCPOS[nX]))
	Next nX
EndIf
(cAliasQry)->(dbCloseArea())

RestArea(aArea)

Return aCPRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985LoadEF³ Autor ³Felipe N. Welter       ³ Data ³ 04/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega Variaveis de/ate Empresa/Filial, utilizadas para o  ³±±
±±³          ³filtro de veiculos.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.nPAR - 1=De (Primeira), 2=Ate (Ultima)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cRet - EMPRESA+FILIAL (se multiempresa) ou FILIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M985LoadEF(nPAR)
Local cEmp1 := If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO)
Local cFil1 := If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL)
Local cRet := Space(Len(cEmp1)+Len(cFil1))

dbSelectArea("SM0")
nRecSM0 := SM0->(RecNo())
If lMultEmp
	If (nPAR == 1)
		dbGoTop()
	ElseIf (nPAR == 2)
		dbGoBottom()
	EndIf
	cRet := cEmp1+cFil1
Else
	cEmpresa := SM0->M0_CODIGO
	dbSeek(cEmpresa)
	If (nPAR == 1)
		cRet := FWCodFil()
	ElseIf (nPAR == 2)
		While !Eof() .And. SM0->M0_CODIGO == cEmpresa
			cRet := FWCodFil()
			dbSkip()
		EndDo
	EndIf
EndIf

dbGoTo(nRecSM0)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985DtHr  ³ Autor ³Felipe N. Welter       ³ Data ³ 05/06/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacoes para os campos Data e Hora da tabela TTI         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cCampo - Campo                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M985DtHr(cCampo)

Local lRet := .T.
Local dData, cHora
Local lStackHret := IsInCallStack("MNT985HRET")

If "_HR" $ cCampo
	lRet := VALHORA(M->&(cCampo))
EndIf

If lRet
	If "ENT" $ cCampo
		If !Empty(M->TTI_DTENT) .And. !Empty(M->TTI_HRENT)
			If DTOS(M->TTI_DTENT)+M->TTI_HRENT > DTOS(dDatabase)+Time()
				ShowHelpDlg("INVALIDO",{STR0145,""},2,{STR0146,""},2)  //"Data/hora de entrada maior que data/hora base."##"Informe uma data/hora menor ou igual base."
				lRet := .F.
			Else
				If Inclui .And. lMVROTAS
					If !Empty(aTRAVEL) .And. DTOS(M->TTI_DTENT)+M->TTI_HRENT <= aTRAVEL[1,1]+aTRAVEL[1,2] .And. !lStackHret
						ShowHelpDlg("INVALIDO",{STR0147,""},2,{STR0148,""},2)  //"Data/hora de entrada menor/igual que data/hora da última saída."##"Informe uma data/hora maior que a da última saída."
						lRet := .F.
					EndIf
				Else

					dData := If(Inclui,M->TTI_DTENT,TTI->TTI_DTENT)
					cHora := If(Inclui,M->TTI_HRENT,TTI->TTI_HRENT)

					//valida data+hora da movimentacao anterior
					aUltTTI := M985UltTTI(M->TTI_CODVEI,M->TTI_FILVEI,M->TTI_EMPVEI,2,{"TTI_DTSAI","TTI_HRSAI"},dData,cHora,1)
					If !Empty(aUltTTI) .And. DTOS(M->TTI_DTENT)+M->TTI_HRENT <= aUltTTI[5]+aUltTTI[6]
						ShowHelpDlg("INVALIDO",{STR0147,""},2,{STR0148,""},2)  //"Data/hora de entrada menor/igual que data/hora da última saída."##"Informe uma data/hora maior que a da última saída."
						lRet := .F.
					EndIf
					//valida data+hora da movimentacao posterior
					aNxtTTI := M985UltTTI(M->TTI_CODVEI,M->TTI_FILVEI,M->TTI_EMPVEI,2,{"TTI_DTSAI","TTI_HRSAI"},dData,cHora,2)
					If lRet .And. !Empty(aNxtTTI) .And. DTOS(M->TTI_DTENT)+M->TTI_HRENT >= aNxtTTI[5]+aNxtTTI[6]
						ShowHelpDlg("INVALIDO",{STR0173,""},2,{STR0174,""},2)  //"Data/hora de entrada maior/igual que data/hora da próxima saída."##"Informe uma data/hora menor que a da próxima saída."
						lRet := .F.
					EndIf
				EndIf
			EndIf
		EndIf
	ElseIf "SAI" $ cCampo
		If !Empty(M->TTI_DTSAI) .And. !Empty(M->TTI_HRSAI)
			If DTOS(M->TTI_DTSAI)+M->TTI_HRSAI > DTOS(dDataBase)+Time()
				ShowHelpDlg("INVALIDO",{STR0149,""},2,{STR0150,""},2)  //"Data/hora de saida maior que data/hora base."##"Informe uma data/hora menor ou igual a base."
				lRet := .F.
			ElseIf DTOS(M->TTI_DTSAI)+M->TTI_HRSAI <= DTOS(TTI->TTI_DTENT)+TTI->TTI_HRENT .And. !lStackHret
				ShowHelpDlg("INVALIDO",{STR0151,""},2,{STR0152,""},2)  //"Data/hora de saída menor/igual que data/hora da última entrada."##"Informe uma data/hora maior que a da última entrada."
				lRet := .F.
			Else
				If nOpc == 3 .And. lMVROTAS
					If !Empty(aTRAVEL) .And. DTOS(M->TTI_DTSAI)+M->TTI_HRSAI <= aTRAVEL[1,1]+aTRAVEL[1,2] .And. !lStackHret
						ShowHelpDlg("INVALIDO",{STR0151,""},2,{STR0152,""},2)  //"Data/hora de saída menor/igual que data/hora da última entrada."##"Informe uma data/hora maior que a da última entrada."
						lRet := .F.
					EndIf
				Else

					dData := If(nOpc==3,M->TTI_DTSAI,TTI->TTI_DTSAI)
					cHora := If(nOpc==3,M->TTI_HRSAI,TTI->TTI_HRSAI)

					//valida data+hora da movimentacao anterior
					aUltTTI := M985UltTTI(M->TTI_CODVEI,M->TTI_FILVEI,M->TTI_EMPVEI,1,{"TTI_DTENT","TTI_HRENT"},dData,cHora,1)
					If !Empty(aUltTTI) .And. DTOS(M->TTI_DTSAI)+M->TTI_HRSAI <= aUltTTI[5]+aUltTTI[6]
						ShowHelpDlg("INVALIDO",{STR0151,""},2,{STR0152,""},2)  //"Data/hora de saída menor/igual que data/hora da última entrada."##"Informe uma data/hora maior que a da última entrada."
						lRet := .F.
					EndIf
					//valida data+hora da movimentacao posterior
					aNxtTTI := M985UltTTI(M->TTI_CODVEI,M->TTI_FILVEI,M->TTI_EMPVEI,1,{"TTI_DTENT","TTI_HRENT"},dData,cHora,2)
					If lRet .And. !Empty(aNxtTTI) .And. DTOS(M->TTI_DTSAI)+M->TTI_HRSAI >= aNxtTTI[5]+aNxtTTI[6]
						ShowHelpDlg("INVALIDO",{STR0175,""},2,{STR0176,""},2)  //"Data/hora de saída maior/igual que data/hora da próxima entrada."##"Informe uma data/hora maior que a da próxima entrada."
						lRet := .F.
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985RtEsc ³ Autor ³Felipe N. Welter       ³ Data ³ 04/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Preenche os campos de escala e rota na viagem (dicionario)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cCampo - Campo                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M985RtEsc(cCampo)

	Local cEmp1		 := If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO)
	Local cFil1		 := If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL)
	Local lRet		 := .T.
	Local lStackHret := IsInCallStack("MNT985HRET")

	If "ROTA" $ cCampo
		If !lMultEmp
			lRet := EXISTCPO("TTT",SM0->M0_CODIGO+xFilial("TTT")+M->&(cCampo))
		Else
			lRet := NGIFDBSEEK('TTT',M->&(cCampo),2)
		EndIf

		//Preenche automaticamente a escala, ao informar a rota para a saida inicial
		nIndic := If(lMultEmp,04,03)
		cChave := If(!lMultEmp,SM0->M0_CODIGO+xFilial("TTI"),"")+If(lENTRADA, M->TTI_ROTAEN, M->TTI_ROTASAI)
		If lSAIDA .And. !Empty(aTRAVEL)
			If aTRAVEL[1,4] == cMVEntIn .Or. aTRAVEL[1,6] == "3" //Entrada Inicial .Or. Fim de Viagem
				If NGSEEK("TTS",cChave+"1",nIndic,"TTS_EMPESC")+NGSEEK("TTS",cChave+"1",nIndic,"TTS_FILESC") != cEmp1+cFil1
					lRet := .F.
					ShowHelpDlg("INVALIDO",{STR0153,+""},2,;  //"Empresa e Filial corrente são inválidas para a Escala de saída da rota."
												{STR0154+" : ","("+SM0->M0_CODIGO+" - "+AllTrim(NGSEEKSM0(SM0->M0_CODIGO+SM0->M0_CODFIL,{"M0_NOMECOM"})[1])+" / "+;  //"Selecione uma rota com saída de"
												SM0->M0_CODIGO+SM0->M0_CODFIL+" - "+AllTrim(NGSEEKSM0(SM0->M0_CODIGO+SM0->M0_CODFIL,{"M0_NOME"})[1])+")"},2)
				EndIf
			EndIf
			M->TTI_ESCSAI := NGSEEK("TTS",cChave+"1",nIndic,"TTS_CODIGO")
			M->TTI_DESESC := NGSEEK("TTS",cChave+"1",nIndic,"TTS_DESCRI")
			 nIndic2 := If(lMultEmp,02,01)
			 cChave2 := If(!lMultEmp,SM0->M0_CODIGO+xFilial("TTI"),"")+M->TTI_ROTASAI
			M->TTI_DESROT := NGSEEK("TTT",cChave2,nIndic2,"TTT_NMROTA")
		ElseIf lSAIDA
			M->TTI_ESCSAI := NGSEEK("TTS",cChave+"1",nIndic,"TTS_CODIGO")
			M->TTI_DESESC := NGSEEK("TTS",cChave+"1",nIndic,"TTS_DESCRI")
			nIndic2 := If(lMultEmp,02,01)
			cChave2 := If(!lMultEmp,SM0->M0_CODIGO+xFilial("TTI"),"")+M->TTI_ROTASAI
			M->TTI_DESROT := NGSEEK("TTT",cChave2,nIndic2,"TTT_NMROTA")
		EndIf

		If lStackHret //Caso seja inclusão de Histórico retroativo.
			nIndic := If(lMultEmp,04,03)
			If "ROTAEN" $ cCampo
				cChave := If(!lMultEmp,SM0->M0_CODIGO+xFilial("TTI"),"")+ M->TTI_ROTAEN
				M->TTI_ESCENT := NGSEEK( "TTS", cChave + "3", nIndic, "TTS_CODIGO" )
			ElseIf "ROTASA" $ cCampo
				cChave := If( !lMultEmp, SM0->M0_CODIGO + xFilial( "TTI" ), "" ) + M->TTI_ROTASAI
				M->TTI_ESCSAI := NGSEEK( "TTS", cChave + "1", nIndic, "TTS_CODIGO" )
				M->TTI_DESESC := NGSEEK( "TTS", cChave + "1", nIndic, "TTS_DESCRI" )
			EndIf
		EndIf

	ElseIf "ESC" $ cCampo

		If !Empty(M->&(cCampo))
			nIndic := If(lMultEmp,02,01)
			cChave := If(!lMultEmp,SM0->M0_CODIGO+xFilial("TTI"),"")+If(lENTRADA, M->TTI_ROTAEN+M->TTI_ESCENT, M->TTI_ROTASAI+M->TTI_ESCSAI)

			If !NGIFDBSEEK('TTS',cChave,nIndic)
				ShowHelpDlg("INVALIDO",{STR0155,""},2,{STR0156,""},2)  //"A escala informada não existe."##"Informe uma escala válida."
				lRet := .F.

			ElseIf lENTRADA
				If NGSEEK("TTS",cChave,nIndic,"TTS_TIPESC") == "1"
					ShowHelpDlg("INVALIDO",{STR0157+NGRETSX3BOX('TTS_TIPESC','1')+".",""},2,{STR0156,""},2)  //"A escala informada é do tipo "##"Informe uma escala válida."
					lRet := .F.
				EndIf

			ElseIf lSAIDA
	/*			If NGSEEK("TTS",cChave,nIndic,"TTS_TIPESC") == "3"
					ShowHelpDlg("INVALIDO",{"A escala informada é do tipo "+NGRETSX3BOX('TTS_TIPESC','3')+".",""},2,{"Informe uma escala válida.",""},2)
					lRet := .F.
				ElseIf (aTRAVEL[1,4] == cMVEntIn .Or. aTRAVEL[1,6] == "3") //Primeira Saida ou Inicio de Viagem
					If NGSEEK("TTS",cChave,nIndic,"TTS_TIPESC") != "1"
						ShowHelpDlg("INVALIDO",{"A escala informada deve ser do tipo "+NGRETSX3BOX('TTS_TIPESC','1')+".",""},2,{"Informe uma escala válida.",""},2)
						lRet := .F.				EndIf
				EndIf*/

			EndIf

			If NGIFDBSEEK('TTS',cChave,nIndic)
				M->TTI_DESESC := NGSEEK("TTS",cChave+"1",nIndic,"TTS_DESCRI")
			EndIf

			If lRet .And. NGSEEK("TTS",cChave,nIndic,"TTS_TIPESC") != "4" .And.;
						  NGSEEK("TTS",cChave+"1",nIndic,"TTS_EMPESC")+NGSEEK("TTS",cChave+"1",nIndic,"TTS_FILESC") != cEmp1+cFil1
				cEmpFil := NGSEEK("TTS",cChave+"1",nIndic,"TTS_EMPESC")+NGSEEK("TTS",cChave+"1",nIndic,"TTS_FILESC")
				ShowHelpDlg("INVALIDO",{STR0158,+""},2,;  //"Empresa e Filial corrente são inválidas para a Escala informada."
											{STR0159+": ","("+SubStr(cEmpFil,1,2)+" - "+AllTrim(NGSEEKSM0(cEmpFil,{"M0_NOMECOM"})[1])+" / "+;  //"O reporte deve ser feito em"
											SubStr(cEmpFil,3,Len(cEmpFil))+" - "+AllTrim(NGSEEKSM0(cEmpFil,{"M0_NOME"})[1])+")"},2)
				lRet := .F.
			EndIf
		EndIf

	EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA985TTS³ Autor ³Felipe N. Welter       ³ Data ³ 26/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Filtro da consulta SXB -  TTS                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNTA985TTS()

If lENTRADA
	Return TTS->TTS_CODROT == M->TTI_ROTAEN
ElseIf lSAIDA
	Return TTS->TTS_CODROT == M->TTI_ROTASA
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT985HOD ³ Autor ³ Felipe Nathan Welter  ³ Data ³ 13/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para calcular a autonomia do veiculo.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Baseado na rotina MNTA655HOD                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SigaMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT985HOD(nTpContador,nTipMov)
Local nKmAnt := 0,nKmPos := 0
Local lKmAnt := .T., lKmPos := .F.
Local aKmsR := {}, aChkLan := {}
Local nHodom := 0
Local vArqDia := {}
Local vArqCon := {}
Local lVAuton := .F.

If nTpContador = Nil
	nTpContador := 1
	lVAuton := .T.
EndIf

vArqCon := If(nTipMov == 1, If(nTpContador = 1,{'M->TTI_POS1EN'},{'M->TTI_POS2EN'}),;
				  If(nTpContador = 1,{'M->TTI_POS1SA'},{'M->TTI_POS2SA'}))

vArqDia := If(nTpContador = 1,{'STP','STP->TP_FILIAL','STP->TP_CODBEM',;
                                'STP->TP_DTLEITU','STP->TP_HORA','STP->TP_TIPOLAN','STP->TP_POSCONT','STP->TP_VIRACON'},;
                               {'TPP','TPP->TPP_FILIAL','TPP->TPP_CODBEM',;
                                'TPP->TPP_DTLEIT','TPP->TPP_HORA','TPP->TPP_TIPOLA','TPP->TPP_POSCON','TPP->TPP_VIRACO'})
cFrota985 := M->TTI_CODVEI
dData985 := If(nTipMov == 1,M->TTI_DTENT,M->TTI_DTSAI)
cHora985 := If(nTipMov == 1,M->TTI_HRENT,M->TTI_HRSAI)
cHodom985 := &(vArqCon[1])

dbSelectArea("TQN")
cFrota985 := cFrota985 + Space(Len(ST9->T9_CODBEM)-Len(cFrota985))

aChkLan := NGCHKCINC(cFrota985,dData985,cHodom985,cHora985,nTpContador,.t.,cFilBem)
If !aChkLan[1]
	MsgInfo(aChkLan[2],"NÃO CONFORMIDADE")
	Return .F.
EndIf

lVIRADA := .F.
aKmsR := NGCONTAP(cFrota985,DTOS(dData985),cHora985,nTpContador)
nHodom := cHodom985
nKmAnt := aKmsR[1]
nKmPos := aKmsR[2]

//KM atual menor ou igual ao anterior
If nHODOM <= aKmsR[1]
	dbselectArea(vArqDia[1])
	dbSetOrder(5)
	dbSeek(xFilial(vArqDia[1],cFilBem)+cFrota985+DTOS(dData985))
	While !Eof() .And. &(vARQDIA[2]) == xFilial(vArqDia[1],cFilBem) .AND. &(vARQDIA[3]) == cFrota985 .And. &(vARQDIA[4]) == dData985
		If &(vARQDIA[7]) == cHodom985
			lKmAnt := .F.
			If &(vARQDIA[5]) == cHora985
				If &(vARQDIA[6]) $ "IQV"	  //I=Implantacao;Q=Quebra;V=Virada diminui 1 minuto
					nRecno := Recno()
					If !NGSTPALT(&(vARQDIA[2]),&(vARQDIA[3]),&(vARQDIA[4]),&(vARQDIA[5]))
						dbGoTo(nRecno)
						MsgInfo(STR0185+NGRETSX3BOX('TP_TIPOLAN',&(vARQDIA[6]))+STR0186,STR0187) //"Registro com mesma data, hora e contador de um lançamento de "##" do Histórico de contador."
						Return .F.
					EndIf
					dbGoTo(nRecno)
				Else
					lVIRADA := .T.
				EndIf
			EndIf
		EndIf
		If &(vARQDIA[7]) > cHodom985
			lKmAnt := .t.
		EndIf
		dbselectArea(vArqDia[1])
		dbSkip()
	End

	If nHODOM = aKmsR[1] .and. aKmsR[4] == "A"
		lKmAnt := .F.
	EndIf
	If nHODOM = aKmsR[1] .And. aKmsR[4] == 'V' .And. ((aKmsR[10] < dData985) .Or. (aKmsR[10] == dData985 .And. aKmsR[11] < cHora985))
		lKmAnt := .F.
	EndIf
	If Altera
		nKmAnt := aKmsR[5]
		If nHODOM > aKmsR[5] .and. aKmsR[6] == 'A'
			lKmAnt := .F.
		EndIf
	EndIf
	If lKmAnt
		MsgInfo(STR0188+Chr(10)+Chr(10)+; //"O valor do contador não pode ser menor ou igual ao valor do contador anterior."
					STR0189+": "+AllTrim(Str(nKmAnt))+Chr(13)+Chr(10)+; //"Contador Anterior"
					STR0049+": "+AllTrim(DTOC(aKmsR[10]))+Chr(13)+Chr(10)+; //"Data"
					STR0050+": "+AllTrim(aKmsR[11])+Chr(13)+Chr(10)+; //"Hora"
					STR0190+": "+AllTrim(Str(cHodom985))+Chr(13)+Chr(10)+; //"Contador Atual
					STR0049+": "+AllTrim(DTOC(dData985))+Chr(13)+Chr(10)+; //"Data"
					STR0050+": "+AllTrim(cHora985)+Chr(10)+Chr(13)+Chr(10)+; //"Hora"
					STR0191+":"+Chr(13)+Chr(10)+; //"Soluções Possíveis"
					STR0192+Chr(13)+Chr(10)+; //"1 - Alterar o campo Contador."
					STR0193,STR0187)  //"2 - Cancelar a Operação."##"NÃO CONFORMIDADE"
		Return .F.
	EndIf
EndIf

//Ha proximo lancamento na STP
If aKmsR[2] <> 0
	If nHODOM > aKmsR[2] //KM atual maior que o posterior
		If aKmsR[8] != dData985 .OR. aKmsR[9] != cHora985
			lKmPos := .T.   // se data ou hora e' diferente, nao permite
		Endif
	EndIf
	If nHODOM = aKmsR[2] .and. aKmsR[3] == 'C'
		lKmPos := .F.
		dbselectArea(vArqDia[1])
		dbSetOrder(5)
		dbSeek(xFilial(vArqDia[1],cFilBem)+cFrota985+DTOS(dData985))
		While !Eof() .And. &(vARQDIA[2]) == xFilial(vArqDia[1],cFilBem) .AND. &(vARQDIA[3]) == cFrota985 .And. &(vARQDIA[4]) == dData985
			If &(vARQDIA[7]) == cHodom985 .AND. &(vARQDIA[6]) == 'C'
				If &(vARQDIA[5]) == cHora985
					lVIRADA := .T.
				EndIf
			EndIf
			dbselectArea(vArqDia[1])
			dbSkip()
		End
	EndIf
	If nHODOM > aKmsR[2] .And. aKmsR[3] $ 'QV' .And. ((aKmsR[8] > dData985) .Or. (aKmsR[8] == dData985 .And. aKmsR[9] > cHora985))
		lKmPos := .F.
	EndIf
	If nHODOM <= aKmsR[2] .And. aKmsR[3] == 'Q' .And. ((aKmsR[8] > dData985) .Or. (aKmsR[8] == dData985 .And. aKmsR[9] > cHora985))
		MsgInfo(STR0194,STR0187)  //"Data, hora e contador menor ou igual ao informado na quebra de contador."##"NÃO CONFORMIDADE"
		Return .F.
	EndIf
	If lKmPos
		MsgInfo(STR0195+Chr(10)+Chr(10)+; //"O valor do contador não pode ser maior ou igual ao valor do contador posterior."
						STR0196+": "+AllTrim(Str(nKmPos))+Chr(13)+Chr(10)+; //"Contador Posterior"
						STR0049+": "+AllTrim(DTOC(aKmsR[8]))+Chr(13)+Chr(10)+; //"Data"
						STR0050+": "+AllTrim(aKmsR[9])+Chr(13)+Chr(10)+; //"Hora"
						STR0190+": "+AllTrim(Str(cHodom985))+Chr(13)+Chr(10)+; //"Contador Atual"
						STR0049+": "+AllTrim(DTOC(dData985))+Chr(13)+Chr(10)+; //"Data"
						STR0050+": "+AllTrim(cHora985)+Chr(10)+Chr(13)+Chr(10)+; //"Hora"
						STR0191+":"+Chr(13)+Chr(10)+; //"Soluções Possíveis"
						STR0192+Chr(13)+Chr(10)+; //"1 - Alterar o campo Contador."
						STR0193,STR0187) //"2 - Cancelar a Operação."##"NÃO CONFORMIDADE"
		Return .F.
	EndIf
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA985CFG³ Autor ³Felipe N. Welter       ³ Data ³ 14/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configuracoes da sessao                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNTA985CFG()

Local oDlg
Local nOp := 0
Local nNewATUPORT := nMVATUPORT
Local nNewVARSHES := nMVVARSHES
Local cCadastro := STR0166  //"[Controle de Portaria] - Configurações"

Define MsDialog oDlg From 0,0 to 140,290 Title cCadastro Pixel

@ 07,05 SAY Upper(STR0163) Of oDlg Pixel Font oFont12B  //"Configurações"

@ 20,08	 To 53,130 Of oDlg Pixel

@ 25,12 SAY STR0167 Of oDlg Pixel Font oFont10  //"Atualização Automática (minutos): "
oSpnBxT1 := TSpinBox():New( 24,105,oDlg,{|x|nNewATUPORT := x*60},20,12,STR0168)  //"Tempo para atualização automática (em minutos)"
oSpnBxT1:SetRange(0,99)
oSpnBxT1:SetValue(nMVATUPORT/60)

@ 40,12 SAY STR0169 Of oDlg Pixel Font oFont10  //"Apresentação de E/S (dias): "
oSpnBxT2 := TSpinBox():New( 39,105,oDlg,{|x|nNewVARSHES := x},20,12,STR0170)  //"Variação dia para apresentação das E/S (últimos dias)"
oSpnBxT2:SetRange(1,99)
oSpnBxT2:SetValue(nMVVARSHES)

oButtonT1 := tButton():New(57,048,STR0024,oDlg,{||nOp := 1,oDlg:End()},26,11,,,,.T.)  //"OK"
oButtonT2 := tButton():New(57,078,STR0025,oDlg,{||nOp := 0,oDlg:End()},26,11,,,,.T.)  //"Cancelar"

Activate Dialog oDlg Centered

If nOp == 1
	//Atualizacao automatica
	If nMVATUPORT != nNewATUPORT
		nMVATUPORT := nNewATUPORT
		oTimer:DeActivate()
		oTimer:nInterval := (nMVATUPORT * 1000)
		If nMVATUPORT > 0
			oTimer:Activate()
		EndIf
	EndIf
	If nMVVARSHES != nNewVARSHES
		nMVVARSHES := nNewVARSHES
		//Apresentacao de E/S
		Processa({ |lEnd| MNT985ES((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA)},STR0067) //"Aguarde... Atualizando E/S"
	EndIf
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985ChkTbl³ Autor ³Felipe N. Welter       ³ Data ³ 04/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica/Cria tabelas no banco antes de montar Querys       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.aTBL - Array de tabelas a verificar                       ³±±
±±³          ³2.cCodEmp - Codigo da Empresa proprietaria das tabelas      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M985ChkTbl(aTBL,cCodEmp)

Local nI

For nI := 1 To Len(aTBL)
	If !(NGOPENDB(aTBL[nI],cCodEmp))
		Return .F.
	EndIf
Next nI

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M985RecCnt³ Autor ³Felipe N. Welter       ³ Data ³ 06/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Conta registros em uma alias (query)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cAlias - Alias para contar regisros              -Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA985                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M985RecCnt(cAlias)

Local nCntRec := 0

dbSelectArea(cAlias)
dbGoTop()
While !Eof()
	nCntRec++
	dbSkip()
EndDo
dbGoTop()

Return nCntRec

//---------------------------------------------------------------------
/*/{Protheus.doc} M985VDTHRS
Função para validação da data e hora da saida dos visitantes

Parâmetro OPC indica se valida data(1) ou hora(2)
@author Felipe Helio dos Santos
@since 01/02/2013
@return lRet
/*/
//---------------------------------------------------------------------
Function M985VDTHRS(nOpc)
Local lRet :=.T.
Local lDtVazio := !Empty(M->TTK_DTSAI) .AND. !Empty(M->TTK_DTENT)
Local lHrVazio := !Empty(M->TTK_HRENT) .AND. !Empty(M->TTK_HRSAI)
If nOpc == 1
	If lDtVazio .AND. M->TTK_DTSAI > dDatabase .OR.;
	   lDtVazio .AND. M->TTK_DTSAI < M->TTK_DTENT
		ShowHelpDlg( STR0062 , ; //"Atenção"
		{ STR0197 } , 2 , ;	 	//"Data de saída não pode ser menor que a data de entrada ou maior que a data do sistema."
		{ STR0198 } , 2 )	 		//"Favor informar uma data de saída válida."
		M->TTK_DTSAI := CTOD("")
		lRet := .F.
	EndIf
EndIf
If nOpc == 2 //Valida hora se as datas forem iguais e forem igual a database
	If (lDtVazio) .AND. (M->TTK_DTENT == M->TTK_DTSAI) .AND. (M->TTK_DTSAI == dDataBase .OR. M->TTK_DTENT == dDataBase)
		If (lHrVazio) .AND. (M->TTK_HRSAI < M->TTK_HRENT .OR. M->TTK_HRSAI > Time())
			ShowHelpDlg( STR0062 , ;
			{ STR0199 } , 2 , ; 		//"Hora de saída não pode ser menor que a hora de entrada ou maior que a hora atual."
			{ STR0200 } , 2 ) 		//"Favor informar hora de saída válida."
			M->TTK_HRSAI := Space(Len(M->TTK_HRSAI))
			lRet := .F.
		EndIf
	EndIf
	      //Valida hora se as datas forem iguais porem menor que a data base
	If (lDtVazio) .AND. (M->TTK_DTENT == M->TTK_DTSAI) .AND. (M->TTK_DTSAI < dDataBase .AND. M->TTK_DTENT < dDataBase)
		If (lHrVazio) .AND. (M->TTK_HRSAI < M->TTK_HRENT)
			ShowHelpDlg( STR0062 , ;
			{ STR0199 } , 2 , ; 		//"Hora de saída não pode ser menor que a hora de entrada ou maior que a hora atual."
			{ STR0200 } , 2 ) 		//"Favor informar hora de saída válida."
			M->TTK_HRSAI := Space(Len(M->TTK_HRSAI))
			lRet := .F.
		EndIf
	EndIf
	    //Valida hora se as datas forem diferentes
	If (lDtVazio) .AND. (M->TTK_DTENT <> M->TTK_DTSAI) .AND. (M->TTK_DTSAI == dDataBase .AND. M->TTK_DTENT < dDataBase)
		If (lHrVazio) .AND. (M->TTK_HRSAI > Time())
			ShowHelpDlg( STR0062 , ;
			{ STR0199 } , 2 , ; 		//"Hora de saída não pode ser menor que a hora de entrada ou maior que a hora atual."
			{ STR0200 } , 2 ) 		//"Favor informar hora de saída válida."
			M->TTK_HRSAI := Space(Len(M->TTK_HRSAI))
			lRet := .F.
		EndIf
	EndIf
EndIf

Return lRet


//---------------------------------------------------------------------
/*/{Protheus.doc} fNextPrev
Controle de paginação das entradas/saídas dos veículos

@param Integer nNextPrev: indica se deve ir para próxima ou página anterior
	1 - Página Anterior, 2 - Próxima Página
@author André Felipe Joriatti
@since 07/09/2013
@return Nil
/*/
//---------------------------------------------------------------------

Static Function fNextPrev( nNextPrev )

	If nNextPrev == PROXIMO

		If ( ++nPagAtu ) > nTotalPag

			nPagAtu := nTotalPag

		EndIf

	ElseIf nNextPrev == ANTERIOR

		If ( --nPagAtu ) < 1

			nPagAtu := 1

		EndIf

	EndIf

	cRecTTIIni := aPgsIniFim[nPagAtu][1]
	cRecTTIFim := aPgsIniFim[nPagAtu][2]

	// Carrega TRB de Entradas/Saídas
	Eval( bAtuNextPrev )
	MNT985ES( cVeiculo,cFilialV,cEmpVeic )

Return Nil



//---------------------------------------------------------------------
/*/{Protheus.doc} fCountTTI
Carrega variáveis usadas no controle de paginação

@param 	String cCODVei: indica código do veículo que deseja recuperar
as entradas e saídas;
@author André Felipe Joriatti
@since 07/09/2013
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fCountTTI( cCODVei,nPagina )

	Local cQuery		:= ""
	Local cAliasQry		:= GetNextAlias()
	Local nRegLastPg	:= 0
	Local nQtReg, nQtPerPg

	Default nPagina		:= 1

	aPgsIniFim := {}

	cQuery := " SELECT TTI.TTI_DTENT, TTI.TTI_HRENT FROM "
	cQuery += RetSQLName( "TTI" ) + " TTI "
	cQuery += " WHERE TTI.TTI_CODVEI = '" + cCODVei + "' "

	If !lMultEmp
		cQuery += " AND TTI.TTI_EMPMOV = TTI.TTI_EMPVEI AND TTI.TTI_EMPMOV = '" + SM0->M0_CODIGO + "' "
	EndIf

	cQuery += " AND TTI.D_E_L_E_T_ != '*' "
	cQuery += " ORDER BY TTI.TTI_DTENT||TTI.TTI_HRENT DESC"

	cQuery := ChangeQuery( cQuery )
	DbUseArea( .T.,"TOPCONN",TCGenQry( ,,cQuery ),cAliasQry,.F.,.T. )

	nQtReg := M985RecCnt( cAliasQry )

	( cAliasQry )->( DbGoTop() )

	While !( cAliasQry )->( EoF() )

		aAdd( aPgsIniFim,{ "",( cAliasQry )->( TTI_DTENT+TTI_HRENT ) } )

		nQtPerPg	:= Min( nRegPerPag, nQtReg-nRegLastPg ) //Quantidade de registros da pagina atual
		nRegLastPg	+= nQtPerPg //Quantidade de processados até o momento

		If nQtPerPg > 1
			( cAliasQry )->( DbSkip( nQtPerPg-1 ) )
		EndIf

		 aPgsIniFim[Len( aPgsIniFim )][1] := ( cAliasQry )->( TTI_DTENT+TTI_HRENT )

		 ( cAliasQry )->( DbSkip() )

	End While

	If Len( aPgsIniFim ) == 0
		aAdd( aPgsIniFim,{ "", "" } )
	EndIf

	nTotalPag  := Len( aPgsIniFim )
	nPagAtu    := nPagina
	cRecTTIIni := aPgsIniFim[nPagAtu][1]
	cRecTTIFim := aPgsIniFim[nPagAtu][2]

	Eval( bAtuNextPrev )

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fAtuTRBVeic
Função que invoca a atualização da TRB de veículos filtrando por um único
bem

@param String cCodBem: Indica código do bem que deseja filtrar na query
de carregamento da TRB de veículos
@author André Felipe Joriatti
@since 25/10/2013
@return Nil: ever Nil
/*/
//---------------------------------------------------------------------

Static Function fAtuTRBVeic( cCodBem )

	Processa( { |lEnd| MNT985VEI( cDeEF,cAteEF,cTipList,cCodBem ) },;
				STR0001 ) // "Aguarde... Atualizando Veículos"

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fBusVeic
Função que invoca a atualização da TRB de veículos filtrando por um único
bem

@param String cEF1: De Empresa/Filial
@param String cEF2: Até Empresa/Filial
@param String cTPL: Tipo/Situação dos veículos para listar
@param String cCodBem: Indica código do bem que deseja filtrar na query
@author Tainã Alberto Cardoso
@since 10/12/2015
@return Nil: ever Nil
/*/
//---------------------------------------------------------------------
Static Function fBusVeic(cEF1,cEF2,cTPL,cCodBR)

	Local _cGetDB := TcGetDb()
	Local cAliasQry := GetNextAlias()
	Local bBloc := {|| AllTrim(NGRETCPEMP("SX6",01,"X6_CONTEUD",Space(02)+"MV_NGMULEM",SM0->M0_CODIGO))$"S/P"}
	Local nX
	Local lEptcCodBR := Empty( cCodBR )

	cEF1 := If(lMultEmp, SubStr(cEF1,1,2)+NGTROCAFILI("ST9",SubStr(cEF1,3,Len(cEF1)),SubStr(cEF1,1,Len(cEF1))) , NGTROCAFILI("ST9",cEF1))
	cEF2 := If(lMultEmp, SubStr(cEF2,1,2)+NGTROCAFILI("ST9",SubStr(cEF2,3,Len(cEF1)),SubStr(cEF2,1,Len(cEF2))) , NGTROCAFILI("ST9",cEF2))

	DbSelectArea( cTRBVei )
	//cSeek := If( lMultEmp,( cTRBVei )->CODBEM,( cTRBVei )->FILIAL + ( cTRBVei )->CODBEM )

	If lMultEmp
		cQuery  := ""
		aSM0Emp := NGArrayEmp(bBloc)
		For nX := 1 To Len(aSM0Emp)
			If M985ChkTbl({"TTM","ST9","TQY"},aSM0Emp[nX][1]) .And. (If(lMVROTAS,M985ChkTbl({"TTT"},aSM0Emp[nX][1]),.T.))
				cQuery += "SELECT TTM.TTM_EMPROP AS EMPST9, TTM.TTM_FILPRO AS FILST9, TTI.TTI_EMPMOV AS EMPTTI, TTI.TTI_FILMOV AS FILTTI,"
				cQuery += " ST9.T9_FILIAL, ST9.T9_CODBEM, ST9.T9_PLACA, ST9.T9_STATUS, TQY.TQY_DESTAT, TQY.TQY_FILIAL, TTI.TTI_TIPMOV"
				If lMVROTAS
					cQuery += ", TTT.TTT_CODROT, TTT.TTT_NMROTA"
				EndIf
				cQuery += " FROM "+RetSQLName("TTM")+" TTM"
				cQuery += " JOIN "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","ST9",aSM0Emp[nX,1])+" ST9 ON TTM.TTM_CODBEM = ST9.T9_CODBEM"
				cQuery += " LEFT JOIN "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","TQY",aSM0Emp[nX,1])+" TQY ON ST9.T9_STATUS = TQY.TQY_STATUS"
				If NGRETCPEMP("SX2",01,"X2_MODO","ST9",aSM0Emp[nX,1]) == NGRETCPEMP("SX2",01,"X2_MODO","TQY",aSM0Emp[nX,1])
					cQuery += " AND (TQY.TQY_FILIAL IS NULL OR TQY.TQY_FILIAL = ST9.T9_FILIAL)"
				EndIf
				cQuery += " LEFT JOIN "+RetSQLName("TTI")+" TTI ON ST9.T9_FILIAL = TTI.TTI_FILVEI"
				cQuery += " AND ST9.T9_CODBEM = TTI.TTI_CODVEI"

				If lMVROTAS
					cQuery += " LEFT JOIN "+NGRETCPEMP("SX2",01,"X2_ARQUIVO","TTT",aSM0Emp[nX,1])+" TTT ON TTI.TTI_TIPMOV='2' AND TTI.TTI_ROTASA = TTT.TTT_CODROT"
				EndIf
				cQuery += " WHERE  (T9_CATBEM = '2' OR T9_CATBEM = '4') AND T9_SITBEM = 'A' AND T9_ESTRUTU = 'N'"
				If (cTPL == '2') //Em Viagem
					cQuery += " AND TTI.TTI_TIPMOV = '2'"
				ElseIf (cTPL == '3') //Na Garagem
					cQuery += " AND TTI.TTI_TIPMOV = '1'"
				EndIf
				cQuery += " AND (TTM.TTM_EMPROP||TTM.TTM_FILPRO >= '"+cEF1+"')"
				cQuery += " AND (TTM.TTM_EMPROP||TTM.TTM_FILPRO <= '"+cEF2+"')"

				cQuery += " AND ( (TTI.TTI_DTENT||TTI.TTI_HRENT) = "

				cQuery += " AND (TTI.TTI_DTENT IS NULL AND TTI.TTI_HRENT IS NULL )"

				cQuery += " AND (TQY.D_E_L_E_T_ IS NULL OR TQY.D_E_L_E_T_ <> '*')  AND ST9.D_E_L_E_T_ <> '*'"
				cQuery += " AND (TTI.D_E_L_E_T_ IS NULL OR TTI.D_E_L_E_T_ <> '*')"
				If lMVROTAS
					cQuery += " AND (TTT.D_E_L_E_T_ IS NULL OR TTT.D_E_L_E_T_ <> '*')"
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ PE para alterar o filtro do carregamento do browse inicial            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("MNTA9856")
					//cQuery := U_MNTA9856(cQuery)
					cQuery := ExecBlock("MNTA9856",.F.,.F.,{cQuery,aSM0Emp[nX,1]})
				EndIf

				// Filtra pelo código do bem caso o mesmo tenha sido informado
				If !lEptcCodBR
					cQuery += " AND T9_CODBEM = '" + PadR( cCodBR,TAMSX3( "T9_CODBEM" )[1] ) + "'"
				EndIf

				If nX == Len(aSM0Emp)
					cQuery += " ORDER BY EMPST9, FILST9, T9_CODBEM"
				Else
					cQuery += " UNION "
				EndIf
			EndIf
		Next nX
	Else
		cQuery := "SELECT '"+SM0->M0_CODIGO+"' AS EMPST9, ST9.T9_FILIAL AS FILST9, TTI.TTI_EMPMOV AS EMPTTI,TTI.TTI_FILMOV AS FILTTI,"
		cQuery += " ST9.T9_FILIAL,ST9.T9_CODBEM,ST9.T9_PLACA,ST9.T9_STATUS,TQY.TQY_DESTAT,TQY.TQY_FILIAL,TTI.TTI_TIPMOV"
		If lMVROTAS
			cQuery += ", TTT.TTT_CODROT, TTT.TTT_NMROTA"
		EndIf
		cQuery += " FROM "+RetSQLName("ST9")+" ST9"
		cQuery += " LEFT JOIN "+RetSQLName("TQY")+" TQY ON ST9.T9_STATUS = TQY.TQY_STATUS"
		If NGRETCPEMP("SX2",01,"X2_MODO","ST9",SM0->M0_CODIGO) == NGRETCPEMP("SX2",01,"X2_MODO","TQY",SM0->M0_CODIGO)
			cQuery += " AND (TQY.TQY_FILIAL IS NULL OR TQY.TQY_FILIAL = ST9.T9_FILIAL)"
		EndIf
		cQuery += " LEFT JOIN "+RetSQLName("TTI")+" TTI ON ST9.T9_FILIAL = TTI.TTI_FILVEI AND ST9.T9_CODBEM = TTI.TTI_CODVEI"

		If lMVROTAS
			cQuery += " LEFT JOIN "+RetSQLName("TTT")+" TTT ON TTI.TTI_TIPMOV='2' AND TTI.TTI_ROTASA = TTT.TTT_CODROT "
			cQuery += " AND TTT.TTT_EMPROP = '"+SM0->M0_CODIGO+"' AND TTT.TTT_FILPRO = '"+xFilial("TTT")+"'"
		EndIf
		cQuery += " WHERE (T9_CATBEM = '2' OR T9_CATBEM = '4') AND T9_SITBEM = 'A' AND T9_ESTRUTU = 'N'"
		If (cTPL == '2') //Em Viagem
			cQuery += " AND TTI.TTI_TIPMOV = '2' "
		ElseIf (cTPL == '3') //Na Garagem
			cQuery += " AND TTI.TTI_TIPMOV = '1' "
		EndIf
		cQuery += " AND (ST9.T9_FILIAL >= '"+cEF1+"') AND (ST9.T9_FILIAL <= '"+cEF2+"')"

		cQuery += " AND (TTI.TTI_DTENT IS NULL AND TTI.TTI_HRENT IS NULL )"

		cQuery += " AND (TQY.D_E_L_E_T_ IS NULL OR TQY.D_E_L_E_T_ <> '*')  AND ST9.D_E_L_E_T_ <> '*'"
		cQuery += " AND (TTI.D_E_L_E_T_ IS NULL OR TTI.D_E_L_E_T_ <> '*')"
		If lMVROTAS
			cQuery += " AND (TTT.D_E_L_E_T_ IS NULL OR TTT.D_E_L_E_T_ <> '*')"
		EndIf

		// Filtra pelo código do bem caso o mesmo tenha sido informado
		If !lEptcCodBR
			cQuery += " AND T9_CODBEM = '" + PadR( cCodBR,TAMSX3( "T9_CODBEM" )[1] ) + "'"
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ PE para alterar o filtro do carregamento do browse inicial            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("MNTA9856")
			cQuery := ExecBlock("MNTA9856",.F.,.F.,{cQuery,SM0->M0_CODIGO})
		EndIf

		cQuery += " ORDER BY EMPST9, FILST9, T9_CODBEM"
	EndIf

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

	dbSelectArea(cAliasQry)
	ProcRegua(M985RecCnt(cAliasQry))

	DbSelectArea( cAliasQry )
	DbGoTop()

	While !EoF()

		IncProc()

		If !lEptcCodBR
			NGDBAREAORDE( cTRBVei,If( lMultEmp,02,01 ) )
			DbSeek( If( lMultEmp,( cAliasQry )->T9_CODBEM,( cAliasQry )->FILST9 + ( cAliasQry )->T9_CODBEM ) )
		EndIf

		RecLock( cTRBVei,lEptcCodBR )
		(cTRBVei)->EMPRESA := (cAliasQry)->EMPST9
		(cTRBVei)->FILIAL  := (cAliasQry)->FILST9
		(cTRBVei)->CODBEM  := (cAliasQry)->T9_CODBEM
		(cTRBVei)->PLACA   := (cAliasQry)->T9_PLACA

		(cTRBVei)->TIPMOV	 := (cAliasQry)->TTI_TIPMOV
		If (cAliasQry)->TTI_TIPMOV = '1' //Filial
			(cTRBVei)->LOCAL  := NGSEEKSM0((cAliasQry)->EMPTTI+(cAliasQry)->FILTTI,{"M0_NOME"})[1]
		ElseIf (cAliasQry)->TTI_TIPMOV = '2' //Rota
			(cTRBVei)->LOCAL  := If(lMVROTAS,(cAliasQry)->TTT_NMROTA,STR0165)  //"Em Viagem"
	 	EndIf
		(cTRBVei)->EMPTTI  := (cAliasQry)->EMPTTI
		(cTRBVei)->FILTTI  := (cAliasQry)->FILTTI

		(cTRBVei)->STATUS  := (cAliasQry)->T9_STATUS
		(cTRBVei)->DESTAT  := (cAliasQry)->TQY_DESTAT
		(cTRBVei)->BLOQPT  := "F" // False

		MsUnLock( cTRBVei )

		NGDBSELSKIP( cAliasQry )

	End While

	(cAliasQry)->(dbCloseArea())

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} MNT985HRET
Inclusão de Histórico Retroativo

@author Bruno Lobo de Souza
@since 15/12/2015
@return Nil: ever Nil
/*/
//---------------------------------------------------------------------
Function MNT985HRET( nOpcX )

	Local lRet := .T.
	Local aOldNgBtn := ACLONE(aNgButton)
	Local cOldEmp := cEmpAnt
	Local dData, cHora
	Local cRotaEnt, cRotaSai

	//Variaveis para NGCAD01 (TTI)
	Private cCADASTRO	:= Oemtoansi(STR0211)  //"[Controle de Portaria] - Inclusão Histórico Retroativo"
	Private aRELAC		:= {}
	Private aVARNAO		:= {}
	Private aCHOICE		:= {}
	Private bNGGRAVA	:= {|| GravSai985()}
	Private INCLUI		:= .F.
	Private aNgButton	:= {}
	Private cROTA		:= ""
	Private nOpc 		:= nOpcX  //variavel acessivel pelos PE's

	//Variaveis para contadores
	Private cHORCON1 := cHORCON2  := '  :  '
	Private TIPOACOM := TIPOACOM2 := .F.
	Private lCHKCON1 := lCHKCON2  := .F.

	//Prepara ALIAS's
	NGPrepTBL( { {"ST9"}, {"STP"}, {"TPE"}, {"TPP"}, {"TQS"}, {"TT8"}, {"STZ"} }, (cTRBVei)->EMPRESA )

	//WHEN dos campos de Contador
	dbSelectArea( "ST9" )
	dbSetOrder( 01 )
	dbSeek( (cTRBVei)->FILIAL + (cTRBVei)->CODBEM )
	TIPOACOM := ST9->T9_TEMCONT == "S"
	dbSelectarea( "TPE" )
	dbSetorder( 01 )
	TIPOACOM2 := If( dbSeek( NGTROCAFILI( "TPE", (cTRBVei)->FILIAL, (cTRBVei)->EMPRESA ) + (cTRBVei)->CODBEM ), .T., .F. )

	//Seleciona dados referente a movimentacao anterior
	dData	:= If( nOpcX==3, dDataBase, TTI->TTI_DTSAI )
	cHora	:= If( nOpcX==3, Substr( Time(), 1, 5 ), TTI->TTI_HRSAI )
	aUltTTI := M985UltTTI( (cTRBVei)->CODBEM,(cTRBVei)->FILIAL, (cTRBVei)->EMPRESA, 1, { "TTI_ROTAEN", "TTI_ESCENT" }, dData, cHora, 1 )
	aNxtTTI := M985UltTTI( (cTRBVei)->CODBEM,(cTRBVei)->FILIAL, (cTRBVei)->EMPRESA, 1, { "TTI_ROTAEN", "TTI_ESCENT" }, dData, cHora, 2 )

	/*If lMVROTAS
		cRota := aUltTTI[5]//TTI->TTI_ROTAEN
		aAdd(aRELAC,{"TTI_ROTAEN","cRota"})

		nIndic := If(lMultEmp,06,05)
		cChave := If(!lMultEmp,SM0->M0_CODIGO+xFilial("TTI"),"")+cROTA+;
					If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO)+;
					If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL)
		cChave1 := If(!Empty(NGSEEK('TTS',cChave,nIndic,'TTS_DESCRI')) .And. NGSEEK('TTS',cChave,nIndic,'TTS_TIPESC') != "1",;
		           cChave,SubStr(cChave,1,Len(cChave)-2-Len(TTS->TTS_FILESC))+Replicate('0',Len(TTS->TTS_FILESC)))
		aAdd(aRELAC,{'TTI_ESCENT',"NGSEEK('TTS',cChave1,nIndic,'TTS_CODIGO')"})
	EndIf*/

	//WHEN dos campos de Rota/Escala
	If lRet .And. !Empty(aTRAVEL) //em decorrencia de lMVROTAS

		lROTA	:= .T.
		lESCALA	:= .F.

		//Se a rota ja estiver sendo usada em outra movimentacao da mesma viagem, nao permite alterar
		If lRet .And. nOpcX != 3
			aNxtTTI := M985UltTTI((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA,1,{"TTI_ROTAEN","TTI_ESCENT"},dData,cHora,2)
			lROTA := !Empty(aNxtTTI) .And. TTI->TTI_ROTASA != aNxtTTI[5]
		EndIf

		If lRet .And. !lROTA
			aAdd(aRELAC,{"TTI_ROTASA","aUltTTI[5]"})
			aAdd(aRELAC,{"TTI_ESCSAI","TTI->TTI_ESCENT"})
		EndIf
	EndIf

	//Inicializador padrão dos campos
	aAdd(aRELAC,{"TTI_EMPMOV","SM0->M0_CODIGO"})
	aAdd(aRELAC,{"TTI_FILMOV","FWCodFil()"})
	aAdd(aRELAC,{"TTI_EMPVEI","(cTRBVei)->EMPRESA"})
	aAdd(aRELAC,{"TTI_FILVEI","(cTRBVei)->FILIAL"})
	aAdd(aRELAC,{"TTI_CODVEI","(cTRBVei)->CODBEM"})
	aAdd(aRELAC,{"TTI_DTENT","CTOD('')"})
	aAdd(aRELAC,{"TTI_HRENT","'  :  '"})
	aAdd(aRELAC,{"TTI_DTSAI","CTOD('')"})
	aAdd(aRELAC,{"TTI_HRSAI","'  :  '"})
	aAdd(aRELAC,{"TTI_TIPMOV","'2'"})
	aAdd(aRELAC,{"TTI_USUENT","SubStr(cUserName,1,25)"})
	aAdd(aRELAC,{"TTI_USUSAI","SubStr(cUserName,1,25)"})

	//Campos retirados de tela
	aAdd(aVARNAO,'TTI_DESROT')
	aAdd(aVARNAO,'TTI_DESESC')
	aAdd(aVARNAO,'TTI_TIPMOV')
	aAdd(aVARNAO,'TTI_USUENT')
	aAdd(aVARNAO,'TTI_USUSAI')
	If !lMVROTAS
		aAdd(aVARNAO,'TTI_ROTAEN')
		aAdd(aVARNAO,'TTI_ESCENT')
		aAdd(aVARNAO,'TTI_DESESC')
		aAdd(aVARNAO,'TTI_ROTASA')
		aAdd(aVARNAO,'TTI_DESROT')
		aAdd(aVARNAO,'TTI_ESCSAI')
	EndIf

	If lRet
		If nOpcX == 3
			dbSelectArea((cTRBOS))
			If Eof() .Or. (!Eof() .And. (cTRBOS)->CODBEM != (cTRBVei)->CODBEM)
				MNT985SEL((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA)
			EndIf

			If (cTRBVei)->BLOQPT == "T"
				MsgAlert(STR0126+CHR(13)+;  //"Existe pelo menos um Servico / Sintoma / Etapa nas Ordens de Servico"
				STR0127,STR0128)  //"que bloqueia a saida deste veículo!"##"Bloqueio de Saída"
				lRet := .F.
			EndIf
		EndIf
	EndIf

	//Monta a tela para realizar a inclusão do histórico retroativo ENTRADA+SAIDA
	If nOpcX == 3
		If lRet
			aCHOICE := NGCAMPNSX3( "TTI", aVARNAO )
			aAdd( aCHOICE, 'NOUSER' )  //mantem apenas campos de usuario de aCHOICE

			//Realiza Inclusão do Histórico retroativo
			SetInclui()
			NGCAD01("TTI",Recno(),3)
			fCountTTI( ( cTRBVei )->CODBEM )
			INCLUI := .F.
			ALTERA := .F.
		EndIf
	EndIf

	//Retorna ALIAS's original
	NGPrepTBL( { {"ST9"}, {"STP"}, {"TPE"}, {"TPP"}, {"TQS"}, {"TT8"}, {"STZ"} }, cOldEmp )
	aNgButton := ACLONE(aOldNgBtn)

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} fVldIncHis
Valida Inclusão de Histórico Retroativo

@author Bruno Lobo de Souza
@since 15/12/2015
@return Boolean
/*/
//---------------------------------------------------------------------
Static Function fVldIncHis()

	Local lRet	:= .T.
	Local aFirsTTI	:= {}
	Local aLastTTI	:= {}
	Local aOutTTI	:= {}
	Local aInTTI	:= {}

	If ( dDataBase - M->TTI_DTENT ) > nMVVARSHES
		ShowHelpDlg("INVALIDO",{STR0208,""},2,{STR0209+ cValToChar(nMVVARSHES) +STR0210,""},2) //"Data/hora é anterior a variação de dias permitida."##"Altere o conteudo do parâmetro MV_NGVDMES ou informe uma movimentação de no maximo "##" dias atras."
		lRet := .F.
	EndIf

	//seleciona dados referente a movimentacao anterior
	aFirsTTI	:= M985UltTTI((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA,1,{"TTI_ROTASA","TTI_ESCSAI"},M->TTI_DTENT,M->TTI_HRENT,1)
	aLastTTI	:= M985UltTTI((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA,1,{"TTI_ROTAEN","TTI_ESCENT"},M->TTI_DTENT,M->TTI_HRENT,2)

	aOutTTI		:= M985UltTTI((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA,2,{"TTI_ROTASA","TTI_ESCSAI"},M->TTI_DTENT,M->TTI_HRENT,1)
	aInTTI		:= M985UltTTI((cTRBVei)->CODBEM,(cTRBVei)->FILIAL,(cTRBVei)->EMPRESA,1,{"TTI_ROTAEN","TTI_ESCENT"},M->TTI_DTSAI,M->TTI_HRSAI,2)

	If Empty(aFirsTTI) .And. lRet
		ShowHelpDlg("INVALIDO",{STR0203,""},2,{STR0184,""},2) //"Data/hora é anterior a primeira movimentação."##"Altere data/hora maiores que a entrada inicial."
		lRet := .F.
	ElseIf Empty(aLastTTI) .And. lRet
		ShowHelpDlg("INVALIDO",{STR0204,""},2,{STR0205,""},2) //"Data/hora é posterior a ultima movimentação."##""Para essa movimentação utilize o botão de inclusão.""
		lRet := .F.
	ElseIf ( Empty(aOutTTI) .Or. Empty(aInTTI) ) .And. lRet
		ShowHelpDlg("INVALIDO",{STR0206,""},2,{STR0207,""},2) //"Data/hora é anterior a primeira movimentação."##"Altere data/hora maiores que a entrada inicial."
		lRet := .F.
	EndIf

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} MNT985INIP
Valida Inclusão de Histórico Retroativo

@author Bruno Lobo de Souza
@since 15/12/2015
@return Boolean
/*/
//---------------------------------------------------------------------
Function MNT985INIP( cType )

	Local cDesc := ""
	Local cRota := If( M->TTI_TIPMOV == "2", M->TTI_ROTASA, M->TTI_ROTAEN )
	Local cEsc  := If( M->TTI_TIPMOV == "2", M->TTI_ESCSAI, M->TTI_ESCENT )

	If cType == "1" //Descrição da rota
		If cRota == "ENTRAD"
			cDesc := "ENTRADA INICIAL NO SISTEMA"
		Else
			cDesc := Posicione("TTT", 2, xFilial("TTT")+cRota, "TTT_NMROTA")
		EndIf
	ElseIf cType == "2" //Descrição da escala
		If cEsc == '000'
			cDesc := NGRETSX3BOX("TTS_TIPESC","4")
		Else
			cDesc := Posicione("TTS", 2, xFilial("TTS")+cESC, "TTS_DESCRI")
		EndIf
	EndIf

Return cDesc
