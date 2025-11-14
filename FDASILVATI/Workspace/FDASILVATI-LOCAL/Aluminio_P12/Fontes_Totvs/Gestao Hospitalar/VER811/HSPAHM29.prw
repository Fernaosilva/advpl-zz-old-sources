#INCLUDE "HSPAHM29.CH"                
#INCLUDE "PROTHEUS.CH" 
#include "TopConn.ch"
#INCLUDE "VKEY.CH"

Static lExecFilt := .F.
Static lM29ChaExt := .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ HSPAHM29 ³ Autor ³ Paulo Emidio de Barros³ data ³ 02/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Agenda Ambulatorial                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAHSP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³STR 	     ³ Ultimo utilizado -> STR0069                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Eduardo A.  ³18/05/06³XXXXXX³ Inclusao da Funcao HS_VldM29()           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHM29()
Local bKeyF12
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro  := OemToAnsi(STR0001) //"Agenda Ambulatorial"
Private aSitAtende := {}
Private lFilGm1    := .T.   
Private cGcsTipLoc := "5" 
Private cGcsCodLoc := "" //Setor selecionado 
Private cGD4RegGer := "" //Campo utilizado na consulta padrao GD4
Private cVersao		 := GetVersao()
Private lM29SimNao := .T.
Private cFilM29 := ""
// SET KEY VK_F10 TO IODLG()
                                  
Aadd(aSitAtende,{"HSPAgeLiv()","BR_VERDE"   }) //Horario Livre
Aadd(aSitAtende,{"HSPAgeOcu()","BR_VERMELHO"}) //Horario Ocupado
Aadd(aSitAtende,{"HSPEncOcu()","BR_PRETO"   }) //Horario Ocupado
Aadd(aSitAtende,{"HSPAgePar()","BR_AMARELO" }) //Horario Bloqueado
Aadd(aSitAtende,{"HSPAgeAte()","BR_PINK"    }) //Horario Atendido
Aadd(aSitAtende,{"HSPAgeOcB()","BR_AZUL"    }) //Horario Bloqueado/Ocupado
Aadd(aSitAtende,{"HSPAgeAgC()","BR_LARANJA" }) //Horario Bloqueado/Ocupado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//³    6 - Altera determinados campos sem incluir novos Regs     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := {}

Aadd(aRotina,{OemToAnsi(STR0002), "AxPesqui"   , 0, 1}) //"Pesquisar" 
Aadd(aRotina,{OemToAnsi(STR0004), "HSPM29Atu"  , 0, 3}) //"A&gendar"
Aadd(aRotina,{OemToAnsi(STR0003), "HSPM29Atu"  , 0, 4}) //"Cancelar"
Aadd(aRotina,{OemToAnsi(STR0006), "HSPM29Atu"  , 0, 4}) //"Transferir"
Aadd(aRotina,{OemToAnsi(STR0005), "HSPM29Atu"  , 0, 4}) //"Alterar"
Aadd(aRotina,{OemToAnsi(STR0080), "HS_ConsAge('A')", 0, 1}) //"Consultar"
Aadd(aRotina,{OemToAnsi(STR0109), "HS_M29CFM"  , 0, 4}) //"Confirmar"
Aadd(aRotina,{OemToAnsi(STR0126), "HS_M29Pac"  , 0, 2}) //"Paciente"
Aadd(aRotina,{OemToAnsi(STR0108), "HS_M29EXT"  , 0, 2}) //"Extrato"
Aadd(aRotina,{OemtoAnsi(STR0152), "HS_RelM29"  , 0, 2}) //"Docs/Relat."
Aadd(aRotina,{OemToAnsi(STR0007), "HSPAHM29Leg", 0, 3}) //"Legenda"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Solicita e filtra os Setores validos para o Atendimento Amb. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( HSPM29Perg() )     
 
 lM29ChaExt := .F.

	bKeyF12 := SetKey(VK_F12,{||HSPM29Perg()})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia o Filtro no Browse                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	HSPM29FilBrw(.F., .T.)
		
	mBrowse(06, 01, 22, 75, "GM8",,,,,, aSitAtende,,,,,,,, cFilM29)
	
	dbSelectArea("GM8")
	dbClearFilter()
	
	SetKey(VK_F12, bKeyF12)

EndIf 

Return(NIL)                                 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ HSPM29Atu³ Autor ³Paulo Emidio de Barros ³ Data ³02/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Agendamento Ambulatorial                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29Atu(EXPC1,EXPN1,EXPN2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = Alias do arquivo                                   ³±±
±±³          ³ EXPN1 = Numero do registro                                 ³±±
±±³          ³ EXPN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ HSPM29Atu                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                 
Function HSPM29Atu(cAlias,nReg,nOpc)
Local bOk       := {||If(!Obrigatorio(aGets,aTela).Or.!HSPM29VerHorEnc(nFldAtu).Or.!HS_VldM29(nOpc),NIL,(HSPM29SavAge(NIL,nFldAtu,NIL,nDiaAgeAtu),HSPM29Grv(nOpc),oDlg:End()))}
Local bCancel   := {||FS_BCancel(), oDlg:End()}
Local aButtons  := {}      
Local aCpoEnc   := {} 
Local aAltEnc   
Local cCpoEnc   := " "
Local oSay
//Local oBotao1
//Local oBotao2
Local aTitulos  := {}
Local aPaginas  := {}
Local oVermelho
Local oAmarelo
Local oVerde
Local lDataAtu  := .T.
Local nFld      := 0
Local lRegAtu   := .F. //Indica se o Filtro da Agenda sera acionado somente no registro corrente
Local aAreaAnt  := {}                                  
Local aCoordEnc := {}
Local cMsgAge   := " "
Local lHelp     := .F.

Local lRes800			:= .F.
Local oPanel1
Local oPanel2
Local aInfo
Local aPMemo
Local aPEnc
Local aResol
Local	aPCal 				:= Array(1)
Local aSList 			:= Array(2)  

//definicoes para identificar o tipo de agenda *** Programador: Marcelo Jose 21/07/2005
Local bATipo    := {|A,B|IIf(A#B,cTipoAg:="A",cTipoAg:= "A") }

Private oEnchoice 
Private cTipoAg  //pega tipo de agenda do parametro A=amb/P=PA

Private oDlg       
Private oFont                       
Private nOpcSav := nOpc //Salva a opcao do aRotina

Private aGets    := {}
Private aTela    := {}
Private aSize    := MsAdvSize() //Define as coordenadas da tela                         

Private aOBJETOS := Array(2)
Private aAgenda  := {}      
Private oFolder 

Private oObsPlano
Private oObsProc
Private oObsProf
Private cObsPlano := " "
Private cObsProc  := " "
Private cObsProf  := " "

//Objetos principais do Agendamento
Private oCalend
Private oAno                            
Private oMeses           
Private cAno   := StrZero(Year(dDataBase),4)
Private aMeses := {}
Private cMes   := " "
                     
Private nFldAtu    := 1 //Folder Atual
Private nFldAnt    := 1 //Folder Anterior
Private nDiaAgeAnt := 1 //Posicao do Dia Anterior no Vetor das Marcacoes
Private nDiaAgeAtu := 1 //Posicao do Dia Atual no Vetor das Marcacoes

Private aHeaderGM8 := {}
Private aColsGM8   := {}                 
Private nUsadoGM8  := 0     

Private nCodAge := 0
Private nStatus := 0
Private nRegGer := 0
Private nMatric := 0
Private nNomPac := 0
Private nCodPla := 0
Private nDesPla := 0
Private nCodPro := 0
Private nDesPro := 0
Private nCodCRM := 0
Private nNomCRM := 0
Private nAgenda := 0
Private nHorAge := 0
Private nCodLoc := 0
Private nDesDis := 0
Private nHorIni := 0
Private nHorFin := 0
Private nSqCatP := 0
Private nDsCatP := 0

Private nLastFld  := 0 //Ultimo Folder 
Private nLastDay  := 0 //Ultimo Dia Agendado
Private nLastHour := 0 //Ultima Hora

Private aTrfHorAge := {} //Vetor que armazena o Registro a ser Transferido
Private oBrwTrf 
Private cFilAtu    := " "
Private cFilAgeAtu := " "
Private cCrmAtu    := " "
Private cDatAgeAtu := " "
Private cHorAgeAtu := " "
Private cStatAtu   := " "
Private cStatus    := GM8->GM8_STATUS 
Private cGCM_CODCON:= " "
Private lRetoPaci  := .F.

//Variaveis utilizadas nos filtros
Private cGczCodPla := " "   
Private cGm7OriCan := " "      //Origem do Cancelamento 
Private lDataBase  := .T.      //indica se o Filtro da Agenda sera acionado a partir da Data Base do Sistema
Private cGbjCodEsp := " "             
Private cGbhCodPac := ""  // Variavel que recebe o retorno da consulta padrão GH1 (Pacientes)
Private cGfvPlano  := "" //Filtro de categoria do plano GFV

//Define as variaveis utilizadas na consulta SXB "GM8" para retorno do primeiro horario disponivel
Private cPriDia  := " "
Private cPriHor  := " "
Private nDiasRet := 0

Eval( bATipo,TRIM(FunName()),"HSPAHM29" )

If "MP8.11"$cVersao
	aResol := GetScreenRes()
	If aResol[1] == 800 .and. aResol[2] == 600  // Resolucao 800 x 600
		lRes800 := .T.
	Endif
Else
	If	oMainWnd:nRight < 1020 .and. oMainWnd:nBottom	 < 637
		lRes800 := .T.
	Endif
Endif

If (nOpc==3 .Or. nOpc==4 .Or. nOpc==5) //Cancelar; Transferir; Alterar
	
	If GM8->GM8_STATUS == "3" //Horario Atendido
		cMsgAge := STR0069 //"O Horario selecionado ja foi atendido"
		lHelp   := .T.

	Else 
		cMsgAge := STR0056+aRotina[nOpc,1]+STR0057 //"Nao sera possivel " ### " o Horario selecionado na Agenda" 
		
		//If GM8->GM8_STATUS <> "1" .AND. GM8->GM8_STATUS <> "4"
		If !(GM8->GM8_STATUS $ "1/4/5") 
			lHelp := .T.
		EndIf                     
		
		If GM8->GM8_DATAGE < dDataBase	
			cMsgAge += STR0058 //", com Data retroativa"
			lHelp   := If(lHelp,lHelp,.T.)
		EndIf                           
		
		If (GM8->GM8_DATAGE == dDataBase) .And. (GM8->GM8_HORAGE < SubStr(Time(),1,5))
			cMsgAge += STR0059 //", pois o Horario ja foi expirado"	
			lHelp   := If(lHelp,lHelp,.T.)
		EndIf

	EndIf
		
	If lHelp
		HS_MsgInf(OemToAnsi(cMsgAge), STR0086, STR0079)  //"Agendamento Ambulatorial"
		Return(NIL)	
 EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos que deverao ser editados na Enchoice                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aCpoEnc,"GM8_FILAGE") 
Aadd(aCpoEnc,"GM8_MATRIC")
Aadd(aCpoEnc,"GM8_REGGER")
Aadd(aCpoEnc,"GM8_NOMPAC")
Aadd(aCpoEnc,"GM8_TELPAC")
Aadd(aCpoEnc,"GM8_CODPRO") 
Aadd(aCpoEnc,"GM8_DESPRO") 
Aadd(aCpoEnc,"GM8_CODPLA") 
Aadd(aCpoEnc,"GM8_DESPLA") 
Aadd(aCpoEnc,"GM8_SQCATP") 
Aadd(aCpoEnc,"GM8_DSCATP") 
Aadd(aCpoEnc,"GM8_CODCRM") 
Aadd(aCpoEnc,"GM8_NOMCRM")      
Aadd(aCpoEnc,"GM8_OBSERV")      

//Exibe o motivo somente nas opcoes: Cancelar e Transferir
If (nOpc==3 .Or. nOpc==4)  
	Aadd(aCpoEnc,"GM8_MOTIVO")
	Aadd(aCpoEnc,"GM8_DESMOT")
	Aadd(aCpoEnc,"GM8_ORICAN")
EndIf	                      

//Define se edita o primeiro registro posicionado nas opcoes: Cancelar, Transferir e Alterar
If (nOpc==3 .Or. nOpc==4 .Or. nOpc==5 )
	lRegAtu := .T.
	
	//Define a chave de pesquisa a ser utilizada nas opcoes: Transferir, Cancelar e Alterar
	cFilAtu    := GM8->GM8_FILIAL
	cFilAgeAtu := GM8->GM8_FILAGE
	cCrmAtu    := GM8->GM8_CODCRM
	cDatAgeAtu := dTos(GM8->GM8_DATAGE)
	cHorAgeAtu := GM8->GM8_HORAGE
	cStatAtu   := GM8->GM8_STATUS
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ4ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desliga o Filtro do Status da Agenda                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//HSPM29FilBrw(.T., .F.)      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define quais os campos poderao ser editados na Enchoice con- ³
//³ forme a opcao selecionada.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpc==3) //Cancelar
	aAltEnc := {"GM8_OBSERV","GM8_MOTIVO","GM8_ORICAN"}  

ElseIf (nOpc==4 )//Transferir
	aAltEnc := {"GM8_FILAGE","GM8_CODPRO","GM8_DESPRO","GM8_CODPLA","GM8_DESPLA","GM8_SQCATP","GM8_DSCATP",;
	             "GM8_CODCRM","GM8_NOMCRM","GM8_OBSERV","GM8_MOTIVO","GM8_ORICAN"}  

ElseIf (nOpc==5) //Alterar
 If Empty(GM8->GM8_REGGER)
	 aAltEnc := {"GM8_MATRIC","GM8_TELPAC","GM8_OBSERV"}       
	Else
	 aAltEnc := {"GM8_TELPAC","GM8_OBSERV"}       
	EndIf  
EndIf                        

If Str(nOpc, 1) $ "3/4/5"
 GCM->(DbSetOrder(2))
 GCM->(DbSeek(xFilial("GCM") + GM8->GM8_CODPLA))

 GA9->(dbSetOrder(1))
	GA9->(dbSeek(xFilial("GA9") + GCM->GCM_CODCON))
	cObsPlano  := GA9->GA9_OBSERV //Observacao do Plano
	cGczCodPla := GM8->GM8_CODPLA                             
	
	GA7->(dbSetOrder(1))	
	GA7->(dbSeek(xFilial("GA7") + GM8->GM8_CODPRO))
	cObsProc   := GA7->GA7_OBSERV //Observacao do Procedimento
	cGbjCodEsp := GA7->GA7_CODESP
	
	GBJ->(dbSetOrder(1))
	GBJ->(dbSeek(xFilial("GBJ") + GM8->GM8_CODCRM))
	cObsProf := GBJ->GBJ_OBSERV //Observacao do Profissional
EndIf

cCpoEnc := "GM8_FILAGEßGM8_TELPACßGM8_OBSERVßGM8_MOTIVO" //Define os campos que nao deverao ser editados na Getdados

aAreaAnt := If(nOpc<>2,GetArea(),aAreaAnt) //Salva a area do GM8, porque a HS_BDADOS nao salva a area corrente

HS_BDados("GM8",@aHeaderGM8,@aColsGM8,@nUsadoGM8,1," ",NIL,,"GM8_STATUS",,,cCpoEnc,.T.)

If(Len(aAreaAnt)>0,RestArea(aAreaAnt),NIL)

//Salva as posicoes dos campos editados na GetDados
nCodAge := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_CODAGE"}) //Codigo do agendamento
nStatus := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_STATUS"}) //Status
nRegGer := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_REGGER"}) //Prontuario
nMatric := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_MATRIC"}) //Matricula do plano
nNomPac := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_NOMPAC"}) //Nome do Paciente
nCodPla := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_CODPLA"}) //Codigo do Plano 
nDesPla := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_DESPLA"}) //Descricao do Plano
nCodPro := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_CODPRO"}) //Codigo do procedimento
nDesPro := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_DESPRO"}) //Descricao do Procedimento
nCodCRM := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_CODCRM"}) //CRM
nNomCRM := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_NOMCRM"}) //Nome do Profissional
nAgenda := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_DATAGE"}) //Data da Agenda
nHorAge := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_HORAGE"}) //Hora da Agenda
nCodLoc := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_CODLOC"}) //Setor
nDesDis := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_DESDIS"}) //Descricao da Disponibilidade
nHorIni := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_HORINI"}) //Hora Inicial
nHorFin := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_HORFIN"}) //Hora Final
nSqCatP := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_SQCATP"}) //Sequencial da Categoria do Plano
nDsCatP := Ascan(aHeaderGM8,{|x|AllTrim(x[2])=="GM8_DSCATP"}) //Descricao da Categora do Plano

//Define o vetor com os meses para edicao do Calendario
Aadd(aMeses,STR0008) //"Janeiro"  
Aadd(aMeses,STR0009) //"Fevereiro"
Aadd(aMeses,STR0010) //"Marco"    
Aadd(aMeses,STR0011) //"Abril"    
Aadd(aMeses,STR0012) //"Maio"     
Aadd(aMeses,STR0013) //"Junho"    
Aadd(aMeses,STR0014) //"Julho"    
Aadd(aMeses,STR0015) //"Agosto"   
Aadd(aMeses,STR0016) //"Setembro" 
Aadd(aMeses,STR0017) //"Outubro"  
Aadd(aMeses,STR0018) //"Novembro" 
Aadd(aMeses,STR0019) //"Dezembro" 

//Define as Opcoes no Folder
Aadd(aTitulos,STR0020) //"&Atendimento"
Aadd(aTitulos,STR0021) //"&Encaixe"                 
Aadd(aTitulos,STR0022) //"&Observacoes"

Aadd(aPaginas,STR0070) //"ATENDIMENTO"
Aadd(aPaginas,STR0071) //"ENCAIXE"
Aadd(aPaginas,STR0072) //"OBSERVACOES"

aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
aObjects := {}	
//AAdd( aObjects, { 100, 035, .T., .T., .T. } )	
AAdd( aObjects, { 100, 045, .T., .T., .T. } )	
If nOpc == 4 .OR. nOpc ==  2// transferir ou Agendar
 AAdd( aObjects, { 100, 055, .T., .T., .T. } )	
// AAdd( aObjects, { 100, 050, .T., .T., .T. } )	 
Else
 AAdd( aObjects, { 100, 073, .T., .T., .T. } )	
// AAdd( aObjects, { 100, 065, .T., .T., .T. } )	 
EndIf
aPObjs := MsObjSize( aInfo, aObjects, .T. )

aInfo    := { aPObjs[1, 1], aPObjs[1, 2], aPObjs[1, 3], aPObjs[1, 4], 0, 0 }
aObjects := {}	
AAdd( aObjects, { Iif(lRes800, 50, 55), 100, .T., .T.} )	
AAdd( aObjects, { Iif(lRes800, 50, 45), 100, .T., .T., .T.} )	
aPEnc := MsObjSize( aInfo, aObjects, .T., .T. )
	                      
aObjects := {}	
AAdd( aObjects, { 033, 100, .T., .T., .T.} )	
AAdd( aObjects, { 033, 100, .T., .T., .T.} )	
AAdd( aObjects, { 033, 100, .T., .T., .T.} )	
aInfo  := { aPObjs[1, 1]-08, aPObjs[1, 2]+20, aPObjs[1, 3], aPObjs[2, 4]-20, 0, 0 }
aPMemo := MsObjSize( aInfo, aObjects, .T., .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ7ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela principal da rotina	                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro) From aSize[7],000 To aSize[6],aSize[5] OF GetWndDefault() PIXEL
DEFINE FONT oFont NAME "Arial" SIZE 10,20 BOLD

oPanel1	:=	tPanel():New(aPObjs[1, 1],aPObjs[1, 2],,oDlg,,,,,,aPObjs[1, 3],aPObjs[1, 4])
oPanel1:Align := CONTROL_ALIGN_ALLCLIENT

//Cria as variaveis para edicao na enchoice
RegToMemory("GM8",If(nOpc==2,.T.,.F.),.F.)            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Edicao do Agendamento                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpc==4 .or. nOpc==2) //Transferir  ou Agendar
 	HSPM29IniTrf(.T.,nOpc)
  aCoordEnc := {aPEnc[1, 1], aPEnc[1, 2], aPEnc[1, 3] - 55, aPEnc[1, 4]}//{015,003,095,280} //Define as coordenadas do cabecalho do Agendamento 
Else
	aCoordEnc := aPEnc[1] //{015,003,150,280} //Define as coordenadas do cabecalho do Agendamento 
EndIf

oEnchoice := MsMGet():New(cAlias,nReg,nOpc,,,,aCpoEnc,aCoordEnc,aAltEnc,3,,,,oPanel1,,.T., lRes800,,,,,.T.)
oEnchoice:oBox:Align := CONTROL_ALIGN_ALLCLIENT

//@ 013,285 TO 150,506 LABEL OemToAnsi(STR0023) Of oDlg Pixel COLOR CLR_BLUE //"Agenda"
oPanel2	:=	tPanel():New(aPEnc[2, 1],aPEnc[2, 2],, oPanel1,,,,,,aPEnc[2, 3],aPEnc[2, 4],,.T.)
oPanel2:Align := CONTROL_ALIGN_RIGHT

If lRes800
	aSList[1] := 45
//	aSList[2] := 75
	aSList[2] := 85

	aPCal[1] := 50
Else
	aSList[1] := 70
//	aSList[2] := 105
	aSList[2] := 115	

	aPCal[1] := 75
Endif

//Selecao do Mes                                  
If nOpc != 4 .AND. nOpc != 2 //transferir and Agendar 
 @ 02,02 ListBox oMeses Var cMes Fields Header OemToAnsi(STR0024) Size aSList[1], aSList[2] NoScroll Of oPanel2 Pixel //"Mes Atual"
Else
 @ 02,02 ListBox oMeses Var cMes Fields Header OemToAnsi(STR0024) Size aSList[1], aSList[2]-40 NoScroll Of oPanel2 Pixel //"Mes Atual"
EndIf

oMeses:SetArray(aMeses)
oMeses:bLine   := {||{aMeses[oMeses:nAt]}}
oMeses:bChange := {||HSPM29Navega(NIL,"+",NIL,@lDataAtu),HSPM29Filtro(nOpc,lRegAtu)}
                    
If (nOpc==3 .Or. nOpc==5) //Se Cancelamento ou Alteracao, desabilita a navegacao dos Meses
	oMeses:Disable()
EndIf 	
                                 
//Selecao atraves do Calendario
oCalend            := MsCalend():New(02,aPCal[1],oPanel2)
oCalend:bChangeMes := {||HSPM29Navega(NIL,NIL,"+",@lDataAtu),HSPM29Filtro(nOpc,lRegAtu)}
oCalend:bChange    := {||HSPM29MkDia()}                                                   

If (nOpc==3 .Or. nOpc==5) //Se Cancelamento ou Alteracao, desabilita a navegacao no Calendario 
	oCalend:Disable()
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe a Legenda Padrao da Rotina                     							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 68,aPCal[1] 				BITMAP oVermelho RESOURCE "BR_VERMELHO" SIZE 008,008 OF oPanel2 ADJUST PIXEL NOBORDER When .F.
@ 68,aPCal[1]+10		Say OemToAnsi(STR0025) OF oPanel2 SIZE 030,010 Pixel  //"Ocupado"

@ 68,aPCal[1]+40		BITMAP oAmarelo  RESOURCE "BR_AZUL"     SIZE 008,008 OF oPanel2 ADJUST PIXEL NOBORDER When .F.
@ 68,aPCal[1]+50		Say OemToAnsi(STR0026) OF oPanel2 SIZE 030,010 Pixel  //"Parcial"

@ 68,aPCal[1]+80 	BITMAP oVerde    RESOURCE "BR_VERDE"    SIZE 008,008 OF oPanel2 ADJUST PIXEL NOBORDER When .F.
@ 68,aPCal[1]+90	 Say OemToAnsi(STR0027) OF oPanel2 SIZE 030,010 Pixel  //"Livre"  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Edicao do Atendimento/Encaixe                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder := TFolder():New(aPObjs[2, 1],aPObjs[2, 2],aTitulos,aPaginas,oDlg,,,,.T.,.F.,aPObjs[2, 3],aPObjs[2, 4])			
oFolder:Align := CONTROL_ALIGN_BOTTOM

oFolder:bSetOption := {|nAt|HSPM29SavAge(nFldAtu:=nAt,nFldAnt:=oFolder:nOption,;         //Salva a Marcacao Atual
						nDiaAgeAtu:=If(nFldAtu<>3,aOBJETOS[nFldAtu,1]:nAt,nDiaAgeAtu),;  //Define as novas posicoes no aAgenda
						nDiaAgeAnt:=If(nFldAnt<>3,aOBJETOS[nFldAnt,1]:nAt,nDiaAgeAnt)),; 
						If(nFldAtu<>3,HSPM29PaintCalend(),NIL)}                           // Atualizacao do Agendamento
						
oFolder:bChange := {||If(!HSPM29VerHorEnc(nFldAnt),(oFolder:SetOption(nFldAnt),oFolder:Refresh()),.T.)} //Verifica se o Horario foi informado, caso seja um Encaixe

Aeval(aOBJETOS,{|x,y|aOBJETOS[y]:=HSPM29Brw(oFolder:aDialogs[y],y)})       //Monta os browse referentes a Ocupacao e Agenda

Aeval(aOBJETOS,{|x|x[1]:blDblClick:={||HSPM29Marca("1",oFolder)}})         //Marca o Agendamento pela Ocupacao
Aeval(aOBJETOS,{|x|x[2]:oBrowse:blDblClick:={||HSPM29Marca("2",oFolder)}}) //Marca o Agendamento pela Disponibilidade

Aeval(aOBJETOS,{|x|x[1]:bGotFocus:={||nDiaAgeAtu:=aOBJETOS[nFldAtu,1]:nAt}})

Aeval(aOBJETOS,{|x|x[1]:bChange:={||If(HSPM29VerHorEnc(nFldAtu),;                  //Verifica se o Horario foi informado, caso seja um Encaixe
				HSPM29SavAge(nFldAtu,nFldAtu,nDiaAgeAtu:=aOBJETOS[nFldAtu,1]:nAt,nDiaAgeAnt),; //Salva a marcacao Atual
				(aOBJETOS[nFldAtu,1]:nAt:=nDiaAgeAtu,aOBJETOS[nFldAtu,1]:Refresh())),;        //Define as novas posicoes no Vetor aAgenda
				HSPM29PaintCalend()}})                                                          //Atualizacao do Agendamento       

Aeval(aOBJETOS,{|x|x[2]:oBrowse:bLostFocus:={||HSPM29SavAge(NIL,nFldAtu,NIL,nDiaAgeAtu)}})
aObjetos[1, 1]:Align         := CONTROL_ALIGN_TOP
aObjetos[1, 2]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
aObjetos[2, 1]:Align         := CONTROL_ALIGN_TOP
aObjetos[2, 2]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

For nFld := 1 to Len(oFolder:aDialogs)
   DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nFld]
Next nFld

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Edicao das Observacoes: Plano/Procedimento/Profissional      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 005,aPMemo[1, 2]+5 Say OemToAnsi(STR0028) Of oFolder:aDialogs[03] Pixel Font oFont COLOR CLR_BLUE //"Plano"
@ aPMemo[1, 1],aPMemo[1, 2] Get oObsPlano Var cObsPlano MEMO SIZE aPMemo[1, 3]-5,aPMemo[1, 4] OF oFolder:aDialogs[03] Pixel      
oObsPlano:lReadOnly := .T.

@ 005,aPMemo[2, 2]+5 Say OemToAnsi(STR0029) Of oFolder:aDialogs[03] Pixel Font oFont COLOR CLR_BLUE //"Procedimento"
@ aPMemo[2, 1],aPMemo[2, 2] Get oObsProc  Var cObsProc MEMO SIZE aPMemo[2, 3]-5,aPMemo[2, 4] OF oFolder:aDialogs[03] Pixel      
oObsProc:lReadOnly := .T.

@ 005,aPMemo[3, 2]+5 Say OemToAnsi(STR0030) Of oFolder:aDialogs[03] Pixel Font oFont COLOR CLR_BLUE //"Profissional"
@ aPMemo[3, 1],aPMemo[3, 2] Get oObsProf  Var cObsProf MEMO SIZE aPMemo[3, 3]-5,aPMemo[3, 4] OF oFolder:aDialogs[03] Pixel      
oObsProf:lReadOnly := .T.

Aadd(aButtons	, {"edit_ocean", {||HS_ConsAge("A")}, "Consultar"})

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOk,bCancel,,aButtons) VALID .T.

Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPM29Brw ³ Autor ³Paulo Emidio de Barros ³ Data ³02/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Monta a edicao para Ocupacao/Atendimento                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29Brw(EXPO1,EXPN1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPO1 = Objeto do Folder                                   ³±±
±±³			       ³ EXPN1 = Fero do Folder                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ EXPA1 = Objetos: Ocupacao/Atendimento                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPM029Brw                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                 
Function HSPM29Brw(oTela,nFolder)
Local aCampos := {}
Local aSize   := {}
Local bBlock                                                      
Local oBrwOcu 
Local oGetAte            
Local aOpcNGD := {}
Local aAltera := {}

Aadd(aOpcNGD,0)
Aadd(aOpcNGD,GD_UPDATE)

Aadd(aAltera,{})
Aadd(aAltera,{"GM8_HORAGE"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a Ocupacao na Agenda                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := {STR0031,STR0032,STR0033,STR0034,STR0035,STR0036,STR0037,STR0038} //"Dia" ### "Total" ### "Livre" ### "%Livre" ### "Hora" ### "Ocupada" ### "%Ocupada" #### "Indisponivel"
aSize   := {50,30,30,30,30,30,30,30}
bBlock  := {||Afill(Array(Len(aSize))," ")}
oBrwOcu := TwBrowse():New(000.3,000.4,496,058.5,bBlock,aCampos,aSize,oTela)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os Horarios na Agenda                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetAte := MsNewGetDados():New(065,003.5,126.5,499.5,aOpcNGD[nFolder],"AllwaysTrue()","AllwaysTrue()","",aAltera[nFolder],,,,,,oTela,aHeaderGM8,aColsGM8)

Return({oBrwOcu,oGetAte})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPAHMLEG ³ Autor ³Paulo Emidio de Barros ³ Data ³02/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Define as Legendas utilizadas no Agendamento               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPAHM29LEG()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NENHUM                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHM29LEG()
Local aLegenda := {}

Aadd(aLegenda,{"BR_VERDE"   ,OemToAnsi(STR0041)}) //"Livre"  
Aadd(aLegenda,{"BR_VERMELHO",OemToAnsi(STR0039)}) //"Agenda Ocupada"
Aadd(aLegenda,{"BR_PRETO"   ,OemToAnsi(STR0073)}) //"Encaixe Ocupado"
Aadd(aLegenda,{"BR_AMARELO" ,OemToAnsi(STR0040)}) //"Bloqueado"
Aadd(aLegenda,{"BR_PINK"    ,OemToAnsi(STR0068)}) //"Atendido"
Aadd(aLegenda,{"BR_AZUL"    ,OemToAnsi(STR0081)}) //"Ocupado/Bloqueado"
Aadd(aLegenda,{"BR_LARANJA"  ,OemToAnsi(STR0110)}) //Confirmado //"Confirmado"

BrwLegenda(cCadastro,STR0042,aLegenda)  //"Agendamento"

Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPM29Navega³ Autor ³Paulo Emidio de Barros ³Data³02/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Executa a Edicao da Agenda no Calendario                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29Navega(EXPC1,EXPC2,EXPC3,EXPL1)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = Incremento do Ano                                  ³±±
±±³          ³ EXPC2 = Incremento do Mes                                  ³±±
±±³          ³ EXPC3 = Incremento do Mes+Ano                              ³±±
±±³          ³ EXPL1 = Indica se o inicio ocorrera com a Data Base        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ EXPL1 = .T. = Verdadeiro                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM029                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                 
Static Function HSPM29Navega(cNavAno,cNavMesLst,cNavMesCal,lDataAtu)

If lDataAtu                       
	oCalend:dDiaAtu := dDataBase
	
	oMeses:nAt := Month(oCalend:dDiaAtu)
	oMeses:Refresh()    

	cAno := StrZero(Year(oCalend:dDiaAtu),4)
	//oAno:Refresh()    
Else

	If cNavMesCal == "+"                 
	 oMeses:nAt      := Month(oCalend:dDiaAtu)
		oMeses:Refresh()
		
		If Val(cAno) <> Year(oCalend:dDiaAtu)
			cAno := StrZero(Year(oCalend:dDiaAtu),4)
			//oAno:Refresh()    
		EndIf
		
		oCalend:dDiaAtu := Ctod("01/"+StrZero(oMeses:nAt,2)+"/"+cAno)
	EndIf
	
	If cNavMesLst == "+"   
		oCalend:dDiaAtu := Ctod("01/"+StrZero(oMeses:nAt,2)+"/"+cAno)
		oCalend:Refresh()
	EndIf
	                 
	If cNavAno <> NIL            
		If cNavAno == "+"
			cAno := StrZero(Val(cAno)+1,4)
			//oAno:Refresh()    
		ElseIf cNavAno == "-"
			cAno := StrZero(Val(cAno)-1,4)
			//oAno:Refresh()
		EndIf                                 
		
		oCalend:dDiaAtu := Ctod("01/"+StrZero(oMeses:nAt,2)+"/"+cAno)
		oCalend:Refresh()
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a faixa de dias para o Agendamento                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lDataAtu := .F.

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPM29ConsFil³ Autor ³Paulo Emidio de Barros³Data³02/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Realiza as consistencias necessarias para o Filtro         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29ConsFil()                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ EXPL1 = .T. = Verdadeiro                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       | HSPAHM029                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                 
Function HSPM29ConsFil(cReadVar)
 Local lRetorno  := .T., aRVldVig, cTpAgeEsc := ""

 //definicoes para chamar o extrato caso retorno Esteja na Carencia.     ***programador: Marcelo Jose 21/07/2005
 Local bCampoDia := {|U| IIf(U == "A", aRVldVig	:= {{0, "GC1_NDIASR"}}, aRVldVig	:= {{0, "GC1_NDIASP"}})}
 Local bTipoAgen := {|U| IIf(U == "A", cTpAgeEsc := STR0129, cTpAgeEsc := STR0130)} //"Ambulatorio"###"Pronto Atendimento"
 Local bSetaTpAg := {|| Eval( bCampoDia, cTipoAg ), Eval( bTipoAgen, cTipoAg ) }
 
 Default cReadVar := ReadVar()

 Eval( bSetaTpAg )

 If cReadVar == "M->GM8_CODPLA"
	 GCM->(dbSetOrder(2))

	 If GCM->(lRetorno := dbSeek(xFilial("GCM")+M->GM8_CODPLA))
	 	M->GM8_DESPLA	:= GCM->GCM_DESPLA //Descricao do Plano
	 	cGCM_CODCON  	:= GCM->GCM_CODCON //Codigo do Convenio
  
	 	If !HS_FilPla()
	 		HS_MsgInf(STR0117,STR0086,STR0131) //"Plano Invalido !" ###"Atencao" //"Consistencias necessarias para o Filtro"
	 		Return lRetorno := .F.
	 	Endif
	 	
	 	GCY->(DbSetOrder(2))
	 	If GCY->(DbSeek(xFilial("GCY") + M->GM8_REGGER))
	 	
	 		If !HS_VldVig("GC1", "GC1_FILIAL = '" + xFilial("GC1") + "' AND GC1_CODPLA = '" + M->GM8_CODPLA + "'", "GC1_DATVIG", @aRVldVig, dDataBase)
	 		
	 			HS_MsgInf(STR0118,STR0086,STR0131) //"Nao existe data de vigencia para o plano" //"Consistencias necessarias para o Filtro"
	 			Return lRetorno := .F.
	 			
    Endif
    
    nDiasRet := aRVldVig[1][1]
	  Endif
   
   If !HS_VMatPla(M->GM8_MATRIC, M->GM8_CODPLA) 
    Return lRetorno := .F.
   Endif
    
		 GA9->(dbSetOrder(1))
		 GA9->(dbSeek(xFilial("GA9")+GCM->GCM_CODCON))
		 cObsPlano  := GA9->GA9_OBSERV //Observacao do Plano
		 cGczCodPla := M->GM8_CODPLA

	 Else
		 HS_MsgInf(OemToAnsi(STR0074), STR0086, STR0131)   //"Plano não encontrado" //"Consistencias necessarias para o Filtro"
	 EndIf 
	 
	 If lRet := HS_VldPac(M->GM8_REGGER, M->GM8_CODPLA)
   M->GM8_SQCATP := GD4->GD4_SQCATP
   M->GM8_DSCATP := HS_IniPadr("GFV", 1, GD4->GD4_CODPLA + GD4->GD4_SQCATP, "GFV_NOMCAT",,.F.)
  Else
   Return(.F.)
  EndIf  
  
  cGfvPlano := M->GM8_CODPLA
 
 ElseIf cReadVar == "M->GM8_SQCATP"
 
  If !(lRet := HS_SeekRet("GFV","M->GM8_CODPLA + M->GM8_SQCATP", 1, .F., "GM8_DSCATP", "GFV_NOMCAT",,, .T.))
   HS_MsgInf(STR0150, STR0086, STR0131) //"Categoria não encontrada"###"Atencao" //"Consistencias necessarias para o Filtro"
   Return(.F.)
  ElseIf GFV->GFV_STATUS == "0"
   HS_MsgInf(STR0151, STR0086, STR0131) //"Categoria desativada para o plano" ###"Atencao" //"Consistencias necessarias para o Filtro"
   Return(.F.)  
  EndIf

 ElseIf cReadVar == "M->GM8_MATRIC"
  lRetorno := HS_VMatPla(M->GM8_MATRIC, M->GM8_CODPLA)
 
 ElseIf cReadVar == "M->GM8_CODPRO"	
	 GA7->(dbSetOrder(1))	
	 If GA7->(lRetorno := dbSeek(xFilial("GA7")+M->GM8_CODPRO))
	  DbSelectArea("GBH")
	  DbSetORder(1)//GBH_CODPAC
	  If DBSeek(xFilial("GBH") + M->GM8_REGGER)
	   If !HS_VldISPr(M->GM8_CODPRO, GBH->GBH_DTNASC, GBH->GBH_SEXO) //Valida o Procedimento de acordo com a Idade/Sexo
	    Return(.F.)	  
	   EndIf
	  EndIf
	  
	  M->GM8_DESPRO	:=	GA7->GA7_DESC
	  cGbjCodEsp				:=	GA7->GA7_CODESP     
	  
	  GM2->(DbSetOrder(1))
	  GM2->(DbSeek(xFilial("GM2") + cGcsCodLoc + M->GM8_CODPRO))
	  If !GM2->(Found()) //!HS_FilGM2()
	 		HS_MsgInf(STR0119,STR0086,STR0131) //"Procedimento Invalido !" "Atencao",  //"Consistencias necessarias para o Filtro"
		 	Return lRetorno := .F.
	  Endif

	  //EXECUTAR A FUNCAO QUE VALIDA SE E UMA NOVA CONSULTA OU UM RETORNO
   FS_HorAge()
	 Else
   HS_MsgInf(OemToAnsi(STR0075), STR0086, STR0131)   //"Procedimento não encontrado" //"Consistencias necessarias para o Filtro"
	 EndIf 
	 cObsProc := GA7->GA7_OBSERV //Observacao do Procedimento
 
 ElseIf cReadVar == "M->GM8_REGGER"

	 GBH->(dbSetOrder(1))
	 If GBH->(lRetorno := dbSeek(xFilial("GBH")+M->GM8_REGGER))
	  M->GM8_TELPAC := GBH->GBH_TEL  //Telefone do Usuario
	  M->GM8_NOMPAC := GBH->GBH_NOME //Nome do Paciente
   M->GM8_CODPRO := SPACE(LEN(GM8->GM8_CODPRO))
	  cGD4RegGer    := M->GM8_REGGER
	  
	  //Retorna o Codigo do Convenio Principal no Plano
	  GD4->(dbSetOrder(2))
	  GD4->(dbSeek(xFilial("GD4")+M->GM8_REGGER+"1"))
  
	  If GD4->(!Eof())
	 		M->GM8_CODPLA := GD4->GD4_CODPLA
	   cGczCodPla    := M->GM8_CODPLA
	   
	   If HS_VldPac(M->GM8_REGGER)
     M->GM8_SQCATP := GD4->GD4_SQCATP
     M->GM8_DSCATP := HS_IniPadr("GFV", 1, GD4->GD4_CODPLA + GD4->GD4_SQCATP, "GFV_NOMCAT",,.F.)
    Else
     Return(.F.)
    EndIf  
	 	                 
	 	 M->GM8_MATRIC := GD4->GD4_MATRIC
	 		GCM->(dbSetOrder(2))
	   GCM->(dbSeek(xFilial("GCM")+M->GM8_CODPLA))
   	M->GM8_DESPLA := GCM->GCM_DESPLA //Descricao do Plano
	 		cGCM_CODCON  	:= GCM->GCM_CODCON //Codigo do Convenio
  
	 		HSPM29ConsFil("M->GM8_CODPLA")
   EndIf           

   HSPM29Filtro(2) //chama a rotina para preencher os horarios agendados futuros
  Else
   HS_MsgInf(OemToAnsi(STR0076), STR0086, STR0131)   //"Prontuario não encontrado" //"Consistencias necessarias para o Filtro"
  EndIf
  /* validacao referente a prontuarios externos SAME-SPP */
  GSB->(DbSetOrder(1))
  GSB->(DbSeek(xFilial("GSB") + M->GM8_REGGER))
  WHILE GSB->(!Eof()) .And. GSB->(GSB_FILIAL) == xFilial("GSB") .And. GSB->(GSB_REGGER) == M->GM8_REGGER
   GSD->(DbSetOrder(1))
   If GSD->(DbSeek(xFilial("GSD") + GSB->(GSB_CODEND))  )
    If GSD->(GSD_ARQEXT) == "1"
    	HS_MsgInf(STR0132+GSB->(GSB_CODEND)+STR0133+Str(GSD->(GSD_DIASEN),2,0)+STR0134,STR0086,STR0135  ) //"O Paciente possui Prontuario com Endereco "###" Externo, o prazo para entrega das fichas e de: "###" dias."###"SPP-SERVICO DE PROTECAO AO PRONTUARIO"
    EndIf
   EndIf   
   GSB->(DBSKIP())
  END
  
 Elseif cReadVar == "M->GM8_NOMPAC"
 
  If !Empty(cGbhCodPac)
   M->GM8_REGGER := cGbhCodPac
   HSPM29ConsFil("M->GM8_REGGER")
  EndIf

	 //GBH->(dbSetOrder(3))
	 //If GBH->(lRetorno := DbSeek(xFilial("GBH") + M->GM8_NOMPAC))

	 // M->GM8_TELPAC	:=	GBH->GBH_TEL
	 // M->GM8_NOMPAC	:=	GBH->GBH_NOME
	 // M->GM8_REGGER	:=	GBH->GBH_CODPAC
	 // cGD4RegGer   	:=	GBH->GBH_CODPAC
	  
	  //Retorna o Codigo do Convenio Principal no Plano
	 // GD4->(DbSetOrder(2))
	 // GD4->(DbSeek(xFilial("GD4") + M->GM8_REGGER + "1"))
   
	 // If GD4->(!Eof())
		// 	M->GM8_CODPLA	:=	GD4->GD4_CODPLA
	 //  cGczCodPla   	:= M->GM8_CODPLA
		// 	M->GM8_MATRIC	:= GD4->GD4_MATRIC
   
		// 	GCM->(dbSetOrder(2))
	 //  GCM->(dbSeek(xFilial("GCM") + M->GM8_CODPLA))
  // 	M->GM8_DESPLA	:=	GCM->GCM_DESPLA //Descricao do Plano
		// 	cGCM_CODCON  	:=	GCM->GCM_CODCON //Codigo do Convenio
  //  
		//  HSPM29ConsFil(.T.)
  // Endif   
  //
  // HSPM29Filtro(2) //chama a rotina para preencher os horarios agendados futuros
	 //Else
		// lRetorno := .T.
 	// HS_MsgInf(OemToAnsi(STR0120), STR0086, "Agendamento Ambulatorial") //"Sem Prontuario, Atendimento Avulso !"
	 //Endif

 ElseIf cReadVar == "M->GM8_CODCRM"
	 GBJ->(dbSetOrder(1))
	 If GBJ->(lRetorno := dbSeek(xFilial("GBJ")+M->GM8_CODCRM))
	  cObsProf := GBJ->GBJ_OBSERV //Observacao do Profissional
  
   If HS_IniPadr("GBJ", 1, M->GM8_CODCRM, "GBJ_IDAGEN",, .F.) $ " /1"     //NENHUM/CIRUR.
 	  HS_MsgInf(STR0115, STR0086,STR0136)   //"CRM do Medico Invalido! Medico Nao Habilitado para Incluir uma Disponibilidade"###"Atencao" //"Disponibilidade Medica"
   	Return lRetorno := .F.
   ElseIf !(cGbjCodEsp $ HS_REspMed(M->GM8_CODCRM))
   	HS_MsgInf(STR0116, STR0086, STR0137) //"Medico Invalido ! Verifique a Especialidade do Medico e do Procedimento" //"Especialidade Medica"
	  	Return lRetorno := .F.
   Endif

	  SRA->(DbSetOrder(11))
	  If SRA->(DbSeek(xFilial("SRA")+M->GM8_CODCRM))
	   M->GM8_NOMCRM := SRA->RA_NOME
	  EndIf 

	  HS_ProMed(M->GM8_CODCRM, M->GM8_CODPRO, M->GM8_REGGER, nDiasRet)

	 Else 
	  HS_MsgInf(OemToAnsi(STR0077), STR0086, STR0131)   //"CRM não encontrado"###"Atencao" //"Consistencias necessarias para o Filtro"
	 Endif 
 EndIf
               
 //Verifica o preenchimento dos campos utilizados no filtro
 If cReadVar <> "M->GM8_REGGER" .And. !Empty(M->GM8_FILAGE) .And. !Empty(M->GM8_CODPLA) .And. !Empty(M->GM8_CODPRO) .And. !Empty(M->GM8_CODCRM) .And. nOpcSav <> 5

	 //Filtra o Agendamento e passa o nOpc como nOpcSav, porque a funcao possui chamada no SX3
	 HSPM29Filtro(nOpcSav,.F.) 
 EndIf

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPM29Filtro ³ Autor ³Paulo Emidio de Barros³Data³02/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Filtra o Agendamento                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29Filtro(EXPN1,EXPL1)                                  ³±±	
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPN1 = Opcao do aRotina                                   ³±±
±±³          ³ EXPL1 = Indica se o Filtro sera acionado somente no regis- ³±±
±±³          ³         tro corrente.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM029                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                 
Static Function HSPM29Filtro(nOpc,lRegAtu)
Local aAreaAnt  := GetArea()
Local aAreaGM8  := GM8->(GetArea())
Local lContinua := .T.
Local nPosAge   := 0, nIteAge := 0
Local aColsAux  := {}
Local cChave    := " "
Local bWhile 
Local lQuery    := .F.
Local cQuery    := " "
Local aStruGM8  := {}
Local nPosCpo   := 0
Local dInicio   := FirstDay(IIf(!Empty(cPriDia), cPriDia, oCalend:dDiaAtu))
Local dFinal    := LastDay(dInicio)
Local nPosDia   := 0

Private cAliasGM8 := "GM8"

ConOut("lExecFilt [" + IIf(lExecFilt, "True", "False") + "]")
                           
// Essa condição serve para impedir que essa função seja executada mais de uma vez ao mesmo tempo
// José Orfeu 25/07/06
If lExecFilt
 Return(Nil)
Else
 lExecFilt := .T. 
EndIf   

CursorWait()
                 
If !Empty(cPriDia)
 oCalend:dDiaAtu := cPriDia
 oMeses:nAt      := Month(cPriDia)
EndIf
                
aAgenda := Array(2) //Inicia o vetor para a Agenda
Aeval(aAgenda,{|x,y|aAgenda[y]:={{},{}}})                           

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Zera os Controles referentes a ultima marcacao de Horario ou ³
//³ Encaixe.													                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLastFld  := 0 
nLastDay  := 0 
nLastHour := 0  

If nOpc == 2 //Agendar
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia o Browse com oS registros da Agenda Futuras          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 aTrfHorAge := {} //zera o vetor de dados agendados para preencher novamente
 HSPM29IniTrf(.F.,nOpc) 
EndIf 

If !Empty(M->GM8_FILAGE) .And. !Empty(M->GM8_CODPLA) .And. !Empty(M->GM8_CODPRO) .And. !Empty(M->GM8_CODCRM)
                                            
	If nOpc == 2 //Agendar se ja tem campos preenchidos
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 	//³ Inicia o Browse com oS registros da Agenda Futuras          ³
 	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  aTrfHorAge := {} 
  HSPM29IniTrf(.F.,nOpc) 
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 //³ Inicia o Browse com o registro da Agenda a ser transferido   ³
	 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 ElseIf (lRegAtu .And. nOpc==4 ) 
		HSPM29IniTrf(.F.,nOpc)
		lRegAtu := .F.
	EndIf                       

	//Executa o Filtro somente no registro posicionado
	If lRegAtu 
		cChave := ( cFilAtu+cFilAgeAtu+cCrmAtu+cDatAgeAtu+cHorAgeAtu+cStatAtu )
		bWhile := {||GM8->(GM8_FILIAL+GM8_FILAGE+GM8_CODCRM+dTos(GM8_DATAGE)+GM8_HORAGE+GM8_STATUS) == cChave .And. GM8->(!Eof())}
		
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o Filtro do Agendamento sera realizado a partir  ³
		//³ da Data Base do Sistema.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//If lDataBase 
		//   dInicio   := dDataBase
		//   lDataBase := .F.
		//Else
		//   dInicio := oCalend:dDiaAtu
		//EndIf                                                                   

		cChave := xFilial("GM8")+M->GM8_FILAGE+M->GM8_CODCRM+dTos(dInicio)
		bWhile := {||GM8->(GM8_FILIAL+GM8_FILAGE+GM8_CODCRM) == (xFilial("GM8")+M->GM8_FILAGE+M->GM8_CODCRM) .And. ;
		           		     (GM8->GM8_DATAGE >= dInicio .And. GM8->GM8_DATAGE <= dFinal) .And. GM8->(!Eof())}
	EndIf
	
	#IFDEF TOP
	 If TCSrvType() <> "AS/400"
	 	bWhile := {||!Eof()}                             
		 cAliasGM8 := "QRYGM8"
		 // Incluir neste array todos os campos do tipo data contidos na select
		 aStruGM8  := {"GM8_DATAGE"}
		 lQuery    := .T.
		 dbSelectArea("GM8")
		 dbSetOrder(4)   
		
		 cQuery := "SELECT "
		 cQuery += "GM8.GM8_FILIAL GM8_FILIAL, "
		 cQuery += "GM8.GM8_DATAGE GM8_DATAGE, "
		 cQuery += "GM8.GM8_HORAGE GM8_HORAGE, "
		 cQuery += "GM8.GM8_FILAGE GM8_FILAGE, "
		 cQuery += "GM8.GM8_REGGER GM8_REGGER, "
		 cQuery += "GM8.GM8_MATRIC GM8_MATRIC, "
		 cQuery += "GM8.GM8_NOMPAC GM8_NOMPAC, "
		 cQuery += "GM8.GM8_TELPAC GM8_TELPAC, " 
		 cQuery += "GM8.GM8_CODPLA GM8_CODPLA, "
		 cQuery += "GM8.GM8_CODPRO GM8_CODPRO, "
		 cQuery += "GM8.GM8_CODCRM GM8_CODCRM, "
		 cQuery += "SRA.RA_NOME    GM8_NOMCRM, "
		 cQuery += "GM8.GM8_STATUS GM8_STATUS, "
		 cQuery += "GM8.GM8_CODLOC GM8_CODLOC, "
		 cQuery += "GM8.GM8_CODDIS GM8_CODDIS, "
		 cQuery += "GM6.GM6_DESDIS GM8_DESDIS, "
		 cQuery += "GM6.GM6_HORINI GM8_HORINI, "
   cQuery += "GM6.GM6_HORFIM GM8_HORFIN, "
		 cQuery += "GM8.GM8_CODAGE GM8_CODAGE, "
		 cQuery += "GM8.GM8_CODCON GM8_CODCON, "
		 cQuery += "GM8.GM8_MOTIVO GM8_MOTIVO, "
		 cQuery += "GM8.GM8_TIPAGE GM8_TIPAGE, "
		 cQuery += "GM8.GM8_ORICAN GM8_ORICAN  "
		 cQuery += "FROM " + RetSqlName("GM8") + " GM8, " + RetSqlName("GM6") + " GM6, " + RetSqlName("SRA") + " SRA, "
		 cQuery +=           RetSqlName("GM3") + " GM3, " + RetSqlName("GM2") + " GM2 "
		 cQuery += "WHERE "
		 cQuery += "GM6.GM6_FILIAL = '" + xFilial("GM6") + "' AND "
   cQuery += "SRA.RA_FILIAL = '" + xFilial("SRA") + "' AND "		 
		 cQuery += "GM8.GM8_CODDIS = GM6.GM6_CODDIS AND "
			cQuery += "GM8.GM8_CODCRM = SRA.RA_CODIGO AND "
			cQuery += "GM3.GM3_FILIAL = '" + xFilial("GM3") + "' AND GM3.D_E_L_E_T_ <> '*' AND GM8.GM8_CODDIS = GM3.GM3_CODDIS AND GM3.GM3_CODPRO = '" + M->GM8_CODPRO + "' AND "
	  cQuery += "GM2.GM2_FILIAL = '" + xFilial("GM2") + "' AND GM2.D_E_L_E_T_ <> '*' AND GM8.GM8_CODLOC = GM2.GM2_CODLOC AND GM2.GM2_CODPRO = '" + M->GM8_CODPRO + "' AND "
	  cQuery += "NOT EXISTS (SELECT GM4.GM4_CODDIS FROM " + RetSqlName("GM4") + " GM4 WHERE GM4.GM4_FILIAL = '" + xFilial("GM4") + "' AND GM4.D_E_L_E_T_ <> '*' AND GM4.GM4_CODDIS = GM8.GM8_CODDIS AND GM4.GM4_CODPLA = '" + M->GM8_CODPLA + "') AND "
	  cQuery += "NOT EXISTS (SELECT GM0.GM0_CODLOC FROM " + RetSqlName("GM0") + " GM0 WHERE GM0.GM0_FILIAL = '" + xFilial("GM2") + "' AND GM0.D_E_L_E_T_ <> '*' AND GM0.GM0_CODLOC = GM8.GM8_CODLOC AND GM0.GM0_CODPLA = '" + M->GM8_CODPLA + "') AND "
		 
		 If lRegAtu              
			 cQuery += "GM8.GM8_FILIAL = '"+cFilAtu+"' AND "    
			 cQuery += "GM8.GM8_FILAGE = '"+cFilAgeAtu+"' AND "
			 cQuery += "GM8.GM8_CODCRM = '"+cCrmAtu+"' AND "
			 cQuery += "GM8.GM8_DATAGE = '"+cDatAgeAtu+"' AND "
			 cQuery += "GM8.GM8_HORAGE = '"+cHorAgeAtu+"' AND "
			 cQuery += "GM8.GM8_STATUS = '"+cStatAtu+"' " 
		 Else
			 cQuery += "GM8.GM8_FILIAL = '"+xFilial("GM8")+"' AND "
			 cQuery += "GM8.GM8_FILAGE = '"+M->GM8_FILAGE+"' AND "
			 cQuery += "GM8.GM8_CODCRM = '"+M->GM8_CODCRM+"' AND "            
			 If dInicio <= dDataBase
			  dInicio := dDataBase
			  //cQuery += "((GM8.GM8_TIPAGE = '0' AND ((GM8.GM8_DATAGE = '"+DToS(dInicio)+ "' AND GM8.GM8_HORAGE >= '" + Time() + "') OR (GM8.GM8_DATAGE > '" + DToS(dInicio) + "'))) OR "
     //cQuery += " (GM8.GM8_TIPAGE = '1' AND GM8.GM8_DATAGE >= '" + DToS(dInicio) + "')) AND "
    //Else 
			  //cQuery += "GM8.GM8_DATAGE >= '" +dTos(dInicio)+"' AND "
			 EndIf                                                                                   
			 cQuery += "GM8.GM8_DATAGE >= '" +dTos(dInicio)+"' AND "
			 cQuery += "GM8.GM8_DATAGE <= '" +dTos(dFinal)+"' "
		 EndIf

		 cQuery    += "AND GM8.D_E_L_E_T_ <> '*' AND GM6.D_E_L_E_T_ <> '*' AND SRA.D_E_L_E_T_ <> '*' "
   cQuery    += "ORDER BY "+SqlOrder(GM8->(IndexKey()))
		 cQuery    := ChangeQuery(cQuery)

		 dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasGM8,.F.,.T.)
		 For nPosCpo := 1 To Len(aStruGM8)
			 TcSetField(cAliasGM8, aStruGM8[nPosCpo], "D", 8, 0)
		 Next nPosCpo
		 dbSelectArea(cAliasGM8)    
	 Else
	#ENDIF                 
   cAliasGM8 := "GM8"
 	 dbSelectArea("GM8")
		 dbSetOrder(4)   
		 dbSeek(cChave,.T.) 
	#IFDEF TOP  
	 EndIf
	#ENDIF

	While (cAliasGm8)->(Eval(bWhile))
	        
	 //If (cAliasGm8)->GM8_DATAGE < dInicio .Or. ;
	 //   ((cAliasGm8)->GM8_TIPAGE == '0' .And. (cAliasGm8)->GM8_DATAGE = dDataBase .And. (cAliasGm8)->GM8_HORAGE < Time())
	 // DbSkip()
	 // Loop
	 //EndIf
	 
	 //If (cAliasGm8)->GM8_DATAGE < dInicio
	 // DbSkip()
	 // Loop
	 //EndIf
	     
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a Disponibilidade do Horario a ser agendado         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//lContinua := HSPM29VerDis(cAliasGm8)	                                                           
	                                                           
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Contabiliza a Ocupacao                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lContinua
  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Filtro do Tipo da Agenda                                     ³
			//³ 0 = Agenda Normal 1 = Encaixe                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosAge := If((cAliasGm8)->GM8_TIPAGE=="0",1,2)
			
			If (nIteAge := aScan(aAgenda[nPosAge, 1], {| aVet | aVet[1] == (cAliasGm8)->GM8_DATAGE})) == 0 //lAgenda
				
	  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Armazena o ultimo registro do agendamento, quando a opcao for³
				//³ igual a: Cancelar, Transferir ou Alterar.                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (nOpc==3 .Or. nOpc==4 .Or. nOpc==5)
					nLastFld  := nPosAge 
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ aAgenda[1,x,1] = Data da Ocupacao							                     ³
				//³ 	   [1,x,2] = Total                                          ³
				//³ 	   [1,x,3] = Quantidade Livre                               ³
				//³ 	   [1,x,4] = Porcentagem Quantidade Livre                   ³
				//³ 	   [1,x,5] = Primeiro Horario Disponivel                    ³
				//³ 	   [1,x,6] = Quantidade Ocupada                             ³
				//³ 	   [1,x,7] = Porcentagem da Quantidade Ocupada              ³
				//³ 	   [1,x,8] = Quantidade Indisponivel                        ³
				//³ 	   [2,x,n] = GetDados do Agendamento no GM8                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Aadd(aAgenda[nPosAge,1],{Ctod(""), 0, 0, 0, " ", 0, 0, 0})
				Aadd(aAgenda[nPosAge,2],{})
					
				nIteAge := Len(aAgenda[nPosAge,1])
	
	  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Armazena o ultimo registro do agendamento, quando a opcao for³
				//³ igual a: Cancelar, Transferir ou Alterar.                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (nOpc==3 .Or. nOpc==4 .Or. nOpc==5)
					nLastDay  := Len(aAgenda[nPosAge,1]) 
				EndIf
					
			EndIf
				
			//Dia para o Agendamento
			aAgenda[nPosAge,1,nIteAge,1] := (cAliasGm8)->GM8_DATAGE 
		
			//Quantidade Total
			aAgenda[nPosAge,1,nIteAge,2]++
				
		 //Horario Disponivel
			aAgenda[nPosAge,1,nIteAge,3] += If((cAliasGm8)->GM8_STATUS=="0",1,0) 
			
			//Primeiro Horario Disponivel
			aAgenda[nPosAge,1,nIteAge,5] := If(Empty(aAgenda[nPosAge,1,nIteAge,5]) .And. (cAliasGm8)->GM8_STATUS=="0",(cAliasGm8)->GM8_HORAGE,aAgenda[nPosAge,1,nIteAge,5]) 
					
		 //Quantidade Ocupada
			aAgenda[nPosAge,1,nIteAge,6] += If((cAliasGm8)->GM8_STATUS $ "1/3/4/5",1,0) 
			
		 //Quantidade Indisponivel
			aAgenda[nPosAge,1,nIteAge,8] += If((cAliasGm8)->GM8_STATUS=="2",1,0) 
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Preenche a Agenda a ser exibida na GetDados.                 ³
			//³ Cria os campos virtuais sem atualizar as variaveis publicas, ³
			//³ pois existem campos que sao editados na Enchoice e Getdados. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aColsAux := {}				
			#IfDEF TOP
  			aEval(aHeaderGM8, {|x, y| aAdd(aColsAux, &(FieldName(FieldPos(aHeaderGM8[y,2]))))})
			#ELSE 
		   aEval(aHeaderGM8, {|x, y| Aadd(aColsAux, IIf(aHeaderGM8[y,10] <> "V", &(FieldName(FieldPos(aHeaderGM8[y,2]))), CriaVar(AllTrim(aHeaderGM8[y,2]), .T.,, .F.)))})
			#ENDIF
		 Aadd(aColsAux,.F.)                                                
		 aColsAux[nStatus]:= HSPM29SitAge()
		    
			Aadd(aAgenda[nPosAge,2,Len(aAgenda[nPosAge,2])],aClone(aColsAux))
				
  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Armazena o ultimo registro do agendamento, quando a opcao for³
			//³ igual a: Cancelar, Transferir ou Alterar.                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nOpc==3 .Or. nOpc==4 .Or. nOpc==5)
				nLastHour := Len(aAgenda[nPosAge,2,Len(aAgenda[nPosAge,2])])
			EndIf
				
			If nPosAge > 0	             
   	//Porcentagem da Quantidade Livre
    aAgenda[nPosAge,1,nIteAge,4] := Round((aAgenda[nPosAge,1,nIteAge,3]/aAgenda[nPosAge,1,nIteAge,2])*100,2)
			    
				//Porcentagem da Quantidade Ocupada    
				aAgenda[nPosAge,1,nIteAge,7] := Round((aAgenda[nPosAge,1,nIteAge,6]/aAgenda[nPosAge,1,nIteAge,2])*100,2)
			EndIf
		EndIf 
		
		DbSkip()			
	EndDo
EndIf

// Posiciona no folder principal ou no folder de Encaixe se for um encaixe
If cPriHor == "  :  " 
 oFolder:nOption := 2
 nFldAtu := 2
Else
 oFolder:nOption := 1
 nFldAtu := 1
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Visualizacao das Ocupacoes e Agendamentos         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aeval(aAgenda,{|x,y|If(Len(x[2])==0,(Aadd(x[1],{Ctod(""),0,0,0," ",0,0,0}),Aadd(x[2],aClone(aColsGM8))),NIL)})
Aeval(aOBJETOS,{|x,y|aOBJETOS[y,1]:SetArray(aAgenda[y,1])})

Aeval(aOBJETOS[nFldAtu],{|x|x:nAt:=1})   
                             
If !Empty(cPriDia) .And. (nPosDia := aScan(aAgenda[1][2], {| aVet1 | aScan(aVet1, {| aVet2 | aVet2[2] == cPriDia}) > 0})) > 0
 aOBJETOS[nFldAtu,1]:nAt := nPosDia  
EndIf 

Aeval(aOBJETOS,{|x|x[1]:bLine:={||{aAgenda[nFldAtu,1,aOBJETOS[nFldAtu,1]:nAt,1],;
									aAgenda[nFldAtu,1,aOBJETOS[nFldAtu,1]:nAt,2],;
									aAgenda[nFldAtu,1,aOBJETOS[nFldAtu,1]:nAt,3],;
									aAgenda[nFldAtu,1,aOBJETOS[nFldAtu,1]:nAt,4],;
									aAgenda[nFldAtu,1,aOBJETOS[nFldAtu,1]:nAt,5],;
									aAgenda[nFldAtu,1,aOBJETOS[nFldAtu,1]:nAt,6],;
									aAgenda[nFldAtu,1,aOBJETOS[nFldAtu,1]:nAt,7],;
									aAgenda[nFldAtu,1,aOBJETOS[nFldAtu,1]:nAt,8]}}})
Aeval(aOBJETOS,{|x|x[1]:Refresh()})
Aeval(aOBJETOS,{|x|x[2]:Refresh()})       
//

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Forca a Atualizacao da Agenda                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDiaAgeAtu := IIf(nPosDia > 0, nPosDia, 1)
HSPM29SavAge(nFldAtu,NIL,nDiaAgeAtu,NIL)
                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Calendario do Agendamento                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
HSPM29PaintCalend() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza a marcacao do primeiro horario disponivel, quando a  ³
//³ consulta for via F3.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !Empty(cPriDia) .And. !Empty(cPriHor)
	HSPM29Marca("1",oFolder)                            

	cPriDia := " "
	cPriHor := " "

EndIf

If lQuery
	dbSelectArea(cAliasGM8)
	dbCloseArea()
EndIf
                                   
RestArea(aAreaGM8)
RestArea(aAreaAnt)

CursorArrow()

lExecFilt := .F.
Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPAgeLiv ³ Autor ³Paulo Emidio de Barros ³ Data ³10/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna o status dos Horarios Livres                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPAgeLiv()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NENHUM                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.	ou .F.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAgeLiv()
Local lRetorno := .F.
If GM8->GM8_STATUS == "0"                
	lRetorno := .T.                    
EndIf
Return(lRetorno)     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPAgeOcu ³ Autor ³Paulo Emidio de Barros ³ Data ³10/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna o status dos Horarios Ocupados                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPAgeOcu()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NENHUM                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.	ou .F.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAgeOcu()
Local lRetorno := .F.
If GM8->GM8_TIPAGE == "0" .And. GM8->GM8_STATUS == "1"                
	lRetorno := .T.                    
EndIf
Return(lRetorno)     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPAgeOcu ³ Autor ³Paulo Emidio de Barros ³ Data ³10/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna o status dos Horarios Ocupados                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPAgeOcu()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NENHUM                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.	ou .F.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPEncOcu()
Local lRetorno := .F.
If GM8->GM8_TIPAGE == "1" .And. GM8->GM8_STATUS == "1"                
	lRetorno := .T.                    
EndIf
Return(lRetorno)     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPAgePar ³ Autor ³Paulo Emidio de Barros ³ Data ³10/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna o status dos Horarios Parciais                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe 	 ³ HSPAgePar()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NENHUM                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	  ³ .T.	ou .F.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAgePar()
Local lRetorno := .F.
If GM8->GM8_STATUS == "2"                
	lRetorno := .T.                    
EndIf
Return(lRetorno)     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPAgeAte ³ Autor ³Paulo Emidio de Barros ³ Data ³10/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna o status dos Horarios Atendidos                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPAgeAte()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NENHUM                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.	ou .F.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    		 ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAgeAte()
Local lRetorno := .F.
If GM8->GM8_STATUS == "3"                
	lRetorno := .T.                    
EndIf
Return(lRetorno)     
   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPAgeOcB ³ Autor ³Paulo Emidio de Barros ³ Data ³10/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna o status dos Horarios Ocupado/Bloqueados           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPAgeOcB()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NENHUM                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.	ou .F.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    		 ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAgeOcB()
Local lRetorno := .F.
If GM8->GM8_STATUS == "4"                
	lRetorno := .T.                    
EndIf
Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPAgeAgC ³ Autor ³Paulo Emidio de Barros ³ Data ³10/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna o status dos Horarios Confirmados                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPAgeAgC()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NENHUM                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.	ou .F.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    		 ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAgeAgC()
Local lRetorno := .F.
If GM8->GM8_STATUS == "5"
	lRetorno := .T.                    
EndIf
Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPM29SavAge³ Autor ³Paulo Emidio de Barros ³Data³10/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Controla a Navegacao dos Folders                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29SavAge(EXPN1,EXPN2,EXPN3,EXPN4)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPN1 = Folder Atual                                       ³±±
±±³			       ³ EXPN2 = Folder Anterior                                    ³±±
±±³			       ³ EXPN3 = Dia Atual                                          ³±±
±±³			       ³ EXPN4 = Dia Anterior                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	  ³ NULO                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso	      ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HSPM29SavAge(nFldAtu,nFldAnt,nDiaAtu,nDiaAnt)
                                                           
If (nFldAnt <> 3)  .And. (nFldAnt <> NIL)
	aAgenda[nFldAnt,2,nDiaAnt]	:= aClone(aOBJETOS[nFldAnt,2]:aCols) //Salva as Marcacoes na Agenda

EndIf

If (nFldAtu <> 3) .And.(nFldAtu <> NIL)          
                        
	aOBJETOS[nFldAtu,1]:nAt := nDiaAtu
	aOBJETOS[nFldAtu,1]:Refresh() //Atualiza as Ocupacoes
	
	aOBJETOS[nFldAtu,2]:aCols       := aClone(aAgenda[nFldAtu,2,nDiaAtu]) //Recupera as Marcacoes na Agenda
	aOBJETOS[nFldAtu,2]:nAt         := 1
	aOBJETOS[nFldAtu,2]:oBrowse:nAt := 1
	aOBJETOS[nFldAtu,2]:oBrowse:Refresh()                                                            
	
	nDiaAgeAnt := aOBJETOS[nFldAtu,1]:nAt //Atualiza o Dia Anterior Selecionado no Agendamento
	
EndIf	

Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPM29SitAge³ Autor ³Paulo Emidio de Barros ³Data³06/01/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Devolve a Legenda da Situacao da Marcacao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29SitAge()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NENHUM                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ EXPC1 = Cor de acordo com a Situacao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPM29SitAge()
Local cRetorno := " "

If (cAliasGm8)->GM8_STATUS == "0"     //Livre 
	cRetorno := "BR_CINZA"    
	
ElseIf (cAliasGm8)->GM8_STATUS == "1" //Ocupado 
	cRetorno := "BR_VERMELHO"
	
ElseIf (cAliasGm8)->GM8_STATUS == "2" //Bloqueado 
	cRetorno := "BR_AMARELO" 
	
ElseIf (cAliasGm8)->GM8_STATUS == "3" //Atendido
	cRetorno := "BR_PINK" 

ElseIf (cAliasGm8)->GM8_STATUS == "4" //Bloqueado/Ocupado
	cRetorno := "BR_AZUL" 

ElseIf (cAliasGm8)->GM8_STATUS == "5" //Confirmado
	cRetorno := "BR_LARANJA" 
	
EndIf

Return(cRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPM29Marca ³ Autor ³Paulo Emidio de Barros ³Data³06/01/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Marca o Horario na Agenda                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29Marca(EXPC1,EXPO1)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = Evento acionado                                    ³±±
±±³			       ³ EXPO1 = Objeto do Folder                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HSPM29Marca(cEvento,oFolder)
 Local nPosDia := 0, nPosHor := 0                            

If cEvento == "1" //Primeiro Horario Disponivel no Dia
	//cPriHor := aAgenda[nFldAtu,1,aOBJETOS[nFldAtu,1]:nAt,5] //Primeiro Horario disponivel na Agenda

	If oFolder:nOption == 2 //Encaixes
		nPosHor := Ascan(aOBJETOS[nFldAtu,2]:aCols,{|x|x[nHorAge]==cPriHor .Or. Empty(x[nHorAge])}) //Localiza o primeiro encaixe disponivel no dia 	
	Else
		nPosHor := Ascan(aOBJETOS[nFldAtu,2]:aCols,{|x|x[nHorAge]==cPriHor}) //Localiza o primeiro horario disponivel no dia 
	EndIf	

ElseIf cEvento == "2" //Escolha do Horario aleatoriamente
	nPosHor := aOBJETOS[nFldAtu,2]:oBrowse:nAt
EndIf

If nPosHor <> 0

	If !Empty(aOBJETOS[nFldAtu,2]:aCols[nPosHor,nAgenda]) .And. If(oFolder:nOption==2,.T.,!Empty(aOBJETOS[nFldAtu,2]:aCols[nPosHor,nHorAge])) 
	 aOBJETOS[nFldAtu,2]:oBrowse:nAt := nPosHor    
	 aOBJETOS[nFldAtu,2]:oBrowse:Refresh()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Marca a Consulta em Horarios Livres                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
		If aOBJETOS[nFldAtu,2]:aCols[nPosHor,nStatus] == "BR_CINZA"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a Marcacao foi efetuada em uma data retroativa   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
			If aOBJETOS[nFldAtu,2]:aCols[nPosHor,nAgenda] < dDataBase	
				HS_MsgInf(OemToAnsi(STR0060),STR0086,STR0138) //"Nao sera possivel selecionar o Horario em uma Data Retroativa"###"Atencao" //"Marca o Horario na Agenda"
		 ElseIf (aOBJETOS[nFldAtu,2]:aCols[nPosHor,nAgenda] == dDataBase) .And.;
		       (IIf(oFolder:nOption == 2, .F., aOBJETOS[nFldAtu,2]:aCols[nPosHor,nHorAge] < Time()))
				HS_MsgInf(OemToAnsi(STR0061),STR0086,STR0138)  //"Nao sera possivel selecionar um Horario retroativo no mesmo dia"###"Atencao" //"Marca o Horario na Agenda"
			ElseIf Posicione("GM8", 1, xFilial("GM8") + aOBJETOS[nFldAtu,2]:aCols[nPosHor,nCodAge], "GM8_STATUS") <> "0"
				HS_MsgInf(OemToAnsi(STR0128),STR0086,STR0138)  //"O horário selecionado está em uso por outro usuário"###"Atencao"			 //"Marca o Horario na Agenda"
			ElseIf !LockByName("M29GM8"+aOBJETOS[nFldAtu,2]:aCols[nPosHor,nCodAge], .T., .T., .F.) //Verifica se o horario escolhido ja nao esta sendo utilizado por outro usuario
				HS_MsgInf(OemToAnsi(STR0128),STR0086,STR0138)  //"O horário selecionado está em uso por outro usuário"###"Atencao" //"Marca o Horario na Agenda"
   ElseIf !EMPTY(M->GM8_REGGER) .And. !FS_VldItv(aOBJETOS[nFldAtu,2]:aCols[nPosHor,nAgenda], aOBJETOS[nFldAtu,2]:aCols[nPosHor,nHorAge])
    HS_MsgInf(STR0153, STR0146, STR0138) //"Não será possivel selecionar o horário. Existe agendamento desse paciente no intervalo cadastrado no Convenio"###"Atenção"###"Marca o Horario na Agenda"
   Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe alguma marcacao efetuada anteriormente que³
				//³ nao foi confirmada, se a mesma existir sera excluida do aCols³
				//³ e do vetor aAgenda.                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
				If (nLastFld > 0)  .And. (nLastDay > 0) .And. (nLastHour > 0)
						                                                                 
					//Verifica os dados gravados no aAgenda
					If aAgenda[nLastFld,2,nLastDay,nLastHour,nStatus] == "BR_LARANJA" //Status de Agendamento Marcado e Nao-Confirmado
				
						//Verifica se o Agendamento foi marcado como Encaixe
						If nLastFld == 2
							aAgenda[nLastFld,2,nLastDay,nLastHour,nHorAge] := CriaVar("GM8_HORAGE",.T.,,.F.)					
						EndIf
						
						aAgenda[nLastFld,2,nLastDay,nLastHour,nStatus] := "BR_CINZA"
						aAgenda[nLastFld,2,nLastDay,nLastHour,nRegGer] := CriaVar("GM8_REGGER",.T.,,.F.)
						aAgenda[nLastFld,2,nLastDay,nLastHour,nMatric] := CriaVar("GM8_MATRIC",.T.,,.F.)						
						aAgenda[nLastFld,2,nLastDay,nLastHour,nNomPac] := CriaVar("GM8_NOMPAC",.T.,,.F.)
						aAgenda[nLastFld,2,nLastDay,nLastHour,nCodPla] := CriaVar("GM8_CODPLA",.T.,,.F.)
						aAgenda[nLastFld,2,nLastDay,nLastHour,nDesPla] := CriaVar("GM8_DESPLA",.T.,,.F.)
						aAgenda[nLastFld,2,nLastDay,nLastHour,nSqCatP] := CriaVar("GM8_SQCATP",.T.,,.F.)
						aAgenda[nLastFld,2,nLastDay,nLastHour,nDsCatP] := CriaVar("GM8_DSCATP",.T.,,.F.)
						aAgenda[nLastFld,2,nLastDay,nLastHour,nCodPro] := CriaVar("GM8_CODPRO",.T.,,.F.)
						aAgenda[nLastFld,2,nLastDay,nLastHour,nDesPro] := CriaVar("GM8_DESPRO",.T.,,.F.)
						
					EndIf
										
					//Verifica os dados gravados no aCols
					If (nLastFld == nFldAtu) .And. (nLastDay == aOBJETOS[nFldAtu,1]:nAt) 
								
					 If aOBJETOS[nLastFld,2]:aCols[nLastHour,nStatus] == "BR_LARANJA" //Status de Agendamento Marcado e Nao-Confirmado                                   
					    
	    	 //Verifica se o Agendamento foi marcado como Encaixe
					  If nLastFld == 2
							 aOBJETOS[nLastFld,2]:aCols[nLastHour,nHorAge] := aAgenda[nLastFld,2,nLastDay,nLastHour,nHorAge]
							EndIf                                                                                               
							
       aOBJETOS[nLastFld,2]:aCols[nLastHour,nStatus] := aAgenda[nLastFld,2,nLastDay,nLastHour,nStatus]
							aOBJETOS[nLastFld,2]:aCols[nLastHour,nRegGer] := aAgenda[nLastFld,2,nLastDay,nLastHour,nRegGer]
							aOBJETOS[nLastFld,2]:aCols[nLastHour,nMatric] := aAgenda[nLastFld,2,nLastDay,nLastHour,nMatric]							
							aOBJETOS[nLastFld,2]:aCols[nLastHour,nNomPac] := aAgenda[nLastFld,2,nLastDay,nLastHour,nNomPac]
							aOBJETOS[nLastFld,2]:aCols[nLastHour,nCodPla] := aAgenda[nLastFld,2,nLastDay,nLastHour,nCodPla]
							aOBJETOS[nLastFld,2]:aCols[nLastHour,nDesPla] := aAgenda[nLastFld,2,nLastDay,nLastHour,nDesPla]
							aOBJETOS[nLastFld,2]:aCols[nLastHour,nSqCatP] := aAgenda[nLastFld,2,nLastDay,nLastHour,nSqCatP]
 						aOBJETOS[nLastFld,2]:aCols[nLastHour,nDsCatP] := aAgenda[nLastFld,2,nLastDay,nLastHour,nDsCatP]
							aOBJETOS[nLastFld,2]:aCols[nLastHour,nCodPro] := aAgenda[nLastFld,2,nLastDay,nLastHour,nCodPro]
							aOBJETOS[nLastFld,2]:aCols[nLastHour,nDesPro] := aAgenda[nLastFld,2,nLastDay,nLastHour,nDesPro]

				  EndIf
					EndIf

			  UnLockByName("M29GM8"+aAgenda[nLastFld,2,nLastDay,nLastHour,nCodAge], .T., .T., .F.)						        

				EndIf
				//
		
    aOBJETOS[nFldAtu,2]:aCols[nPosHor,nStatus] := "BR_LARANJA"  //Status de Agendamento Marcado e Nao-Confirmado
				aOBJETOS[nFldAtu,2]:aCols[nPosHor,nRegGer] := M->GM8_REGGER //Prontuario 
				aOBJETOS[nFldAtu,2]:aCols[nPosHor,nMatric] := M->GM8_MATRIC //Matricula do plano
				aOBJETOS[nFldAtu,2]:aCols[nPosHor,nNomPac] := M->GM8_NOMPAC //Nome do Paciente
				aOBJETOS[nFldAtu,2]:aCols[nPosHor,nCodPla] := M->GM8_CODPLA //Codigo do Plano 
				aOBJETOS[nFldAtu,2]:aCols[nPosHor,nDesPla] := M->GM8_DESPLA //Descricao do Plano
				aOBJETOS[nFldAtu,2]:aCols[nPosHor,nSqCatP] := M->GM8_SQCATP //Sequencial da Categoria do Plano
				aOBJETOS[nFldAtu,2]:aCols[nPosHor,nDsCatP] := M->GM8_DSCATP //Descricao da Categoria do Plano
				aOBJETOS[nFldAtu,2]:aCols[nPosHor,nCodPro] := M->GM8_CODPRO //Codigo do procedimento
				aOBJETOS[nFldAtu,2]:aCols[nPosHor,nDesPro] := M->GM8_DESPRO //Descricao do Procedimento
				aOBJETOS[nFldAtu,2]:oBrowse:Refresh()
		
				nLastFld  := nFldAtu                  //Ultimo Folder 
				nLastDay  := aOBJETOS[nFldAtu,1]:nAt //Ultimo Dia Agendado
				nLastHour := nPosHor                  //Ultima Hora
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Caso seja um encaixe no Agendamento, forca o foco para que o ³
				//³ usuario informe a hora do encaixe.                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
				If (cEvento == "1") .And. (nFldAtu == 2)
					aOBJETOS[nFldAtu,2]:oBrowse:SetFocus()
				EndIf
		    
			EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desmarca a Consulta Agendada e Nao-Confirmada                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
		ElseIf aOBJETOS[nFldAtu,2]:aCols[nPosHor,nStatus] == "BR_LARANJA" //Agendamento Marcado e Nao-Confirmado 
		 aOBJETOS[nFldAtu,2]:aCols[nPosHor,nStatus] := "BR_CINZA"    
		    
		 //Verifica se o Agendamento foi marcado como Encaixe
		 If nFldAtu == 2 
			 aOBJETOS[nFldAtu,2]:aCols[nPosHor,nHorAge] := CriaVar("GM8_HORAGE",.T.,,.F.)
		 EndIf
		    
			aOBJETOS[nFldAtu,2]:aCols[nPosHor,nRegGer] := CriaVar("GM8_REGGER",.T.,,.F.)
			aOBJETOS[nFldAtu,2]:aCols[nPosHor,nMatric] := CriaVar("GM8_MATRIC",.T.,,.F.)			
			aOBJETOS[nFldAtu,2]:aCols[nPosHor,nNomPac] := CriaVar("GM8_NOMPAC",.T.,,.F.)
			aOBJETOS[nFldAtu,2]:aCols[nPosHor,nCodPla] := CriaVar("GM8_CODPLA",.T.,,.F.)
			aOBJETOS[nFldAtu,2]:aCols[nPosHor,nDesPla] := CriaVar("GM8_DESPLA",.T.,,.F.)
			aOBJETOS[nFldAtu,2]:aCols[nPosHor,nSqCatP] := CriaVar("GM8_SQCATP",.T.,,.F.)
			aOBJETOS[nFldAtu,2]:aCols[nPosHor,nDsCatP] := CriaVar("GM8_DSCATP",.T.,,.F.)
			aOBJETOS[nFldAtu,2]:aCols[nPosHor,nCodPro] := CriaVar("GM8_CODPRO",.T.,,.F.)
			aOBJETOS[nFldAtu,2]:aCols[nPosHor,nDesPro] := CriaVar("GM8_DESPRO",.T.,,.F.)
			aOBJETOS[nFldAtu,2]:oBrowse:Refresh()

   UnLockByName("M29GM8"+aOBJETOS[nFldAtu,2]:aCols[nPosHor,nCodAge], .T., .T., .F.)
   
			nLastFld  := 0 //Ultimo Folder 
			nLastDay  := 0 //Ultimo Dia Agendado
			nLastHour := 0 //Ultima Hora
			
		EndIf
	
	EndIf
	
EndIf                    

Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao  	 ³HSPM29Grv ³ Autor ³Paulo Emidio de Barros ³ Data ³10/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao do Agendamento                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29Grv(EXPN1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPN1 = Opcao do aRotina                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HSPM29Grv(nOpc)
Local cPesquisa := " "               
Local nOrder    := 0
Local cNovAge   := " "
Local lBloqueia := .F.
           
If (nLastFld > 0) .And. (nLastDay > 0) .And. (nLastHour > 0)

	//Define a chave de pesquisa
	If nOpc == 2 .Or. nOpc == 4 //Agendar ou Transferir  
		cPesquisa := aAgenda[nLastFld,2,nLastDay,nLastHour,nCodAge]
		nOrder := 1
	Else//Cancelar                    
		cPesquisa := M->GM8_CODAGE  //busca pela chave PRIMARIA e nao pelo horario pois pode cadastrar encaixes com o mesmo horarios
		nOrder := 1
	EndIf
	
 DbSelectArea("GM8")
 DbSetOrder(nOrder)
 If DbSeek(xFilial("GM8") + cPesquisa)		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se a opcao for igual a Cancelamento ou Transferencia, o moti-³
 	//³ vo sera verificado para definicao do bloqueio do Horario.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
		If (nOpc==3 .Or. nOpc==4)
			DbSelectArea("GM7")
			DbSetOrder(1)
			If DbSeek(xFilial("GM7")+M->GM8_MOTIVO)
				lBloqueia := If(GM7->GM7_IDEBLO=="0",.F.,.T.)
			EndIf	
		EndIf
	
		// aqui - Alessandro
		If ! Empty( GM8->GM8_REGGER ) .and. GM8->GM8_REGGER != M->GM8_REGGER
			HS_MsgInf(STR0078,STR0086,STR0139) //"Este horário já está agendado"###"Atencao" //"Atualizacao do Agendamento"
			Return(.f.)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o Registro do Agendamento/Encaixe, caso a opcao seja:  ³
		//³ Agendar ou Transferir.										                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
		If aAgenda[nLastFld,2,nLastDay,nLastHour,nStatus] == "BR_LARANJA" .And. (nOpc==2 .Or. nOpc==4) //Status de Agendamento Marcado e Nao-Confirmado
		
			RecLock("GM8",.F.)
			If GM8->GM8_TIPAGE == "1" //Encaixe
				GM8->GM8_HORAGE := aAgenda[nLastFld,2,nLastDay,nLastHour,nHorAge]
			EndIf		
			GM8->GM8_REGGER := M->GM8_REGGER
			GM8->GM8_MATRIC := M->GM8_MATRIC
			GM8->GM8_NOMPAC := M->GM8_NOMPAC
			GM8->GM8_TELPAC := M->GM8_TELPAC
			GM8->GM8_CODPLA := M->GM8_CODPLA
			GM8->GM8_SQCATP := M->GM8_SQCATP
			GM8->GM8_CODCON := cGCM_CODCON    //GRAVA O CODIGO DO CONVENIO
			GM8->GM8_CODPRO := M->GM8_CODPRO
			GM8->GM8_OBSERV := M->GM8_OBSERV
			GM8->GM8_STATUS := "1" //Status para definir o Agendamento
			GM8->GM8_DATCAD := dDataBase
			GM8->GM8_HORCAD := SubStr(Time(),1,5)
			GM8->GM8_CODUSU := SubStr(cUsuario, 7, 15)              
			GM8->GM8_LOCAGE := cGcsCodLoc
			MsUnLock()	

			UnLockByName("M29GM8"+GM8->GM8_CODAGE, .T., .T., .F.)
			              
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Disponibiliza ou Bloqueia o Horario Transferido e grava o His³
		//³ torico da Transferencia.				                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
		If (nOpc==4)  
		
   //Salva o Codigo do Novo Agendamento
			cNovAge := GM8->GM8_CODAGE
			// quando for estatus = 4 tem que montar a chave com status = 4
   //Monta a chave de pesquisa para o Agendamento que sera transferido
			//cPesquisa := aTrfHorAge[Len(aTrfHorAge),1]+aTrfHorAge[Len(aTrfHorAge),10]+dTos(aTrfHorAge[Len(aTrfHorAge),2])+aTrfHorAge[Len(aTrfHorAge),3]+cStatus  //"1" = Agendado //"4"Agendado mas bloquado
   cPesquisa := M->GM8_CODAGE //Posiciona no horario antigo da transferencia
		
			DbSelectArea("GM8")
			DbSetOrder(1)
			If DbSeek(xFilial("GM8") + cPesquisa) // GM8/1
     If GMA->(FieldPos("GMA_SEQREG")) > 0                   //Checar se existe campo para release 4 (transferir/alterar)
 	  	 M->GMA_SEQREG := HS_VSxeNum("GMA", "M->GMA_SEQREG", 4)
      ConfirmSX8()
     EndIf
			
			 	RecLock("GMA",.T.)
			 	GMA->GMA_FILIAL := xFilial("GMA") 
			 	GMA->GMA_FILAGE := GM8->GM8_FILAGE
			 	GMA->GMA_CODPLA := GM8->GM8_CODPLA
			 	GMA->GMA_SQCATP := GM8->GM8_SQCATP
			 	GMA->GMA_CODCRM := GM8->GM8_CODCRM
			 	GMA->GMA_CODLOC := GM8->GM8_CODLOC
			 	GMA->GMA_CODDIS := GM8->GM8_CODDIS
				 GMA->GMA_REGGER := GM8->GM8_REGGER
			 	GMA->GMA_MATRIC := GM8->GM8_MATRIC				
			 	GMA->GMA_CODAGE := GM8->GM8_CODAGE
				 GMA->GMA_NOMPAC := GM8->GM8_NOMPAC
				 GMA->GMA_TELPAC := GM8->GM8_TELPAC
				 GMA->GMA_CODPRO := GM8->GM8_CODPRO
				 GMA->GMA_DATAGE := GM8->GM8_DATAGE
				 GMA->GMA_HORAGE := GM8->GM8_HORAGE
				 GMA->GMA_DATCAD := GM8->GM8_DATCAD
				 GMA->GMA_HORCAD := GM8->GM8_HORCAD
				 GMA->GMA_USUCAD := GM8->GM8_CODUSU
				 GMA->GMA_CODCAN := M->GM8_MOTIVO
				 GMA->GMA_DATCAN := dDataBase
				 GMA->GMA_HORCAN := SubStr(Time(),1,5)
				 GMA->GMA_USUCAN := SubStr(cUsuario,7,15)
				 GMA->GMA_NOVAGE := cNovAge
				 GMA->GMA_DESCFM := GM8->GM8_DESCFM 
	 		 GMA->GMA_DATCFM := GM8->GM8_DATCFM
 	 	 GMA->GMA_HORCFM := GM8->GM8_HORCFM
	  	 GMA->GMA_USUCFM := GM8->GM8_USUCFM
	  	 GMA->GMA_LOGARQ := HS_LOGARQ()    
	  	 GMA->GMA_LOCAGE := GM8->GM8_LOCAGE

     If GMA->(FieldPos("GMA_SEQREG")) > 0                   //Checar se existe campo para release 4 (transferir/alterar)
 	  	 GMA->GMA_SEQREG := M->GMA_SEQREG
     EndIf
				 MsUnLock()

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Disponibiliza o Horario ou Encaixe para novas marcacoes ou   ³
				//³ bloqueia os mesmos.                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
				RecLock("GM8",.F.)
				If GM8->GM8_EXCTRA 
				  DbDelete()
				Else
 				If lBloqueia 
 		   GM8->GM8_STATUS := "2"           //Bloqueado 
 		   GM8->GM8_ORICAN := M->GM8_ORICAN //Grava o Tipo de Cancelamento somente no Bloqueio
 					GM8->GM8_REGGER := " "
 					GM8->GM8_MATRIC := " "					
 					GM8->GM8_NOMPAC := " "
 					GM8->GM8_TELPAC := " "
 					GM8->GM8_CODPLA := " "
 					GM8->GM8_SQCATP := " "
 					GM8->GM8_CODCON := " "  //LIMPA O CODIGO DO CONVENIO
 					GM8->GM8_CODPRO := " "
 					GM8->GM8_OBSERV := " "
 					GM8->GM8_CODUSU := " "
 					GM8->GM8_LOCAGE := " "
 				Else
 					If GM8->GM8_TIPAGE == "1" //Encaixe
 						GM8->GM8_HORAGE := "  :  "
 					EndIf		
 					GM8->GM8_REGGER := " " 
 					GM8->GM8_MATRIC := " "					
 					GM8->GM8_NOMPAC := " "
 					GM8->GM8_TELPAC := " "
 					GM8->GM8_CODPLA := " "
 					GM8->GM8_CODCON := " "  //lIMPA O CODIGO DO CONVENIO
 					GM8->GM8_CODPRO := " "
 					GM8->GM8_OBSERV := " "
 					GM8->GM8_CODUSU := " "
 					if GM8->GM8_STATUS == "4"
 					 GM8->GM8_STATUS := "2"
 					else
 						GM8->GM8_STATUS := "0" 
	 				endif
	 			 GM8->GM8_DATCAD := Ctod(" ")
	 			 GM8->GM8_HORCAD := " "
	 			 GM8->GM8_DESCFM := " "
    	 GM8->GM8_DATCFM := Ctod(" ")
	     GM8->GM8_HORCFM := " "
	 	   GM8->GM8_USUCFM := " "
	 	   GM8->GM8_LOCAGE := " "
	 			EndIf
	 		EndIf	
 			MsUnLock()
				
	 	EndIf               
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Disponibiliza ou Bloqueia o Horario Cancelado e grava o His- ³
		//³ torico do Cancelamento.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
		If (aAgenda[nLastFld,2,nLastDay,nLastHour,nStatus] $ "BR_VERMELHO/BR_AZUL/BR_LARANJA" .And. nOpc==3)

			//Cancelamento    
   If GM9->(FieldPos("GM9_SEQREG")) > 0                   //Checar se existe campo para release 4  (cancelar)
  	 M->GM9_SEQREG   := HS_VSxeNum("GM9", "M->GM9_SEQREG", 4)
    ConfirmSX8()  	 
	 	EndIf
			
			RecLock("GM9",.T.)
			 GM9->GM9_FILIAL := xFilial("GM9")
			 GM9->GM9_FILAGE := GM8->GM8_FILAGE
			 GM9->GM9_CODPLA := GM8->GM8_CODPLA
			 GM9->GM9_SQCATP := GM8->GM8_SQCATP
			 GM9->GM9_CODCRM := GM8->GM8_CODCRM
			 GM9->GM9_CODLOC := GM8->GM8_CODLOC
			 GM9->GM9_CODDIS := GM8->GM8_CODDIS
			 GM9->GM9_REGGER := GM8->GM8_REGGER
			 GM9->GM9_MATRIC := GM8->GM8_MATRIC			
			 GM9->GM9_CODAGE := GM8->GM8_CODAGE
			 GM9->GM9_NOMPAC := GM8->GM8_NOMPAC
			 GM9->GM9_TELPAC := GM8->GM8_TELPAC
			 GM9->GM9_CODPRO := GM8->GM8_CODPRO
			 GM9->GM9_DATAGE := GM8->GM8_DATAGE
			 GM9->GM9_HORAGE := GM8->GM8_HORAGE
			 GM9->GM9_DATCAD := GM8->GM8_DATCAD
			 GM9->GM9_HORCAD := GM8->GM8_HORCAD
			 GM9->GM9_USUCAD := GM8->GM8_CODUSU
			 GM9->GM9_CODCAN := M->GM8_MOTIVO
			 GM9->GM9_DATCAN := dDataBase
			 GM9->GM9_HORCAN := SubStr(Time(),1,5)
			 GM9->GM9_USUCAN := SubStr(cUsuario,7,15)
 		 GM9->GM9_DESCFM := GM8->GM8_DESCFM 
			 GM9->GM9_DATCFM := GM8->GM8_DATCFM
 		 GM9->GM9_HORCFM := GM8->GM8_HORCFM
	 	 GM9->GM9_USUCFM := GM8->GM8_USUCFM
	 	 GM9->GM9_LOCAGE := GM8->GM8_LOCAGE 

    If GM9->(FieldPos("GM9_SEQREG")) > 0                   //Checar se existe campo para release 4  (cancelar)
  	  GM9->GM9_SEQREG := M->GM9_SEQREG
	 	 EndIf
  	 MsUnLock()
			
			If GM9->(FieldPos("GM9_SEQREG")) > 0 
			 HS_MsgInf(STR0145 + GM9->GM9_SEQREG, STR0146 ,STR0147) //"Registro Sequencial Nr: "###"Atenção"###"Histórico do Cancelamento"  	
			Endif 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Disponibiliza o Horario ou Encaixe para novas marcacoes ou   ³
			//³ bloqueia os mesmos.                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
			RecLock("GM8",.F.)
			If lBloqueia
				GM8->GM8_STATUS := "2"           //Bloqueado 
    GM8->GM8_ORICAN := M->GM8_ORICAN //Grava o Tipo de Cancelamento somente no Bloqueio
				GM8->GM8_REGGER := " "
				GM8->GM8_MATRIC := " "				
				GM8->GM8_NOMPAC := " "
				GM8->GM8_TELPAC := " "
				GM8->GM8_CODPLA := " "
				GM8->GM8_SQCATP := " "
				GM8->GM8_CODCON := " "  //lIMPA O CODIGO DO CONVENIO
				GM8->GM8_CODPRO := " "
				GM8->GM8_OBSERV := " "
				GM8->GM8_CODUSU := " "            
				GM8->GM8_LOCAGE := " "
			Else
				If GM8->GM8_TIPAGE == "1" //Encaixe
					GM8->GM8_HORAGE := "  :  "
				EndIf		
				GM8->GM8_REGGER := " "
				GM8->GM8_MATRIC := " "				
				GM8->GM8_NOMPAC := " "
				GM8->GM8_TELPAC := " "
				GM8->GM8_CODPLA := " "
				GM8->GM8_CODCON := " "
				GM8->GM8_CODPRO := " "
				GM8->GM8_OBSERV := " " 
				if GM8->GM8_STATUS == "4"
 				GM8->GM8_STATUS := "2" 
 			else
  			GM8->GM8_STATUS := "0"
 			endif
				GM8->GM8_DATCAD := Ctod("")
				GM8->GM8_HORCAD := " "
				GM8->GM8_CODUSU := " "
				GM8->GM8_DESCFM := " "
 			GM8->GM8_DATCFM := Ctod("")
 	 	GM8->GM8_HORCFM := " "
	  	GM8->GM8_USUCFM := " "
	  	GM8->GM8_LOCAGE := " "
			EndIf
			MsUnLock()
			
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Altera os dados permitidos em um Agendamento.                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
		If (aAgenda[nLastFld,2,nLastDay,nLastHour,nStatus] $ "BR_VERMELHO/BR_LARANJA" .And. nOpc==5)    
			RecLock("GM8",.F.)
			GM8->GM8_MATRIC := M->GM8_MATRIC
			GM8->GM8_TELPAC := M->GM8_TELPAC
			GM8->GM8_OBSERV := M->GM8_OBSERV
			MsUnLock()
		EndIf
				
	EndIf
	
	If FunName() == "HSPM24AA" //so chama fichas se vier do atendimento
  HS_RelM29() //Imprime as fichas
 EndIf 	
	
EndIf

While __lSx8
 ConfirmSx8()
End  
Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPM29VerHorEnc³Autor³Paulo Emidio de Barros³Data³06/01/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica se a Hora foi preenchida, caso o agendamento seja ³±±
±±³          ³ um Encaixe.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29VerHorEnc(EXPN1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPN1 = Numero do Folder                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ EXPL1 = T ou F                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HSPM29VerHorEnc(nFolder)
Local lRetorno 	:= .T.
Local nCont     := 0

If nFolder == 2 //verifica se a Hora marcada e encaixe
	
	For nCont := 1 To Len(aOBJETOS[nFolder,2]:aCols)
 	If aOBJETOS[nFolder,2]:aCols[nCont,nStatus] == "BR_LARANJA" //Status de Agendamento Marcado e Nao-Confirmado
	
 		If Empty(aOBJETOS[nFolder,2]:aCols[nCont,nHorAge]) .Or. aOBJETOS[nFolder,2]:aCols[nCont,nHorAge] == "  :  "
 			HS_MsgInf(OemToAnsi(STR0043),STR0086,STR0140) //"Nao foi informado o Horario para o Encaixe" //"Verifica se a Hora foi preenchida"
 			aOBJETOS[nFolder,2]:oBrowse:SetFocus() 
 			lRetorno := .F.
 			Exit
 		EndIf		
		
	EndIf
	Next

EndIf
Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ HS_VldM29     ³Autor³Eduardo Alves         ³Data³18/05/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Executada no Botao Confirma da Marcacao (bOk), Utili³±±
±±³          ³ zada para validar o Modulo de Marcacao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_VldM29()       			                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. ou .F.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_VldM29(nOpc)
	Local lRet 					:= .T.
	Local nAgenda 		:= 0
	Local nEncaixe 	:= 0
	
	If nOpc == 2 .Or. nOpc == 4 /* Opcao AGENDAR ou TRANSFERIR */

		/* Valida se foi Marcado algum horario para o Paciente */
 	nAgenda 		:= Ascan(aOBJETOS[1,2]:aCols,{|x|AllTrim(x[1])=="BR_LARANJA"})
	 nEncaixe 	:= Ascan(aOBJETOS[2,2]:aCols,{|x|AllTrim(x[1])=="BR_LARANJA"})

	 If nAgenda = 0 .And. nEncaixe = 0
	 	HS_MsgInf(STR0149, STR0146, STR0148) // "Não foi selecionado nenhum horário para o paciente, dê um duplo clique sobre o horário desejado antes de confirmar a marcação!"###"Atenção"###"Confirmação da Marcação"
	 	lRet := .F.
	 EndIf
	
	EndIf
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ HSPM29IniTrf  ³Autor³Paulo Emidio de Barros³Data³06/01/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Inicia o browse com o registro a ser transferido pela ro-  ³±±
±±³          ³ tina de Transferencia                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29IniTrf(EXPL1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPL1 = Indica se o browse sera iniciado                   ³±±
±±³          ³ EXPL2 = Opção escolhida                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HSPM29IniTrf(lIniBrw,nOpc)
 Local oTxtTrf 
 Local aTitTrf := {}
 Local aTamTrf := {}
 Local bBlkTrf
 Local cTitulo := IIF(nOpc == 4,STR0045,STR0121) //"Horario a ser Transferido" //"Horarios ja Agendados"

 lIniBrw := IIf(lIniBrw == NIL, .F., lIniBrw)
 
 If Len(aTrfHorAge) == 0 //Executa somente se o vetor estiver vazio
 	If lIniBrw               
 		@ 089,286.5 SAY oTxtTrf PROMPT OemToAnsi(cTitulo) Of oDlg SIZE 180,008 FONT oFont Pixel COLOR CLR_RED 		
 		aTitTrf := {STR0044, STR0046, STR0047, STR0048, STR0049, STR0050, STR0051, STR0052, STR0053, STR0054, STR0055} //"Filial Agenda" ### "Data" ### "Hora" ### "Prontuario" ### "Nome" ### "Plano" ### "Descricao Plano" ### "Procedimento" ### "Descricao Procedimento" ### "Profissional" ### "Nome Profissional"
 		aTamTrf := {40, 30, 30, 30, 100, 30, 100, 30, 100, 30, 100} 
 		bBlkTrf := {|| aFill(Array(Len(aTamTrf)), " ")}
   oBrwTrf := TwBrowse():New(10, 20, 30, 40, bBlkTrf, aTitTrf, aTamTrf, oDlg) 
   oBrwTrf:nTop   := 200
   oBrwTrf:nLeft  := 573
   oBrwTrf:nWidth := 439
   oBrwTrf:nHeight:= 85
	 Else
   If nOpc == 4  //transferencia
  		Aadd(aTrfHorAge, {GM8->GM8_FILAGE, GM8->GM8_DATAGE, GM8->GM8_HORAGE, GM8->GM8_REGGER, GM8->GM8_NOMPAC, ;
  		                  GM8->GM8_CODPLA, HS_IniPadr("GCM", 02, GM8->GM8_CODPLA, "GCM_DESPLA",, .F.), ;
  		                  GM8->GM8_CODPRO, HS_IniPadr("GA7", 01, GM8->GM8_CODPRO, "GA7_DESC"  ,, .F.), ;
  		                  GM8->GM8_CODCRM, HS_IniPadr("SRA", 11, GM8->GM8_CODCRM, "RA_NOME"   ,, .F.), GM8->GM8_MATRIC})
 		Else 
 		 FS_AgenFut() 			
   EndIf 
   oBrwTrf:SetArray(aTrfHorAge)
  	oBrwTrf:bLine:= {|| {aTrfHorAge[oBrwTrf:nAt, 01], aTrfHorAge[oBrwTrf:nAt, 02], aTrfHorAge[oBrwTrf:nAt, 03], ;
 		                     aTrfHorAge[oBrwTrf:nAt, 04], aTrfHorAge[oBrwTrf:nAt, 05], aTrfHorAge[oBrwTrf:nAt, 06], ;
 					                  aTrfHorAge[oBrwTrf:nAt, 07], aTrfHorAge[oBrwTrf:nAt, 08], aTrfHorAge[oBrwTrf:nAt, 09], ;
 					                  aTrfHorAge[oBrwTrf:nAt, 10], aTrfHorAge[oBrwTrf:nAt, 11], aTrfHorAge[oBrwTrf:nAt, 12]}}
 		oBrwTrf:Refresh()					
  EndIf
 EndIf

Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ HSPM29MotDes  ³Autor³Paulo Emidio de Barros³Data³06/01/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna a Descricao do Motivo do Cancelamento/Transferencia³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29MotDes()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ EXPL1 = T ou F                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPM29MotDes()
Local lRetorno := .T.
                
If NaoVazio()
	GM7->(dbSetOrder(1))
	GM7->(dbSeek(xFilial("GM7")+M->GM8_MOTIVO))
	If GM7->(!Eof())
		M->GM8_DESMOT := GM7->GM7_DESCAN 
	Else	    
		HS_MsgInf("RECNO", STR0086, STR0141)  //###"Retorna a Descricao do Motivo do Cancelamento/Transferencia"
		lRetorno   := .F.  
	EndIf                  
Else	  
	M->GM8_DESMOT := CriaVar("GM8_DESMOT",.T.,,.F.)   
	lRetorno := .F.  
EndIf

Return(lRetorno)

Function HSPM29OriCan()
 cGm7OriCan := M->GM8_ORICAN
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³HSPM29PaintCalend³Autor³Paulo Emidio de Barros³Data³06/01/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Controle da Pintura do Calendario da Agenda                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29PaintCalend()                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HSPM29PaintCalend()
Local nDia    := 0
Local nCor1   := 0
Local nCor2   := 0   
Local dDiaAge := Ctod("")
Local nPosDia := 0
Local dFinal  := LastDay(oCalend:dDiaAtu)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Controla a pintura do Calendario na Agenda                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
For nDia := 1 To Day(dFinal) //Ultimo dia do Mes Selecionado

 dDiaAge := Ctod(Stuff(Dtoc(dFinal),1,2,StrZero(nDia,2)))	
	nPosDia := Ascan(aAgenda[nFldAtu,1],{|x|x[1]==dDiaAge})
             
	If (nPosDia > 0)
	
		If (aAgenda[nFldAtu,1,nPosDia,3] == 0) //Ocupado
			nCor1 := CLR_HRED
			nCor2 := CLR_HRED          
		ElseIf (aAgenda[nFldAtu,1,nPosDia,2] > aAgenda[nFldAtu,1,nPosDia,6]) .And.; //Parcial
			(aAgenda[nFldAtu,1,nPosDia,6] > 0)
			nCor1 := CLR_BLUE
			nCor2 := CLR_BLUE
		ElseIf (aAgenda[nFldAtu,1,nPosDia,6] == 0) //Livre
			nCor1 := CLR_GREEN
			nCor2 := CLR_GREEN                            
		EndIf		
		
	Else			                            
		nCor1 := CLR_BLACK
		nCor2 := CLR_WHITE
 EndIf
    
	oCalend:AddRestri(Day(dDiaAge),nCor1,nCor2)
    
Next nDia

//Sincroniza o dia selecionado com o Calendario                                                                                             
oCalend:dDiaAtu := If(Empty(aAgenda[nFldAtu,1,nDiaAgeAtu,1]),oCalend:dDiaAtu,aAgenda[nFldAtu,1,nDiaAgeAtu,1]) //Dia Atual
oCalend:Refresh()

oMeses:nAt := Month(oCalend:dDiaAtu)
oMeses:Refresh()

Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ HSPM29MkDia   ³Autor³Paulo Emidio de Barros³Data³24/01/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Marca e Posiciona o dia a ser Agendado                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29MkDia()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ T ou F                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HSPM29MkDia()
 Local nPosDia  := 0
 Local lRetorno := .T.
               
 If Len(aAgenda) > 0

	 nPosDia := Ascan(aAgenda[nFldAtu,1],{|x|x[1]==oCalend:dDiaAtu})
	
	 If (nPosDia == 0)
	 	lRetorno := .F.                                                                   
	 Else            
	
		 //Verifica se o Horario foi preeenchido, caso seja um Encaixe
		 If HSPM29VerHorEnc(nFldAtu)      
		 	nDiaAgeAnt := aOBJETOS[nFldAtu,1]:nAt
		 	nDiaAgeAtu := nPosDia //Define a selecao do dia Atual
		 	
		 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		 	//³ Salva a Marcacao efetuada anteriormente                      ³
		 	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
		 	HSPM29SavAge(nFldAtu,nFldAtu,nDiaAgeAtu,nDiaAgeAnt) 
   EndIf
	
	 EndIf
	
 EndIf

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ HSPM29VldHor  ³Autor³Paulo Emidio de Barros³Data³26/01/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida a Hora informada para o Encaixe no Agendamento      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29VldHor()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ T ou F                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPM29VldHor()
Local cHora    := &(ReadVar())
Local lRetorno := .T., cAliasOld := Alias()

DbSelectArea("GM6")
DbSetOrder(1)
DbSeek(xFilial("GM6")+GM8->GM8_CODDIS)

If (cHora < GDFieldGet("GM8_HORINI") .Or. cHora > GDFieldGet("GM8_HORFIN"))
 HS_MsgInf(OemToAnsi(STR0062), STR0086, STR0142) //"Hora Invalida" //"Valida a Hora informada para o Encaixe no Agendamento"
	lRetorno  := .F.
ElseIf GDFieldGet("GM8_DATAGE") <= dDataBase .And. ;
       (Val(Left(cHora,2)) < 0 .Or. Val(Left(cHora,2)) > 23 .Or.;
        Val(Right(cHora,2)) < 0 .Or. Val(Right(cHora,2)) > 59 .Or.;
        Empty(Right(cHora,2)) .Or. Empty(Left(cHora,2)) .Or.;
        cHora < SubStr(Time(), 1, 5))
	HS_MsgInf(OemToAnsi(STR0062), STR0086, STR0142) //"Hora Invalida" //"Valida a Hora informada para o Encaixe no Agendamento"
	lRetorno  := .F.
EndIf        

DbSelectArea(cAliasOld)

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ HSPM29FilBrw  ³Autor³Paulo Emidio de Barros³Data³26/01/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Filtra o Agendamento de acordo com a Situacao              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29FilBrw(EXPL1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPL1 = .T. Liga o Filtro                                  ³±±
±±³			       ³  	   .F. Desliga o Filtro                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    		 ³ HSPAHM29		                                    											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HSPM29FilBrw(lSetFilter, lFiltro)
 Local oObjMBrw
 
 If lM29ChaExt
  Return(Nil)
 EndIf
 
 oObjMBrw := GetObjBrow()              
 
 cFilM29 := "GM8_FILIAL = '" + xFilial("GM8") + "' And GM8_DATAGE >= '" + DToS(dDataBase) + "'"

 If lFiltro
 	cFilM29 += " And GM8_STATUS IN ('1', '4', '5')"
 EndIf                                 

 If lSetFilter
  MsgRun(STR0063,STR0064,{||SetMBTopFilter("GM8", cFilM29), oObjMBrw:GoTop(), oObjMBrw:Refresh()}) //"Selecionando os Agendamentos..." ### "Aguarde..."
 EndIf
                
Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ HSPM29Perg    ³Autor³Paulo Emidio de Barros³Data³26/01/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Exibe a pergunta para informar o Setor a ser filtrado      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29Perg(EXPL1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPL1 = .T. aciona o Filtro                                ³±±
±±³			       ³         .F. Nao aciona o Filtro                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ EXPL2 = T ou F                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HSPM29Perg()
Local lRetorno                    
Local aHelpPor := {}
Local aHelpEsp := {}
Local aHelpIng := {}

Aadd(aHelpPor,STR0065) //'Informe o Setor definido para o '
Aadd(aHelpPor,STR0066) //'Atendimento Ambulatorial, ou consulte '
Aadd(aHelpPor,STR0067) //'os Setores disponiveis via Tecla F3'

Aadd(aHelpEsp,STR0065) //'Informe o Setor definido para o '
Aadd(aHelpEsp,STR0066) //'Atendimento Ambulatorial, ou consulte '
Aadd(aHelpEsp,STR0067) //'os Setores disponiveis via Tecla F3'

Aadd(aHelpIng,STR0065) //'Informe o Setor definido para o '
Aadd(aHelpIng,STR0066) //'Atendimento Ambulatorial, ou consulte '
Aadd(aHelpIng,STR0067) //'os Setores disponiveis via Tecla F3'

//Cria a pergunta para Solicitacao do Setor, caso a mesma nao esteja definida no SX1
PutSx1('HSPM29','01','Setor ?','Sector ?','Sector ?','mv_ch1','C',2,0,0,'G',;
	   'HS_VldCSet(mv_par01,NIL,"5","' + STR0079 + '")','GCS','S','','mv_par01',; //"Agendamento Ambulatorial"
	   '','','','','','','','','','','','','','','','',aHelpPor,aHelpEsp,aHelpIng)
//
                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aciona o Filtro de acordo com o Novo Setor informado 		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
If ( lRetorno := Pergunte("HSPM29",.T.) )               

 cGcsCodLoc := MV_PAR01
	
EndIf

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ HSPM29VerDis  ³Autor³Paulo Emidio de Barros³Data³01/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica a disponibilidade de Horario para Atendimento no  ³±±
±±³          ³ Agendamento Ambulatorial. (Obs. o registro a ser analisado ³±±
±±³          ³ no GM8, devera estar posicionado.)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HSPM29VerDis()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ EXPL1 = T ou F                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ HSPAHM29                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPM29VerDis(cAliasGm8)
Local lRetorno := .T.
   
//Verifica a existencia do procedimento vinculado a Disponibilidade               
GM3->(dbSetOrder(1))
GM3->(DbSeek(xFilial("GM3")+(cAliasGm8)->GM8_CODDIS+M->GM8_CODPRO))
If GM3->(Eof())
	lRetorno := .F.
EndIf
		       
//Verifica a existencia de Local de Atendimento x Procedimento
If lRetorno 
	GM2->(dbSetorder(1))
	GM2->(DbSeek(xFilial("GM2")+(cAliasGm8)->GM8_CODLOC+M->GM8_CODPRO))
	If GM2->(Eof())
		lRetorno := .F.
	EndIf	
EndIf
			
//Verifica a existencia de Disponibilidade para Convenio Nao Atendido
If lRetorno 
	GM4->(dbSetorder(1))
	GM4->(DbSeek(xFilial("GM4")+(cAliasGm8)->GM8_CODDIS+M->GM8_CODPLA))	
	If GM4->(!Eof())
		lRetorno := .F.
	EndIf
EndIf
			      
//Verifica a existencia do Local de Atendimento x Convenio Nao Atendido
If lRetorno 
	GM0->(dbSetOrder(1))
	GM0->(DbSeek(xFilial("GM0")+(cAliasGm8)->GM8_CODLOC+M->GM8_CODPLA))
	If GM0->(!Eof())
		lRetorno := .F.
	EndIf	
EndIf           

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |HS_VlM29Coº Autor ³ PAULO JOSE DE OLIVEIRA º Data ³ 11.03.2005  º±±  
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida as Perguntas da Consulta                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Hospitalar - funcao de consulta HS_M29CONS()            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_VlM29Co(cCpoVld)
 Local lRet      := .T.
 
 Default cCpoVld := ReadVar() 

 PswOrder(2)  // Nome do usuario (tam=15)
 
  If cCpoVld == "MV_PAR11"
   If !Empty(MV_PAR11) .And. !(lRet := PswSeek(MV_PAR11, .T.))
    HS_MsgInf(STR0111, STR0086, STR0143) //"Usuario invalido" //"PLANO E PROCEDIMENTO"
   EndIf 
  EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HS_M29EXT ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 17.03.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Extrato do paciente                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_M39EXT                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAHSP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_M29EXT(cAlias, nReg, nOpc)

HS_EXTM24C(GM8->GM8_REGGER, "P", nOpc)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_M29CFM º Autor ³PAULO JOSE DE OLIVEIRA  º Data ³  16.03.2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ TELA DE CONFIRMACAO DA CONSULTA                                º±±
±±º          ³                                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Hospitalar M29                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_M29CFM(cAlias,nReg,nOpc)

Local oDlgCfm   := nil
Local oEnc      := nil
Local lRet      := .T.
Local aArea     := GetArea()	 
Local cTitulo   := STR0112 //"Cornfirma horario agendado."
Local aCpoEnc   := {} 
Local aCpoEdita := {} 
Local	aCoordEnc := {015,003,65,280} //Define as coordenadas do cabecalho do Agendamento 
Local nOp := 0
 
 if GM8->GM8_STATUS $ "4/5"
  RestArea(aArea)
  HS_MsgInf(STR0113 , STR0086, STR0143) //"Este horario nao pode ser confirmado." //"PLANO E PROCEDIMENTO"
  return
 endif 
 
 DbSelectArea("SX3")
 DbSetOrder(1)
 DbSeek("GM8")
 While !Eof() .And. (x3_arquivo == "GM8")
  If cNivel >= SX3->X3_NIVEL .And. alltrim(x3_campo) $ "GM8_REGGER/GM8_NOMPAC/GM8_DESCFM" 
   AADD(aCpoEnc, x3_campo)  
   if x3_campo $ "GM8_DESCFM"
    AADD(aCpoEdita, x3_campo)  
   endif 
  Endif
  wVar := "M->" + SX3->X3_CAMPO
  &wVar:= IIf(SX3->X3_CONTEXT == "V", CriaVar(SX3->X3_CAMPO), GM8->(FieldGet(FieldPos(SX3->X3_CAMPO))))
  dbSkip()
 End        
	
	dbSelectArea("GM8")
	 
 DEFINE MSDIALOG oDlgCfm TITLE OemToAnsi(cTitulo)  From 002,000 to 130,560 of oMainWnd PIXEL 

 oEnc  := MsMGet():New(cAlias, nReg, GD_UPDATE,,,, aCpoEnc, aCoordEnc, aCpoEdita, 3,,,, oDlgCfm,, .T.,,,,,,.T.)
 
 //oDlgCons:lEscClose := .F.

 ACTIVATE MSDIALOG oDlgCfm CENTERED ON INIT EnchoiceBar(oDlgCfm, {|| nOp := 1, oDlgCfm:End()}, {|| nOp := 0, oDlgCfm:End()},,/*aButtons*/ )

 if nOp == 1
  RecLock("GM8",.F.)
			GM8->GM8_STATUS := "5"      //Status para definir o Agendamento CONFIRMADO
			GM8->GM8_DESCFM := M->GM8_DESCFM
			GM8->GM8_DATCFM := dDataBase
			GM8->GM8_HORCFM := SubStr(Time(),1,5)
			GM8->GM8_USUCFM := SubStr(cUsuario, 7, 15)              
		MsUnLock()	 
 endif

 RestArea(aArea)
 
Return(Nil)                  			



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_HorAge()³ Autor ³ Paulo jose de Oliveira³ Data ³ 07.04.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida se o paciente ja usou o porcedimento e mostra os     ±±
±±³          ³ agendamentos com data > que atual                          |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_M39EXT                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAHSP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_HorAge()

Local aArea 		:= GetArea()
Local cFiltro := ""
Local lAchou	:= .F.
Local lDatRetOk  := .F.           
Local cSQL      := ""

Local oDlg	:= Nil

Local aListCpo
Local cChave

Local aSize := MsAdvSize()

 If !Empty(M->GM8_REGGER)
	 DbSelectArea("GM8")
	 DbSetOrder(10)

  DbSeek(xFilial("GM8") + M->GM8_REGGER + M->GM8_CODPRO + DtoS(dDataBase), .T.) // SoftSeek ligado
  Do While !Eof() .and. xFilial("GM8") + M->GM8_REGGER + M->GM8_CODPRO == GM8->GM8_FILIAL + GM8->GM8_REGGER + GM8->GM8_CODPRO
	 	If GM8->GM8_DATAGE >= dDataBase .and. GM8->GM8_STATUS $ "1/4/5"
	 		lAchou := .T.
	 		Exit
	 	Else
	 		DbSkip()
	 	Endif		
  Enddo

	 If lAchou 
 	 cFiltro := "GM8->GM8_FILIAL == '" + xFilial("GM8")	+ "' .and. "
 	 cFiltro += "GM8->GM8_REGGER == '" + M->GM8_REGGER 	+ "' .and. "
 	 cFiltro += "GM8->GM8_CODPRO == '" + M->GM8_CODPRO 	+ "' .and. "
 	 cFiltro += "DtoS(GM8->GM8_DATAGE) >= '" + DtoS(dDataBase) 	+ "'"  
 		 
   aLstCpo  := {"GM8_FILAGE","GM8_DATAGE","GM8_HORAGE","GM8_REGGER","GM8_NOMPAC", ;
               "GM8_DESPRO","GM8_CODCRM","GM8_NOMCRM","GM8_DESPLA","GM8_DATCAD","GM8_HORCAD","GM8_CODUSU" }

   cChave   := "GM8_REGGER"

   MsgRun(OemToAnsi(STR0063), OemToAnsi(STR0064), {||DbSetFilter({|| &cFiltro}, cFiltro)})  //"Selecionando os Agendamentos..." //"Aguarde..."
                                             
   DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0082) From aSize[7],000 To aSize[6],aSize[5] Of GetWndDefault() PIXEL  // "Consulta Horarios Agendados"
                               
   oGet := HS_MBrow(oDlg, "GM8", {aSize[7], 001, aSize[3], aSize[4]-15}, ,,,,,,, cChave, , .F.,, .T. ,aLstCpo, ,, aLstCpo)

   ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| oDlg:End()}, {|| oDlg:End()} )

		 DbClearFilter()
 
  EndIf
Endif

RestArea(aArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_PROMED ºAutor  ³Daniel Peixoto      º Data ³  18/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna todos os procedimentos(GD7) realizados dentro do   º±±
±±º          ³ periodo de retorno para o mesmo Paciente e Medico          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function HS_ProMed(cCodCrm, cCodPro, cRegGer, nDiasRet)
Local aJoin   := {}  
Local cCond   := ""
Local dPerRet := dDataBase - nDiasRet 
Local nGDOpc  := 0 //só visualização
Local cLstCpo := "" 
Local oDlg
Local lRet    := .F.
Local nNroDsp := 0

Local aSize := MsAdvSize()

Private oGD7
Private aCGD7	:= {}, aHGD7 := {}, nUGD7 := 0, nLGD7 := 0       

 aJoin := {{" JOIN " + RetSqlName("GCY") + " GCY", "GCY.GCY_REGGER", "GCY.GCY_FILIAL = '" + xFilial("GCY") + "' AND GCY.D_E_L_E_T_ <> '*' AND GCY.GCY_REGATE = GD7.GD7_REGATE", "GD7_REGGER"}}

 cCond := " GD7_CODCRM = '" + cCodCrm +"' AND GD7_CODDES = '" + cCodPro + "' AND GD7_DATDES >= '" +DTOS(dPerRet) + "' AND GD7_DATDES <= '" +DTOS(dDataBase)+ "' AND GCY_REGGER = '" + cRegGer + "'"       
 
 cLstCpo := "GD7_REGATE/GD7_CODDES/GD7_DDESPE/GD7_DATDES/GD7_HORDES/GD7_CODCRM/GD7_NOMMED"                                                           
 
 If (nNroDsp := HS_BDados("GD7", @aHGD7, @aCGD7, @nUGD7, 6, , cCond,,,cLstCpo,,,,,,.T.,,,,,,, aJoin)) > 0
 
  DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0122) From aSize[7],000 To aSize[6],aSize[5] Of GetWndDefault() PIXEL   //"Consulta Procedimentos Realizados"

  oGD7 := MsNewGetDados():New(000, 020, 143, 335, nGDOpc,,,,,,99999,,,, oDlg, aHGD7, aCGD7)
  oGD7:oBrowse:ALign := CONTROL_ALIGN_ALLCLIENT

  ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| lRet:= .T., oDlg:End()}, {|| oDlg:End()} )                                                           

 EndIf
 
Return({nNroDsp, lRet})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_AgenFut Autor  ³Daniel Peixoto      º Data ³  08/15/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Preenche os dados dos agendados futuros para o paciente    º±±
±±º          ³ digitado(Tela - Agendamentos Futuros)                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FS_AgenFut()
 Local aOldArea
                       
 If !Empty(M->GM8_REGGER)
  aOldArea  := GetArea()

  DbSelectArea("GM8")
  DbSetOrder(10)
 
  DbSeek(xFilial("GM8") + M->GM8_REGGER + M->GM8_CODPRO + DtoS(dDataBase), .T.) // SoftSeek ligado
  Do While !Eof() .and. xFilial("GM8") + M->GM8_REGGER  == GM8->GM8_FILIAL + GM8->GM8_REGGER 
	 	If (GM8->GM8_DATAGE = dDataBase .and. GM8->GM8_HORAGE > SubStr(Time(),1,5) .and. GM8->GM8_STATUS $ "1/4/5") .OR.;
   		 (GM8->GM8_DATAGE > dDataBase .and. GM8->GM8_STATUS $ "1/4/5")
  		Aadd(aTrfHorAge, {GM8_FILAGE, GM8_DATAGE, GM8_HORAGE, GM8_REGGER, GM8_NOMPAC, GM8_CODPLA, ;
	                 	   HS_IniPadr("GCM",  2, GM8->GM8_CODPLA, "GCM_DESPLA",, .F.), GM8_CODPRO, ;
	  			                HS_IniPadr("GA7",  1, GM8->GM8_CODPRO, "GA7_DESC"  ,, .F.), GM8_CODCRM, ;
	  			                HS_IniPadr("SRA", 11, GM8->GM8_CODCRM, "RA_NOME"   ,, .F.), GM8_MATRIC})
   EndIF
	 	DbSkip()
  Enddo  
   
  RestArea(aOldArea)
 EndIf
Return()

Function HS_M29Disp()
 
Return(Nil)

Static Function FS_BCancel()
	If (nLastFld > 0)  .And. (nLastDay > 0) .And. (nLastHour > 0)
  UnLockByName("M29GM8"+aAgenda[nLastFld,2,nLastDay,nLastHour,nCodAge], .T., .T., .F.)	
	Endif
	
	While __lSx8
  RollBackSxe()
 End            

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_M29Pac ºAutor  ³ Cibele Peria       º Data ³  05/06/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Exibe paciente do agendamento, caso haja.                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_M29Pac(cAlias, nReg, nOpc)
 Local aArea      := GetArea()
// Local lM29Inclui := Inclui
// Local lM29Altera := Altera
 
 If Empty(GM8->GM8_REGGER)
  HS_MsgInf(STR0127, STR0086, STR0144) //"Agendamento sem paciente identificado!"	 //"Agendamento do Paciente"
 Else
//  Inclui := .F.
//  Altera := .F.
  DbSelectArea("GBH")
  DbSetOrder(1)
  DbSeek(xFilial("GBH") + GM8->GM8_REGGER)
  HS_A58("GBH", RecNo(), 2)
  RestArea(aArea)
//  Inclui := lM29Inclui
//  Altera := lM29Altera
 Endif 

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_M29Pac ºAutor  ³ Cibele Peria       º Data ³  05/06/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Exibe paciente do agendamento, caso haja.                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_VMatPla(cMatric, cCodPla, lMsgYesNo)  

 Local lRet := .T.
 
 Default lMsgYesNo := .T.

 If !Empty(cMatric) .And. !Empty(cCodPla)
  M->GD4_MATRIC := cMatric // A variavel de memoria eh utilizada na funcao HS_VldMatP
  lRet := HS_VldMatP(cCodPla, lMsgYesNo)
 Endif

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_VldItv ºAutor  ³Daniel Peixoto      º Data ³  06/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o horario esta dentro do intervalo cadastrado   º±±
±±º          ³no Convenio(Periodo de horas retroativas e futuras)         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FS_VldItv(dDatAge, cHorAge)
Local lRet     := .T.
Local aAreaOld := GetArea()
Local cSql     := ""
Local cCodCon  := HS_INIPADR("GD4", 1, M->GM8_REGGER + M->GM8_CODPLA , "GD4_CODCON",, .F. )
Local cQtdHor  := HS_INIPADR("GA9", 1, cCodCon , "GA9_INTAGE",, .F. )
Local aRetCalc := {}
Local dDatIni  := ""
Local cHorIni  := ""
Local dDatFin  := ""
Local cHorFin  := ""

 If !EMPTY(cQtdHor)
  aRetCalc := HS_CalcDat(dDatAge, cHorAge, "-", cQtdHor)
  dDatIni  := aRetCalc[1]
  cHorIni  := aRetCalc[2]
  aRetCalc := HS_CalcDat(dDatAge, cHorAge, "+", cQtdHor)
  dDatFin  := aRetCalc[1]
  cHorFin  := aRetCalc[2]

  cSql := "SELECT COUNT(GM8_CODAGE) QTDAGE "
  cSql += "FROM " + RetSqlName("GM8") + " GM8 "
  cSql += "WHERE GM8.GM8_FILIAL = '" + xFilial("GM8") + "' AND GM8.D_E_L_E_T_ <> '*' "
  cSql += "AND GM8.GM8_REGGER = '" + M->GM8_REGGER + "' "
  cSql += "AND GM8.GM8_CODCON = '" + cCodCon + "' "
  cSql += "AND GM8.GM8_DATAGE||GM8.GM8_HORAGE BETWEEN '" + DTOS(dDatIni) + cHorIni + "' AND '" + DTOS(dDatFin) + cHorFin + "' "

 	cSql := ChangeQuery(cSql)

  DbUseArea(.T., "TOPCONN", TcGenQry(,,cSql), "TMPGM8", .F., .F.)

  DbSelectArea("TMPGM8")

  lRet := TMPGM8->QTDAGE == 0 

  DbCloseArea()

  RestArea(aAreaOld)
 
 EndIf 

Return(lRet)

/****************************************************************************************************************/
Function HS_RelM29(cAlias, nReg, nOpc)  
 GDN->(dbSetOrder(1))
 If GDN->(DbSeek(xFilial("GDN") + cGcsCodLoc))
  HSPAHP44(.F., cGcsCodLoc)
 EndIf 
Return