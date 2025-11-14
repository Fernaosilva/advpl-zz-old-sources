#INCLUDE "plsa500.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "TopConn.ch"
#include "PLSMGER.CH"
#include "PROTHEUS.CH"
#include "DBTREE.CH"
#include "TCBROWSE.CH"
#include "JPEG.CH"


STATIC __lManunt 	:= .F.
STATIC __aFilesLay 	:= {}
STATIC __cCodTab	:= ""
STATIC oBrwPro := nil
STATIC oBrwGlo := nil

#define K_Fase     5
#define K_RetFas   6
#define K_Analise  7
#define K_Cancel   8
#define K_Bloqueio 9
#define K_Desbloq  10
#define K_Ajuste   10
#define K_Estorno  12
#define K_BCOCON  13
#define Fir_Node  '1'
#define Sec_Node  '2'
#define Thi_Node  '3'
#define PLSMONEY "@E 99,999,999,999.99"
#define __aCdCri055 {"026",STR0002} //"Procedimento informado nao existe na tabela padrao."
#define __aCdCri112 {"546",STR0001} //"Valor total da participacao financeira de um mesmo procedimento divergentes entre as guias."
#define __aCdCri113 {"547",STR0002} //"Valor de pagamento, do subitem de um mesmo procedimento para a mesma R.D.A, divergentes entre as guias."
#define __aCdCri114 {"548",STR0003} //"Codigo da R.D.A para pagamento de um mesmo subitem divergentes entre as guias."
#define __aCdCri116 {"550",STR0004} //"Nao foi possivel localizar o nivel de cobranca."
#define __aCdCri117 {"542",STR0005} //"Matriculas dos usuarios divergentes entre as duas guias."
#define __aCdCri119 {"544",STR0006} //"Procedimento nao encontrado na guia clonada."
#define __aCdCri120 {"545",STR0007} //"Codigos de procedimentos divergentes entre as duas guias."
#define __aCdCri121 {"551",STR0008} //"Procedimento nao encontrado na guia estornada."
#define __aCdCri149 {"557",STR0241}  //"Subitem nao localizado na guia clonada."
#define __aCdCri150 {"558",STR0242}  //"Bloqueio de cobranca divergente entre os procedimentos."
#define __aCdCri151 {"559",STR0243}  //"Bloqueio de pagamento divergente entre os procedimentos."
#define __aCdCri159 {"088",STR0075}//"Matricula não existe ou invalida, criado usuário genérico."
#define __aCdCri198 {"09Q",STR0093}//"Habilita checagem DE/PARA TUSS!"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500    ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Movimentação Padrao das Contas Medicas                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500(cAlias,nReg,nOpc,cChavGui)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis LOCAL....                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL bAjustBrw  := {|| oBrw := GetObjBrow(), PLSA500MBr(oBrw,cCodOpe,cNomOpe,cTipoGuia,cDesGuia,;
	cCodLDP,cCodPEG,cDesLDP,cOpeRDA,cCodRDA,cNomRDA,cTipoSer,cDesSer,cAlias,cChavGui) }
LOCAL cCodOpe   := BCL->BCL_CODOPE
LOCAL cNomOpe   := BA0->(Posicione("BA0",1,xFilial("BA0")+cCodOpe,"BA0_NOMINT"))
LOCAL cTipoGuia := BCL->(BCL_TIPGUI)
LOCAL cDesGuia  := BCL->BCL_DESCRI
LOCAL cCodLDP   := BCI->BCI_CODLDP
LOCAL cCodPEG   := BCI->BCI_CODPEG
LOCAL cDesLDP   := BCG->BCG_DESCRI
LOCAL cOpeRDA   := BCI->BCI_OPERDA
LOCAL cCodRDA   := BCI->BCI_CODRDA
LOCAL cNomRDA   := BAU->(Posicione("BAU",1,xFilial("BAU")+cCodRDA,"BAU_NOME"))
LOCAL cTipRDA   := BAU->BAU_TIPPE
LOCAL cTipoSer  := BCI->BCI_TIPSER
LOCAL cDesSer   := Posicione("BCJ",1,xFilial("BCJ")+cCodOpe+cTipoSer,"BCJ_DESCRI")
LOCAL aRetFun   := {}
LOCAL __cTitulo := ""
LOCAL cFiltro   := ""
LOCAL nOrdPeg   := GETNEWPAR("MV_PLORPEG",1)
LOCAL cExistInd
LOCAL lRetNick  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aCores...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PRIVATE aCdCores  := { ;
	{ 'BR_AMARELO' ,STR0237 },; //'Digitacao'
                        { 'BR_CINZA'   ,STR0238   },; //'Conferência'
                        { 'BR_VERDE'   ,STR0239   },; //'Pronta'
                        { 'BR_VERMELHO',STR0240   }}  //'Faturada'

PRIVATE aCores    := { ;
	{ cAlias+'_FASE = "1"',aCdCores[1,1] },;
                        { cAlias+'_FASE = "2"',aCdCores[2,1] },;
                        { cAlias+'_FASE = "3"',aCdCores[3,1] },;
                        { cAlias+'_FASE = "4"',aCdCores[4,1] } }
PRIVATE cCadastro := STR0009      //"Digitacao de Contas Medicas"
PRIVATE aRotina   := MenuDef()
DEFAULT cChavGui  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os dados da tela...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BCS->(DbSetOrder(1))
If ! BCS->(MsSeek(xFilial("BCS")+BCL->(BCL_CODOPE+BCL_TIPGUI)))
   Help("",1,"PLSA500BCS")
   Return
Endif
aRetFun := PLSDADRDA(BCI->BCI_OPERDA,BCI->BCI_CODRDA,"1",dDataBase)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega novas entidades as mensagens de criticas						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PL500CarCr()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cria unidades de medidas novas... se nao existirem
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PLSCriaUnd()
If Len(aRetFun) == 0 .Or. ! aRetFun[1]
   If Len(aRetFun) >= 2
      PLSMOVCRI("3",{},aRetFun[2])
   Else
      Help("",1,"PLSA500RDA")
   Endif
   Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta titulo do cadastro...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__cTitulo := STR0010+" ["+AllTrim(BCL->BCL_DESCRI)+"]    "+STR0011+" [ "+cCodPeg+" ] " //"Digitacao de Contas - Modelo"###"Codigo PEG"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta filtro. Se nIdx == 0 indica que veio da rotina padrao por peg
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cFiltro := RetFiltro(cAlias,"BCI")
cfiltro:=Substr(cFiltro,2,len(cFiltro))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para o usuario customizar o filtro da mbrowse³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLS500FILT")
	cFiltro := ExecBlock("PLS500FILT",.F.,.F., {cFiltro})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta mbrowse padrao...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙI
If cAlias =="BE4"
	SIX->(DbSeek("BE4"))
	While !SIX->(Eof()) .AND. SIX->(INDICE)="BE4"
		cOrdem:=SIX->(ORDEM)
		If Alltrim(SIX->(NICKNAME))="NUMGUIA"
		   lRetNick:=.T.
		   Exit
		Endif
		SIX->(DbsKip())
	Enddo
Endif
If cAlias =="BE4" .And. lRetNick
	BE4->(DBOrderNickname("NUMGUIA"))
	BE4->(DbGoTop())
Else
	DbSelectArea(cAlias)
	DbSetOrder(nOrdPeg)  //esse resultado vem do parametro MV_PLORPEG NÃO PODE CHUMBAR
	Dbgotop()
Endif

//SET FILTER TO &cFiltro
DbSelectArea(cAlias)
MsSeek(xFilial(cAlias)+cChavGui)
mBrowse(06,01,22,75,cAlias,nil,nil,nil,nil,nil,aCores,nil,nil,nil,bAjustBrw,.F.,nil,,cfiltro)
SET KEY VK_F12 TO
DbSelectArea(cAlias)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500MOV ³ Autor ³ Tulio Cesar       ³ Data ³ 07.09.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Movimentacao                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500MOV(cAlias,nReg,nOpc,aNil,lCancePeg)
LOCAL nPosBD6		:= 0
LOCAL nPosPasta		:= 0
LOCAL nCntFor		:= 0
LOCAL nPosBRW		:= 0
LOCAL nOpcA       	:= 0
LOCAL cChaveBD5 := ""
LOCAL nFor        	:= 0
LOCAL nAux        	:= 0
LOCAL nCon        	:= 0
LOCAL nControl    	:= 0
LOCAL nH            := 0
LOCAL nForCpo		:= 0
LOCAL n         	:= 1
LOCAL nOpcEnc		:= 0
LOCAL nPos			:= 0
LOCAL nLinSoma		:= 0
LOCAL nQtdAnt   	:= &(cAlias+"->"+cAlias+"_QTDEVE")
LOCAL nVlrPag     	:= If(nOpc==K_Incluir,0,&(cAlias+"->"+cAlias+"_VLRBPR"))
LOCAL cAliasAux    	:= ""
LOCAL cCC           := ""
LOCAL cMatricUsr    := ""
LOCAL cMacro        := ""
LOCAL cCodProSel  	:= ""
LOCAL cGuiPri		:= ""
LOCAL __cTitulo		:= ""
LOCAL cObjEnc		:= ""
LOCAL cFilAli   	:= ""
LOCAL cSemGuia  	:= ""
LOCAL cFunBOk 		:= If(FindFunction("PL720BOk"),"PL720BOk()","")
LOCAL cCodPro 		:= space(30)
LOCAL cChavePes   	:= &(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_CODLDP")+&(cAlias+"->"+cAlias+"_CODPEG")+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")
LOCAL cFase       	:= &(cAlias+"->"+cAlias+"_FASE")
LOCAL cSituac     	:= &(cAlias+"->"+cAlias+"_SITUAC")
LOCAL cNumGuia    	:= &(cAlias+"->"+cAlias+"_NUMERO")
LOCAL aFiles    	:= Eval( { || BCL->(DbSetOrder(1)), BCL->(MsSeek(xFilial("BCL")+BCI->(BCI_CODOPE+BCI_TIPGUI))), PLSA500Fil(BCL->BCL_CODOPE,BCL->BCL_TIPGUI) } )
LOCAL aFilesGRV 	:= PLSA500Fil(BCL->BCL_CODOPE,BCL->BCL_TIPGUI,"2")
LOCAL cFunINI   	:= BCL->BCL_FUNINI
LOCAL cTipINI   	:= BCL->BCL_TIPINI
LOCAL cFunBOT   	:= BCL->BCL_FUNBTO
LOCAL cTipBOT   	:= BCL->BCL_TIPFBT
LOCAL cFunSAI   	:= BCL->BCL_FUNSAI
LOCAL cTipSAI  	 	:= BCL->BCL_TIPSAI
LOCAL cFunEDT   	:= BCL->BCL_FUNEDT
LOCAL cTipEDT   	:= BCL->BCL_TIPEDT
LOCAL cFunGRV   	:= BCL->BCL_FUNGRV
LOCAL cTipGRV   	:= BCL->BCL_TIPGRV
LOCAL cFunPro   	:= BCL->BCL_FUNPRO
LOCAL cTipPro   	:= BCL->BCL_TIPPRO
LOCAL cPerInc   	:= BCL->BCL_PERINC
LOCAL nQtdFol  	 	:= BCL->BCL_QTDFOL
LOCAL cCodPEG   	:= BCI->BCI_CODPEG
LOCAL cFunAju   	:= BCL->BCL_FUNAJU
LOCAL cTipAju   	:= BCL->BCL_TIPAJU
LOCAL cCdOrIt   	:= IF(BD5->BD5_ORIMOV == '5', '5', BCL->BCL_CDORIT) //5 = digitação offline  
LOCAL cTipoGuia 	:= BCL->BCL_TIPGUI
LOCAL cGuiRel   	:= BCL->BCL_GUIREL
LOCAL cCodOpe   	:= BCL->BCL_CODOPE
LOCAL cCodLDP   	:= BCI->BCI_CODLDP
LOCAL cCodRda   	:= BCI->BCI_CODRDA
LOCAL cOpeRda   	:= BCI->BCI_OPERDA
LOCAL bBotaoVFam  	:= {|| PLSA500FAM(cAlias,nReg,nOpc) }
LOCAL bOK       	:= {|| nOpca := 1,If(PLSA500BOK(aFiles,&("M->"+cAlias+"_CODRDA"),&("M->"+cAlias+"_CID"),nOpc,cCodOpe,cCodLDP,cCodPEG,cFunSai,cTipSAI,cTipoGuia,cGuiRel),oDlg:End(),nOpca:=2),If(nOpca==1,oDlg:End(),.F.) }
LOCAL bCancel   	:= {|| oDlg:End() }
LOCAL aChave      	:= {}
LOCAL aAux        	:= {}
LOCAL aButtons    	:= {}
LOCAL aCposPad      := {}
LOCAL aBotAux       := {}
LOCAL aCampos  	  	:= {}
LOCAL aRetAux	  	:= {}
LOCAL aFolders  	:= {}
LOCAL aPages    	:= {}
LOCAL aTitles   	:= {}
LOCAL aCols     	:= {}
LOCAL aHeader   	:= {}
LOCAL aStrut 		:= {}
LOCAL aCmpLei		:= {}
LOCAL aPar          := {}
LOCAL aRetorno		:= {}
LOCAL lInternado	:= .t.
LOCAL lBotaoIte 	:= .f.
LOCAL lCreate		:= .t.
LOCAL lMemoria 		:= .t.
LOCAL cMatrUsr  	:= &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
LOCAL oDlg			:= nil
LOCAL oFolder      	:= nil
LOCAL aCamposOrd	:= nil
LOCAL aFolder		:= nil
LOCAL oObjAux		:= nil
LOCAL oDlgSayMsg    := nil
LOCAL oFontAutor	:= nil
LOCAL cTpGui		:= ''
LOCAL cMacroGui     := "" 

//Variaveis de posicionamento
LOCAL nPosSeqBX6 := 0
LOCAL nBX6CodPad := 0
LOCAL nBX6CodPro := 0
LOCAL nPosSeqBD6 := 0
LOCAL nBD6CodPad := 0
LOCAL nBD6CodPro := 0

DEFAULT lCancePeg   := .F.

PRIVATE nOpcBot 	:= nOpc
PRIVATE cObjBrw    	:= "oBrwBD6"
PRIVATE aHeaderDF  	:= {}
PRIVATE aColsDF    	:= {}
PRIVATE aVetTrabDF 	:= {}

PRIVATE aHeaderBX6 	:= {}
PRIVATE aColsBX6   	:= {}
PRIVATE aVetTraBX6 	:= {}

PRIVATE aTela 	   	:= {}
PRIVATE oGetB11 	:= nil
PRIVATE oP500S1,oP500S2,oP500S3,oP500S4,oP500S5 //VARIAVEIS QUE PODEM SER USADAS NO SAY VIA PTO DE ENTRADA

STATIC cCodigPeg := ""

DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-009 BOLD

__lManunt := .T.

__cTitulo := STR0010+" ["+AllTrim(BCL->BCL_DESCRI)+"]    "+STR0011+" [ "+cCodPeg+" ] " //"Digitacao de Contas - Modelo"###"Codigo PEG"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for bloqueio ou cancelamento não permite se ja foi cobrada custo ope. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Cancel
    If PLSVERCCBG(&(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+;
                           &(cAlias+"->"+cAlias+"_TIPREG"),&(cAlias+"->"+cAlias+"_ANOPAG"),&(cAlias+"->"+cAlias+"_MESPAG"),&(cAlias+"->"+cAlias+"_SEQPF"))
      If !lCancePeg

	    Help("",1,"PLSA500001")
      Else

      	If cCodigPeg != cCodPEG
	      	MsgAlert("As guias com cobrança de custo Operacional/co-participação geradas não foram canceladas.", STR0285)
	      	cCodigPeg := cCodPEG
      	EndIf
      EndIf

      Return
   Endif

   If &(cAlias+"->"+cAlias+"_FASE") == "4"

      If !lCancePeg

      	 Help("",1,"PLSA500002")
      Else

         If cCodigPeg != cCodPEG
	        MsgAlert("As guias com pagamentos gerados não foram canceladas.", STR0285)
		    cCodigPeg := cCodPEG
	     EndIf
      EndIf

      Return
   Endif
   
   If cAlias == "BE4" .AND. !lCancePeg 
   	  If !EMPTY(BE4->BE4_DATPRO)
   	  	MsgAlert("Esta guia possui data de internação, não será possível efetuar o cancelamento", STR0285)
   	  	
   	  	Return
   	  EndIf
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se para este tipo de guia e permitido incluir registros...      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Incluir .And. cPerInc <> "1"
   Help("",1,"PLSA500NPI")
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o status da PEG												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( BCI->BCI_SITUAC <> "1" ) .and. nOpc <> K_Visualizar
   Help("",1,"PLSA500NDI")
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida calendario pagto...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpc == K_Incluir
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	//³ verifica se e um peg de importacao e nao permite inclusão
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	if !empty(BCI->BCI_ARQUIV)
		Aviso( STR0333, STR0334, { "Ok" }, 2 ) // "Validação do PEG" ## "Não e permitido incluir guia manualmente em um PEG gerado pela importação XML"
		return
   	endif

   	//não permite incluir guia onde o PEG esteja com um dos status abaixo.
   	If BCI->BCI_STTISS == "3"

   		Aviso( STR0333, STR0335, { "Ok" }, 2 ) //"Validação do PEG" ## "Não é permitido incluir guia manualmente em um PEG liberado para pagamento."
   		return
   	ElseIf BCI->BCI_STTISS == "4"

   		Aviso( STR0333, STR0336, { "Ok" }, 2 ) //"Validação do PEG" ## "Não é permitido incluir guia manualmente em um PEG cancelado."
   		return
   	EndIf

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	//³ quando existe este alias o conceito e diferente e nao a necessidade de validar calendario de pagamento
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	if !PLSALIASEXI("BXX") .and. BXX->(FieldPos("BXX_CODPEG")) == 0
	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   	//³ validando calendario
	   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   	aRetAux := PLSXVLDCAL(dDataBase,BCI->BCI_CODOPE,.T.,"","")

	   	if ! aRetAux[1]
	   	   help("",1,"PLSA500CAL")
	   	   return
	   	endif

		&("M->"+cAlias+"_ANOPAG") := aRetAux[4]
		&("M->"+cAlias+"_MESPAG") := aRetAux[5]

	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   	//³ Valida se o ano/mes de pagamento esta diferente do atual...
	   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   	if BCI->(BCI_ANO+BCI_MES) <> aRetAux[4]+aRetAux[5]
			Aviso( STR0012, STR0013, { "Ok" }, 2 ) 	 //"Calendario de Pagamento"###"Você está digitando uma guia que será lançada com o calendario de pagamento diferente do informado na PEG."
		endif
	endIf
else
   	PLSA090USR(	&(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO"),;
              	dDataBase,Time(),cAlias,.F.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,.T.)
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a PEG esta disponivel para edicao...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lCancePeg
	If ! PLSA500EDT(nOpc,cAlias)
   		Return	
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa funcao de validacao da edicao dos dados...                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty(cFunEDT)
   aPar := {nOpc}
   If cTipEDT == "1"
      cMacro := AllTrim(cFunEDT)
      If ! &(cMacro)(aPar,,,)
         Return
      Endif
   Else
      If ! ExecBlock(cFunEDT,.F.,.F.,aPar)
         Return
      Endif
   Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para checagen da guia.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLS500LC")
	lRet := ExecBlock("PLS500LC",.F.,.F., {nOpc,cAlias})
	If ! lRet
		Return
	EndIf
EndIf

aSize := MsAdvSize()
aObjects := {}
AAdd( aObjects, { 100, 100, .t., .t., .f. } )//bd6
AAdd( aObjects, { 100, 35, .t., .t., .f. } )//bd7

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],0 To (aSize[6]+70),aSize[5] of oMainWnd PIXEL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta informacoes para na frente cria os folders...                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 To nQtdFol
    aadd(aFolders,{AllTrim(OemtoAnsi(aFiles[nFor,2])),aFiles[nFor,1]})
    aadd(aTitles,AllTrim(aFiles[nFor,2])+" <"+aFiles[nFor,5]+"> " )
    aadd(aPages,"HEADER "+Trim(Str(nFor,2)))
    nControl++
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria os folder...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder := TFolder():New(033,001,aTitles,aPages,oDlg,,,,.T.,.F.,aSize[ 3 ],aSize[ 4 ],)
oFolder:bChange := {|nFolder| IIf(Type("oDlgSay")=="O",;
                               IIf(oDlgSay:ClassName() == "MSDIALOG",;
                                IIf(nFolder == 2 .And. Type("oSay1")=="O" .And.;
                                						Type("oSay2")=="O" .And.;
														Type("oSay3")=="O" .And.;
                                						Type("oSay4")=="O",(oSay1:Hide(),oSay2:Hide(),oSay3:Hide(),oSay4:Hide()),;
							                                                 (oSay1:Show(),oSay2:Show(),oSay3:Show(),oSay4:Show())),),)}

If     nOpc == K_Cancel
       nOpcEnc := K_Visualizar
ElseIf nOpc == K_Ajuste
       nOpcEnc := K_Alterar
Else
       nOpcEnc := nOpc
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Objetos...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 To Len(aFiles)
    cAliasAux := aFiles[nFor,1]
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Configura keys...                                                        ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If     nFor == 1
           SetKey(Eval( { || ( nPos := Ascan(__aKeys,{|x| x[1] == aFiles[nFor,5] })  )  , __aKeys[nFor,2] } ) ,{|| oFolder:SetOption(1) })
    ElseIf nFor == 2
           SetKey(Eval( { || ( nPos := Ascan(__aKeys,{|x| x[1] == aFiles[nFor,5] })  )  , __aKeys[nFor,2] } ) ,{|| oFolder:SetOption(2) })
    ElseIf nFor == 3
           SetKey(Eval( { || ( nPos := Ascan(__aKeys,{|x| x[1] == aFiles[nFor,5] })  )  , __aKeys[nFor,2] } ) ,{|| oFolder:SetOption(3) })
    ElseIf nFor == 4
           SetKey(Eval( { || ( nPos := Ascan(__aKeys,{|x| x[1] == aFiles[nFor,5] })  )  , __aKeys[nFor,2] } ) ,{|| oFolder:SetOption(4) })
    Endif

    If aFiles[nFor,3] == "2"
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Monta RegToMemory...                                                     ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       RegToMemory(cAliasAux,nOpc==K_Incluir)
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   //³ Majoracao
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   If (cAliasAux)->(FieldPos(cAliasAux+"_TIPMAJ")) > 0
			DbSelectArea("BAU")
			If (Posicione("BAU",1,xFilial("BAU")+M->&(cAliasAux+"_CODRDA"),"BAU->BAU_TIPPRE") <> GetNewPar("MV_PLSTPIN","OPE"))
				M->&(cAliasAux+"_TIPMAJ") := IIF(BAU->BAU_TIPPE == "F","1",IIF(BAU->BAU_TIPPE=="J","2",""))
			Else
				M->&(cAliasAux+"_TIPMAJ") := ""
			EndIf
	   EndIf
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   //³Monta matriz de campos ja ordenados
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   aRetAux    := PLSORDFIE(cAliasAux,aFiles[nFor,4],IF(nOpc<>K_Ajuste,aFiles[nFor,9],aCampos),.F.)
	   aCamposOrd := aRetAux[1]
	   aFolder	  := aRetAux[2]
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Monta Objeto Enchoice...                                                 ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                              //MsmGet():New([cAlias] ,[uPar2],<nOpc> ,[uPar4],[uPar5]    ,[uPar6]   ,[aAcho]       ,[aPos]                                                             ,[aCpos]                                   ,[nModelo]  ,[uPar11]     ,[uPar12]     ,[uPar13]    ,[oWnd]                                 ,[lF3]  ,[lMemoria],[lColumn]  ,[caTela]  ,[lNoFolder]  ,[lProperty]  ,[aField]  ,[aFolder],[lCreate],[lNoMDIStretch]  ,[uPar25] )
       &("oEnc"+cAliasAux) := MsmGet():New(cAliasAux,nReg  ,nOpcEnc,/*aCRA*/,/*cLetras*/,/*cTexto*/,aFiles[nFor,4],{aFiles[nFor,11]+13,aFiles[nFor,12],aSize[ 4 ]-30,aSize[ 3 ]-10},If(nOpc<>K_Ajuste,aFiles[nFor,9],aCampos),/*nModelo*/,/*nColMens*/,/*cMensagem*/, /*cTudoOk*/,oFolder:aDialogs[Val(aFiles[nFor,10])],/*lF3*/,lMemoria  ,/*lColumn*/,/*caTela*/,/*lNoFolder*/,/*lProperty*/,aCamposOrd,aFolder ,lCreate,/*lNoMDIStretch*/,/*cTela*/)
       cObjEnc := ("oEnc"+cAliasAux)
    Else
       aCampos := aClone(aFiles[nFor,4])
       aCmpLei := Iif( Len(aFiles[nFor]) >= 17, aClone(aFiles[nFor,17]),{})

       &("aCols"+cAliasAux)    := {}
       &("aHeader"+cAliasAux)  := {}
       &("aVetTrab"+cAliasAux) := {}

       SX3->(DbSetOrder(2))
       For nAux := 1 To Len(aCampos)
           SX3->(MsSeek(aCampos[nAux]))

           If PLSCHKNIV(.T.)
                  AaDd(&("aHeader"+cAliasAux),{X3TITULO(),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,;
				                                SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,;
				                                SX3->X3_ARQUIVO,SX3->X3_CONTEXT})
           EndIf
       Next

       If nOpc == K_Incluir
          Store COLS Blank cAliasAux TO &("aCols"+cAliasAux) FROM &("aHeader"+cAliasAux)
       Else
          DbSelectArea(cAliasAux)
          DbSetOrder(1)
          cChavePes := xFilial(cAliasAux)+;
                      &(cAlias+"->"+cAlias+"_CODOPE")+;
                      &(cAlias+"->"+cAlias+"_CODLDP")+;
                      &(cAlias+"->"+cAlias+"_CODPEG")+;
                      &(cAlias+"->"+cAlias+"_NUMERO")+;
                      cCdOrIt
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³ Esta variavel deve ser alimentada para saber a RDA da guia, na rotina de |
          //| estorno																   ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          cOldRDA := &(cAlias+"->"+cAlias+"_CODRDA")
          aStrut := DbStruct()

          IF MsSeek(cChavePes)
             cQuery := "SELECT "+cAliasAux+".* "
		     cQuery += " FROM "
		     cQuery += RetSqlName(cAliasAux)+ " " +cAliasAux
		     cQuery += " WHERE "
		     cQuery += cAliasAux+"_FILIAL = '"+xFilial(cAliasAux)+"' AND "
		     cQuery += cAliasAux+"_CODOPE = '"+&(cAlias+"->"+cAlias+"_CODOPE")+"' AND "
		     cQuery += cAliasAux+"_CODLDP = '"+&(cAlias+"->"+cAlias+"_CODLDP")+"' AND "
		     cQuery += cAliasAux+"_CODPEG = '"+&(cAlias+"->"+cAlias+"_CODPEG")+"' AND "
		     cQuery += cAliasAux+"_NUMERO = '"+&(cAlias+"->"+cAlias+"_NUMERO")+"' AND "
		     cQuery += cAliasAux+"_ORIMOV = '"+&(cAlias+"->"+cAlias+"_ORIMOV")+"' AND "
		     cQuery += cAliasAux+".D_E_L_E_T_ = ' ' "
		     cQuery += "ORDER BY "+cAliasAux+"_FILIAL,"+cAliasAux+"_CODOPE,"+cAliasAux+"_CODLDP,"+cAliasAux+"_CODPEG,"+cAliasAux+"_NUMERO,"+cAliasAux+"_ORIMOV,"+cAliasAux+"_SEQUEN"

			 cQuery := ChangeQuery(cQuery)
			 dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QRY"+cAliasAux,.F.,.T.)

			 For nCntFor := 1 To Len(aStrut)
				If ( aStrut[nCntFor,2]<>"C" )
					TcSetField("QRY"+cAliasAux,aStrut[nCntFor,1],aStrut[nCntFor,2],aStrut[nCntFor,3],aStrut[nCntFor,4])
				EndIf
			 Next

			 While !Eof()

				&(cAliasAux+"->(MsGoTo(("+alltrim(str(("QRY"+cAliasAux)->R_E_C_N_O_))+")))")
				Aadd(&("aCols"+cAliasAux),Array(Len(&("aHeader"+cAliasAux))+1))

				For nCntFor := 1 To Len(&("aHeader"+cAliasAux))
					If ( &("aHeader"+cAliasAux)[nCntFor,10] !=  "V" )
						&("aCols"+cAliasAux)[Len(&("aCols"+cAliasAux))][nCntFor] := ("QRY"+cAliasAux)->(FieldGet(FieldPos(&("aHeader"+cAliasAux)[nCntFor,2])))
					Else
						&("aCols"+cAliasAux)[Len(&("aCols"+cAliasAux))][nCntFor] := CriaVar(&("aHeader"+cAliasAux)[nCntFor,2],.T.)
					EndIf
				Next

				&("aCols"+cAliasAux)[Len(&("aCols"+cAliasAux))][Len(&("aHeader"+cAliasAux))+1] := .F.

				Aadd(&("aVetTrab"+cAliasAux), ("QRY"+cAliasAux)->R_E_C_N_O_ )

				dbSelectArea("QRY"+cAliasAux)
				dbSkip()
			 EndDo
			 ("QRY"+cAliasAux)->(dbCloseArea())

          Else
             Store COLS Blank cAliasAux TO &("aCols"+cAliasAux) FROM &("aHeader"+cAliasAux)
          Endif
       Endif
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Se for um botao que esta localizado no item eu nao monto o browse		³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       If Len(aFiles[nFor]) >= 16
       		lBotaoIte := aFiles[nFor][16] == '1' .Or. (Len(aFiles[nFor]) > 17 .And. aFiles[nFor][18] == "01" .And. aFiles[nFor,1] == "B43" .And. FunName() == "PLSA498")
       EndIf

       If !lBotaoIte

       	If aFiles[nFor,12]+aFiles[nFor,11]+aFiles[nFor,13]+aFiles[nFor,14] == 0 //neste caso eu nao tenho que dimensionar o browse

				                               //New(nRow                                 ,nCol           ,nWidth       ,nHeig          ,bLine,oWnd                                  ,bChange ,bLDblClick,bRClick,oFont,cMsg,lUpdate,bWhen,lDesign,bValid,aHeaderBrw            ,aColsBrw            ,lSemafaro,cAlias    ,nOpc   ,cTitulo              ,aExpSem,cFunIni,bAdd,aVetTrab                ,cVldLine,cVldDel    ,bFilter,bAfterEdit       ,aButEsp ,bMultaCols,bAftCancel   ,bBeforeDialog,lOrdColED,   ,       ,   )
       		&("oBrw"+cAliasAux) := TPLSBrw():New(aFiles[nFor,11]+IIf(nFor == 2, 13, 0),aFiles[nFor,12],aSize[ 3 ]-10,aFiles[nFor,13],nil  ,oFolder:aDialogs[Val(aFiles[nFor,10])],nil     ,          ,nil    ,nil  ,nil ,.T.    ,nil  ,.T.    ,nil   ,&("aHeader"+cAliasAux),&("aCols"+cAliasAux),.F.      ,cAliasAux ,nOpcEnc,PLSRetTit(cAliasAux) ,nil    ,nil    ,nil ,&("aVetTrab"+cAliasAux) ,cFunBok ,"VLDDEL()" , nil   ,{||PL500GrFac() },nil     ,nil       ,nil          ,nil          ,.T.      ,.F.,aCmpLei,.T.)

			Else

				nPosPasta := nFor -1
				If nPosPasta >  Len(aPosObj)
					nPosPasta := Val(aFiles[nFor,10])
				EndIf

				                               //New(nRow                    ,nCol                 ,nWidth       ,nHeigth                                     ,bLine ,oWnd                                  ,bChange,bLDblClick,bRClick,oFont,cMsg,lUpdate,bWhen,lDesign,bValid,aHeaderBrw            ,aColsBrw            ,lSemafaro,cAlias   ,nOpc   ,cTitulo             ,aExpSem,cFunIni,bAdd,aVetTrab               ,cVldLine,cVldDel    ,bFilter ,bAfterEdit       ,aButEsp,bMultaCols,bAftCancel,bBeforeDialog,lOrdColED,lConsFold,aFieldRO,   )
       		&("oBrw"+cAliasAux) := TPLSBrw():New(aPosObj[nPosPasta][1]+15,aPosObj[nPosPasta][2],aSize[ 3 ]-10,aPosObj[nPosPasta][3]+IIf(nFor == 3, -25, 0),nil   ,oFolder:aDialogs[Val(aFiles[nFor,10])],nil    ,          ,nil    ,nil  ,nil ,.T.    ,nil  ,.T.    ,nil   ,&("aHeader"+cAliasAux),&("aCols"+cAliasAux),.F.      ,cAliasAux,nOpcEnc,PLSRetTit(cAliasAux),nil    ,nil    ,nil ,&("aVetTrab"+cAliasAux),cFunBok ,"VLDDEL()" ,nil     ,{||PL500GrFac() },nil    ,nil       ,nil       ,nil          ,.T.      ,.F.      ,aCmpLei ,.T.)

       	Endif
       Endif

       If ! Empty(AllTrim(aFiles[nFor,15]))
          ExecBlock(AllTrim(aFiles[nFor,15]),.F.,.F.,{cAliasAux,cTipoGuia,nOpc})
       Endif
    Endif
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrego dados da BX6                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If PLSALIASEXI("BX6")
	cChaveBX6 := &(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_CODLDP")+&(cAlias+"->"+cAlias+"_CODPEG")+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")
	Store Header "BX6" TO aHeaderBX6 For .T.

	BX6->(DbSetOrder(1))

	If nOpc <> K_Incluir .And. BX6->(DbSeek(xFilial("BX6")+cChaveBX6))
		Store COLS "BX6" TO aColsBX6 FROM aHeaderBX6 VETTRAB aVetTraBX6 While xFilial("BX6")+cChaveBX6 == BX6->(BX6_FILIAL + BX6_CODOPE + BX6_CODLDP + BX6_CODPEG + BX6_NUMERO + BX6_ORIMOV)
	Else
		aVetTraBX6 := {}
		aColsBX6   := {}
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa funcao de inicializacao de dados...                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty(cFunINI)
   aPar := {cTipoGuia,cGuiRel,"1",nOpc,oFolder:aDialogs[1]}
   If cTipINI == "1"
      cMacro := AllTrim(cFunINI)
      &(cMacro)(aPar,,,)
   Else
      ExecBlock(cFunINI,.F.,.F.,aPar)
   Endif
Endif

aadd(aButtons,{"GROUP",bBotaoVFam,STR0014+" - <F5>",STR0015}) //"Visualizar dados da familia"###"Familia"
aadd(aButtons,{"S4WB007N",{ || PLSA500UOI(cAlias) },STR0016+" - <F6>",STR0244}) //"Usuarios de Outros Intercâmbios" //"Interc."
aadd(aButtons,{"RELATORIO",{ || PLSA500LMV()  },STR0017,STR0245}) //"Visualiza movimentacao do usuario" //"Movto."
If cTipoGuia <> "01"
	Aadd(aButtons,{ "S4WB011N", { || GdSeek(&(cObjBrw+":oBrowse"),OemtoAnsi("Busca Grid"),&(cObjBrw+":aHeader"),&(cObjBrw+":aCols"),.F.) }, OemtoAnsi("Busca")} ) //"Busca Produto"
Endif

If FindFunction('PLS500GLM') .And. nOpc <> K_Visualizar
	aadd(aButtons,{"SIMULACA",{|| PLS500GLM(nOpc,cObjBrw) },"Glosas Manuais","Glosas Manuais"})
EndIf

If PLSALIASEXI("BYT")
	Store Header "BYT" TO aHeaderDF For .T.
	BYT->( DbSetOrder(1) )
	If nOpc <> K_Incluir
		If BYT->(MsSeeK(xFilial("BYT")+&(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO)")))
			Store COLS "BYT" TO aColsDF FROM aHeaderDF VETTRAB aVetTrabDF ;
			While BYT->(BYT_FILIAL+BYT_CODOPE+BYT_CODLDP+BYT_CODPEG+BYT_NUMERO) == xFilial("BD6")+&(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO)")
		Else
			Store COLS Blank "BYT" TO aColsDF FROM aHeaderDF
		EndIf
	Else
		Store COLS Blank "BYT" TO aColsDF FROM aHeaderDF
	EndIf

EndIf

SetKey(VK_F5,bBotaoVFam)
SetKey(VK_F6,{ || PLSA500UOI(cAlias) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata a possibilidade de incluir botoes na enchoicebar...                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty(cFunBOT)
   If cTipBOT == "1"
      aBotAux := &(AllTrim(cFunBOT)+"({nOpcBot})")
   Else
      aBotAux := ExecBlock(cFunBOT,.F.,.F.,{nOpcBot})
   Endif

   For nFor := 1 To Len(aBotAux)
       aadd(aButtons,aBotAux[nFor])
   Next
Endif

// Criação do ponto de entrada para inclusão de botoes na alteração de guias no proc contas

If  Existblock("P500INCBT")  
	aButtons := aClone(Execblock("P500INCBT",.f.,.f.,{aButtons} ))
EndIf

If nOpc <> K_Incluir

   If VerSis() >= 8
      nLinSoma := 15
      oDlgSayMsg  := oDlg
   Else
      nLinSoma := 0
      oDlgSayMsg  := &(cObjEnc):oBox
   EndIf

   If cAlias <> "BE4"
      lInternado := PLSUSRINTE(cMatrUsr,&(cAlias+"->"+cAlias+"_DATPRO"),&(cAlias+"->"+cAlias+"_HORPRO"),.F.,.T.,cAlias)
   Else
      lInternado := .T.
   Endif

   If valType(oDlg) == "O"
   		oDlg:cCaption := oDlg:cCaption+" ["+STR0020+" - "+If(lInternado,STR0021,STR0022)+"] "
   Endif

   If Type("oBrwBD6") == "O" .And. Len(aColsBD6) > 15
	  @ 005,003 SAY STR0271 SIZE 60,010 PIXEL OF oFolder:aDialogs[2]
	  @ 002,041 MSGET oConPro VAR cCodPro PICTURE "@!" SIZE 055,008 PIXEL OF oFolder:aDialogs[2]

	  oConPro:bChange := {|| nPosBRW := 0 }

	  @ 002,193 BTNBMP oBotao RESOURCE "PMSSETAUP" SIZE 025,025 OF oFolder:aDialogs[2] PIXEL MESSAGE STR0273 ACTION plsConPro(oBrwBD6,cCodPro,'A',@nPosBRW)
	  @ 002,218 BTNBMP oBotao RESOURCE "PMSSETADOWN" SIZE 025,025 OF oFolder:aDialogs[2] PIXEL MESSAGE STR0274 ACTION plsConPro(oBrwBD6,cCodPro,'P',@nPosBRW)
  	  @ 005,120 SAY oSayRes PROMPT STR0272 SIZE 60,010 OF oFolder:aDialogs[2] PIXEL COLOR CLR_HRED FONT oFontAutor
	  oSayRes:Hide()
   EndIf
Endif
// Ponto de Entrada na montagem, na inclusão e na exclusão de registros do Browser da BD6, caso ele exista.
// Pode ser utilizado, por exmplo, para exibição de valores totais digitados na Guia.
If Type("oBrwBD6") == "O"
	If ExistBlock("P500BTOG")
		ExecBlock("P500BTOG",.F.,.F.,{'1',@oDlg})
		bBrwAdd := oBrwBD6:bAfterAdd
		bBrwDel := oBrwBD6:oBrowse:oBrowse:bDelete
		oBrwBD6:bAfterAdd						:= {||If(ValType(bBrwAdd)=="B",Eval(bBrwAdd),),ExecBlock("P500BTOG",.F.,.F.,{'2',@oDlg})}
		oBrwBD6:oBrowse:oBrowse:bDelete		:= {||If(ValType(bBrwDel)=="B",Eval(bBrwDel),),ExecBlock("P500BTOG",.F.,.F.,{'3',@oDlg})}
	Endif
EndIf

//para o cancelamento de todas as guias da PEG
If !lCancePeg
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa o Dialogo...                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,aButtons) })

Else
	nOpcA := 1
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for cancelamento verifica se existe registro na auditoria			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Cancel

	cTpGui := BCI->BCI_TIPGUI

	Do Case
	Case cTpGui $ "01/02/04/06/10"
		B53->(dbSetOrder(3))//B53_FILIAL + B53_CODOPE + B53_CODLDP + B53_CODPEG + B53_NUMERO + B53_ORIMOV
		cChave := BD5->(BD5_FILIAL+BD5_OPEMOV+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)
	Case cTpGui $ "03/05/11"
		B53->(dbSetOrder(3))//B53_FILIAL + B53_CODOPE + B53_CODLDP + B53_CODPEG + B53_NUMERO + B53_ORIMOV
		cChave := BE4->(BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV)
	Case cTpGui $ "07/08/09"
		B53->(dbSetOrder(1))//B53_FILIAL + B53_NUMGUI + B53_ORIMOV
		cChave := B4A->(B4A_FILIAL+B4A_OPEMOV+B4A_ANOAUT+B4A_MESAUT+B4A_NUMAUT+B4A_ORIMOV)
	EndCase

	If B53->(dbSeek(cChave))

		B53->(Reclock("B53",.F.))
		B53->B53_STATUS := '6'
		B53->(MsUnlock())

	EndIf

	B53->(dbCloseArea())

	//////////////////////////////////////////////////////////////////// 
	//cancela as guias de anexos vinculados a guia principal cancelada 
	////////////////////////////////////////////////////////////////////
	If cTpGui $ "01/02/03"
	
		If cTpGui $ "01/02"
			cMacroGui := "xFilial('BD5') + BD5->(BD5_OPEMOV + BD5_ANOAUT + BD5_MESAUT + BD5_NUMAUT)"
		ElseIf cTpGui == "03"
			cMacroGui := "xFilial('BE4') + BE4->(BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT)"
		EndIf
		
		B4A->(dbSetOrder(4))
		B53->(dbSetOrder(1))
		
	 	If B4A->(MsSeek(&(cMacroGui)))
	 		
	 		Begin Transaction
	 		
		 		While !B4A->(EOF()) .AND. (xFilial("B4A") + B4A->B4A_GUIREF) == &(cMacroGui)
		 			
		 			B4A->(Reclock("B4A",.F.))
					B4A->B4A_CANCEL := '1'
					B4A->B4A_STATUS := '3'
					B4A->B4A_STTISS := '6'  //Cancelada
					B4A->(MsUnlock())
		 			
		 			//Cancela na auditoria caso o anexo esteja em análise
		 			If B53->(MsSeek(xFilial("B4A") + B4A->(B4A_OPEMOV + B4A_ANOAUT + B4A_MESAUT + B4A_NUMAUT)))
		 				B53->(Reclock("B53",.F.)) 
						B53->B53_STATUS := '6'
						B53->(MsUnlock())
		 			EndIf
		 			
		 			B4A->(dbSkip())
		 		EndDo
	 		End Transaction
	 	EndIf
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para atualizacoes...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcA == K_OK
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Trata a exclusao não podendo haver modificacoes...                       ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nOpc <> K_Visualizar
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Controle para evitar duplicacao de registros...                          ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If nOpc == K_Incluir
      	 cSemGuia := cCodOpe+cCodLdp+cCodPeg
		 nH       := PLSAbreSem(cSemGuia+".SMF")

         DbSelectArea(cAlias)
	   	 cFilAli  := RetFiltro(cAlias,"BCI")
	     DbClearFilter()

	     cNumGuia := PLSA500NUM(cAlias,cCodOpe,cCodLDP,cCodPEG)

		 DbSelectArea(cAlias)
	     DbSetFilter({||&cFilAli},cFilAli)

      Endif
      cMatricUsr := &("M->"+cAlias+"_USUARI")
      cCC        := PLSUSRCC(cMatricUsr)
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Inicia a transacao...                                                    ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Begin Transaction
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Monta os Objetivos...                                                    ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      For nFor := 1 To Len(aFilesGRV)
          cAliasAux := aFilesGRV[nFor,1]
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      	  //³ Se for um botao eu nao gravo ele neste ponto							   ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          If (Len(aFilesGRV) >= 16 .and. aFilesGRV[nFor][16] == '1') .Or. (Len(aFiles[nFor]) > 17 .And. aFiles[nFor][18] == "01" .And. aFiles[nFor,1] == "B43" .And. FunName() == "PLSA498")
             Loop
          Endif
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      	  //³ Segue processo normal													   ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          If aFilesGRV[nFor,3] == "2" .And. aFilesGRV[nFor,6] == "0"
             //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
             //³ Monta RegToMemory...                                                     ³
             //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
             If     nOpc == K_Incluir .Or. nOpc == K_Alterar
                    &("M->"+cAliasAux+"_CODOPE") := cCodOPE
                    &("M->"+cAliasAux+"_CODLDP") := cCodLDP
                    &("M->"+cAliasAux+"_CODPEG") := cCodPEG
                    &("M->"+cAliasAux+"_NUMERO") := cNumGuia
                    &("M->"+cAliasAux+"_TIPGUI") := cTipoGuia
                    &("M->"+cAliasAux+"_ORIMOV") := cCdOrIt
                    &("M->"+cAliasAux+"_CC")     := cCC
		            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		            //³ Numero da guia principal - Numero da Autorizacao - ligacao entre guias
		            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
                    If (cAliasAux)->(FieldPos(cAliasAux+"_GUIPRI")) > 0
                    	cGuiPri := &("M->"+cAliasAux+"_GUIPRI")
                    EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					//³ Se foi informado o numero da guia principal pega a chave da gui
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					If !Empty(cGuiPri) .And. (cAliasAux)->(FieldPos(cAliasAux+"_NRLBOR")) > 0 .And. (cAliasAux)->(FieldPos(cAliasAux+"_GUIORI")) > 0
						If FunName() == 'PLSA498'
							&("M->"+cAliasAux+"_GUIORI") 	:= PLSCTLIB(cGuiPri,Iif(cAliasAux=='BE4',.T.,.F.))[1]
						Else
							&("M->"+cAliasAux+"_NRLBOR") 	:= cGuiPri
							&("M->"+cAliasAux+"_GUIORI") 	:= PLSCTLIB(cGuiPri,Iif(cAliasAux=='BE4',.T.,.F.))[1]
						EndIf
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					//³ Grava
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
                    PLUPTENC(cAliasAux,nOpc)
             EndIf
          Else
             If     nOpc == K_Incluir .Or. nOpc == K_Alterar
                    aChave := {}
                    aadd(aChave,{cAliasAux+"_CODOPE",cCodOPE})
                    aadd(aChave,{cAliasAux+"_CODLDP",cCodLDP})
                    aadd(aChave,{cAliasAux+"_CODPEG",cCodPEG})
                    aadd(aChave,{cAliasAux+"_TPGRV","1"})
                    aadd(aChave,{cAliasAux+"_CODPLA",IIf(Empty(BA1->BA1_CODPLA),BA3->BA3_CODPLA,BA1->BA1_CODPLA)})
                    aadd(aChave,{cAliasAux+"_ORIMOV",cCdOrIt})
                    aadd(aChave,{cAliasAux+"_CC",cCC})

                    aCposPad := Eval( { || DbSelectArea(cAliasAux), DbStruct() })

                    For nForCpo := 1 To Len(aCposPad)
                        cMacro := (cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10))
                        If Type(cMacro) <> "U" .And. ;
                           AsCan(aChave,{|x| x[1] == cMacro} ) == 0 .And. ;
                           Type(cAliasAux+"_"+Subs(aCposPad[nForCpo,1],5,10)) <> "U"

                           	If FindFunction("PlRtCpoNGrv")
                           		If AllTrim(aCposPad[nForCpo,1]) $ PlRtCpoNGrv(nOpc,cAliasAux)
                           		     Loop
                           		Else
                           			aadd(aChave,{cAliasAux+"_"+Subs(aCposPad[nForCpo,1],5,10),&(cMacro)})
                           		Endif
                           	Else
                           		aadd(aChave,{cAliasAux+"_"+Subs(aCposPad[nForCpo,1],5,10),&(cMacro)})
                           	Endif

                        Endif
                    Next
					&("oBrw"+cAliasAux):RetaCols()//nao retirar este metodo daqui, ele serve para tirar o filtro do objeto, caso ele esteja filtrado - Daher

                	//Gravação do histórico dos procedimentos da BD6 quando alterados na browse da guia.
                	/*
                	If 	nOpc == K_Alterar .and. ;
                		cAliasAux == "BD6" .and. ;
                		BD6->BD6_TIPGUI <> "01" //Grava histórico nesse ponto somente das guias que não forem de "consulta"

                		//Proteção de Alias - Verifico se a tabela B3N existe
						IF (!PLSALIASEX("B3N"))
							msgalert(STR0328) //"Não existe a tabela B3N - Histórico Contábil das Guias. Não será possível armazenar o histórico desta alteração."
						ELSE
							//Executa função que irá verificar se houve alteração em algum dos procedimentos da guia.
							PLSVLDB3N(oBrwBD6,BD6->BD6_CODOPE+BD6->BD6_CODLDP+BD6->BD6_CODPEG+BD6->BD6_NUMERO+BD6->BD6_ORIMOV)
						ENDIF
                	EndIf
                	*/

                    &("oBrw"+cAliasAux):Grava(aChave,.F.)
                    //Importante... qualquer mudanca neste processo deve ser alterado
                    //no PLSA720GRV (FUNGRV) como pontos de entrada e campos default

                    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          		    //³ Se existente, grava campos da tabela BX6 (complemento do evento)         ³
             		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                    If cAliasAux == "BD6" .And. PLSALIASEX("BX6")

                    	nPosSeqBX6 := Ascan(aHeaderBX6,{|x|x[2] == "BX6_SEQUEN"})
                    	nBX6CodPad := Ascan(aHeaderBX6,{|x|x[2] == "BX6_CODPAD"})
                    	nBX6CodPro := Ascan(aHeaderBX6,{|x|x[2] == "BX6_CODPRO"})
                       	nPosSeqBD6 := Ascan(oBrwBD6:aHeader,{|x|x[2] == "BD6_SEQUEN"})
                    	nBD6CodPad := Ascan(oBrwBD6:aHeader,{|x|x[2] == "BD6_CODPAD"})
                    	nBD6CodPro := Ascan(oBrwBD6:aHeader,{|x|x[2] == "BD6_CODPRO"})
                        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          		        //³ Este For e necessario para ajustar o codigo do evento caso o usuario     ³
   		                //³ altere o mesmo depois de incluir o complemento na BX6                    ³
             	    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                    	For nForCpo := 1 to len(aColsBX6)
                    	    If (nPosBD6 := aScan(oBrwBD6:aCols,{|x|x[nPosSeqBD6] == aColsBX6[nForCpo][nPosSeqBX6]}) ) > 0
                            	aColsBX6[nForCpo][nBX6CodPad] := oBrwBD6:aCols[nForCpo][nBD6CodPad]
                            	aColsBX6[nForCpo][nBX6CodPro] := oBrwBD6:aCols[nForCpo][nBD6CodPro]
	                        EndIf
                    	Next

                    	If len(aColsBX6) > 0
	                    	aChave := {}
		                    aadd(aChave,{"BX6_CODOPE",cCodOPE})
		                    aadd(aChave,{"BX6_CODLDP",cCodLDP})
		                    aadd(aChave,{"BX6_CODPEG",cCodPEG})
		                    aadd(aChave,{"BX6_NUMERO",cNumGuia})
		                    aadd(aChave,{"BX6_ORIMOV",cCdOrIt})

	                    	PLUPTCOLS("BX6",aColsBX6,aHeaderBX6,aVetTraBX6,nOpc,aChave,nil)
	                    EndIf
                    EndIf
             Endif
          Endif
      Next
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Executa funcao de gravacao dos dados...                                  ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If ! Empty(cFunGRV)
         aPar := {nOpc,cCodOpe,cCodLDP,cCodPEG,cNumGuia,.F.,cAlias,cTipoGuia,cGuiRel,cCdOrIt,{},{},aColsDF,aHeaderDF}
         If cTipGRV == "1"
            cMacro := AllTrim(cFunGRV)
            &(cMacro)(aPar,,,)
         Else
            ExecBlock(cFunGRV,.F.,.F.,aPar)
         Endif
      Endif
      
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	  //³ Estornar o saldo
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	  If nOpc == K_Cancel	  
		  aRecBE2 := {}
		  cChaveBD5 := cCodOpe + cCodLDP + cCodPEG + cNumGuia 
		  BD5->(dbSetOrder(1))//BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_SITUAC + BD5_FASE + dtos(BD5_DATPRO) + BD5_OPERDA + BD5_CODRDA
			if BD5->(msSeek(xFilial("BD5")+cChaveBD5))					
				If !Empty(BD5->BD5_NRLBOR) .and. BD5->BD5_TIPGUI $ "02"
					
					// Se e uma excluao de autorizacao baseada em uma liberacao refaz saldo							
					BD6->(DbSetORder(1))
					if BD6->(msSeek(xFilial("BD6")+ cChaveBD5))
						while !BD6->(Eof()) .and. xFilial("BD6")+cChaveBD5 == BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)

							// Seleciona todos os registros da execucao que esta sendo deletada
							cSQL := "SELECT BE2_SEQUEN, BE2_CODPAD, BE2_CODPRO, BE2_QTDPRO, BE2_SALDO, R_E_C_N_O_ FROM " + BE2->( RetSQLName("BE2") )
							cSQL += " WHERE BE2_FILIAL = '" + xFilial('BE2')				+"' "
							cSQL += " 	AND BE2_OPEMOV = '" + Subs(BD5->BD5_NRLBOR,1,4)		+"' "
							cSQL += " 	AND BE2_ANOAUT = '" + Subs(BD5->BD5_NRLBOR,5,4)		+"' "
							cSQL += " 	AND BE2_MESAUT = '" + Subs(BD5->BD5_NRLBOR,9,2)		+"' "
							cSQL += " 	AND BE2_NUMAUT = '" + Subs(BD5->BD5_NRLBOR,11,8)	+"' "
							cSQL += " 	AND BE2_CODPAD = '" + BD6->BD6_CODPAD				+"' "
							cSQL += " 	AND BE2_CODPRO = '" + BD6->BD6_CODPRO				+"' "
							cSQL += " 	AND BE2_STATUS = '1' AND BE2_LIBERA = '1' "
							cSQL += " 	AND D_E_L_E_T_ = ' '"
							
							// Cria area de trabalho
							cSQL := ChangeQuery(cSQL)
							dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBE2",.F.,.T.)
							
							// While nos itens da execucao
							While !TrbBE2->( Eof() )
							
								//aqui eu garanto que um mesmo be2 nunca vai ser reprocessado
																				   //aqui eu garanto que se ele ainda tem saldo para abeter
								If aScan(aRecBE2,{|x| x == TrbBE2->R_E_C_N_O_}) <> 0 .and. TrbBE2->BE2_SALDO == 0
									TrbBE2->(DbSkip())
									loop
								Endif

								aadd(aRecBE2,TrbBE2->R_E_C_N_O_)
								
								// Quantidade do procedimento na execucao
								nQtdPro := BD6->BD6_QTDPRO
								cSequen := TrbBE2->BE2_SEQUEN
								PLSATUSS( nil ,.F.,nil,nil,"1",.F.,BD5->BD5_NRLBOR + cSequen,6,nil,nil,1,nQtdPro )
								lEntrou := .T.

								TrbBE2->( DbSkip() )
							EndDo
							TrbBE2->( DbCloseArea() )
							
							// CloseArea
							BD6->(DbSkip())
						Enddo
					Endif
					If PLSSALDO(BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV),BD5->BD5_NRLBOR)
						BEA->(dbSetOrder(1))
						If BEA->(msSeek(xFilial("BEA")+BD5->BD5_NRLBOR))
							PLSATUCS('1')
						Endif
					EndIf
				EndIf
			endIf
		EndIf		
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	  //³ Gravacao de glosa manual
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
 	  If PLSALIASEX("B11") .And. (nOpc == K_Incluir .Or. nOpc == K_Alterar)
			B11->( DbSetOrder(1) )//B11_FILIAL + B11_CODOPE + B11_CODLDP + B11_CODPEG + B11_NUMERO + B11_ORIMOV + B11_SEQUEN + B11_CODGLO + B11_CODTPA
			While B11->( MSSeek(xFilial("B11")+cCodOPE+cCodLDP+cCodPEG+Space(TamSX3("B11_NUMERO")[1]) ) )
				B11->(RecLock("B11",.F.))
					B11->B11_NUMERO := cNumGuia
					B11->B11_ORIMOV := cCdOrIt
				B11->(MsUnLock())
			B11->(DbSkip())
			EndDo
 	  EndIf
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Finaliza Transacao...                                                    ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      End Transaction

	  If ExistBlock("PLS500GR")
	      ExecBlock("PLS500GR",.F.,.F.,{cTipoGuia,nOpc})
	      //cTipoGuia 01 ou 02 ou 03
	      //nOpc K_Incluir ou K_Alterar ou K_Cancel
	      //        3             4          8
	  Endif

   Endif
   __cTitulo := STR0010+" ["+AllTrim(BCL->BCL_DESCRI)+"]        "+"Codigo PEG"+" [ "+cCodPeg+" ] " //"Digitacao de Contas - Modelo"
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Controle para evitar duplicacao de registros...                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nOpc == K_Incluir
   		PLSFechaSem(nH,cSemGuia+".SMF")
   Endif
Else
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
  //³ Gravacao de glosa manual
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
 If PLSALIASEX("B11")
		B11->( dbSetOrder(1) )//B11_FILIAL + B11_CODOPE + B11_CODLDP + B11_CODPEG + B11_NUMERO + B11_ORIMOV + B11_SEQUEN + B11_CODGLO + B11_CODTPA
		If B11->( MSSeek(xFilial("B11")+cCodOPE+cCodLDP+cCodPEG+Space(TamSX3("B11_NUMERO")[1]) ) )
			While !B11->(Eof()) .And. B11->(B11_FILIAL+B11_CODOPE+B11_CODLDP+B11_CODPEG+B11_NUMERO) == xFilial("B11")+cCodOPE+cCodLDP+cCodPEG+Space(TamSX3("B11_NUMERO")[1])
				B11->(RecLock("B11",.F.))
					B11->(DbDelete())
				B11->(MsUnLock())
			B11->(DbSkip())
			EndDo
 		EndIf
 EndIf

Endif

SET KEY VK_F8 TO
SET KEY VK_F9 TO
SET KEY VK_F10 TO
SET KEY VK_F11 TO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(nOpca)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ plsConPro  ³ Autor ³ Alexander         ³ Data ³ 05.03.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta procedimentos na browse itens				   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function plsConPro(oObj,cCodPro,cTipo,nPosBRW)
LOCAL nPos		:= 0
LOCAL nPosAux   := 0
DEFAULT cTipo	:= 'P' //P-Proximo,A-Anterior
DEFAULT nPosBRW	:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Esconde o result														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayRes:Hide()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se vai para o proximo ou anterior								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Upper(cTipo) == 'P'
	nPosAux := Ascan(oObj:aCols,{|x| AllTrim( x[PLRETPOS("BD6_CODPRO",oObj:aHeader)] ) == AllTrim(cCodPro) },nPosBRW+1 )
	If nPosAux>0
	   nPosBRW := nPosAux
	EndIf
Else
   While ( nPos := Ascan(oObj:aCols,{|x| AllTrim( x[PLRETPOS("BD6_CODPRO",oObj:aHeader)] ) == AllTrim(cCodPro) },nPos+1 ) ) > 0 .And. nPos<=(nPosBRW-1)
		nPosAux := nPos
   EndDo
   nPosBRW := nPosAux
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no item														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPosBRW>0
    oObj:Refresh()
    oObj:SetPos(nPosBRW)
	Eval(oObj:BCHANGE)
Else
	oSayRes:Show()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( nPosBRW )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500BOK ³ Autor ³ Tulio Cesar       ³ Data ³ 07.09.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a digitacao de todos os campos                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PLSA500MOV()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Padrao do mBrowse                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSA500BOK(aFiles,cCodRDA,cCid,nOpc,cCodOpe,cCodLDP,cCodPEG,cFunSai,cTipSai,cTipoGuia,cGuiRel)
LOCAL nFor
LOCAL nL         := 1
LOCAL lRet       := .T.
LOCAL lUnimeds   := If(AllTrim(GETNEWPAR("MV_PLSUNI","1"))=="1",.T.,.F.)
LOCAL cMacro
LOCAL aPar
LOCAL aColAux 	 := {}
LOCAL aColRea 	 := {}
LOCAL cAlias	 := ""
LOCAL oPai
LOCAL nFieldPos  := 0
LOCAL nFieldBD7  := 0
LOCAL nLinha     := 0
LOCAL nI 		 := 1
LOCAL dDatPro 	 := ctod("")
LOCAL cHorPro 	 := ""
LOCAL dVigAte 	 := ctod("")
LOCAL cHorAte 	 := ""
LOCAL lTrtDtAl   := .F.
LOCAL nFieldDat  := 0
LOCAL nFieldHor	 := 0
LOCAL nFieldPro  := 0
LOCAL nFieldSeq	 := 0
LOCAL dVigDe 	 := ctod("")
LOCAL cHorDe 	 := ""
LOCAL aColsCab	 := {}
Local aColsPE	 := {{},{},{},{}}
Local aHeadPE	 := {{},{},{},{}}
Local nBrw		 := 0
Local cVssTISS   := GetNewPar("MV_TISSVER","2.02.03")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada apos clicar no botao ok...                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLS500OK")
	For nBrw := 1 To Len(aFiles)
		If Type("oBrw"+aFiles[nBrw,1]) == "O"
			If aFiles[nBrw,1] == "BD5"
				aColsPE[1]:= oBrwBD5:aCols
				aHeadPE[1]:= oBrwBD5:aHeader
			ElseIf aFiles[nBrw,1] == "BD6"
				aColsPE[2]:= oBrwBD6:aCols
				aHeadPE[2]:= oBrwBD6:aHeader
			ElseIf aFiles[nBrw,1] == "BD7"
				aColsPE[3]:= oBrwBD7:aCols
				aHeadPE[3]:= oBrwBD7:aHeader
			ElseIf aFiles[nBrw,1] == "BE4"
				aColsPE[4]:= oBrwBE4:aCols
				aHeadPE[4]:= oBrwBE4:aHeader
			EndIf
		EndIf
	Next nBrw

   If ! ExecBlock("PLS500OK",.F.,.F.,{cTipoGuia,nOpc,aHeadPE,aColsPE})
      Return(.F.)
   Endif

Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata cid obrigatorio de acordo com parametrizacao...                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! PLSVLDCID(cCodRDA,cCid)
   Return(.F.)
Endif

If len(aFiles[1]) > 1
    cAlias := aFiles[1][1]
	If  type("M->"+cAlias+"_DATPRO") <> 'U' .and. type("M->"+cAlias+"_HORPRO") <> 'U' .and.;
   		type("M->"+cAlias+"_DTALTA") <> 'U' .and. type("M->"+cAlias+"_HRALTA") <> 'U'

	     dVigDe   := &("M->"+cAlias+"_DATPRO")
	     cHorDe   := &("M->"+cAlias+"_HORPRO")
	     dVigAte  := &("M->"+cAlias+"_DTALTA")
	     cHorAte  := &("M->"+cAlias+"_HRALTA")
		 If !Empty(dVigDe) .and. !Empty(dVigAte)
		 	lTrtDtAl := .T.
		 Endif
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa campos obrigatorios...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. ( nOpc == K_Incluir .Or. nOpc == K_Alterar )
   For nFor := 1 To Len(aFiles)
   	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Se for um botao de um item, eu nao faco a checagem neste ponto			³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       If (Len(aFiles[nFor]) >= 16 .and. aFiles[nFor][16] == '1') .Or. (Len(aFiles[nFor]) > 17 .And. aFiles[nFor][18] == "01" .And. aFiles[nFor,1] == "B43" .And. FunName() == "PLSA498")
       		Loop
       Endif
       If aFiles[nFor,3] == "2" .And. aFiles[nFor,8] == "1"
          lRet := Obrigatorio(&("oEnc"+aFiles[nFor,1]):aGets,&("oEnc"+aFiles[nFor,1]):aTela)

          If ! lRet
             Exit
          Endif
       ElseIf aFiles[nFor,8] == "1"
       	  nL := 1
       	  oPai   := &("oBrw"+aFiles[nFor,1]):oPai
       	  If valtype(oPai) <> 'U' .and. nFor <> 1
       	  	  //se o aCols esta filtrado
       	      If Len(&("oBrw"+aFiles[nFor,1]):aColsNofil) > 0
		          aColRea := aClone(&("oBrw"+aFiles[nFor,1]):aColsNoFil)
		          aColAux := aClone(&("oBrw"+aFiles[nFor,1]):aCols)
		          //se faz necessario pois em algumas situacoes quando se deleta o acols que esta filtrado o acolnofil nao eh deletado
		          For nI := 1 to Len(&("oBrw"+aFiles[nFor,1]):aItColDel)
					   aDel(aColRea,&("oBrw"+aFiles[nFor,1]):aItColDel[nI]-nI+1)
				  Next
				  aSize(aColRea,Len(aColRea)-Len(&("oBrw"+aFiles[nFor,1]):aItColDel))
				  For nI := 1 to Len(aColAux)
					   aadd(aColRea,aClone(aColAux[nI]))
				  Next
		      Else
		          aColRea := aClone(&("oBrw"+aFiles[nFor,1]):aCols)
		      Endif
		      While lRet .and. nL <= Len(aColRea)
		      		//se o registro nao esta deletado
		      		If !aColRea[nL][len(aColRea[nL])]
		        		//bd7 vai sempre entrar aqui
		          		nFieldPos  := GdFieldPos(aFiles[nFor-1,1]+"_SEQUEN",oPai:aHeader)
			          	nFieldBD7  := GdFieldPos(aFiles[nFor,1]+"_SEQUEN",&("oBrw"+aFiles[nFor,1]):aHeader)
			          	If nFieldPos > 0 .and. nFieldBD7 > 0
				          	nLinha     := aScan( oPai:aCols,{|x| x[nFieldPos] == aColRea[nL][nFieldBD7] })
				          	If nLinha > 0 .and. !oPai:IsDeleted(nLinha)
				          		lRet :=  &("oBrw"+aFiles[nFor,1]):LinhaOK(.T.,nL,aColRea)
				          	Endif
						Else
							lRet := &("oBrw"+aFiles[nFor,1]):LinhaOK(.T.,nL,aColRea)
						Endif
					Endif
					nL++
			  Enddo
          Else
          	//o bd6 sempre entra aqui
			lRet     := &("oBrw"+aFiles[nFor,1]):TudoOK(.T.)
          	aColsCab := &("oBrw"+aFiles[nFor,1]):aCols
          	If lRet .and. lTrtDtAl
		         nFieldDat  := GdFieldPos(aFiles[nFor,1]+"_DATPRO",&("oBrw"+aFiles[nFor,1]):aHeader)
		         nFieldHor  := GdFieldPos(aFiles[nFor,1]+"_HORPRO",&("oBrw"+aFiles[nFor,1]):aHeader)
		         nFieldPro  := GdFieldPos(aFiles[nFor,1]+"_CODPRO",&("oBrw"+aFiles[nFor,1]):aHeader)
		         nFieldSeq  := GdFieldPos(aFiles[nFor,1]+"_SEQUEN",&("oBrw"+aFiles[nFor,1]):aHeader)
		         cProcedim  := CHR(13)+CHR(10)

		         If nFieldDat > 0 .and. nFieldHor > 0
		         	For nL:=1 to len(aColsCab)
		         		If !(aColsCab[nL][len(aColsCab[nL])])  //se a linha nao esta deletada
		         			dDatPro := aColsCab[nL][nFieldDat]
		         			cHorPro := aColsCab[nL][nFieldHor]

		         			If  !Empty(dDatPro) .and. !Empty(cHorPro) .and.;
		         				!(((dtos(dDatPro) + cHorPro) >= (dtos(dVigDe) + cHorDe)) .or. ;
          						((dtos(dDatPro) + cHorPro) <= (dtos(dVigAte) + cHorAte)))

        						cProcedim  += "["+aColsCab[nL][nFieldSeq]+"] "+aColsCab[nL][nFieldPro]+CHR(13)+CHR(10)
        						lRet := .F.
		         			Elseif  !Empty(dDatPro) .and.;
		         					!(((dtos(dDatPro) ) >= (dtos(dVigDe))) .and. ;
          							((dtos(dDatPro) ) <= (dtos(dVigAte))))

        							cProcedim  += "["+aColsCab[nL][nFieldSeq]+"] "+aColsCab[nL][nFieldPro]+CHR(13)+CHR(10)
        							lRet := .F.
		         			Endif

		         		Endif
		         	Next
		         	If !lRet
		         	    Aviso(STR0275,STR0276+cProcedim,{"OK"})
		         	Endif
		         Endif
		 	Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Delete b11
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If Len(aColsCab)>0 .And. aFiles[nFor,1] == 'BD6' .And. PLSALIASEX("B11")

				For nL:=1 to len(aColsCab)
					If (aColsCab[nL][Len(aColsCab[nL])])  //Se a linha estiver deletada
						nFieldSeq := GdFieldPos(aFiles[nFor,1]+"_SEQUEN",&("oBrw"+aFiles[nFor,1]):aHeader)
						If (nFieldSeq > 0 .AND. nFieldSeq <= Len(aColsCab[nL]))
							PlsDelB11( aColsCab[nL,nFieldSeq] )
						EndIf
				   	EndIf
				Next
			EndIf

          Endif

          If ! lRet
             Exit
          Endif
       Endif
   Next
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacao de majoracao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Incluir .And. GetNewPar("MV_PLSMAJ",.F.) .And. &(cAlias)->(FieldPos(cAlias+"_TIPMAJ")) > 0
	DbSelectArea("BAU")
	If (Posicione("BAU",1,xFilial("BAU")+&("M->"+cAlias+"_CODRDA"),"BAU->BAU_TIPPRE") == GetNewPar("MV_PLSTPIN","OPE")) .And. Empty(&("M->"+cAlias+"_TIPMAJ"))
		Help( ,, 'HELP',,"Para RDA de convenio de reciprocidade o Tipo de Majoração é obrigatório!!", 1, 0)
		Return(.F.)
	EndIf
EndIf

If ! lRet
   Return(.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a guia podera ser atualizada na base de dados...             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! PLSA500ANA(nOpc,cCodOpe,cCodLDP,cCodPEG)
   Return(.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preenchimento do indicacao clinica										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUnimeds .and. len(aFiles[1]) > 1
   cAlias := aFiles[1,1]
   If type("M->"+cAlias+"_INDCLI") <> 'U' .and. type("M->"+cAlias+"_INDCL2") <> 'U' .and. type("M->"+cAlias+"_TIPATE") <> 'U'
      If Empty( &("M->"+cAlias+"_INDCLI")+&("M->"+cAlias+"_INDCL2") ) .And. ( &("M->"+cAlias+"_TIPATE") $ "02,03,08,09,10" )
         Help("",1,"PLSA500IND")
      	 Return(.F.)
      Endif
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata Tipo de Saida obrigatorio de acordo com Layout da  Guia Tiss      ³
//³ Onde as Guias de Consultas/Sadt é obrigatorio a Informação      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF  cTipoGuia = "01"
	cQuery := "SELECT * FROM " + RetSqlName("BR8") + " "
	cQuery += "WHERE BR8_FILIAL = '" + xFilial("BR8") + "' AND BR8_CODPAD = '" + &("M->"+cAlias+"_CODPAD") + "' AND BR8_CODPSA = '" + &("M->"+cAlias+"_CODPRO") + "' AND D_E_L_E_T_ <> '*' "
Else
	cQuery := "SELECT * FROM " + RetSqlName("BR8") + " "
	cQuery += "WHERE BR8_FILIAL = '" + xFilial("BR8") + "' AND BR8_CODPAD = '" + oBrwBD6:aCols[1,GdFieldPos("BD6_CODPAD",oBrwBD6:AHEADER)]   + "' AND BR8_CODPSA = '" + oBrwBD6:aCols[1,GdFieldPos("BD6_CODPRO",oBrwBD6:AHEADER)]  + "' AND BR8_CODPSA = '" + oBrwBD6:aCols[1,GdFieldPos("BD6_CODPRO",oBrwBD6:AHEADER)] + "' AND D_E_L_E_T_ <> '*' "
Endif

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry( , , cQuery), "MOVIM", .F., .T.)
dbSelectArea("MOVIM")

If cAlias == "BD5"
	PLSVLEBSBD5()
EndIf

dbCloseArea()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa funcao de inicializacao de dados...                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty(cFunSAI)
   aPar := {cTipoGuia,cGuiRel,aFiles,nOpc}
   If cTipSAI == "1"
      cMacro := AllTrim(cFunSAI)
      lRet := &(cMacro)(aPar,,,)
   Else
      lRet := ExecBlock(cFunSAI,.F.,.F.,aPar)
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA500MBR ³ Autor ³ Tulio Cesar         ³ Data ³ 08.01.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Monta informacoes acima do mBrowse...                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500MBr(oBrw,cCodOpe,cNomope,cTipoGuia,cDesGuia,cCodLDP,;
					cCodPEG,cDesLDP,cOpeRDA,cCodRDA,cNomRDA,cTipSer,;
					cDesSer,cAlias,cChavGui)
LOCAL oSay
DEFAULT cChavGui := ""
DEFAULT cAlias 	 := ""
/*/
If FindFunction("PlsGetVersao")
   If PlsGetVersao() >= 8  // Verificar como vai ficar na 811 para visualizar a legenda no mBrowse
      	If !Empty(cChavGui)
			&(cAlias+"->(MsSeek(xFilial('"+cAlias+"')+'"+cChavGui+"'))")
  			obrw:nat:= 	&(cAlias+"->(Recno())")
  			oBrw:Refresh()
	  	Endif
        Return
   EndIf
EndIf
/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posociona na Guia                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cChavGui)
	&(cAlias+"->(MsSeek(xFilial('"+cAlias+"')+'"+cChavGui+"'))")
	obrw:nat:= 	&(cAlias+"->(Recno())")
  	oBrw:Refresh()
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA500NUM ³ Autor ³ Tulio Cesar         ³ Data ³ 08.01.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Busca o numero da proxima movimentacao contas medicas      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500NUM(cAlias,cCodOpe,cCodLDP,cCodPEG)
LOCAL cRet    	:= ""
LOCAL aRet
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ P.E. para controlar o numero da proxima movimentacao do contas medicas   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLS500NM")
   nRet := ExecBlock("PLS500NM",.F.,.F.,{cAlias,cCodOpe,cCodLDP,cCodPEG})
   Return(nRet)
Endif

aRet:= PLSPRNB0Y(cAlias,cCodOpe,cCodLDP,cCodPEG)

cRet := aRet[1]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA500VLD ³ Autor ³ Tulio Cesar         ³ Data ³ 08.01.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Validacao generica dos campos...                           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500VLD()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cCampo    := Subs(Readvar(),4,10)
LOCAL lRet      := .T.
LOCAL cTipoGuia := BCL->BCL_TIPGUI
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa execblock para validacoes genericas...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLS500VL")
   lRet := ExecBlock("PLS500VL",.F.,.F.,{cCampo,cTipoGuia})
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA500ANA ³ Autor ³ Tulio Cesar         ³ Data ³ 08.01.02 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Analisa se PEG se encontra disponivel para digitacao...    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500ANA(nOpc,cCodOpe,cCodLDP,cCodPEG)
LOCAL lAtuBCI := .F.
LOCAL lRet    := .F.

If cCodOpe+cCodLDP+cCodPEG <> BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)
   BCI->(DbSetOrder(1))
   If ! BCI->(MsSeek(xFilial("BCI")+cCodOpe+cCodLDP+cCodPEG))
      CONOUT(STR0030+cCodOpe+cCodLDP+cCodPEG+" <PLSA500ANA>") //"verifique no arquivo BCI a chave não encontrada "
   Else
      lAtuBCI := .T.
   Endif
Else
   lAtuBCI := .T.
Endif

If lAtuBCI
   If BCI->BCI_SITUAC $ "2,3"
      Help("",1,"PLSA500PND")
   Else
      lRet := .T.
   Endif
Endif

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500STA ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Bloqueio e desbloqueia de uma guia                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500STA(cFase,cCodOpe,cCodLDP,cCodPEG,cNumero,cOriMov,aFiles,cFunGRV,nOpc,cTipGRV,cAliasBCL,cMotBlo)
LOCAL lRet       := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFAULT cMotBlo := ""

Begin Transaction

If ! Empty(cFunGRV) .and. lRet
   If cTipGRV == "1"
      aPar   := {	nOpc,;				//1
      				cCodOpe,;        	//2
      				cCodLDP,;        	//3
      				cCodPEG,;        	//4
      				cNumero,;        	//5
      				.F.,;            	//6
      				cAliasBCL,;      	//7
      				BCL->BCL_TIPGUI,;	//8
      				BCL->BCL_GUIREL,;	//9
      				cOriMov,;        	//10
      				{},;        		//11
      				{},;        		//12
      				{},;        		//13
      				{},;       			//14
      				{},;        		//15
      				{},;        		//16
      				'',;        		//17
      				'',;        		//18
      				cMotBlo }       	//19

      cMacro := AllTrim(cFunGRV)
      &(cMacro)(aPar,,,)
   Else
      ExecBlock(cFunGRV,.F.,.F.,{nOpc})
   Endif
Endif

End Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500BLO ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Bloqueia ou desbloqueia uma guia...                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500BLO(cAlias,nReg,nOpc)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL lRet
LOCAL cSQL
LOCAL oDlg
Local cTitBtn
Local cDesBlo
Local lMsgPerg
LOCAL nOpca   := 0
LOCAL cCpoSta := &(cAlias+"->"+cAlias+"_FASE")
LOCAL cCpoSit := &(cAlias+"->"+cAlias+"_SITUAC")
LOCAL cCodLDP := &(cAlias+"->"+cAlias+"_CODLDP")
LOCAL cCodPEG := &(cAlias+"->"+cAlias+"_CODPEG")
LOCAL cCodOpe := &(cAlias+"->"+cAlias+"_CODOPE")
LOCAL cNumGuia:= &(cAlias+"->"+cAlias+"_NUMERO")
LOCAL cOriMov := &(cAlias+"->"+cAlias+"_ORIMOV")
LOCAL bOK     := {|| nOpca := 1,If(nOpca==1,oDlg:End(),.F.) }
LOCAL cFunGrv := BCL->BCL_FUNGRV
LOCAL cTipGrv := BCL->BCL_TIPGRV
LOCAL aFiles  := Eval( { || PLSA500Fil(BCL->BCL_CODOPE,BCL->BCL_TIPGUI) } )
Local aRet    := {}
Local cMotBlo := ""
Local nLin	  := 30
Local lAllBlo := .F.
Local lProAud	:= .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Ponto de Entrada para permitir que o sistema desbloqueie
//³guias provenientes da liberação.
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Local lBlLiber	:= IIf( ExistBlock("PL500LIB"), Execblock("PL500LIB",.F.,.F.), .F. )

DEFAULT lMsgPerg := .T.

If !lBlLiber
	If cCpoSit == '3' .And. &(cAlias+"->(FieldPos('"+cAlias+"_LIBERA'))") > 0 .And. &(cAlias+"->"+cAlias+"_LIBERA") == "1"
	   Aviso(STR0234,STR0267,{"Ok"},2)
	   Return
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se trava desbloqueio de guia negada via PTU Online				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMatricUsu := &(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
BA1->(DbSetorder(2))
If BA1->( dbSeek(xFilial("BA1")+cMatricUsu) ) .And. GetNewPar("MV_PTUDESG","1") == "0"
	aDadUsr := PLSDADUSR(cMatricUsu,"1", .F., dDataBase)

	If cAlias == "BD5"
		BEA->(DbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV

		If BEA->(DbSeek(xFilial("BEA")+BD5->(BD5_OPEMOV+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV))) .And. cCpoSit == "3" .And. ;
		   aDadUsr[45] <> PlsIntPad() .And. BEA->BEA_OPESOL == PlsIntPad() //.And. !Empty(BEA->BEA_NRTROL) .And. BEA->BEA_COMUNI == "1"

		    BD6->(DbSetorder(1))//BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO

		   	If BD6->(DbSeek(xFilial("BD6")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)))
		    	lAllBlo := .T.
		    	While xFilial("BD5")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV) == xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) .And. !BD6->(Eof()) .And. lAllBlo
		        	If BD6->BD6_STATUS == "1"
		        		lAllBlo := .F.
		        	EndIf
		        	BD6->(DbSkip())
		        EndDo
		    EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se todos itens negados nega desbloqueio                     			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAllBlo
		Aviso(STR0234,STR0301,{STR0292},2) //"Atencao"###"Não é possível desbloquear guia negada via solicitação PTU Online."###"Ok"
		Return
	EndIf
EndIf

//Checa se existe algum procedimento em auditoria.
If cAlias == "BD5"
	BEA->(DbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
	If BEA->(DbSeek(xFilial("BEA")+BD5->(BD5_OPEMOV+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV))) .And. cCpoSit == "3"
	    BE2->(DbSetorder(1))//BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_SEQUEN
	   	If BE2->(DbSeek(xFilial("BE2")+BEA->(BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT)))
	    	lProAud := .F.
			While xFilial("BEA")+BEA->(BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT) == xFilial("BE2")+BE2->(BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT) .And. !BE2->(Eof()) .And. !lProAud
	        	If BE2->BE2_STATUS == "0"
					BE2->(DbSetorder(2))//BEG_FILIAL + BEG_OPEMOV + BEG_ANOAUT + BEG_MESAUT + BEG_NUMAUT + BEG_SEQUEN + BEG_CODGLO
					If BEG->(DbSeek(xFilial("BEG")+BE2->(BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_SEQUEN) + "025"))
						lProAud := .T.
					EndIf
	        	EndIf
	        	BE2->(DbSkip())
			EndDo
	    EndIf
	EndIf
EndIf

If lProAud
	Aviso(STR0234,STR0327,{STR0292},2)//"Atencao"###""Não foi possivel desbloquear a guia, existe um ou mais procedimentos em análise da Auditoria.""###"Ok"
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa se existe o campo e muda a tela									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If &(cAlias+"->(FieldPos('"+cAlias+"_MOTBLO'))") == 0
   lMsgPerg := .F.
   nLin		:= 15
EndIf


If PLSVERCCBG(&(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+;
                           &(cAlias+"->"+cAlias+"_TIPREG"),&(cAlias+"->"+cAlias+"_ANOPAG"),&(cAlias+"->"+cAlias+"_MESPAG"),&(cAlias+"->"+cAlias+"_SEQPF"))
   Help("",1,"PLSA500001")
   Return
Endif
__lManunt := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa PEG faturado...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCpoSta == "4"
   Help("",1,"PLSA500FEC")
   Return
Endif

If nOpc == K_Desbloq
	aRet := PLSXVLDCAL(dDataBase,PLSINTPAD(),.T.,"","")
	If aRet[4] == ''
	  Help("",1,"PLSA500STA")
	  Return
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre dialog para seleciona opcao desejada...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE STR0248 FROM 008.2,010.3 TO 014,045 OF GetWndDefault() //"(Des)Bloqueio"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra botao deacordo com a situacao									 ³
	//³ Alexander 30/05/2005													 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCpoSit <> '3'
	   cTitBtn := 'Bloquear'
	Else
	   cTitBtn := 'Desbloquear'
	Endif

	If lMsgPerg
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Motivo do bloqueio														 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cMotBlo := &(cAlias+"->"+cAlias+"_MOTBLO")
		@ 05,10 Say  STR0031  PIXEL OF oDlg		 //"Motivo do Bloqueio"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Checa tipo de bloqueio													 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cCpoSit <> '3'
		   cMotBlo := Space(03)
		   @ 15,10 MsGet cMotBlo Picture "999999"  SIZE 20,08  PIXEL of oDlg F3 "BW" HASBUTTON Valid ValidaTabelaBW(cMotBlo,@cDesBlo)
		Else
		   cDesBlo := Posicione("SX5",1,xFilial("SX5")+"BW"+cMotBlo,"X5_DESCRI")
		   @ 15,10 MsGet cMotBlo Picture "999999"  SIZE 20,08  PIXEL of oDlg When .F.
		Endif
		@ 15,46 MsGet cDesBlo Picture "@!" SIZE 80,08.5  PIXEL of oDlg When .F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Botao																 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TButton():New(nLin,40, cTitBtn  ,,{ || nOpc := K_Desbloq , oDlg:End(), Eval(bOK) } , 052, 010 ,,,,.T.)

ACTIVATE MSDIALOG oDlg CENTERED

If nOpca <> K_OK
   Return
Endif
nOpca := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa bloqueio...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nOpc == K_Desbloq ) .And. ( cCpoSit == "1" )
           If !PLSA500STA("3",cCodOpe,cCodLDP,cCodPEG,cNumGuia,cOriMov,aFiles,cFunGRV,K_Bloqueio,cTipGrv,BCL->BCL_ALIAS,cMotBlo)
              Help("",1,"PLSA500STA")
           Endif
ElseIf  ( nOpc == K_Desbloq ) .And. ( cCpoSit == "3" )
           If !PLSA500STA("1",cCodOpe,cCodLDP,cCodPEG,cNumGuia,cOriMov,aFiles,cFunGRV,K_Desbloq,cTipGRV,BCL->BCL_ALIAS,"")
              Help("",1,"PLSA500STA")
           Endif
ElseIf  ( nOpc == K_Desbloq ) .And. ( cCpoSit == "2" )
        Help("",1,"PLSA500BLO")
Endif

if ExistBlock("PLS500BLO")
	Execblock("PLS500BLO",.F.,.F.,{cCodOpe,cCodLDP,cCodPEG,cNumGuia,cOriMov,cCpoSit,cAlias,nReg,nOpc})
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500EDT ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se uma guia pode ser editada...                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500EDT(nOpc,cAlias)
LOCAL lRet    := .T.
LOCAL cCpoSta := &(cAlias+"->"+cAlias+"_FASE")
LOCAL cCpoSit := &(cAlias+"->"+cAlias+"_SITUAC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se eu estiver na guia clonada eu nao tenho q checar o status da PEG      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If &(cAlias)->(FieldPos(cAlias+"_GUESTO")) > 0 .And. &(cAlias)->(FieldPos(cAlias+"_ESTORI")) > 0 .And. ;
   !Empty(&(cAlias+"->"+cAlias+"_GUESTO")) .And. &(cAlias+"->"+cAlias+"_ESTORI") == '0'

   	 If cCpoSit <> "1" .And. nOpc <> K_Incluir .and. nOpc <> K_Visualizar
	    lRet := .F.
	    Help("",1,"PLSA500GND")
	 Endif

	 If ( nOpc == K_Alterar ) .And. ( cCpoSta $ "2,3,4" )
	   lRet := .F.
	   Help("",1,"PLSA500PRO")
	 Endif

Else
	IF ( nOpc == K_Incluir ) .Or. ( nOpc == K_Alterar ) .Or. ( nOpc == K_Cancel )
	   If     BCI->BCI_SITUAC <> "1" //Tem que olhar a BCI, se olhar o BD5/BE4 não dá pra incluir guias
	          lRet := .F.
	          Help("",1,"PLSA500NDI")
	   ElseIf BCI->BCI_FASE == "4"
	          lRet := .F.
	          Help("",1,"PLSA500FAT")
	   ElseIf cCpoSit <> "1" .And. nOpc <> K_Incluir 
	          lRet := .F.
	          Help("",1,"PLSA500GND")
	   Endif
	Endif

	If ( nOpc == K_Alterar ) .And. ( cCpoSta $ "2,3,4" )
	   lRet := .F.
	   Help("",1,"PLSA500PRO")
	Endif

Endif

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500FIL ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna dados de um tipo de guia...                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500FIL(cCodOpe,cTipGui,cTipo)
LOCAL aFiles     := {}
LOCAL nCont      := 0
LOCAL aCamposLei := {}
LOCAL aCamposVis := {}
LOCAL aCamposEdt := {}
LOCAL nPos
LOCAL cChave
LOCAL cAlias     := ""

DEFAULT cTipo 	 := "1"

cChave := cCodOpe+cTipGui+cTipo
nPos   := Ascan(__aFilesLay, { |x| x[1] == cChave })

If nPos == 0
   BCM->(DbSetOrder(1))//BCM_FILIAL + BCM_CODOPE + BCM_TIPGUI + BCM_ALIAS + BCM_ORDEM + BCM_CAMPO
   If cTipo == "1"
      BCS->(DbSetOrder(2))
   Else
      BCS->(DbSetOrder(3))
   Endif

   BCS->(MsSeek(xFilial("BCS")+cCodOpe+cTipGui))
   While ! BCS->(Eof()) .And. BCS->(BCS_FILIAL+BCS_CODOPE+BCS_TIPGUI) == xFilial("BCS")+cCodOpe+cTipGui

         nCont ++

         aCamposVis := {}
         aCamposEdt := {}
         aCamposLei := {}

         SX3->(DbSetOrder(2))
         If BCM->(MsSeek(xFilial("BCM")+BCS->(BCS_CODOPE+BCS_TIPGUI+BCS->BCS_ALIAS)))
            While ! BCM->(Eof()) .And. BCM->(BCM_FILIAL+BCM_CODOPE+BCM_TIPGUI+BCM_ALIAS) == xFilial("BCM")+BCS->(BCS_CODOPE+BCS_TIPGUI+BCS->BCS_ALIAS)

                  If !SX3->(MsSeek(BCM->BCM_CAMPO))
	                 BCM->(DbSkip())
                     Loop
                  EndIf

                  AaDd(aCamposVis,BCM->BCM_CAMPO)

                  If BCM->BCM_SOMLEI == "0"
                     AaDd(aCamposEdt,BCM->BCM_CAMPO)
                  Else
                     AaDd(aCamposLei,BCM->BCM_CAMPO)
                  EndIf

            BCM->(DbSkip())
            EndDo

         EndIf

         BCQ->(MsSeek(xFilial("BCQ")+BCS->BCS_CODOPE+BCS->BCS_ALIAS))
		 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		 //³Resumo Internação
		 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
         If BCS->BCS_TIPGUI == '06' .And. BCS->BCS_TIPO=='2'
         	cAlias := "B0D"
         Else
         	cAlias := BCS->BCS_ALIAS
         Endif
		 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		 //³ Matriz de arquivos e registros
		 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
         AaDd(aFiles,{BCS->BCS_ALIAS,PLSRETTIT(cAlias),BCS->BCS_TIPO,aCamposVis,;
                      AllTrim(BCS->BCS_CKEY),BCS->BCS_SOMLEI,BCS->BCS_GRVAUT,BCS->BCS_OBRIG,aCamposEdt,;
                      BCS->BCS_ORDFOL,BCS->BCS_LININI,BCS->BCS_COLINI,BCS->BCS_LINFIN,BCS->BCS_COLFIN,;
                      BCS->BCS_EXPF,If(BCS->(FieldPos("BCS_GEROBJ"))>0,BCS->BCS_GEROBJ,''),aCamposLei,BCS->BCS_TIPGUI})

   BCS->(DbSkip())
   Enddo
   aadd(__aFilesLay,{cChave,aFiles})
Else
   aFiles := __aFilesLay[nPos,2]
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(aFiles)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500FAS ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Trata a mudanca de fase...                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500FAS(cAlias,nReg,nOpc,cNil,lPergunt,lIntEnv,lRecGlo)
LOCAL cFase   	:= &(cAlias+"->"+cAlias+"_FASE")
LOCAL cSituac 	:= &(cAlias+"->"+cAlias+"_SITUAC")
LOCAL dDatPro 	:= &(cAlias+"->"+cAlias+"_DATPRO")
LOCAL dDatDig 	:= Date()
LOCAL aRet		:= {}
LOCAL aFiles    := {}
LOCAL cMotBlo 	:= ""
Local lGloMan	:= GetNewPar("MV_PLSCGMA",.F.)
Local lRecuGlo	:= GetNewPar("MV_PLRECUG",.T.)
Local aDadc		:= {}
Local nCont		:= 0
Local aIglo		:= {}
Local nBD6			:= 0
Local lTotaliza	:= .F.
Local aChvAtu	:= {}
DEFAULT lPergunt:= .T.
DEFAULT lIntEnv := .F.
DEFAULT lRecGlo := .F.

If PLVLDBLQCO(dDataBase, {"PLS005"}, lPergunt) //se a data do sistema esta no periodo bloqueado pela contabilidade, não pode executar a ação 

	BCL->(DbSetOrder(1))
	BCL->(MsSeek(xFilial("BCL")+BCI->(BCI_CODOPE+BCI_TIPGUI)))
	If BCL->(FieldPos("BCL_MUDFAS")) > 0 .and. BCL->BCL_MUDFAS == '0'
		If lPergunt
			MsgStop('Mudança de fase bloqueada para este tipo de guia.')
		Endif
		Return
	Endif

	If PLSVERCCBG(&(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+;
			&(cAlias+"->"+cAlias+"_TIPREG"),&(cAlias+"->"+cAlias+"_ANOPAG"),&(cAlias+"->"+cAlias+"_MESPAG"),&(cAlias+"->"+cAlias+"_SEQPF"))
		If lPergunt
			Help("",1,"PLSA500001")
		Endif
		Return
	Endif

	__lManunt := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Veririfica se registro a valida para mudanca de fase...
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If ! ( ( cFase $ "1" ) .And. ( cSituac == "1" ) )
		If lPergunt
			Help("",1,"PLSA500FS1")
		Endif
		
		Return
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Veririfica se registro a valida para mudanca de fase...
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If Empty(dDatPro)
		If lPergunt
			Help("",1,"PLSA500DAT")
		Endif
		Return
	Endif
	
	If &(cAlias)->(FieldPos(cAlias+"_TIPGUI")) > 0 .And. &(cAlias+"->"+cAlias+"_TIPGUI") $ "03#05"
		If &(cAlias)->(FieldPos(cAlias+"_DTALTA")) > 0 .And. Empty(&(cAlias+"->"+cAlias+"_DTALTA"))
			If lPergunt
				Help("",1,"PLSA500DTA")
			Endif
			Return
		Endif
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Confirma a mudanca de fase...
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If lPergunt .And. ! MsgYesNo(STR0033) //"Confirma a Mudanca de Fase"
		Return
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Se for alteracao habilita botao mudanca de fase...
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	aChvAtu := {&(cAlias+"->"+cAlias+"_CODOPE"),&(cAlias+"->"+cAlias+"_CODLDP"),&(cAlias+"->"+cAlias+"_CODPEG"),&(cAlias+"->"+cAlias+"_NUMERO"),&(cAlias+"->"+cAlias+"_ORIMOV")}	
	aRet := PLSXMUDFAS(cAlias,"1",BCL->BCL_CODOPE,BCL->BCL_TIPGUI,dDatPro,.F.,nil,nil,nil,lPergunt,nil,;
		nil,nil,lIntEnv,nil,nil,nil,nil,nil,nil,nil,;
		nil,nil,nil,nil,nil,nil,nil,lRecGlo)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Para guias estornadas, a mudanca de fase bloqueia a mesma após o termino
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If &(cAlias)->(FieldPos(cAlias+"_GUESTO")) > 0 .And. !Empty(&(cAlias+"->"+cAlias+"_GUESTO")) .and. &(cAlias+"->"+cAlias+"_FASE") <> '2'
	
		BCL->(DbSetOrder(1))
		BCL->(MsSeek(xFilial("BCL")+BCI->(BCI_CODOPE+BCI_TIPGUI)))
		aFiles  := Eval( { || PLSA500Fil(BCL->BCL_CODOPE,BCL->BCL_TIPGUI) } )
	
		PLSA500STA("3",&(cAlias+"->"+cAlias+"_CODOPE"),&(cAlias+"->"+cAlias+"_CODLDP"),&(cAlias+"->"+cAlias+"_CODPEG"),&(cAlias+"->"+cAlias+"_NUMERO"),&(cAlias+"->"+cAlias+"_ORIMOV"),aFiles,BCL->BCL_FUNGRV,K_Bloqueio,BCL->BCL_TIPGRV,BCL->BCL_ALIAS,GetNewPar("MV_PLGUIES","123"))
	Endif

	//Restaura críticas de glosa manual dos procedimentos da guia.
	//Nesse momento as críticas automáticas do sistema já foram recuperadas automaticamente
	If lPergunt
		PLSM190Pro(,,,,,,,,,,,.F.,.T.,BCI->(Recno()))
		//caso o parâmetro MV_PLSCGMA esteja habilitado deve verificar se teve glosa manual anterior e deve "resgatar"
		//Só irá recuperar caso o parâmetro MV_PLRECUG esteja como .T., caso esteja como .F., a recuperação de glosas automáticas depende de interação do usuário e não contempla a glosa manual.
		If lGloMan .and. lRecuGlo 
			aDadc := {}
			aDadc := PLSA500CRI(&(cAlias+"->"+cAlias+"_CODOPE"), &(cAlias+"->"+cAlias+"_CODLDP"), &(cAlias+"->"+cAlias+"_CODPEG"),&(cAlias+"->"+cAlias+"_NUMERO"),&(cAlias+"->"+cAlias+"_ORIMOV"), , , , aDadC, lGloMan, lRecuGlo)
			For nCont := 1 To Len(aDadc)
				BDX->(DbGoTo(aDadc[nCont,36]))
				//Irá recuperar as críticas de glosa manual incluídas
				IF BDX->(Deleted())
					BDX->(RecLock("BDX",.F.))
					BDX->(DbRecall())                //restaura os registro removidos
					BDX->BDX_REGREC := ""
					BDX->(MsUnLock())
				EndIf
				
				//Adiciona no array críticas de glosa manual para recuperação
				aadd(aIglo, {BDX->BDX_CODOPE+BDX->BDX_CODLDP+BDX->BDX_CODPEG+BDX->BDX_NUMERO+BDX->BDX_ORIMOV+BDX->BDX_SEQUEN+BDX->BDX_CODPAD+BDX->BDX_CODPRO, BDX->(Recno())})
			Next nCont
			
			//Fazer novos cálculos da BD6 e BD7 relacionadas após resgatar a glosa manual
			if len(aIglo) > 0
				BD6->(DbSetOrder(1))	//BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
				for nBD6 := 1 to len(aIglo)				
					if BD6->(MsSeek(xFilial("BD6")+aIglo[nBD6][1]))
						//Atualiza os valores da BD6 e BD7
						PLVLBDXBD7(BD6->(Recno()),.T.,aIglo[nBD6][2])
						
						lTotaliza := .T.
					endif
				next nBD6
				
				//Se pelo menos um BD6 foi encontrado e teve seu valor atualizado, atualizamos o cabeçalho da guia
				if lTotaliza
				 	PLTOTGUIQR( {BD6->BD6_CODOPE,BD6->BD6_CODLDP,BD6->BD6_CODPEG,BD6->BD6_NUMERO,BD6->BD6_ORIMOV}, BD6->BD6_TIPGUI, .T.)
				endif
			endif
		EndIf
		
		MsgInfo(STR0034) //"Mudanca de Fase concluida com sucesso !!!"
	Endif
	
	PLTOTGUIQR( aChvAtu, BCI->BCI_TIPGUI, .T.)
	PLTOTPEGQR( {aChvAtu[1],aChvAtu[2],aChvAtu[3]} )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500ACT ³ Autor ³ Tulio Cesar       ³ Data ³ 04.12.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Trata a analise da conta medica                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500ACT(cAlias,nReg,nOpc)

LOCAL aArea := BD5->(GetArea())
LOCAL oDlg			:= nil
LOCAL nPos			:= 0
LOCAL nInd			:= 0
LOCAL nPosSeq		:= 0
LOCAL nOpca			:= 0
LOCAL nValBase		:= 0
LOCAL cTitulo  		:= STR0035 //"Analise das Contas Medicas"
LOCAL cChave		:= &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
LOCAL cMatric  		:= &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG+"+cAlias+"_DIGITO)")
LOCAL bOK      		:= {|| oDlg:End() }
LOCAL bCancel  		:= {|| oDlg:End() }
LOCAL aButtons 		:= {}
LOCAL bBotao01 		:= {|| BA1->(DbSetOrder(2)), BA1->(MsSeek(xFilial("BA1")+cMatric)), Eval(bAliVar) ,If(BA1->(Found()),PLSA260MOV("BA1",BA1->(RECNO()),K_Visualizar),Help("",1,"PLSA090USR")),Eval(bRest) }
LOCAL bBotao02 		:= {|| BA1->(DbSetOrder(2)), BA1->(MsSeek(xFilial("BA1")+cMatric)), Eval(bAliVar) ,If(BA1->(Found()),AxVisual("BA1",BA1->(RECNO()),K_Visualizar),Help("",1,"PLSA090USR")),Eval(bRest) }
LOCAL bBotao03 		:= {|| BA1->(DbSetOrder(2)), BA1->(MsSeek(xFilial("BA1")+cMatric)), Eval(bAliVar) ,If(BA1->(Found()),PLSA500LMV(),Help("",1,"PLSA090USR")),Eval(bRest) }
LOCAL bBotao04 		:= {|| BA1->(DbSetOrder(2)), BA1->(MsSeek(xFilial("BA1")+cMatric)), Eval(bAliVar) ,If(BA1->(Found()),PLSA090("1"),Help("",1,"PLSA090USR")),Eval(bRest) }
LOCAL bBotao05 		:= {|| BA1->(DbSetOrder(2)), BA1->(MsSeek(xFilial("BA1")+cMatric)), Eval(bAliVar) ,If(BA1->(Found()),PLSA090("2"),Help("",1,"PLSA090USR")),Eval(bRest) }
LOCAL bBotao06 		:= {|| BA1->(DbSetOrder(2)), BA1->(MsSeek(xFilial("BA1")+cMatric)), Eval(bAliVar) ,If(BA1->(Found()),PLSA092(),Help("",1,"PLSA090USR")),Eval(bRest) }
LOCAL nRecBD6  		:= 0
LOCAL nRecBA1  		:= 0
LOCAL nRecBDX  		:= 0
LOCAL nRecAli  		:= 0
LOCAL nOrdBD6  		:= 0
LOCAL nOrdBA1  		:= 0
LOCAL nOrdBDX  		:= 0
LOCAL nOrdAli  		:= 0
LOCAL nLinAntIte	:= 0
LOCAL nLinAnt 		:= 0
LOCAL nY			:= 0
LOCAL cNivelAut		:= ""
LOCAL bFilter		:= ""
LOCAL cCadastro 	:= STR0036 //"Analise de Glosas"
LOCAL cFilAli  := Iif(FindFunction("TcSqlFilter"),Iif(Funname()="PLSA501","###",&(cAlias+"->(TcSqlFilter())")),"###")
LOCAL bAliVar := {|| 	;
	nRecBD6  := BD6->(Recno()),;
	nRecBA1  := BA1->(Recno()),;
	nRecBDX  := BDX->(Recno()),;
	nRecAli  := &(cAlias+"->(Recno())"),;
	nOrdBD6  := BD6->(IndexOrd()),;
	nOrdBA1  := BA1->(IndexOrd()),;
	nOrdBDX  := BDX->(IndexOrd()),;
	nOrdAli  := &(cAlias+"->(IndexOrd())")}
LOCAL bRest := {|| If(cFilAli<>"###", If(cAlias == "BD5", ;
	BD5->(DbSetFilter({||&cFilAli},cFilAli)) , ;
	BE4->(DbSetFilter({||&cFilAli},cFilAli))),nil) ,;
	BA1->(DbSetOrder(nOrdBA1)),;
	BA1->(DbGoTo(nRecBA1))    ,;
	BD6->(DbSetOrder(nOrdBD6)),;
	BD6->(DbGoTo(nRecBD6))    ,;
	BDX->(DbSetOrder(nOrdBDX)),;
	BDX->(DbGoTo(nRecBDX))    ,;
	&(cAlias+"->(DbSetOrder("+alltrim(str(nOrdAli))+"))"),;
	&(cAlias+"->(DbGoTo("+alltrim(str(nRecAli))+"))") }
LOCAL cCodOpe  		:= &(cAlias+"->"+cAlias+"_CODOPE")
LOCAL cCodLDP  		:= &(cAlias+"->"+cAlias+"_CODLDP")
LOCAL cCodPEG  		:= &(cAlias+"->"+cAlias+"_CODPEG")
LOCAL cNumero  		:= &(cAlias+"->"+cAlias+"_NUMERO")
LOCAL cOriMov  		:= &(cAlias+"->"+cAlias+"_ORIMOV")
LOCAL cFase	   		:= &(cAlias+"->"+cAlias+"_FASE")
LOCAL cSituac  		:= &(cAlias+"->"+cAlias+"_SITUAC")
LOCAL aHeaderIte	:= {}
LOCAL aDadosIte 	:= {}
LOCAL aHeaderCri	:= {}
LOCAL aDadosCri 	:= {}
LOCAL aChave    	:= {}
LOCAL aItensGlo 	:= {}
LOCAL aFiles    	:= {}
LOCAL lPLS500AG 	:= ExistBlock("PLS500AG")
LOCAL oSay			:= NIL
LOCAL oBmp			:= NIL
LOCAL Inclui    	:= .F.
LOCAL lValoriza		:= .F.
LOCAL bAfterEdtI	:= {|a,b,c,d| PLSA500COR(a,b,c,d,oBrwCri)}
LOCAL bMultaCIte	:= {|| oBrwIte:Refresh(),Eval(oBrwIte:bGotFocus)}
LOCAL bDblCliIte	:= {|| Iif(!GetNewPar("MV_PLSDTPG",.F.),oBrwIte:EditRecord("BDX",K_Alterar,cTitulo,oBrwIte:Linha(),oBrwIte:aCols,oBrwIte:aHeader,bAfterEdtI,bMultaCIte),Aviso(STR0290,STR0298,{STR0292},1) ) }//"Analise de glosa não permitida no cabeçalho!"
LOCAL bAfterEdtC	:= {|a,b,c,d| PLSA500Coc(a,b,c,d,oBrwIte)}
LOCAL bMultaCCri	:= {|| oBrwCri:Refresh(),Eval(oBrwCri:bGotFocus)}
LOCAL bDblCliCri	:= {||	PLSDBCli(oBrwIte,oBrwCri,cTitulo,bAfterEdtC,bMultaCCri) }
LOCAL cCpoBDX 		:= '"'+	;
	IIf(BDX->( FieldPos( "BDX_CRIANA" ) ) > 0,",BDX_CRIANA","")+;
	IIf(BDX->( FieldPos( "BDX_CODTPA" ) ) > 0,",BDX_CODTPA","")+;
	IIf(BDX->( FieldPos( "BDX_VLRBP2" ) ) > 0,",BDX_VLRBP2","")+;
	IIf(BDX->( FieldPos( "BDX_VLRGL2" ) ) > 0,",BDX_VLRGL2","")+;
	IIf(BDX->( FieldPos( "BDX_VLRGT2" ) ) > 0,",BDX_VLRGT2","")+;
	IIf(BDX->( FieldPos( "BDX_VLRMA2" ) ) > 0,",BDX_VLRMA2","")+;
	IIf(BDX->( FieldPos( "BDX_VLRPA2" ) ) > 0,",BDX_VLRPA2","")+;
	IIf(BDX->( FieldPos( "BDX_VLTXA2" ) ) > 0,",BDX_VLTXA2","")+;
	IIf(BDX->( FieldPos( "BDX_PERGL2" ) ) > 0,",BDX_PERGL2","")+;
	IIf(BDX->( FieldPos( "BDX_VLRAPR" ) ) > 0,",BDX_VLRAPR","")+;
	IIf(BDX->( FieldPos( "BDX_QTDAPR" ) ) > 0,",BDX_QTDAPR","")+;
	IIf(BDX->( FieldPos( "BDX_QTDINF" ) ) > 0,",BDX_QTDINF","")+;
	IIf(BDX->( FieldPos( "BDX_VLRINF" ) ) > 0,",BDX_VLRINF","")+;
	IIf(BDX->( FieldPos( "BDX_TIPGLO" ) ) > 0,",BDX_TIPGLO","")+;
	IIf(BDX->( FieldPos( "BDX_VLGREA" ) ) > 0,",BDX_VLGREA","")+;
	IIf(BDX->( FieldPos( "BDX_VLRREC" ) ) > 0,",BDX_VLRREC","")+;
	IIf(BDX->( FieldPos( "BDX_QTDREC" ) ) > 0,",BDX_QTDREC","")+;
	IIf(BDX->( FieldPos( "BDX_RESPAL" ) ) > 0.AND.GETNEWPAR("MV_PLSDTPG",.F.),",BDX_RESPAL","")+;
	IIf(BDX->( FieldPos( "BDX_VLRAP2" ) ) > 0,",BDX_VLRAP2","")+;
	IIf(BDX->( FieldPos( "BDX_GLACAO" ) ) > 0,",BDX_GLACAO","")+;
	IIf(BDX->( FieldPos( "BDX_QTDGLO" ) ) > 0,",BDX_QTDGLO","")+;
	IIf(BDX->( FieldPos( "BDX_QTDPRO" ) ) > 0,",BDX_QTDPRO","")+'"'
LOCAL aHeaderBD7	:= {}
LOCAL aDadosBD7 	:= {}
LOCAL aVetBD7 		:= {}
LOCAL aRetAutp		:= {}
LOCAL nPosAcao		:=5
LOCAL lHouveAcao	:=.F.
LOCAL lNaoHaAcao	:=.F.
LOCAL i				:=1
LOCAL nRegBCI       := BCI->(Recno())
LOCAL lGlosado 		:= GetNewPar("MV_PLGLOSA",.F.)
Local lBDXCRIANA := BDX->( FieldPos("BDX_CRIANA") ) > 0
Local lBDXACAOTX := BDX->( FieldPos("BDX_ACAOTX") ) > 0
Local lBDXPERGTX := BDX->( FieldPos("BDX_PERGTX") ) > 0
Local lBDXDTACAO := BDX->( FieldPos("BDX_DTACAO") ) > 0
Local lBDXGLTXPG := BDX->( FieldPos("BDX_GLTXPG") ) > 0
Local lBDXVLRGTX := BDX->( FieldPos("BDX_VLRGTX") ) > 0
Local lBDXGLACAO := BDX->( FieldPos("BDX_GLACAO") ) > 0
Local lBDXPERGL2 := BDX->( FieldPos("BDX_PERGL2") ) > 0
Local lBDXVLRGL2 := BDX->( FieldPos("BDX_VLRGL2") ) > 0
Local lBDXVLRPA2 := BDX->( FieldPos("BDX_VLRPA2") ) > 0
Local lBDXVLGREA := BDX->( FieldPos("BDX_VLGREA") ) > 0
Local lBDXVLRREC := BDX->( FieldPos("BDX_VLRREC") ) > 0
Local lBDXQTDREC := BDX->( FieldPos("BDX_QTDREC") ) > 0
Local lBDXRESPAL := BDX->( FieldPos("BDX_RESPAL") ) > 0
Local lAnaGloCP := .F.
Local aDados		:= {}
Local nCont		:= 0
Local lFirst		:= .F.
Local aDadC		:= {}
Local lGloMan	:= GetNewPar("MV_PLSCGMA",.F.)
Local lRecuGlo	:= GetNewPar("MV_PLRECUG",.T.) //.T. as criticas anteriores são consideradas automaticamente, logo, não mostra tela de recuperação; .F. mostra tela de recuperação
Local aIglo	:= {}
Local aSequen := {}
//z
PRIVATE lAnaliAll		:= .F.
PRIVATE oBrwIte
PRIVATE oBrwCri
PRIVATE aVetIte    := {}
PRIVATE aVetCri   	:= {}
PRIVATE cCodProSel	:= ""
PRIVATE cChaveACT  	:= cCodOpe+cCodLDP+cCodPEG+cNumero+cOriMov

DEFAULT aVetIte 	:= {}

//Verifica se já teve análise antes
If !lRecuGlo .and. cFase == "2" .And. cSituac == "1"	// .And. lGloMan
	aDados := PLSA500AGA(cCodOpe,cCodLDP,cCodPEG,cNumero,lGloMan)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ analise de glosa pela critica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If GetNewPar("MV_PLSDTPG",.F.)
	bOK := {|| nOpca := 1, IiF(PLSA500VAG(oBrwIte,oBrwCri,@lAnaliAll),IIF(Aviso(STR0312,STR0313,{STR0314, STR0315},2) == 1,; //"Análise Glosa" "Todas as Glosas estão analisadas.Confirmar a Análise ?" "Sim" "Não"
	NIL,(nOpca:=2,oDlg:End())),IIF(Aviso(STR0312,STR0316,{ STR0314, STR0315},2) == 1,(nOpca:=2,oDlg:End()),nOpca:=2)),IIF(nOpca==1,oDlg:End(),.F.) } //"Existem Glosas ainda NÃO Analisadas. Fechar a Analise ?"
Else
	bOK := {|| nOpca := 1, IIf(PLSA500VAG(oBrwIte,oBrwCri,@lAnaliAll),oDlg:End(),nOpca:=2),If(nOpca==1,oDlg:End(),.F.) }
Endif

__lManunt := .T.

If ( ! ( cSituac == "1" .And. cFase == "2" ) )
	Help("",1,"PLSA500ANA")
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta dados dos itens...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Store Header "BDX" TO aHeaderIte For ! ( AllTrim(SX3->X3_CAMPO) $  "BDX_TIPREG,BDX_IMGCRI,BDX_NIVEL,BDX_CODGLO,BDX_GLOSIS,BDX_DESGLO,BDX_INFGLO"+cCpoBDX )

BDX->(DbSetOrder(1))//BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN+BDX_CODGLO
If ! BDX->(MsSeek(xFilial("BDX")+cChave))
	Help("",1,"PLSA500AC2")
	Return
Else
	cCodProSel := BDX->BDX_SEQUEN
Endif

nPosSeq  := PLRETPOS("BDX_SEQUEN",aHeaderIte)
nPosAcao := PLRETPOS("BDX_ACAO"  ,aHeaderIte)

Store COLS "BDX" TO aDadosIte FROM aHeaderIte VETTRAB aVetIte While BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV) == xFilial("BDX")+cChave;
	For BDX->BDX_TIPREG $ "1,2, " .And. Ascan(aDadosIte,{|x| x[nPosSeq] == BDX->BDX_SEQUEN } ) == 0;
	.AND. IIf(GetNewPar("MV_PLSREGL", .F.), !EMPTY(BDX->BDX_NIVEL), .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados das criticas                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "BDX" TO aHeaderCri For !( AllTrim(SX3->X3_CAMPO) $ "BDX_RESPAL,BDX_GLOSIS,BDX_IMGSTA,BDX_CODPAD,BDX_CODPRO,BDX_DESPRO,BDX_VLRAPR,BDX_VLRBPR,BDX_VLRGLO,BDX_VLRMAN,BDX_VLRPAG,BDX_VLTXAP,BDX_VLTXPG,BDX_ACAO,BDX_PERGLO,BDX_ACAOTX,BDX_VLRGTX,BDX_GLTXPG,BDX_PERGTX" )

BDX->(DbSetOrder(1))
If ! BDX->(MsSeek(xFilial("BDX")+cChave))
	Help("",1,"PLSA500AC3")
	Return
Endif

//ASort para ordenar na sequencia igual ao que foi cadastrada.
ASort(aDadosIte ,,, { |x,y| x[nPosSeq] < y[nPosSeq] })
Store COLS "BDX" TO aDadosCri FROM aHeaderCri VETTRAB aVetCri While BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV) == xFilial("BDX")+cChave;
	For BDX->BDX_TIPREG $ "1,2, " .And. VldCritica(BDX->BDX_CODGLO,FunName())

aadd(aButtons,{"GROUP",bBotao01,STR0037+" - <F9>",STR0015}) //"Dados da Familia"###"Familia"
	SetKey(VK_F9,bBotao01)
aadd(aButtons,{"RESPONSA",bBotao02,STR0038+" - <F10>",STR0039}) //"Dados do Usuario"###"Usuario"
	SetKey(VK_F10,bBotao02)
aadd(aButtons,{"RELATORIO",bBotao03,STR0040+" - <F11>",STR0245}) //"Movimentacao do Usuario" //"Movto."
	SetKey(VK_F11,bBotao03)
aadd(aButtons,{"RELATORIO",bBotao04,STR0041,STR0249}) //"Autorizacao SADT" //"Autori."
aadd(aButtons,{"RELATORIO",bBotao05,STR0042,STR0250}) //"Liberacao" //"Liber."
aadd(aButtons,{"RELATORIO",bBotao06,STR0043,STR0251}) //"Autorizacao Int." //"Intern."

aSize 		:= MsAdvSize()
aObjects 	:= {}
AAdd( aObjects, { 100, 50 , .T., .F., .F. } )
AAdd( aObjects, { 100, 100, .T., .T., .F. } )
AAdd( aObjects, { 100, 10 , .T., .F., .F. } )
AAdd( aObjects, { 100, 100, .T., .T., .F. } )

aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define dialogo...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],0 To aSize[6],aSize[5] OF GetWndDefault() Pixel

@ aPosObj[1,1]+005,aPosObj[1,2]+005 SAY oSay PROMPT STR0044   SIZE 220,010 OF oDlg PIXEL  //"Usuario     "
@ aPosObj[1,1]+005,aPosObj[1,2]+040 SAY oSay PROMPT IF(nOpc==K_Incluir,&("M->"+BCL->BCL_ALIAS+"_NOMUSR"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_NOMUSR")) SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

@ aPosObj[1,1]+015,aPosObj[1,2]+005 SAY oSay PROMPT STR0045   SIZE 220,010 OF oDlg PIXEL  //"Prestador   "
@ aPosObj[1,1]+015,aPosObj[1,2]+040 SAY oSay PROMPT IF(nOpc==K_Incluir,&("M->"+BCL->BCL_ALIAS+"_NOMRDA"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_NOMRDA")) SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

@ aPosObj[1,1]+025,aPosObj[1,2]+005 SAY oSay PROMPT STR0046   SIZE 220,010 OF oDlg PIXEL  //"Data Evento "
@ aPosObj[1,1]+025,aPosObj[1,2]+040 SAY oSay PROMPT IF(nOpc==K_Incluir,&("M->"+BCL->BCL_ALIAS+"_DATPRO"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO")) SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

@ aPosObj[1,1]+005,aPosObj[1,2]+200 SAY oSay PROMPT STR0047   SIZE 220,010 OF oDlg PIXEL  //"Solicitante "
@ aPosObj[1,1]+005,aPosObj[1,2]+235 SAY oSay PROMPT IF(nOpc==K_Incluir,&("M->"+BCL->BCL_ALIAS+"_NOMSOL"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_NOMSOL")) SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

@ aPosObj[1,1]+015,aPosObj[1,2]+200 SAY oSay PROMPT STR0048   SIZE 220,010 OF oDlg PIXEL  //"Senha Autor."
@ aPosObj[1,1]+015,aPosObj[1,2]+235 SAY oSay PROMPT IF(nOpc==K_Incluir,&("M->"+BCL->BCL_ALIAS+"_SENHA"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_SENHA")) SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

@ aPosObj[1,1]+025,aPosObj[1,2]+200 SAY oSay PROMPT "CID         "   SIZE 220,010 OF oDlg PIXEL
@ aPosObj[1,1]+025,aPosObj[1,2]+235 SAY oSay PROMPT IF(nOpc==K_Incluir,&("M->"+BCL->BCL_ALIAS+"_CID"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CID"))     SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ aPosObj[1,1]+040,aPosObj[1,2]+005 BITMAP oBmp RESNAME "BR_VERMELHO"	OF oDlg SIZE 20,20 NOBORDER WHEN .F. PIXEL
@ aPosObj[1,1]+040,aPosObj[1,2]+020 Say oSay PROMPT STR0049 SIZE 100,010 OF oDlg PIXEL //"Glosada Integralmente"

@ aPosObj[1,1]+040,aPosObj[1,2]+090 BITMAP oBmp RESNAME "BR_AMARELO" 	OF oDlg SIZE 20,20 NOBORDER WHEN .F. PIXEL
@ aPosObj[1,1]+040,aPosObj[1,2]+105 Say oSay PROMPT STR0050 SIZE 100,010 OF oDlg PIXEL //"Glosada Parcialmente"

@ aPosObj[1,1]+040,aPosObj[1,2]+180 BITMAP oBmp RESNAME "BR_VERDE"   	OF oDlg SIZE 20,20 NOBORDER WHEN .F. PIXEL
@ aPosObj[1,1]+040,aPosObj[1,2]+195 Say oSay PROMPT STR0051 SIZE 100,010 OF oDlg PIXEL //"Reconsiderada"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe itens                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrwIte := TPLSBrw():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,4],aPosObj[2,3],nil,oDlg,nil,bDblCliIte,nil,nil,nil,.T.,nil,.T.,nil,aHeaderIte,aDadosIte,.F.,"BDX",K_Alterar,STR0052,nil,nil,nil,aVetIte,"PLVLDBDX('1')","AllwaysFalse()",nil,nil) //"Analise de Contas"
oBrwIte:bLostFocus := { || cCodProSel := oBrwIte:aCols[oBrwIte:Linha(),oBrwIte:PLRETPOS("BDX_SEQUEN")],BDX->( DbGoTo( aVetIte[oBrwIte:Linha()] ) ),nLinAntIte := oBrwIte:Linha() }
oBrwIte:bGotFocus  := { || oBrwIte:SetPos(nLinAntIte),Eval(oBrwIte:bChange)}
oBrwIte:bChange    := { || Eval(oBrwIte:bLostFocus),oBrwCri:ForceRefresh(oBrwIte) }
oBrwIte:lAddLine   := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lBDXCRIANA

	@ aPosObj[3,1],aPosObj[3,2]+005 BITMAP oBmp RESNAME "BR_VERMELHO"	OF oDlg SIZE 20,20 NOBORDER WHEN .F. PIXEL
	@ aPosObj[3,1],aPosObj[3,2]+020 Say oSay PROMPT STR0049 SIZE 100,010 OF oDlg PIXEL //"Glosada Integralmente"

	@ aPosObj[3,1],aPosObj[3,2]+090 BITMAP oBmp RESNAME "BR_AMARELO"	OF oDlg SIZE 20,20 NOBORDER WHEN .F. PIXEL
	@ aPosObj[3,1],aPosObj[3,2]+105 Say oSay PROMPT STR0050 SIZE 100,010 OF oDlg PIXEL //"Glosada Parcialmente"

	@ aPosObj[3,1],aPosObj[3,2]+180 BITMAP oBmp RESNAME "BR_VERDE"   	OF oDlg SIZE 20,20 NOBORDER WHEN .F. PIXEL
	@ aPosObj[3,1],aPosObj[3,2]+195 Say oSay PROMPT STR0051 SIZE 100,010 OF oDlg PIXEL //"Reconsiderada"

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe criticas (itens)...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bFilter := {|nLine,aCols,aHeader| aCols[nLine,GdFieldPos("BDX_SEQUEN",aHeader)] == cCodProSel }
oBrwCri := TPLSBrw():New(aPosObj[4,1],aPosObj[4,2],aPosObj[4,4],aPosObj[4,3],nil,oDlg,nil,bDblCliCri,nil,nil,nil,.T.,nil,.T.,nil,aHeaderCri,aDadosCri,.F.,"BDX",K_Alterar,STR0056,nil,nil,nil,aVetCri,"PLVLDBDX('2')","AllwaysFalse()",bFilter,nil) //"Criticas"
oBrwCri:bLostFocus := { || BDX->( DbGoTo( aVetCri[oBrwCri:Linha()] ) ),nLinAnt := oBrwCri:Linha() }
oBrwCri:bGotFocus := { || oBrwCri:SetPos(nLinAnt),Eval(oBrwCri:bChange)}
oBrwCri:bChange := { || Eval(oBrwCri:bLostFocus)}
oBrwCri:oPai := oBrwIte
oBrwCri:aOrigem := {"BDX_SEQUEN"}
oBrwCri:aRelac := {"BDX_SEQUEN"}
oBrwCri:lAddLine := .F.
IF LEN(oBrwCri:aCols) > 0
	PlAtuGet(oBrwCri,oBrwIte)
	Eval(oBrwIte:bLostFocus)
	oBrwCri:ForceRefresh(oBrwIte)
	oBrwIte:Refresh()
ENDIF
nPosAcao :=  Ascan(oBrwIte:AHEADER,{ |x| x[2] == "BDX_ACAO  "})
ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg, bOK, bCancel, .F., aButtons)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == K_OK  .And. nOpc <> K_Visualizar
	lAnaGloCP := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se houve alguma acao em algum item para que seja grava³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd := 1 To Len(oBrwIte:aCols)
		If !Empty(oBrwIte:aCols[nInd,nPosAcao])
			lHouveAcao:=.T.
		Else
			lNaoHaAcao:=.T.
		Endif
	Next nInd

	If lHouveAcao
		oBrwIte:Consiste()
		oBrwCri:Consiste()
		Begin Transaction

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ O metodo acima não grava as informacoes em todos os BDX                  |
			//| Daher - BOPS																				  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nOrdBDX := BDX->(IndexOrd())
			nRecBDX := BDX->(Recno())
			BDX->(DbSetOrder(1))
			For nInd := 1 To Len(oBrwIte:aCols)

				If !Empty(oBrwIte:aCols[nInd,nPosAcao])  // Se houve alhuma acao ACAO

					cChavBDX := cCodOpe+cCodLDP+cCodPEG+cNumero+cOriMov+oBrwIte:FieldGet("BDX_CODPAD",nInd)+oBrwIte:FieldGet("BDX_CODPRO",nInd)+oBrwIte:FieldGet("BDX_SEQUEN",nInd)

					nLin := 0
					If BDX->(MsSeek(xFilial("BDX")+cChavBDX))
						While !BDX->(Eof()) .and. xFilial("BDX")+cChavBDX == BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN)

							BDX->(RecLock("BDX",.F.))
							BDX->BDX_IMGSTA := Iif(oBrwIte:FieldPos("BDX_IMGSTA") > 0,oBrwIte:FieldGet("BDX_IMGSTA",nInd),BDX->BDX_IMGSTA)
							BDX->BDX_NIVEL	:= Iif(oBrwIte:FieldPos("BDX_NIVEL")  > 0,oBrwIte:FieldGet("BDX_NIVEL",nInd) ,BDX->BDX_NIVEL)
							BDX->BDX_ACAO	:= Acao(oBrwIte, nInd)
							//BDX->BDX_PERGLO := Iif(oBrwIte:FieldPos("BDX_PERGLO") > 0,IF(BDX->BDX_ACAO="3",IIf(oBrwIte:FieldGet("BDX_VLRMAN",nInd)>=oBrwIte:FieldGet("BDX_VLRPAG",nInd),0,oBrwIte:FieldGet("BDX_PERGLO",nInd)),oBrwIte:FieldGet("BDX_PERGLO",nInd)),BDX->BDX_PERGLO)
					  	//BDX->BDX_VLRGLO := Iif(oBrwIte:FieldPos("BDX_VLRGLO") > 0,IF(BDX->BDX_ACAO="3",IIf(oBrwIte:FieldGet("BDX_VLRMAN",nInd)>=oBrwIte:FieldGet("BDX_VLRPAG",nInd),0,oBrwIte:FieldGet("BDX_VLRGLO",nInd)),oBrwIte:FieldGet("BDX_VLRGLO",nInd)),BDX->BDX_VLRGLO)
							BDX->BDX_PERGLO := Iif(oBrwIte:FieldPos("BDX_PERGLO") > 0,oBrwIte:FieldGet("BDX_PERGLO",nInd),BDX->BDX_PERGLO)
							BDX->BDX_VLRGLO := Iif(oBrwIte:FieldPos("BDX_VLRGLO") > 0,oBrwIte:FieldGet("BDX_VLRGLO",nInd),BDX->BDX_VLRGLO)
							BDX->BDX_RESPAL := Iif(oBrwIte:FieldPos("BDX_RESPAL") > 0,oBrwIte:FieldGet("BDX_RESPAL",nInd),BDX->BDX_RESPAL)
							BDX->BDX_VLRPAG := Iif(oBrwIte:FieldPos("BDX_VLRPAG") > 0,oBrwIte:FieldGet("BDX_VLRPAG",nInd),BDX->BDX_VLRPAG)
							BDX->BDX_VLRAPR := Iif(oBrwIte:FieldPos("BDX_VLRAPR") > 0,oBrwIte:FieldGet("BDX_VLRAPR",nInd),BDX->BDX_VLRAPR)
							BDX->BDX_DTACAO := dDataBase
							
							If lBDXACAOTX .And. lBDXPERGTX .And. lBDXDTACAO

								BDX->BDX_ACAOTX  := Iif(oBrwIte:FieldPos("BDX_ACAOTX") > 0,oBrwIte:FieldGet("BDX_ACAOTX",nInd),BDX->BDX_ACAOTX)
								BDX->BDX_PERGTX  := Iif(oBrwIte:FieldPos("BDX_PERGTX") > 0,oBrwIte:FieldGet("BDX_PERGTX",nInd),BDX->BDX_PERGTX)
								BDX->BDX_DTACAO  := Iif(oBrwIte:FieldPos("BDX_DTACAO") > 0,oBrwIte:FieldGet("BDX_DTACAO",nInd),BDX->BDX_DTACAO)

							EndIf

							If lBDXGLTXPG .And. lBDXVLRGTX

								BDX->BDX_VLRGTX  := Iif(oBrwIte:FieldPos("BDX_VLRGTX") > 0,oBrwIte:FieldGet("BDX_VLRGTX",nInd),BDX->BDX_VLRGTX)
								BDX->BDX_GLTXPG  := Iif(oBrwIte:FieldPos("BDX_GLTXPG") > 0,oBrwIte:FieldGet("BDX_GLTXPG",nInd),BDX->BDX_GLTXPG)

							EndIf

							If lBDXGLACAO .And. lBDXPERGL2 .And. lBDXVLRGL2 .And. lBDXVLRPA2 .And. lBDXVLGREA

								nPos := aScan(oBrwCri:aVetTrab, {|x| x == BDX->(Recno())})
								If nPos > 0
									BDX->BDX_GLACAO  := Iif(oBrwCri:FieldPos("BDX_GLACAO") > 0,oBrwCri:FieldGet("BDX_GLACAO",nPos),BDX->BDX_GLACAO)
									BDX->BDX_PERGL2  := Iif(oBrwCri:FieldPos("BDX_PERGL2") > 0,oBrwCri:FieldGet("BDX_PERGL2",nPos),BDX->BDX_PERGL2)
									BDX->BDX_VLRGL2  := Iif(oBrwCri:FieldPos("BDX_VLRGL2") > 0,oBrwCri:FieldGet("BDX_VLRGL2",nPos),BDX->BDX_VLRGL2)
									BDX->BDX_VLRPA2  := Iif(oBrwCri:FieldPos("BDX_VLRPA2") > 0,oBrwCri:FieldGet("BDX_VLRPA2",nPos),BDX->BDX_VLRPA2)

									If lBDXVLRREC
										BDX->BDX_VLRREC  := Iif(oBrwCri:FieldPos("BDX_VLRREC") > 0,oBrwCri:FieldGet("BDX_VLRREC",nPos),BDX->BDX_VLRREC)
									EndIf
									If lBDXQTDREC
										BDX->BDX_QTDREC  := Iif(oBrwCri:FieldPos("BDX_QTDREC") > 0,oBrwCri:FieldGet("BDX_QTDREC",nPos),BDX->BDX_QTDREC)
									EndIf
									If lBDXRESPAL
										BDX->BDX_RESPAL  := Iif(oBrwCri:FieldPos("BDX_RESPAL") > 0,oBrwCri:FieldGet("BDX_RESPAL",nPos),BDX->BDX_RESPAL)
									EndIf
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
									//| Atualiza campos da glosa por item
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
									If Empty(BDX->BDX_ACAO) .AND. EmpTy(oBrwIte:FieldGet("BDX_ACAO",nInd))
										BDX->BDX_DTACAO := dDataBase
										BDX->BDX_VLGREA := BDX->BDX_VLRGL2 - IIf(lBDXVLRREC,BDX->BDX_VLRREC,0)
										BDX->BDX_VLRGL2 := BDX->BDX_VLGREA
										BDX->BDX_PERGLO	:= BDX->BDX_PERGL2
										BDX->BDX_VLRGLO	:= BDX->BDX_VLRGL2
										BDX->BDX_ACAO 	:= BDX->BDX_GLACAO
										BDX->BDX_VLRPAG	:= BDX->BDX_VLRPA2
										BDX->BDX_VLRAPR	:= BDX->BDX_VLRAP2
									EndIf
								EndIf
							EndIf
							BDX->(MsUnlock())

							If Empty(oBrwIte:FieldGet("BDX_ACAO",nInd))
								AaDd(aItensGlo,{BDX->BDX_SEQUEN,; 													//01
									Iif(BDX->( FieldPos( "BDX_VLRPA2" ) ) > 0,BDX->BDX_VLRPA2,0),; 		//02
									Iif(BDX->( FieldPos( "BDX_VLRGL2" ) ) > 0,BDX->BDX_VLRGL2,0),; 		//03
									"0",; 																//04
									0,; 				   												//05
									0,; 																//06
									Iif(BDX->( FieldPos( "BDX_GLACAO" ) ) > 0,BDX->BDX_GLACAO,""),; 	//07
									"2",; 																//08 //Parametro novo que indica se foi analisado pela crítica (1-Procedimento 2-Crítica)
									BDX->BDX_CODTPA,; 													//09
									BDX->BDX_QTDGLO,; 	   												//10
									BDX->BDX_TIPREG})													//11
							Else
								If BDX->( FieldPos("BDX_GLTXPG") ) > 0 .And. oBrwIte:FieldPos("BDX_GLTXPG") > 0 .And.;
										BDX->( FieldPos("BDX_VLRGTX") ) > 0 .And. oBrwIte:FieldPos("BDX_VLRGTX") > 0
									AaDd(aItensGlo,{oBrwIte:FieldGet("BDX_SEQUEN",nInd),;
										If(BDX->BDX_ACAO="3",(If(BDX->BDX_VLRAPR <= oBrwIte:FieldGet("BDX_VLRPAG",nInd),BDX->BDX_VLRAPR,oBrwIte:FieldGet("BDX_VLRPAG",nInd)) ) ,oBrwIte:FieldGet("BDX_VLRPAG",nInd)),;
										If(BDX->BDX_ACAO="3",(If(BDX->BDX_VLRAPR <= oBrwIte:FieldGet("BDX_VLRPAG",nInd),0,oBrwIte:FieldGet("BDX_VLRGLO",nInd)) ) ,oBrwIte:FieldGet("BDX_VLRGLO",nInd)),;
										oBrwIte:FieldGet("BDX_GLTXPG",nInd),;
										oBrwIte:FieldGet("BDX_VLRGTX",nInd),;
										0,;
										Acao(oBrwIte, nInd),;
										"1",;
										"",;
										0,;
										BDX->BDX_TIPREG})
								Else
									AaDd(aItensGlo,{oBrwIte:FieldGet("BDX_SEQUEN",nInd),;
										oBrwIte:FieldGet("BDX_VLRPAG",nInd),;
										oBrwIte:FieldGet("BDX_VLRGLO",nInd),;
										"0",;
										0,;
										0,;
										Acao(oBrwIte, nInd),;
										"1",;
										"",;
										0,;
										BDX->BDX_TIPREG})
								EndIf
							EndIf
							nLin++
							BDX->(DbSkip())
						Enddo

						// Atualiza o nivel de autorização no BD6 para viabilizar a valorização em niveis que dependem do BD6_NIVAUT.
						cNivelAut := ""
						cChvNiv   := ""
						If oBrwIte:FieldGet("BDX_ACAO",nInd) == "2"  // Apenas se for autorizado.
							// Se existir nivel de autorização, gravo ele na guia.
							BD6->( dbSetorder(01) )
							If BD6->( dbSeek(xFilial("BD6")+cCodOpe+cCodLDP+cCodPEG+cNumero+cOriMov+;
									oBrwIte:FieldGet("BDX_SEQUEN",nInd)+oBrwIte:FieldGet("BDX_CODPAD",nInd)+oBrwIte:FieldGet("BDX_CODPRO",nInd)) )

								// Posiciona o usuario.
								BA1->(DbSetorder(2))
								BA1->( dbSeek(xFilial("BA1")+BD6->(BD6_CODOPE+BD6_CODEMP+BD6_MATRIC+BD6->BD6_TIPREG)) )

								// Cria matriz com dados do usuario.
								aDadUsr := PLSA090USR(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),BA1->BA1_DATNAS,Time(),,.F.,.T.,.F.)
								aDadUsr := PLSGETUsr()

								// Executa verificacoes de direitos do usuario para obter o nivel de elegibilidade.
								aRetAutp := PLSAUTP(BD6->BD6_DATPRO,;
									Time(),;
									oBrwIte:FieldGet("BDX_CODPAD",nInd),;
									oBrwIte:FieldGet("BDX_CODPRO",nInd),;
									BD6->BD6_QTDPRO,;
									aDadUsr,;
									BD6->( Recno() ),;
									{},;
									"1",;
									.F.,;
									"",;
									.T.,;
									NIL,;
									.F.,NIL,NIL,NIL,NIL,;
									nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
									nil,nil,nil,nil,.F.,nil,nil,nil,nil,;
									nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
									nil,.F.,.F.,nil,nil,nil,nil,nil,nil,;
									nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,.T.)

								If ValType(aRetAutp) == "A" .and. Len(aRetAutp) >= 4
									// Nao verifico se esta autorizado ou nao, neste caso, o que importa eh apenas o nivel.
									// Seja autorizado ou nao. O item foi reconsiderado, preciso do nivel apenas para o calculo da
									// Co-Participacao.
									// Isto foi necessario porque alguns niveis de co-participacao dependem do nivel de autorizacao
									// para funcionarem.
									BD6->( Reclock("BD6", .F.) )
									BD6->BD6_NIVAUT := aRetAutp[3]
									BD6->BD6_CHVNIV := aRetAutp[4]
									BD6->BD6_NIVCRI := ""

									lValoriza := .T.
									BD6->( MsUnlock() )
								Endif								
							Endif
						Endif
					Endif
				Endif
			Next
			BDX->(DbSetOrder(nOrdBDX))
			BDX->(DbGoTo(nRecBDX))

			If BDX->( FieldPos("BDX_CRIANA") ) > 0 .And. oBrwCri:FieldPos("BDX_CRIANA") > 0
				If !Empty( oBrwCri:FieldGet( "BDX_CRIANA",oBrwCri:Linha() ) )
					oBrwCri:Grava(aChave)
				EndIf
			EndIf
			
			If !lNaoHaAcao //para os itens que não houve nenhuma acão então nao podera mudar de fase
				If lAnaliAll // Caso todos tenham sido analisados eu posso mudar de fase

					//Se a origem é a Analise de Glosas, verifico quais procedimentos foram analisados, faço a alteração somente para os itens que passaram por analise.
					For nInd := 1 To Len(oBrwIte:aCols)
						//oBrwIte:aCols[nInd,nPosAcao])
						aadd(aSequen, oBrwIte:aCols[nInd,oBrwIte:PLRETPOS("BDX_SEQUEN")])
					Next nInd

					//caso o parâmetro MV_PLSCGMA esteja habilitado deve verificar se teve glosa manual anterior e deve "resgatar"
					If lGloMan
						aDadc := {}
						aDadc := PLSA500CRI(&(cAlias+"->"+cAlias+"_CODOPE"), &(cAlias+"->"+cAlias+"_CODLDP"), &(cAlias+"->"+cAlias+"_CODPEG"),&(cAlias+"->"+cAlias+"_NUMERO"),&(cAlias+"->"+cAlias+"_ORIMOV"), , , , aDadC, lGloMan)
						For nCont := 1 To Len(aDadc)
							BDX->(DbGoTo(aDadc[nCont,36]))

							If BDX->(Deleted()) 			//se o registro está deletado
								BDX->(RecLock("BDX",.F.))
								BDX->(DbRecall())           //restaura os registro removidos
								BDX->BDX_REGREC := ""
								BDX->(MsUnLock())
							EndIf

							aadd( aItensGlo, {BDX->BDX_SEQUEN, BDX->BDX_VLRPAG, BDX->BDX_VLRGLO, "0", 0, 0, BDX->BDX_ACAO, "1", 0} )
							aadd( aSequen,    BDX->BDX_SEQUEN)	
						Next nCont

						/*If Len(aDadc) > 0
							PLSXMUDFAS(cAlias,"3","",BCL->BCL_TIPGUI,ctod(""),.F.,"3",nil,nil,.T.,aItensGlo,nil,nil,nil,nil) //oBrwIte)
						EndIf*/
					EndIf
					
					PLSXMUDFAS(cAlias,"3","",BCL->BCL_TIPGUI,ctod(""),.F.,"3",nil,nil,.T.,aItensGlo,nil,nil,nil,oBrwIte,nil,nil,nil,nil,nil,nil,nil,;
							   nil,nil,nil,nil,nil,nil,nil,aSequen)
					
					//Chamamos a função de atualizar cabeçalho/itens, pois temos casos onde a guia tem procedimentos com glosas e outros não e caso não seja feita a chamada abaixo,
					//o sistema não muda a fase dos procedimentos que não possuem glosa, ficando o valor de cobrança errado, pois o procedimento que não tinha glosa, fica na fase 2 - Em Conferência.
					PLTOTGUIQR( {cCodOpe,cCodLDP,cCodPEG,cNumero,cOriMov}, BD6->BD6_TIPGUI, .T.)
					PLTOTPEGQR( {cCodOpe,cCodLDP,cCodPEG} )					
				EndIf

				//Revaloriza a guia se for o caso.
				If lValoriza .Or. lGlosado
					PLSA500RCB(cAlias,nReg,nOpc,{},.F.,lAnaGloCP)
				Endif

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Para guias estornadas, a mudanca de fase bloqueia a mesma após o termino ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If &(cAlias)->(FieldPos(cAlias+"_GUESTO")) > 0 .And. &(cAlias)->(FieldPos(cAlias+"_ESTORI")) > 0 .And. ;
						!Empty(&(cAlias+"->"+cAlias+"_GUESTO")) .And. &(cAlias+"->"+cAlias+"_ESTORI") == '0'
					BCL->(DbSetOrder(1))
					BCL->(MsSeek(xFilial("BCL")+BCI->(BCI_CODOPE+BCI_TIPGUI)))
					aFiles := Eval( { || PLSA500Fil(BCL->BCL_CODOPE,BCL->BCL_TIPGUI) } )
					PLSA500STA("3",&(cAlias+"->"+cAlias+"_CODOPE"),&(cAlias+"->"+cAlias+"_CODLDP"),&(cAlias+"->"+cAlias+"_CODPEG"),&(cAlias+"->"+cAlias+"_NUMERO"),&(cAlias+"->"+cAlias+"_ORIMOV"),aFiles,BCL->BCL_FUNGRV,K_Bloqueio,BCL->BCL_TIPGRV,BCL->BCL_ALIAS,GetNewPar("MV_PLGUIES","123"))
				Endif
			Endif

		End Transaction
	Endif

	if nRegBCI<>0
		PLSM190Pro(,,,,,,,,,,,.F.,.T.,nRegBCI)
	endIf

	If ExistBlock("PL500ACF")
		ExecBlock("PL500ACF", .F., .F., {BCL->BCL_TIPGUI, cCodOpe+cCodLDP+cCodPEG+cNumero+cOriMov, cAlias})
	EndIf

EndIf
RestArea(aArea)
SET KEY VK_F8 TO
SET KEY VK_F9 TO
SET KEY VK_F10 TO
SET KEY VK_F11 TO

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsVlTxAP ³ Autor ³ Alexander Santos      ³ Data ³ 02.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Para mostar o valor da taxa do apresentado do BD7          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsVlTxAP(nTp)
LOCAL nValor := 0
LOCAL aAreaBD6  := BD6->(GetArea())
DEFAULT nTp	 := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula valor															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BD7->( FieldPos( "BD7_VTXPAP" ) ) > 0 .And. BD7->( FieldPos( "BD7_VLRAPR" ) ) > 0
	BD6->( DbSetOrder(1) )
	If BD6->( MsSeek(xFilial("BD6")+BDX->(BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_SEQUEN+BDX_CODPAD+BDX_CODPRO) ) )
	   BD7->( DbSetOrder(1) )
	   If BD7->( MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) ) )
		   While !BD7->(Eof()) .And.	BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) =;
									   	BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
		        If Empty(BD6->BD6_SEQIMP)  // Verifica se trata de PTU
					If nTp == 0
						nValor := nValor + ( BD6->BD6_QTDPRO * BD7->BD7_VTXPAP )
					Else
						nValor := nValor + ( BD6->BD6_QTDPRO * BD7->BD7_VLRAPR )
					EndIf
				Else
					If nTp == 0
						nValor := nValor + BD7->BD7_VTXPAP
					Else
						nValor := nValor + BD7->BD7_VLRAPR
					EndIf
				EndIf
				BD7->( DbSkip() )
		   EndDo
   	   EndIf
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaurando os ponteiros da BD6 para não ocorrer o loop ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RestArea(aAreaBD6)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( nValor )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsVlTxPG ³ Autor ³ Alexander Santos      ³ Data ³ 02.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Para mostar o valor da taxa de pagamento do bd6			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsVlTxPG()
LOCAL nValor := 0
 If BD6->( FieldPos( "BD6_VLTXPG" ) ) > 0
	nValor := BD6->(Posicione("BD6",1,xFilial("BD6")+BDX->(BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_SEQUEN+BDX_CODPAD+BDX_CODPRO),"BD6_VLTXPG") )
 EndIf
Return(nValor)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA500COC³ Autor ³ Alexander Santos      ³ Data ³ 08.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Muda a cor do browse de criticas de  acordo com a linha 	  ³±±
±±³			 ³	do browse...    										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSA500Coc(nLinha,aHeaderEd,aColsEd,oBrw,oBrwIte,lFirst)
LOCAL nPos 		:= PLRETPOS("BDX_IMGCRI",aHeaderEd)
LOCAL cSta 		:= ""
LOCAL nI		:= 0
LOCAL lVerde 	:= .F.
LOCAL lAmarelo 	:= .F.
LOCAL lVermelho	:= .F.
LOCAL cSequen	:= oBrw:aCols[nLinha,PLRETPOS("BDX_SEQUEN",oBrw:aHeader)]
DEFAULT lFirst 	:= .F.

If BDX->(Fieldpos("BDX_GLACAO")) > 0
	If lFirst
		If oBrw:aCols[nLinha,PLRETPOS("BDX_GLACAO",oBrw:aHeader)] == "2" .And.;
			oBrw:aCols[nLinha,PLRETPOS("BDX_VLRGL2",oBrw:aHeader)] == 0
			cSta := "BR_VERDE"
		ElseIf oBrw:aCols[nLinha,PLRETPOS("BDX_GLACAO",oBrw:aHeader)] == "1"
			cSta := "BR_VERMELHO"
		ElseIf oBrw:aCols[nLinha,PLRETPOS("BDX_GLACAO",oBrw:aHeader)] == "2" .And.;
			oBrw:aCols[nLinha,PLRETPOS("BDX_VLRGL2",oBrw:aHeader)] > 0
			cSta := "BR_AMARELO"
		Endif
	Else
		If M->BDX_GLACAO == "2" .And. M->BDX_VLRGL2 == 0
			cSta := "BR_VERDE"
		ElseIf M->BDX_GLACAO == "1"
			cSta := "BR_VERMELHO"
		ElseIf M->BDX_GLACAO == "2" .And. M->BDX_VLRGL2 > 0
			cSta := "BR_AMARELO"
		Endif
	EndIf
Endif


If !Empty(cSta)
	aColsEd[nLinha,nPos] := cSta
EndIf

lVerde	 	:= aScan(oBrw:aCols, {|x| x[PLRETPOS("BDX_SEQUEN",oBrw:aHeader)] == cSequen .And.;
				x[PLRETPOS("BDX_IMGCRI",oBrw:aHeader)] == "BR_VERDE"  	}) > 0
lAmarelo 	:= aScan(oBrw:aCols, {|x| x[PLRETPOS("BDX_SEQUEN",oBrw:aHeader)] == cSequen .And.;
				x[PLRETPOS("BDX_IMGCRI",oBrw:aHeader)] == "BR_AMARELO"	}) > 0
lVermelho 	:= aScan(oBrw:aCols, {|x| x[PLRETPOS("BDX_SEQUEN",oBrw:aHeader)] == cSequen .And.;
				x[PLRETPOS("BDX_IMGCRI",oBrw:aHeader)] == "BR_VERMELHO" 	}) > 0

If lAmarelo
	cSta := "BR_AMARELO"
ElseIf	lVerde
	If lVermelho
		cSta := "BR_AMARELO"
	Else
		cSta := "BR_VERDE"
	EndIf
Else
	cSta := "BR_VERMELHO"
EndIf


For nI := 1 to Len(oBrwIte:aCols)
	If oBrwIte:aCols[nI,PLRETPOS("BDX_SEQUEN",oBrwIte:aHeader)] == oBrw:aCols[nLinha,PLRETPOS("BDX_SEQUEN",oBrw:aHeader)]
		If(oBrwIte:aCols[nI,PLRETPOS("BDX_ACAO",oBrwIte:aHeader)]) = ' '
			oBrwIte:aCols[nI,PLRETPOS("BDX_IMGSTA",oBrwIte:aHeader)] := cSta
		ElseIf(oBrwIte:aCols[nI,PLRETPOS("BDX_ACAO",oBrwIte:aHeader)]) = '2'
			oBrwIte:aCols[nI,PLRETPOS("BDX_IMGSTA",oBrwIte:aHeader)] := "BR_VERDE"
		ElseIf(oBrwIte:aCols[nI,PLRETPOS("BDX_ACAO",oBrwIte:aHeader)]) = '2'
			oBrwIte:aCols[nI,PLRETPOS("BDX_IMGSTA",oBrwIte:aHeader)] := "BR_VERMELHO"
		Endif
		Exit
	EndIf
Next nI

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA500COR³ Autor ³ Tulio Cesar           ³ Data ³ 13.06.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Muda a cor do browse de acordo com a linha do browse...    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSA500Cor(nLinha,aHeaderEd,aColsEd,oBrw,oBrwCri)
LOCAL nPos 	:= PLRETPOS("BDX_IMGSTA",aHeaderEd)
LOCAL cSta 	:= ""
LOCAL nI	:= 0

If (M->BDX_ACAO == "2" .Or. M->BDX_ACAO == "3").And. M->BDX_VLRGLO == 0
       cSta := "BR_VERDE"
ElseIf M->BDX_ACAO == "1" .Or. (M->BDX_ACAO == "3" .And. M->BDX_PERGLO == 0)
       cSta := "BR_VERMELHO"
ElseIf (M->BDX_ACAO == "2" .Or. M->BDX_ACAO == "3") .And. M->BDX_VLRGLO > 0
       cSta := "BR_AMARELO"
Endif

If M->BDX_ACAO == "1" .And. M->BDX_VLRGLO == 0
	M->BDX_VLRGLO := M->BDX_VLRBPR
EndIf

If !Empty(cSta)

	aColsEd[nLinha,nPos] := cSta
EndIf

For nI := 1 to Len(oBrwCri:aCols)
	If oBrwCri:aCols[nI,PLRETPOS("BDX_SEQUEN",oBrwCri:aHeader)] == oBrw:aCols[nLinha,PLRETPOS("BDX_SEQUEN",oBrw:aHeader)] .And.;
		!Empty(oBrwCri:aCols[nI,PLRETPOS("BDX_NIVEL",oBrwCri:aHeader)])
		oBrwCri:aCols[nI,PLRETPOS("BDX_IMGCRI",oBrwCri:aHeader)] := cSta
		oBrwCri:aCols[nI,PLRETPOS("BDX_CRIANA",oBrwCri:aHeader)] := '1'
	EndIf
Next nI

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA500WHE³ Autor ³ Tulio Cesar           ³ Data ³ 13.06.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exibe os detalhes da glosa...                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500WHE(cTipo)
LOCAL lRet

lRet := M->BDX_ACAO=="2" .Or. M->BDX_TIPGLO=="2"

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500RFS ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorno de fase...                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500RFS(cAlias,nReg,nOpc,cNil,lAllPeg,lWeb)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cFase     := &(cAlias+"->"+cAlias+"_FASE")
LOCAL cSituac   := &(cAlias+"->"+cAlias+"_SITUAC")
LOCAL dDatPro   := &(cAlias+"->"+cAlias+"_DATPRO")
LOCAL cCodOpe   := &(cAlias+"->"+cAlias+"_CODOPE")
LOCAL cCodLDP   := &(cAlias+"->"+cAlias+"_CODLDP")
LOCAL cCodPEG   := &(cAlias+"->"+cAlias+"_CODPEG")
LOCAL cNumero   := &(cAlias+"->"+cAlias+"_NUMERO")
LOCAL cOriMov   := &(cAlias+"->"+cAlias+"_ORIMOV")
LOCAL cOldAlias := Alias()
LOCAL nOldRecno := Recno()
LOCAL nOldIndex := IndexOrd()
LOCAL cChaveBDH := ""
LOCAL cSQL 		:= ""
LOCAL nOrdBDH   := 0
LOCAL nRecBDH   := 0
LOCAL nOrdBD6   := 0
LOCAL nRecBD6   := 0
LOCAL nRegBCI   := BCI->(Recno())
DEFAULT lAllPeg := .F.
DEFAULT lWeb	:= .F.  //Se Mudança de Fase pela Digitação de Guias pelo Portal Prestador

If lWeb .or. PLVLDBLQCO(dDataBase, {"PLS005"}, .T.) //se a data do sistema esta no periodo bloqueado pela contabilidade, não pode executar a ação

If PLSVERCCBG(&(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+;
              &(cAlias+"->"+cAlias+"_TIPREG"),&(cAlias+"->"+cAlias+"_ANOPAG"),&(cAlias+"->"+cAlias+"_MESPAG"),&(cAlias+"->"+cAlias+"_SEQPF"))
   If ! lAllPeg
    	Help("",1,"PLSA500001")
   Endif
   Return(.F.)
Endif
__lManunt := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se é permitido retorno de fase Guia de reembolso                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cFase <> '4' .And. &(cAlias)->(FieldPos(cAlias+"_TIPGUI")) > 0 .And. &(cAlias+"->"+cAlias+"_TIPGUI")=="04"
	Help( ,, 'HELP',,"Nao é permitido retorno de fase de Guia de Reembolso, já faturada!", 1, 0)
	Return(.F.)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Veririfica se registro a valida para mudanca de fase...                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! ( ( cFase $ "2,3" ) .And. ( cSituac $ "1" ) )
   If ! lAllPeg
      Help("",1,"PLSA500FS2")
   Endif
   Return(.F.)
Endif

If &(cAlias)->(FieldPos(cAlias+"_SEQEST")) > 0 .and. !Empty( &(cAlias+"->"+cAlias+"_SEQEST") )
  If ! lAllPeg
      Help("",1,"PLSA500024")
  Endif
  Return(.F.)
Endif

If &(cAlias)->(FieldPos(cAlias+"_PODRFS")) > 0 .and. &(cAlias+"->"+cAlias+"_PODRFS") == '0'
  If ! lAllPeg
      Help("",1,"PLSA500033")
  Endif
  Return(.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Confirma a mudanca de fase...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If     cFase $ "2,3" .And. If(lAllPeg .OR. lWeb,.T.,MsgYesNo(STR0057)) //"Confirma o retorno de fase para 'Digitacao'"
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Ponto de Entrada antes do retorno de fase								³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ExistBlock("PLS500ARF")
		  lRet := ExecBlock("PLS500ARF",.F.,.F.,{BCL->BCL_TIPGUI,cAlias,cCodOpe,cCodLDP,cCodPEG,cNumero,cOriMov})

		  If !lRet
		  	Return(.T.)
		  EndIf

	   EndIf
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Fase																		³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       PLSXMUDFAS(cAlias,"3","",BCL->BCL_TIPGUI,ctod(""),.F.,"1")

       BDU->(DbSetOrder(2))
       While BDU->(MsSeek(xFilial("BDU")+cCodOpe+cCodLDP+cCodPEG+cNumero+cOriMov))
             BDU->(RecLock("BDU",.F.))
             BDU->(DbDelete())
             BDU->(MsUnLock())
       Enddo

       BDX->(DbSetOrder(3))
       While BDX->(MsSeek(xFilial("BDX")+cCodOpe+cCodLDP+cCodPEG+cNumero+cOriMov))
             BDX->(RecLock("BDX",.F.))
             BDX->(DbDelete())
             BDX->(MsUnLock())
       Enddo

       cChaveBDH := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+;
                     &(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+;
                     &(cAlias+"->"+cAlias+"_ANOPAG")+&(cAlias+"->"+cAlias+"_MESPAG")+;
                     &(cAlias+"->"+cAlias+"_SEQPF")


   	   nOrdBDH   := BDH->(IndexOrd())
	   nRecBDH   := BDH->(Recno())
	   nOrdBD6   := BD6->(IndexOrd())
	   nRecBD6   := BD6->(Recno())

       BDH->(DbSetOrder(3))
       If BDH->(DbSeek(xFilial("BDH")+cChaveBDH))
          PLSM180Del() //Se esta consolidado exclui todos as ligacoes de eventos relativos a esta consolidacao
          BDH->(RecLock("BDH",.F.)) //Exclui a consolidacao referente a guia atual e a outras que estajam ligadas
          BDH->(DbDelete())
          BDH->(MsUnLock())
       Endif

       BDH->(DbSetOrder(nOrdBDH))
	   BDH->(DbGoTo(nRecBDH))
       BD6->(DbSetOrder(nOrdBD6))
	   BD6->(DbGoTo(nRecBD6))

       If ExistBlock("PLS500RF")
          ExecBlock("PLS500RF",.F.,.F.,{BCL->BCL_TIPGUI,cAlias,cCodOpe,cCodLDP,cCodPEG,cNumero,cOriMov})
       Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lAllPeg
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura alias...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty(cOldAlias)
   DbSelectArea(cOldAlias)
   DbGoTo(nOldRecno)
   DbSetOrder(nOldIndex)
Endif
if nRegBCI<>0
	PLSM190Pro(,,,,,,,,,,,.F.,.T.,nRegBCI)
endIf
	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500GVR ³ Autor ³ Tulio Cesar       ³ Data ³ 15.03.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gatilho do campo BD6_VLRMAN...                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500GVR

Return(.T.)


Function PLSA500VDD
LOCAL lRet := .T.

//Retirado em funcao que agora e possivel reconsiderar 0 %

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500AJU ³ Autor ³ Tulio Cesar       ³ Data ³ 18.09.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de estorno de guias.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500AJU(cAlias,nReg,nOpc)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cCpoSta   := &(cAlias+"->"+cAlias+"_FASE")
LOCAL cCpoSit   := &(cAlias+"->"+cAlias+"_SITUAC")
LOCAL cTipGui   := &(cAlias+"->"+cAlias+"_TIPGUI")
LOCAL cCodOpe   := &(cAlias+"->"+cAlias+"_CODOPE")
LOCAL nOpca
LOCAL aRetorno
LOCAL nFor
LOCAL aProxAno
LOCAL aCampos   := {}
LOCAL cFunCpo
LOCAL cTipCpo
LOCAL aAlter    := {}
LOCAL nOrdBCL   := BCL->(IndexOrd())
LOCAL nRecBCL   := BCL->(Recno())
LOCAL aPar

__lManunt := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa posicao do layout da guia...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BCL->BCL_TIPGUI <> cTipGui
   BCL->(DbSetOrder(1))
   BCL->(MsSeek(xFilial("BCL")+cCodOpe+cTipGui))
Endif

cFunCpo   := BCL->BCL_FUNACP
cTipCpo   := BCL->BCL_TIPACP
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa parametrizacao do ajuste no layout da guia...                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cFunCpo)
   Help("",1,"PLSA500ES1")
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Somente guias ativas e faturadas podem ser estornadas...                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! ( cCpoSta == "4" .And. cCpoSit == "1" )
   Help("",1,"PLSA500EST")
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Determina os campos que serao analisados...                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPar := {cTipGui}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa a funcao do layout...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipCpo == "1"
   cMacro   := AllTrim(cFunCpo)
   aCampos := &(cMacro)(aPar,,,)
Else
   aCampos := ExecBlock(cFunCpo,.F.,.F.,aPar)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa o PLSA500MOV passando o parametro de ajuste...                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLSA500MOV(cAlias,nReg,K_Ajuste,{},aCampos)

BCL->(DbSetOrder(nOrdBCL))
BCL->(DbGoTo(nRecBCL))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500PES ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa um guia dentro de um PEG...                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500PES(cAlias,nReg,nOpc)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg
LOCAL cCadastro := STR0058                                                           //"Pesquisar uma Guia"
LOCAL bOK       := {|| oDlg:End() }
LOCAL bCancel   := {|| oDlg:End() }
LOCAL cNumGuia	:= Space( TamSX3("BE4_NUMERO")[1] )
LOCAL cNomUsr   := Space( TamSX3("BA1_NOMUSR")[1] )
LOCAL cNumImp	:= Space( TamSX3("BE4_NUMIMP")[1] )
LOCAL cNuNuAut	:= Space( TamSX3("BEA_ANOAUT")[1]+TamSX3("BEA_MESAUT")[1]+TamSX3("BEA_NUMAUT")[1] )
LOCAL _cSenha   := Space(Len(&(cAlias+"->"+cAlias+"_SENHA")))
LOCAL oPesquisa
LOCAL oNil
LOCAL cNil := ""
LOCAL oFolder
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define dialogo...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008.2,008.3 TO 023,060 OF GetWndDefault()
odlg:nwidth    := 603
odlg:ntop      := 217
odlg:nleft     := 100

@ 034,003 FOLDER oFolder SIZE 290,069 OF oDlg PIXEL PROMPTS  STR0059+" <F5>",; //"Numero da Guia"
                                                              STR0060+" <F6>",; //"Nome do usuario"
                                                              STR0061+" <F7>",; //"Senha da Guia"
                                                              STR0062+" <F8>",; //"Numero Impresso"
                                                              STR0063+" <F12>" //"Nr Autor./Liber."
ofolder:nwidth := 580
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura Keys...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey(VK_F5, {|| oFolder:SetOption(1) })
SetKey(VK_F6, {|| oFolder:SetOption(2) })
SetKey(VK_F7, {|| oFolder:SetOption(3) })
SetKey(VK_F8, {|| oFolder:SetOption(4) })
SetKey(VK_F12,{|| oFolder:SetOption(5) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder Numero da Movimentacao...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 015,005 SAY STR0064 SIZE 100,010 PIXEL OF oFolder:aDialogs[1] //"Numero da Guia      :"
@ 013,075 MSGET oPes01 VAR cNumGuia PICTURE "@!" VALID PLSA500LOC("1",cAlias,BCI->BCI_CODOPE,BCI->BCI_CODLDP,BCI->BCI_CODPEG,cNumGuia,nil) SIZE 035,010 PIXEL OF oFolder:aDialogs[1]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder Numero da Movimentacao...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 015,005 SAY STR0065 SIZE 100,010 PIXEL OF oFolder:aDialogs[2] //"Nome do Usuario     :"
@ 013,075 MSGET oPes01 VAR cNomUsr PICTURE "@!" VALID PLSA500LOC("2",cAlias,BCI->BCI_CODOPE,BCI->BCI_CODLDP,BCI->BCI_CODPEG,nil,cNomUsr,nil) SIZE 100,010 PIXEL OF oFolder:aDialogs[2]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder Senha...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 015,005 SAY STR0066 SIZE 100,010 PIXEL OF oFolder:aDialogs[3] //"Senha               :"
@ 003,075 MSGET oPes01 VAR _cSenha  PICTURE "@!" VALID PLSA500LOC("3",cAlias,BCI->BCI_CODOPE,BCI->BCI_CODLDP,BCI->BCI_CODPEG,nil,nil,_cSenha) SIZE 035,010 PIXEL OF oFolder:aDialogs[3]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder Numero do Impresso                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 015,005  SAY STR0067 SIZE 100,010 PIXEL OF oFolder:aDialogs[4] //"Numero do Impresso  :"
@ 013,075 MSGET oPes01 VAR cNumImp  PICTURE "@!" VALID PLSA500LOC("4",cAlias,BCI->BCI_CODOPE,BCI->BCI_CODLDP,BCI->BCI_CODPEG,nil,nil,nil,cNumImp) SIZE 070,010 PIXEL OF oFolder:aDialogs[4]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa de autorizacao                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 015,005 SAY 	STR0068 SIZE 100,010 PIXEL OF oFolder:aDialogs[5] //"Nr Autorizacao/Liberacao :"
@ 013,075 MSGET oPes12 VAR cNuNuAut PICTURE "@!"  VALID PLSA500LOC("5",cAlias,BCI->BCI_CODOPE,BCI->BCI_CODLDP,BCI->BCI_CODPEG,nil,nil,nil,cNuNuAut) SIZE 100,010 PIXEL OF oFolder:aDialogs[5]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa dialogo...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desativa keys...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET KEY VK_F5 TO
SET KEY VK_F6 TO
SET KEY VK_F7 TO
SET KEY VK_F8 TO
SET KEY VK_F12 TO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500LOC ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Localiza o PEG                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSA500LOC(cTipo,cAlias,cCodOpe,cCodLDP,cCodPEG,cNumGuia,cNomUsr,_cSenha,cNumImp)
LOCAL lRet    := .T.
LOCAL cSQL    := ""
LOCAL cTipGui := ""
LOCAL cNumero := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ numero da guia...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If     cTipo == "1" .And. ! Empty(cNumGuia)
       If cTipo == "1"
          cNumGuia := StrZero(Val(cNumGuia),Len(cNumGuia))
       Endif

       DbSelectArea(cAlias)
       DbSetOrder(1)
       lRet := MsSeek(xFilial(cAlias)+cCodOpe+cCodLDP+cCodPeg+cNumGuia)

       If ! lRet
          Help("",1,"PLSA500LOC")
       Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ nome do usuario...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTipo == "2" .And. ! Empty(cNomUsr)
       cSQL := "SELECT R_E_C_N_O_ AS REG FROM "+RetSQLName(cAlias)+" WHERE "
       cSQL += cAlias+"_FILIAL = '"+xFilial(cAlias)+"' AND "
       cSQL += cAlias+"_CODOPE = '"+cCodOpe+"' AND "
       cSQL += cAlias+"_CODLDP = '"+cCodLDP+"' AND "
       cSQL += cAlias+"_CODPEG = '"+cCodPeg+"' AND "
       cSQL += cAlias+"_NOMUSR LIKE '"+AllTrim(cNomUsr)+"%' AND "
       cSQL += "D_E_L_E_T_ = ''"

       PLSQUERY(cSQL,"PLSA500LOC")

       If ! PLSA500LOC->(Eof())
          lRet := .T.
          DbSelectArea(cAlias)
          DbGoTo(PLSA500LOC->REG)
       Else
          lRet := .F.
          Help("",1,"PLSA500LOC")
       Endif

       PLSA500LOC->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ senha...                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTipo == "3" .And. ! Empty(_cSenha)
       cSQL := "SELECT R_E_C_N_O_ AS REG FROM "+RetSQLName(cAlias)+" WHERE "
       cSQL += cAlias+"_FILIAL = '"+xFilial(cAlias)+"' AND "
       cSQL += cAlias+"_CODOPE = '"+cCodOpe+"' AND "
       cSQL += cAlias+"_CODLDP = '"+cCodLDP+"' AND "
       cSQL += cAlias+"_CODPEG = '"+cCodPeg+"' AND "
       cSQL += "( "+cAlias+"_SENHA = '"+_cSenha+"' OR "+cAlias+"_NRAOPE = '"+_cSenha+"' ) AND "
       cSQL += "D_E_L_E_T_ = ''"

       PLSQUERY(cSQL,"PLSA500LOC")

       If ! PLSA500LOC->(Eof())
          lRet := .T.
          DbSelectArea(cAlias)
          DbGoTo(PLSA500LOC->REG)
       Else
          lRet := .F.
          Help("",1,"PLSA500LOC")
       Endif

       PLSA500LOC->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ numero impresso...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTipo == "4" .And. ! Empty(cNumImp)
       cSQL := "SELECT R_E_C_N_O_ AS REG FROM "+RetSQLName(cAlias)+" WHERE "
       cSQL += cAlias+"_FILIAL = '"+xFilial(cAlias)+"' AND "
       cSQL += cAlias+"_CODOPE = '"+cCodOpe+"' AND "
       cSQL += cAlias+"_CODLDP = '"+cCodLDP+"' AND "
       cSQL += cAlias+"_CODPEG = '"+cCodPeg+"' AND "
       cSQL += " ( "+cAlias+"_NUMIMP = '"+StrZero(val(cNumImp),Len(cNumImp))
	   cSQL +=   "' OR "+cAlias+"_NUMIMP = '"+cNumImp+"' OR "+cAlias+"_NUMIMP LIKE '%"+AllTrim(cNumImp)+"%' ) AND "
       cSQL += "D_E_L_E_T_ = ''"

       PLSQUERY(cSQL,"PLSA500LOC")

       If ! PLSA500LOC->(Eof())
          lRet := .T.
          DbSelectArea(cAlias)
          DbGoTo(PLSA500LOC->REG)
       Else
          lRet := .F.
          Help("",1,"PLSA500LOC")
       Endif

       PLSA500LOC->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ numero impresso...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTipo == "5" .And. ! Empty(cNumImp)

	BEA->(DbSetOrder(1)) //BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT
    lRet := BEA->(MsSeek( xFilial("BEA")+cCodOpe+alltrim(cNumImp)))
    If lRet
       	cCodLDP := BEA->BEA_CODLDP
		cCodPEG := BEA->BEA_CODPEG
		cTipGui := BEA->BEA_TIPGUI
		cNumero := BEA->BEA_NUMGUI

		DbSelectArea(cAlias)
		DbSetOrder(1)
		If !MsSeek( xFilial(cAlias)+cCodOpe+cCodLDP+cCodPEG+cNumero )
    		Help("",1,"PLSA500LOC")
			lRet := .F.
    	Endif
    Else
          Help("",1,"PLSA500LOC")
    Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500FAM ³ Autor ³ Tulio Cesar       ³ Data ³ 13.05.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500FAM(cAlias,nReg,nOpc)
LOCAL cMatricUsr
LOCAL nRecBA1    := BA1->(Recno())
LOCAL nOrdBA1    := BA1->(IndexOrd())
LOCAL nRecBA3    := BA3->(Recno())
LOCAL nOrdBA3    := BA3->(IndexOrd())
LOCAL bRest      := { || BA1->(DbSetOrder(nOrdBA1)), BA1->(DbGoTo(nRecBA1)), BA3->(DbSetOrder(nOrdBA3)), BA3->(DbGoTo(nRecBA3)) }

If Type("M->"+cAlias+"_USUARI") <> "C"
   Conout(STR0069+" cAlias ["+cAlias+"]") //"Passagem de parametro invalida na funcao PLSA500FAM."
   cMatricUsr := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
Else
   cMatricUsr := &("M->"+cAlias+"_USUARI")
Endif

BA1->(DbSetOrder(2))
If BA1->(MsSeek(xFilial("BA1")+cMatricUsr))
   PLSA260MOV("BA1",BA1->(Recno()),K_Visualizar)
Else
   Help("",1,"PLSA500007")
Endif

Eval(bRest)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500UOI ³ Autor ³ Tulio Cesar       ³ Data ³ 08.02.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ 													          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500UOI(cAlias)
LOCAL aRetIntEve := PLSA235(.F.,"",.T.)
LOCAL dDatPro    := &("M->"+cAlias+"_DATPRO")

If Empty(dDatPro)
   dDatPro := dDataBase
Endif

If aRetIntEve[1]
   &("M->"+cAlias+"_USUARI") := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)

   PLSA090USR(&("M->"+cAlias+"_USUARI"),dDatPro,&("M->"+cAlias+"_HORPRO"),cAlias)
   lRefresh := .T.
Else
   If Len(aRetIntEve) >= 2 .And. Len(aRetIntEve[2]) > 0
   		PLSMOVCRI("2",{},aRetIntEve[2])
   Endif
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500RPG ³ Autor ³ Tulio Cesar       ³ Data ³ 08.02.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Revaloriza o pagamento para uma guia ja faturada.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500RPG(cAlias,nReg,nOpc,aFileds,lMsg,nDifUs,nVlrDifUs)
LOCAL cChaveGui  := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
LOCAL cLocalExec := "2" //processamento de contas...
LOCAL aRet		 	:= {}
LOCAL lRet       := .F.
LOCAL lExec			:= .T.
LOCAL lExsRC	 	:= .F.
DEFAULT lMsg      := .T.
DEFAULT aFileds   := {}
DEFAULT nDifUs    := 0
DEFAULT nVlrDifUs := 0

If PLVLDBLQCO(dDataBase, {"PLS005"}, lMsg) //se a data do sistema esta no periodo bloqueado pela contabilidade, não pode executar a ação

If ExistBlock("PLSREVAL")
	lExec := ExecBlock("PLSREVAL",.F.,.F.,{'2',cChaveGui,cAlias})
EndIf

If lExec .And. &(cAlias+"->"+cAlias+"_FASE") <> "3" .Or. ;
   &(cAlias+"->"+cAlias+"_SITUAC") <> "1"
     If lMsg
        Help("",1,"PLSA500008")
     Endif
Else
	//Tenho que verificar se na BD7 tenho algum procedimento com redução de custo aplicado, pois hoje, o sistema revalora, mas não apaga BD7_REDCUS
	lExsRC := IIF (!IsInCallStack('PLSA175RGR'), PLSVRDRPY(cChaveGui,"1", .F.), .F.)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pede confirmacao...                                                      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lExec .And. ! lMsg .Or. MsgYesNo(STR0070) //"Deseja revalorizar pagamento ?"
		
		IF lExsRC 
			cMsg := STR0285 + CRLF
			cMsg += STR0338  
			cMsg += STR0339 + CRLF
			cMsg += STR0340
			IF !(MsgYesNo(cMsg))
		  		Return (lRet := .F.)
		  	ENDIF	
		ENDIF
		
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ A rotina somente pode ser executada se a guia ja estiver faturada...     ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If FindFunction("PLS720ZCB")
         PLS720ZCB("2",cChaveGui,cAlias)
      Endif

      aRet := PLSA720EVE(BCL->BCL_TIPGUI,BCL->BCL_GUIREL,lMsg,;
                          &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ANOPAG"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_MESPAG"),;
                          BCL->BCL_ALIAS,cChaveGui,{},cLocalExec,{},.F.,.T.,nil,nil,.T.,nDifUs,nVlrDifUs)

      If ExistBlock("PLSREVPC")
         ExecBlock("PLSREVPC",.F.,.F.,{BCL->BCL_TIPGUI,cLocalExec,.T.,.F.})
      Endif

			//Atualizo o BD7_RedCus para vazio, para que possa ser reduzido novamente o seu custo	
			PLSVRDRPY(cChaveGui, "2", IsInCallStack('PLSA175RGR'))	
			   
      If aRet[1]
         lRet := .T.
         If lMsg
            MsgInfo(STR0071) //"Revalorizacao de pagamento concluida."
         Endif
      Endif
   Endif
Endif
Else
	
	lRet := .F.
	
EndIf  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500RCB ³ Autor ³ Tulio Cesar       ³ Data ³ 13.05.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Revaloriza a cobrança para uma guia ja paga                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500RCB(cAlias,nReg,nOpc,aFields,lMsg,lAnaGloCP)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cChaveGui  := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
LOCAL cLocalExec := "2" //processamento de contas...
LOCAL aRet       := {}
LOCAL lRet 		 := .F.
LOCAL lExec			:= .T.
LOCAL cChaveLib  := ""
LOCAL cNumLib	 := ""
LOCAL lGuiHoRe   := .F.

DEFAULT aFields  := {}
DEFAULT lMsg     := .T.

If PLVLDBLQCO(dDataBase, {"PLS005"}, lMsg) //se a data do sistema esta no periodo bloqueado pela contabilidade, não pode executar a ação

If ExistBlock("PLSREVAL")
	lExec := ExecBlock("PLSREVAL",.F.,.F.,{'1',cChaveGui,cAlias})
EndIf

If lExec .And. ! &(cAlias+"->"+cAlias+"_FASE") $ "3,4" .Or. &(cAlias+"->"+cAlias+"_SITUAC") <> "1" .Or. ;
   PLSVERCCBG(&(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+;
              &(cAlias+"->"+cAlias+"_TIPREG"),&(cAlias+"->"+cAlias+"_ANOPAG"),&(cAlias+"->"+cAlias+"_MESPAG"),;
              &(cAlias+"->"+cAlias+"_SEQPF"))
     If lMsg
        Help("",1,"PLSA500009")
     Endif
Else
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pede confirmacao...                                                      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lExec .And. ! lMsg .Or. MsgYesNo(STR0072) //"Deseja revalorizar cobrança ?"
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	  //³ Monta o numero da liberacao com base na guia
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	  If cAlias == 'BE4'
	  	lGuiHoRe := .T.
	  EndIf
	  If (cAlias)->(FieldPos(cAlias+"_NRLBOR")) > 0
		  cNumLib := (cAlias)->&(cAlias+"_NRLBOR")
	  Else
	  	CoNout("Campo nao encontrado ["+cAlias+"_NRLBOR]")
	  EndIf
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	  //³ Retorna chave da liberacao
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	  cChaveLib := PLSCTLIB( cNumLib,lGuiHoRe )
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ A rotina somente pode ser executada se a guia ja estiver paga            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If FindFunction("PLS720ZCB")
         PLS720ZCB("1",cChaveGui,cAlias)
      Endif

      aRet := PLSA720EVE(BCL->BCL_TIPGUI,BCL->BCL_GUIREL,lMsg,;
                          &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ANOPAG"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_MESPAG"),;
                          BCL->BCL_ALIAS,cChaveGui,{},cLocalExec,{},.T.,.F.,,,,,,,,,,,cChaveLib,,,,lAnaGloCP)

      If ExistBlock("PLSREVPC")
         ExecBlock("PLSREVPC",.F.,.F.,{BCL->BCL_TIPGUI,cLocalExec,.F.,.T.})
      Endif

      If aRet[1]
         lRet := .T.
         If lMsg
            MsgInfo(STR0073) //"Revalorizacao de cobrança concluida."
         Endif
      Endif
   Endif
Endif
Else

	lRet := .F.

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ValidaTabelaBW ³ Autor ³ Tulio Cesar   ³ Data ³ 16.05.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ 									                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidaTabelaBW(cMotBlo,cDesBlo)
LOCAL lRet := .F.

SX5->(DbSetOrder(1))
lRet := SX5->(DbSeek(xFilial("SX5")+"BW"+cMotBlo))

If lRet
   cDesBlo := X5Descri()
Else
   Help("",1,"RECNO")
Endif

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500VAG ³ Autor ³ Tulio Cesar       ³ Data ³ 10.08.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se todos os itens criticados foram analisados     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500VAG(oBrwIte,oBrwCri, lAllOk)
LOCAL nFor := 0
LOCAL lOK  := .T.
LOCAL nPosAca := PLRETPOS("BDX_GLACAO",oBrwCri:aHeader)
LOCAL nPosSeq := PLRETPOS("BDX_SEQUEN",oBrwCri:aHeader)
LOCAL nPosNiv := PLRETPOS("BDX_NIVEL" ,oBrwCri:aHeader)
LOCAL cBlqScan  := '{|x|  Empty(x[nPosAca]) .And. x[nPosSeq]==oBrwIte:FieldGet("BDX_SEQUEN",nFor) .And. !Empty(x[nPosNiv]) }'
LOCAL cBlqScan2 := '{|x| !Empty(x[nPosAca]) .And. x[nPosSeq]==oBrwIte:FieldGet("BDX_SEQUEN",nFor) .And. !Empty(x[nPosNiv]) }'  //Alterado para possibilitar o usuario gravar parte da analise e sair da tela
LOCAL nOkAn		:= 0

DEFAULT lAllOk	:= .T.
lAllOk := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Macro conforme a existencia de campos
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nPosAca==0
	cBlqScan := '{|x| x[nPosSeq]==oBrwIte:FieldGet("BDX_SEQUEN",nFor) .And. !Empty(x[nPosNiv]) }'
EndIf

If nPosSeq==0
	cBlqScan := '{|x| !Empty(x[nPosNiv]) }'
EndIf

If nPosNiv==0
	cBlqScan := '{|x| }'
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Validacao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nPosSeq > 0
	For nFor := 1 To Len(oBrwIte:aCols)
		lOK := .T.
		If Empty(oBrwIte:FieldGet("BDX_ACAO",nFor))

			If aScan(oBrwCri:aCols, {|x| x[nPosSeq] == oBrwIte:FieldGet("BDX_SEQUEN",nFor) }) > 0
				lOK := aScan(oBrwCri:aCols, &cBlqScan ) == 0
			Else
				lOK := aScan(oBrwCri:aColsNoFil	, &cBlqScan ) == 0
			EndIf
		Endif

		If !lOK
			lAllOk := .F.
		Else
			nOkAn ++
		EndIf
	Next
EndIf
If nOkAn == 0 // caso 	nenhuma tenha sido analisada nao deixa salvar, apenas uma analisada, eu posso fazer a pergunta se deseja salvar e continuar posteriormente
	Help("",1,"PLSA500034")
	lOK := .F.
ElseIf !lAllOk // se nao foram todos analisados pergunto se quer salvar para concluir posteriormente sem mudar de fase
	If !MsgYesNo(STR0317) //"Não foram analisados todos os itens, deseja salvar para continuar posteriormente?"
		lOK := .F.
	Else
		lOK := .T.
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(lOK)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500RCP ³ Autor ³ Tulio Cesar       ³ Data ³ 13.05.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Revaloriza a cobrança e pagto de uma guia                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500RCP(cAlias,nReg,nOpc,aFileds,lMsg,lRevPag,lWeb)
LOCAL cChaveGui  := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
LOCAL cLocalExec := "2" //processamento de contas...
LOCAL aRet       := {}
LOCAL lRet 		 := .F.
LOCAL lExec		:= .T. //Executa revalorizacao ? .T. Sim, .F. Nao
LOCAL cChaveLib  := ""
LOCAL cNumLib	 := ""
LOCAL lGuiHoRe   := .F.
LOCAL lExsRC 		:= .F.
Local cMsg			:= ""

DEFAULT lMsg     := .T.
DEFAULT aFileds	 := {}
DEFAULT lRevPag  := .T.
Default lWeb		:= .F.

If lWeb .or. PLVLDBLQCO(dDataBase, {"PLS005"}, lMsg) //se a data do sistema esta no periodo bloqueado pela contabilidade, não pode executar a ação

	If ExistBlock("PLSREVAL")
		lExec := ExecBlock("PLSREVAL",.F.,.F.,{'0',cChaveGui,cAlias})
	EndIf

	If lExec .And. &(cAlias+"->"+cAlias+"_FASE") <> "3" .Or. &(cAlias+"->"+cAlias+"_SITUAC") <> "1" .Or. ;
			PLSVERCCBG(&(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+;
			&(cAlias+"->"+cAlias+"_TIPREG"),&(cAlias+"->"+cAlias+"_ANOPAG"),&(cAlias+"->"+cAlias+"_MESPAG"),;
			&(cAlias+"->"+cAlias+"_SEQPF"))
		If lMsg
			Help("",1,"PLSA500011")
		Endif
	Else
		lExsRC := IIF (!IsInCallStack('PLSA175RGR'), PLSVRDRPY(cChaveGui,"1", .F.), .F.) //Verifico se em algumas das BD7 tenho Reduçãod e custo, para alertar
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pede confirmacao...                                                      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lExec .And. ! lMsg .Or. MsgYesNo(STR0074) //"Deseja revalorizar cobrança e pagamento ?"
   				
			IF lExsRC
				cMsg := STR0285 + CRLF
				cMsg += STR0338
				cMsg += STR0339 + CRLF
				cMsg += STR0340
				IF !(MsgYesNo(cMsg))//Atenção! Nesta guia tem procedimentos que estão com Redução de Custo. Ao revalorar, voltarão aos valores padrões e será necessário reaplicar a Redução de Custos. Deseja Continuar?"))
					Return lRet
				ENDIF
			ENDIF
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	  //³ Monta o numero da liberacao com base na guia
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If cAlias == 'BE4'
				lGuiHoRe := .T.
			EndIf

			If FieldPos(cAlias+"_NRLBOR")>0
				cNumLib := (cAlias)->&(cAlias+"_NRLBOR")
			Endif


	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	  //³ Retorna chave da liberacao
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			cChaveLib := PLSCTLIB( cNumLib,lGuiHoRe )
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ A rotina somente pode ser executada se a guia ja estiver paga            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If FindFunction("PLS720ZCB")
				PLS720ZCB("3",cChaveGui,cAlias)
			Endif

			aRet := PLSA720EVE(BCL->BCL_TIPGUI,BCL->BCL_GUIREL,lMsg,;
				&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ANOPAG"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_MESPAG"),;
				BCL->BCL_ALIAS,cChaveGui,{},cLocalExec,{},.T.,lRevPag,nil,nil,.T.,,,,,,,,cChaveLib)

			If ExistBlock("PLSREVPC")
				ExecBlock("PLSREVPC",.F.,.F.,{BCL->BCL_TIPGUI,cLocalExec,.T.,.T.})
			Endif

	  //Após, atualizo BD7_REDCUS para vazio, para que possa ser considerado na redução de custo
			PLSVRDRPY(cChaveGui,"2", IsInCallStack('PLSA175RGR'))
	  
			If aRet[1]
				lRet := .T.
				If lMsg .AND. !lWeb
					MsgInfo(STR0075) //"Revalorizacao de cobrança e pagamento concluida."
				Endif
			Endif
		Endif
	Endif

Else

	lRet := .F.
			
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500LMV ³ Autor ³ Tulio Cesar       ³ Data ³ 13.05.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500LMV()

LOCAL aRet := PLSA730FAS()

If aRet[1]
   PLHISMOV(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),aRet[2],aRet[3])
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500ORD ³ Autor ³ Tulio Cesar       ³ Data ³ 13.05.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500ORD(cAlias,nReg,nOpc)
LOCAL aOrdens := {}
LOCAL aRet

SIX->(DbSetOrder(1))
If SIX->(DbSeek(cAlias))
   While ! SIX->(Eof()) .And. SIX->INDICE == cAlias

         If ( SIX->(FieldPos("SHOWPESQ")) == 0 ) .Or. ( SIX->(FieldPos("SHOWPESQ")) > 0 .And. SIX->SHOWPESQ <> "0" )
            If Asc(SIX->ORDEM) < 65
               aadd(aOrdens,{val(SIX->ORDEM),SIX->DESCRICAO})
            Else
               aadd(aOrdens,{Asc(SIX->ORDEM)-55,SIX->DESCRICAO})
            EndIf
         Endif
         //Depois tratar outros idiomas
   SIX->(DbSkip())
   Enddo
Endif

aRet := PLSCRIGEN(aOrdens,{ {STR0076,"99",040},{STR0077,"@C",300}  }, STR0078) //"Ordem"###"Descricao"###"  Ordens Disponíveis "

If aRet[1]
   DbSelectArea(cAlias)
   DbSetOrder(aOrdens[aRet[2],1])
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500LEG ³ Autor ³ Eduardo Motta     ³ Data ³ 14.12.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Legenda                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PLSA500Leg()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Padrao do mBrowse                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500Leg()
	BrwLegenda(cCadastro,STR0079,aCdCores) //"Legenda"
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500REC ³ Autor ³ Tulio Cesar       ³ Data ³ 13.05.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500REC(cAlias,nReg,nOpc)

LOCAL cChavePes   := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+;
                      &(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_ANOPAG")+&(cAlias+"->"+cAlias+"_MESPAG")+&(cAlias+"->"+cAlias+"_SEQPF")
LOCAL cFiltro := RetFiltro(cAlias,"BCI")

If !Empty(cFiltro)
	DbSelectArea(cAlias)
	DbSetOrder(1)
	DbClearFilter()
Endif
BDH->(DbSetOrder(3))
If BDH->(DbSeek(xFilial("BDH")+cChavePes))
   BDH->(PLSM220Pro("BDH",BDH->(Recno()),K_Incluir))
Else
	Help("",1,"PLSA500012")
Endif

If !Empty(cFiltro)
	DbSelectArea(cAlias)
	DbSetOrder(1)
	SET FILTER TO &cFiltro
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VerSis     ³ Autor ³ Eduardo Motta        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao intermediaria a PLSGETVERSAO para que não de mensagem³±±
±±³          ³de funcao não existe caso a PLSGETVERSAO não esteja compilad³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Static Function VerSis()
LOCAL nVersao := 7
If FindFunction("PLSGETVERSAO")
   nVersao := PlsGetVersao()
EndIf
Return nVersao
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RetFiltro  ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao intermediaria a PLSGETVERSAO para que não de mensagem³±±
±±³          ³de funcao não existe caso a PLSGETVERSAO não esteja compilad³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Static Function RetFiltro(cAlias,cAliasAnt)

LOCAL cFiltro := ""
LOCAL cCodOpe := &(cAliasAnt+"->"+cAliasAnt+"_CODOPE")
LOCAL cCodLDP := &(cAliasAnt+"->"+cAliasAnt+"_CODLDP")
LOCAL cCodPEG := &(cAliasAnt+"->"+cAliasAnt+"_CODPEG")
LOCAL cCodRDA := &(cAliasAnt+"->"+cAliasAnt+"_CODRDA")

cFiltro := "@"+cAlias+"_FILIAL = '"+xFilial(cAlias)+"' AND "+cAlias+"_CODOPE = '"+cCodOpe+"' AND "
cFiltro += cAlias+"_CODLDP = '"+cCodLDP+"' AND "+cAlias+"_CODPEG = '"+cCodPEG+"' AND "
cFiltro += cAlias+"_CODRDA= '"+cCodRda+"' AND D_E_L_E_T_ = ' '"

Return cFiltro

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLE500F12  ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PLE500F12(cAlias,nReg,nOpc)
	Execblock('PL500F12',.F.,.F.,{'2',cAlias,nReg,nOpc})
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA500CLO ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Selecionada uma guia o sistema clona a mesma				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PLSA500CLO(cAlias,nReg,nOpc,aFields,lMsg)

LOCAL cChaveGui:= &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
LOCAL aCabec   := {cAlias,&(cAlias+"->(DbStruct())")}
LOCAL aItens   := BD6->(DbStruct())
LOCAL aSubItens:= BD7->(DbStruct())
LOCAL nH       := 0
LOCAL nH1	   := 0
LOCAL nI	   := 0
LOCAL nJ	   := 0
LOCAL nK	   := 0
LOCAL cNumero  := ""
LOCAL cCodOpe  := ""
LOCAL cCodLdp  := ""
LOCAL cCodPeg  := ""
LOCAL cSemGuia := ""
LOCAL cFiltAli := ""
LOCAL aDadosGuia:= {}
LOCAL aLocClo	:= {}
PRIVATE aNewRDA	:= {}
DEFAULT aFields := nil
DEFAULT lMsg    := .T.

if PLVLDBLQCO(dDataBase, {"PLS007"}, lMsg) //verifica se a database está no periodo contabil e se estiver não pode clonar a guia

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O compatibilizador tem que ter sido aplicado							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If &(cAlias+"->(FieldPos('"+cAlias+"_GUESTO'))") == 0
	If lMsg
		Help("",1,"PLSA500013")
	Endif
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O conteudo do parametro tem q estar na BW								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX5->(DbSetOrder(1))
If !SX5->(MsSeek(xFilial("SX5")+"BW"+alltrim(GetNewPar("MV_PLGUIES","123"))))
	If lMsg
		Help("",1,"PLSA500026")
	Endif
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ So posso clonar se a guia estiver pronta/faturada, desbloqueada			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! &(cAlias+"->"+cAlias+"_FASE") $ "3,4" .Or. &(cAlias+"->"+cAlias+"_SITUAC") <> "1" .or. !Empty(&(cAlias+"->"+cAlias+"_GUESTO"))
     If lMsg
        Help("",1,"PLSA500014")
     Endif
     Return
Else
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pede confirmacao...                                                      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! lMsg .Or. MsgYesNo(STR0080)       //"Deseja clonar a guia ?"

    aLocClo := GetLocal(cAlias)
   	while !aLocClo[1]
   		aLocClo := GetLocal(cAlias)
   	enddo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Antes de qualquer coisa eu vou marcar os campos de controle na guia      |
	//| que vai ser clonada													 	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BD6->(MsSeek(xFilial("BD6")+cChaveGui))
		   While !BD6->(Eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
		   							 xFilial("BD6")+cChaveGui

			   	BD6->(Reclock("BD6",.F.))
			   		BD6->BD6_TPESTO := '1'//nenhum
			    	BD6->BD6_CONCOB := '1'//sim
			    	BD6->BD6_CONPAG := '1'//sim
			    	BD6->BD6_CONMUS := '1'//sim
			    	BD6->BD6_CONMRD := '1'//sim
			   	BD6->(MsUnlock())

				BD7->(DbSetOrder(1))
		    	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
		     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

					   	BD7->(Reclock("BD7",.F.))
					   			BD7->BD7_TPESTO := '1'//nenhum
					   			BD7->BD7_CONCOB := '1'//sim
						    	BD7->BD7_CONPAG := '1'//sim
						    	BD7->BD7_CONMUS := '1'//sim
						    	BD7->BD7_CONMRD := '1'//sim
					   	BD7->(MsUnlock())

		     			BD7->(DbSkip())
		     		Enddo
				Endif
				BD6->(DbSkip())
			Enddo
	Endif
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ A guia a ser estornada agora esta toda dentro deste array				 ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aGuiaOri := PlGetDadGui(cChaveGui,aCabec,aItens,aSubItens,cAlias)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Garanto o BCI posicionado												 ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

    cCodOpe  := &(cAlias+"->"+cAlias+"_CODOPE")
    cCodLdp  := &(cAlias+"->"+cAlias+"_CODLDP")
    cCodPeg  := &(cAlias+"->"+cAlias+"_CODPEG")
    cSemGuia := cCodOpe+cCodLdp+cCodPeg
	nH       := PLSAbreSem(cSemGuia+".SMF")
    Begin Transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Garanto o BCI posicionado												 ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BCI->(DbSetOrder(1))
    BCI->(MsSeek(xFilial("BCI")+&(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_CODLDP")+&(cAlias+"->"+cAlias+"_CODPEG")))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Busco o proximo numero da guia											 ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("TcSqlFilter()")//teoricamente sempre tem q entrar aqui
		cFiltAli := &(cAlias+"->(TcSqlFilter())")
	Else
		cFiltAli := RetFiltro(cAlias,"BCI")
	Endif
	&(cAlias+"->(DbClearFilter())")

	cNumero  := PLSA500NUM(cAlias,aLocClo[2],aLocClo[3],aLocClo[4])

    DbSelectArea(aCabec[1])
    Reclock(aCabec[1],.F.)
    	&(aCabec[1]+"_GUESTO") := aLocClo[2]+aLocClo[3]+aLocClo[4]+cNumero+&(cAlias+"->"+cAlias+"_ORIMOV")
    	&(aCabec[1]+"_ESTORI") := '1'
    MsUnlock()

    PosNewRda(aLocClo[2],aLocClo[3],aLocClo[4],aLocClo[5]) // Posiciona na nova RDA

    Reclock(aCabec[1],.T.)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Gravo o cabecalho da guia												 ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    For nI := 1 to Len(aCabec[2])
    	cCampo  := aCabec[2][nI][1]
    	cAliCp  := subs(cCampo,1,3)
    	If cAliCp+"_CODOPE" == alltrim(cCampo)
    		&cCampo := aLocClo[2]
    	ElseIf cAliCp+"_CODLDP" == alltrim(cCampo)
    		&cCampo := aLocClo[3]
    	ElseIf cAliCp+"_CODPEG" == alltrim(cCampo)
    		&cCampo := aLocClo[4]
    	ElseIf cAliCp+"_NUMERO" == alltrim(cCampo)
    		&cCampo := cNumero
    	ElseIf cAliCp+"_FASE" == alltrim(cCampo)
    		&cCampo := "1"
    	ElseIf cAliCp+"_GUESTO" == alltrim(cCampo)
    		&cCampo := cChaveGui
    	ElseIf cAliCp+"_ESTORI" == alltrim(cCampo)
    		&cCampo := '0'
		ElseIf cAliCp+"_LA" == alltrim(cCampo)
    		&cCampo := ' '
    	ElseIf DesField(cAliCp,cCampo)
    		loop
    	ElseIf ValType((xRet := TraField(cAliCp,cCampo,aCabec))) <> "U"
	    		//fiz esse tratamento pois tem alguns campos que não preenchia nessa função
	    		//um exemplo era o BD5_CODESP pois pega o aNewRDA que preenche só quando tem BAX_ESPPRI == '1'
	    		//ai no momento de analisar as divergencias da guia dava varios erros
	    		If empty(xRet) .and. !empty(aGuiaOri[1][nI])
	    			&cCampo := aGuiaOri[1][nI]
	    		Else
    		&cCampo := xRet
	    		EndIf
	    		
    		xRet := Nil
    	Else
    		&cCampo := aGuiaOri[1][nI]
    	Endif
    Next
    MsUnlock()
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Vou varrer cada evento da guia											 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    For nI := 1 to Len(aGuiaOri[2])
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Gravo o cabecalho do evento												 ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    DbSelectArea("BD6")
    	Reclock("BD6",.T.)
	    For nK := 1 to Len(aItens)
	    	cCampo  := aItens[nK][1]
	    	cAliCp  := subs(cCampo,1,3)
	    	If cAliCp+"_CODOPE" == alltrim(cCampo)
    			&cCampo := aLocClo[2]
	    	ElseIf cAliCp+"_CODLDP" == alltrim(cCampo)
	    		&cCampo := aLocClo[3]
	    	ElseIf cAliCp+"_CODPEG" == alltrim(cCampo)
	    		&cCampo := aLocClo[4]
	    	ElseIf cAliCp+"_NUMERO" == alltrim(cCampo)
	    		&cCampo := cNumero
	    	ElseIf cAliCp+"_FASE" == alltrim(cCampo)
    			&cCampo := "1"
	    	ElseIf cAliCp+"_TPESTO" == alltrim(cCampo)
    			&cCampo := "1"
    		ElseIf cAliCp+"_GUESTO" == alltrim(cCampo)
    			&cCampo := cChaveGui
	    	ElseIf cAliCp+"_CONCOB" == alltrim(cCampo)
	    		&cCampo := '0'
	    	ElseIf cAliCp+"_CONPAG" == alltrim(cCampo)
	    		&cCampo := '0'
	    	ElseIf cAliCp+"_CONMUS" == alltrim(cCampo)
	    		&cCampo := '0'
	    	ElseIf cAliCp+"_CONMRD" == alltrim(cCampo)
	    		&cCampo := '0'
			ElseIf cAliCp+"_LAPRO" == alltrim(cCampo)
	    		&cCampo := ''
			ElseIf cAliCp+"_LA" == alltrim(cCampo)
	    		&cCampo := ''
			ElseIf cAliCp+"_DTPRO" == alltrim(cCampo)
	    		&cCampo := CTOD('  /  /  ')
	       	ElseIf DesField(cAliCp,cCampo)
	    		loop
	    	ElseIf ValType((xRet := TraField(cAliCp,cCampo,aCabec))) <> "U"
		    		//fiz esse tratamento pois tem alguns campos que não preenchia nessa função
	    			//um exemplo era o BD5_CODESP pois pega o aNewRDA que preenche só quando tem BAX_ESPPRI == '1'
		    		//ai no momento de analisar as divergencias da guia dava varios erros
		    		If empty(xRet) .and. !empty(aGuiaOri[2][nI][1][nK] )
		    			&cCampo := aGuiaOri[2][nI][1][nK] 
		    		Else
	    		&cCampo := xRet
		    		EndIf
		    		
	    		xRet := Nil
	    	Else
	    		&cCampo := aGuiaOri[2][nI][1][nK]
	    	Endif
    	Next
	    MsUnlock()
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Vou gravar cada unidade deste evento									 ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	For nJ := 1 to Len(aGuiaOri[2][nI][2])
    		DbSelectArea("BD7")
    		Reclock("BD7",.T.)
    		For nK := 1 to Len(aSubItens)
			   cCampo  := aSubItens[nK][1]
			   cAliCp  := subs(cCampo,1,3)
	    	   If cAliCp+"_CODOPE" == alltrim(cCampo)
		    		&cCampo := aLocClo[2]
		       ElseIf cAliCp+"_CODLDP" == alltrim(cCampo)
		    		&cCampo := aLocClo[3]
		       ElseIf cAliCp+"_CODPEG" == alltrim(cCampo)
		    		&cCampo := aLocClo[4]
		       ElseIf cAliCp+"_NUMERO" == alltrim(cCampo)
			   		&cCampo := cNumero
			   ElseIf cAliCp+"_FASE" == alltrim(cCampo)
    				&cCampo := "1"
			   ElseIf cAliCp+"_GUESTO" == alltrim(cCampo)
    				&cCampo := cChaveGui
			   ElseIf cAliCp+"_TPESTO" == alltrim(cCampo)
    				&cCampo := "1"
			   ElseIf cAliCp+"_CONCOB" == alltrim(cCampo)
		    		&cCampo := '0'
		       ElseIf cAliCp+"_CONPAG" == alltrim(cCampo)
		    		&cCampo := '0'
		       ElseIf cAliCp+"_CONMUS" == alltrim(cCampo)
		    		&cCampo := '0'
		       ElseIf cAliCp+"_CONMRD" == alltrim(cCampo)
		    		&cCampo := '0'
		       ElseIf cAliCp+"_CODRDA" == alltrim(cCampo)
		    		&cCampo := aGuiaOri[2][nI][2][nJ][nK]
		       ElseIf cAliCp+"_NOMRDA" == alltrim(cCampo)
		    		&cCampo := aGuiaOri[2][nI][2][nJ][nK]
		       ElseIf cAliCp+"_LA" == alltrim(cCampo)
		       		&cCampo :=" "
		       ElseIf cAliCp+"_LAPRV" == alltrim(cCampo)
		       		&cCampo :=" "
		       ElseIf cAliCp+"_LAREV" == alltrim(cCampo)
		       		&cCampo :=" "
		       ElseIf cAliCp+"_DTPRV" == alltrim(cCampo)
		       		&cCampo :=Ctod("  /  /  ")
		       ElseIf cAliCp+"_DTREV" == alltrim(cCampo)
		       		&cCampo :=Ctod("  /  /  ")
	           ElseIf cAliCp+"_DTPRO" == alltrim(cCampo)
		       		&cCampo :=Ctod("  /  /  ")
		       ElseIf cAliCp+"_COMPCT" == alltrim(cCampo)
		       		&cCampo :="    "
  		       ElseIf cAliCp+"_VLPRV" == alltrim(cCampo)
		       		&cCampo :=0
		       ElseIf DesField(cAliCp,cCampo)
			   		loop
			   ElseIf ValType((xRet := TraField(cAliCp,cCampo,aCabec))) <> "U"
						//fiz esse tratamento pois tem alguns campos que não preenchia nessa função
	    				//um exemplo era o BD5_CODESP pois pega o aNewRDA que preenche só quando tem BAX_ESPPRI == '1'
	    				//ai no momento de analisar as divergencias da guia dava varios erros
	    				If empty(xRet) .and. !empty(aGuiaOri[2][nI][2][nJ][nK])
	    					&cCampo := aGuiaOri[2][nI][2][nJ][nK] 
	    				Else
					&cCampo := xRet
						EndIf
						
					xRet := Nil
			   Else
			   		&cCampo := aGuiaOri[2][nI][2][nJ][nK]
			   Endif
		    Next
		    MsUnlock()
    	Next
    Next
    End Transaction
	PLSFechaSem(nH,cSemGuia+".SMF")
	&(cAlias+"->(MsSeek('"+xFilial(cAlias)+cChaveGui+"'))")//depois da clonagem eu deixo posicionado na guia origem
	If !Empty(cFiltAli)
		DbSelectArea(cAlias)
		DbSetFilter({||&cFiltAli},cFiltAli)
	Endif
	If lMsg
		MsgInfo(STR0081+"     " +Chr(13)+Chr(10)+  STR0253+aLocClo[2]+'.'+aLocClo[3]+'.'+aLocClo[4]+'.'+cNumero+"]") //"Clonagem de guia concluida com sucesso !!!" //"Chave da guia clonada ["
	Endif
   Endif
Endif

EndIf


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlGetDadGui³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Dada uma guia e o header dos campos, retorna o conteudo dela³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PlGetDadGui(cChaveGui,aCabec,aItens,aSubItens,cAlias)
LOCAL aRet 		 := {{},{}}
//aRet[1] - Cabecalho
//aRet[2] - Itens
LOCAL nCnt 		 := 0
LOCAL nRecAli    := &(cAlias+"->(Recno())")
LOCAL nOrdAli    := &(cAlias+"->(IndexOrd())")
LOCAL xConteudo  := nil
LOCAL cFiltAli	 := ""
LOCAL bRest      := { || &(cAlias+"->(DbSetOrder("+alltrim(str(nOrdAli))+"))"), &(cAlias+"->(DbGoTo("+alltrim(str(nRecAli))+"))") }

If FindFunction("TcSqlFilter()")//teoricamente sempre tem q entrar aqui
	cFiltAli := &(cAlias+"->(TcSqlFilter())")
Else
	cFiltAli := RetFiltro(cAlias,"BCI")
Endif
&(cAlias+"->(DbClearFilter())")

&(cAlias+"->(DbSetOrder(1))")
If ! &(cAlias+"->(MsSeek('"+xFilial(cAlias)+subs(cChaveGui,1,24)+"'))")
	Help("",1,"PLSA500015")
	If !Empty(cFiltAli)
		DbSelectArea(cAlias)
		DbSetFilter({||&cFiltAli},cFiltAli)
	Endif
	Eval(bRest)
	Return
Endif

For nCnt := 1 To Len(aCabec[2])
	xConteudo 	:= &(aCabec[1]+"->"+aCabec[2][nCnt][1])
	aadd(aRet[1],xConteudo)
Next

If BD6->(MsSeek(xFilial("BD6")+cChaveGui))
   While !BD6->(Eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
   							 xFilial("BD6")+cChaveGui

		aadd(aRet[2],{ {} , {} })
		//aRet[2][1] - Dados do item
		//aRet[2][2] - Dados dos subitens
		For nCnt := 1 To Len(aItens)
			xConteudo 	:= &("BD6->"+aItens[nCnt][1])
			aadd(aRet[2][Len(aRet[2])][1],xConteudo)
		Next

		BD7->(DbSetOrder(1))
    	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

              	aadd(aRet[2][Len(aRet[2])][2],{})
     			For nCnt := 1 To Len(aSubItens)
					xConteudo 	:= &("BD7->"+aSubItens[nCnt][1])
					aadd(aRet[2][Len(aRet[2])][2][len(aRet[2][Len(aRet[2])][2])],xConteudo)
				Next

     			BD7->(DbSkip())
     		Enddo
		Endif
		BD6->(DbSkip())
	Enddo
Endif
If !Empty(cFiltAli)
	DbSelectArea(cAlias)
	DbSetFilter({||&cFiltAli},cFiltAli)
Endif
Eval(bRest)
Return aRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA500AND ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Analisa as divergencias entre duas guias					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PLSA500AND(cAlias,nReg,nOpc,aFields,lMsg)

LOCAL cChaveGui := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
LOCAL aCabec    := {cAlias,&(cAlias+"->(DbStruct())")}
LOCAL aItens    := BD6->(DbStruct())
LOCAL aSubItens := BD7->(DbStruct())
LOCAL aGuiaOri  := {} // sempre eh a guia que deu origem ao clone
LOCAL aGuiaAtu  := {} // sempre eh a guia que foi gerada depois da clonagem
LOCAL aAcoes	:= {}
LOCAL aDiverg	:= {}
LOCAL aRetTab	:= {}
LOCAL aArea		:= GetArea()
LOCAL aFiles    := Eval( { || BCL->(DbSetOrder(1)),BCL->(MsSeek(xFilial("BCL")+BCI->(BCI_CODOPE+BCI_TIPGUI))),PLSA500Fil(BCL->BCL_CODOPE,BCL->BCL_TIPGUI) } )
LOCAL oDlg
LOCAL oSay
LOCAL oTreeCon
LOCAL nOpca	    := 0
LOCAL nTrb 		:= 115
LOCAL nH756		:= 0
LOCAL lFatal    := .F.
LOCAL cChaveAtu := "" //chave do clone
LOCAL cChaveOri := "" //chave da guia origem
LOCAL bOK       := {|| nOpca := 1 , If(PLVLDBLQCO(dDataBase, {"PLS006"}, .T.) .and. PlValidEst(cAlias,aGuiaOri,aGuiaAtu,aCabec,aItens,aSubItens,@lFatal) .and. MsgYesNo(STR0082),oDlg:End() ,nOpca:=0), If(nOpca==0 .and. !lFatal,oDlg:End(),.F.) } //"Deseja proceder as ações de estorno listadas?"
LOCAL bCancel   := {|| oDlg:End() }
LOCAL cFiltAli	:= ""
DEFAULT aFields := nil
DEFAULT lMsg    := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O compatibilizador tem que ter sido executado						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If &(cAlias+"->(FieldPos('"+cAlias+"_GUESTO'))") == 0
	If lMsg
 		Help("",1,"PLSA500028")
	Endif
	RestArea(aArea)
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico se a análise de divergência já nao foi executada			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(&(cAlias+"->"+cAlias+"_SEQEST"))
	If lMsg
 		Help("",1,"PLSA500027")
	Endif
	RestArea(aArea)
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vejo aonde o usuário esta posicionado								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If &(cAlias+"->"+cAlias+"_ESTORI") == '0'//estou posicionado no clone
	cChaveAtu := cChaveGui //chave do clone
	cChaveOri := alltrim(&(cAlias+"->"+cAlias+"_GUESTO"))//chave da guia origem
Else
	cChaveAtu := alltrim(&(cAlias+"->"+cAlias+"_GUESTO"))       //chave do clone
 	cChaveOri := cChaveGui//chave da guia origem
Endif
If FindFunction("TcSqlFilter()")//teoricamente sempre tem q entrar aqui
	cFiltAli := &(cAlias+"->(TcSqlFilter())")
Else
	cFiltAli := RetFiltro(cAlias,"BCI")
Endif
&(cAlias+"->(DbClearFilter())")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A guia tem q ter sido clonada										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(&(cAlias+"->"+cAlias+"_GUESTO"))
	If lMsg
 		Help("",1,"PLSA500029")
	Endif
	RestArea(aArea)
	If !Empty(cFiltAli)
		DbSelectArea(cAlias)
		DbSetFilter({||&cFiltAli},cFiltAli)
	Endif
	return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciono no clone												    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAlias)
DbSetOrder(1)
MsSeek(xFilial(cAlias)+subs(cChaveAtu,1,24))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O clone tem que estar com a fase pronta								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! &(cAlias+"->"+cAlias+"_FASE") $ "3"
	 If lMsg
        Help("",1,"PLSA500017")
     Endif
     If !Empty(cFiltAli)
		DbSelectArea(cAlias)
		DbSetFilter({||&cFiltAli},cFiltAli)
	 Endif
	 RestArea(aArea)
	return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montei em um array os dados da guia que estou posicionado				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aGuiaAtu := PlGetDadGui(cChaveAtu,aCabec,aItens,aSubItens,cAlias)
aGuiaOri := PlGetDadGui(cChaveOri,aCabec,aItens,aSubItens,cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dado dois arrays eu listo as diferencas entre eles						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PlGetDiverg(aGuiaOri,aGuiaAtu,aCabec,aItens,aSubItens,aAcoes,aDiverg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Depois que jah analisei monto a arvore de divergências					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aDiverg) <> 0
		DEFINE MSDIALOG oDlg TITLE STR0083 FROM 008.2,010.3 TO 034.4,100.3 OF GetWndDefault() //"Divergências entre guias"
		oTree := DbTree():New(030,010,180,345,oDlg,nil,nil,.T.,nil)
		oTree:BuildTrb(nTrb,2)
		oTree:BeginUpdate()
		oTree:SetEnable()
		PlPriDiverg(@oTree,aDiverg,aRetTab,.F.,cChaveOri)
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) })
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Depois que eu exibo as criticas tomo as acoes						³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpca == 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se eu tive acao de estorno eu certamente vou ter debito credito a   ³
			//| se gerar logo ativo semaforo do debito credito de usuario			|
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nH756  := PLSAbreSem("PL756PAR.SMF")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicio da transacao													³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Begin Transaction
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Busco o sequencial do estorno										³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If B35->(FieldPos("B35_SEQEST")) > 0
					cSeqEst := B35->(GetSx8Num("B35","B35_SEQEST"));B35->(ConfirmSx8())
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Vou gravar os B35													³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				PlPriDiverg(nil,nil,aRetTab,.T.,cChaveOri,cSeqEst)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciono na guia orgiem											³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea(cAlias)
				DbSetOrder(1)
				MsSeek(xFilial(cAlias)+subs(cChaveOri,1,24))
				RecLock(cAlias,.F.)
					&(cAlias+"_SEQEST") := cSeqEst
				MsUnlock()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Garanto que o clone esta posicionado								³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MsSeek(xFilial(cAlias)+subs(cChaveAtu,1,24))
				RecLock(cAlias,.F.)
					&(cAlias+"_SEQEST") := cSeqEst
				MsUnlock()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Desbloqueio o clone													³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If  &(cAlias+"->"+cAlias+"_SITUAC") == '3'
					PLSA500STA("1",&(cAlias+"->"+cAlias+"_CODOPE"),&(cAlias+"->"+cAlias+"_CODLDP"),&(cAlias+"->"+cAlias+"_CODPEG"),&(cAlias+"->"+cAlias+"_NUMERO"),&(cAlias+"->"+cAlias+"_ORIMOV"),aFiles,BCL->BCL_FUNGRV,K_Desbloq,BCL->BCL_TIPGRV,BCL->BCL_ALIAS,"")
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Dada uma lista de acoes e as duas guias eu tomo as acoes		    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Proc2BarGauge({|| PLAcaoEstor(aAcoes,aGuiaOri,aGuiaAtu,aCabec,aItens,aSubItens,cSeqEst,cAlias,cChaveOri,cChaveAtu) }, STR0084) //"Ações de Estorno"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Fim da transacao													³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			End Transaction
			PLSFechaSem(nH756,"PL756PAR.SMF")
			If lMsg
				MsgInfo(STR0085) //"Ações de estorno concluidas com sucesso !!!"
			Endif
		Endif
Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciono no clone													³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea(cAlias)
		DbSetOrder(1)
		MsSeek(xFilial(cAlias)+subs(cChaveAtu,1,24))
		If &(cAlias+"->"+cAlias+"_SITUAC") == '3'
			If lMsg .and. MsgYesNo(STR0086)			 //"Não existem divergências entre as guias, deseja desbloquear a guia clonada?"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Desbloqueio o clone													³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Begin Transaction
					PLSA500STA("1",&(cAlias+"->"+cAlias+"_CODOPE"),&(cAlias+"->"+cAlias+"_CODLDP"),&(cAlias+"->"+cAlias+"_CODPEG"),&(cAlias+"->"+cAlias+"_NUMERO"),&(cAlias+"->"+cAlias+"_ORIMOV"),aFiles,BCL->BCL_FUNGRV,K_Desbloq,BCL->BCL_TIPGRV,BCL->BCL_ALIAS,"")
				End Transaction
			Endif
		Else
			If lMsg
				Aviso(STR0087,STR0088,{"Ok"},2) //"Análise de Divergências"###"Não existem divergências entre as guias."
			Endif
		Endif
Endif
If !Empty(cFiltAli)
	DbSelectArea(cAlias)
	DbSetFilter({||&cFiltAli},cFiltAli)
Endif
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA500AND ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Dada duas guias retorna as diferenças entre elas			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PlGetDiverg(aGuiaOri,aGuiaAtu,aCabec,aItens,aSubItens,aAcoes,aRet)
LOCAL nI         := 0
LOCAL nJ         := 0
LOCAL nK         := 0
LOCAL nT 	     := 0
LOCAL cAlias     := aCabec[1]
LOCAL cAliIte    := "BD6"
LOCAL cAliSIe    := "BD7"
LOCAL cGuiOri    := aGuiaOri[1][GetField(cAlias+"_CODOPE",aCabec)]+'.'+aGuiaOri[1][GetField(cAlias+"_CODLDP",aCabec)]+'.'+aGuiaOri[1][GetField(cAlias+"_CODPEG",aCabec)]+'.'+aGuiaOri[1][GetField(cAlias+"_NUMERO",aCabec)]
LOCAL cGuiAtu    := aGuiaAtu[1][GetField(cAlias+"_CODOPE",aCabec)]+'.'+aGuiaAtu[1][GetField(cAlias+"_CODLDP",aCabec)]+'.'+aGuiaAtu[1][GetField(cAlias+"_CODPEG",aCabec)]+'.'+aGuiaAtu[1][GetField(cAlias+"_NUMERO",aCabec)]
LOCAL cMatOri    := aGuiaOri[1][GetField(cAlias+"_OPEUSR",aCabec)]+aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]+aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]+aGuiaOri[1][GetField(cAlias+"_TIPREG",aCabec)]+aGuiaOri[1][GetField(cAlias+"_DIGITO",aCabec)]
LOCAL cMatAtu 	 := aGuiaAtu[1][GetField(cAlias+"_OPEUSR",aCabec)]+aGuiaAtu[1][GetField(cAlias+"_CODEMP",aCabec)]+aGuiaAtu[1][GetField(cAlias+"_MATRIC",aCabec)]+aGuiaAtu[1][GetField(cAlias+"_TIPREG",aCabec)]+aGuiaAtu[1][GetField(cAlias+"_DIGITO",aCabec)]
LOCAL cChavOri   := StrTran(cGuiOri,'.','')+aGuiaOri[1][GetField(cAlias+"_ORIMOV",aCabec)]
LOCAL cChavAtu   := StrTran(cGuiAtu,'.','')+aGuiaAtu[1][GetField(cAlias+"_ORIMOV",aCabec)]
LOCAL cSequenOri := ""
LOCAL cCodProOri := ""
LOCAL cCodPadOri := ""
LOCAL cCodRdaOri := ""
LOCAL cSequenAtu := ""
LOCAL cCodProAtu := ""
LOCAL cCodPadAtu := ""
LOCAL cCodRdaAtu := ""
LOCAL cCampoOri  := ""
LOCAL cNLancAtu  := ""
LOCAL cNLancOri	 := ""
LOCAL xDadoOri   := nil
LOCAL xDadoAtu   := nil
LOCAL lMatDif	 := .F.
LOCAL lRDA		 := .F.
LOCAL lVlrTpf    := .F.
LOCAL aSlvItens  := {}
LOCAL aSlvSubIt  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varro o cabecalho da guia												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to Len(aCabec[2])
    	cCampoOri  := aCabec[2][nI][1]
    	xDadoOri   := aGuiaOri[1][nI]
    	xDadoAtu   := aGuiaAtu[1][nI]

    	If xDadoOri <> xDadoAtu
    		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ 542 - Matriculas dos usuários divergêntes entre as duas guias			 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    		If cAlias+"_MATRIC" $ cCampoOri
    			PLSPOSGLO(PLSINTPAD(),__aCdCri117[1],__aCdCri117[2],"1")
		    	aadd(aRet,{Fir_Node,__aCdCri117[1],PLSBCTDESC(),"PCOFXCANCEL"})
			    aadd(aRet,{Sec_Node,"",STR0089+"  ["+cGuiOri+"]","PCOFXCANCEL"}) //"Guia Estornada"
			    aadd(aRet,{Thi_Node,"",Transform(cMatOri,__cPictUsr)+' - '+ alltrim(aGuiaOri[1][GetField(cAlias+"_NOMUSR",aCabec)])})
			    aadd(aRet,{Sec_Node,"",STR0090+"    ["+cGuiAtu+"]","PCOFXOK"}) //"Guia Clonada"
			    aadd(aRet,{Thi_Node,"",Transform(cMatAtu,__cPictUsr)+' - '+alltrim(aGuiaAtu[1][GetField(cAlias+"_NOMUSR",aCabec)])})
				aadd(aRet,{Sec_Node,"",STR0091,"ACAO.BMP"})   		         				   				  //"Acao de Estorno"
				aadd(aRet,{Thi_Node,"",STR0092})     		         				   				  //"Efetuar lancamentos de credito ao usuario da guia estornada no valor da PF de cada subitem de cada procedimento."
				aadd(aRet,{Thi_Node,"",STR0093}) //"Marcar os procedimentos da guia estornada com a opcao de estorno de cobranca."
				aadd(aRet,{Thi_Node,"",STR0094}) //"Marcar os procedimentos da guia clonada como liberado para cobranca."
				aadd(aAcoes,{__aCdCri117[1]})
    			lMatDif := .T.
    		Endif
    	Endif
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vou varrer cada evento da guia origem									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to Len(aGuiaOri[2])
	cSequenOri := aGuiaOri[2][nI][1][GetField(cAliIte+"_SEQUEN",aItens)]
	cCodProOri := aGuiaOri[2][nI][1][GetField(cAliIte+"_CODPRO",aItens)]
	cCodPadOri := aGuiaOri[2][nI][1][GetField(cAliIte+"_CODPAD",aItens)]
	cCodRdaOri := aGuiaOri[2][nI][1][GetField(cAliIte+"_CODRDA",aItens)]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Vou procurar o evento com esta sequencia na guia clonada				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nT:=aScan(aGuiaAtu[2],{|x| x[1][GetField(cAliIte+"_SEQUEN",aItens)]+x[1][GetField(cAliIte+"_CODPRO",aItens)] == cSequenOri+cCodProOri })) == 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ 544 - Procedimento Nao encontrado na guia clonada						 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nT:=aScan(aGuiaAtu[2],{|x| x[1][GetField(cAliIte+"_SEQUEN",aItens)] == cSequenOri })) == 0

				PLSPOSGLO(PLSINTPAD(),__aCdCri119[1],__aCdCri119[2],"1")
				aadd(aRet,{Fir_Node,__aCdCri119[1],PLSBCTDESC(),"PCOFXCANCEL"})
			    aadd(aRet,{Sec_Node,"",STR0089+"  ["+cGuiOri+"]","PCOFXCANCEL"}) //"Guia Estornada"
			    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadOri,cCodProOri)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadOri+cCodProOri,"BR8_DESCRI")})
			    aadd(aRet,{Sec_Node,"",STR0090+"    ["+cGuiAtu+"]","PCOFXOK"}) //"Guia Clonada"
			    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadOri,"")+' - '+STR0095})     		         				   				  //" Nao encontrado"
				aadd(aRet,{Sec_Node,"",STR0091,"ACAO.BMP"})  //"Acao de Estorno"
				aadd(aRet,{Thi_Node,"",STR0096}) //"Efetuar lancamentos de credito ao usuario da guia estornada no valor da PF de cada subitem do procedimento."
				aadd(aRet,{Thi_Node,"",STR0097}) //"Efetuar lancamentos de debito a R.D.A da guia estornada no valor de pagamento de cada subitem do procedimento."
				aadd(aRet,{Thi_Node,"",STR0098}) //"Marcar o procedimento da guia estornada com a opcao de estorno de cobranca e pagamento."
				aadd(aAcoes,{__aCdCri119[1],cChavOri+cSequenOri+cCodPadOri+cCodProOri})
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ 545 - A operadora do sistema digitou o código procedimento errado na guia³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cCodProAtu := aGuiaAtu[2][nT][1][GetField(cAliIte+"_CODPRO",aItens)]
				cCodPadAtu := aGuiaAtu[2][nT][1][GetField(cAliIte+"_CODPAD",aItens)]
				cSequenAtu := aGuiaAtu[2][nT][1][GetField(cAliIte+"_SEQUEN",aItens)]

				PLSPOSGLO(PLSINTPAD(),__aCdCri120[1],__aCdCri120[2],"1")
				aadd(aRet,{Fir_Node,__aCdCri120[1],PLSBCTDESC(),"PCOFXCANCEL"})
			    aadd(aRet,{Sec_Node,"",STR0089+"  ["+cGuiOri+"]","PCOFXCANCEL"}) //"Guia Estornada"
			    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadOri,cCodProOri)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadOri+cCodProOri,"BR8_DESCRI")})
			    aadd(aRet,{Sec_Node,"",STR0090+"    ["+cGuiAtu+"]","PCOFXOK"}) //"Guia Clonada"
			    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadAtu,cCodProAtu)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadAtu+cCodProAtu,"BR8_DESCRI")})
				aadd(aRet,{Sec_Node,"",STR0091,"ACAO.BMP"}) //"Acao de Estorno"
				aadd(aRet,{Thi_Node,"",STR0096})     		         				   				  //"Efetuar lancamentos de credito ao usuario da guia estornada no valor da PF de cada subitem do procedimento."
				aadd(aRet,{Thi_Node,"",STR0097})     		         				   				  //"Efetuar lancamentos de debito a R.D.A da guia estornada no valor de pagamento de cada subitem do procedimento."
				aadd(aRet,{Thi_Node,"",STR0098})				 //"Marcar o procedimento da guia estornada com a opcao de estorno de cobranca e pagamento."
				aadd(aRet,{Thi_Node,"",STR0099}) //"Marcar o procedimento da guia clonada como liberado para cobranca e pagamento."
				aadd(aAcoes,{__aCdCri120[1],cChavOri+cSequenOri,cChavAtu+cSequenAtu})
			Endif
	Else
		cSequenAtu := aGuiaAtu[2][nT][1][GetField(cAliIte+"_SEQUEN",aItens)]
		cCodProAtu := aGuiaAtu[2][nT][1][GetField(cAliIte+"_CODPRO",aItens)]
		cCodPadAtu := aGuiaAtu[2][nT][1][GetField(cAliIte+"_CODPAD",aItens)]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Varro os itens															 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSlvItens := aClone(aItens)
		aItens    := {{cAliIte+"_VLRTPF"},{cAliIte+"_BLOCPA"}}
		For nK := 1 to Len(aItens)
		    	cCampoOri  := aItens[nK][1]
		    	xDadoOri   := aGuiaOri[2][nI][1][GetField(cCampoOri,aSlvItens)]
		    	xDadoAtu   := aGuiaAtu[2][nT][1][GetField(cCampoOri,aSlvItens)]
			    lVlrCob    := .F.
			    If  xDadoOri <> xDadoAtu
		    		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ 546 - Valor total da participacao entre os procedimentos divergentes	 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    		If cAliIte+"_VLRTPF" $ cCampoOri .and. !lMatDif

						PLSPOSGLO(PLSINTPAD(),__aCdCri112[1],__aCdCri112[2],"1")
						aadd(aRet,{Fir_Node,__aCdCri112[1],PLSBCTDESC(),"PCOFXCANCEL"})
					    aadd(aRet,{Sec_Node,"",STR0089+"  ["+cGuiOri+"]","PCOFXCANCEL"}) //"Guia Estornada"
					    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadOri,cCodProOri)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadOri+cCodProOri,"BR8_DESCRI")})
					    aadd(aRet,{Thi_Node,"",'R$ '+TransForm(xDadoOri,PLSMONEY)})
					    aadd(aRet,{Sec_Node,"",STR0090+"    ["+cGuiAtu+"]","PCOFXOK"}) //"Guia Clonada"
					    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadAtu,cCodProAtu)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadAtu+cCodProAtu,"BR8_DESCRI")})
					    aadd(aRet,{Thi_Node,"",'R$ '+TransForm(xDadoAtu,PLSMONEY)})
						aadd(aRet,{Sec_Node,"",STR0091,"ACAO.BMP"})                                                      //"Acao de Estorno"
						aadd(aRet,{Thi_Node,"",STR0096}) //"Efetuar lancamentos de credito ao usuario da guia estornada no valor da PF de cada subitem do procedimento."
						aadd(aRet,{Thi_Node,"",STR0100}) //"Marcar o procedimento da guia estornada com a opcao de estorno de cobranca."
				    	aadd(aRet,{Thi_Node,"",STR0101}) //"Marcar o procedimento da guia clonada como liberado para cobranca."
				    	aadd(aAcoes,{__aCdCri112[1],cChavOri+cSequenOri+cCodPadOri+cCodProOri,cChavAtu+cSequenAtu+cCodPadAtu+cCodProAtu})
		    			lVlrCob := .T.
		    		Endif
		    		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ 558 - Bloqueio de cobranca divergente entre os procedimentos.	 		 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    		If cAliIte+"_BLOCPA" $ cCampoOri .and. !lVlrCob .and. !lMatDif .and. (val(xDadoAtu) <> val(xDadoOri))//tratamento de campo vazio
						If val(xDadoOri) == 1
							PLSPOSGLO(PLSINTPAD(),__aCdCri150[1],__aCdCri150[2],"1")
							aadd(aRet,{Fir_Node,__aCdCri150[1],PLSBCTDESC(),"PCOFXCANCEL"})
						    aadd(aRet,{Sec_Node,"",STR0089+"  ["+cGuiOri+"]","PCOFXCANCEL"}) //"Guia Estornada"
						    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadOri,cCodProOri)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadOri+cCodProOri,"BR8_DESCRI")})
						    aadd(aRet,{Thi_Node,"",'Bloqueio - '+X3COMBO(cAliIte+"_BLOCPA",xDadoOri)})
						    aadd(aRet,{Sec_Node,"",STR0090+"    ["+cGuiAtu+"]","PCOFXOK"}) //"Guia Clonada"
						    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadAtu,cCodProAtu)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadAtu+cCodProAtu,"BR8_DESCRI")})
						    aadd(aRet,{Thi_Node,"",'Bloqueio - '+X3COMBO(cAliIte+"_BLOCPA",xDadoAtu)})
							aadd(aRet,{Sec_Node,"",STR0091,"ACAO.BMP"})                                                      //"Acao de Estorno"
							aadd(aRet,{Thi_Node,"",STR0101})  //"Marcar o procedimento da guia clonada como liberado para cobranca."
					    	aadd(aAcoes,{__aCdCri150[1],cChavOri+cSequenOri+cCodPadOri+cCodProOri,cChavAtu+cSequenAtu+cCodPadAtu+cCodProAtu,'1'})
		    			Else
							PLSPOSGLO(PLSINTPAD(),__aCdCri150[1],__aCdCri150[2],"1")
							aadd(aRet,{Fir_Node,__aCdCri150[1],PLSBCTDESC(),"PCOFXCANCEL"})
						    aadd(aRet,{Sec_Node,"",STR0089+"  ["+cGuiOri+"]","PCOFXCANCEL"}) //"Guia Estornada"
						    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadOri,cCodProOri)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadOri+cCodProOri,"BR8_DESCRI")})
						    aadd(aRet,{Thi_Node,"",'Bloqueio - '+X3COMBO(cAliIte+"_BLOCPA",xDadoOri)})
						    aadd(aRet,{Sec_Node,"",STR0090+"    ["+cGuiAtu+"]","PCOFXOK"}) //"Guia Clonada"
						    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadAtu,cCodProAtu)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadAtu+cCodProAtu,"BR8_DESCRI")})
						    aadd(aRet,{Thi_Node,"",'Bloqueio - '+X3COMBO(cAliIte+"_BLOCPA",xDadoAtu)})
							aadd(aRet,{Sec_Node,"",STR0091,"ACAO.BMP"})                                                      //
							aadd(aRet,{Thi_Node,"",STR0096})  //"Efetuar lancamentos de credito ao usuario da guia estornada no valor da PF de cada subitem do procedimento."
							aadd(aRet,{Thi_Node,"",STR0100})  //"Marcar o procedimento da guia estornada com a opcao de estorno de cobranca."
					    	aadd(aAcoes,{__aCdCri150[1],cChavOri+cSequenOri+cCodPadOri+cCodProOri,cChavAtu+cSequenAtu+cCodPadAtu+cCodProAtu,'2'})
		    			Endif
		    		Endif
		    	Endif
	    Next
		aItens := aClone(aSlvItens)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Vou varrer cada unidade deste evento									 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    For nJ := 1 to Len(aGuiaOri[2][nI][2])
                //o usuario pode deletar uma unidade qualquer
	    		If (nY:=aScan(aGuiaAtu[2][nT][2],{|x| x[GetField(cAliSIe+"_CODUNM",aSubItens)]+x[GetField(cAliSIe+"_NLANC",aSubItens)] == ;
	    											    aGuiaOri[2][nI][2][nJ][GetField(cAliSIe+"_CODUNM",aSubItens)]+aGuiaOri[2][nI][2][nJ][GetField(cAliSIe+"_NLANC",aSubItens)] })) == 0
	    		    cCodUniOri := aGuiaOri[2][nI][2][nJ][GetField(cAliSIe+"_CODUNM",aSubItens)]
				  	cRdaOri    := aGuiaOri[2][nI][2][nJ][GetField(cAliSIe+"_NOMRDA",aSubItens)]
					cNLancOri  := aGuiaOri[2][nI][2][nJ][GetField(cAliSIe+"_NLANC",aSubItens)]
				    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ 557 - Subitem nao localizado na guia clonada.							 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				    PLSPOSGLO(PLSINTPAD(),__aCdCri149[1],__aCdCri149[2],"1")
					aadd(aRet,{Fir_Node,__aCdCri149[1],PLSBCTDESC(),"PCOFXCANCEL"})
					aadd(aRet,{Sec_Node,"",STR0089+"  ["+cGuiOri+"]","PCOFXCANCEL"}) //"Guia Estornada"
					aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadOri,cCodProOri)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadOri+cCodProOri,"BR8_DESCRI")})
					aadd(aRet,{Thi_Node,"",cCodUniOri+' - '+alltrim(Posicione("BD3",1,xFilial("BD3")+cCodUniOri,"BD3_DESCRI"))})
					aadd(aRet,{Sec_Node,"",STR0090+"    ["+cGuiAtu+"]","PCOFXOK"}) //"Guia Clonada"
					aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadAtu,cCodProAtu)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadOri+cCodProOri,"BR8_DESCRI")})
					aadd(aRet,{Thi_Node,"",'N/A'})
					aadd(aRet,{Sec_Node,"",STR0091,"ACAO.BMP"})                                             //"Acao de Estorno"
					aadd(aRet,{Thi_Node,"",STR0254}) //"Efetuar lancamento de debito a R.D.A da guia estornada no valor de pagamento do subitem do procedimento." //"Efetuar lancamento de debito a R.D.A da guia estornada no valor de pagamento do subitem nao localizado."
					aadd(aRet,{Thi_Node,"",STR0103})  //"Marcar o subitem do procedimento da guia estornada com a opcao de estorno de pagamento."
					aadd(aAcoes,{__aCdCri149[1],cChavOri+cSequenOri+cCodUniOri+cNLancOri})
	    			Loop
	    		Else
		    		cCodUniOri := aGuiaOri[2][nI][2][nJ][GetField(cAliSIe+"_CODUNM",aSubItens)]
					cCodUniAtu := aGuiaAtu[2][nT][2][nY][GetField(cAliSIe+"_CODUNM",aSubItens)]
					cRdaOri    := aGuiaOri[2][nI][2][nJ][GetField(cAliSIe+"_NOMRDA",aSubItens)]
					cRdaAtu    := aGuiaAtu[2][nT][2][nY][GetField(cAliSIe+"_NOMRDA",aSubItens)]
					cNLancOri  := aGuiaOri[2][nI][2][nJ][GetField(cAliSIe+"_NLANC",aSubItens)]
					cNLancAtu  := aGuiaAtu[2][nT][2][nY][GetField(cAliSIe+"_NLANC",aSubItens)]
					lRDA	   := .F.
					lVlrPag    := .F.
					aSlvSubIt  := aClone(aSubItens)
					aSubItens  := {{cAliSIe+"_CODRDA"},{cAliSIe+"_VLRPAG"},{cAliSIe+"_BLOPAG"}}
			    	For nK := 1 to Len(aSubItens)
						   cCampoOri  := aSubItens[nK][1]
						   xDadoOri   := aGuiaOri[2][nI][2][nJ][GetField(cCampoOri,aSlvSubIt)]
						   xDadoAtu	  := aGuiaAtu[2][nT][2][nY][GetField(cCampoOri,aSlvSubIt)]

					       If  xDadoOri <> xDadoAtu
					            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ 548 - O sistema pagou o subitem de um procedimento para a RDA errada.    ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					    		If cAliSIe+"_CODRDA" $ cCampoOri

								    PLSPOSGLO(PLSINTPAD(),__aCdCri114[1],__aCdCri114[2],"1")
									aadd(aRet,{Fir_Node,__aCdCri114[1],PLSBCTDESC(),"PCOFXCANCEL"})
								    aadd(aRet,{Sec_Node,"",STR0089+"  ["+cGuiOri+"]","PCOFXCANCEL"}) //"Guia Estornada"
								    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadOri,cCodProOri)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadOri+cCodProOri,"BR8_DESCRI")})
								    aadd(aRet,{Thi_Node,"",cCodUniOri+' - '+alltrim(Posicione("BD3",1,xFilial("BD3")+cCodUniOri,"BD3_DESCRI"))})
								    aadd(aRet,{Thi_Node,"",xDadoOri  +' - '+ALLTRIM(cRdaOri) })
								    aadd(aRet,{Sec_Node,"",STR0090+"    ["+cGuiAtu+"]","PCOFXOK"}) //"Guia Clonada"
								    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadAtu,cCodProAtu)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadAtu+cCodProAtu,"BR8_DESCRI")})
								    aadd(aRet,{Thi_Node,"",cCodUniAtu+' - '+alltrim(Posicione("BD3",1,xFilial("BD3")+cCodUniAtu,"BD3_DESCRI"))})
								    aadd(aRet,{Thi_Node,"",xDadoAtu  +' - '+ALLTRIM(cRdaAtu) })
									aadd(aRet,{Sec_Node,"",STR0091,"ACAO.BMP"})                                             //"Acao de Estorno"
									aadd(aRet,{Thi_Node,"",STR0102}) //"Efetuar lancamento de debito a R.D.A da guia estornada no valor de pagamento do subitem do procedimento."
									aadd(aRet,{Thi_Node,"",STR0103}) //"Marcar o subitem do procedimento da guia estornada com a opcao de estorno de pagamento."
									aadd(aRet,{Thi_Node,"",STR0104}) //"Marcar o subitem do procedimento da guia clonada como liberado para pagamento."
									aadd(aAcoes,{__aCdCri114[1],cChavOri+cSequenOri+cCodUniOri+cNLancOri,cChavAtu+cSequenAtu+cCodUniAtu+cNLancAtu})
									lRDA := .T.
					    		Endif
					            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ 547 - Valor de pagamento, do subitem de um mesmo procedimento para a     ³
								//| mesma R.D.A, divergentes entre as duas guias.							 ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					    		If cAliSIe+"_VLRPAG" $ cCampoOri .and. !lRDA

								    PLSPOSGLO(PLSINTPAD(),__aCdCri113[1],__aCdCri113[2],"1")
									aadd(aRet,{Fir_Node,__aCdCri113[1],PLSBCTDESC(),"PCOFXCANCEL"})
								    aadd(aRet,{Sec_Node,"",STR0089+"  ["+cGuiOri+"]","PCOFXCANCEL"}) //"Guia Estornada"
								    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadOri,cCodProOri)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadOri+cCodProOri,"BR8_DESCRI")})
								    aadd(aRet,{Thi_Node,"",cCodUniOri+' - '+alltrim(Posicione("BD3",1,xFilial("BD3")+cCodUniOri,"BD3_DESCRI"))})
								    aadd(aRet,{Thi_Node,"",'R$ '+alltrim(TransForm(xDadoOri,PLSMONEY))})
								    aadd(aRet,{Sec_Node,"",STR0090+"    ["+cGuiAtu+"]","PCOFXOK"}) //"Guia Clonada"
								    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadAtu,cCodProAtu)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadAtu+cCodProAtu,"BR8_DESCRI")})
								    aadd(aRet,{Thi_Node,"",cCodUniAtu+' - '+alltrim(Posicione("BD3",1,xFilial("BD3")+cCodUniAtu,"BD3_DESCRI"))})
								    aadd(aRet,{Thi_Node,"",'R$ '+alltrim(TransForm(xDadoAtu,PLSMONEY))})
									aadd(aRet,{Sec_Node,"",STR0091,"ACAO.BMP"})                                                  //"Acao de Estorno"
									aadd(aRet,{Thi_Node,"",STR0105}) //"Efetuar lancamento de debito R.D.A da guia estornada no valor de pagamento do subitem do procedimento."
									aadd(aRet,{Thi_Node,"",STR0103}) //"Marcar o subitem do procedimento da guia estornada com a opcao de estorno de pagamento."
									aadd(aRet,{Thi_Node,"",STR0104}) //"Marcar o subitem do procedimento da guia clonada como liberado para pagamento."
									aadd(aAcoes,{__aCdCri113[1],cChavOri+cSequenOri+cCodUniOri+cNLancOri,cChavAtu+cSequenAtu+cCodUniAtu+cNLancAtu})
					    			lVlrPag := .T.
					    		Endif

					    		If cAliSIe+"_BLOPAG" $ cCampoOri .and. !lRDA .and. !lVlrPag .and. val(xDadoOri) <> val(xDadoAtu)
					    		    If Val(xDadoOri) == 1
									    PLSPOSGLO(PLSINTPAD(),__aCdCri151[1],__aCdCri151[2],"1")
										aadd(aRet,{Fir_Node,__aCdCri151[1],PLSBCTDESC(),"PCOFXCANCEL"})
									    aadd(aRet,{Sec_Node,"",STR0089+"  ["+cGuiOri+"]","PCOFXCANCEL"}) //"Guia Estornada"
									    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadOri,cCodProOri)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadOri+cCodProOri,"BR8_DESCRI")})
									    aadd(aRet,{Thi_Node,"",cCodUniOri+' - '+alltrim(Posicione("BD3",1,xFilial("BD3")+cCodUniOri,"BD3_DESCRI"))})
									    aadd(aRet,{Thi_Node,"",'Bloqueio - '+X3COMBO(cAliSIe+"_BLOPAG",xDadoOri)})
									    aadd(aRet,{Sec_Node,"",STR0090+"    ["+cGuiAtu+"]","PCOFXOK"}) //"Guia Clonada"
									    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadAtu,cCodProAtu)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadAtu+cCodProAtu,"BR8_DESCRI")})
									    aadd(aRet,{Thi_Node,"",cCodUniAtu+' - '+alltrim(Posicione("BD3",1,xFilial("BD3")+cCodUniAtu,"BD3_DESCRI"))})
									    aadd(aRet,{Thi_Node,"",'Bloqueio - '+X3COMBO(cAliSIe+"_BLOPAG",xDadoAtu)})
										aadd(aRet,{Sec_Node,"",STR0091,"ACAO.BMP"})                                                  //"Acao de Estorno"
										aadd(aRet,{Thi_Node,"",STR0104})  //"Marcar o subitem do procedimento da guia clonada como liberado para pagamento."
										aadd(aAcoes,{__aCdCri151[1],cChavOri+cSequenOri+cCodUniOri+cNLancOri,cChavAtu+cSequenAtu+cCodUniAtu+cNLancAtu,'1'})
					    			Else
					    			    PLSPOSGLO(PLSINTPAD(),__aCdCri151[1],__aCdCri151[2],"1")
										aadd(aRet,{Fir_Node,__aCdCri151[1],PLSBCTDESC(),"PCOFXCANCEL"})
									    aadd(aRet,{Sec_Node,"",STR0089+"  ["+cGuiOri+"]","PCOFXCANCEL"}) //"Guia Estornada"
									    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadOri,cCodProOri)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadOri+cCodProOri,"BR8_DESCRI")})
									    aadd(aRet,{Thi_Node,"",cCodUniOri+' - '+alltrim(Posicione("BD3",1,xFilial("BD3")+cCodUniOri,"BD3_DESCRI"))})
									    aadd(aRet,{Thi_Node,"",'Bloqueio - '+X3COMBO(cAliSIe+"_BLOPAG",xDadoOri)})
									    aadd(aRet,{Sec_Node,"",STR0090+"    ["+cGuiAtu+"]","PCOFXOK"}) //"Guia Clonada"
									    aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadAtu,cCodProAtu)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadAtu+cCodProAtu,"BR8_DESCRI")})
									    aadd(aRet,{Thi_Node,"",cCodUniAtu+' - '+alltrim(Posicione("BD3",1,xFilial("BD3")+cCodUniAtu,"BD3_DESCRI"))})
									    aadd(aRet,{Thi_Node,"",'Bloqueio - '+X3COMBO(cAliSIe+"_BLOPAG",xDadoAtu)})
										aadd(aRet,{Sec_Node,"",STR0091,"ACAO.BMP"})                                                  //"Acao de Estorno"
										aadd(aRet,{Thi_Node,"",STR0105})  //"Efetuar lancamento de debito R.D.A da guia estornada no valor de pagamento do subitem do procedimento."
										aadd(aRet,{Thi_Node,"",STR0103})  //"Marcar o subitem do procedimento da guia estornada com a opcao de estorno de pagamento."
										aadd(aAcoes,{__aCdCri151[1],cChavOri+cSequenOri+cCodUniOri+cNLancOri,cChavAtu+cSequenAtu+cCodUniAtu+cNLancAtu,'2'})
					    			Endif
					    		Endif
			    	       Endif
					Next
					aSubItens := aClone(aSlvSubIt)
	  			Endif
	  	Next
	Endif
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vou varrer cada evento da guia clonada									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to Len(aGuiaAtu[2])
	cSequenAtu := aGuiaAtu[2][nI][1][GetField(cAliIte+"_SEQUEN",aItens)]
	cCodProAtu := aGuiaAtu[2][nI][1][GetField(cAliIte+"_CODPRO",aItens)]
	cCodPadAtu := aGuiaAtu[2][nI][1][GetField(cAliIte+"_CODPAD",aItens)]
	cCodRdaAtu := aGuiaAtu[2][nI][1][GetField(cAliIte+"_CODRDA",aItens)]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Vou procurar o evento com esta sequencia na guia clonada				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nT:=aScan(aGuiaOri[2],{|x| x[1][GetField(cAliIte+"_SEQUEN",aItens)] == cSequenAtu })) == 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ 546 - Procedimento Nao encontrado na guia estornada						 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PLSPOSGLO(PLSINTPAD(),__aCdCri121[1],__aCdCri121[2],"1")
		aadd(aRet,{Fir_Node,__aCdCri121[1],PLSBCTDESC(),"PCOFXCANCEL"})
		aadd(aRet,{Sec_Node,"",STR0089+"  ["+cGuiOri+"]","PCOFXCANCEL"}) //"Guia Estornada"
		aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadOri,"")+' - '+STR0095})     //" Nao encontrado"
		aadd(aRet,{Sec_Node,"",STR0090+"    ["+cGuiAtu+"]","PCOFXOK"}) //"Guia Clonada"
		aadd(aRet,{Thi_Node,"",PLSPICPRO(cCodPadAtu,cCodProAtu)+' - '+ Posicione("BR8",1,xFilial("BR8")+cCodPadAtu+cCodProAtu,"BR8_DESCRI")})
		aadd(aRet,{Sec_Node,"",STR0091,"ACAO.BMP"}) //"Acao de Estorno"
		aadd(aRet,{Thi_Node,"",STR0099}) //"Marcar o procedimento da guia clonada como liberado para cobranca e pagamento."
		aadd(aAcoes,{__aCdCri121[1],cChavAtu+cSequenAtu+cCodPadAtu+cCodProAtu})
    Endif
Next

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GetField   ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Dada um campo, retorna se deve ser considerado nas divergenc³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
STATIC Function GetField(cCampo,aCabec)
LOCAL nRet := 0

If ValType(aCabec[1]) <> 'C'
	nRet := aScan(aCabec,{|x| alltrim(x[1]) == alltrim(cCampo)})
Else
	nRet := aScan(aCabec[2],{|x| alltrim(x[1]) == alltrim(cCampo)})
Endif
If nRet == 0
	MsgStop(STR0106+" ["+cCampo+"] "+STR0107) //"Erro na busca do campo"###"na rotina de estorno."
Endif

Return nRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³DesField   ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Dado um campo, retorno se ele deve ser desconsiderado		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/

static Function GetLocal(cAlias)
LOCAL aRet    := {}
LOCAL aSXB    := {}
LOCAL nJ      :=1
LOCAL nI      :=1
LOCAL aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
LOCAL oDlg,oSBtn1,oGrp2,oGet3,oGet4,oGet5,oSay6,oSay7,oSay8
LOCAL nOrdBCI := BCI->(IndexOrd())
LOCAL nRecBCI := BCI->(Recno())
LOCAL bValid  := {|| M->BCI_CODOPE := cOpeClo, ExistCpo("BCG",cLocClo,1)}
LOCAL bVali2  := {|| M->BCI_CODOPE := cOpeClo, ExistCpo("BA0",cOpeClo,1)}
LOCAL bVali3  := {|| BCI->(DbSetOrder(1)),If(BCI->(MsSeek(xFilial("BCI")+cOpeClo+cLocClo+cPegClo)), Iif(BCI->BCI_TIPGUI == cTipGui,.T.,Eval({|| Help("",1,"PLSA500032"),.F.})) ,Eval({|| Help("",1,"PLSA500031"),.F.})) }
cOpeClo := &(cAlias+"->("+cAlias+"_CODOPE)")
cLocClo := &(cAlias+"->("+cAlias+"_CODLDP)")
cPegClo := &(cAlias+"->("+cAlias+"_CODPEG)")
cTipGui := &(cAlias+"->("+cAlias+"_TIPGUI)")
M->BCI_CODOPE := cOpeClo //necessario para o f3 funcionar

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := STR0259 //"Informe aonde deve ser criada a guia clonada."
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 286
oDlg:nHeight := 193

oGrp2 := TGROUP():Create(oDlg)
oGrp2:cName := "oGrp2"
oGrp2:cCaption := ""
oGrp2:nLeft := 11
oGrp2:nTop := 6
oGrp2:nWidth := 257
oGrp2:nHeight := 151

@ 14,61 MSGET oGet3 VAR cOpeClo PICTURE "@R !.!!!"  SIZE 010,010 VALID Iif(!Empty(cOpeClo),Eval(bVali2),.T.) PIXEL OF oDlg F3 "B89PLS" hasbutton
@ 30,61 MSGET oGet4 VAR cLocClo PICTURE "@!"        SIZE 010,010 VALID Iif(!Empty(cLocClo),Eval(bValid),.T.) PIXEL OF oDlg F3 "BCGPLS" hasbutton
@ 46,61 MSGET oGet5 VAR cPegClo PICTURE "@!"        SIZE 025,010 VALID Iif(!Empty(cPegClo),Eval(bVali3),.T.) PIXEL OF oDlg F3 "B1IPLS" hasbutton

oSay6 := TSAY():Create(oDlg)
oSay6:cName := "oSay6"
oSay6:cCaption := STR0260 //"Operadora :"
oSay6:nLeft := 23
oSay6:nTop := 31
oSay6:nWidth := 65
oSay6:nHeight := 17

oSay7 := TSAY():Create(oDlg)
oSay7:cName := "oSay7"
oSay7:cCaption := STR0261 //"Local Digitação :"
oSay7:nLeft := 23
oSay7:nTop := 65
oSay7:nWidth := 89
oSay7:nHeight := 17

oSay8 := TSAY():Create(oDlg)
oSay8:cName := "oSay8"
oSay8:cCaption := "PEG : "
oSay8:nLeft := 23
oSay8:nTop := 95
oSay8:nWidth := 65
oSay8:nHeight := 17

oSBtn1 := SBUTTON():Create(oDlg)
oSBtn1:cName := "oSBtn1"
oSBtn1:cCaption := "OK"
oSBtn1:nLeft := 207
oSBtn1:nTop := 120
oSBtn1:nWidth := 52
oSBtn1:nHeight := 22
oSBtn1:bAction := {|| Iif(Eval(bValid) .and. Eval(bVali2) .and. Eval(bVali3),oDlg:End(),.f.) }

ACTIVATE MSDIALOG oDlg CENTERED

If Eval(bValid) .and. Eval(bVali2) .and. Eval(bVali3)
	aRet := {.T.,cOpeClo,cLocClo,cPegClo,BCI->BCI_CODRDA}
Else
	aRet := {.F.}
Endif
BCI->(DbSetORder(nOrdBCI))
BCI->(DbGoTo(nRecBCI))

Return aRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³DesField   ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Dado um campo, retorno se ele deve ser desconsiderado		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
STATIC Function DesField(cAliCp,cCampo)
LOCAL lRet    := .F.
LOCAL aFields := {"_DTGRCP","_INTFAT","_STAFAT","_NUMFAT","_OPEFAT","_NUMSE1",;
				  "_NUMLOT","_OPELOT","_SEQPF","_PERCEN","_VLRTPF","_VLRPAG",;
				  "_PERPF"}
LOCAL nI	  := 0

For nI:= 1 to Len(aFields)
	If cAliCp+aFields[nI] == alltrim(cCampo)
		lRet := .T.
		exit
	Endif
Next

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLAcaoEstor³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Dada uma lista de acoes eu tomo as acoes					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
//aGuiaOri - guia estornada
//aGuiaAtu - guia clone
Function PLAcaoEstor(aAcoes,aGuiaOri,aGuiaAtu,aCabec,aItens,aSubItens,cSeqEst,cAlias,cGuiOri,cGuiAtu)
LOCAL nI 		:= 0
LOCAL nVlrTPf   := 0
LOCAL nVlrPag	:= 0
LOCAL nVlrOri   := 0
LOCAL nVlrAtu   := 0
LOCAL cDebCre 	:= ""
LOCAL _cNivel    := ""
LOCAL cChaveGui  := ""
LOCAL cChaveOri  := ""
LOCAL cChaveAtu  := ""
LOCAL lBD7ConPag := .F.
LOCAL lBD7ConMrd := .F.
LOCAL lBD7ConCob := .F.
LOCAL lBD7ConMus := .F.
LOCAL cCodSeq    := PLSA625Cd("BSQ_CODSEQ","BSQ",1,"D_E_L_E_T_"," ")
LOCAL aCliente   := {}
LOCAL aLanPag	 := {}
LOCAL aLanCob	 := {}
LOCAL aRetAux	 := {}
LOCAL nOrdBA1	 := BA1->(IndexOrd())
LOCAL nRecBA1	 := BA1->(Recno())
LOCAL nOrdBD6	 := BD6->(IndexOrd())
LOCAL nRecBD6	 := BD6->(Recno())
LOCAL nOrdBD7	 := BD7->(IndexOrd())
LOCAL nRecBD7	 := BD7->(Recno())
LOCAL nOrdBGQ	 := BGQ->(IndexOrd())
LOCAL nRecBGQ	 := BGQ->(Recno())
LOCAL nOrdBSQ	 := BSQ->(IndexOrd())
LOCAL nRecBSQ	 := BSQ->(Recno())
LOCAL bRest      := {|| BA1->(DbSetOrder(nOrdBA1)),BA1->(DbGoTo(nRecBA1)),;
						BD6->(DbSetOrder(nOrdBD6)),BD6->(DbGoTo(nRecBD6)),;
						BD7->(DbSetOrder(nOrdBD7)),BD7->(DbGoTo(nRecBD7)),;
						BGQ->(DbSetOrder(nOrdBGQ)),BGQ->(DbGoTo(nRecBGQ)),;
						BSQ->(DbSetOrder(nOrdBSQ)),BSQ->(DbGoTo(nRecBSQ))}

BA1->(DbSetOrder(2))
BA1->(MsSeek(xFilial("BA1")+aGuiaOri[1][GetField(cAlias+"_OPEUSR",aCabec)]+aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]+aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]+aGuiaOri[1][GetField(cAlias+"_TIPREG",aCabec)]))

aCliente := PLSRETNCB(aGuiaOri[1][GetField(cAlias+"_OPEUSR",aCabec)],aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)],aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)],BA1->BA1_OPEORI)

aRetAux := PLSXVLDCAL(dDataBase,aGuiaAtu[1][GetField(cAlias+"_CODOPE",aCabec)],.T.,"","")

If aCliente[1]
	_cNivel := aCliente[5]
Endif

BarGauge1Set(Len(aAcoes))
For nI:=1 to Len(aAcoes)

	PLSPOSGLO(PLSINTPAD(),aAcoes[nI][1],nil,"1")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acao - 542							 									 ³
	//| nesta acao de estorno eu vou marcar os bd6 e bd7 da guia antiga como     |
	//| estornada a cobranca e vou gerar um credito para o usuario da guia       |
	//| estornada																 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aAcoes[nI][1] == __aCdCri117[1]

		IncProcG1(STR0109+" [ "+alltrim(__aCdCri117[1])+" - "+ alltrim(PLSBCTDESC())+" ]")
		ProcessMessage()
		cChaveGui := aGuiaOri[1][GetField(cAlias+"_CODOPE",aCabec)]+aGuiaOri[1][GetField(cAlias+"_CODLDP",aCabec)]+;
					 aGuiaOri[1][GetField(cAlias+"_CODPEG",aCabec)]+aGuiaOri[1][GetField(cAlias+"_NUMERO",aCabec)]+;
					 aGuiaOri[1][GetField(cAlias+"_ORIMOV",aCabec)]


		cChaveAtu := aGuiaAtu[1][GetField(cAlias+"_CODOPE",aCabec)]+aGuiaAtu[1][GetField(cAlias+"_CODLDP",aCabec)]+;
					 aGuiaAtu[1][GetField(cAlias+"_CODPEG",aCabec)]+aGuiaAtu[1][GetField(cAlias+"_NUMERO",aCabec)]+;
					 aGuiaAtu[1][GetField(cAlias+"_ORIMOV",aCabec)]

		BarGauge2Set(Len(aGuiaOri[2])+Len(aGuiaAtu[2]))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Aqui estou na guia origem											|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BD6->(DbSetOrder(1))
		If BD6->(MsSeek(xFilial("BD6")+cChaveGui))
		   While !BD6->(Eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cChaveGui

		   		IncProcG2(STR0108+" [ "+alltrim(BD6->BD6_CODPRO)+" - "+ subs(BD6->BD6_DESPRO,1,40)+" ]") //"Analisando procedimento"
				ProcessMessage()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se eu jah estornei a cobranca deste cara eu nao posso estornar      |
				//| denovo																|
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BD6->BD6_TPESTO == '3' .or. BD6->BD6_TPESTO == '4'

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ [1] XXX_CONCOB [2] XXX_CONPAG [3] XXX_CONMUS [4] XXX_CONMRD			|
					//| Cons.Cob? - Considera o registro na hora de gerar a cobrança ?      |
					//| Cons.Pag? - Considera o registro na hora de gerar o pagamento ?     |
					//| Cons.M.U? - Considera o registro como movimento do usuario?         |
					//| Cons.M.R? - Considera o registro como movimento da RDA?				|
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					BD6->(Reclock("BD6",.F.))
						BD6->BD6_CONMUS := '0'
					BD6->(MsUnlock())

					BD6->(DbSkip())
					loop
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ 1 - Nenhum                                                          |
				//| 2 - Estorno Pagamento                                               |
				//³ 3 - Estorno Cobranca                                                |
				//| 4 - Ambos															|
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BD6->(Reclock("BD6",.F.))
					If BD6->BD6_TPESTO == '2'
						BD6->BD6_TPESTO := '4'
					Elseif BD6->BD6_TPESTO == '1' .or. Empty(BD7->BD7_TPESTO)
						BD6->BD6_TPESTO := '3'
					Endif
					BD6->BD6_CONCOB := '0'
					BD6->BD6_CONMUS := '0'
				BD6->(MsUnlock())

				BD7->(DbSetOrder(1))
		    	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
		     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
				        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Busco o valor de participacao do usuario							³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nVlrTPf := BD7->BD7_VLRTPF

						If nVlrTPf > 0 .and. BD7->BD7_TPESTO <> '3' .and. BD7->BD7_TPESTO <> '4'
				          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						  //³ Busco o lancamento de credito 									  ³
						  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						  aCobPag := PlRetDeCre(BD7->BD7_CODRDA,BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG),aLanPag,aLanCob,'2')
				          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						  //³ Se teve participacao eu gravo o credito para o usuario da guia      |
						  //| estornada															  ³
						  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						  BSQ->(Reclock("BSQ",.T.))
								BSQ->BSQ_FILIAL := xFilial("BSQ")
								BSQ->BSQ_CODSEQ	:= cCodSeq
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Quando eh usuario de intercambio eu so gravo a operadora  			³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If BD6->BD6_OPEORI <> PlsIntPad()
									BSQ->BSQ_CODINT := BD6->BD6_OPEORI
								Else
									BSQ->BSQ_CODINT := aGuiaOri[1][GetField(cAlias+"_OPEUSR",aCabec)]
									BSQ->BSQ_CODEMP := aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]
									BSQ->BSQ_CONEMP := aGuiaOri[1][GetField(cAlias+"_CONEMP",aCabec)]
									BSQ->BSQ_VERCON := aGuiaOri[1][GetField(cAlias+"_VERCON",aCabec)]
									BSQ->BSQ_SUBCON := aGuiaOri[1][GetField(cAlias+"_SUBCON",aCabec)]
									BSQ->BSQ_VERSUB := aGuiaOri[1][GetField(cAlias+"_VERSUB",aCabec)]
									BSQ->BSQ_MATRIC := aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]
									BSQ->BSQ_USUARI := aGuiaOri[1][GetField(cAlias+"_OPEUSR",aCabec)]+;
														aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]+;
														aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]+;
														aGuiaOri[1][GetField(cAlias+"_TIPREG",aCabec)]+;
														aGuiaOri[1][GetField(cAlias+"_DIGITO",aCabec)]
								Endif
								BSQ->BSQ_ANO    := aGuiaOri[1][GetField(cAlias+"_ANOPAG",aCabec)]
								BSQ->BSQ_MES    := aGuiaOri[1][GetField(cAlias+"_MESPAG",aCabec)]
								BSQ->BSQ_CODLAN := aCobPag[1][2][1]
								BSQ->BSQ_COMISS := aCobPag[1][2][6]
								BSQ->BSQ_ATOCOO := aCobPag[1][2][7]
								BSQ->BSQ_INCIR  := aCobPag[1][2][8]
								BSQ->BSQ_REGCIR := aCobPag[1][2][9]
								BSQ->BSQ_INCISS := aCobPag[1][2][10]
								BSQ->BSQ_TIPO   := aCobPag[1][2][4]
								BSQ->BSQ_REGCIS := aCobPag[1][2][11]
								BSQ->BSQ_INCCON := aCobPag[1][2][12]
								BSQ->BSQ_REGCCO := aCobPag[1][2][13]
								BSQ->BSQ_INCPIS := aCobPag[1][2][14]
								BSQ->BSQ_REGCPI := aCobPag[1][2][15]
								BSQ->BSQ_INCCSL := aCobPag[1][2][16]
								BSQ->BSQ_REGCCS := aCobPag[1][2][17]
								BSQ->BSQ_INCINS := aCobPag[1][2][18]
								BSQ->BSQ_REGCIN := aCobPag[1][2][19]
								BSQ->BSQ_REGCI1 := aCobPag[1][2][20]
								BSQ->BSQ_VALOR  := nVlrTPf
								BSQ->BSQ_AUTOMA := '1'
								BSQ->BSQ_COBNIV := _cNivel
								BSQ->BSQ_SEQEST := cSeqEst
								BSQ->BSQ_CHVEST := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC)
						  		BSQ->BSQ_COPCRE := aCobPag[1][2][22]
								BSQ->BSQ_TIPPE  := aCobPag[1][2][21]

						  BSQ->(MsUnLock())
						  cCodSeq  := Soma1(cCodSeq)
					    Endif
		     			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ 1 - Nenhum                                                          |
						//| 2 - Estorno Pagamento                                               |
						//³ 3 - Estorno Cobranca                                                |
						//| 4 - Ambos															|
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			            BD7->(Reclock("BD7",.F.))
						If BD7->BD7_TPESTO == '2'
							BD7->BD7_TPESTO := '4'
						Elseif BD7->BD7_TPESTO == '1' .or. Empty(BD7->BD7_TPESTO)
							BD7->BD7_TPESTO := '3'
						Endif
						BD7->BD7_CONCOB := '0'
						BD7->BD7_CONMUS := '0'

						BD7->(MsUnlock())

		     			BD7->(DbSkip())
		     		Enddo
				Endif
				BD6->(DbSkip())
		   Enddo
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Aqui estou na guia clonada											|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BD6->(DbSetOrder(1))
		If BD6->(MsSeek(xFilial("BD6")+cChaveAtu))
		   While !BD6->(Eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cChaveAtu

				IncProcG2(STR0108+" [ "+alltrim(BD6->BD6_CODPRO)+" - "+ subs(BD6->BD6_DESPRO,1,40)+" ]") //"Analisando procedimento"
				ProcessMessage()

				BD6->(Reclock("BD6",.F.))
					BD6->BD6_CONCOB := '1'
					BD6->BD6_CONMUS := '1'
				BD6->(MsUnlock())

				BD7->(DbSetOrder(1))
		    	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
		     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

						BD7->(Reclock("BD7",.F.))
							BD7->BD7_CONCOB := '1'
							BD7->BD7_CONMUS := '1'
						BD7->(MsUnlock())

		        		BD7->(DbSkip())
					Enddo
				Endif
		   		BD6->(DbSkip())
		   Enddo
		Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| 544 - Procedimento nao encontrado na guia clonada.                  |
	//| 545 - Codigos de procedimentos divergentes entre as duas guias.     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf aAcoes[nI][1] == __aCdCri119[1] .or. aAcoes[nI][1] == __aCdCri120[1]

		IncProcG1(STR0109+" [ "+alltrim(aAcoes[nI][1])+" - "+ alltrim(PLSBCTDESC())+" ]") //"Analisando critica"
		ProcessMessage()
		cChavePro := aAcoes[nI][2]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Aqui estouna guia que foi estornada									|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BarGauge2Set(1)
		BD6->(DbSetOrder(1))
		If BD6->(MsSeek(xFilial("BD6")+cChavePro))

		   		IncProcG2(STR0108+" [ "+alltrim(BD6->BD6_CODPRO)+" - "+ subs(BD6->BD6_DESPRO,1,40)+" ]") //"Analisando procedimento"
				ProcessMessage()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se eu jah estornei a COBRANCA/PAGAMENTO deste cara eu nao 	        |
				//| posso estornar denovo												|
				//³ 1 - Nenhum                                                          |
				//| 2 - Estorno Pagamento                                               |
				//³ 3 - Estorno Cobranca                                                |
				//| 4 - Ambos															|
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BD6->BD6_TPESTO <> '4'

					BD6->(Reclock("BD6",.F.))
						BD6->BD6_TPESTO := '4'
						BD6->BD6_CONCOB := '0'
						BD6->BD6_CONPAG := '0'
						BD6->BD6_CONMUS := '0'
						BD6->BD6_CONMRD := '0'
					BD6->(MsUnlock())

					BD7->(DbSetOrder(1))
			    	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
			     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
			                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Busco o valor de participacao do usuario							³
							//³ Busco o valor de pagamento do prestador 							³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nVlrTPf := BD7->BD7_VLRTPF
							nVlrPag := BD7->BD7_VLRPAG

							If nVlrTPf > 0 .and. BD7->BD7_TPESTO <> '3' .and. BD7->BD7_TPESTO <> '4'
					  		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							  //³ Busco o lancamento de credito 										³
							  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							  aCobPag := PlRetDeCre(BD7->BD7_CODRDA,BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG),aLanPag,aLanCob,'2')
					          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							  //³ Se teve participacao eu gravo o credito para o usuario da guia      |
							  //| estornada															  ³
							  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							  BSQ->(Reclock("BSQ",.T.))
									BSQ->BSQ_FILIAL := xFilial("BSQ")
									BSQ->BSQ_CODSEQ	:= cCodSeq
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Quando eh usuario de intercambio eu so gravo a operadora  			³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If BD6->BD6_OPEORI <> PlsIntPad()
										BSQ->BSQ_CODINT := BD6->BD6_OPEORI
									Else
										BSQ->BSQ_CODINT := aGuiaOri[1][GetField(cAlias+"_OPEUSR",aCabec)]
										BSQ->BSQ_CODEMP := aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]
										BSQ->BSQ_CONEMP := aGuiaOri[1][GetField(cAlias+"_CONEMP",aCabec)]
										BSQ->BSQ_VERCON := aGuiaOri[1][GetField(cAlias+"_VERCON",aCabec)]
										BSQ->BSQ_SUBCON := aGuiaOri[1][GetField(cAlias+"_SUBCON",aCabec)]
										BSQ->BSQ_VERSUB := aGuiaOri[1][GetField(cAlias+"_VERSUB",aCabec)]
										BSQ->BSQ_MATRIC := aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]
										BSQ->BSQ_USUARI := aGuiaOri[1][GetField(cAlias+"_OPEUSR",aCabec)]+;
															aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]+;
															aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]+;
															aGuiaOri[1][GetField(cAlias+"_TIPREG",aCabec)]+;
															aGuiaOri[1][GetField(cAlias+"_DIGITO",aCabec)]
									Endif
									BSQ->BSQ_ANO    := aRetAux[4]
									BSQ->BSQ_MES    := aRetAux[5]
									BSQ->BSQ_CODLAN := aCobPag[1][2][1]
									BSQ->BSQ_COMISS := aCobPag[1][2][6]
									BSQ->BSQ_ATOCOO := aCobPag[1][2][7]
									BSQ->BSQ_INCIR  := aCobPag[1][2][8]
									BSQ->BSQ_TIPO   := aCobPag[1][2][4]
									BSQ->BSQ_REGCIR := aCobPag[1][2][9]
									BSQ->BSQ_INCISS := aCobPag[1][2][10]
									BSQ->BSQ_REGCIS := aCobPag[1][2][11]
									BSQ->BSQ_INCCON := aCobPag[1][2][12]
									BSQ->BSQ_REGCCO := aCobPag[1][2][13]
									BSQ->BSQ_INCPIS := aCobPag[1][2][14]
									BSQ->BSQ_REGCPI := aCobPag[1][2][15]
									BSQ->BSQ_INCCSL := aCobPag[1][2][16]
									BSQ->BSQ_REGCCS := aCobPag[1][2][17]
									BSQ->BSQ_INCINS := aCobPag[1][2][18]
									BSQ->BSQ_REGCIN := aCobPag[1][2][19]
									BSQ->BSQ_REGCI1 := aCobPag[1][2][20]
									BSQ->BSQ_VALOR  := nVlrTPf
									BSQ->BSQ_AUTOMA := '1'
									BSQ->BSQ_COBNIV := _cNivel
									BSQ->BSQ_SEQEST := cSeqEst
									BSQ->BSQ_CHVEST := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC)
									BSQ->BSQ_COPCRE := aCobPag[1][2][22]
									BSQ->BSQ_TIPPE  := aCobPag[1][2][21]

							  BSQ->(MsUnLock())
							  cCodSeq  := Soma1(cCodSeq)
						    Endif

			     			If nVlrPag > 0 .and. BD7->BD7_TPESTO <> '2' .and. BD7->BD7_TPESTO <> '4'
			     			  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							  //³ Busco o lancamento de debito 										  ³
							  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							  aCobPag := PlRetDeCre(BD7->BD7_CODRDA,BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG),aLanPag,aLanCob,'1')
					          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							  //³ Se teve participacao eu gravo o debito para a rda do bd7	          |
							  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

							  	BGQ->(Reclock("BGQ",.T.))
									BGQ->BGQ_FILIAL := xFilial("BGQ")
									BGQ->BGQ_CODSEQ := BGQ->(GETSX8NUM("BGQ","BGQ_CODSEQ"));BGQ->(Confirmsx8())
									BGQ->BGQ_CODIGO := BD7->BD7_CODRDA
									BGQ->BGQ_NOME   := BD7->BD7_NOMRDA
									BGQ->BGQ_ANO    := aRetAux[4]
									BGQ->BGQ_MES    := aRetAux[5]
									BGQ->BGQ_CODLAN := aCobPag[2][2][1]
									BGQ->BGQ_TIPO   := '1'
									BGQ->BGQ_LANAUT := '1'
									BGQ->BGQ_VALOR  := nVlrPag
									BGQ->BGQ_TIPOCT := aCobPag[2][2][6]
									BGQ->BGQ_QTDCH  := aCobPag[2][2][4]
									BGQ->BGQ_INCIR  := aCobPag[2][2][7]
									BGQ->BGQ_INCINS := aCobPag[2][2][8]
									BGQ->BGQ_INCPIS := aCobPag[2][2][9]
									BGQ->BGQ_INCCOF := aCobPag[2][2][10]
									BGQ->BGQ_INCCSL := aCobPag[2][2][11]
									BGQ->BGQ_VERBA	:= aCobPag[2][2][12]
									BGQ->BGQ_CODOPE := aGuiaOri[1][GetField(cAlias+"_CODOPE",aCabec)]
									BGQ->BGQ_CODEMP := aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]
									BGQ->BGQ_CONMFT := aCobPag[2][2][16]
									BGQ->BGQ_MATRIC := aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]
									BGQ->BGQ_CONEMP := aGuiaOri[1][GetField(cAlias+"_CONEMP",aCabec)]
									BGQ->BGQ_SUBCON := aGuiaOri[1][GetField(cAlias+"_SUBCON",aCabec)]
									BGQ->BGQ_SEQEST := cSeqEst
									BGQ->BGQ_COPCRE := aCobPag[2][2][19]
									BGQ->BGQ_TIPPE  := aCobPag[2][2][18]
			     					BGQ->BGQ_CHVEST := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC)
			     					BGQ->BGQ_INTERC := BD7->BD7_INTERC
									IF BGQ->(FieldPos("BGQ_INCISS")) > 0 .AND. LEN(aCobPag[2][2]) >= 20
										BGQ->BGQ_INCISS := aCobPag[2][2][20]
									EndIf
			     				BGQ->(MsUnLock())
			     			Endif
			     			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ 1 - Nenhum                                                          |
							//| 2 - Estorno Pagamento                                               |
							//³ 3 - Estorno Cobranca                                                |
							//| 4 - Ambos															|
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				            BD7->(Reclock("BD7",.F.))
								BD7->BD7_TPESTO := '4'
								BD7->BD7_CONCOB := '0'
								BD7->BD7_CONPAG := '0'
								BD7->BD7_CONMUS := '0'
								BD7->BD7_CONMRD := '0'

							BD7->(MsUnlock())

			     			BD7->(DbSkip())
			     		Enddo
					Endif
				Endif
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Agora estou na guia clonada											|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aAcoes[nI][1] == __aCdCri120[1]
			cChavePro := aAcoes[nI][3]
			BD6->(DbSetOrder(1))
			If BD6->(MsSeek(xFilial("BD6")+cChavePro))

		   		IncProcG2(STR0108+" [ "+alltrim(BD6->BD6_CODPRO)+" - "+ subs(BD6->BD6_DESPRO,1,40)+" ]") //"Analisando procedimento"
				ProcessMessage()
				BD6->(Reclock("BD6",.F.))
					BD6->BD6_CONCOB := '1'
					BD6->BD6_CONPAG := '1'
					BD6->BD6_CONMUS := '1'
					BD6->BD6_CONMRD := '1'
				BD6->(MsUnlock())
				BD7->(DbSetOrder(1))
			 	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
			     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

			       			BD7->(Reclock("BD7",.F.))
								BD7->BD7_CONCOB := '1'
								BD7->BD7_CONPAG := '1'
								BD7->BD7_CONMUS := '1'
								BD7->BD7_CONMRD := '1'
							BD7->(MsUnlock())
			       			BD7->(DbSkip())
						Enddo
				Endif
			Endif
		Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	546 - Valores divergentes entre os BD6_VLRTPF de duas guias			|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf aAcoes[nI][1] == __aCdCri112[1]

		IncProcG1(STR0109+" [ "+alltrim(aAcoes[nI][1])+" - "+ alltrim(PLSBCTDESC())+" ]") //"Analisando critica"
		ProcessMessage()

		cChaveOri := aAcoes[nI][2]
		cChaveAtu := aAcoes[nI][3]

		BarGauge2Set(2)
		BD6->(DbSetOrder(1))
		If BD6->(MsSeek(xFilial("BD6")+cChaveOri))

		   		IncProcG2(STR0108+" [ "+alltrim(BD6->BD6_CODPRO)+" - "+ subs(BD6->BD6_DESPRO,1,40)+" ]") //"Analisando procedimento"
				ProcessMessage()

				BD6->(Reclock("BD6",.F.))
					BD6->BD6_CONCOB := '0'
					BD6->BD6_CONMUS := '0'
				BD6->(MsUnlock())

				If BD6->BD6_TPESTO <> '4' .and. BD6->BD6_TPESTO <> '3'

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ 1 - Nenhum                                                          |
					//| 2 - Estorno Pagamento                                               |
					//³ 3 - Estorno Cobranca                                                |
					//| 4 - Ambos															|
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					BD6->(Reclock("BD6",.F.))
						If BD6->BD6_TPESTO == '2'
							BD6->BD6_TPESTO := '4'
						Elseif BD6->BD6_TPESTO == '1' .or. Empty(BD7->BD7_TPESTO)
							BD6->BD6_TPESTO := '3'
						Endif
					BD6->(MsUnlock())

					BD7->(DbSetOrder(1))
			    	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
			     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
			                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Busco o valor de participacao do usuario							³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nVlrTPf := BD7->BD7_VLRTPF

							If nVlrTPf > 0 .and. BD7->BD7_TPESTO <> '3' .and. BD7->BD7_TPESTO <> '4'
					  		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							  //³ Busco o lancamento de credito 										³
							  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							  aCobPag := PlRetDeCre(BD7->BD7_CODRDA,BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG),aLanPag,aLanCob,'2')
					          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							  //³ Se teve participacao eu gravo o credito para o usuario da guia      |
							  //| estornada															  ³
							  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							  BSQ->(Reclock("BSQ",.T.))
									BSQ->BSQ_FILIAL := xFilial("BSQ")
									BSQ->BSQ_CODSEQ	:= cCodSeq
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Quando eh usuario de intercambio eu so gravo a operadora  			³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If BD6->BD6_OPEORI <> PlsIntPad()
										BSQ->BSQ_CODINT := BD6->BD6_OPEORI
									Else
										BSQ->BSQ_CODINT := aGuiaOri[1][GetField(cAlias+"_OPEUSR",aCabec)]
										BSQ->BSQ_CODEMP := aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]
										BSQ->BSQ_CONEMP := aGuiaOri[1][GetField(cAlias+"_CONEMP",aCabec)]
										BSQ->BSQ_VERCON := aGuiaOri[1][GetField(cAlias+"_VERCON",aCabec)]
										BSQ->BSQ_SUBCON := aGuiaOri[1][GetField(cAlias+"_SUBCON",aCabec)]
										BSQ->BSQ_VERSUB := aGuiaOri[1][GetField(cAlias+"_VERSUB",aCabec)]
										BSQ->BSQ_MATRIC := aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]
										BSQ->BSQ_USUARI := aGuiaOri[1][GetField(cAlias+"_OPEUSR",aCabec)]+;
															aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]+;
															aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]+;
															aGuiaOri[1][GetField(cAlias+"_TIPREG",aCabec)]+;
															aGuiaOri[1][GetField(cAlias+"_DIGITO",aCabec)]
									Endif
									BSQ->BSQ_ANO    := aRetAux[4]
									BSQ->BSQ_MES    := aRetAux[5]
									BSQ->BSQ_CODLAN := aCobPag[1][2][1]
									BSQ->BSQ_TIPO   := aCobPag[1][2][4]
									BSQ->BSQ_COMISS := aCobPag[1][2][6]
									BSQ->BSQ_ATOCOO := aCobPag[1][2][7]
									BSQ->BSQ_INCIR  := aCobPag[1][2][8]
									BSQ->BSQ_REGCIR := aCobPag[1][2][9]
									BSQ->BSQ_INCISS := aCobPag[1][2][10]
									BSQ->BSQ_REGCIS := aCobPag[1][2][11]
									BSQ->BSQ_INCCON := aCobPag[1][2][12]
									BSQ->BSQ_REGCCO := aCobPag[1][2][13]
									BSQ->BSQ_INCPIS := aCobPag[1][2][14]
									BSQ->BSQ_REGCPI := aCobPag[1][2][15]
									BSQ->BSQ_INCCSL := aCobPag[1][2][16]
									BSQ->BSQ_REGCCS := aCobPag[1][2][17]
									BSQ->BSQ_INCINS := aCobPag[1][2][18]
									BSQ->BSQ_REGCIN := aCobPag[1][2][19]
									BSQ->BSQ_REGCI1 := aCobPag[1][2][20]
									BSQ->BSQ_VALOR  := nVlrTPf
									BSQ->BSQ_AUTOMA := '1'
									BSQ->BSQ_COBNIV := _cNivel
									BSQ->BSQ_SEQEST := cSeqEst
									BSQ->BSQ_CHVEST := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC)
									BSQ->BSQ_COPCRE := aCobPag[1][2][22]
									BSQ->BSQ_TIPPE  := aCobPag[1][2][21]

							  BSQ->(MsUnLock())
							  cCodSeq  := Soma1(cCodSeq)
						    Endif
		                	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ 1 - Nenhum                                                          |
							//| 2 - Estorno Pagamento                                               |
							//³ 3 - Estorno Cobranca                                                |
							//| 4 - Ambos															|
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				            BD7->(Reclock("BD7",.F.))
							If BD7->BD7_TPESTO == '2'
								BD7->BD7_TPESTO := '4'
							Elseif BD7->BD7_TPESTO == '1' .or. Empty(BD7->BD7_TPESTO)
								BD7->BD7_TPESTO := '3'
							Endif
								BD7->BD7_CONCOB := '0'
								BD7->BD7_CONMUS := '0'
							BD7->(MsUnlock())

		                	BD7->(DbSkip())
		                Enddo
				    Endif
			Endif
		Endif

		BD6->(DbSetOrder(1))
		If BD6->(MsSeek(xFilial("BD6")+cChaveAtu))

			   		IncProcG2(STR0108+" [ "+alltrim(BD6->BD6_CODPRO)+" - "+ subs(BD6->BD6_DESPRO,1,40)+" ]") //"Analisando procedimento"
					ProcessMessage()

					BD6->(Reclock("BD6",.F.))
					BD6->BD6_CONCOB := '1'
					BD6->BD6_CONMUS := '1'
					BD6->(MsUnlock())

					BD7->(DbSetOrder(1))
			    	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
			     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

							BD7->(Reclock("BD7",.F.))
								BD7->BD7_CONCOB := '1'
								BD7->BD7_CONMUS := '1'
							BD7->(MsUnlock())

							BD7->(DbSkip())
						Enddo
		            Endif
		Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	548 - Codigo da R.D.A para pagamento de um mesmo subitem divergentes|
	//| entre as guias														|
	//| 547 - Valor de pagamento, do subitem de um mesmo procedimento para  |
	//| a mesma R.D.A, divergentes entre as guias							|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf aAcoes[nI][1] == __aCdCri114[1] .or. aAcoes[nI][1] == __aCdCri113[1]

		IncProcG1(STR0109+" [ "+alltrim(aAcoes[nI][1])+" - "+ alltrim(PLSBCTDESC())+" ]") //"Analisando critica"
		ProcessMessage()

		cChaveOri := aAcoes[nI][2]
		cChaveAtu := aAcoes[nI][3]

		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+cChaveOri))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Busco o valor de participacao do usuario							³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nVlrPag := BD7->BD7_VLRPAG

			If nVlrPag > 0 .and. BD7->BD7_TPESTO <> '2' .and. BD7->BD7_TPESTO <> '4'
		  		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  //³ Busco o lancamento de dbedito 									  ³
				  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				  aCobPag := PlRetDeCre(BD7->BD7_CODRDA,BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG),aLanPag,aLanCob,'1')

				  BGQ->(Reclock("BGQ",.T.))
					  BGQ->BGQ_FILIAL := xFilial("BGQ")
				      BGQ->BGQ_CODSEQ := BGQ->(GETSX8NUM("BGQ","BGQ_CODSEQ"));BGQ->(Confirmsx8())
			          BGQ->BGQ_CODIGO := BD7->BD7_CODRDA
					  BGQ->BGQ_NOME   := BD7->BD7_NOMRDA
					  BGQ->BGQ_ANO    := aRetAux[4]
					  BGQ->BGQ_MES    := aRetAux[5]
					  BGQ->BGQ_CODLAN := aCobPag[2][2][1]
					  BGQ->BGQ_TIPO   := '1'
					  BGQ->BGQ_LANAUT := '1'
					  BGQ->BGQ_VALOR  := nVlrPag
					  BGQ->BGQ_TIPOCT := aCobPag[2][2][6]
					  BGQ->BGQ_QTDCH  := aCobPag[2][2][4]
					  BGQ->BGQ_INCIR  := aCobPag[2][2][7]
					  BGQ->BGQ_INCINS := aCobPag[2][2][8]
					  BGQ->BGQ_INCPIS := aCobPag[2][2][9]
					  BGQ->BGQ_INCCOF := aCobPag[2][2][10]
					  BGQ->BGQ_INCCSL := aCobPag[2][2][11]
					  BGQ->BGQ_VERBA  := aCobPag[2][2][12]
					  BGQ->BGQ_CODOPE := aGuiaOri[1][GetField(cAlias+"_CODOPE",aCabec)]
					  BGQ->BGQ_CODEMP := aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]
					  BGQ->BGQ_CONMFT := aCobPag[2][2][16]
					  BGQ->BGQ_MATRIC := aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]
					  BGQ->BGQ_CONEMP := aGuiaOri[1][GetField(cAlias+"_CONEMP",aCabec)]
					  BGQ->BGQ_SUBCON := aGuiaOri[1][GetField(cAlias+"_SUBCON",aCabec)]
					  BGQ->BGQ_SEQEST := cSeqEst
					  BGQ->BGQ_COPCRE := aCobPag[2][2][19]
					  BGQ->BGQ_TIPPE  := aCobPag[2][2][18]
				      BGQ->BGQ_CHVEST := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC)
				  	  BGQ->BGQ_INTERC := BD7->BD7_INTERC
				  	  IF BGQ->(FieldPos("BGQ_INCISS")) > 0 .AND. LEN(aCobPag[2][2]) >= 20
				  	  	BGQ->BGQ_INCISS := aCobPag[2][2][20]
				  	  EndIf
				  BGQ->(MsUnLock())
			Endif
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ 1 - Nenhum                                                          |
			//| 2 - Estorno Pagamento                                               |
			//³ 3 - Estorno Cobranca                                                |
			//| 4 - Ambos															|
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BD7->(Reclock("BD7",.F.))
			If BD7->BD7_TPESTO == '3'
				BD7->BD7_TPESTO := '4'
			Elseif BD7->BD7_TPESTO == '1' .or. Empty(BD7->BD7_TPESTO)
				BD7->BD7_TPESTO := '2'
			Endif
			BD7->BD7_CONPAG := '0'
			BD7->BD7_CONMRD := '0'
			BD7->(MsUnlock())
		Endif
		BD7->(DbSetOrder(1))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Agora estou na guia estornada										|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If BD7->(MsSeek(xFilial("BD7")+cChaveAtu))
			BD7->(Reclock("BD7",.F.))
			BD7->BD7_CONPAG := '1'
			BD7->BD7_CONMRD := '1'
			BD7->(MsUnlock())
		Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	546 - Procedimento nao encontrado na guia estornada					|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf aAcoes[nI][1] == __aCdCri121[1]

		IncProcG1(STR0109+" [ "+alltrim(aAcoes[nI][1])+" - "+ alltrim(PLSBCTDESC())+" ]") //"Analisando critica"
		ProcessMessage()

		cChaveAtu := aAcoes[nI][2]

		BD6->(DbSetOrder(1))
		If BD6->(MsSeek(xFilial("BD6")+cChaveAtu))

    		BD6->(Reclock("BD6",.F.))
				BD6->BD6_CONCOB := '1'
				BD6->BD6_CONMUS := '1'
				BD6->BD6_CONPAG := '1'
				BD6->BD6_CONMRD := '1'
			BD6->(MsUnlock())

    		BD7->(DbSetOrder(1))
		   	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
		     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

							BD7->(Reclock("BD7",.F.))
								BD7->BD7_CONCOB := '1'
								BD7->BD7_CONMUS := '1'
								BD7->BD7_CONPAG := '1'
								BD7->BD7_CONMRD := '1'
							BD7->(MsUnlock())

							BD7->(DbSkip())
					Enddo
		    Endif
    	Endif
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	557 - Subitem nao localizado na guia clonada.						|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    ElseIf aAcoes[nI][1] == __aCdCri149[1]
		IncProcG1(STR0109+" [ "+alltrim(__aCdCri149[1])+" - "+ alltrim(PLSBCTDESC())+" ]")
		ProcessMessage()

		cChaveOri := aAcoes[nI][2]

		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+cChaveOri))
			nVlrPag := BD7->BD7_VLRPAG

			If nVlrPag > 0 .and. BD7->BD7_TPESTO <> '2' .and. BD7->BD7_TPESTO <> '4'
		  		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  //³ Busco o lancamento de dbedito 									  ³
				  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				  aCobPag := PlRetDeCre(BD7->BD7_CODRDA,BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG),aLanPag,aLanCob,'1')

				  BGQ->(Reclock("BGQ",.T.))
					  BGQ->BGQ_FILIAL := xFilial("BGQ")
				      BGQ->BGQ_CODSEQ := BGQ->(GETSX8NUM("BGQ","BGQ_CODSEQ"));BGQ->(Confirmsx8())
			          BGQ->BGQ_CODIGO := BD7->BD7_CODRDA
					  BGQ->BGQ_NOME   := BD7->BD7_NOMRDA
					  BGQ->BGQ_ANO    := aRetAux[4]
					  BGQ->BGQ_MES    := aRetAux[5]
					  BGQ->BGQ_CODLAN := aCobPag[2][2][1]
					  BGQ->BGQ_TIPO   := '1'
					  BGQ->BGQ_LANAUT := '1'
					  BGQ->BGQ_VALOR  := nVlrPag
					  BGQ->BGQ_TIPOCT := aCobPag[2][2][6]
					  BGQ->BGQ_QTDCH  := aCobPag[2][2][4]
					  BGQ->BGQ_INCIR  := aCobPag[2][2][7]
					  BGQ->BGQ_INCINS := aCobPag[2][2][8]
					  BGQ->BGQ_INCPIS := aCobPag[2][2][9]
					  BGQ->BGQ_INCCOF := aCobPag[2][2][10]
					  BGQ->BGQ_INCCSL := aCobPag[2][2][11]
					  BGQ->BGQ_VERBA  := aCobPag[2][2][12]
					  BGQ->BGQ_CODOPE := aGuiaOri[1][GetField(cAlias+"_CODOPE",aCabec)]
					  BGQ->BGQ_CODEMP := aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]
					  BGQ->BGQ_CONMFT := aCobPag[2][2][16]
					  BGQ->BGQ_MATRIC := aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]
					  BGQ->BGQ_CONEMP := aGuiaOri[1][GetField(cAlias+"_CONEMP",aCabec)]
					  BGQ->BGQ_SUBCON := aGuiaOri[1][GetField(cAlias+"_SUBCON",aCabec)]
					  BGQ->BGQ_SEQEST := cSeqEst
					  BGQ->BGQ_COPCRE := aCobPag[2][2][19]
					  BGQ->BGQ_TIPPE  := aCobPag[2][2][18]
				      BGQ->BGQ_CHVEST := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC)
				      BGQ->BGQ_INTERC := BD7->BD7_INTERC
				      IF BGQ->(FieldPos("BGQ_INCISS")) > 0 .AND. LEN(aCobPag[2][2]) >= 20
				      	BGQ->BGQ_INCISS := aCobPag[2][2][20]
				      EndIf
				  BGQ->(MsUnLock())
			Endif
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ 1 - Nenhum                                                          |
			//| 2 - Estorno Pagamento                                               |
			//³ 3 - Estorno Cobranca                                                |
			//| 4 - Ambos															|
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BD7->(Reclock("BD7",.F.))
			If BD7->BD7_TPESTO == '3'
				BD7->BD7_TPESTO := '4'
			Elseif BD7->BD7_TPESTO == '1' .or. Empty(BD7->BD7_TPESTO)
				BD7->BD7_TPESTO := '2'
			Endif
			BD7->BD7_CONPAG := '0'
			BD7->BD7_CONMRD := '0'
			BD7->(MsUnlock())
		Endif
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	558 - Bloqueio de cobranca divergente entre os procedimentos.		|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf aAcoes[nI][1] == __aCdCri150[1]
		IncProcG1(STR0109+" [ "+alltrim(aAcoes[nI][1])+" - "+ alltrim(PLSBCTDESC())+" ]") //"Analisando critica"
		ProcessMessage()

		If  aAcoes[nI][4] == '1' //tipo um

			BD6->(DbSetOrder(1))
			If BD6->(MsSeek(xFilial("BD6")+aAcoes[nI][3]))

		    		BD6->(Reclock("BD6",.F.))
						BD6->BD6_CONCOB := '1'
						BD6->BD6_CONMUS := '1'
					BD6->(MsUnlock())

		    		BD7->(DbSetOrder(1))
				   	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
				    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
				     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

									BD7->(Reclock("BD7",.F.))
										BD7->BD7_CONCOB := '1'
										BD7->BD7_CONMUS := '1'
									BD7->(MsUnlock())

									BD7->(DbSkip())
							Enddo
				    Endif
		    Endif

		Else
			BD6->(DbSetOrder(1))
			If BD6->(MsSeek(xFilial("BD6")+aAcoes[nI][2]))

		    		BD7->(DbSetOrder(1))
				   	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
				    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
				     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Busco o valor de participacao do usuario							³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									nVlrTPf := BD7->BD7_VLRTPF

									If nVlrTPf > 0 .and. BD7->BD7_TPESTO <> '3' .and. BD7->BD7_TPESTO <> '4'
							  		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									  //³ Busco o lancamento de credito 										³
									  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									  aCobPag := PlRetDeCre(BD7->BD7_CODRDA,BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG),aLanPag,aLanCob,'2')
							          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									  //³ Se teve participacao eu gravo o credito para o usuario da guia      |
									  //| estornada															  ³
									  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									  BSQ->(Reclock("BSQ",.T.))
											BSQ->BSQ_FILIAL := xFilial("BSQ")
											BSQ->BSQ_CODSEQ	:= cCodSeq
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³ Quando eh usuario de intercambio eu so gravo a operadora  			³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											If BD6->BD6_OPEORI <> PlsIntPad()
												BSQ->BSQ_CODINT := BD6->BD6_OPEORI
											Else
												BSQ->BSQ_CODINT := aGuiaOri[1][GetField(cAlias+"_OPEUSR",aCabec)]
												BSQ->BSQ_CODEMP := aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]
												BSQ->BSQ_CONEMP := aGuiaOri[1][GetField(cAlias+"_CONEMP",aCabec)]
												BSQ->BSQ_VERCON := aGuiaOri[1][GetField(cAlias+"_VERCON",aCabec)]
												BSQ->BSQ_SUBCON := aGuiaOri[1][GetField(cAlias+"_SUBCON",aCabec)]
												BSQ->BSQ_VERSUB := aGuiaOri[1][GetField(cAlias+"_VERSUB",aCabec)]
												BSQ->BSQ_MATRIC := aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]
												BSQ->BSQ_USUARI := aGuiaOri[1][GetField(cAlias+"_OPEUSR",aCabec)]+;
												 				     aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]+;
																     aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]+;
																     aGuiaOri[1][GetField(cAlias+"_TIPREG",aCabec)]+;
																     aGuiaOri[1][GetField(cAlias+"_DIGITO",aCabec)]
											Endif
											BSQ->BSQ_ANO    := aRetAux[4]
											BSQ->BSQ_MES    := aRetAux[5]
											BSQ->BSQ_CODLAN := aCobPag[1][2][1]
											BSQ->BSQ_TIPO   := aCobPag[1][2][4]
											BSQ->BSQ_COMISS := aCobPag[1][2][6]
											BSQ->BSQ_ATOCOO := aCobPag[1][2][7]
											BSQ->BSQ_INCIR  := aCobPag[1][2][8]
											BSQ->BSQ_REGCIR := aCobPag[1][2][9]
											BSQ->BSQ_INCISS := aCobPag[1][2][10]
											BSQ->BSQ_REGCIS := aCobPag[1][2][11]
											BSQ->BSQ_INCCON := aCobPag[1][2][12]
											BSQ->BSQ_REGCCO := aCobPag[1][2][13]
											BSQ->BSQ_INCPIS := aCobPag[1][2][14]
											BSQ->BSQ_REGCPI := aCobPag[1][2][15]
											BSQ->BSQ_INCCSL := aCobPag[1][2][16]
											BSQ->BSQ_REGCCS := aCobPag[1][2][17]
											BSQ->BSQ_INCINS := aCobPag[1][2][18]
											BSQ->BSQ_REGCIN := aCobPag[1][2][19]
											BSQ->BSQ_REGCI1 := aCobPag[1][2][20]
											BSQ->BSQ_VALOR  := nVlrTPf
											BSQ->BSQ_AUTOMA := '1'
											BSQ->BSQ_COBNIV := _cNivel
											BSQ->BSQ_SEQEST := cSeqEst
											BSQ->BSQ_CHVEST := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC)
											BSQ->BSQ_COPCRE := aCobPag[1][2][22]
											BSQ->BSQ_TIPPE  := aCobPag[1][2][21]

									  BSQ->(MsUnLock())
									  cCodSeq  := Soma1(cCodSeq)
									  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									  //³ 1 - Nenhum                                                          |
									  //| 2 - Estorno Pagamento                                               |
									  //³ 3 - Estorno Cobranca                                                |
									  //| 4 - Ambos															  |
									  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							          BD7->(Reclock("BD7",.F.))
									  If BD7->BD7_TPESTO == '2'
											BD7->BD7_TPESTO := '4'
									  Elseif BD7->BD7_TPESTO == '1' .or. Empty(BD7->BD7_TPESTO)
											BD7->BD7_TPESTO := '3'
									  Endif
									  BD7->BD7_CONCOB := '0'
									  BD7->BD7_CONMUS := '0'
									  BD7->(MsUnlock())

									Endif
									BD7->(DbSkip())
							Enddo
				    Endif
		    Endif
			//vou lah no clone
			BD6->(DbSetOrder(1))
			If BD6->(MsSeek(xFilial("BD6")+aAcoes[nI][3]))

		    		BD6->(Reclock("BD6",.F.))
						BD6->BD6_CONCOB := '1'
						BD6->BD6_CONMUS := '1'
					BD6->(MsUnlock())

		    		BD7->(DbSetOrder(1))
				   	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
				    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
				     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

									BD7->(Reclock("BD7",.F.))
										BD7->BD7_CONCOB := '1'
										BD7->BD7_CONMUS := '1'
									BD7->(MsUnlock())

									BD7->(DbSkip())
							Enddo
				    Endif
		    Endif

		Endif
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	559 - Bloqueio de pagamento divergente entre os procedimentos.		|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf aAcoes[nI][1]  == __aCdCri151[1]
		If aAcoes[nI][4] == '1'
			BD7->(DbSetOrder(1))
			If BD7->(MsSeek(xFilial("BD7")+aAcoes[nI][3]))
					BD7->(Reclock("BD7",.F.))
					BD7->BD7_CONPAG := '1'
					BD7->BD7_CONMRD := '1'
					BD7->(MsUnlock())
			Endif
		Else
			BD7->(DbSetOrder(1))
			If BD7->(MsSeek(xFilial("BD7")+aAcoes[nI][2]))
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Busco o valor de participacao do usuario							³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nVlrPag := BD7->BD7_VLRPAG

					If nVlrPag > 0 .and. BD7->BD7_TPESTO <> '2' .and. BD7->BD7_TPESTO <> '4'
				  		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						  //³ Busco o lancamento de dbedito 									  ³
						  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						  aCobPag := PlRetDeCre(BD7->BD7_CODRDA,BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG),aLanPag,aLanCob,'1')

						  BGQ->(Reclock("BGQ",.T.))
							  BGQ->BGQ_FILIAL := xFilial("BGQ")
						      BGQ->BGQ_CODSEQ := BGQ->(GETSX8NUM("BGQ","BGQ_CODSEQ"));BGQ->(Confirmsx8())
					          BGQ->BGQ_CODIGO := BD7->BD7_CODRDA
							  BGQ->BGQ_NOME   := BD7->BD7_NOMRDA
							  BGQ->BGQ_ANO    := aRetAux[4]
							  BGQ->BGQ_MES    := aRetAux[5]
							  BGQ->BGQ_CODLAN := aCobPag[2][2][1]
							  BGQ->BGQ_TIPO   := '1'
							  BGQ->BGQ_LANAUT := '1'
							  BGQ->BGQ_VALOR  := nVlrPag
							  BGQ->BGQ_TIPOCT := aCobPag[2][2][6]
							  BGQ->BGQ_QTDCH  := aCobPag[2][2][4]
							  BGQ->BGQ_INCIR  := aCobPag[2][2][7]
							  BGQ->BGQ_INCINS := aCobPag[2][2][8]
							  BGQ->BGQ_INCPIS := aCobPag[2][2][9]
							  BGQ->BGQ_INCCOF := aCobPag[2][2][10]
							  BGQ->BGQ_INCCSL := aCobPag[2][2][11]
							  BGQ->BGQ_VERBA  := aCobPag[2][2][12]
							  BGQ->BGQ_CODOPE := aGuiaOri[1][GetField(cAlias+"_CODOPE",aCabec)]
							  BGQ->BGQ_CODEMP := aGuiaOri[1][GetField(cAlias+"_CODEMP",aCabec)]
							  BGQ->BGQ_CONMFT := aCobPag[2][2][16]
							  BGQ->BGQ_MATRIC := aGuiaOri[1][GetField(cAlias+"_MATRIC",aCabec)]
							  BGQ->BGQ_CONEMP := aGuiaOri[1][GetField(cAlias+"_CONEMP",aCabec)]
							  BGQ->BGQ_SUBCON := aGuiaOri[1][GetField(cAlias+"_SUBCON",aCabec)]
							  BGQ->BGQ_SEQEST := cSeqEst
							  BGQ->BGQ_COPCRE := aCobPag[2][2][19]
							  BGQ->BGQ_TIPPE  := aCobPag[2][2][18]
						      BGQ->BGQ_CHVEST := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC)
						  	  BGQ->BGQ_INTERC := BD7->BD7_INTERC
						  	  IF BGQ->(FieldPos("BGQ_INCISS")) > 0 .AND. LEN(aCobPag[2][2]) >= 20
						  	     BGQ->BGQ_INCISS := aCobPag[2][2][20]
						  	  EndIf
						  BGQ->(MsUnLock())
					Endif
				    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ 1 - Nenhum                                                          |
					//| 2 - Estorno Pagamento                                               |
					//³ 3 - Estorno Cobranca                                                |
					//| 4 - Ambos															|
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					BD7->(Reclock("BD7",.F.))
					If BD7->BD7_TPESTO == '3'
						BD7->BD7_TPESTO := '4'
					Elseif BD7->BD7_TPESTO == '1' .or. Empty(BD7->BD7_TPESTO)
						BD7->BD7_TPESTO := '2'
					Endif
					BD7->BD7_CONPAG := '0'
					BD7->BD7_CONMRD := '0'
					BD7->(MsUnlock())
				Endif

				//vou lah no clone
				BD7->(DbSetOrder(1))
				If BD7->(MsSeek(xFilial("BD7")+aAcoes[nI][3]))
					BD7->(Reclock("BD7",.F.))
					BD7->BD7_CONPAG := '1'
					BD7->BD7_CONMRD := '1'
					BD7->(MsUnlock())
				Endif
		Endif
	Endif
Next
BarGauge1Set(2)
IncProcG1(STR0110) //"Atualizações finais na guia estornada"
ProcessMessage()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizacoes finais guia estornada									|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BD6->(DbSetOrder(1))
If BD6->(MsSeek(xFilial("BD6")+cGuiOri))
	While !BD6->(Eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cGuiOri

	IncProcG2(STR0108+" [ "+alltrim(BD6->BD6_CODPRO)+" - "+ subs(BD6->BD6_DESPRO,1,40)+" ]") //"Analisando procedimento"
	ProcessMessage()

	lBD7ConPag := .F.
	lBD7ConMrd := .F.
	lBD7ConCob := .F.
	lBD7ConMus := .F.

	BD7->(DbSetOrder(1))
	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

			If BD7->BD7_CONPAG == '0'
				lBD7ConPag := .T.
			Endif
			If BD7->BD7_CONMRD == '0'
				lBD7ConMrd := .T.
			Endif
			If BD7->BD7_CONCOB == '0'
				lBD7ConCob := .T.
			Endif
			If BD7->BD7_CONMUS == '0'
				lBD7ConMus := .T.
			Endif
			BD7->(DbSkip())
		Enddo
	Endif

	BD6->(Reclock("BD6",.F.))
		If !lBD7ConPag
			BD6->BD6_CONPAG := '1'
		Endif
		If !lBD7ConMrd
			BD6->BD6_CONMRD := '1'
		Endif
		If !lBD7ConCob
			BD6->BD6_CONCOB := '1'
		Endif
		If !lBD7ConMus
			BD6->BD6_CONMUS := '1'
		Endif
	BD6->(MsUnlock())

	BD6->(DbSkip())
	Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizacoes finais guia clonada										|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProcG1(STR0111) //"Atualizações finais na guia clonada"
ProcessMessage()
BD6->(DbSetOrder(1))
If BD6->(MsSeek(xFilial("BD6")+cGuiAtu))
	While !BD6->(Eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cGuiAtu

	IncProcG2(STR0108+" [ "+alltrim(BD6->BD6_CODPRO)+" - "+ subs(BD6->BD6_DESPRO,1,40)+" ]") //"Analisando procedimento"
	ProcessMessage()

	lBD7ConPag := .F.
	lBD7ConMrd := .F.
	lBD7ConCob := .F.
	lBD7ConMus := .F.

	BD7->(DbSetOrder(1))
	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

			If BD7->BD7_CONPAG == '0'
				lBD7ConPag := .T.
			Endif
			If BD7->BD7_CONMRD == '0'
				lBD7ConMrd := .T.
			Endif
			If BD7->BD7_CONCOB == '0'
				lBD7ConCob := .T.
			Endif
			If BD7->BD7_CONMUS == '0'
				lBD7ConMus := .T.
			Endif

			BD7->(DbSkip())
		Enddo
	Endif

	BD6->(Reclock("BD6",.F.))
		If !lBD7ConPag
			BD6->BD6_CONPAG := '1'
		Endif
		If !lBD7ConMrd
			BD6->BD6_CONMRD := '1'
		Endif
		If !lBD7ConCob
			BD6->BD6_CONCOB := '1'
		Endif
		If !lBD7ConMus
			BD6->BD6_CONMUS := '1'
		Endif
	BD6->(MsUnlock())

	BD6->(DbSkip())

	Enddo
Endif


Eval(bRest)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA500EXC ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Vou excluir a guia clonada								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PLSA500EXC(cAlias,nReg,nOpc,aFields,lMsg)
LOCAL cChaveGui := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
LOCAL cChaveAtu := "" //chave do clone
LOCAL cChaveOri := ""//chave da guia origem
LOCAL aArea		:= GetArea()
DEFAULT lMsg    := .T.

if PLVLDBLQCO(dDataBase, {"PLS011"}, lMsg) //verifica se a database está no periodo contabil e se estiver não pode excluir a guia
If &(cAlias+"->(FieldPos('"+cAlias+"_GUESTO'))") == 0
	If lMsg
 		Help("",1,"PLSA500028")
	Endif
	Restarea(aArea)
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Com essa critica eu garanto a integridade								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Empty(&(cAlias+"_GUESTO"))
	If lMsg
		Help("",1,"PLSA500019")
	Endif
	Restarea(aArea)
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico aonde o usuario esta posicionado								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If &(cAlias+"->"+cAlias+"_ESTORI") == '0'//estou posicionado no clone
    	cChaveAtu := cChaveGui //chave do clone
    	cChaveOri := alltrim(&(cAlias+"->"+cAlias+"_GUESTO"))//chave da guia origem
Else
    	cChaveAtu := alltrim(&(cAlias+"->"+cAlias+"_GUESTO"))       //chave do clone
    	cChaveOri := cChaveGui//chave da guia origem
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciono no clone														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("TcSqlFilter()")//teoricamente sempre tem q entrar aqui
	cFiltAli := &(cAlias+"->(TcSqlFilter())")
Else
	cFiltAli := RetFiltro(cAlias,"BCI")
Endif
&(cAlias+"->(DbClearFilter())")

DbSelectArea(cAlias)
DbSetOrder(1)
MsSeek(xFilial(cAlias)+subs(cChaveAtu,1,24))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Com essa critica eu garanto a integridade								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If &(cAlias+"_FASE") <> '1'
	If lMsg
		Help("",1,"PLSA500020")
	Endif
	If !Empty(cFiltAli)
		DbSelectArea(cAlias)
		DbSetFilter({||&cFiltAli},cFiltAli)
	Endif
	Restarea(aArea)
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se ja foi analisada a divergencia entre as duas guias nao se pode excluir³
//| o clone																	 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(&(cAlias+"_SEQEST"))
	If lMsg
		Help("",1,"PLSA500021")
	Endif
	If !Empty(cFiltAli)
		DbSelectArea(cAlias)
		DbSetFilter({||&cFiltAli},cFiltAli)
	Endif
	Restarea(aArea)
	Return
Endif
If lMsg .and. !MsgYesNo(STR0112) //"Deseja realmente excluir a guia?"
	If !Empty(cFiltAli)
		DbSelectArea(cAlias)
		DbSetFilter({||&cFiltAli},cFiltAli)
	Endif
	Restarea(aArea)
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da transacao													     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpo os campos da guia origem											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MsSeek(xFilial(cAlias)+subs(cChaveOri,1,24))
	Reclock(cAlias,.F.)
		&(cAlias+"_GUESTO") := ''
		&(cAlias+"_ESTORI") := ''
	MsUnlock()
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpo os campos do BD6 da guia origem									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BD6->(DbSetOrder(1))
If BD6->(MsSeek(xFilial("BD6")+cChaveOri))
	While !BD6->(Eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
		   							 xFilial("BD6")+cChaveOri
				BD7->(DbSetOrder(1))
		    	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
		     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

			            BD7->(Reclock("BD7",.F.))
							BD7->BD7_TPESTO := '1'
							BD7->BD7_CONCOB := '1'
							BD7->BD7_CONPAG := '1'
						BD7->(MsUnlock())

		     			BD7->(DbSkip())
		     		Enddo
				Endif

				BD6->(Reclock("BD6",.F.))
					BD6->BD6_TPESTO := '1'
					BD6->BD6_CONCOB := '1'
					BD6->BD6_CONPAG := '1'
				BD6->(MsUnlock())

				BD6->(DbSkip())
	Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciono no clone														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAlias)
DbSetOrder(1)
MsSeek(xFilial(cAlias)+subs(cChaveAtu,1,24))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpo os BD6 do clone													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BD6->(DbSetOrder(1))
If BD6->(MsSeek(xFilial("BD6")+cChaveAtu))
	While !BD6->(Eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
		   							 xFilial("BD6")+cChaveAtu
				BD7->(DbSetOrder(1))
		    	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
		     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

			            BD7->(Reclock("BD7",.F.))
						BD7->(DbDelete())
						BD7->(MsUnlock())

		     			BD7->(DbSkip())
		     		Enddo
				Endif

				BD6->(Reclock("BD6",.F.))
				BD6->(DbDelete())
				BD6->(MsUnlock())

				BD6->(DbSkip())
	Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleto o clone															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Reclock(cAlias,.F.)
	DbDelete()
MsUnlock()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Final da transacao													     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
End Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciono na guia origem												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAlias)
DbSetOrder(1)
MsSeek(xFilial(cAlias)+subs(cChaveOri,1,24))
If !Empty(cFiltAli)
	DbSelectArea(cAlias)
	DbSetFilter({||&cFiltAli},cFiltAli)
Endif
If lMsg
	MsgInfo(STR0113) //"Exclusão concluida com sucesso !!!"
Endif
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA500CAN ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Vou cancelar o estorno									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PLSA500CAN(cAlias,nReg,nOpc,aFields,lMsg)
LOCAL cChaveGui := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
LOCAL cChaveAtu := "" //chave do clone
LOCAL cChaveOri := ""//chave da guia origem
LOCAL cSeqEst   := ""
LOCAL cFiltAli  := ""
LOCAL aRegBSQ   := {}
LOCAL aRegBGQ   := {}
LOCAL aRegB35	:= {}
LOCAL lErrBSQ   := .F.
LOCAL lErrBGQ   := .F.
LOCAL nI		:= 0
LOCAL aArea		:= GetArea()
LOCAL aFiles	:= {}
DEFAULT aFields := nil
DEFAULT lMsg    := .T.

if PLVLDBLQCO(dDataBase, {"PLS011"}, lMsg) //verifica se a database está no periodo contabil e se estiver não pode cancelar o estorno   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Compatibilizador tem q ter sido executado								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If &(cAlias+"->(FieldPos('"+cAlias+"_GUESTO'))") == 0
	If lMsg
 		Help("",1,"PLSA500028")
	Endif
	RestArea(aArea)
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico aonde o usuario esta posicionado								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If &(cAlias+"->"+cAlias+"_ESTORI") == '0'//estou posicionado no clone
    	cChaveAtu := cChaveGui //chave do clone
    	cChaveOri := alltrim(&(cAlias+"->"+cAlias+"_GUESTO"))//chave da guia origem
Else
    	cChaveAtu := alltrim(&(cAlias+"->"+cAlias+"_GUESTO"))       //chave do clone
    	cChaveOri := cChaveGui//chave da guia origem
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciono no clone														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("TcSqlFilter()")//teoricamente sempre tem q entrar aqui
	cFiltAli := &(cAlias+"->(TcSqlFilter())")
Else
	cFiltAli := RetFiltro(cAlias,"BCI")
Endif
&(cAlias+"->(DbClearFilter())")

DbSelectArea(cAlias)
DbSetOrder(1)
MsSeek(xFilial(cAlias)+subs(cChaveAtu,1,24))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes iniciais														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(&(cAlias+"->"+cAlias+"_SEQEST"))
	If lMsg
		help("",1,"PLSA500022")
	Endif
	If !Empty(cFiltAli)
		DbSelectArea(cAlias)
		DbSetFilter({||&cFiltAli},cFiltAli)
	Endif
	RestArea(aArea)
	Return
Endif
If &(cAlias+"->"+cAlias+"_FASE") <> '3'
	If lMsg
		help("",1,"PLSA500023")
	Endif
	If !Empty(cFiltAli)
		DbSelectArea(cAlias)
		DbSetFilter({||&cFiltAli},cFiltAli)
	Endif
	RestArea(aArea)
	Return
Endif
cSeqEst := &(cAlias+"->"+cAlias+"_SEQEST")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varro os lancamentos de debito/credito ref ao estorno					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BSQ->(DbSetOrder(7))
If BSQ->(MsSeek(xFilial("BSQ")+cSeqEst))
   While !BSQ->(Eof()) .and. BSQ->(BSQ_FILIAL+BSQ_SEQEST) == xFilial("BSQ")+cSeqEst
   		aadd(aRegBSQ,BSQ->(Recno()))
   		If !Empty(BSQ->BSQ_NUMCOB)
   			lErrBSQ := .T.
   		Endif
   		BSQ->(DbSkip())
   Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varro os lancamentos de debito/credito ref ao estorno					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BGQ->(DbSetOrder(6))
If BGQ->(MsSeek(xFilial("BGQ")+cSeqEst))
   While !BGQ->(Eof()) .and. BGQ->(BGQ_FILIAL+BGQ_SEQEST) == xFilial("BGQ")+cSeqEst
   		aadd(aRegBGQ,BGQ->(Recno()))
   		If !Empty(BGQ->BGQ_NUMLOT)
   			lErrBGQ := .T.
   		Endif
   		BGQ->(DbSkip())
   Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciono os B35 ref ao lancamento em um array							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
B35->(DbSetOrder(1))
If B35->(MsSeek(xFilial("B35")+cChaveOri))
	While !B35->(Eof()) .And. B35->(B35_FILIAL+B35_CODOPE+B35_CODLDP+B35_CODPEG+B35_NUMERO+B35_ORIMOV) == xFilial("B35")+cChaveOri
		aadd(aRegB35,B35->(Recno()))
		B35->(DbSkip())
	Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se existem erros na tabela BSQ ou BGQ ja faturados eu nao posso cancelar ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lErrBSQ .or. lErrBGQ
	If lMsg
		help("",1,"PLSA500025")
	Endif
	If !Empty(cFiltAli)
		DbSelectArea(cAlias)
		DbSetFilter({||&cFiltAli},cFiltAli)
	Endif

	RestArea(aArea)
	return
Else
	If lMsg .and. !MsgYesNo(STR0114) //"Deseja desfazer as ações de estorno já realizadas?"
		If !Empty(cFiltAli)
			DbSelectArea(cAlias)
			DbSetFilter({||&cFiltAli},cFiltAli)
		Endif
		RestArea(aArea)
		Return
	Endif
	Begin Transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Excluo os BGQ referentes ao estorno										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI:=1 to Len(aRegBGQ)
		BGQ->(DbGoTo(aRegBGQ[nI]))
		BGQ->(Reclock("BGQ",.F.))
		BGQ->(DbDelete())
		BGQ->(MsUnlock())
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Excluo os BSQ referentes ao estorno										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI:=1 to Len(aRegBSQ)
		BSQ->(DbGoTo(aRegBSQ[nI]))
		BSQ->(Reclock("BSQ",.F.))
		BSQ->(DbDelete())
		BSQ->(MsUnlock())
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Excluo os B35 referentes ao estorno										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI:=1 to Len(aRegB35)
		B35->(DbGoTo(aRegB35[nI]))
		B35->(Reclock("B35",.F.))
		B35->(DbDelete())
		B35->(MsUnlock())
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciono na guia origem para limpar os campos							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cAlias)
	DbSetOrder(1)
	If MsSeek(xFilial(cAlias)+subs(cChaveOri,1,24))
		Reclock(cAlias,.F.)
			&(cAlias+"_SEQEST") := ''
		MsUnlock()
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpo os campos do BD6 da guia origem									 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BD6->(DbSetOrder(1))
	If BD6->(MsSeek(xFilial("BD6")+cChaveOri))
		While !BD6->(Eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
			   							 xFilial("BD6")+cChaveOri
					BD7->(DbSetOrder(1))
			    	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
			     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

				            BD7->(Reclock("BD7",.F.))
							BD7->BD7_TPESTO := '1'
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ [1] XXX_CONCOB [2] XXX_CONPAG [3] XXX_CONMUS [4] XXX_CONMRD			|
							//| Cons.Cob? - Considera o registro na hora de gerar a cobrança ?      |
							//| Cons.Pag? - Considera o registro na hora de gerar o pagamento ?     |
							//| Cons.M.U? - Considera o registro como movimento do usuario?         |
							//| Cons.M.R? - Considera o registro como movimento da RDA?				|
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							BD7->BD7_CONCOB  := '1'
							BD7->BD7_CONPAG  := '1'
							BD7->BD7_CONMUS  := '1'
							BD7->BD7_CONMRD  := '1'
							BD7->(MsUnlock())

				   			BD7->(DbSkip())
			     		Enddo
					Endif

					BD6->(Reclock("BD6",.F.))
					BD6->BD6_TPESTO := '1'
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ [1] XXX_CONCOB [2] XXX_CONPAG [3] XXX_CONMUS [4] XXX_CONMRD			|
					//| Cons.Cob? - Considera o registro na hora de gerar a cobrança ?      |
					//| Cons.Pag? - Considera o registro na hora de gerar o pagamento ?     |
					//| Cons.M.U? - Considera o registro como movimento do usuario?         |
					//| Cons.M.R? - Considera o registro como movimento da RDA?				|
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					BD6->BD6_CONCOB  := '1'
					BD6->BD6_CONPAG  := '1'
					BD6->BD6_CONMUS  := '1'
					BD6->BD6_CONMRD  := '1'
					BD6->(MsUnlock())

					BD6->(DbSkip())
		Enddo
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciono na guia clonada para limpar os campos							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cAlias)
	DbSetOrder(1)
	If MsSeek(xFilial(cAlias)+subs(cChaveAtu,1,24))
		Reclock(cAlias,.F.)
			&(cAlias+"_SEQEST") := ''
		MsUnlock()
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpo os campos do BD6 da guia clonada 									 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BD6->(DbSetOrder(1))
	If BD6->(MsSeek(xFilial("BD6")+cChaveAtu))
		While !BD6->(Eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
			   							 xFilial("BD6")+cChaveAtu
					BD7->(DbSetOrder(1))
			    	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			    		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
			     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

				            BD7->(Reclock("BD7",.F.))
							BD7->BD7_TPESTO  := '1'
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ [1] XXX_CONCOB [2] XXX_CONPAG [3] XXX_CONMUS [4] XXX_CONMRD			|
							//| Cons.Cob? - Considera o registro na hora de gerar a cobrança ?      |
							//| Cons.Pag? - Considera o registro na hora de gerar o pagamento ?     |
							//| Cons.M.U? - Considera o registro como movimento do usuario?         |
							//| Cons.M.R? - Considera o registro como movimento da RDA?				|
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							BD7->BD7_CONCOB  := '0'
							BD7->BD7_CONPAG  := '0'
							BD7->BD7_CONMUS  := '0'
							BD7->BD7_CONMRD  := '0'
							BD7->(MsUnlock())

			     			BD7->(DbSkip())
			     		Enddo
					Endif

					BD6->(Reclock("BD6",.F.))
					BD6->BD6_TPESTO := '1'
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ [1] XXX_CONCOB [2] XXX_CONPAG [3] XXX_CONMUS [4] XXX_CONMRD			|
					//| Cons.Cob? - Considera o registro na hora de gerar a cobrança ?      |
					//| Cons.Pag? - Considera o registro na hora de gerar o pagamento ?     |
					//| Cons.M.U? - Considera o registro como movimento do usuario?         |
					//| Cons.M.R? - Considera o registro como movimento da RDA?				|
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					BD6->BD6_CONCOB  := '0'
					BD6->BD6_CONPAG  := '0'
					BD6->BD6_CONMUS  := '0'
					BD6->BD6_CONMRD  := '0'
					BD6->(MsUnlock())

					BD6->(DbSkip())
		Enddo
	Endif
	End Transaction
	If lMsg
		MsgInfo(STR0115) //"Cancelamento concluido com sucesso !!!"
	Endif
	//bloqueia a guia após o cancelamento
	BCL->(DbSetOrder(1))
	BCL->(MsSeek(xFilial("BCL")+BCI->(BCI_CODOPE+BCI_TIPGUI)))
	aFiles  := Eval( { || PLSA500Fil(BCL->BCL_CODOPE,BCL->BCL_TIPGUI) } )

	PLSA500STA("3",&(cAlias+"->"+cAlias+"_CODOPE"),&(cAlias+"->"+cAlias+"_CODLDP"),&(cAlias+"->"+cAlias+"_CODPEG"),&(cAlias+"->"+cAlias+"_NUMERO"),&(cAlias+"->"+cAlias+"_ORIMOV"),aFiles,BCL->BCL_FUNGRV,K_Bloqueio,BCL->BCL_TIPGRV,BCL->BCL_ALIAS,GetNewPar("MV_PLGUIES","123"))

Endif
If !Empty(cFiltAli)
	DbSelectArea(cAlias)
	DbSetFilter({||&cFiltAli},cFiltAli)
Endif
	
EndIf

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PL500CarCr ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Carrega as criticas    									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PL500CarCr()

PutHelp("PPLSA500001",{STR0116,STR0117},{},{},.f.) //"Já gerada a cobrança de custo "###"operacional/co-participação."
PutHelp("SPLSA500001",{STR0118},{},{},.f.) //"Não será possível a exclusão."

PutHelp("PPLSA500002",{STR0119,STR0120},{},{},.f.) //"Ja gerado o pagamento paga esta"###"guia."
PutHelp("SPLSA500002",{STR0121},{},{},.f.) //"Não será possivel a exclusão."

PutHelp("PPLSA500007",{STR0122,STR0123},{},{},.f.) //"O usuário não foi informado ou não"###"existe na base de dados."
PutHelp("SPLSA500007",{STR0124},{},{},.f.) //"Informe o usuário correto."

PutHelp("PPLSA500008",{STR0125,STR0126},{},{},.f.) //"Não será possível efetuar a "###"revalorização de pagamento."
PutHelp("SPLSA500008",{STR0127,STR0128},{},{},.f.) //"Somente guia ativas e prontas podem "###"ter o pagamento revalorizado."

PutHelp("PPLSA500009",{STR0125,STR0129},{},{},.f.) //"Não será possível efetuar a "###"revalorização de cobrança."
PutHelp("SPLSA500009",{STR0130,STR0131,STR0132},{},{},.f.) //"Somente a cobrança de uma guia ativa"###"pronta ou paga ainda não cobrada "###"pode ser revalorizada."

PutHelp("PPLSA500010",{STR0133,STR0134},{},{},.f.) //"Não será possível a confirmação"###" da análise de glosa."
PutHelp("SPLSA500010",{STR0135,STR0136},{},{},.f.) //"Todos os itens devem ser analisados"###"antes de confirmada a tela."

PutHelp("PPLSA500011",{STR0125,STR0137},{},{},.f.) //"Não será possível efetuar a "###"revalorização de pagamento/cobrança."
PutHelp("SPLSA500011",{STR0138,STR0139,STR0140},{},{},.f.) //"Somente a cobrança e o pagamento de"###"uma guia ativa, pronta ou paga ainda não "###"cobrada pode ser revalorizado."

PutHelp("PPLSA500012",{STR0125,STR0141},{},{},.f.) //"Não será possível efetuar a "###"reconsolidação."
PutHelp("SPLSA500012",{STR0142},{},{},.f.) //"A guia deve primeiro ser consolidada."

PutHelp("PPLSA500013",{STR0143,STR0144},{},{},.f.) //"Não foi possível efetuar a clonagem"###" da guia."
PutHelp("SPLSA500013",{STR0145,STR0146},{},{},.f.) //"Para executar a clonagem a rotina de "###"compatibilização deve ser executada."

PutHelp("PPLSA500014",{STR0143,STR0147},{},{},.f.) //"Não foi possível efetuar a clonagem"###"da guia."
PutHelp("SPLSA500014",{STR0148,STR0149,STR0150},{},{},.f.) //"Somente guias prontas/faturadas ainda "###"não clonadas que não estão bloqueadas"###"podem ser clonadas."

PutHelp("PPLSA500015",{STR0151,STR0152},{},{},.f.) //"Não foi possível localizar a "###"guia estornada."
PutHelp("SPLSA500015",{STR0153},{},{},.f.) //"O conteudo do campo guia estornada está inválido."

PutHelp("PPLSA500017",{STR0154,STR0155},{},{},.f.) //"Não foi possível efetuar a análise"###"de divergências."
PutHelp("SPLSA500017",{STR0156,STR0157},{},{},.f.) //"A guia clonada deve estar com a"###"fase pronta."

PutHelp("PPLSA500019",{STR0158},{},{},.f.) //"Não foi possível efetuar a exclusão."
PutHelp("SPLSA500019",{STR0159,STR0118},{},{},.f.) //"A guia posicionada ainda não foi clonada,"###"não será possível a exclusão."

PutHelp("PPLSA500020",{STR0158},{},{},.f.) //"Não foi possível efetuar a exclusão."
PutHelp("SPLSA500020",{STR0160,STR0161},{},{},.f.) //"Para efetuar a exclusão a guia clonada "###"deve estar em fase de digitação."

PutHelp("PPLSA500021",{STR0158},{},{},.f.) //"Não foi possível efetuar a exclusão."
PutHelp("SPLSA500021",{STR0162,STR0163,STR0164},{},{},.f.) //"Deve ser realizado o cancelamento das "###"ações de estorno, para ser possivel"###"excluir a guia clonada."

PutHelp("PPLSA500022",{STR0165},{},{},.f.) //"Não foi possível efetuar o cancelamento."
PutHelp("SPLSA500022",{STR0166,STR0167},{},{},.f.) //"Para se cancelar um estorno, as ações "###"de estorno ja devem ter sido executadas."

PutHelp("PPLSA500023",{STR0165},{},{},.f.) //"Não foi possível efetuar o cancelamento."
PutHelp("SPLSA500023",{STR0168,STR0169},{},{},.f.) //"Para se cancelar um estorno, a guia "###"clonada deve estar com fase pronta."

PutHelp("PPLSA500024",{STR0170,STR0120},{},{},.f.) //"Não foi possível retronar a fase da"###"guia."
PutHelp("SPLSA500024",{STR0171,STR0172,STR0173},{},{},.f.) //"Existem ações de estorno já realizadas"###"para esta guia, deve executada a rotina"###"de cancelamento de ações de estorno."

PutHelp("PPLSA500025",{STR0174,STR0175},{},{},.f.) //"Não foi possível cancelar as ações de"###"estorno."
PutHelp("SPLSA500025",{STR0176,STR0177,STR0178},{},{},.f.) //"Existem lançamentos na tabela BSQ e/ou"###"BGQ referentes ao estorno que já foram"###"cobrados e/ou pagos."

PutHelp("PPLSA500026",{STR0179,STR0180},{},{},.f.) //"Conteudo do parâmetro MV_PLGUIES"###"inválido"
PutHelp("SPLSA500026",{STR0181,STR0182,STR0183},{},{},.f.) //"Não existe motivo de bloqueio cadastrado"###"para a sequência informada no"###"parêmetro acima."

PutHelp("PPLSA500027",{STR0154,STR0155},{},{},.f.) //"Não foi possível efetuar a análise"###"de divergências."
PutHelp("SPLSA500027",{STR0184,STR0185,STR0186},{},{},.f.) //"As ações de estorno já foram efetuadas"###"portanto, não será possível analisar"###"as divergências novamente."

PutHelp("PPLSA500028",{STR0187},{},{},.f.) //"Falha na atualização."
PutHelp("SPLSA500028",{STR0188,STR0189},{},{},.f.) //"Para acessar esta opção a rotina"###"de compatibilização deve ser executada."

PutHelp("PPLSA500029",{STR0154,STR0155},{},{},.f.) //"Não foi possível efetuar a análise"###"de divergências."
PutHelp("SPLSA500029",{STR0190,STR0191,STR0192},{},{},.f.) //"Para se analisar as divergências entre"###"guias, é necessário que uma delas"###"seja oriunda de uma clonagem."

PutHelp("PPLSA500030",{STR0193,STR0194},{},{},.f.) //"Não foi possível visualizar as"###"divergências"
PutHelp("SPLSA500030",{STR0195,STR0196,STR0197},{},{},.f.) //"Para se visualizar, as diver-"###"gências a análise de divergência"###"já deve ter sido executada"

PutHelp("PPLSA500031",{STR0262,STR0263,},{},{},.f.)  //"Não foi possivel localizar o PEG"###"informado."
PutHelp("SPLSA500031",{STR0264},{},{},.f.)  //"Informe o código corretamente."

PutHelp("PPLSA500032",{STR0262,STR0263,},{},{},.f.)  //"Não foi possivel localizar o PEG"###"informado."
PutHelp("SPLSA500032",{STR0265,STR0266},{},{},.f.)  //"Tipo da PEG informada, diferente"###"do tipo da guia a ser clonada."

PutHelp("PPLSA500033",{STR0170,STR0120,},{},{},.f.)
PutHelp("SPLSA500033",{STR0277,STR0278},{},{},.f.)

PutHelp("PPLSA500034",{STR0318,"",},{},{},.f.)  //"Não foi possivel confirmar a analise"
PutHelp("SPLSA500034",{STR0319,""},{},{},.f.) // "Necessário analisar ao menos um item."

PutHelp("PPLSA500IND",{STR0268,,},{},{},.f.)
PutHelp("SPLSA500IND",{STR0269,STR0270},{},{},.f.)

PutHelp("PPLSA500FS1",{STR0321,"",},{},{},.T.)  //"Guia com fase alterada"
PutHelp("SPLSA500FS1",{STR0322,""},{},{},.T.) // "Verifique o status da Guia"

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlValidEst ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³					    									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PlValidEst(cAlias,aGuiaOri,aGuiaAtu,aCabec,aItens,aSubItens,lFatal)

LOCAL cChaveOri := aGuiaOri[1][GetField(cAlias+"_CODOPE",aCabec)]+aGuiaOri[1][GetField(cAlias+"_CODLDP",aCabec)]+;
					aGuiaOri[1][GetField(cAlias+"_CODPEG",aCabec)]+aGuiaOri[1][GetField(cAlias+"_NUMERO",aCabec)]+;
					aGuiaOri[1][GetField(cAlias+"_ORIMOV",aCabec)]

LOCAL cChaveAtu := aGuiaAtu[1][GetField(cAlias+"_CODOPE",aCabec)]+aGuiaAtu[1][GetField(cAlias+"_CODLDP",aCabec)]+;
					aGuiaAtu[1][GetField(cAlias+"_CODPEG",aCabec)]+aGuiaAtu[1][GetField(cAlias+"_NUMERO",aCabec)]+;
					aGuiaAtu[1][GetField(cAlias+"_ORIMOV",aCabec)]
LOCAL aLanPag	 := {}
LOCAL aLanCob	 := {}
LOCAL aLanCre	 := {}
LOCAL aLanDeb	 := {}
LOCAL aCriticas  := {}
LOCAL aCliente	 := {}
LOCAL aRetAux	 := {}
LOCAL lRet 		 := .T.
LOCAL nRecBD6	 := BD6->(Recno())
LOCAL nOrdBD6    := BD6->(IndexOrd())
LOCAL nRecBD7    := BD7->(Recno())
LOCAL nOrdBD7    := BD7->(IndexOrd())
LOCAL bRest      := { || BD6->(DbSetOrder(nOrdBD6)), BD6->(DbGoTo(nRecBD6)),;
						  BD7->(DbSetOrder(nOrdBD7)), BD7->(DbGoTo(nRecBD7)) }
LOCAL nI		 := 1
LOCAL nJ 		 := 1


aRetAux := PLSXVLDCAL(dDataBase,aGuiaAtu[1][GetField(cAlias+"_CODOPE",aCabec)],.F.,"","")

If ! aRetAux[1]
	aadd(aCriticas,aRetAux[2])
Endif

BD6->(DbSetOrder(1))
If BD6->(MsSeek(xFilial("BD6")+cChaveOri))

	aCliente := PLSRETNCB(BD6->BD6_OPEUSR,BD6->BD6_CODEMP,BD6->BD6_MATRIC,BD6->BD6_OPEORI)
	If !aCliente[1]
			aadd(aCriticas,{{__aCdCri116[1],__aCdCri116[2],'','','',''},;
							{'',STR0198,alltrim(BD6->BD6_NOMUSR),'','',''},; //"Nome do Usuário"
							{'',STR0199,alltrim(BD6->(BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'-'+BD6_DIGITO)),'','',''}})		 //"Matrícula do usuário"
	Endif

	While !BD6->(Eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
		   							 xFilial("BD6")+cChaveOri

		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
		     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)


				aLanCre := PlRetDeCre(BD7->BD7_CODRDA,BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG),aLanPag,aLanCob,'2')
				aLanDeb := PlRetDeCre(BD7->BD7_CODRDA,BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG),aLanPag,aLanCob,'1')

				If Len(aLanCre[1][3]) > 0
					aadd(aCriticas,aLanCre[1][3])
				Endif
				If Len(aLanCre[2][3]) > 0
					aadd(aCriticas,aLanCre[2][3])
				Endif
				If Len(aLanDeb[1][3]) > 0
					aadd(aCriticas,aLanDeb[1][3])
				Endif
				If Len(aLanDeb[2][3]) > 0
					aadd(aCriticas,aLanDeb[2][3])
				Endif

		    	BD7->(DbSkip())
		    Enddo
		Endif
		BD6->(DbSkip())
	Enddo
Endif

BD6->(DbSetOrder(1))
If BD6->(MsSeek(xFilial("BD6")+cChaveAtu))

	aCliente := PLSRETNCB(BD6->BD6_OPEUSR,BD6->BD6_CODEMP,BD6->BD6_MATRIC,BD6->BD6_OPEORI)
	If !aCliente[1]
			aadd(aCriticas,{{__aCdCri116[1],__aCdCri116[2],'','','',''},;
							{'',STR0198,alltrim(BD6->BD6_NOMUSR),'','',''},; //"Nome do Usuário"
							{'',STR0199,alltrim(BD6->(BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'-'+BD6_DIGITO)),'','',''}})		 //"Matrícula do usuário"
	Endif

	While !BD6->(Eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
		   							 xFilial("BD6")+cChaveAtu

		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
		     									xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)


				aLanCre := PlRetDeCre(BD7->BD7_CODRDA,BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG),aLanPag,aLanCob,'2')
				aLanDeb := PlRetDeCre(BD7->BD7_CODRDA,BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG),aLanPag,aLanCob,'1')

				If Len(aLanCre[1][3]) > 0
					aadd(aCriticas,aLanCre[1][3])
				Endif
				If Len(aLanCre[2][3]) > 0
					aadd(aCriticas,aLanCre[2][3])
				Endif
				If Len(aLanDeb[1][3]) > 0
					aadd(aCriticas,aLanDeb[1][3])
				Endif
				If Len(aLanDeb[2][3]) > 0
					aadd(aCriticas,aLanDeb[2][3])
				Endif

		    	BD7->(DbSkip())
		    Enddo
		Endif
		BD6->(DbSkip())
	Enddo
Endif


Eval(bRest)

If Len(aCriticas) > 0
     lRet := .F.
     aAux := {}
     For nI := 1 to Len(aCriticas)
     	For nJ := 1 to Len(aCriticas[nI])
     		aadd(aAux,aCriticas[nI][nJ])
     	Next
     Next
     PLSCRIGEN(aAux,{ {"Cód.","@C",15},{STR0200,"@C",140},{STR0201,"@C",110},{STR0201,"@C",50},{STR0201,"@C",50},{STR0201,"@C",110} },STR0202) //"Descrição"###"Complemento"###"Complemento"###"Complemento"###"Complemento"###"Nao será possivel proceder as ações de estorno devido às críticas fatais."
	 lFatal := .T.
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlPriDiverg³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Mostra as divergencias em tela ou grava nova tabela		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PlPriDiverg(oTree,aDiverg,aRetTab,lGrava,cChaveOri,cSeqEst)
LOCAL cCargo   := "000"
LOCAL nI	   := 0
DEFAULT oTree  := nil
DEFAULT aDiverg:= {}
DEFAULT cSeqEst:= ""
If Len(aDiverg) > 0
	For nI := 1 to Len(aDiverg)

	    cCargo := Soma1(cCargo)

		If aDiverg[nI][1] == Fir_Node
			oTree:AddTree(' ['+aDiverg[nI][2]+'] - '+aDiverg[nI][3],.T.,aDiverg[nI][4],nil,aDiverg[nI][4],nil,cCargo)
			aadd(aRetTab,{cCargo,aDiverg[nI][1],aDiverg[nI][2],aDiverg[nI][3],aDiverg[nI][4]})
		Endif

		If aDiverg[nI][1] == Sec_Node
			oTree:AddTree(aDiverg[nI][3],.T.,aDiverg[nI][4],nil,aDiverg[nI][4],nil,cCargo)
			aadd(aRetTab,{cCargo,aDiverg[nI][1],'',aDiverg[nI][3],aDiverg[nI][4]})

			If nI < Len(aDiverg) .and. aDiverg[nI+1][1] == Fir_Node
				oTree:EndTree();oTree:EndTree()
			Endif

		Endif

		If aDiverg[nI][1] == Thi_Node
			oTree:AddTreeItem(aDiverg[nI][3],'','',cCargo)
			aadd(aRetTab,{cCargo,aDiverg[nI][1],'',aDiverg[nI][3],''})

			If nI < Len(aDiverg) .and. aDiverg[nI+1][1] == Sec_Node
				oTree:EndTree()
			Endif

			If nI < Len(aDiverg) .and. aDiverg[nI+1][1] == Fir_Node
				oTree:EndTree();oTree:EndTree();oTree:EndTree()
			Endif
		Endif
		oTree:EndUpdate()
	Next
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A chave que eu gravo eh sempre ref. a guia estornada				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGrava
	For nI:=1 to Len(aRetTab)
		B35->(Reclock("B35",.T.))
			B35->B35_FILIAL := xFilial("B35")
			B35->B35_CODOPE := subs(cChaveOri,1,4)
			B35->B35_CODLDP := subs(cChaveOri,5,4)
			B35->B35_CODPEG := subs(cChaveOri,9,8)
			B35->B35_NUMERO := subs(cChaveOri,17,8)
			B35->B35_ORIMOV := subs(cChaveOri,25,1)
			B35->B35_CODDVG := aRetTab[nI][3]
			B35->B35_DESCR1 := aRetTab[nI][4]
			B35->B35_TPREGI := aRetTab[nI][2]
			B35->B35_CCARGO := aRetTab[nI][1]
			B35->B35_CIMAGE := aRetTab[nI][5]
			If B35->(FieldPos("B35_SEQEST")) > 0
				B35->B35_SEQEST := cSeqEst
			EndIf
		B35->(MsUnlock())
	Next
Endif

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA500VID ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Visualiza acoes de estorno								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PLSA500VID(cAlias,nReg,nOpc,aFields,lMsg)
LOCAL cChaveGui := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
LOCAL cChaveAtu := "" //chave do clone
LOCAL cChaveOri := ""//chave da guia origem
LOCAL cSeqEst   := ""
LOCAL cFiltAli  := ""
LOCAL aRegBSQ   := {}
LOCAL aRegBGQ   := {}
LOCAL aRegB35	:= {}
LOCAL aFiles	:= {}
LOCAL aDiverg	:= {}
LOCAL aLanBSQ	:= {}
LOCAL aLanBGQ   := {}
LOCAL aButtons  := {}
LOCAL lErrBSQ   := .F.
LOCAL lErrBGQ   := .F.
LOCAL nI		:= 0
LOCAL aArea		:= GetArea()
LOCAL oDlg
LOCAL bOK		:= {||oDlg:end()}
LOCAL bCancel   := {||oDlg:end()}
LOCAL nTrb		:= 115
DEFAULT aFields := nil
DEFAULT lMsg    := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Compatibilizador tem q ter sido executado								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If &(cAlias+"->(FieldPos('"+cAlias+"_GUESTO'))") == 0
	If lMsg
 		Help("",1,"PLSA500028")
	Endif
	RestArea(aArea)
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico aonde o usuario esta posicionado								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If &(cAlias+"->"+cAlias+"_ESTORI") == '0'//estou posicionado no clone
	cChaveAtu := cChaveGui //chave do clone
 	cChaveOri := alltrim(&(cAlias+"->"+cAlias+"_GUESTO"))//chave da guia origem
Else
	cChaveAtu := alltrim(&(cAlias+"->"+cAlias+"_GUESTO"))       //chave do clone
 	cChaveOri := cChaveGui//chave da guia origem
Endif

If FindFunction("TcSqlFilter()")//teoricamente sempre tem q entrar aqui
	cFiltAli := &(cAlias+"->(TcSqlFilter())")
Else
	cFiltAli := RetFiltro(cAlias,"BCI")
Endif
&(cAlias+"->(DbClearFilter())")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes iniciais														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(&(cAlias+"->"+cAlias+"_SEQEST"))
	If lMsg
		help("",1,"PLSA500030")
	Endif
	If !Empty(cFiltAli)
		DbSelectArea(cAlias)
		DbSetFilter({||&cFiltAli},cFiltAli)
	Endif
	RestArea(aArea)
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busco as divergencias que foram gravadas na base						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
B35->(DbSetOrder(1))
If B35->(MsSeek(xFilial("B35")+cChaveOri))
	While !B35->(Eof()) .And. B35->(B35_FILIAL+B35_CODOPE+B35_CODLDP+B35_CODPEG+B35_NUMERO+B35_ORIMOV) == xFilial("B35")+cChaveOri
		aadd(aDiverg,{B35->B35_TPREGI,B35->B35_CODDVG,B35->B35_DESCR1,B35->B35_CIMAGE})
		B35->(DbSkip())
	Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busco os lancamentos para prestadores									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BGQ->(DbSetOrder(6))
If BGQ->(MsSeek(xFilial("BGQ")+&(cAlias+"->"+cAlias+"_SEQEST")))
	While !BGQ->(Eof()) .And. BGQ->(BGQ_FILIAL+BGQ_SEQEST) == xFilial("BGQ")+&(cAlias+"->"+cAlias+"_SEQEST")
		aadd(aLanBGQ,{BGQ->BGQ_CODIGO,BGQ->BGQ_NOME,BGQ->BGQ_ANO,BGQ->BGQ_MES,BGQ->BGQ_TIPO,BGQ->BGQ_VALOR,BGQ->BGQ_CHVEST,BGQ->BGQ_CODLAN})
		BGQ->(DbSkip())
	Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busco os lancamentos para usuario										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BSQ->(DbSetOrder(7))
If BSQ->(MsSeek(xFilial("BSQ")+&(cAlias+"->"+cAlias+"_SEQEST")))
	While !BSQ->(Eof()) .And. BSQ->(BSQ_FILIAL+BSQ_SEQEST) == xFilial("BSQ")+&(cAlias+"->"+cAlias+"_SEQEST")
		aadd(aLanBSQ,{BSQ->BSQ_USUARI,BSQ->BSQ_ANO,BSQ->BSQ_MES,BSQ->BSQ_VALOR,BSQ->BSQ_CODLAN,BSQ->BSQ_TIPO,BSQ->BSQ_CHVEST})
		BSQ->(DbSkip())
	Enddo
Endif


Aadd(aButtons, {"RELATORIO",{ || PlImpRelEs(cAlias,aLanBGQ,aLanBSQ) },"Déb./Créd."} )

DEFINE MSDIALOG oDlg TITLE STR0083 FROM 008.2,010.3 TO 034.4,100.3 OF GetWndDefault() //"Divergências entre guias"
oTree := DbTree():New(030,010,180,345,oDlg,nil,nil,.T.,nil)
oTree:BuildTrb(nTrb,2)
oTree:BeginUpdate()
oTree:SetEnable()

PlPriDiverg(@oTree,aDiverg,{},.F.,cChaveOri,&(cAlias+"->"+cAlias+"_SEQEST"))



ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,aButtons) })


If !Empty(cFiltAli)
	DbSelectArea(cAlias)
	DbSetFilter({||&cFiltAli},cFiltAli)
Endif
RestArea(aArea)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlImpRelEs ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Relatorio do estorno 										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PlImpRelEs(cAlias,aLanBGQ,aLanBSQ)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis padroes para todos os relatorios...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nFor
LOCAL nFor2
LOCAL cDado
LOCAL uDado
LOCAL cCodRDA   	:= ""
LOCAL cChavePro 	:= ""
LOCAL cLinha		:= ""
LOCAL nTotal 		:= 0
LOCAL lFirst		:= .T.
PRIVATE nQtdLin     := 58       // Qtd de Linhas Por Pagina
PRIVATE nLimite     := 132       // Limite de Colunas
PRIVATE cTamanho    := "M"       // P=Pequeno;M=Medio;G=Grande -> P=80;M=132;G=220 (colunas)
PRIVATE cTitulo     := STR0203 //"Listagem dos lançamentos de estorno"
PRIVATE cDesc1      := cTitulo // Descritivo para o usuario
PRIVATE cDesc2      := "" // Descritivo para o usuario
PRIVATE cDesc3      := ""
PRIVATE cPerg       := nil // Pergunta padrao (SX1) dos parametros
PRIVATE cRel        := "PLIMPEST" // Nome do Relatorio
PRIVATE nli         := 01   // Variavel padrao para controlar numero de linha
PRIVATE nQtdini     := nli  // Variavel para controlar numero de linha inicial
PRIVATE m_pag       := 1    // Variavel padrao para contar numero da pagina
PRIVATE lCompres    := .F. // nao mude e padrao
PRIVATE lDicion     := .F. // nao mude e padrao
PRIVATE lFiltro     := .F. // Habilitar o filtro ou nao
PRIVATE lCrystal    := .F. // nao mudar controle do crystal reports
PRIVATE aOrderns    := {}
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 } // padrao nao mude
PRIVATE lAbortPrint := .F. // Controle para abortar (sempre como esta aqui)
PRIVATE cCabec1     := "" // Primeira linha do cabecalho ;
PRIVATE cCabec2     := "" // utilizado pela funcao cabec...
PRIVATE cCabec3     := ""
PRIVATE nColuna     := 03 // Numero da coluna que sera impresso as colunas
PRIVATE cTpRel     := "M"
PRIVATE nTmRel     := 132

cCabec1 := STR0204 //"Código  Nome Prestador"
cCabec2 := "         "+STR0205  //"Seq. Procedimento"
cCabec3 := "                    "+STR0206+"                                 "+STR0207+"              "+STR0208 //"Unidade"###"Lançamento de Débito/Crédito"###"Valor"

nLimite     := nTmRel
cTamanho    := cTpRel
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint (padrao)                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRel  := SetPrint(cAlias,cRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi cancelada a operacao (padrao)                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLastKey  == 27 // Verifica o cancelamento...
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura impressora (padrao)                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Lancamentos para o prestador											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aLanBGQ) > 0

	//ordeno por prestador
	aLanBGQ := AClone(ASort(aLanBGQ,,, { |x,y| x[1]+x[7] < y[1]+y[7] }))
	R500Linha('',0,0,.T.)

	For nFor := 1 To Len(aLanBGQ)

		BD7->(DbSetOrder(1))
		BD7->(MsSeek(xFilial("BD7")+aLanBGQ[nFor][7]))

		If Empty(cCodRDA) .or. cCodRDA <> aLanBGQ[nFor][1]
			If nTotal > 0
				cLinha := space(96)+"Total "+alltrim(TransForm(nTotal,PLSMONEY))
				R500Linha(cLinha,1,0)
			Endif
			cLinha := aLanBGQ[nFor][1] + space(2) + aLanBGQ[nFor][2]
			R500Linha(cLinha,1,0)
			cCodRDA := aLanBGQ[nFor][1]
			nTotal := 0
		Endif

		If  Empty(cChavePro) .or. cChavePro <> subs(aLanBGQ[nFor][7],1,28)

			cLinha :=  space(10)+;
						BD7->BD7_SEQUEN+;
						space(1)+;
						PLSPICPRO(BD7->BD7_CODPAD,BD7->BD7_CODPRO)+;
						space(1)+;
						padr(Posicione("BD6",1,xFilial("BD6")+subs(aLanBGQ[nFor][7],1,28),"BD6_DESPRO"),80)
			R500Linha(cLinha,1,0)
			cChavePro := subs(aLanBGQ[nFor][7],1,28)
		Endif

		cLinha := space(20)+;
				   padr(subs(aLanBGQ[nFor][7],29,3)+" "+alltrim(Posicione("BD3",1,xFilial("BD3")+BD7->BD7_CODUNM,"BD3_DESCRI")),40)+;
				   space(1)+;
				   padr(Posicione("BBB",1,xFilial("BBB")+aLanBGQ[nFor][8],"BBB_DESCRI"),40)+;
				   space(1)+alltrim(TransForm(aLanBGQ[nFor][6],PLSMONEY))
		nTotal += aLanBGQ[nFor][6]
		R500Linha(cLinha,1,0)

	Next
Endif
If nTotal > 0
	cLinha := space(96)+STR0209+alltrim(TransForm(nTotal,PLSMONEY))  //"Total "
	R500Linha(cLinha,1,0)
Endif

cCabec1   := STR0210 //"Matrícula  Nome Usuário"
cCabec2   := "         "+STR0205  //"Seq. Procedimento"
cCabec3   := "                    "+STR0206+"                                 "+STR0207+"              "+STR0208 //"Unidade"###"Lançamento de Débito/Crédito"###"Valor"
nTotal    := 0
cChavePro := ""
If Len(aLanBSQ) > 0

	//ordeno por prestador
	aLanBSQ := AClone(ASort(aLanBSQ,,, { |x,y| x[7] < y[7] }))
	R500Linha('',0,0,.T.)

	For nFor := 1 To Len(aLanBSQ)

		BD7->(DbSetOrder(1))
		BD7->(MsSeek(xFilial("BD7")+aLanBSQ[nFor][7]))

		If lFirst
			cLinha := TransForm(aLanBSQ[nFor][1],"@R !!!!.!!!!.!!!!!!.!!-!") + space(2) + Posicione("BA1",2,xFilial("BA1")+aLanBSQ[nFor][1],"BA1_NOMUSR")
			R500Linha(cLinha,1,0)
			lFirst := .F.
		Endif

		If  Empty(cChavePro) .or. cChavePro <> subs(aLanBSQ[nFor][7],1,28)

			cLinha :=  space(10)+;
						BD7->BD7_SEQUEN+;
						space(1)+;
						PLSPICPRO(BD7->BD7_CODPAD,BD7->BD7_CODPRO)+;
						space(1)+;
						padr(Posicione("BD6",1,xFilial("BD6")+subs(aLanBSQ[nFor][7],1,28),"BD6_DESPRO"),80)
			R500Linha(cLinha,1,0)
			cChavePro := subs(aLanBSQ[nFor][7],1,28)
		Endif

		cLinha := space(20)+;
				   padr(subs(aLanBSQ[nFor][7],29,3)+" "+alltrim(Posicione("BD3",1,xFilial("BD3")+BD7->BD7_CODUNM,"BD3_DESCRI")),40)+;
				   space(1)+;
				   padr(Posicione("BSP",1,xFilial("BSP")+aLanBSQ[nFor][5],"BSP_DESCRI"),40)+;
				   space(1)+alltrim(TransForm(aLanBSQ[nFor][4],PLSMONEY))
		nTotal += aLanBSQ[nFor][4]
		R500Linha(cLinha,1,0)

	Next
Endif
If nTotal > 0
	cLinha := space(96)+"Total "+alltrim(TransForm(nTotal,PLSMONEY))
	R500Linha(cLinha,1,0)
Endif

If  aReturn[5] == 1
    Set Printer To
    Ourspool(cRel)
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R500Linha ³ Autor ³ Daher			     ³ Data ³ 03.02.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Imprime linha de detalhe                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function R500Linha(cLinha,nAntes,nApos,lCabec)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declara variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL i
LOCAL nLiRDA := nLi
DEFAULT lCabec := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salta linhas antes                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lTemLot := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salta linhas antes                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i := 1 to nAntes
    nli++
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime cabecalho                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nli > 68  .or. lCabec
    nli := Cabec(cTitulo,'','',cRel,cTamanho,15)
    nli++

   	If nLiRDA <> 999
   		@ nLi, 0 pSay cCabec1
		nli++
		@ nLi, 0 pSay cCabec2
		nli++
		@ nLi, 0 pSay cCabec3
		nli++
		@ nli,0 PSAY Replicate('_',nLimite)
		nli++
	EndIf

Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime linha de detalhe                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nLi, 0 pSay cLinha
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salta linhas apos                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i := 1 to nApos
    nli++
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500OPC ³ Autor ³ Tulio Cesar       ³ Data ³ 16.05.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Abre dialogo com opcoes de uma...                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//daher - criacao pto de entrada
//daher - melhoria no layout
Function PLSA500OPC(cAlias,nReg,nOpc)
LOCAL oDlg
LOCAL cDescri := ""
LOCAL aPlSyO  := {}
LOCAL nLin    := 17
LOCAL nCol	  := 20

DEFINE MSDIALOG oDlg TITLE " " FROM 10, 10 TO 27, 58 OF GetWndDefault()
//lin,col
@ 004, 010  TO 125, 180 PIXEL OF oDlg LABEL 'Outras opcoes'

@ nLin,nCol BUTTON STR0211    ACTION Eval( {|| PLSA500RCB(cAlias,nReg,nOpc,.T.) } )	SIZE 150, 10 OF oDlg PIXEL                         //"Revalorizar &Cobranca"
nLin+=15
@ nLin,nCol BUTTON STR0212 ACTION Eval( {|| PLSA500RPG(cAlias,nReg,nOpc) } )	SIZE 150, 10 OF oDlg PIXEL                         //"Revalorizar &Pagamento"
nLin+=15
@ nLin,nCol BUTTON "&"+STR0213 ACTION Eval( {|| PLSA500RCP(cAlias,nReg,nOpc) } )	SIZE 150, 10 OF oDlg PIXEL                         //"Revalorizar Pagamento e Cobranca"
nLin+=15
@ nLin,nCol BUTTON "&"+STR0214 ACTION Eval( {|| PLSA500ORD(cAlias,nReg,nOpc) } )	SIZE 150, 10 OF oDlg PIXEL                         //"Alterar Ordem"
nLin+=15
@ nLin,nCol BUTTON "&"+STR0215 ACTION Eval( {|| PLSA500REC(cAlias,nReg,nOpc) } )	SIZE 150, 10 OF oDlg PIXEL                         //"Reconsolidar"
nLin+=15
If (GetNewPar("MV_PLSTISS","1")=="1") .AND. (BCI->BCI_TIPGUI $ "03#05")
	@ nLin,nCol BUTTON "&"+STR0216 ACTION Eval( {|| PLSR420N(2) } )	SIZE 150, 10 OF oDlg PIXEL                         //"Imprime Resumo Internação"
	nLin+=15
Endif
If (GetNewPar("MV_PLSTISS","1")=="1") .and. (GetNewPar("MV_PLATIOD","0") == '1').AND. !(BCI->BCI_TIPGUI $ "03#05")
	@ nLin,nCol BUTTON "&"+STR0217 ACTION Eval( {|| PLSR431N({"2"}) } )	SIZE 150, 10 OF oDlg PIXEL                         //"Imprime Guia Cobrança Odontológica"
	nLin+=15
Endif

If ExistBlock("PL500F12")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| aPlSyO := {nil,nil,"Parcelamento Odont.",nil,nil}						 |
	//| Na cetesb este pto de entrada eh usado no parcelamento odontologico		 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aPlSyO := Execblock("PL500F12",.F.,.F.,{'1',cAlias,nReg,nOpc})
	If Len(aPlSyO) >= 5
		@ nLin,nCol BUTTON aPlSyO[3] ACTION Eval( {|| Execblock("PL500F12",.F.,.F.,{'2',cAlias,nReg,nOpc}) } )	SIZE 150, 10 OF oDlg PIXEL
		nLin+=15
	Endif
Endif

ACTIVATE MSDIALOG oDlg CENTERED

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500EST ³ Autor ³ Tulio Cesar       ³ Data ³ 16.05.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Abre dialogo com opcoes de uma...                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//daher - criacao pto de entrada
//daher - melhoria no layout
Function PLSA500EST(cAlias,nReg,nOpc)
LOCAL oDlg
LOCAL cDescri := ""
LOCAL aPlSyO  := {}
LOCAL nLin    := 17
LOCAL nCol	  := 20

DEFINE MSDIALOG oDlg TITLE " " FROM 10, 10 TO 24, 58 OF GetWndDefault()
//lin,col
@ 004, 010  TO 100, 180 PIXEL OF oDlg LABEL 'Estorno'

@ nLin,nCol BUTTON STR0218    ACTION Eval( {|| PLSA500CLO(cAlias,Recno(),3,nil) } )	SIZE 150, 10 OF oDlg PIXEL                         //"Clonar Guia"
nLin+=15
@ nLin,nCol BUTTON STR0219 ACTION Eval( {|| PLSA500EXC(cAlias,Recno(),3,nil) } )	SIZE 150, 10 OF oDlg PIXEL                         //"Excluir Guia Clonada"
nLin+=15
@ nLin,nCol BUTTON STR0220 ACTION Eval( {|| PLSA500AND(cAlias,Recno(),3,nil) } )	SIZE 150, 10 OF oDlg PIXEL                         //"Ana&lisar Divergências"
nLin+=15
@ nLin,nCol BUTTON STR0221 ACTION Eval( {|| PLSA500CAN(cAlias,Recno(),3,nil) } )	SIZE 150, 10 OF oDlg PIXEL                         //"Cancelar Ações de Estorno"
nLin+=15
@ nLin,nCol BUTTON STR0222 ACTION Eval( {|| PLSA500VID(cAlias,Recno(),3,nil) } )	SIZE 150, 10 OF oDlg PIXEL                         //"Visualizar Divergências"
nLin+=15

ACTIVATE MSDIALOG oDlg CENTERED

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA500DF ³ Autor ³ Regiane R. Barreira   ³ Data ³ 23.11.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Exibe Dentes/Faces do procedimento				  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PLSA500DF()		                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Function PLSA500DF(oBrw)

LOCAL oDlg
LOCAL oBrwBrowse
LOCAL bFilter
LOCAL aColsOdo	:= {}
LOCAL aVetTrbOdo:= {}
LOCAL nI		:= 0
LOCAL bOK		:= {|| oDlg:End() }
LOCAL bCancel   := {|| oDlg:End() }

DEFINE MSDIALOG oDlg TITLE PLSRetTit("BYT") + " - ["+  oBrw:Acols[oBrw:Linha(),oBrw:FieldPos("BD6_DESPRO")] +"] " FROM 008.0,010.3 TO 034.4,100.3 OF GetWndDefault()

For nI:=1 to Len(aColsDF)
	If aColsDF[nI,GdFieldPos("BYT_SEQUEN",aHeaderDF)] == oBrw:aCols[oBrw:Linha(),GdFieldPos("BD6_SEQUEN",oBrw:aHeader)]
		AaDd(aColsOdo,aColsDF[nI])
	EndIf
Next
aVetTrbOdo := aColsOdo

oBrwBrowse := TPLSBrw():New(015,005,350,195,nil,oDlg,nil,,nil,nil,nil,.T.,nil,.T.,nil,aHeaderDF,aColsOdo,.F.,"BYT" ,2,PLSRetTit("BYT"),nil,nil,nil,aVetTrbOdo,nil,nil)//,bFilter)

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg,bOK,bCancel)

Return
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PL500GrFac³ Autor ³ Daher				    ³ Data ³ 25.09.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PL500GRVDF()		                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PL500GrFac()

Local nI	   := 1
Local aDadRda  := PLSGETRDA()

If type('M->BD6_SEQUEN')  <> 'U'//se eu estou no bd6
	For nI:=1 to Len(aColsDF)
		If aColsDF[nI][GdFieldPos("BYT_SEQUEN",aHeaderDF)] == M->BD6_SEQUEN
			aColsDF[nI][len(aColsDF[Len(aColsDF)])] := .T.
		Endif
	Next
	If PLSALIASEXI("B04") .and. Type("M->BD6_DENREG") <> 'U' .and. Type("M->BD6_FADENT") <> 'U'
		DbSelectArea("B04")
		DbSetOrder(1)
		If B04->(MsSeek(xFilial("B04")+M->BD6_DENREG))
			Aadd(aColsDF,array(Len(aHeaderDF)+1))
			For nI:=1 To Len(aColsDF[Len(aColsDF)])-1
				aColsDF[Len(aColsDF)][nI] := ''//todos os campos desta tabela sao caracteres
			Next
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_CODOPE",aHeaderDF)] := BCI->BCI_CODOPE
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_CODLDP",aHeaderDF)] := BCI->BCI_CODLDP
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_CODPEG",aHeaderDF)] := BCI->BCI_CODPEG
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_CODPSA",aHeaderDF)] := M->BD6_CODPRO
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_CODPAD",aHeaderDF)] := M->BD6_CODPAD
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_CODIGO",aHeaderDF)] := M->BD6_DENREG
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_DESCRI",aHeaderDF)] := B04->B04_DESCRI
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_TIPO",aHeaderDF)]   := B04->B04_TIPO
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_SEGMEN",aHeaderDF)] := B04->B04_SEGMEN
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_DESSEG",aHeaderDF)] := B04->B04_DESSEG
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_M_ARCO",aHeaderDF)] := B04->B04_M_ARCO
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_DESARC",aHeaderDF)] := B04->B04_DESARC
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_SEQUEN",aHeaderDF)] := M->BD6_SEQUEN
			aColsDF[Len(aColsDF)][GdFieldPos("BYT_FACES" ,aHeaderDF)] := M->BD6_FADENT
			aColsDF[Len(aColsDF)][len(aColsDF[Len(aColsDF)])] := .F.
		EndIf
	Endif
Endif

If Len(aDadRda) > 0 .and. aDadRda[1]
     If BAU->BAU_CODIGO <> aDadRda[2]
          BAU->(DbSetOrder(1))
          BAU->(MsSeek(xFilial("BAU")+aDadRda[2]))
          If  Type('M->BD5_LOCATE') <> 'U' .and. Type('M->BD5_CODESP') <> 'U' .and. Type('M->BD5_OPERDA') <> 'U'
          		BB8->(DbSetOrder(1))
		  		BB8->(Msseek(xFilial("BB8")+aDadRda[2]+M->BD5_OPERDA+M->BD5_LOCATE))
		  		BAQ->(DbSetOrder(1))
		  		BAQ->(Msseek(xFilial("BAQ")+M->BD5_OPERDA+M->BD5_CODESP))
		  Endif
		  If Type('M->BE4_OPERDA') <> 'U' .and. Type('M->BE4_LOCAL') <> 'U' .and. Type('M->BE4_CODLOC') <> 'U' .and. Type('M->BE4_CODESP') <> 'U'
		  		BB8->(DbSetOrder(1))
		  		BB8->(Msseek(xFilial("BB8")+aDadRda[2]+M->BE4_OPERDA+subs(M->BE4_CODLOC,1,3)+subs(M->BE4_LOCAL,1,3)))
		  		BAQ->(DbSetOrder(1))
		  		BAQ->(Msseek(xFilial("BAQ")+M->BE4_OPERDA+M->BE4_CODESP))
		  Endif
	Endif
Endif
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³05/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
LOCAL aPlSyO	  := {}
PRIVATE aSubRot2  := {}
PRIVATE aRotina   := {}
PRIVATE aSubRot1  := { 	{ STR0218	,'PLSA500CLO(Alias(),Recno(),3,nil)'  , 0, K_Estorno },;  	//"Clonar Guia"
						{ STR0219	,'PLSA500EXC(Alias(),Recno(),3,nil)'  , 0, K_Excluir },;  	//"Excluir Guia Clonada"
						{ STR0220	,'PLSA500AND(Alias(),Recno(),3,nil)'  , 0, K_Estorno },; 	//"Ana&lisar Divergências"
						{ STR0221   ,'PLSA500CAN(Alias(),Recno(),3,nil)'  , 0, K_Estorno },; 	//"Cancelar Ações de Estorno"
						{ STR0222	,'PLSA500VID(Alias(),Recno(),3,nil)'  , 0, K_Estorno }}  	//"Visualizar Divergências"

aSubRot2 := { 	{ STR0223+" &"+STR0224	,'PLSA500RCB(Alias(),Recno(),10,nil)'  	, 0, K_Ajuste },;  			//"Revalorizar"###"Cobrança"
				{ STR0212				,'PLSA500RPG(Alias(),Recno(),10,nil)'  	, 0, K_Ajuste },; 			//"Revalorizar &Pagamento"
				{ "&"+STR0225			,'PLSA500RCP(Alias(),Recno(),10,nil)'  	, 0, K_Ajuste },;  			//"Revalorizar Pagamento e Cobrança"
				{ "&"+STR0214			,'PLSA500ORD'  							, 0, K_Ajuste },; 			//"Alterar Ordem"
				{ STR0215				,'PLSA500REC'  							, 0, K_Ajuste },; 			//"Reconsolidar"
				{ STR0299				,'PLSA500RPT(Alias())' 					, 0, K_Incluir, 0, Nil} }	//"Conf. Intern. Pag."

If (GetNewPar("MV_PLSTISS","1")=="1") .and. (BCI->BCI_TIPGUI $ "03#05")
	Aadd(aSubRot2,{ "&"+STR0216 				,'PLSA500OPC(Alias(),Recno(),10,nil)'  , 0, K_Ajuste}) //"Imprime Resumo Internação"
Endif

If (GetNewPar("MV_PLSTISS","1")=="1") .AND. (GetNewPar("MV_PLATIOD","0") == '1').AND. !(BCI->BCI_TIPGUI $ "03#05")
	Aadd(aSubRot2,{ "&"+STR0217		,'PLSA500OPC(Alias(),Recno(),10,nil)'  , 0, K_Ajuste}) //"Imprime Guia Cobrança Odontológica"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Para Unimeds inclui opcao para informar medico/enfermeiro auditor		 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetNewPar("MV_PLSUNI","1")=="1" .AND. BCI->BCI_TIPGUI $ "03#05" .And. ;
	BE4->(FieldPos("BE4_RMAUDI"))> 0 .And. BE4->(FieldPos("BE4_NMAUDI"))> 0 .And. ;
	BE4->(FieldPos("BE4_REAUDI"))> 0 .And. BE4->(FieldPos("BE4_NEAUDI"))> 0

	Aadd(aSubRot2,{ "&"+STR0302		,'PLInfAudIn'  , 0, K_Ajuste}) //"Informar Auditores"
Endif

If ExistBlock("PL500F12")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| aPlSyO := {nil,nil,"Parcelamento Odont.",nil,nil}						 |
	//| Na cetesb este pto de entrada eh usado no parcelamento odontologico		 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aPlSyO := Execblock('PL500F12',.F.,.F.,{'1',BCL->BCL_ALIAS,Recno(),K_Ajuste})
	If Len(aPlSyO) >= 5
		aadd(aSubRot2,{ aPlSyO[3] , 'PLE500F12' , 0, K_Ajuste })
	Endif
Endif

aRotina   := {	{ STR0226  	,'PLSA500PES'  	, 0 , K_Pesquisar  },; 	//"Pesquisar"
				{ STR0227 	,'PLSA500MOV'  	, 0 , K_Visualizar },; 	//"Visualizar"
				{ STR0228 	,'PLSA500MOV'  	, 0 , K_Incluir    },; 	//"Incluir"
				{ STR0229 	,'PLSA500MOV'  	, 0 , K_Alterar    },; 	//"Alterar"
				{ STR0230 	,'PLSA500FAS'  	, 0 , K_Fase       },; 	//"Mudança Fase"
				{ STR0231 	,'PLSA500RFS'  	, 0 , K_RetFas     },;	//"Retorno Fase"
				{ STR0232	,'PLSA500ACT'  	, 0 , K_Analise    },;   //"Analisar Glosas"
				{ STR0233	,'PLSA500MOV'  	, 0 , K_Cancel     },; 	//"Cancelar"
				{ STR0234   ,'PLSA500BLO'  	, 0 , K_Bloqueio   },; 	//"(Des)Bloquear
				{ "Incluir glosa manual",'PLSA500GML', 0, K_Analise },;
				{ STR0235   ,aSubRot2      	, 0 , K_Ajuste     },; 	//"Outras Opções"
				{ STR0236	,aSubRot1	   	, 3 , K_Alterar	   },; 	//"Estorno"
				{ STR0288	,'Plsa500Bco'	, 0 , K_BCOCON,0,nil},;//"Conhecimento"
				{ '&Proc. Red. Custo','PLSM250',0,0       ,0,nil},;//Proc. Red. custo
				{ STR0079	,'PLSA500LEG'  	, 0 , K_Visualizar } } 	//"Legenda"

				If PLSALIASEX("BVO")
					AaDd(aRotina,{ "Recurso de Glosa"	,'PLSA498REC("")' , 0 ,	K_Incluir		 , 0, Nil}) //"Recurso de Glosa"
					aAdd(aRotina,{ "Glosar Guia Inteira",'PlsGloPeg(.F.,Alias())', 0, K_Analise,0,nil }) //Glosa manual
				EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Somente se a nova rotina de auditoria existir
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If PLSALIASEXI("B53") .And. FindFunction("PLSA790C") .And. FindFunction("PLSREGIC")
	AaDd(aRotina,{STR0297,'PLSA500AUD(Alias())',0,K_Alterar, 0, Nil}) //"Reg. Auditoria"
EndIf

If FindFunction("PLSHISGLO")
	AaDd(aRotina,{'Hist. de Glosa','PLSHISGLO(Alias())',0,K_Alterar, 0, Nil}) //"Historico de Glosa"
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ P.E. utilizado para adicionar itens no Menu da mBrowse       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLS500BRW")
	aRotAdic := ExecBlock("PLS500BRW",.F.,.F.,{aRotina})
	If ValType(aRotAdic) == "A"
		AEval(aRotAdic,{|x| AAdd(aRotina,x)})
	EndIf
EndIf

Return aRotina
//nao retirar esta funcao daqui, pois alguns clientes possuem ela em seu dicionario na validacao
//do campo BD6_CODPRO
Function PLSA500ODO()
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Plsa500Bco ³ Autor ³ Microsiga            º Data ³ 19/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Chama a rotina do Banco do Conhecimento.					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function Plsa500Bco(cAlias,nReg,nOpc,aNil)
Local aArea		:= GetArea()
Local aAreaBEA	:= BEA->(GetArea())
Local aRotBack  := aRotina
Local cQuery	:= ""
Local cIndex	:= ""
LOCAL cCodOpe	:= &(cAlias+"->"+cAlias+"_CODOPE")
LOCAL cCodLdp   := &(cAlias+"->"+cAlias+"_CODLDP")
LOCAL cCodPEG   := &(cAlias+"->"+cAlias+"_CODPEG")
LOCAL cNumGui   := &(cAlias+"->"+cAlias+"_NUMERO")"
LOCAL cOriMov   := &(cAlias+"->"+cAlias+"_ORIMOV")"
LOCAL lFound    := .F.

aRotina := {{STR0288,'MsDocument',0,3},{"Inclusão Rápida",'PLSDOcs',0,3}} //"Conhecimento"

If cAlias == "BD5"
   BEA->(DbSetOrder(12)) //BEA_FILIAL, BEA_OPEMOV, BEA_CODLDP, BEA_CODPEG, BEA_NUMGUI, BEA_ORIMOV
   If BEA->(DbSeek(xFilial("BEA")+cCodOpe+cCodLdp+cCodPeg+cNumGui+cOriMov))
      DbSelectArea("BE2")
      cIndex := CriaTrab(NIL,.F.)
      cQuery := "BE2_FILIAL == '" + xFilial("BE2") + "' "
      cQuery += " .And. BE2_OPEMOV == '" + BEA->BEA_OPEMOV + "'"
      cQuery += " .And. BE2_ANOAUT == '" + BEA->BEA_ANOAUT + "'"
      cQuery += " .And. BE2_MESAUT == '" + BEA->BEA_MESAUT + "'"
      cQuery += " .And. BE2_NUMAUT == '" + BEA->BEA_NUMAUT + "'"
      IndRegua("BE2",cIndex,BE2->(IndexKey()),,cQuery)

      If BE2->(!Eof())
   	     MaWndBrowse(0,0,300,600,STR0289,"BE2",,aRotina,,,,.T.,,,,,,.F.) //"Conhecimento - Proc. Contas"
      EndIf

      RetIndex( "BE2" )
      dbClearFilter()
      FErase( cIndex+OrdBagExt() )

      aRotina := aRotBack

      dbSelectArea("BE2")
      dbSetOrder(1)

      lFound := .T.
   Endif
Endif

If ! lFound
   DbSelectArea("BD6")
   cIndex := CriaTrab(NIL,.F.)
   cQuery := "BD6_FILIAL == '" + xFilial("BD6") + "' "
   cQuery += " .And. BD6_CODOPE == '" + cCodOpe + "'"
   cQuery += " .And. BD6_CODLDP == '" + cCodLdp + "'"
   cQuery += " .And. BD6_CODPEG == '" + cCodPeg + "'"
   cQuery += " .And. BD6_NUMERO == '" + cNumGui + "'"
   cQuery += " .And. BD6_ORIMOV == '" + cOriMov + "'"
   IndRegua("BD6",cIndex,BD6->(IndexKey()),,cQuery)

   If BD6->(!Eof())
      MaWndBrowse(0,0,300,600,STR0289,"BD6",,aRotina,,,,.T.,,,,,,.F.) //"Conhecimento - Proc. Contas"
   EndIf

   RetIndex( "BD6" )
   dbClearFilter()
   FErase( cIndex+OrdBagExt() )

   aRotina := aRotBack

   dbSelectArea("BD6")
   dbSetOrder(1)
Endif

BEA->(RestArea(aAreaBEA))
RestArea(aArea)

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLS500GLM  ³ Autor ³ Microsiga            | Data ³ 15/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Motivos de glosa manual.									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function PLS500GLM(nOpc,cBrowse)
LOCAL I__f 		:= 0
LOCAL aArea 	:= GetArea()
LOCAL oDlg      := NIL
LOCAL nOpca 	:= 0
LOCAL bOk 		:= {|| (oDlg:End(),nOpca := 1) }
LOCAL bCancel 	:= {|| oDlg:End() }
LOCAL cAlias    := IIf(BCI->BCI_TIPGUI$"03#05","BE4","BD5")
LOCAL cCodOpe   := BCI->BCI_CODOPE
LOCAL cCodLDP   := BCI->BCI_CODLDP
LOCAL cCodPEG   := BCI->BCI_CODPEG
LOCAL cNumGui 	:= Iif(nOpc==K_Incluir,Space(TamSX3("B11_NUMERO")[1]),&(cAlias+"->"+cAlias+"_NUMERO"))
LOCAL cOriMov 	:= Iif(nOpc==K_Incluir,Space(TamSX3("B11_ORIMOV")[1]),&(cAlias+"->"+cAlias+"_ORIMOV"))
LOCAL cSequen 	:= PLSGLSEQ()
LOCAL cChave	:= xFilial("B11")+cCodOpe+cCodLdp+cCodPeg+cNumGui+cSequen
LOCAL nFreeze 	:= 000
LOCAL nMax 		:= 999
LOCAL cSuperDel := ""
LOCAL aChave	:= {}
LOCAL aHeader 	:= {}
LOCAL aCols 	:= {}
LOCAL aTrab     := {}
DEFAULT nOpc	:= 2 //Visualizar

If ! PLSALIASEX("B11")
	Return
EndIf

If nOpc == K_Incluir
	Copy "B11" To Memory Blank
Else
	Copy "B11" TO Memory
Endif

Store Header "B11" TO aHeader For .T.

B11->(dbSetOrder(1))
If ! B11->(dbSeek(cChave))
	Store COLS Blank "B11" TO aCols FROM aHeader
Else
	Store COLS "B11" TO aCols FROM aHeader VETTRAB aTrab While B11->(B11_FILIAL+B11_CODOPE+B11_CODLDP+B11_CODPEG+B11_NUMERO+B11_SEQUEN) == cChave
EndIf

DEFINE MSDIALOG oDlg TITLE STR0295 FROM 008.2,010.3 TO 034.4,100.3 OF GetWndDefault()            //"Glosa Manual"

oGetB11 			:= TPLSBrw():New(015,001,355,190,nil,oDLG,nil,nil,nil,nil,nil,.T.,nil,.T.,nil,aHeader,aCols,.F.,'B11',nOpc,"Glosa Manual",nil,nil,nil,aTrab)
oGetB11:bLostFocus 	:= {|| lRefresh := .T. }
oGetB11:bChange    	:= {|| Eval(oGetB11:bLostFocus)}
oGetB11:cVldLine   	:= "PLSGLMOK()"

If nOpc == K_Visualizar .Or. nOpc == K_Excluir
	oGetB11:LUPDATE := .F.
	oGetB11:LINSERT := .F.
EndIf

ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Gravacao de glosa manual
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Gravacao de glosa manual
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nOpca== 1 .And. (nOpc == K_Incluir .Or. nOpc == K_Alterar)
	aChave := {}
	AaDd(aChave,{"B11_CODOPE",cCodOPE})
	AaDd(aChave,{"B11_CODLDP",cCodLDP})
	AaDd(aChave,{"B11_CODPEG",cCodPEG})
	AaDd(aChave,{"B11_NUMERO",cNumGui})
	AaDd(aChave,{"B11_ORIMOV",cOriMov})
	oGetB11:Grava(aChave)
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSGLSEQ   ³ Autor ³ Microsiga            | Data ³ 15/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna a Sequencia do Evento.							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function PLSGLSEQ()
Local cRet

If Type("oBrwBD6") == "O"
   cRet := oBrwBD6:FieldGet("BD6_SEQUEN")
Else
   cRet := "001"
Endif

Return(cRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSGLMOK   ³ Autor ³ Microsiga            | Data ³ 15/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Validação TudoOK da tela Motivos de glosa manual.			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function PLSGLMOK()
LOCAL aArea		:= GetArea()
LOCAL lRet 		:= .T.
LOCAL nI	 	:= 0
LOCAL nJ		:= 0
LOCAL cTexto 	:= ""
LOCAL aColsAux	:= {}
LOCAL aColsB11	:= oGetB11:aCols
LOCAL aHeadB11	:= oGetB11:aHeader

If ValType(oGetB11) == "O"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Se foi informado glosa ou quantidade
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If M->B11_VLRGLO == 0 .And. M->B11_QTDGLO == 0

		If lRet
			cTexto += STR0296 //"Para continuar é necessário preencher a quantidade ou o valor da glosa"
		EndIf

		cTexto	+= CHR(10)+CHR(13)+" * Linha "+StrZero(nI,3)
		lRet 	:= .F.
	EndIf

	If !lRet
		Aviso(STR0290,cTexto,{STR0292},2) //"Atenção"###'Para continuar é necessário preencher a quantidade ou o valor da glosa'###'Ok'
	EndIf
EndIf

For nI:=1 To Len(aColsB11)
	If nI <> n
		AaDd(aColsAux,aColsB11[nI])
	EndIf
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se exsite registro duplicado para participacao igual
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If lRet
	If Ascan(aColsAux,{|x| !x[Len(x)] .And.;
  							x[PLRETPOS("B11_SEQUEN",aHeadB11)] == M->B11_SEQUEN .And.;
						 	x[PLRETPOS("B11_CODGLO",aHeadB11)] == M->B11_CODGLO .And.;
						 	x[PLRETPOS("B11_CODTPA",aHeadB11)] == M->B11_CODTPA } ) > 0
		lRet := .F.
		Help(" ",1,"JAGRAVADO")
	EndIf
EndIf

RestArea(aArea)

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSVLDTP   ³ Autor ³ Microsiga            | Data ³ 15/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Filtra e Valida o Grau de Participacao para a consulta/valid³±±
±±³			 |do cpo B11_CODTPA											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function PLSVLDTP(cCpoVld)
LOCAL aArea 	:= GetArea()
LOCAL lRet 		:= .F.
LOCAL aVetTab 	:= {}
LOCAL nAt 		:= 0
LOCAL cCodOpe   := ""
LOCAL cCodTpa	:= ""
LOCAL cCodUnm	:= ""
LOCAL cSequen	:= M->B11_SEQUEN
DEFAULT cCpoVld := ""

If Empty(cCpoVld)
	cCodOpe := BWT->BWT_CODOPE
	cCodTpa := BWT->BWT_CODPAR
Else
	cCodOpe := PLSINTPAD()
	cCodTpa := cCpoVld
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| O BD6 sempre deve estar posicionado nesta função						 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type('oBrwBD7') == 'O'
	If oBrwBD7:FieldPos("BD7_CODTPA") > 0
		lRet := cCodOpe == PLSINTPAD() .And. (aScan(oBrwBD7:aCols,{|x|	x[PLRETPOS("BD7_CODTPA",oBrwBD7:aHeader)] == cCodTpa .And.;
																		x[PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader)] == cSequen })>0)
	EndIf
Else
	lRet := .T.
EndIf

If !lRet
	If Empty(__cCodTab)
		aVetTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
                        	BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
     					    BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA)
		If aVetTab[1]
			__cCodTab := aVetTab[3]
		EndIf
	EndIf

	BD4->( dbSetOrder(3) )//BD4_FILIAL + BD4_CODTAB + BD4_CDPADP + BD4_CODPRO + BD4_CODTPA
	lRet := BD4->(MsSeek(xFilial("BD4")+PLSINTPAD()+__cCodTab+BD6->BD6_CODPAD+BD6->BD6_CODPRO+cCodTpa))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//| Verifica se tem BD7 com essa participacao
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If GetNewPar("MV_PLSDTPG",.F.) .And. lRet
		cCodUnm := BD4->BD4_CODIGO
		BD7->( dbSetOrder(2) )//BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_CODPAD + BD7_CODPRO + BD7_CODUNM + BD7_NLANC
		lRet := BD7->( MsSeek( xFilial("BD7") + BD6->( BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO ) + cCodUnm))
	EndIf
EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//| Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlAnaGlo   ³ Autor ³ Microsiga            | Data ³ 15/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se a glosa ja foi analisada                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Static Function PlAnaGlo(oBrowse,cSequen,cCampo)
LOCAL lRet 		:= .F.
DEFAULT cSequen := ""
DEFAULT cCampo 	:= ""
If BDX->(Fieldpos(cCampo)) > 0
	lRet := aScan(oBrowse:aCols, {|x| 	x[PLRETPOS("BDX_SEQUEN",oBrowse:aHeader)] == cSequen .And.;
									!Empty( x[PLRETPOS(cCampo,oBrowse:aHeader)] ) }) > 0
Endif
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlAtuGet   ³ Autor ³ Microsiga            | Data ³ 15/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualiza as cores da legenda da getdados                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Static Function PlAtuGet(oBrwCri,oBrwIte)

LOCAL aArea 	:= GetArea()
LOCAL nLin  := IIF(TYPE("oBrwCri:OBROWSE:NAT") == "U", 1, oBrwCri:OBROWSE:NAT)

PLSA500Coc(nLin, oBrwCri:aHeader, oBrwCri:aCols, oBrwCri, oBrwIte, .T.)
RestArea(aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlVldBDX   ³ Autor ³ Microsiga            | Data ³ 15/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualiza as cores da legenda da getdados                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function PlVldBDX(cTipo)
LOCAL lRet 		:= .T.
LOCAL nPosAcao 	:= PLRETPOS("BDX_ACAO"  ,oBrwIte:AHEADER)
LOCAL nPosCor 	:= PLRETPOS("BDX_IMGSTA",oBrwIte:AHEADER)
LOCAL nPosSeq 	:= PLRETPOS("BDX_SEQUEN",oBrwIte:AHEADER)
LOCAL nPosCriSeq:= PLRETPOS("BDX_SEQUEN",oBrwCri:AHEADER)
LOCAL nPosGlo	:= PLRETPOS("BDX_CODGLO",oBrwCri:AHEADER)
LOCAL nPosAnaCri:= PLRETPOS("BDX_CRIANA",oBrwCri:AHEADER)
LOCAL nPosTipReg:= PLRETPOS("BDX_TIPREG",oBrwCri:AHEADER)

LOCAL aCodGloCri:={}
LOCAL cSeqCritic:=""
LOCAL nVlrGlo   := 0
LOCAL nVlrPag   := 0

LOCAL lAnalisAll:= GETNEWPAR("MV_PLGLOST",.F.)
LOCAL i			:=0
LOCAL cSequenc	:=""
LOCAL lCritDifer:=.F.
LOCAL aSeqLib	:={}
LOCAL aSeqDifLib:={}
DEFAULT cTipo 	:= ""

If GetNewPar("MV_PLSDTPG",.F.)
	If cTipo  == "1"
		If M->BDX_ACAO == "2" .And. Empty(M->BDX_RESPAL)
			lRet := .F.
		EndIf
	ElseIf cTipo == "2"
		If M->BDX_GLACAO == "2" .And. Empty(M->BDX_RESPAL)
			lRet := .F.
		EndIf
	EndIf

	If !lRet
		Aviso("Atenção",'Para este registro o preenchimento do campo "Justificar (BDX_RESPAL)" é obrigatório.',{"Ok"},1)
	EndIf
Endif

If lAnalisAll

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso o paramentro esteja ativado o sistema deverá  analisar    ³
	//³outros procedimentos com as mesmas criticas para que no momento³
	//³da analise ao inves de liberar para um irá libera para todos   ³
	//³que tenham a mesma critica.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cSequenc := oBrwIte:ACOLS[oBrwIte:OBROWSE:NAT,nPosSeq]

	For i:=1 to Len(oBrwCri:ACOLS)
		If oBrwCri:ACOLS[i,nPosCriSeq]=cSequenc
			If BCT->(MsSeek(xFilial("BCT")+PLSINTPAD()+oBrwCri:ACOLS[i,nPosGlo]))
		    	If BCT->BCT_RECGER== "1"
					aadd(aCodGloCri,oBrwCri:ACOLS[i,nPosGlo])
				Endif
			Endif
		Endif
	Next i

	If Len(aCodGloCri) > 0
		cSeqCritic:= oBrwCri:ACOLS[1,nPosCriSeq]
		For i:=1 to Len(oBrwCri:ACOLS)
			If cSeqCritic<> oBrwCri:ACOLS[i,nPosCriSeq]

				if lCritDifer
					aadd(aSeqDifLib,cSeqCritic)	//array contendo itens com critica diferentes
				Else
					aadd(aSeqLib,cSeqCritic)  	//array contendo itens com a mesma critica
				Endif
				cSeqCritic:= oBrwCri:ACOLS[i,nPosCriSeq]
				lCritDifer:=.F.
			Endif
			//Verifico se a criticas é diferente da que foi selecionada na analise glosa
			If oBrwCri:ACOLS[i,nPosCriSeq]==cSeqCritic .AND.  oBrwCri:ACOLS[i,nPosCriSeq]<>cSequenc

				If Ascan(aCodGloCri,oBrwCri:ACOLS[i,nPosGlo])= 0
				   lCritDifer:=.T.
				Endif
			Endif
		Next i
	Endif

	If Len(aSeqLib)>0
		If MsgYesNo( STR0300) //"Deseja aplicar essa análise a outros procedimentos com a(s) mesma(s) critica(s) "

			//Aplicando a regra a outros itens com a mesmas criticas cabeçalho

			For i:=1 to Len(oBrwIte:ACOLS)
				If Ascan(aSeqLib,oBrwIte:ACOLS[i,nPosSeq]) > 0

					oBrwIte:FieldPut("BDX_ACAO", M->BDX_ACAO,i)
					oBrwIte:FieldPut("BDX_RESPAL", M->BDX_RESPAL,i)
					
					//Glosa (1)
			   		If M->BDX_ACAO == "1"

			   			oBrwIte:FieldPut("BDX_IMGSTA", 'BR_VERMELHO',i)
			   			oBrwIte:FieldPut("BDX_PERGLO", M->BDX_PERGLO,i)
			   			
			   			nVlrGlo := oBrwIte:FieldGet("BDX_VLRMAN",i)
			   			oBrwIte:FieldPut("BDX_VLRGLO", nVlrGlo, i)

			   			nVlrPag := 0
			   			oBrwIte:FieldPut("BDX_VLRPAG", nVlrPag, i)
			   			
			   		//Reconsidera (2)
			   		ElseIf M->BDX_ACAO == "2"
			   			oBrwIte:FieldPut("BDX_IMGSTA", IIF(M->BDX_PERGLO == 100,'BR_VERDE','BR_AMARELO'),i)
		   				oBrwIte:FieldPut("BDX_PERGLO", M->BDX_PERGLO,i)
		   				nVlrGlo := round(oBrwIte:FieldGet("BDX_VLRMAN",i) - ((oBrwIte:FieldGet("BDX_VLRMAN",i) * M->BDX_PERGLO)/100),2)
		   				oBrwIte:FieldPut("BDX_VLRGLO", nVlrGlo, i)
		   				nVlrPag := round(oBrwIte:FieldGet("BDX_VLRMAN",i) - nVlrGlo,2)
		   				oBrwIte:FieldPut("BDX_VLRPAG", nVlrPag, i)
		   				RunTrigger(2, i, ,oBrwIte, "BDX_ACAO")

			   		//Manter (3)
			   		Else
						//VALOR GLOSA ZERADO
						oBrwIte:FieldPut("BDX_IMGSTA", 'BR_VERDE',i)
						oBrwIte:FieldPut("BDX_PERGLO", 0, i)
						oBrwIte:FieldPut("BDX_VLRGLO", 0, i) //Zera o valor de glosa
						RunTrigger(2, i, ,oBrwIte, "BDX_ACAO")
			   		EndIf
				EndIf
			Next i

			//Aplicando a regra a outros itens com a mesmas criticas rodape
			For i:=1 to Len(oBrwCri:ACOLS)
				If Ascan(aSeqLib,oBrwCri:ACOLS[i,nPosCriSeq]) > 0
			   		oBrwCri:ACOLS[i,nPosCor]	:=If(M->BDX_ACAO == "2",'BR_VERDE','BR_VERMELHO')
			   		If M->BDX_ACAO == "1"

						oBrwCri:FieldPut("BDX_IMGSTA", 'BR_VERMELHO',i)
			   		ElseIf M->BDX_ACAO == "2" .AND. M->BDX_PERGLO == 100

			   			oBrwCri:FieldPut("BDX_IMGSTA", 'BR_VERDE',i)
			   		Else

						oBrwCri:FieldPut("BDX_IMGSTA", 'BR_AMARELO',i)
			   		EndIf

			   		If oBrwCri:ACOLS[i,nPosTipReg] == "1"
						oBrwCri:ACOLS[i,nPosAnaCri]	:="1"
					Endif
				Endif
			Next i
		EndIf
	Endif
Endif
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsDelB11  ³ Autor ³ Microsiga            | Data ³ 15/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualiza as cores da legenda da getdados                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function PlsDelB11(cSequen)
LOCAL aArea 	:= GetArea()
LOCAL cAlias    := Iif(BCI->BCI_TIPGUI$"03#05","BE4","BD5")
LOCAL cChvGui 	:= BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)
LOCAL cNumGui	:= &(cAlias+"->"+cAlias+"_NUMERO")
LOCAL cOriMov	:= &(cAlias+"->"+cAlias+"_ORIMOV")

B11->( dbSetOrder(1) )//B11_FILIAL + B11_CODOPE + B11_CODLDP + B11_CODPEG + B11_NUMERO + B11_ORIMOV + B11_SEQUEN + B11_CODGLO + B11_CODTPA
If B11->(dbSeek(xFilial("B11")+cChvGui+cNumGui+cOriMov+cSequen))
	While !B11->(Eof()) .And. B11->(B11_FILIAL+B11_CODOPE+B11_CODLDP+B11_CODPEG+B11_NUMERO+B11_ORIMOV+B11_SEQUEN) == xFilial("B11")+cChvGui+cNumGui+cOriMov+cSequen
		B11->(RecLock("B11",.F.))
			B11->(dbDelete())
		B11->(MsUnLock())
	B11->(dbSkip())
	EndDo
EndIf

RestArea(aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA500AUD ³ Autor ³ Microsiga            | Data ³ 15/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Chama a rotina de auditoria								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function PLSA500AUD(cAlias)
LOCAL cFil := " B53_FILIAL = '" + xFilial('B53') + "' .AND. " + ;
			  " B53_CODOPE = '" + ( cAlias )->&( cAlias + "_CODOPE" ) + "' .AND. " + ;
			  " B53_CODPEG = '" + ( cAlias )->&( cAlias + "_CODPEG" ) + "' .AND. " + ;
			  " B53_NUMERO = '" + ( cAlias )->&( cAlias + "_NUMERO" ) + "' .AND. " + ;
			  " B53_ORIMOV = '" + ( cAlias )->&( cAlias + "_ORIMOV" ) + "' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//| Chama rotina de auditoria
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PLSA790V(1,cFil)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//| Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLS500VGL	 ³ Autor ³ Microsiga            | Data ³ 06/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valid Campos Analise Glosa					  			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function PLS500VGL()
LOCAL cCampo 	:= ReadVar()
LOCAL lRet   	:= .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//| Se nao existe retorna .F.
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If BDX->( FieldPos("BDX_GLACAO") ) > 0 .And. BDX->( FieldPos("BDX_PERGL2") ) > 0 .And.;
   BDX->( FieldPos("BDX_VLRGL2") ) > 0 .And. BDX->( FieldPos("BDX_VLRPA2") ) > 0 .And.;
   BDX->( FieldPos("BDX_VLRREC") ) > 0 .And. BDX->( FieldPos("BDX_QTDREC") ) > 0
	lRet := .F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//| regra por compo utilizado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If cCampo == "M->BDX_VLRREC"

	If M->BDX_VLRREC <= M->BDX_VLRGL2
		M->BDX_GLACAO := IiF(M->BDX_VLRREC > 0,'2','1')
		M->BDX_PERGL2 := IiF(M->BDX_VLRREC == 0,100, NoRound(100 - (M->BDX_VLRREC*100)/M->BDX_VLRGL2,4) )

		If BDX->( FieldPos("BDX_VLGREA") ) >0
			M->BDX_VLGREA := M->BDX_VLRGL2 - M->BDX_VLRREC
		Endif
		M->BDX_VLRPA2 := M->BDX_VLRMA2 - Iif(BDX->( FieldPos("BDX_VLGREA") ) >0, M->BDX_VLGREA, 0)
	Else
		M->BDX_VLRREC := 0
	EndIf

ElseIf cCampo == "M->BDX_QTDREC" //OK - Testado

	If M->BDX_QTDREC <= M->BDX_QTDGLO
		M->BDX_GLACAO := IiF(M->BDX_QTDREC > 0,'2','1')
		M->BDX_PERGL2 := IiF(M->BDX_QTDREC == 0,100, NoRound(100 - (M->BDX_QTDREC*100)/M->BDX_QTDGLO,4) )
		M->BDX_VLRREC := M->BDX_VLRGL2*((100-M->BDX_PERGL2)/100)
		If BDX->( FieldPos("BDX_VLGREA") ) >0
			M->BDX_VLGREA := M->BDX_VLRGL2 - M->BDX_VLRREC
		Endif
		M->BDX_VLRPA2 := M->BDX_VLRMA2 - Iif(BDX->( FieldPos("BDX_VLGREA") ) >0, M->BDX_VLGREA,0)
	Else
		M->BDX_QTDREC := 0
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//| Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLDBCli	 ³ Autor ³ Microsiga            | Data ³ 06/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valid Campos Analise Glosa					  			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Static Function PLSDBCli(oBrwIte,oBrwCri,cTitulo,bAfterEdtC,bMultaCCri)

If GetNewPar("MV_PLSDTPG",.F.)
	If PlAnaGlo(oBrwIte,oBrwCri:aCols[oBrwCri:Linha(),PLRETPOS("BDX_SEQUEN",oBrwCri:aHeader)],"BDX_ACAO")
		Aviso(STR0290,STR0293,{STR0292},1)		//"Atenção"###"Esta glosa já foi analisada."###"Ok"
	Else
		If Empty( oBrwCri:FieldGet("BDX_NIVEL",oBrwCri:Linha()) )
			Aviso(STR0290,STR0294,{STR0292},1) //"Atenção"###"Não é possível analisar o detalhe da glosa."###"Ok"
		Else
			oBrwCri:EditRecord("BDX",K_Alterar,cTitulo,oBrwCri:Linha(),oBrwCri:aCols,oBrwCri:aHeader,bAfterEdtC,bMultaCCri)
		EndIf
	EndIf
Else
	Aviso(STR0290,STR0294,{STR0292},1) //"Atenção"###"Não é possível analisar o detalhe da glosa."###"Ok"
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//| Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PosNewRda   ³ Autor ³ Totvs		        | Data ³ 27.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Posiciona Array para nova RDA								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
STATIC Function PosNewRda(cCodOpe,cCodLocDig,cCodPEG,cCodRda)

Local aAreaBAU	:= BAU->(GetArea())
Local aAreaBAX	:= BAX->(GetArea())
Local aAreaBAQ	:= BAQ->(GetArea())
Local aAreaBB8	:= BB8->(GetArea())

BAU->(DbSetOrder(1))
BAU->(MsSeek(xFilial("BAU")+cCodRda))

aNewRDA := {{"_CODRDA",BAU->BAU_CODIGO},;
          {"_CODBB0",BAU->BAU_CODBB0},;
          {"_NOMRDA",BAU->BAU_NOME},;
          {"_NREDUZ",BAU->BAU_NREDUZ},;
          {"_TIPRDA",BAU->BAU_TIPPE},;
          {"_DATBLO",BAU->BAU_DATBLO},;
          {"_CODBLO",BAU->BAU_CODBLO},;
		  {"_CODESP",GetEspPri()},;
		  {"_DESESP",Posicione("BAQ",1,xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP),"BAQ_DESCRI")},;
		  {"_SUBESP",BAX->BAX_CODSUB},;
		  {"_DESSUB",Posicione("BFN",1,xFilial("BFN")+BAX->(BAX_CODINT+BAX_CODESP+BAX_CODSUB),"BFN_DESCRI")},;
		  {"_LOCATE",Posicione("BB8",1,xFilial("BB8")+BAU->BAU_CODIGO,"BB8_CODLOC+BB8_LOCAL")},;
		  {"_LOCAL",BB8->BB8_LOCAL},;
		  {"_ENDLOC",AllTrim(BB8->BB8_END)+"+"+AllTrim(BB8->BB8_NR_END)+"-"+AllTrim(BB8->BB8_COMEND)+"-"+AllTrim(BB8->BB8_BAIRRO)},;
		  {"_CODLOC",BB8->BB8_CODLOC},;
		  {"_DESLOC",BB8->BB8_DESLOC},;
          {"_CPFRDA",BAU->BAU_CPFCGC},;
          {"_CATHOS",BAU->BAU_CATHOS},;
          {"_TIPPRE",BAU->BAU_TIPPRE},;
          {"_OPERDA",cCodOpe},;
          {"_ALTCUS",BAU->BAU_ALTCUS},;
          {"_SIGLCR",BAU->BAU_SIGLCR},;
          {"_CONREG",BAU->BAU_CONREG}}

BAU->(RestArea(aAreaBAU))
BAX->(RestArea(aAreaBAX))
BAQ->(RestArea(aAreaBAQ))
BB8->(RestArea(aAreaBB8))

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TraField   ³ Autor ³ Totvs		        | Data ³ 26.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Dado um campo, retorno se ele deve ser tratado			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
STATIC Function TraField(cAliCp, cCampo, aCabec)
LOCAL xRet    := Nil
LOCAL aFields := {"_CODRDA","_NOMRDA","_OPERDA","_TIPRDA","_ENDLOC","_SUBESP",;
				  "_DESSUB","_CPFRDA","_TIPPRE","_CODLOC","_LOCAL","_DESLOC",;
				  "_CODESP","_LOCATE","_DESESP"}
LOCAL nI	  := 0
LOCAL nPos	  := 0

For nI:= 1 to Len(aFields)
	If cAliCp+aFields[nI] == alltrim(cCampo)
		If (nPos := AScan(aNewRDA,{|x| x[1] $ cCampo})) > 0
			xRet := aNewRDA[nPos][2]
		EndIf
		exit
	Endif
Next

Return xRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GetEspPri   ³ Autor ³ Totvs		        | Data ³ 27.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Pega especialidade principal								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
STATIC Function GetEspPri()

Local cCodEsp := ""

BAX->(DbSetOrder(1))
BAX->(DbSeek(xFilial("BAX")+BAU->BAU_CODIGO))

While (! BAX->(Eof())) .And. BAX->BAX_CODIGO == BAU->BAU_CODIGO

	If BAX->BAX_ESPPRI == "1"
		cCodEsp := BAX->BAX_CODESP
		Exit
    EndIf
    BAX->(DbSkip())
EndDo

Return cCodEsp


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSA500RPT³ Autor ³ Everton M. Fernandes  ³ Data ³ 15/10/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Chama o relatório de Conferencia interna de pagamento      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION PLSA500RPT(cAlias)
Local aPar			:= {}
Default cAlias 	:= "BD5"

aAdd (aPar,{      &(cAlias + "_CODOPE") ,;   //	Operadora	          	MV_PAR01
				    &(cAlias + "_CODRDA") ,;   //	RDA De?	          	MV_PAR02
				    &(cAlias + "_CODRDA") ,;   //	RDA Até?	          	MV_PAR03
				    &(cAlias + "_ANOPAG") ,;   //	Ano base?        		MV_PAR04
				    &(cAlias + "_MESPAG") ,;   //	Mês Base?	       	MV_PAR05
				    &(cAlias + "_CODPEG") ,;   //	Peg De ?	          	MV_PAR06
				    &(cAlias + "_CODPEG") ,;   //	Peg Até?	          	MV_PAR07
				    1           ,;   //	Tipo de Relatório? 			 	MV_PAR08 1=Analitico
				    4           ,;   //	Fase?			                	MV_PAR09 4=Todos
				    1           ,;   //	Imprimir?					      	MV_PAR10 1=Numero Guia
				    3           ,;   //	Imprimir Bloqueada?			  	MV_PAR11 3=Todos
				    ""          ,;   //	Classes RDA?	               	MV_PAR12
				    ""          ,;   //	Numero Lote Pagamento?	      	MV_PAR13
				    1           ,;   //	Imprimir Valor Zero?	       	MV_PAR14 1=Sim
				    1           ,;   //	Listar 1. Resumo ?	          	MV_PAR15 1=Sim
				    1           ,;   //	Listar Títulos?	              MV_PAR16 1=Sim
				    1           ,; 	//	Imprimir Endereço? 		      	MV_PAR17 1=RDA
				    2           ,;   //	Somente Guias Cobradas?	       MV_PAR18 2=Não
				    1           ,;   //	Listar Fornecedor?	          	MV_PAR19 1=Sim
				    ""          ,;   //	Local Atendimento De ?	       MV_PAR20
				    "ZZZ"       ,;   //	Local Atendimento Ate?	       MV_PAR21
				    StoD(""),; // Data do Procedimento De ?	   			MV_PAR22
				    StoD("20501231"),; // Data do Proc Ate?		 		MV_PAR23
				    ""          ,;   //	Especialidade De?	           	MV_PAR24
				    "ZZZ"       ,;   //	Especialidade Até?	          	MV_PAR25
				    ""          ,;   //	Local Digitação De?	          	MV_PAR26
				    "ZZZZ"      ,;   //	Local Digitação Ate?	       	MV_PAR27
				    &(cAlias + "_CODEMP"),;//	Empresa De?	      		MV_PAR28
				    &(cAlias + "_CODEMP"),;//	Empresa Até?	      		MV_PAR29
				    &(cAlias + "_CONEMP"),;//	Contrato De?	      		MV_PAR30
				    &(cAlias + "_CONEMP"),;//	Contrato Ate?	          	MV_PAR31
				    &(cAlias + "_SUBCON"),;//	Subcontrato De?	       MV_PAR32
				    &(cAlias + "_SUBCON"),;//	Subcontrato Ate?	      	MV_PAR33
				    ""          ,;   //	Plano De?	                   	MV_PAR34
				    "ZZZZ"      ,;   //	Plano Até?	                   	MV_PAR35
				    ""          ,;   //	Procedimento De?	           	MV_PAR36
				    "ZZZZZZZZ"  ,;   //	Procedimento Até?	           	MV_PAR37
				    1           ,;   //	Imp. Matricula? 				   	MV_PAR38 1=Utilizada
				    2           ,;   //	Imprimir Loc Requisição?	   		MV_PAR39 2=Não
				    1           ,;   //	Imprimir Co-Participação?	   	MV_PAR40 1=Sim
				    &(cAlias + "_NUMERO"),;//	Numero da Guia De?	   	MV_PAR41
				    &(cAlias + "_NUMERO"),;   //	Numero de Guia Até? 	          	MV_PAR42
				    &(cAlias + "_DTDIGI"),;// Data Digitação De ?	   	MV_PAR43
				    &(cAlias + "_DTDIGI"),;// Data Digitação Até?	   	MV_PAR44
				    "",;                                                             //45 NFSS
				    "",;                                                             //46 NFSS
				    1           ,;   //	Glosa Junto do Proc 			   	MV_PAR45 1=Sim
		})

PLSR673(aPar)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA500GML ³ Autor ³ Tulio Cesar       ³ Data ³ 04.12.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Trata a analise da conta medica                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA500GML(cAlias,nReg,nOpc)
LOCAL oDlg
LOCAL nOpca		:= 0
LOCAL nValBase	:= 0
LOCAL cTitulo  	:= STR0035 //"Analise das Contas Medicas"
LOCAL cChave	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Para exibir o botao de consultar usuario
//³ Alexander 02/06/2005
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
LOCAL cMatric  := IIF(cAlias=="BCI","",&(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG+"+cAlias+"_DIGITO)"))
LOCAL bOK      	:= {|| oDlg:End() }
LOCAL bCancel  := {|| oDlg:End() }
LOCAL aButtons := {}

LOCAL nRecBD6  := 0
LOCAL nRecBA1  := 0
LOCAL nRecBDX  := 0
LOCAL nRecAli  := 0
LOCAL nOrdBD6  := 0
LOCAL nOrdBA1  := 0
LOCAL nOrdBDX  := 0
LOCAL nOrdAli  := 0
LOCAL cFilAli  := Iif(FindFunction("TcSqlFilter"),&(cAlias+"->(TcSqlFilter())"),"###")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca dados da guia...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cCodOpe  := &(cAlias+"->"+cAlias+"_CODOPE")
LOCAL cCodLDP  := &(cAlias+"->"+cAlias+"_CODLDP")
LOCAL cCodPEG  := &(cAlias+"->"+cAlias+"_CODPEG")
LOCAL cNumero  := IIf(cAlias=="BCI",CriaVar("BD6_NUMERO"),&(cAlias+"->"+cAlias+"_NUMERO"))
LOCAL cOriMov  := IIf(cAlias=="BCI",CriaVar("BD6_NUMERO"),&(cAlias+"->"+cAlias+"_ORIMOV"))
LOCAL cFase		:= &(cAlias+"->"+cAlias+"_FASE")
LOCAL cSituac  := &(cAlias+"->"+cAlias+"_SITUAC")
LOCAL nPosSeq
LOCAL aHeaderCri 	:= {}
LOCAL aDadosCri  	:= {}
LOCAL aVetCri    	:= {}
LOCAL aChave    	:= {}
LOCAL nPos
LOCAL nInd
LOCAL aItensGlo 	:= {}
LOCAL lPLS500AG 	:= ExistBlock("PLS500AG")
LOCAL aFiles    	:= {}
LOCAL Inclui     	:= .F.
LOCAL cCadastro  	:= STR0036 //"Analise de Glosas"
LOCAL oSay,bFilter,oBmp

//Duplo clique na análise de glosa
LOCAL bAfterEdtI	:= {|a,b,c,d| PLSA500COR(a,b,c,d,oBrwGlo)}
LOCAL bMultaCIte	:= {|| oBrwPro:Refresh(),Eval(oBrwPro:bGotFocus)}
LOCAL bDblCliIte	:= {|| PlsIncGlo(.F.) }//"Analise de glosa não permitida no cabeçalho!"
local nPosIrEvento  := 0
local lExecPesq		:= .T.

//Duplo clique no browse das críticas
LOCAL bAfterEdtC	:= {|a,b,c,d| PLSA500Coc(a,b,c,d,oBrwPro)}
LOCAL bMultaCCri	:= {|| oBrwGlo:Refresh(),Eval(oBrwGlo:bGotFocus)}
LOCAL bDblCliCri	:= {||	PLSDBCli(oBrwGlo,oBrwGlo,cTitulo,bAfterEdtC,bMultaCCri) }
LOCAL bIrParaEvento := { || if(lExecPesq,A500IREvento(oBrwPro,oBrwGlo,cField,@nPosIrEvento,@lExecPesq),)}

LOCAL nLinAnt 		:= 0
LOCAL nY			:= 0
LOCAL cNivelAut		:= ""
LOCAL aRetAutp		:= {}
LOCAL lValoriza		:= .F.
LOCAL oFont
LOCAL cField     := Space(16)
LOCAL lGloAnt    	:= .T.

// Referente ao novo grid do BD6
LOCAL aCampos  	  	:= {}
LOCAL aColsBD6		:= {}
LOCAL aHeaderBD6 	:= {}
LOCAL aVetTrabBD6	:= {}

LOCAL cAliasAux
LOCAL nAux
LOCAL nCntFor

LOCAL nLarg 	:= ""
LOCAL nTop 		:= ""
LOCAL nLeft		:= ""
LOCAL nBottom 	:= ""
LOCAL oMemo
LOCAL cTexto

LOCAL cMatricUsr := ""
LOCAL lInter 		:= .F.
LOCAL lRetInt		:= .F.
LOCAL dData 		:=  CTOD("")
LOCAL lBQC_TABCOP := BQC->(FieldPos("BQC_TABCOP")) > 0
LOCAL lBI3_TABCOP := BI3->(FieldPos("BI3_TABCOP")) > 0
Local aAreaBQC	:= BGJ->(GetArea())
Local aAreaBA3	:= BA3->(GetArea())
Local aAreaBI3	:= BGJ->(GetArea())
Local nGlo		:= 1
Local nInd 	:= 1	
Local nHeadBDX	:= 1
Local nProc		:= 1
Local lContinua := .F.
Local aSequen := {}

PRIVATE cCodProSel	:= ""
PRIVATE nVlrPag := 0
PRIVATE aRecBDX	:= {} //Esse array é private pois será tratado internamente na função PlsIncGlo para tratar os itens que foram incluídos ou alterados na glosa manual

If cAlias == "BCI"
	cChave := cCodOpe+cCodLDP+cCodPEG+cNumero+cOriMov
Else
	cChave	:= &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
EndIf

SetKey(VK_F6,{|| oBrwPro:oBrowse:oBrowse:SetFocus() })
SetKey(VK_F7,{|| oBrwGlo:oBrowse:oBrowse:SetFocus() })

SetKey(VK_F8,{||PlsIncGlo(.T.)})
SetKey(VK_F9,{|| oGetChave:SetFocus() })
SetKey(VK_F10,bIrParaEvento)

// Redefine variaveis estaticas.
oBrwPro := nil
oBrwGlo := nil

If cFase <> "3"
	MsgAlert("Somente guias ativas e prontas poderão incluir glosas manuais.")
	Return .F.
Endif


DEFINE FONT oFont NAME "Arial" size 0,-12 BOLD

bOK     :={|| (nOpca := 1,oDlg:End()) }
__lManunt := .T.

If ( ! ( cSituac == "1" .And. (cFase == "3")) )
   Help("",1,"PLSA500AGM")

    SET KEY VK_F6 TO
	SET KEY VK_F7 TO
	SET KEY VK_F8 TO
	SET KEY VK_F9 TO
   Return
Endif

aCampos := { "BD6_IMGSTA","BD6_SEQUEN","BD6_CODPAD","BD6_CODPRO","BD6_DESPRO","BD6_QTDSOL","BD6_QTDPRO", ;
			 "BD6_VLRBPR","BD6_VLRMAN","BD6_VLRGLO","BD6_VLRPAG","BD6_DATPRO","BD6_DENREG","BD6_FADENT"}

SX3->(DbSetOrder(2))
For nAux := 1 To Len(aCampos)
	SX3->(MsSeek(aCampos[nAux]))

	If PLSCHKNIV(.T.)
		AaDd(aHeaderBD6,{X3TITULO(),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,;
		SX3->X3_ARQUIVO,SX3->X3_CONTEXT})
	EndIf
Next

DbSelectArea("BD6")
DbSetOrder(1)
cChavePes := xFilial("BD6")+cCodOpe+cCodLDP+cCodPEG+cNumero+cOriMov
aStrut := DbStruct()

// Registra conteudo
cCodProSel := BD6->BD6_CODPAD+BD6->BD6_CODPRO+BD6->BD6_SEQUEN

IF BD6->(MsSeek(RTrim(cChavePes)))
	cQuery := "SELECT BD6.* "
	cQuery += " FROM "
	cQuery += RetSqlName("BD6")+ " BD6 "
	cQuery += " WHERE "
	cQuery += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
	cQuery += "BD6_CODOPE = '"+cCodOpe+"' AND "
	cQuery += "BD6_CODLDP = '"+cCodLDP+"' AND "
	cQuery += "BD6_CODPEG = '"+cCodPEG+"' AND "
	If !Empty(cNumero)
		cQuery += "BD6_NUMERO = '"+cNumero+"' AND "
	EndIf
	If !Empty(cOriMov)
		cQuery += "BD6_ORIMOV = '"+cOriMov+"' AND "
	EndIf
	cQuery += "BD6.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY BD6_FILIAL,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_ORIMOV"

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QRYBD6",.F.,.T.)

	If !QRYBD6->(Eof())
		cMatricUsr := QRYBD6->BD6_OPEUSR+QRYBD6->BD6_CODEMP+QRYBD6->BD6_MATRIC+QRYBD6->BD6_TIPREG+QRYBD6->BD6_DIGITO
		dData :=  STOD(QRYBD6->BD6_DATPRO)

		If QRYBD6->BD6_TIPGUI == "02"
			lRetInt := PLSPACINT(cMatricUsr,dData,,)

			If lRetInt
				lInter := .T.
			EndIf

		ElseIf QRYBD6->BD6_TIPGUI == "03" .Or. QRYBD6->BD6_TIPGUI == "05"
			lInter := .T.
		EndIf

		If lInter
			cChvBA3 := QRYBD6->(BD6_CODOPE+BD6_CODEMP+BD6_MATRIC+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)
			cChvBQC := QRYBD6->(BD6_CODOPE+BD6_CODEMP+BD6_CONEMP+BD6_VERCON+BD6_SUBCON+BD6_VERSUB)

			dbSelectArea("BA3")
			dbSetOrder(1) //BA3_FILIAL, BA3_CODINT, BA3_CODEMP, BA3_MATRIC, BA3_CONEMP, BA3_VERCON, BA3_SUBCON, BA3_VERSUB
			If BA3->(MsSeek(xFilial("BA3")+cChvBA3))
				cCodInt := BA3->BA3_CODINT
				cCodPla := BA3->BA3_CODPLA
				cVerPla := BA3->BA3_VERSAO
			EndIf

			dbSelectArea("BQC")
			BQC->(dbSetOrder(1))//BQC_FILIAL, BQC_CODIGO, BQC_NUMCON, BQC_VERCON, BQC_SUBCON, BQC_VERSUB
			If BQC->(MsSeek(xFilial("BQC")+cChvBQC+cCodPla))
				If lBQC_TABCOP .And. !Empty(BQC->BQC_TABCOP)
					MsgInfo(STR0320) //"Nao pode ser incluida uma Glosa Manual para esta guia, pois, faz parte de uma internação com Coparticipação após a Alta!"
					QRYBD6->(dbCloseArea())
					Return
				EndIf
				RestArea(aAreaBQC)
			Else
				dbSelectArea("BI3")
				BI3->(dbSetOrder(1))//BI3_FILIAL, BI3_CODINT, BI3_CODIGO, BI3_VERSAO
				If BI3->(MsSeek(xFilial("BI3")+cCodInt+cCodPla+cVerPla))
					If lBI3_TABCOP .And. !Empty(BI3->BI3_TABCOP)
						MsgInfo(STR0320) //"Nao pode ser incluida uma Glosa Manual para esta guia, pois, faz parte de uma internação com Coparticipação após a Alta!"
						QRYBD6->(dbCloseArea())
						Return
					EndIf
				EndIf
				RestArea(aAreaBI3)
			EndIf
			RestArea(aAreaBA3)
		EndIf
	EndIf
	For nCntFor := 1 To Len(aStrut)
		If ( aStrut[nCntFor,2]<>"C" )
			TcSetField("QRYBD6",aStrut[nCntFor,1],aStrut[nCntFor,2],aStrut[nCntFor,3],aStrut[nCntFor,4])
		EndIf
	Next

	While !QRYBD6->(Eof())
		BD6->(MsGoTo(QRYBD6->R_E_C_N_O_))

		If nVlrPag == 0
			nVlrPag := BD6->BD6_VLRMAN
		Endif

		Aadd(aColsBD6, Array(Len(aHeaderBD6)+1))

		For nCntFor := 1 To Len(aHeaderBD6)
			If aHeaderBD6[nCntFor,10] !=  "V"
				aColsBD6[Len(aColsBD6)][nCntFor] := QRYBD6->(FieldGet(FieldPos(aHeaderBD6[nCntFor,2])))
			Else
				aColsBD6[Len(aColsBD6)][nCntFor] := CriaVar(aHeaderBD6[nCntFor,2],.T.)
			EndIf
		Next

		aColsBD6[Len(aColsBD6)][Len(aHeaderBD6)+1] := .F.
		Aadd(aVetTrabBD6, QRYBD6->R_E_C_N_O_ )

		dbSelectArea("QRYBD6")
		dbSkip()
	EndDo
	QRYBD6->(dbCloseArea())

Else
	// Erro
	MsgAlert("Nao foram localizados eventos para esta guia.")
	Return .F.

Endif

nPosSeq := PLRETPOS("BD6_SEQUEN",aHeaderBD6)
If BDX->(FieldPos("BDX_OBS")) > 0
	Store Header "BDX" TO aHeaderCri For ( AllTrim(SX3->X3_CAMPO) $;
	"BDX_IMGSTA,BDX_CODPAD,BDX_CODPRO,BDX_CODGLO,BDX_DESGLO,BDX_OBS,BDX_VLRGL2,BDX_PERGL2,BDX_SEQUEN,BDX_ORIMOV,BDX_ACAO,BDX_NIVEL,BDX_GLACAO,BDX_VLRMAN,BDX_VLRREC,BDX_QTDPRO" )
Else
	Store Header "BDX" TO aHeaderCri For ( AllTrim(SX3->X3_CAMPO) $;
	"BDX_IMGSTA,BDX_CODPAD,BDX_CODPRO,BDX_CODGLO,BDX_DESGLO,BDX_RESPAL,BDX_VLRGL2,BDX_PERGL2,BDX_SEQUEN,BDX_ORIMOV,BDX_ACAO,BDX_NIVEL,BDX_GLACAO,BDX_VLRMAN,BDX_VLRREC,BDX_QTDPRO" )
Endif

dbSelectArea("BDX")
BDX->(DbSetOrder(1))
If BDX->(dbSeek(xFilial("BDX")+RTrim(cChave)))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados das criticas                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If GetNewPar("MV_PLSREGL",.F.)
		Store COLS "BDX" TO aDadosCri FROM aHeaderCri VETTRAB aVetCri While BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV) == xFilial("BDX")+cChave;
															  For BDX->BDX_TIPREG $ '1,2' .AND. !EMPTY(BDX->BDX_NIVEL) .and. VldCritica(BDX->BDX_CODGLO,FunName())
	else
		Store COLS "BDX" TO aDadosCri FROM aHeaderCri VETTRAB aVetCri While BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV) == xFilial("BDX")+cChave;
															  For BDX->BDX_TIPREG == '1' .AND. !EMPTY(BDX->BDX_NIVEL) .and. VldCritica(BDX->BDX_CODGLO,FunName())
	EndIf
Else
	Store COLS Blank "BDX" TO aDadosCri FROM aHeaderCri
Endif

// Proteção extra! =)
If Len(aDadosCri) == 0
	Store COLS Blank "BDX" TO aDadosCri FROM aHeaderCri
Endif

//Verifica se houve houve influencia da Glosa antiga, não permitindo utilizar a nova.
//INICIO
For nCntFor := 1 To LEN(aDadosCri)
	If aDadosCri[nCntFor][PLRETPOS("BDX_ACAO",aHeaderCri)]  $ "2,3" .AND. EMPTY(aDadosCri[nCntFor][PLRETPOS("BDX_VLRREC",aHeaderCri)])
		lGloAnt := If(GetNewPar("MV_PLLIBGL",.F.),.T.,.F.) // Determina que mesmo depois da analise de glosa podera ser feita a inclusao da glosa manual.
		EXIT
	Else
		lGloAnt := .T.
	EndIf
Next

If !lGloAnt
	MsgAlert("Esta guia foi analisada pela rotina Analisar Glosas, é necessário retornar a fase e mudar a fase da guia, para que possa utilizar a rotina Incluir glosa manual.")
	Return .F.
EndIf
//FIM



aSize := MsAdvSize()
aObjects := {}
AAdd( aObjects, { 100, 50 , .T., .F., .F. } )
AAdd( aObjects, { 100, 100, .T., .T., .F. } )
AAdd( aObjects, { 100, 100 , .T., .F., .F. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

// Atualiza o status dos eventos da guia, de acordo com a glosas que sofreram.
For nCntFor := 1 To Len(aColsBD6)
	nColImg := PLRETPOS("BD6_IMGSTA",aHeaderBD6)
	nColPag := PLRETPOS("BD6_VLRPAG",aHeaderBD6)
	nColBas := PLRETPOS("BD6_VLRMAN",aHeaderBD6)

	If aColsBD6[nCntFor][nColPag] == 0
		aColsBD6[nCntFor][nColImg] := "BR_VERMELHO"

	Elseif aColsBD6[nCntFor][nColPag] > 0 .AND. (aColsBD6[nCntFor][nColPag] < aColsBD6[nCntFor][nColBas])
		aColsBD6[nCntFor][nColImg] := "BR_AMARELO"

	Elseif aColsBD6[nCntFor][nColPag] >= aColsBD6[nCntFor][nColBas]
		aColsBD6[nCntFor][nColImg] := "BR_VERDE"

	Endif
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define dialogo...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],0 To aSize[6],aSize[5] OF GetWndDefault() Pixel

// Atribui legenda.
oButIni := TButton():New( 005, 005, "F8 - Glosar Todos"	, oDlg, {|| PlsIncGlo(.T.)}, 70, 20,,oFont, .F., .T., .F.,, .F.,,, .F. )

@ 30,010 Say oSay PROMPT "F9 - pesquisar código proc.:" FONT oFont SIZE 100,010 OF oDlg PIXEL
oGetChave := TGet():New(  040, 005,{ | U | IF( PCOUNT() == 0, cField, cField := U ) },oDlg,070,010 ,"@!S20",bIrParaEvento,nil,nil,nil,nil,nil,.T.,nil,.F.,nil,.F.,nil,nil,.F.,nil,nil,cField)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Legenda referente aos procedimentos
@ aPosObj[1,1]+10,aPosObj[1,2]+180 BITMAP oBmp RESNAME "BR_VERMELHO"	OF oDlg SIZE 20,20 NOBORDER WHEN .F. PIXEL
@ aPosObj[1,1]+10,aPosObj[1,2]+195 Say oSay PROMPT STR0049 SIZE 100,010 OF oDlg PIXEL //"Glosada Integralmente"

@ aPosObj[1,1]+20,aPosObj[1,2]+180 BITMAP oBmp RESNAME "BR_AMARELO" 	OF oDlg SIZE 20,20 NOBORDER WHEN .F. PIXEL
@ aPosObj[1,1]+20,aPosObj[1,2]+195 Say oSay PROMPT STR0050 SIZE 100,010 OF oDlg PIXEL //"Glosada Parcialmente"

@ aPosObj[1,1]+30,aPosObj[1,2]+180 BITMAP oBmp RESNAME "BR_VERDE"   	OF oDlg SIZE 20,20 NOBORDER WHEN .F. PIXEL
@ aPosObj[1,1]+30,aPosObj[1,2]+195 Say oSay PROMPT "Sem glosa" SIZE 100,010 OF oDlg PIXEL //"Reconsiderada"

@ aPosObj[1,1]+010,aPosObj[1,2]+300 SAY oSay PROMPT "F6 - Grid de Eventos"   		SIZE 220,010 OF oDlg PIXEL
@ aPosObj[1,1]+010,aPosObj[1,2]+380 SAY oSay PROMPT "F7 - Grid de Críticas"   		SIZE 220,010 OF oDlg PIXEL

@ aPosObj[1,1]+020,aPosObj[1,2]+300 SAY oSay PROMPT "F8 - Botão Glosar Todos"   	SIZE 220,010 OF oDlg PIXEL
@ aPosObj[1,1]+020,aPosObj[1,2]+380 SAY oSay PROMPT "F9 - pesquisar código proc."   SIZE 220,010 OF oDlg PIXEL

//@ aPosObj[1,1]+030,aPosObj[1,2]+300 SAY oSay PROMPT "F10 - Reconsiderar a glosa " 	SIZE 220,010 OF oDlg PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe itens                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrwPro 		   	:= TPLSBrw():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,4],aPosObj[2,3] - 5,nil,oDlg,nil,bDblCliIte,nil,nil,nil,.T.,nil,.T.,nil,aHeaderBD6,aColsBD6,.F.,"BD6",K_Alterar,"Inclusão manual de glosas",nil,nil,nil,aVetTrabBD6,nil,nil,nil,nil) //"Analise de Contas"
oBrwPro:bLostFocus 	:= { || nVlrPag := oBrwPro:FieldGet("BD6_VLRMAN",oBrwPro:Linha()), cCodProSel := A500Chave(oBrwPro,oBrwGlo),BD6->( DbGoTo( aVetTrabBD6[oBrwPro:Linha()] ) ),nLinAnt := oBrwPro:Linha(),PLBDXCNG(@cTexto, oMemo, oBrwGlo) }
oBrwPro:bGotFocus 	:= { || oBrwPro:SetPos(oBrwPro:Linha()),Eval(oBrwPro:bChange)}
oBrwPro:bChange    	:= { || Eval(oBrwPro:bLostFocus),oBrwGlo:ForceRefresh(oBrwPro),PLBDXCNG(@cTexto, oMemo, oBrwGlo)}
oBrwPro:lAddLine   	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe criticas (itens)...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTop 		:= aPosObj[3,1]
nLeft 		:= aPosObj[3,2]

nLarg 		:= aPosObj[3,4]*0.8
nBottom	:= aPosObj[3,3]

bFilter  			:= {|nLine,aCols,aHeader| aCols[nLine,GdFieldPos("BDX_SEQUEN",aHeader)] == Subs(cCodProSel,19,3)   .AND. !Empty(aCols[nLine,GdFieldPos("BDX_CODGLO",aHeader)]) }
oBrwGlo 			:= TPLSBrw():New(nTop, nLeft, nLarg, nBottom, nil,oDlg,nil,{||PlsIncRec()},nil,nil,nil,.T.,nil,.T.,nil,aHeaderCri,aDadosCri,.F.,"BDX",K_Alterar,STR0056,nil,nil,nil,aVetCri,"PLVLDBDX('2')","A500VDEL()",bFilter,nil) //"Criticas"
oBrwGlo:bLostFocus	:= { || BDX->( DbGoTo(oBrwGlo:aVetTrab[oBrwGlo:Linha()]) ),;
							nLinAnt := oBrwGlo:Linha(),;
							Iif(BDX->(FieldPos("BDX_OBS"))>0,cTexto := oBrwGlo:FieldGet("BDX_OBS", oBrwGlo:Linha()),nil),;
							PLBDXCNG(@cTexto, oMemo, oBrwGlo) }

oBrwGlo:bGotFocus	:= { || oBrwGlo:SetPos(nLinAnt),Eval(oBrwGlo:bChange)}
oBrwGlo:bChange    	:= { || Eval(oBrwGlo:bLostFocus),PLBDXCNG(@cTexto, oMemo, oBrwGlo) }
oBrwGlo:oPai    	:= oBrwPro
oBrwGlo:aOrigem 	:= {"BD6_SEQUEN"}
oBrwGlo:aRelac  	:= {"BDX_SEQUEN"}
oBrwGlo:lAddLine   	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//Ajusta a posiçao e tamanho do MEMO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿

@ aPosObj[1,1]+285,aPosObj[1,2]+484 SAY oSay PROMPT "Observação:"   		SIZE 220,010 OF oDlg PIXEL
nLeft += nLarg
nLarg := aPosObj[2,4] * 0.19
nBottom *= 0.25

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//Cria o Memo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
@ nTop, nLeft Get oMemo Var cTexto Memo When .F. Size nLarg, nBottom Of oDlg Pixel

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//Seta a função para alterar dinâmicamente o Memo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Eval(oBrwPro:bLostFocus)
Eval(oBrwGlo:bLostFocus)

oBrwGlo:ForceRefresh(oBrwPro)
oBrwPro:Refresh()

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,aButtons)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == K_OK  .And. nOpc <> K_Visualizar

	oBrwPro:Consiste()
	oBrwGlo:Consiste()
					
	
	// Atualiza o BDX_NIVEL
	For nInd := 1 To Len(oBrwGlo:aCols)

		If Empty(oBrwGlo:FieldGet("BDX_ACAO", nInd))
			oBrwGlo:FieldPut("BDX_ACAO", "1",nInd)
		Endif

		If Empty(oBrwGlo:FieldGet("BDX_ACAO", nInd))
			oBrwGlo:FieldPut("BDX_ACAO", "1",nInd)
		Endif

		If Empty(oBrwGlo:FieldGet("BDX_GLACAO", nInd))
			oBrwGlo:FieldPut("BDX_GLACAO", "1",nInd)
		Endif
	Next

	//Será feita gravação somente de itens que sofreram algum tipo de alteração: inclusão ou alteração
	//Para cada aCols do oBrwGlo (BDX), verificar se existe correspondente no array de itens alterados
	//Chave de busca no array: BD6_CODPAD, BD6_CODPRO, BD6_SEQUEN (esse array é tratado apenas no escopo desse fonte)
	
	Begin Transaction
	
	// Grava os registros da critica no banco.

	aadd(aChave,{"BDX_TIPREG","1"})
	aadd(aChave,{"BDX_TIPGLO","2"})

	aadd(aChave,{"BDX_CODOPE",cCodOpe})
	aadd(aChave,{"BDX_CODLDP",cCodLDP})
	aadd(aChave,{"BDX_CODPEG",cCodPEG})
	aadd(aChave,{"BDX_NUMERO",cNumero})
	oBrwGlo:Grava(aChave)

	
	nOrdBDX := BDX->(IndexOrd())
	nRecBDX := BDX->(Recno())
	
	BDX->(DbSetOrder(1))
	
	//for nGlo := 1 To len(oBrwGlo:aCols)
	For nInd := 1 To Len(oBrwPro:aCols)
	
		// Posiciona o BD6.
		If nInd <= Len(oBrwPro:aVetTrab)
			BD6->( dbGoto(oBrwPro:aVetTrab[nInd]) )

			If BD6->(Eof())
				MsgAlert("Inconsistencia encontrada ao tentar posicionar o evento da guia.")
				Loop
			Endif
		Endif
		
		cChavBDX := cCodOpe+cCodLDP+cCodPEG+cNumero+cOriMov+oBrwPro:FieldGet("BD6_CODPAD",nInd)+oBrwPro:FieldGet("BD6_CODPRO",nInd)+oBrwPro:FieldGet("BD6_SEQUEN",nInd)

		// É necessário realizar alguns reparos no BDX após a gravação.
		
		//if aScan(aRecBDX, AllTrim(oBrwGlo:aCols[nGlo][3]) + AllTrim(oBrwGlo:aCols[nGlo][4]) + AllTrim(oBrwGlo:aCols[nGlo][9]) + AllTrim(oBrwGlo:aCols[nGlo][5]) ) > 0
		
		If BDX->(MsSeek(xFilial("BDX")+cChavBDX))
			While !BDX->(Eof()) .and. xFilial("BDX")+cChavBDX == BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN)
				
				if aScan(aRecBDX, AllTrim(BDX->BDX_CODPAD) + AllTrim(BDX->BDX_CODPRO) + AllTrim(BDX->BDX_SEQUEN) + AllTrim(BDX->BDX_CODGLO) ) > 0
					BDX->(Reclock("BDX",.F.))
					
					/*BDX->BDX_ACAO   := "1"


					BDX->BDX_GLACAO := "1"
					BDX->BDX_TIPREG := "1"
					BDX->BDX_TIPGLO := "2"
					BDX->BDX_CODOPE := cCodOpe
					BDX->BDX_CODLDP := cCodLDP
					BDX->BDX_CODPEG := cCodPEG
					BDX->BDX_NUMERO := cNumero
					
					//Carrega campos	
					for nHeadBDX := 1 to len(oBrwGlo:aHeader)
						&("BDX->"+oBrwGlo:aHeader[nHeadBDX][2]) := oBrwGlo:aCols[nGlo][nHeadBDX]
					next nHeadBDX
					*/
					BDX->BDX_VLRAPR := BD6->BD6_VLRAPR
					BDX->BDX_VLRAP2 := BD6->BD6_VLRAPR	
					BDX->BDX_VLRBPR := BD6->BD6_VLRBPR
					BDX->BDX_VLRBP2 := BD6->BD6_VLRBPR	
					BDX->BDX_VLRMAN := BD6->BD6_VLRMAN
					BDX->BDX_VLRMA2 := BD6->BD6_VLRMAN	
					BDX->BDX_VLRPAG := Iif(BDX->BDX_VLRGL2 >= BD6->BD6_VLRMAN,0,BD6->BD6_VLRMAN-BDX->BDX_VLRGL2)
					BDX->BDX_PERGLO := BDX->BDX_PERGL2
					BDX->BDX_VLRGLO := BDX->BDX_VLRGL2
					BDX->BDX_DESPRO := Posicione("BR8",1,xFilial("BR8")+oBrwGlo:aCols[nGlo][3]+oBrwGlo:aCols[nGlo][4],"BR8_DESCRI")
					BDX->BDX_GLOSIS := BDX->BDX_CODGLO
					BDX->BDX_DTACAO := dDataBase
					
					BDX->( MsUnlock() )
					
					AaDd(aItensGlo,{oBrwPro:FieldGet("BD6_SEQUEN",nInd),;
					oBrwPro:FieldGet("BD6_VLRPAG",nInd),;
					oBrwPro:FieldGet("BD6_VLRGLO",nInd),;
					"0",;
					0,;
					0,;
					"1",; // Acao = Sempre 1, glosar!
					"1",;
					"",;
					0})
					
					aadd(aSequen, oBrwPro:FieldGet("BD6_SEQUEN",nInd))
					//nLin++					
					
				endif
				BDX->(DbSkip())
			enddo
		endif
			
		/*if !oBrwGlo:aCols[nGlo][len(oBrwGlo:aHeader)+1] .and. !empty(oBrwGlo:aCols[nGlo][2]) //Não deletado e que tenha nível preenchido (tem descritivo para gravação de glosa na BDX).
			if aScan(aRecBDX, AllTrim(oBrwGlo:aCols[nGlo][3]) + AllTrim(oBrwGlo:aCols[nGlo][4]) + AllTrim(oBrwGlo:aCols[nGlo][9]) + AllTrim(oBrwGlo:aCols[nGlo][5]) ) > 0
				if BDX->(MsSeek(xFilial("BDX") + cCodOpe + cCodLDP + cCodPEG + cNumero + cOriMov + oBrwGlo:aCols[nGlo][3] + oBrwGlo:aCols[nGlo][4] + oBrwGlo:aCols[nGlo][9] + oBrwGlo:aCols[nGlo][5]))
					//Alteração
					BDX->(Reclock("BDX",.F.))
				else
					//Inclusão
					BDX->(Reclock("BDX",.T.))

				endif
				
				BDX->BDX_ACAO   := "1"
				BDX->BDX_GLACAO := "1"
				BDX->BDX_TIPREG := "1"
				BDX->BDX_TIPGLO := "2"
				BDX->BDX_CODOPE := cCodOpe
				BDX->BDX_CODLDP := cCodLDP
				BDX->BDX_CODPEG := cCodPEG
				BDX->BDX_NUMERO := cNumero
				
				//Carrega campos	
				for nHeadBDX := 1 to len(oBrwGlo:aHeader)
					&("BDX->"+oBrwGlo:aHeader[nHeadBDX][2]) := oBrwGlo:aCols[nGlo][nHeadBDX]
				next nHeadBDX
				
				//Posiciona na BD6 de acordo com a BDX
				if BD6->(MsSeek(xFilial("BD6") + cCodOpe + cCodLDP + cCodPEG + cNumero + cOriMov + oBrwGlo:aCols[nGlo][9] + oBrwGlo:aCols[nGlo][3] + oBrwGlo:aCols[nGlo][4]))
					BDX->BDX_VLRAPR := BD6->BD6_VLRAPR
					BDX->BDX_VLRAP2 := BD6->BD6_VLRAPR	
					BDX->BDX_VLRBPR := BD6->BD6_VLRBPR
					BDX->BDX_VLRBP2 := BD6->BD6_VLRBPR	
					BDX->BDX_VLRMAN := BD6->BD6_VLRMAN
					BDX->BDX_VLRMA2 := BD6->BD6_VLRMAN	
					BDX->BDX_VLRPAG := Iif(BDX->BDX_VLRGL2 >= BD6->BD6_VLRMAN,0,BD6->BD6_VLRMAN-BDX->BDX_VLRGL2)
					BDX->BDX_PERGLO := BDX->BDX_PERGL2
					BDX->BDX_VLRGLO := BDX->BDX_VLRGL2
					BDX->BDX_DESPRO := Posicione("BR8",1,xFilial("BR8")+oBrwGlo:aCols[nGlo][3]+oBrwGlo:aCols[nGlo][4],"BR8_DESCRI")
					BDX->BDX_GLOSIS := BDX->BDX_CODGLO
					BDX->BDX_DTACAO := dDataBase
				endif
				
				BDX->( MsUnlock() )
				
				//Carrega o array de itens glosados para envio na mudança de fase
				if oBrwPro:FieldGet("BD6_SEQUEN",val(oBrwGlo:aCols[nGlo][9])) == oBrwGlo:aCols[nGlo][9]
					aadd(aItensGlo,{oBrwPro:FieldGet("BD6_SEQUEN",val(oBrwGlo:aCols[nGlo][9])),;
								oBrwPro:FieldGet("BD6_VLRPAG",val(oBrwGlo:aCols[nGlo][9])),;
								oBrwPro:FieldGet("BD6_VLRGLO",val(oBrwGlo:aCols[nGlo][9])),;
								"0",;
								0,;
								0,;
								"1",; // Acao = Sempre 1, glosar!
								"1",;
								"",;
								0})
				else
					//Nesse caso a ordem dos procedimentos possui algum valor vazio na fila, tornando incorreta a ordem
					nProc := 1
					while nProc <= len(oBrwPro:aCols)
						if oBrwPro:FieldGet("BD6_SEQUEN",nProc) == oBrwGlo:aCols[nGlo][9]
							aadd(aItensGlo,{oBrwPro:FieldGet("BD6_SEQUEN",nProc),;
								oBrwPro:FieldGet("BD6_VLRPAG",nProc),;
								oBrwPro:FieldGet("BD6_VLRGLO",nProc),;
								"0",;
								0,;
								0,;
								"1",; // Acao = Sempre 1, glosar!
								"1",;
								"",;
								0})
							
							EXIT
						endif						ROMU
						nProc++
					enddo			
				endif					
			endif
		endif*/
	next


	//Muda fase
	PLSXMUDFAS(cAlias,"3","",BCL->BCL_TIPGUI,ctod(""),.F.,"3",nil,nil,.T.,aItensGlo,nil,nil,nil,oBrwPro)
	//PLSXMUDFAS(cAlias,"3","",BCL->BCL_TIPGUI,ctod(""),.F.,"3",nil,nil,.T.,aItensGlo,nil,nil,nil,oBrwPro,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,aSequen)

	PLTOTGUIQR( {cCodOpe,cCodLDP,cCodPEG,cNumero,cOriMov}, BCL->BCL_TIPGUI, .T.)
	PLTOTPEGQR( {cCodOpe,cCodLDP,cCodPEG} )
	
	End Transaction
EndIf

cRecsd	:= .F.

//Limpa o array de alterações da BDX
aRecBDX := {}

SET KEY VK_F6 TO
SET KEY VK_F7 TO
SET KEY VK_F8 TO
SET KEY VK_F9 TO
SET KEY VK_F10 TO
SET KEY VK_F11 TO

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA500   ºAutor  ³Microsiga           º Data ³  11/13/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsIncGlo(lTodos)

STATIC _cVlrGls
LOCAL cTexto
LOCAL oDlg
LOCAL bOK      	:= {|| oDlg:End() }
LOCAL bCancel  	:= {|| oDlg:End() }
LOCAL oFont
LOCAL oButIni
LOCAL oGetChave
LOCAL oMemo
LOCAL oQuant
LOCAL lreturn
LOCAL cCodGlo	:= Space(5)
LOCAL cDesGlo	:= Space(50)
LOCAL __nValor	:= 0
LOCAL __nQuant	:= 0
LOCAL cObs		:= Space(500)
LOCAL cAlert
LOCAL oAlert
LOCAL oTimerBrw
LOCAL cProc := oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_CODPRO")]
LOCAL cDesc := oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_DESPRO")]

LOCAL oVlrOriginal
LOCAL nVlrOriginal		:= 0
LOCAL oVlrJaGlosado
LOCAL nVlrJaGlosado		:= 0
LOCAL oVlrSaldo
LOCAL nVlrSaldo			:= 0
LOCAL oVlrPercentGlosa
LOCAL nVlrPercentGlosa	:= 0
LOCAL nValorPag 		:= 0

LOCAL bAdd				:= {|nOpcao| PlsVldGl(nOpcao,oCodGlo ,@cCodGlo,;
									oDesGlo,@cDesGlo,;
									oValor ,@__nValor  ,;
									oQuant ,@__nQuant  ,;
									oObs   ,@cObs   ,;
									oAlert,@cAlert,;
									oDlg,@oTimerBrw,;
									oVlrOriginal, @nVlrOriginal,;
									oVlrJaGlosado, @nVlrJaGlosado,;
									oVlrSaldo, @nVlrSaldo,;
									oVlrPercentGlosa, @nVlrPercentGlosa,;
									lTodos,nValorPag,;
									@nValOriginal,@nValJaGlosado,@nValSaldo,@nValPag)}

LOCAL bAddAll			:= {|| A500AddAll(2,oCodGlo ,@cCodGlo,;
									oDesGlo,@cDesGlo,;
									oValor ,@__nValor  ,;
									oQuant ,@__nQuant  ,;
									oObs   ,@cObs   ,;
									oAlert,@cAlert,;
									oDlg,@oTimerBrw,;
									oVlrOriginal, @nVlrOriginal,;
									oVlrJaGlosado, @nVlrJaGlosado,;
									oVlrSaldo, @nVlrSaldo,;
									oVlrPercentGlosa, @nVlrPercentGlosa,;
									lTodos,nValorPag,;
									@nValOriginal,@nValJaGlosado,@nValSaldo,@nValPag)}

LOCAL nFor
LOCAL cTitulo

LOCAL nValOriginal	:= 0
LOCAL nValJaGlosado := 0
LOCAL nValSaldo		:= 0
LOCAL nValPag		:= 0
LOCAL cAuxGlo		:= GETNEWPAR("MV_PLSCGPD","")
STATIC cRecsd    := .F.

If !Empty(cAuxGlo)
	BCT->( DbSetOrder(1) )
	If BCT->( MsSeek(xFilial("BCT")+PlsIntPad()+cAuxGlo) )
		If BCT->BCT_ATIVO == "1"
			cCodGlo := cAuxGlo
			cDesGlo := BCT->BCT_DESCRI
		Endif
	Endif
Endif

If lTodos // lTodos .T. veio do botão Glosar Todos.

	If cRecsd
		MsgAlert("É necessário confirmar a(s) glosa(s) reconsiderada(s) antes de glosar todos os procedimentos.")
		return
	EndIf

	For nFor := 1 To Len(oBrwPro:aCols)
		nVlrOriginal	+= oBrwPro:aCols[nFor][oBrwPro:FieldPos("BD6_VLRBPR")]
		nVlrJaGlosado	+= oBrwPro:aCols[nFor][oBrwPro:FieldPos("BD6_VLRGLO")]
		nVlrSaldo		+= oBrwPro:aCols[nFor][oBrwPro:FieldPos("BD6_VLRPAG")]
		nValorPag		+= oBrwPro:aCols[nFor][oBrwPro:FieldPos("BD6_VLRMAN")]

		nValOriginal	+= oBrwPro:aCols[nFor][oBrwPro:FieldPos("BD6_VLRBPR")]
		nValJaGlosado	+= oBrwPro:aCols[nFor][oBrwPro:FieldPos("BD6_VLRGLO")]
		nValSaldo		+= oBrwPro:aCols[nFor][oBrwPro:FieldPos("BD6_VLRPAG")]
		nValPag			+= oBrwPro:aCols[nFor][oBrwPro:FieldPos("BD6_VLRMAN")]


	Next

	If nVlrJaGlosado == nValOriginal .OR. nVlrSaldo == 0 .OR. nVlrJaGlosado == nValorPag
		MsgAlert("Não existe saldo em nenhum dos eventos.")
		return
	EndIf

Else
	nVlrOriginal		:= oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_VLRBPR")]
	nVlrJaGlosado		:= oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_VLRGLO")]
	nVlrSaldo			:= oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_VLRPAG")]
	nValorPag			:= oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_VLRMAN")]

	nValOriginal		:= oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_VLRBPR")]
	nValJaGlosado		:= oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_VLRGLO")]
	nValSaldo			:= oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_VLRPAG")]
	nValPag				:= oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_VLRMAN")]

	If nVlrJaGlosado == nValOriginal .OR. nVlrSaldo == 0
		MsgAlert("Não existe saldo neste evento.")
		return
	EndIf
Endif


// Facilitador: O valor a glosa é sempre o saldo.
__nValor := nVlrSaldo

// calcula o percentual de glosa:
If nVlrJaGlosado > 0
	nVlrPercentGlosa := Round((nVlrSaldo*100) / nValorPag,2)
Endif

If lTodos
	cTitulo := "Incluir Glosa para todos os eventos"
Else
	cTitulo := "Incluir Glosa - "+Alltrim(cProc)+" - "+Alltrim(cDesc)
Endif

DEFINE FONT oFont NAME "Arial" size 0,-12 BOLD
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 100,200 To 540,800 OF GetWndDefault() Pixel

@ 045,015 Say oSay Prompt "Código Glosa" 		 Size 220,010 of oDlg Pixel
@ 055,015 MsGet oCodGlo Var cCodGlo				 Size 050,010 of oDlg Pixel Picture "@!" F3 "BCTPLS" HASBUTTON Valid Eval(bAdd,1) .AND. Eval(bAdd,3)
@ 045,070 Say oSay Prompt "Descrição Glosa" 	 Size 220,010 of oDlg Pixel
@ 055,070 MsGet oDesGlo Var cDesGlo				 Size 220,010 of oDlg Pixel Picture "@!" WHEN .F.

@ 070,005 Say oSay Prompt "Valor da Glosa" 		 Size 50,010 of oDlg Pixel
If lTodos // Regra do botão glosar todos: Glosa 100% para todos os eventos.
	__nValor := nVlrSaldo
Endif
@ 080,005 MsGet oValor  Var __nValor				 Size 050,010 of oDlg Pixel When !lTodos Picture "@E 99,999,999.99" Valid __nValor >= 0 .AND. Eval(bAdd,3)

@ 070,070 Say oSay Prompt "Valor original" 	 	 		Size 50,010 of oDlg Pixel
@ 080,070 MsGet oVlrOriginal  Var /*nVlrOriginal*/ 	nValPag	Size 050,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99"

@ 070,130 Say oSay Prompt "Valor Já glosado" 	 		Size 50,010 of oDlg Pixel
If lTodos // Regra do botão glosar todos: Glosa 100% para todos os eventos.
	nVlrJaGlosado := nVlrJaGlosado
Endif
@ 080,130 MsGet oVlrJaGlosado  Var nVlrJaGlosado		Size 050,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99" Valid .T.

@ 070,190 Say oSay Prompt "% de Glosa" 	 		 		Size 50,010 of oDlg Pixel
If lTodos // Regra do botão glosar todos: Glosa 100% para todos os eventos.
	nVlrPercentGlosa := 100
Endif
@ 080,190 MsGet oVlrPercentGlosa  Var nVlrPercentGlosa	Size 040,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99" Valid .T.

@ 070,240 Say oSay Prompt "Saldo a Pagar" 	 	 		Size 220,010 of oDlg Pixel
If lTodos // Regra do botão glosar todos: Glosa 100% para todos os eventos.
	nVlrSaldo := 0
Endif
@ 080,240 MsGet oVlrSaldo  Var nVlrSaldo			 	Size 050,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99" Valid .T.

/*@ 055,005 Say oSay Prompt "Quantidade" 			 Size 220,010 of oDlg Pixel
@ 065,005 MsGet oQuant  Var __nQuant				 Size 050,010 of oDlg Pixel WHEN __nValor == 0 Picture "@E 99999.99" Valid __nQuant >= 0

@ 055,070 Say oSay Prompt "Quantidade original"  Size 50,010 of oDlg Pixel
@ 065,070 MsGet oValor  Var __nQuant				 Size 050,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99" Valid .T.

@ 055,130 Say oSay Prompt "Quantidade glosada" 	 Size 50,010 of oDlg Pixel
@ 065,130 MsGet oValor  Var __nQuant				 Size 050,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99" Valid .T.

@ 055,190 Say oSay Prompt "% de Glosa" 	 		 Size 50,010 of oDlg Pixel
@ 065,190 MsGet oValor  Var __nQuant				 Size 040,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99" Valid .T.

@ 055,240 Say oSay Prompt "Saldo a Pagar" 	 	 Size 220,010 of oDlg Pixel
@ 065,240 MsGet oValor  Var __nQuant				 Size 050,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99" Valid .T.*/

@ 095,005 Say oSay Prompt "Observação" 			 Size 220,010 of oDlg Pixel
@ 105,005  GET oObs  VAR cObs MEMO SIZE 280,70 OF oDlg PIXEL Pixel

oButIni := TButton():New( 185, 005, "Adicionar a Glosa"	, oDlg, Iif(lTodos,bAddAll,bAdd), 70, 15,,oFont, .F., .T., .F.,, .F.,,, .F. )

oButIni := TButton():New( 185, 086, "ESC - Fechar esta janela"	, oDlg, {||oDlg:End()}, 90, 15,,oFont, .F., .T., .F.,, .F.,,, .F. )

@ 190,005 MsGet oAlert Var cAlert				 Size 280,010 of oDlg Pixel Picture "@!" WHEN .F.

oTimerBrw 	:= TTimer():New( 5*900 , {|| Iif(!Empty(cAlert),(cAlert:="", oAlert:Hide(), oTimerBrw:DeActivate()),nil)} ,oDlg)

If Empty(cAlert)
	oAlert:hide()
Endif

ACTIVATE MSDIALOG oDlg ON INIT (EnChoiceBar(oDlg,bOK,bCancel,.F.,{})) CENTER

oBrwGlo:oBrowse:oBrowse:SetFocus()
oBrwPro:oBrowse:oBrowse:SetFocus()

nLinha := oBrwPro:Linha()
oBrwPro:SetPos(nLinha)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA500   ºAutor  ³Microsiga           º Data ³  11/18/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A500AddAll(	nTipo,oCodGlo,cCodGlo,oDesGlo,cDesGlo,oValor,nValor,oQuant,;
				  	nQuant,oObs,cObs,oAlert,cAlert,oDlg,oTimerBrw,oVlrOriginal,nVlrOriginal,;
					oVlrJaGlosado,nVlrJaGlosado,oVlrSaldo,nVlrSaldo,oVlrPercentGlosa,nVlrPercentGlosa,;
					lTodos,nValorPag,nValOriginal,nValJaGlosado,nValSaldo,nValPag,lPeg)
LOCAL nFor
LOCAL lMsg := .F.

DEFAULT lPeg := .F.


If lTodos
	 If Empty(cCodGlo) .and. nValor /*+ nQuant*/ > 0
    	// Apresenta um lembrete apenas.
    	cAlert := "Informe o código da glosa para adicioná-la ao evento."
		oAlert:Show()
		oAlert:refresh()
		lMsg := .T.

	Elseif Empty(cCodGlo) .and. nValor /*+ nQuant*/ == 0
	    	// Apresenta um lembrete apenas.
    	cAlert := "Informe o código da glosa e o valor para adicioná-la ao evento."
		oAlert:Show()
		oAlert:refresh()
		lMsg := .T.

	EndIf
EndIf
If lPeg
	PlsVldGl(	nTipo,oCodGlo,cCodGlo,oDesGlo,cDesGlo,oValor,nValor,oQuant,;
				  	nQuant,oObs,cObs,oAlert,cAlert,oDlg,oTimerBrw,oVlrOriginal,nVlrOriginal,;
					oVlrJaGlosado,nVlrJaGlosado,oVlrSaldo,nVlrSaldo,oVlrPercentGlosa,nVlrPercentGlosa,lTodos,nValorPag,;
					@nValOriginal,@nValJaGlosado,@nValSaldo,@nValPag, lPeg)
	If !Empty(cAlert)
		MsgAlert(cAlert)
	EndIf
Else
	For nFor := 1 To Len(oBrwPro:aCols)

		If(!lPeg)
			oBrwPro:SetPos(nFor)
		EndIf
		PlsVldGl(	nTipo,oCodGlo,cCodGlo,oDesGlo,cDesGlo,oValor,nValor,oQuant,;
					  	nQuant,oObs,cObs,oAlert,cAlert,oDlg,oTimerBrw,oVlrOriginal,nVlrOriginal,;
						oVlrJaGlosado,nVlrJaGlosado,oVlrSaldo,nVlrSaldo,oVlrPercentGlosa,nVlrPercentGlosa,lTodos,nValorPag,;
						@nValOriginal,@nValJaGlosado,@nValSaldo,@nValPag, lPeg)
	Next
	//Para mostrar a primeira linha no GRID após glosar todos os eventos.
	oBrwPro:SetPos(1)
EndIf

If !lMsg
	oDlg:End()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA500   ºAutor  ³Microsiga           º Data ³  11/18/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsVldGl(nTipo,oCodGlo,cCodGlo,oDesGlo,cDesGlo,oValor,nValor,oQuant,;
				  	nQuant,oObs,cObs,oAlert,cAlert,oDlg,oTimerBrw,oVlrOriginal,nVlrOriginal,;
					oVlrJaGlosado,nVlrJaGlosado,oVlrSaldo,nVlrSaldo,oVlrPercentGlosa,nVlrPercentGlosa,;
					lTodos,nValorPag,nValOriginal,nValJaGlosado,nValSaldo,nValPag, lPeg)

LOCAL lRet := .T.
LOCAL nFor
LOCAL nNvBCT
LOCAL lOkBDX  := .F.
LOCAL nLinhaBDX := 0

DEFAULT lPeg := .F.

If ValType(nTipo) <> "N"
	nTipo := 2
Endif

If !lPeg
	// Posiciona o BD6 do evento clicado.
	If oBrwPro:linha() <= Len(oBrwPro:aVetTrab)
		BD6->(dbGoto(oBrwPro:aVetTrab[oBrwPro:linha()]))

		If BD6->(Eof())
			MsgAlert("Não foi possivel posicionar o Evento")

			Return(.F.)
		Endif
	Else
		MsgAlert("Problema para posicionar o Evento")

		Return(.F.)
	Endif
EndIf

If nTipo == 1
	If !Empty(cCodGlo)
		If !lPeg
			For nFor := 1 To Len(oBrwGlo:aCols)
				If Empty(oBrwGlo:aCols[nFor][oBrwGlo:FieldPos("BDX_CODPRO")])
					Loop

				Elseif oBrwGlo:aCols[nFor][oBrwGlo:FieldPos("BDX_SEQUEN")] == oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_SEQUEN")] .and.;
				       Alltrim(oBrwGlo:aCols[nFor][oBrwGlo:FieldPos("BDX_CODGLO")]) == Alltrim(cCodGlo) .AND. ;
				       oBrwGlo:aCols[nFor][oBrwGlo:FieldPos("BDX_IMGSTA")] != 'BR_VERDE' .AND. !lTodos

					MsgAlert("O evento já possui esta glosa.")

					return lRet := .F.
					exit
				Endif
			Next
		EndIf

		If lRet
			If ExistCpo('BCT',PLSINTPAD()+cCodGlo,1)
			   cDesGlo := BCT->(Posicione("BCT",1,xFilial("BCT")+PlsIntPad()+cCodGlo,"BCT_DESCRI"))

			    // Limpas os campos de valores ao digitar o codigo.
			    If !lTodos
			    	// Facilitador: O valor a glosar ja vem preenchido com o saldo.
		   			nValor  := nVlrSaldo
					//nQuant  := 0
				Endif
			Else
				lRet := .F.
				cDesGlo := Space(50)
			Endif
		Endif
	Endif
Elseif nTipo == 2

    If Empty(cCodGlo) .and. nValor /*+ nQuant*/ > 0
    	// Apresenta um lembrete apenas.
    	cAlert := "Informe o código da glosa para adicioná-la ao evento."
		oAlert:Show()
		oAlert:refresh()
		oTimerBrw:Activate()

	Elseif Empty(cCodGlo) .and. nValor /*+ nQuant*/ == 0
	    // Apresenta um lembrete apenas.
    	cAlert := "Informe o código da glosa e o valor para adicioná-la ao evento."
		oAlert:Show()
		oAlert:refresh()
		oTimerBrw:Activate()

    ElseIf !Empty(cCodGlo)

   		// Refaz a validação por garantia.
		If !ExistCpo('BCT',PLSINTPAD()+cCodGlo,1)
			Return(.f.)
		Endif

		// Somente Obri
	    If nValor /*+ nQuant*/ > 0
			If lPeg .OR. oBrwPro:acols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_VLRPAG")] > 0

		    	nNvBCT := BCT->(Posicione("BCT",1,xFilial("BCT")+PlsIntPad()+cCodGlo,"BCT_NIVEL"))

				If(!lPeg)
					AddGlosaInGrid(cCodGlo,cDesGlo,nValor,0,/*,nQuant,*/cObs,nVlrJaGlosado,nVlrSaldo,;
					lTodos,nValorPag, nNvBCT)
					
					lOkBDX := .T.
				EndIf

				// Atualiza variaveis de controle.
				nValOriginal 	:= nVlrOriginal
				nValJaGlosado 	:= nVlrJaGlosado
				nValSaldo 		:= nVlrSaldo

				cCodGlo := Space(05)
				dDesGlo := Space(50)
				nValor  := nVlrSaldo

				//nQuant  := 0
				cObs    := Space(250)
			Else
				oAlert:refresh()
				oTimerBrw:Activate()
			EndIf
		Else
			cAlert := "Para adicionar a glosa você deve informar um valor."
			oAlert:Show()
			oAlert:refresh()
			oTimerBrw:Activate()
		Endif
	Endif

    If nVlrOriginal == nVlrJaGlosado .OR. (nValor + nVlrJaGlosado) == nVlrOriginal
			//nValor := 0
			oValor:refresh()
	EndIf
    // Envia o foco para o campo de Código da Glosa.
	oCodGlo:SetFocus()
	oObs:SetFocus()

Elseif nTipo == 3

	// Restaura os valores padrões.
	nVlrOriginal 	:= nValOriginal
	nVlrJaGlosado 	:= nValJaGlosado
	nVlrSaldo 		:= nValSaldo

	If nValor > 0 .and. !Empty(cCodGlo) .AND. !lTodos
		// Primeira coisa a fazer é zerar o campo de quantidade se ele já foi digitado.
		//nQuant := 0
		//oQuant:Refresh()

		// Isto existe porque o valor limite para a glosa é o próprio saldo.
		If nValor > nVlrSaldo

			If lTodos
				nValor := nValor - oBrwPro:acols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_VLRPAG")]//nVlrSaldo
			Else
				nValor := nVlrSaldo
			EndiF

			If !lTodos
				cAlert := "O valor da glosa não pode ser maior que o saldo."
				oAlert:Show()
				oAlert:refresh()
				oTimerBrw:Activate()
				return
		  	Endif
		EndIf
		// Agora recalcula os campos de totais
		nVlrJaGlosado += nValor
		oVlrJaGlosado:refresh()

		nVlrSaldo -= nValor
		If nVlrSaldo < 0
		   nVlrSaldo := 0
		Endif
		oVlrSaldo:refresh()

		// Calcula percentual da glosa.
		nVlrPercentGlosa := Round((nVlrJaGlosado*100)/ nValorPag,2)
		oVlrPercentGlosa:refresh()

	Endif

	/*If nValor > 0 .AND. nQuant > 0
		nQuant := 0
		oQuant:Refresh()
	EndIf */

Endif
if Type("aRecBDX") <> "U" .and. lRet .and. nTipo == 2 .and. lOkBDX
	//Existe o array para controle das críticas incluídas no BD6 relacionado
	//Nesse momento, verificamos se existe o procedimento no array
	
	//Verifico o tamanho do aCols do oBrwGlo. Essa checagem é para garantir que a linha considerada para o array é sempre a última.
	//Em casos que já havia glosa, ocorria duplicidade ao gravar uma nova glosa manual.
	nLinhaBDX := len(oBrwGlo:aCols)
	
	if nLinhaBDX == 0
		nLinhaBDX := oBrwGlo:Linha()
	endif
	
	if aScan(aRecBDX, AllTrim(BD6->BD6_CODPAD) + AllTrim(BD6->BD6_CODPRO) + AllTrim(BD6->BD6_SEQUEN) + AllTrim(oBrwGlo:FieldGet("BDX_CODGLO", nLinhaBDX))) == 0
		aadd(aRecBDX, AllTrim(BD6->BD6_CODPAD) + AllTrim(BD6->BD6_CODPRO) + AllTrim(BD6->BD6_SEQUEN) + AllTrim(oBrwGlo:FieldGet("BDX_CODGLO", nLinhaBDX)))
	endif
endif

Return(lRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA500   ºAutor  ³Microsiga           º Data ³  11/13/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AddGlosaInGrid(cCodGlo,cDesGlo,nValor,nQuant,cObs,nVlrJaGlosado,nVlrSaldo,lTodos,nValorPag,nNivel)

LOCAL nFor
LOCAL nLinha := 0
LOCAL nLinhaDoItem := 0
LOCAL nPerGlo := 0

For nFor := 1 To Len(oBrwGlo:aCols)
	If oBrwGlo:fieldGet("BDX_SEQUEN",nFor) == oBrwPro:fieldGet("BD6_SEQUEN",oBrwPro:Linha()) .and.;
		Empty(oBrwGlo:fieldGet("BDX_CODGLO",nFor))

		nLinha := nFor
		exit
	Endif
Next

// Se não achaou uma linha vazia, que pudesse ser aproveitada, cria uma nova.
If nLinha == 0
	oBrwGlo:AddBlank()
    nLinha := Len(oBrwGlo:aCols)
Endif

oBrwGlo:FieldPut("BDX_IMGSTA","BR_VERMELHO",nLinha)
oBrwGlo:FieldPut("BDX_NIVEL",nNivel,nLinha)
oBrwGlo:FieldPut("BDX_GLACAO","1",nLinha)
oBrwGlo:FieldPut("BDX_CODPAD",BD6->BD6_CODPAD,nLinha)
oBrwGlo:FieldPut("BDX_CODPRO",BD6->BD6_CODPRO,nLinha)
oBrwGlo:FieldPut("BDX_CODGLO",cCodGlo,nLinha)
oBrwGlo:FieldPut("BDX_DESGLO",cDesGlo,nLinha)
oBrwGlo:FieldPut("BDX_SEQUEN",BD6->BD6_SEQUEN,nLinha)

If BDX->(FieldPos("BDX_OBS")) > 0
	oBrwGlo:FieldPut("BDX_OBS",cObs,nLinha)

Else
	oBrwGlo:FieldPut("BDX_RESPAL",cObs,nLinha)

Endif

oBrwGlo:FieldPut("BDX_VLRAP2",BD6->BD6_VLRAPR,nLinha)
oBrwGlo:FieldPut("BDX_VLRBP2",BD6->BD6_VLRBPR,nLinha)
oBrwGlo:FieldPut("BDX_VLRMA2",BD6->BD6_VLRMAN,nLinha)
oBrwGlo:FieldPut("BDX_ORIMOV",BD6->BD6_ORIMOV,nLinha)
oBrwGlo:FieldPut("BDX_ACAO","1",nLinha)

If lTodos
	nPerGlo := Round((oBrwPro:FieldGet("BD6_VLRPAG",oBrwPro:Linha())*100)/BD6->BD6_VLRMAN,2)
	oBrwGlo:FieldPut("BDX_PERGL2",nPerGlo,nLinha)		// TODO: Calcular o percentual com base no valor da glosa.
	oBrwGlo:FieldPut("BDX_VLRGL2",oBrwPro:FieldGet("BD6_VLRPAG",oBrwPro:Linha()),nLinha)
		                                  
	// Atualiza os valores no grid do evento.
	oBrwPro:FieldPut("BD6_VLRGLO",BD6->BD6_VLRMAN,oBrwPro:Linha()) // Glosa 100%: o Valor da glosa é proprio valor de pagamento.
	//BrwPro:FieldPut("BD6_VLRPAG",0,oBrwPro:Linha())	// Glosa 100%: o saldo é zero.
	oBrwPro:FieldPut("BD6_IMGSTA","BR_VERMELHO",oBrwPro:Linha()) // Glosa 100%.
Else
	nPerGlo := Round((nValor*100)/BD6->BD6_VLRMAN,2)
	oBrwGlo:FieldPut("BDX_PERGL2",nPerGlo,nLinha)		    // TODO: Calcular o percentual com base no valor da glosa.
	oBrwGlo:FieldPut("BDX_VLRGL2",nValor,nLinha)

	// Atualiza os valores no grid do evento.
	oBrwPro:FieldPut("BD6_VLRGLO",nVlrJaGlosado,oBrwPro:Linha())
	oBrwPro:FieldPut("BD6_VLRPAG",nVlrSaldo,oBrwPro:Linha())

	// Atualiza o Status da guia.
	If nVlrSaldo <= 0
		oBrwPro:FieldPut("BD6_IMGSTA","BR_VERMELHO",oBrwPro:Linha())

	Elseif nVlrSaldo > 0 .and. nVlrSaldo < 100
		oBrwPro:FieldPut("BD6_IMGSTA","BR_AMARELO",oBrwPro:Linha())

	Endif
Endif

// Registra a linha do grid de item.
nLinhaDoItem := oBrwPro:Linha()

// Atualiza o grid.
oBrwPro:refresh()

// Restaura a linha do grid.
oBrwPro:SetPos(nLinhaDoItem)

// Atualiza o grid de criticas.
oBrwGlo:ForceRefresh(oBrwPro)

Return(.F.)


Function A500Chave()
LOCAL cRet := oBrwPro:aCols[oBrwPro:Linha(),oBrwPro:PLRETPOS("BD6_CODPAD")]+;
			  oBrwPro:aCols[oBrwPro:Linha(),oBrwPro:PLRETPOS("BD6_CODPRO")]+;
			  oBrwPro:aCols[oBrwPro:Linha(),oBrwPro:PLRETPOS("BD6_SEQUEN")]
Return(cRet)


Function A500VDEL()
Local lRet := .F.
Local nValorGlosa 		:= 0

// Só pode excluir se a glosa não estiver gravada no banco.
If oBrwGlo:Linha() <= Len(oBrwGlo:aVetTrab)
	If oBrwGlo:aVetTrab[oBrwGlo:Linha()] == 0
		If MsgYesNo("Deseja realmente excluir esta glosa ?")
			// Atualiza os valores no grid do evento.
			nValorGlosa 	:= oBrwGlo:FieldGet("BDX_VLRGL2", oBrwGlo:Linha())

			If !oBrwGlo:acols[oBrwGlo:Linha()][Len(oBrwGlo:aHeader)+1]
				oBrwPro:FieldPut("BD6_VLRGLO",;
				(oBrwPro:FieldGet("BD6_VLRGLO",oBrwPro:Linha())-nValorGlosa),;
				oBrwPro:Linha())

				oBrwPro:FieldPut("BD6_VLRPAG",;
				(oBrwPro:FieldGet("BD6_VLRPAG",oBrwPro:Linha())+nValorGlosa),;
				oBrwPro:Linha())

			Else
				oBrwPro:FieldPut("BD6_VLRGLO",;
				(oBrwPro:FieldGet("BD6_VLRGLO",oBrwPro:Linha())+nValorGlosa),;
				oBrwPro:Linha())

				oBrwPro:FieldPut("BD6_VLRPAG",;
				(oBrwPro:FieldGet("BD6_VLRPAG",oBrwPro:Linha())-nValorGlosa),;
				oBrwPro:Linha())

			Endif
			lRet := .T.
		Endif
	Else
		If ALLTRIM(oBrwGlo:FieldGet("BDX_IMGSTA", oBrwGlo:Linha())) == 'BR_VERDE'
			MsgInfo("Esta glosa não pode ser excluída pois já foi totalmente reconsiderada!")
		Else
			MsgInfo("Esta glosa não pode ser excluída porque já foi gravada no banco de dados. Reconsidere totalmente a glosa do evento!")
		EndIf
	Endif
Endif


Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA500   ºAutor  ³Microsiga           º Data ³  11/18/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A500IREvento(oBrwPro,oBrwGlo,cField,nPosIrEvento,lExecPesq)

local nx
local nPosFind := 1
local lFind := .F.

lExecPesq := .F.

If ( nPosIrEvento <= 0 )
	nPosIrEvento := 1
Else
    
	If ( nPosIrEvento == len(oBrwPro:aCols) )
          nPosIrEvento := 1
    Else
          nPosIrEvento := nPosIrEvento + 1
    EndIf
endif

for nx := nPosIrEvento to len( oBrwPro:aCols )

	nPosFind := nx
	
	if ( left( oBrwPro:aCols[nx][oBrwPro:FieldPos("BD6_CODPRO")],Len(Alltrim(cField) ) ) == Alltrim(cField) )        
	        lFind := .T.
	        exit
	endif

next nX

nPosIrEvento := nPosFind

If lFind
  oBrwPro:SetPos(nPosFind)
  Eval(oBrwPro:bChange)
Else
   MsgAlert("Evento não localizado!")
Endif

lExecPesq := .T.

return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA500   ºAutor  ³Microsiga           º Data ³  11/13/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Reconsiderar                                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ	ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsIncRec()
LOCAL oDlg
LOCAL bOK      	:= {|| Eval(bAdd),oDlg:End() }
LOCAL bCancel  	:= {|| oDlg:End() }
LOCAL oFont
LOCAL oButIni
LOCAL oGetChave
LOCAL oMemo
LOCAL cObs		:= Space(500)
LOCAL cAlert
LOCAL oAlert
LOCAL oTimerBrw

LOCAL bVlp := {||VLDPER(oCombo:nAt,nPercent) }

LOCAL bAdd				:= {|nOpcao| cRecsd := PlsAddRec(oCodGlo ,@cCodGlo,;
									oDesGlo,@cDesGlo,;
									oValor ,@__nValor  ,;
									oObs   ,@cObs   ,;
									oAlert,@cAlert,;
									oDlg,@oTimerBrw,;
									@oVlrOriginal, @nVlrOriginal,;
									@oVlrGlosa, @nVlrGlosa,;
									@oVlrPercentGlosa, @nVlrPercentGlosa,;
									@oVlrSaldo, @nVlrSaldo,;
									@oValorPag, nValorPag,;
									oBrwGlo,oBrwPro,;
									oCombo:nAt,nPercent)}

LOCAL bVld				:= {|| PlsVldRec(oCodGlo ,@cCodGlo,;
									oDesGlo,@cDesGlo,;
									oValor ,@__nValor  ,;
									oObs   ,@cObs   ,;
									oAlert,@cAlert,;
									oDlg,@oTimerBrw,;
									@oVlrOriginal, @nVlrOriginal,;
									@oVlrGlosa, @nVlrGlosa,;
									@oVlrPercentGlosa, @nVlrPercentGlosa,;
									@oVlrSaldo, @nVlrSaldo,;
									@oValorPag, nValorPag,;
									oBrwGlo,oBrwPro,;
									oCombo:nAt,nPercent)}

LOCAL oVlrOriginal
LOCAL nVlrOriginal		:= oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_VLRBPR")]

LOCAL oVlrGlosa
LOCAL nVlrGlosa			:= oBrwGlo:aCols[oBrwGlo:Linha()][oBrwGlo:FieldPos("BDX_VLRGL2")]

LOCAL oVlrPercentGlosa
LOCAL nVlrPercentGlosa	:= oBrwGlo:aCols[oBrwGlo:Linha()][oBrwGlo:FieldPos("BDX_PERGL2")]

LOCAL oVlrSaldo
LOCAL nVlrSaldo			:= oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_VLRPAG")]

LOCAL oValorPag
LOCAL nValorPag			:= oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_VLRMAN")]

LOCAL oCodGlo
LOCAL cCodGlo 			:= 	oBrwGlo:aCols[oBrwGlo:Linha()][oBrwGlo:FieldPos("BDX_CODGLO")]

LOCAL oDesGlo
LOCAL cDesGlo 			:= oBrwGlo:aCols[oBrwGlo:Linha()][oBrwGlo:FieldPos("BDX_DESGLO")]

LOCAL cProc 			:= oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_CODPRO")]
LOCAL cDesc 			:= oBrwPro:aCols[oBrwPro:Linha()][oBrwPro:FieldPos("BD6_DESPRO")]

LOCAL nFor
LOCAL cTitulo
LOCAL oCombo
LOCAL cOpcCob		:= ""

LOCAL oValor
LOCAL __nValor		:= 0

LOCAL oPercent
LOCAL nPercent		:= 0

If Empty(cCodGlo)
	MsgStop("Não existe glosa para reconsiderar.")
	Return()
EndIf

if Len(oBrwGlo:aVetTrab) < oBrwGlo:Linha()
	MsgStop("Não é possivel continuar porque esta glosa não está gravada. Exclua caso não queira gravá-la.")
	Return()
EndIf

if oBrwGlo:aVetTrab[oBrwGlo:Linha()] == 0
	MsgStop("Não é possivel continuar porque esta glosa não está gravada. Exclua caso não queira gravá-la.")
	Return()
EndIf

If 	cCodGlo == "020"
	If EMPTY(BDX->BDX_VLRGL2)
		MsgStop('Para reconsiderar a critica "020 - O valor contratado e diferente do valor informado/apresentado." é necessário retornar fase e mudar a fase da guia.')
		Return()
	EndIf
EndIf

If nVlrGlosa == 0
	MsgStop("Não é possivel continuar porque esta glosa já foi totalmente reconsiderada.")
	Return()
Endif

// Facilitador: O valor a glosa é sempre o saldo.
__nValor := nVlrGlosa
cTitulo := "Reconsiderar Glosa do Evento - "+Alltrim(cProc)+" - "+Alltrim(cDesc)

DEFINE FONT oFont NAME "Arial" size 0,-12 BOLD
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 100,200 To 510,800 OF GetWndDefault() Pixel

@ 005,005 Say oSay Prompt "Código Glosa" 		 	   Size 220,010 of oDlg Pixel
@ 015,005 MsGet oCodGlo Var cCodGlo				   Size 050,010 of oDlg Pixel Picture "@!" WHEN .F.

@ 005,070 Say oSay Prompt "Descrição Glosa" 	 	   Size 220,010 of oDlg Pixel
@ 015,070 MsGet oDesGlo Var cDesGlo				   Size 220,010 of oDlg Pixel Picture "@!" WHEN .F.

@ 035,005 Say oSay Prompt "Reconsiderar Todos ?"    Size 060,010 of oDlg Pixel
@ 043,005 COMBOBOX oCombo Var cOpcCob ITEMS {"Sim","Não"} SIZE 050,010 OF oDlg PIXEL
oCombo:nAt := 2

@ 035,070 Say oSay Prompt "Percentual" Size 80,010 of oDlg Pixel
@ 043,070 MsGet oPercent  Var nPercent			 	   Size 050,010 of oDlg Pixel WHEN (oCombo:nAt == 1) Valid Eval(bVlp) Picture "@E 999"

@ 060,005 Say oSay Prompt "Valor a Reconsiderar"    Size 80,010 of oDlg Pixel
@ 070,005 MsGet oValor  Var __nValor				   Size 050,010 of oDlg Pixel WHEN (oCombo:nAt == 2) Valid __nValor >= 0 .AND. Eval(bVld) Picture "@E 99,999,999.99"

@ 060,070 Say oSay Prompt "Valor original" 	 	   Size 50,010 of oDlg Pixel
@ 070,070 MsGet oVlrOriginal  Var nVlrOriginal	   Size 050,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99"

@ 060,130 Say oSay Prompt "Valor da glosa" 		   Size 50,010 of oDlg Pixel
@ 070,130 MsGet oVlrJaGlosado  Var nVlrGlosa	 	   Size 050,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99" Valid .T.

@ 060,190 Say oSay Prompt "% de Glosa" 	 		   Size 50,010 of oDlg Pixel
@ 070,190 MsGet oVlrPercentGlosa  Var nVlrPercentGlosa	Size 040,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99" Valid .T.

@ 060,240 Say oSay Prompt "Saldo a Pagar" 	 	   Size 220,010 of oDlg Pixel
@ 070,240 MsGet oVlrSaldo  Var nVlrSaldo			   Size 050,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99" Valid .T.

//@ 090,005 Say oSay Prompt "Observação" 			 Size 220,010 of oDlg Pixel
//@ 100,005 MsGet oObs    Var cObs				 Size 280,010 of oDlg Pixel Picture "@!"

If BDX->(FieldPos("BDX_OBS")) > 0
	cObs :=  oBrwGlo:FieldGet("BDX_OBS", oBrwGlo:Linha())

Else
	cObs :=  oBrwGlo:FieldGet("BDX_RESPAL", oBrwGlo:Linha())
Endif

@ 085,005 Say oSay Prompt "Observação" 			 Size 220,010 of oDlg Pixel
@ 095,005  GET oObs  VAR cObs MEMO SIZE 280,70 OF oDlg PIXEL Pixel

@ 130,005 MsGet oAlert Var cAlert				 Size 280,010 of oDlg Pixel Picture "@!" WHEN .F.

oTimerBrw 	:= TTimer():New( 5*900 , {|| Iif(!Empty(cAlert),(cAlert:="", oAlert:Hide(), oTimerBrw:DeActivate()),nil)} ,oDlg)
If Empty(cAlert)
	oAlert:hide()
Endif

ACTIVATE MSDIALOG oDlg ON INIT (EnChoiceBar(oDlg,bOK,bCancel,.F.,{}),oValor:SetFocus())

nLinha 	:= oBrwPro:Linha()
nLinhaGlo 	:= oBrwPro:Linha()

oBrwPro:oBrowse:oBrowse:SetFocus()
oBrwPro:SetPos(nLinha)

oBrwGlo:oBrowse:oBrowse:SetFocus()
oBrwGlo:SetPos(nLinha)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA500   ºAutor  ³Microsiga           º Data ³  02/09/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PlsVldRec(oCodGlo ,cCodGlo,oDesGlo,cDesGlo,oValor,nValor,oObs,cObs,oAlert,cAlert,;
									oDlg,oTimerBrw,oVlrOriginal,nVlrOriginal,oVlrGlosa,nVlrGlosa,;
									oVlrPercentGlosa,nVlrPercentGlosa,oVlrSaldo,nVlrSaldo,;
									oValorPag,nValorPag,oBrwGlo,oBrwPro)
LOCAL lRet := .T.

If nValor == 0
	MsgAlert("O valor a reconsiderar deve ser maior que zero.")
	lRet := .F.
EndIf

If nValor > nVlrGlosa
	MsgAlert("O valor a reconsiderar não pode ser maior que o valor da glosa.")
	lRet := .F.
Endif

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA500   ºAutor  ³Microsiga           º Data ³  11/13/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsAddRec(oCodGlo,cCodGlo,oDesGlo,cDesGlo,oValor,nValor,oObs,cObs,oAlert,cAlert,oDlg,oTimerBrw,;
						oVlrOriginal, nVlrOriginal,oVlrGlosa,nVlrGlosa,oVlrPercentGlosa,nVlrPercentGlosa,;
						oVlrSaldo,nVlrSaldo,oValorPag,nValorPag,oBrwGlo,oBrwPro,nOpcao,nPercent)

LOCAL nLinha 	:= oBrwGlo:Linha()
LOCAL nPerGlo := 0
LOCAL nCnt 	:= 0
LOCAL nI		:= 0
LOCAL nValorGlosa := 0
LOCAL cGloAtual	:= ""

If nOpcao == 2
	// Se não achou uma linha vazia, que pudesse ser aproveitada, cria uma nova.
	If nValor == nVlrGlosa
		oBrwGlo:FieldPut("BDX_IMGSTA","BR_VERDE",nLinha)
		oBrwGlo:FieldPut("BDX_GLACAO","2",nLinha)
		oBrwGlo:FieldPut("BDX_ACAO","2",nLinha)
	Endif
	If BDX->(FieldPos("BDX_OBS")) > 0
		oBrwGlo:FieldPut("BDX_OBS",cObs,nLinha)
	Else
		oBrwGlo:FieldPut("BDX_RESPAL",cObs,nLinha)
	Endif

	// Soma o valor reconsiderado.
	oBrwGlo:FieldPut("BDX_VLRREC",(oBrwGlo:FieldGet("BDX_VLRREC",nLinha)+nValor),nLinha)

	// Soma o valor reconsiderado ao valor de pagamento.
	oBrwPro:FieldPut("BD6_VLRPAG",(oBrwPro:FieldGet("BD6_VLRPAG",oBrwPro:Linha())+nValor),oBrwPro:Linha())

	// Diminui o valor glosado.
	oBrwGlo:FieldPut("BDX_VLRGL2",(oBrwGlo:FieldGet("BDX_VLRGL2",nLinha)-nValor),nLinha)
	oBrwPro:FieldPut("BD6_VLRGLO",(oBrwPro:FieldGet("BD6_VLRGLO",oBrwPro:Linha())-nValor),oBrwPro:Linha())

	// Atualiza o percentual da glosa.
	nPerGlo := Round((oBrwGlo:FieldGet("BDX_VLRGL2",nLinha)*100)/BD6->BD6_VLRMAN,2)
	oBrwGlo:FieldPut("BDX_PERGL2",nPerGlo,nLinha)		    // TODO: Calcular o percentual com base no valor da glosa.

	// Atualiza o Status da guia.
	If oBrwPro:FieldGet("BD6_VLRPAG",oBrwPro:Linha()) == 0
		oBrwPro:FieldPut("BD6_IMGSTA","BR_VERMELHO",oBrwPro:Linha())

	Elseif oBrwPro:FieldGet("BD6_VLRGLO",oBrwPro:Linha()) == 0
		oBrwPro:FieldPut("BD6_IMGSTA","BR_VERDE",oBrwPro:Linha())

	Else
		oBrwPro:FieldPut("BD6_IMGSTA","BR_AMARELO",oBrwPro:Linha())
		oBrwGlo:FieldPut("BDX_IMGSTA","BR_AMARELO",oBrwGlo:Linha())
	Endif

	If nValor > 0 .AND. nValor < nVlrGlosa
		oBrwGlo:FieldPut("BDX_IMGSTA","BR_AMARELO",oBrwGlo:Linha())

	ElseIf nValor == nVlrGlosa
		oBrwGlo:FieldPut("BDX_IMGSTA","BR_VERDE",oBrwGlo:Linha())
	EndIf
	
	//Adiciona no array de incluidos/alterados
	if Type("aRecBDX") <> "U"
		if aScan(aRecBDX, AllTrim(BD6->BD6_CODPAD) + AllTrim(BD6->BD6_CODPRO) + AllTrim(BD6->BD6_SEQUEN) + cCodGlo) == 0
			aadd(aRecBDX, AllTrim(BD6->BD6_CODPAD) + AllTrim(BD6->BD6_CODPRO) + AllTrim(BD6->BD6_SEQUEN) + cCodGlo)
		endif
	endif
	
Else

	cGloAtual := oBrwGlo:fieldGet("BDX_CODGLO", oBrwGlo:Linha())
	Eval(oBrwPro:bChange)

	For nI := 1 To Len(oBrwPro:aCols)
		For nCnt := 1 To Len(oBrwGlo:aCols)

			If oBrwGlo:fieldGet("BDX_SEQUEN",nCnt) <> oBrwPro:fieldGet("BD6_SEQUEN",nI)
				Loop
			Endif

			// Só reconsidera os itens com o mesmo codigo de glosa.
			If oBrwGlo:fieldGet("BDX_CODGLO", nCnt) <> cGloAtual
				Loop
			Endif

			// Ignora as glosas que ja foram 100% reconsideradas.
			If oBrwGlo:FieldGet("BDX_VLRGL2", nCnt) == 0
				Loop
			Endif

			oBrwGlo:FieldPut("BDX_GLACAO","2",nCnt)
			oBrwGlo:FieldPut("BDX_ACAO","2",nCnt)
			If BDX->(FieldPos("BDX_OBS")) > 0
				oBrwGlo:FieldPut("BDX_OBS",cObs,nCnt)
			Else
				oBrwGlo:FieldPut("BDX_RESPAL",cObs,nCnt)
			Endif

			// Calcula o valor a ser reconsiderado com base no percentual informado sobre o valor da glosa.
			nValorGlosa := (oBrwGlo:FieldGet("BDX_VLRGL2",nCnt))
			nValor := ((nValorGlosa*nPercent)/100)

			If nValorGlosa == nValor
				oBrwGlo:FieldPut("BDX_IMGSTA","BR_VERDE",nCnt)
			EndIf

			If nValor > 0 .AND. nValor < nValorGlosa .AND. EMPTY(nPercent)
				oBrwGlo:FieldPut("BDX_IMGSTA","BR_AMARELO",nCnt)
			Else
				If oBrwGlo:aCols[nCnt][1] == "BR_VERMELHO  " .AND. nPercent < 100
					oBrwGlo:FieldPut("BDX_IMGSTA","BR_AMARELO", nCnt)

				ElseIf oBrwGlo:aCols[nCnt][1] == "BR_AMARELO  " .AND. nPercent == 100
					oBrwGlo:FieldPut("BDX_IMGSTA","BR_VERDE", nCnt)
				EndIf
			EndIf

			// Soma o valor reconsiderado.
			oBrwGlo:FieldPut("BDX_VLRREC",(oBrwGlo:FieldGet("BDX_VLRREC",nCnt)+nValor),nCnt)

			// Soma o valor reconsiderado ao valor de pagamento.
			oBrwPro:FieldPut("BD6_VLRPAG",(oBrwPro:FieldGet("BD6_VLRPAG",nI)+nValor),nI)

			// Diminui o valor glosado.
			oBrwGlo:FieldPut("BDX_VLRGL2",(oBrwGlo:FieldGet("BDX_VLRGL2",nCnt)-nValor),nCnt)
			oBrwPro:FieldPut("BD6_VLRGLO",(oBrwPro:FieldGet("BD6_VLRGLO",nI)-nValor),nI)

			// Atualiza o percentual da glosa.
			nPerGlo := Round((oBrwGlo:FieldGet("BDX_VLRGL2",nCnt)*100)/BD6->BD6_VLRMAN,2)
			oBrwGlo:FieldPut("BDX_PERGL2",nPerGlo,nCnt)		    // TODO: Calcular o percentual com base no valor da glosa.

			// Atualiza o Status da guia.
			If oBrwPro:FieldGet("BD6_VLRPAG",nI) == 0
				oBrwPro:FieldPut("BD6_IMGSTA","BR_VERMELHO",nI)

			Elseif oBrwPro:FieldGet("BD6_VLRGLO",nI) == 0
				oBrwPro:FieldPut("BD6_IMGSTA","BR_VERDE",nI)

			Else
				oBrwPro:FieldPut("BD6_IMGSTA","BR_AMARELO",nI)
			Endif
		Next

		// oBrwPro:FieldGet("BD6_CODPAD",nI)
		// oBrwPro:FieldGet("BD6_CODPRO",nI)
		// oBrwPro:FieldGet("BD6_SEQUEN",nI)
			
		//Adiciona no array de incluidos/alterados
		if Type("aRecBDX") <> "U"
			if aScan(aRecBDX, AllTrim(oBrwPro:FieldGet("BD6_CODPAD",nI)) + AllTrim(oBrwPro:FieldGet("BD6_CODPRO",nI)) + AllTrim(oBrwPro:FieldGet("BD6_SEQUEN",nI)) + cCodGlo) == 0
				aadd(aRecBDX, AllTrim(oBrwPro:FieldGet("BD6_CODPAD",nI)) + AllTrim(oBrwPro:FieldGet("BD6_CODPRO",nI)) + AllTrim(oBrwPro:FieldGet("BD6_SEQUEN",nI)) + cCodGlo)
			endif
		endif

	Next
Endif



// Atualiza o grid de criticas.
oBrwGlo:ForceRefresh()
oBrwPro:ForceRefresh()
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLBOWCNG ³ Autor ³ Everton M. Fernandes	³ Data ³ 29.02.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exibe as observações no memo   							    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLBDXCNG(cTexto, oObj, oGet)
LOCAL nPosObs := 0

If BDX->(FieldPos("BDX_OBS")) > 0

	nPosObs := GDFieldPos("BDX_OBS",oGet:aHeader)

	If ValType(oObj) <> 'U' .AND. nPosObs > 0
		cTexto:= oGet:aCols[oGet:Linha()][nPosObs]
		oObj:Refresh()
	EndIf
Endif

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VLDPER ³ Autor ³ Thiago Ribas	³ Data ³ 29.02.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida o campos Percentual    								    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VLDPER(nOpcCb,nPercent)
LOCAL lRet := .T.

If nOpcCb == 2 .AND. nPercent > 0
	nPercent := 0
EndIf

If nOpcCb == 1 .AND. nPercent == 0
	msgAlert("Com a opção considerar todos, é necessário inserir um valor maior que zero no campo percentual.")
	Return lRet := .F.
ElseIf nOpcCb == 1 .AND. nPercent > 100
	msgAlert("O percentual deve ser menor ou igual a 100.")
	Return lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma    VLDDEL   ºAutor  ³Microsiga           º Data ³  08/15/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function VLDDEL()

Local lRet:=.T.
If ExistBlock("PL500VLDEL")


	lRet:=Execblock("PL500VLDEL",.F.,.F.,{nOpcBot})

Endif


Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLInfAudInºAutor  ³Microsiga           º Data ³  08/05/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exibe Dialog para informar medico e enfermeiros auditores  º±±
±±º          ³ Utilizado em Unimeds que trabalham com Intercambio Eventualº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLInfAudIn()
Local cTitulo   := STR0303//"Médico/Enfermeiro Auditor"
Local cNomMed   := BE4->BE4_NMAUDI
Local cRegMed   := BE4->BE4_RMAUDI
Local cNomEnf   := BE4->BE4_NEAUDI
Local cRegEnf   := BE4->BE4_REAUDI
Local cUFMed    := ""
Local cUfEnf    := ""
LOCAL bOKFor    := {|| nOpca := 1, oDlg:End() }
LOCAL bCancel   := {|| nOpca := 0, oDlg:End() }
LOCAL nOpca     := 0
LOCAL lWhen     := Empty(BE4->BE4_SEQIMP)
DEFINE FONT oFontTit NAME "Arial" SIZE 000,-011
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica existencia de campos                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BE4->( FieldPos( "BE4_UMAUDI" ) ) == 0 .Or. BE4->( FieldPos( "BE4_UEAUDI" ) ) == 0
	MsgInfo(STR0309)//"Não foram encontrados os campos BE4_UMAUDI e BE4_EMAUDI. É necessário rodar o compatibilizador UPDPLSDP."
	Return
Else
	cUFMed := BE4->BE4_UMAUDI
	cUfEnf := BE4->BE4_UEAUDI
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define dialogo...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 008.0,010.3 TO 031,070

   @ 020,005 SAY oSay PROMPT STR0304  SIZE 330,010 OF oDlg PIXEL  COLOR CLR_RED //"Informe o médico e enfermeiro auditor:"

   @ 050,005 SAY oSay PROMPT STR0305  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED//"Registro do Médico"
   @ 050,100 MSGET cRegMed SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK F3 "BTYPLS" VALID NomProfInt(@cNomMed,cRegMed,@cUFMed) WHEN {||lWhen}

   @ 065,005 SAY oSay PROMPT STR0310  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED //"UF do Médico"
   @ 065,100 MSGET cUFMed SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK WHEN {||.F. }

   @ 080,005 SAY oSay PROMPT STR0306  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED //"Nome do Médico
   @ 080,100 MSGET cNomMed SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK WHEN {||.F. }

   @ 105,005 SAY oSay PROMPT STR0307  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED //"Registro do Enfermeiro"
   @ 105,100 MSGET cRegEnf SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK  F3 "BTYPLS" VALID NomProfInt(@cNomEnf,cRegEnf,@cUFEnf)  WHEN {||lWhen}

   @ 120,005 SAY oSay PROMPT STR0311  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED //"UF do Enfermeiro"
   @ 120,100 MSGET cUFEnf SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK WHEN {||.F. }

   @ 135,005 SAY oSay PROMPT STR0308  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED //"Nome do Enfermeiro"
   @ 135,100 MSGET cNomEnf SIZE 080,006 OF oDlg PIXEL FONT oFontTit COLOR CLR_BLACK WHEN {||.F. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa dialogo....                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( { || EnChoiceBar(oDlg,bOKFor,bCancel,.F.) } )

If nOpca == 1
	BE4->(RecLock("BE4",.F.))
	BE4->BE4_NMAUDI := cNomMed
	BE4->BE4_RMAUDI := cRegMed
	BE4->BE4_UMAUDI := cUFMed
	BE4->BE4_NEAUDI := cNomEnf
	BE4->BE4_REAUDI := cRegEnf
	BE4->BE4_UEAUDI := cUFEnf
	BE4->(MsUnLock())
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NomProfIntºAutor  ³Microsiga           º Data ³  08/05/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna nome do auditor para a funcao PLInfAudIn           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function NomProfInt(cRet,cRegistro,cUf)
Local lRet := .F.

If !Empty(cRegistro)
	BB0->(DbSetOrder(4))//BB0_FILIAL + BB0_ESTADO + BB0_NUMCR + BB0_CODSIG + BB0_CODOPE
	If BB0->(DbSeek(xFilial("BB0")+IIF(!Empty(BB0->BB0_ESTADO),BB0->BB0_ESTADO,cUf)+cRegistro))
		cRet := BB0->BB0_NOME
		cUf  := BB0->BB0_ESTADO
		lRet := .T.
	EndIf
Else
	lRet := .T.
	cRet := Space(15)
	cUf  := Space(2)
EndIf

Return lRet

/*/{Protheus.doc} PlsGloPeg
Faz a glosa integral da Guia ou do PEG
@type function
@author victor.silva
@since 27/09/2016
@param lPeg, boolean, informa se é PEG
@param cAlias, alias da Guia
/*/
function PlsGloPeg(lPeg,cAlias)
	STATIC _cVlrGls				:= ""
	STATIC cRecsd					:= .F.
	LOCAL bOK      	:= {|| Eval(bAddAll),nOpca := 1,oDlg:End() }
	LOCAL bCancel  				:= {|| nOpca := 0,oDlg:End(), lFound := .F.}
	LOCAL cCodGlo	:= Space(5)
	LOCAL cDesGlo	:= Space(50)
	LOCAL cObs		:= Space(500)
	LOCAL cAuxGlo					:= GetNewPar("MV_PLSCGPD","")
	LOCAL cProc := ""
	LOCAL cDesc := ""
	LOCAL cTitulo          	:= ""
	LOCAL cTexto           	:= ""
	LOCAL cAliasG					:= ""
	LOCAL cFase					:= ""
	LOCAL cOpeGui 				:= ""
	LOCAL cAnoGui 				:= ""
	LOCAL cMesGui				 	:= ""
	LOCAL cNumGui					:= ""
	LOCAL cChave					:= ""
	LOCAL cChavePeg				:= ""
	LOCAL cDatGui					:= ""
	LOCAL nRecBD6 				:= 0
	LOCAL __nValor				:= 0
	LOCAL __nQuant				:= 0
	LOCAL nOpca := 0
	LOCAL nVlrOriginal		:= 0
	LOCAL nVlrJaGlosado		:= 0
	LOCAL nVlrSaldo			:= 0
	LOCAL nVlrPercentGlosa	:= 0
	LOCAL nValorPag 			:= 0
	LOCAL nValOriginal			:= 0
	LOCAL nValJaGlosado 		:= 0
	LOCAL nValSaldo				:= 0
	LOCAL nValPag					:= 0
	LOCAL nFor						:= 0
	LOCAL lRet						:= .F.
	LOCAL lFound					:= .F.
	LOCAL lMudConf				:= .F.
	LOCAL aItensGl				:= {}
	LOCAL aCrit					:= {}
	LOCAL aSolu					:= {}
	LOCAL aSkip					:= {}
	LOCAL aRetAux					:= {}
	LOCAL aConf					:= {}
	LOCAL lBCI_CODGLO 			:= BCI->(FieldPos("BCI_CODGLO")) > 0
	LOCAL oDlg             	:= nil
	LOCAL oFont            	:= nil
	LOCAL oButIni 	       	:= nil
	LOCAL oGetChave        	:= nil
	LOCAL oMemo            	:= nil
	LOCAL oQuant           	:= nil
	LOCAL lreturn          	:= nil
	LOCAL cAlert           	:= nil
	LOCAL oVlrOriginal			:= nil
	LOCAL oAlert           	:= nil
	LOCAL oTimerBrw        	:= nil
	LOCAL oVlrJaGlosado		:= nil
	LOCAL oVlrSaldo				:= nil
	LOCAL oVlrPercentGlosa	:= nil
	LOCAL bGatGlo					:= {|cCodGlo| cDesGlo := BCT->(Posicione("BCT",1,xFilial("BCT") + PlsIntPad() + cCodGlo,"BCT_DESCRI"))}
	LOCAL bAdd				:= {|nOpcao| PlsVldGl(nOpcao,oCodGlo ,@cCodGlo,;
		oDesGlo,@cDesGlo,;
		oValor ,@__nValor  ,;
		oQuant ,@__nQuant  ,;
		oObs   ,@cObs   ,;
		oAlert,@cAlert,;
		oDlg,@oTimerBrw,;
		oVlrOriginal, @nVlrOriginal,;
		oVlrJaGlosado, @nVlrJaGlosado,;
		oVlrSaldo, @nVlrSaldo,;
		oVlrPercentGlosa, @nVlrPercentGlosa,;
		.T. /*lTodos*/,nValorPag,;
		@nValOriginal,@nValJaGlosado,@nValSaldo,@nValPag,.T.)}
	LOCAL bAddAll			:= {|| A500AddAll(2,oCodGlo ,@cCodGlo,;
		oDesGlo,@cDesGlo,;
		oValor ,@__nValor  ,;
		oQuant ,@__nQuant  ,;
		oObs   ,@cObs   ,;
		oAlert,@cAlert,;
		oDlg,@oTimerBrw,;
		oVlrOriginal, @nVlrOriginal,;
		oVlrJaGlosado, @nVlrJaGlosado,;
		oVlrSaldo, @nVlrSaldo,;
		oVlrPercentGlosa, @nVlrPercentGlosa,;
		.T.,nValorPag,;
		@nValOriginal,@nValJaGlosado,@nValSaldo,@nValPag,.T.)}
	DEFAULT lPeg			:= .F.
	
	If !Empty(cAuxGlo)
		BCT->( DbSetOrder(1) )
		If BCT->( MsSeek(xFilial("BCT")+PlsIntPad()+cAuxGlo) )
			If BCT->BCT_ATIVO == "1"
				cCodGlo := cAuxGlo
				cDesGlo := BCT->BCT_DESCRI
			Endif
		Endif
	Endif
	
	If cRecsd
		MsgAlert("É necessário confirmar a(s) glosa(s) reconsiderada(s) antes de glosar todos os procedimentos.")
		return
	EndIf
	
	//Identificando o Alias da Guia
	cAliasG := iif(BCI->BCI_TIPGUI $ "03/05","BE4","BD5")
	(cAliasG)->(DbSetOrder(1))
	
	if lPeg
		
		//Chave da PEG
		cChavePeg := BCI->(BCI_CODOPE + BCI_CODLDP + BCI_CODPEG)
		
		do case
		case cAliasG == "BE4"
			If BE4->(MsSeek(xFilial(cAliasG) + cChavePeg) )
				while !(BE4->(Eof())) .And.	BE4->(BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG) == ;
						xFilial(cAliasG) + cChavePeg
					
					//Inicializa variaveis de auxilo
					cFase 		:= BE4->BE4_FASE		//Fase
					cOpeGui 	:= BE4->BE4_CODOPE		//Operadora
					cAnoGui 	:= BE4->BE4_ANOPAG		//Ano
					cMesGui 	:= BE4->BE4_MESPAG		//Mes
					cNumGui 	:= BE4->BE4_NUMERO		//Numero
					cDatGui		:= BE4->BE4_DATPRO		//Data da Guia
					cChaveGui	:= BE4->(BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO) //Chave
					
					If cFase $ "2"
						if !lPeg
							Help(,,'NAODISP',,"Guia em Fase de Conferencia, não será possivel Glosar Integralmente", 1, 0)
						else
							aAdd(aCrit,{cOpeGui + "." + cAnoGui + "." + cMesGui + "." + cNumGui,"Guia em Fase de Conferencia, não será possivel Glosar Integralmente"})
							aAdd(aSkip,&(cAlias)->(RecNo()))
						endif
						
						PLSCRIGEN(aCrit,{{"Guia","@C",50},{"Motivo","@C",50}},"Não foi possível glosar as Guias abaixo")
						return
					Endif
					//Valido se a Guia pode ser glosada
					aRetAux := VldGlGuia(cAliasG,cFase,cOpeGui,cAnoGui,cMesGui,cNumGui,cDatGui,cChaveGui,cChavePeg,lPeg,@aCrit,@aSkip)
					
					if aRetAux[1]
						//Indica que achou uma guia para ser glosada
						lFound := .T.
						
						//Libera a memoria do aArray Auxiliar
						PlsFreArr(@aRetAux)
						
						//Busca Valores da Guia
						aRetAux := RetVlGlGui(cAliasG,cChaveGui)
						
						//Alimenta variaveis de valor
						nVlrSaldo		+= aRetAux[1]
						nValSaldo		+= aRetAux[1]
						nVlrOriginal	+= aRetAux[2]
						nValOriginal	+= aRetAux[2]
						nVlrJaGlosado	+= aRetAux[3]
						nValJaGlosado	+= aRetAux[3]
						nValorPag		+= aRetAux[4]
						nValPag			+= aRetAux[4]
						
						//Libera a memoria do aArray Auxiliar
						PlsFreArr(@aRetAux)
					endif
					
					//Armazena o RecNo das guias em conferencia
					if cFase == "2"
						aAdd(aConf,BE4->(RecNo()))
					endif
					
					BE4->(DbSkip())
					
				enddo
				
				if nVlrSaldo <= 0 .And. Len(aConf) > 0
					if Aviso("Atenção",	"Não foi encontrado saldo disponível para Glosa, porem existem guias que estão em conferência" + CRLF + ;
							"Deseja prosseguir somente para alterar o Status das guias encontradas para PRONTA?",;
							{"Sim","Não"}) == 0
						
						return
						
					else
						//Indica que vai alterar a fase das guias em conferencia
						lMudConf := .T.
					endif
				endif
				
			endif
		case cAliasG == "BD5"
			
			If BD5->(MsSeek(xFilial(cAliasG) + cChavePeg) )
				while !(BD5->(Eof())) .And.	BD5->(BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG) == ;
						xFilial(cAliasG) + cChavePeg
					
					//Inicializa variaveis de auxilo
					cFase 		:= BD5->BD5_FASE		//Fase
					cOpeGui 	:= BD5->BD5_CODOPE		//Operadora
					cAnoGui 	:= BD5->BD5_ANOPAG		//Ano
					cMesGui 	:= BD5->BD5_MESPAG		//Mes
					cNumGui 	:= BD5->BD5_NUMERO		//Numero
					cDatGui		:= BD5->BD5_DATPRO		//Data da Guia
					cChaveGui	:= BD5->(BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO) //Chave
					
					If cFase $ "2"
						if !lPeg
							Help(,,'NAODISP',,"Guia em Fase de Conferencia, não será possivel Glosar Integralmente", 1, 0)
						else
							aAdd(aCrit,{cOpeGui + "." + cAnoGui + "." + cMesGui + "." + cNumGui,"Guia em Fase de Conferencia, não será possivel Glosar Integralmente"})
							aAdd(aSkip,&(cAlias)->(RecNo()))
						endif
						PLSCRIGEN(aCrit,{{"Guia","@C",50},{"Motivo","@C",50}},"Não foi possível glosar as Guias abaixo")
						return
					Endif
					
					//Valido se a Guia pode ser glosada
					aRetAux := VldGlGuia(cAliasG,cFase,cOpeGui,cAnoGui,cMesGui,cNumGui,cDatGui,cChaveGui,cChavePeg,lPeg,@aCrit,@aSkip)
					
					if aRetAux[1]
						//Indica que achou uma guia para ser glosada
						lFound := .T.
						
						//Libera a memoria do aArray Auxiliar
						PlsFreArr(@aRetAux)
						
						//Busca Valores da Guia
						aRetAux := RetVlGlGui(cAliasG,cChaveGui)
						
						//Alimenta variaveis de valor
						nVlrSaldo		+= aRetAux[1]
						nValSaldo		+= aRetAux[1]
						nVlrOriginal	+= aRetAux[2]
						nValOriginal	+= aRetAux[2]
						nVlrJaGlosado	+= aRetAux[3]
						nValJaGlosado	+= aRetAux[3]
						nValorPag		+= aRetAux[4]
						nValPag			+= aRetAux[4]
						
						//Libera a memoria do aArray Auxiliar
						PlsFreArr(@aRetAux)
					endif
					
					//Armazena o RecNo das guias em conferencia
					if cFase == "2"
						aAdd(aConf,BE4->(RecNo()))
					endif
					
					BD5->(DbSkip())
					
				enddo
				
				if nVlrSaldo <= 0 .And. Len(aConf) > 0
					if Aviso("Atenção",	"Não foi encontrado saldo disponível para Glosa, porem existem guias que estão em conferência" + CRLF + ;
							"Deseja prosseguir somente para alterar o Status das guias encontradas para PRONTA?",;
							{"Sim","Não"}) == 0
						
						return
						
					else
						//Indica que vai alterar a fase das guias em conferencia
						lMudConf := .T.
					endif
				endif
				
			endif
			
		endcase
		
		if !lFound
			PLSCRIGEN(aCrit,{{"Guia","@C",50},{"Motivo","@C",50}},"Não foi possível glosar o PEG")
			return
		endif
		
		//Codigo e descricao da glosa
		cCodGlo		:= BCI->BCI_CODGLO
		cDesGlo		:= BCT->(Posicione("BCT",1,xFilial("BCT")+PlsIntPad()+cCodGlo,"BCT_DESCRI"))
		
	else
		
		do case
		case cAliasG == "BE4"
			
			//Inicializa variaveis de auxilo
			cFase 		:= BE4->BE4_FASE		//Fase
			cOpeGui 	:= BE4->BE4_CODOPE		//Operadora
			cAnoGui 	:= BE4->BE4_ANOPAG		//Ano
			cMesGui 	:= BE4->BE4_MESPAG		//Mes
			cNumGui 	:= BE4->BE4_NUMERO		//Numero
			cDatGui		:= BE4->BE4_DATPRO		//Data da Guia
			cChaveGui	:= BE4->(BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO) //Chave
			
			If cFase $ "2"
				if !lPeg
					Help(,,'NAODISP',,"Guia em Fase de Conferencia, não será possivel Glosar Integralmente", 1, 0)
				else
					aAdd(aCrit,{cOpeGui + "." + cAnoGui + "." + cMesGui + "." + cNumGui,"Guia em Fase de Conferencia, não será possivel Glosar Integralmente"})
					aAdd(aSkip,&(cAlias)->(RecNo()))
				endif
				PLSCRIGEN(aCrit,{{"Guia","@C",50},{"Motivo","@C",50}},"Não foi possível glosar as Guias abaixo")
				return
			Endif
			
			//Valido se a Guia pode ser glosada
			aRetAux := VldGlGuia(cAliasG,cFase,cOpeGui,cAnoGui,cMesGui,cNumGui,cDatGui,cChaveGui,,lPeg)
			
			if aRetAux[1]
				//Indica que achou uma guia para ser glosada
				lFound := .T.
				
				//Libera a memoria do aArray Auxiliar
				PlsFreArr(@aRetAux)
				
				//Busca Valores da Guia
				aRetAux := RetVlGlGui(cAliasG,cChaveGui)
				
				//Alimenta variaveis de valor
				nVlrSaldo		:= aRetAux[1]
				nValSaldo		:= aRetAux[1]
				nVlrOriginal	:= aRetAux[2]
				nValOriginal	:= aRetAux[2]
				nVlrJaGlosado	:= aRetAux[3]
				nValJaGlosado	:= aRetAux[3]
				nValorPag		:= aRetAux[4]
				nValPag			:= aRetAux[4]
				
				//Libera a memoria do aArray Auxiliar
				PlsFreArr(@aRetAux)
				
				//Armazena o RecNo das guias em conferencia
				if nVlrSaldo <= 0 .And. cFase == "2"
					if Aviso("Atenção",	"Não foi encontrado saldo disponível para Glosa." + CRLF + ;
							"Deseja realizar a mudança de fase da Guia?",;
							{"Sim","Não"}) == 0
						
						return
						
					else
						//Indica que vai alterar a fase das guias em conferencia
						lMudConf := .T.
					endif
				endif
				
			else
				return
			endif
			
		case cAliasG == "BD5"
			
			//Inicializa variaveis de auxilo
			cFase 		:= BD5->BD5_FASE		//Fase
			cOpeGui 	:= BD5->BD5_CODOPE		//Operadora
			cAnoGui 	:= BD5->BD5_ANOPAG		//Ano
			cMesGui 	:= BD5->BD5_MESPAG		//Mes
			cNumGui 	:= BD5->BD5_NUMERO		//Numero
			cDatGui		:= BD5->BD5_DATPRO		//Data da Guia
			cChaveGui	:= BD5->(BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO) //Chave
			
			If cFase $ "2"
				if !lPeg
					Help(,,'NAODISP',,"Guia em Fase de Conferencia, não será possivel Glosar Integralmente", 1, 0)
				else
					aAdd(aCrit,{cOpeGui + "." + cAnoGui + "." + cMesGui + "." + cNumGui,"Guia em Fase de Conferencia, não será possivel Glosar Integralmente"})
					aAdd(aSkip,&(cAlias)->(RecNo()))
				endif
				PLSCRIGEN(aCrit,{{"Guia","@C",50},{"Motivo","@C",50}},"Não foi possível glosar as Guias abaixo")
				return
			Endif
			
			//Valido se a Guia pode ser glosada
			aRetAux := VldGlGuia(cAliasG,cFase,cOpeGui,cAnoGui,cMesGui,cNumGui,cDatGui,cChaveGui,,lPeg)
			
			if aRetAux[1]
				//Indica que achou uma guia para ser glosada
				lFound := .T.
				
				//Libera a memoria do aArray Auxiliar
				PlsFreArr(@aRetAux)
				
				//Busca Valores da Guia
				aRetAux := RetVlGlGui(cAliasG,cChaveGui)
				
				//Alimenta variaveis de valor
				nVlrSaldo		:= aRetAux[1]
				nValSaldo		:= aRetAux[1]
				nVlrOriginal	:= aRetAux[2]
				nValOriginal	:= aRetAux[2]
				nVlrJaGlosado	:= aRetAux[3]
				nValJaGlosado	:= aRetAux[3]
				nValorPag		:= aRetAux[4]
				nValPag			:= aRetAux[4]
				
				//Libera a memoria do aArray Auxiliar
				PlsFreArr(@aRetAux)
				
				//Indica que vai apenas mudar a fase da guia
				if nVlrSaldo <= 0 .And. cFase == "2"
					if Aviso("Atenção",	"Não foi encontrado saldo disponível para Glosa." + CRLF + ;
							"Deseja realizar a mudança de fase da Guia?",;
							{"Sim","Não"}) == 0
						
						return
						
					else
						//Indica que vai alterar a fase das guias em conferencia
						lMudConf := .T.
					endif
				endif
				
			else
				return
			endif
			
		endcase
		
		//Codigo e descricao da glosa
		cCodGlo := BCI->BCI_CODGLO
		cDesGlo := BCT->(Posicione("BCT",1,xFilial("BCT") + PlsIntPad() + cCodGlo,"BCT_DESCRI"))
		
	endif
	
	// Facilitador: O valor a glosa é sempre o saldo.
	__nValor := nVlrSaldo
	
	// calcula o percentual de glosa:
	If nVlrJaGlosado > 0
		nVlrPercentGlosa := Round((nVlrSaldo*100) / nValorPag,2)
	Endif
	
	
	if !lMudConf
		cTitulo := "Glosar " + IIF(lPeg,"PEG inteiro","GUIA inteira")
		
		DEFINE FONT oFont NAME "Arial" size 0,-12 BOLD
		DEFINE MSDIALOG oDlg TITLE cTitulo FROM 100,200 To 540,800 OF GetWndDefault() Pixel
		
		@ 045,005 Say oSay Prompt "Código Glosa" 		 Size 220,010 of oDlg Pixel
		@ 055,005 MsGet oCodGlo Var cCodGlo				 Size 050,010 of oDlg Pixel Picture "@!" F3 "BCTPLS" HASBUTTON Valid Eval(bAdd,1)// .AND. Eval(bAdd,3)
		@ 045,070 Say oSay Prompt "Descrição Glosa" 	 Size 220,010 of oDlg Pixel
		@ 055,070 MsGet oDesGlo Var cDesGlo				 Size 220,010 of oDlg Pixel Picture "@!" WHEN .F.
		
		@ 070,005 Say oSay Prompt "Valor da Glosa" 		 Size 50,010 of oDlg Pixel
		__nValor := nVlrSaldo
		
		@ 080,005 MsGet oValor  Var __nValor				 Size 050,010 of oDlg Pixel When .F. Picture "@E 99,999,999.99" Valid __nValor >= 0 .AND. Eval(bAddAll,3)
		
		@ 070,070 Say oSay Prompt "Valor original" 	 	 		Size 50,010 of oDlg Pixel
		@ 080,070 MsGet oVlrOriginal  Var nVlrOriginal			Size 050,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99"
		
		@ 070,130 Say oSay Prompt "Valor Já glosado" 	 		Size 50,010 of oDlg Pixel
		nVlrJaGlosado := nVlrJaGlosado
		
		@ 080,130 MsGet oVlrJaGlosado  Var nVlrJaGlosado		Size 050,010 of oDlg Pixel WHEN .F. Picture "@E 99,999,999.99" Valid .T.
		
		nVlrPercentGlosa := 100
		
		@ 105,005 Say oSay Prompt "Observação" 			 Size 220,010 of oDlg Pixel
		@ 115,005  GET oObs  VAR cObs MEMO SIZE 280,70 OF oDlg PIXEL Pixel
		
		@ 190,005 MsGet oAlert Var cAlert				 Size 280,010 of oDlg Pixel Picture "@!" WHEN .F.
		
		oTimerBrw 	:= TTimer():New( 5*900 , {|| Iif(!Empty(cAlert),(cAlert:="", oAlert:Hide(), oTimerBrw:DeActivate()),nil)} ,oDlg)
		
		If Empty(cAlert)
			oAlert:hide()
		Endif
		
		ACTIVATE MSDIALOG oDlg ON INIT (EnChoiceBar(oDlg,bOK,bCancel,.F.,{})) CENTER
		
	else
		//Se for apenas para mudar de fase apresenta tela reduzida apenas para informar glosa
		__nValor 				:= nVlrSaldo
		nVlrJaGlosado 		:= nVlrJaGlosado
		nVlrPercentGlosa	:= 100
		nVlrSaldo 				:= 0
		
		DEFINE MSDIALOG oDlg TITLE "Informe o codigo da glosa" FROM 008.2,003.3 TO 016,78 OF GetWndDefault()
		
		@ 005,005 Say oSay Prompt "Código Glosa" 		 Size 220,010 of oDlg Pixel
		@ 015,005 MsGet oCodGlo Var cCodGlo				 Size 050,010 of oDlg Pixel Picture "@!" F3 "BCTPLS" HASBUTTON Valid Eval(bGatGlo,cCodGlo)
		@ 005,070 Say oSay Prompt "Descrição Glosa" 	 Size 220,010 of oDlg Pixel
		@ 015,070 MsGet oDesGlo Var cDesGlo				 Size 220,010 of oDlg Pixel Picture "@!" WHEN .F.
		
		TButton():New(40,80, "Confirmar",,{|| nOpca := K_OK , IIf(!Empty(cCodGlo),oDlg:End(),MsgInfo("Obrigatótio informar o codigo da glosa.")) } , 040, 010 ,,,,.T.)
		TButton():New(40,140, "Cancelar",,{|| nOpca := K_Cancel , oDlg:End()} , 040, 010 ,,,,.T.) //Cancelar
		
		ACTIVATE MSDIALOG oDlg CENTERED
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fim da Rotina...                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpca == K_OK .And. !Empty(cCodGlo)
		
		//Inicializa os contadores do PEG
		nVlrOriPEG	:= 0
		nVlrGlPEG	:= 0
		nVlrSldPEG		:= 0
		nVlrPagPEG		:= 0
		
		Begin Transaction
			
			BD5->(DbSetOrder(1)) //BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_SITUAC+BD5_FASE+dtos(BD5_DATPRO)+BD5_OPERDA+BD5_CODRDA
			BE4->(DbSetOrder(1)) //BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_SITUAC+BE4_FASE
			BD6->(DbSetOrder(1)) //BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
			
			if lPeg
				do case
				case cAliasG == "BE4"
					
					if BE4->(dbSeek(xFilial(cAliasG) + cChavePeg))
						while !(BE4->(Eof())) .And.	BE4->(BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG) == ;
								xFilial(cAliasG) + cChavePeg
							
							//Inicializa variaveis de auxilo
							cFase 		:= BE4->BE4_FASE	//Fase
							cChaveGui	:= BE4->(BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO) //Chave
							
							//Verifica se deve pular a guia
							lSkip			:= aScan(aSkip,BE4->(RecNo())) > 0
							
							if !lSkip
								
								//Zera contadores de Valores da Guia
								nVlrOriginal	:= 0
								nVlrJaGlosado	:= 0
								nVlrSaldo		:= 0
								nValorPag		:= 0
								
								//Faz a gravação da glosa na BD6/BDX e totaliza os valores por guia
								PlsGloBD6(cCodGlo,cDesGlo,cChaveGui,cObs,@nVlrOriginal,@nVlrJaGlosado,@nVlrSaldo,@nValorPag,@aItensGl)
								
								//Ajusta a Guia(BE4)
								BE4->(Reclock(cAliasG,.F.))
								BE4->BE4_VLRBPR := nVlrOriginal
								BE4->BE4_VLRGLO := nVlrJaGlosado 	// Glosa 100%: o Valor da glosa e o proprio valor de pagamento.
								BE4->BE4_VLRPAG := nVlrSaldo 		// Glosa 100%: o Valor pago sera 0.
								BE4->BE4_VLRMAN := nValorPag
								BE4->BE4_CODGLO := cCodGlo
								
								//Zero a coparticipação
								BE4->BE4_VLRBPF := 0
								BE4->BE4_VLRPF  := 0
								BE4->BE4_VLRTPF := 0
								
								BE4->(MsUnlock())
								
								//Atualiza os valores do PEG
								nVlrOriPEG	+= BE4->BE4_VLRBPR
								nVlrGlPEG	+= BE4->BE4_VLRGLO
								nVlrSldPEG	+= BE4->BE4_VLRPAG
								nVlrPagPEG	+= BE4->BE4_VLRMAN
								
								//Muda a fase da guia para pronta
								if cFase == "2"
									PLSXMUDFAS(cAliasG,"3","",BCL->BCL_TIPGUI,ctod(""),.F.,"3",nil,nil,.F.,aItensGl)
								endif
								
								//Libera a memoria do Array dos itens glosados
								PlsFreArr(@aItensGl)
								
								//Itens que foram pulados ou estao faturados e nao estao em digitacao sao adicionados nos contadores
							elseif cFase == "4" .Or. (cFase $ "2/3" .And. lSkip)
								nVlrOriPEG	+= BE4->BE4_VLRBPR
								nVlrGlPEG	+= BE4->BE4_VLRGLO
								nVlrSldPEG	+= BE4->BE4_VLRPAG
								nVlrPagPEG	+= BE4->BE4_VLRMAN
							endif
							
							BE4->(DbSkip())
							
						enddo
						
						//Ajusta o PEG
						if lBCI_CODGLO
							BCI->(Reclock("BCI",.F.))
							BCI->BCI_CODGLO := cCodGlo
							BCI->BCI_VLRGLO := nVlrGlPEG
							BCI->(MsUnlock())
						endif
						
					endif
					
				case cAliasG == "BD5"
					
					if BD5->(dbSeek(xFilial(cAliasG) + cChavePeg))
						while !(BD5->(Eof())) .And.	BD5->(BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG) == ;
								xFilial(cAliasG) + cChavePeg
							
							//Inicializa variaveis de auxilo
							cFase 		:= BD5->BD5_FASE	//Fase
							cChaveGui	:= BD5->(BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO) //Chave
							
							//Verifica se deve pular a guia
							lSkip			:= aScan(aSkip,BD5->(RecNo())) > 0
							
							if !lSkip
								
								//Zera contadores de Valores da Guia
								nVlrOriginal	:= 0
								nVlrJaGlosado	:= 0
								nVlrSaldo		:= 0
								nValorPag		:= 0
								
								//Faz a gravação da glosa na BD6/BDX e totaliza os valores por guia
								PlsGloBD6(cCodGlo,cDesGlo,cChaveGui,cObs,@nVlrOriginal,@nVlrJaGlosado,@nVlrSaldo,@nValorPag,@aItensGl)
								
								//Ajusta a Guia(BD5)
								BD5->(Reclock(cAliasG,.F.))
								BD5->BD5_VLRBPR := nVlrOriginal
								BD5->BD5_VLRGLO := nVlrJaGlosado 	// Glosa 100%: o Valor da glosa e o proprio valor de pagamento.
								BD5->BD5_VLRPAG := nVlrSaldo 		// Glosa 100%: o Valor pago sera 0.
								BD5->BD5_VLRMAN := nValorPag
								BD5->BD5_CODGLO := cCodGlo
								
								//Zera coparticipação
								BD5->BD5_VLRBPF := 0
								BD5->BD5_VLRPF  := 0
								BD5->BD5_VLRTPF := 0
								
								BD5->(MsUnlock())
								
								//Atualiza os valores do PEG
								nVlrOriPEG	+= BD5->BD5_VLRBPR
								nVlrGlPEG	+= BD5->BD5_VLRGLO
								nVlrSldPEG	+= BD5->BD5_VLRPAG
								nVlrPagPEG	+= BD5->BD5_VLRMAN
								
								//Muda a fase da guia para pronta
								if cFase == "2"
									PLSXMUDFAS(cAliasG,"3","",BCL->BCL_TIPGUI,ctod(""),.F.,"3",nil,nil,.F.,aItensGl)
								endif
								
								//Libera a memoria do Array dos itens glosados
								PlsFreArr(@aItensGl)
								
								//Itens que foram pulados ou estao faturados e nao estao em digitacao sao adicionados nos contadores
							elseif cFase == "4" .Or. (cFase $ "2/3" .And. lSkip)
								nVlrOriPEG	+= BD5->BD5_VLRBPR
								nVlrGlPEG	+= BD5->BD5_VLRGLO
								nVlrSldPEG	+= BD5->BD5_VLRPAG
								nVlrPagPEG	+= BD5->BD5_VLRMAN
							endif
							
							BD5->(DbSkip())
							
						enddo
						
						//Ajusta o PEG
						if lBCI_CODGLO
							BCI->(Reclock("BCI",.F.))
							BCI->BCI_CODGLO := cCodGlo
							BCI->BCI_VLRGLO := nVlrGlPEG
							BCI->(MsUnlock())
						endif
						
					endif
					
				endcase
			else
				do case
				case cAliasG == "BE4"
					
					if BE4->(dbSeek(xFilial(cAliasG) + cChaveGui))
						//Inicializa variaveis de auxilo
						cFase 		:= BE4->BE4_FASE	//Fase
						cChaveGui	:= BE4->(BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO) //Chave
						
						//Zera contadores de Valores da Guia
						nVlrOriginal	:= 0
						nVlrJaGlosado	:= 0
						nVlrSaldo		:= 0
						nValorPag		:= 0
						
						//Faz a gravação da glosa na BD6/BDX e totaliza os valores por guia
						PlsGloBD6(cCodGlo,cDesGlo,cChaveGui,cObs,@nVlrOriginal,@nVlrJaGlosado,@nVlrSaldo,@nValorPag,@aItensGl)
						
						//Ajusta a Guia(BE4)
						BE4->(Reclock(cAliasG,.F.))
						BE4->BE4_VLRBPR := nVlrOriginal
						BE4->BE4_VLRGLO := nVlrJaGlosado 	// Glosa 100%: o Valor da glosa e o proprio valor de pagamento.
						BE4->BE4_VLRPAG := nVlrSaldo 		// Glosa 100%: o Valor pago sera 0.
						BE4->BE4_VLRMAN := nValorPag
						BE4->BE4_CODGLO := cCodGlo
						
						//Zero a coparticipação
						BE4->BE4_VLRBPF := 0
						BE4->BE4_VLRPF  := 0
						BE4->BE4_VLRTPF := 0
						
						BE4->(MsUnlock())
						
						//Atualiza os valores do PEG
						nVlrOriPEG	+= BE4->BE4_VLRBPR
						nVlrGlPEG	+= BE4->BE4_VLRGLO
						nVlrSldPEG	+= BE4->BE4_VLRPAG
						nVlrPagPEG	+= BE4->BE4_VLRMAN
						
						//Muda a fase da guia para pronta
						if cFase == "2"
							PLSXMUDFAS(cAliasG,"3","",BCL->BCL_TIPGUI,ctod(""),.F.,"3",nil,nil,.F.,aItensGl)
						endif
						
						//Libera a memoria do Array dos itens glosados
						PlsFreArr(@aItensGl)
						
					endif
					
				case cAliasG == "BD5"
					
					if BD5->(dbSeek(xFilial(cAliasG) + cChaveGui))
						//Inicializa variaveis de auxilo
						cFase 		:= BD5->BD5_FASE	//Fase
						cChaveGui	:= BD5->(BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO) //Chave
						
						//Zera contadores de Valores da Guia
						nVlrOriginal	:= 0
						nVlrJaGlosado	:= 0
						nVlrSaldo		:= 0
						nValorPag		:= 0
						
						//Faz a gravação da glosa na BD6/BDX e totaliza os valores por guia
						PlsGloBD6(cCodGlo,cDesGlo,cChaveGui,cObs,@nVlrOriginal,@nVlrJaGlosado,@nVlrSaldo,@nValorPag,@aItensGl)
						
						//Ajusta a Guia(BD5)
						BD5->(Reclock(cAliasG,.F.))
						BD5->BD5_VLRBPR := nVlrOriginal
						BD5->BD5_VLRGLO := nVlrJaGlosado 	// Glosa 100%: o Valor da glosa e o proprio valor de pagamento.
						BD5->BD5_VLRPAG := nVlrSaldo 		// Glosa 100%: o Valor pago sera 0.
						BD5->BD5_VLRMAN := nValorPag
						BD5->BD5_CODGLO := cCodGlo
						
						//Zera coparticipação
						BD5->BD5_VLRBPF := 0
						BD5->BD5_VLRPF  := 0
						BD5->BD5_VLRTPF := 0
						
						BD5->(MsUnlock())
						
						//Atualiza os valores do PEG
						nVlrOriPEG	+= BD5->BD5_VLRBPR
						nVlrGlPEG	+= BD5->BD5_VLRGLO
						nVlrSldPEG	+= BD5->BD5_VLRPAG
						nVlrPagPEG	+= BD5->BD5_VLRMAN
						
						//Muda a fase da guia para pronta
						if cFase == "2"
							PLSXMUDFAS(cAliasG,"3","",BCL->BCL_TIPGUI,ctod(""),.F.,"3",nil,nil,.F.,aItensGl)
						endif
						
						//Libera a memoria do Array dos itens glosados
						PlsFreArr(@aItensGl)
						
					endif
					
				endcase
			endif
			
		End Transaction
		
		//Verificando se houveram guias que nao foram glosadas
		if lPeg .And. Len(aCrit) > 0 .And. lFound
			PLSCRIGEN(aCrit,{{"Guia","@C",50},{"Motivo","@C",50}},"Não foi possível glosar as Guias abaixo")
		elseif lFound
			MsgInfo("Processo concluído com sucesso.") //"Processo concluído com sucesso."
		endif
		
	elseif nOpca == K_Cancel
		MsgInfo("Processo cancelado.") //"Processo concluído com sucesso."
	endIf
	
return

/*/{Protheus.doc} VldGlGuia
Valida se a guia pode ser glosada integralmente
@type function
@author victor.silva
@param cAlias    , caracter, Alias da Guia
@param cFase     , caracter, Fase da Guia
@param cOpeGui   , caracter, Codigo da operadora
@param cAnoGui   , caracter, Ano da Guia
@param cMesGui   , caracter, Mes da Guia
@param cNumGui   , caracter, Numero da Guia
@param cDatGui   , caracter, Data da Guia
@param cChaveGui , caracter, Chave da Guia
@param cChavePeg , caracter, Chave do PEG
@param lPeg      , boolean , Informa se esta validando PEG
@param aSkip     , array   , Armazena o RecNO das guias que serao puladas no contador
@since 27/09/2016
@return aRet, Array com uma posicao logica informando se a guia pode ser validada  
/*/
static function VldGlGuia(cAlias,cFase,cOpeGui,cAnoGui,cMesGui,cNumGui,cDatGui,cChaveGui,cChavePeg,lPeg,aCrit,aSkip)
local cMsg		:= ""
local cHelp	:= ""
local lRet		:= .T.

//Valida a fase da guia
if !(cFase $ "2/3")
	
	lRet	:= .F.
	
	if(cFase == '1')
		cMsg 	:= "Guia em fase de digitação"
		cHelp	:= "Opção indisponível para guias em fase de digitação"
	else
		cMsg := "Guia já faturada"
		cHelp	:= "Opção indisponível para guias faturadas"
	endif

	if !lPeg
		Help(,,'NAODISP',,cHelp, 1, 0)
	else
		aAdd(aCrit,{cOpeGui + "." + cAnoGui + "." + cMesGui + "." + cNumGui,cMsg})
		aAdd(aSkip,&(cAlias)->(RecNo()))
	endif
	
endif

//RETIRADA ESTA VALIDAÇÃO SISTEMA IRÁ VALIDAR SE AGUIA ESTÁ EM CONFERENCIA
/*BDX->(DbSetOrder(1)) //BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN+BDX_CODGLO
if (lRet .Or. lPeg) .And. BDX->(MsSeek(xFilial("BDX") + cChaveGui)) 
	while BDX->(!Eof()) .And. 	 BDX->(BDX_FILIAL + BDX_CODOPE + BDX_CODLDP + BDX_CODPEG + BDX_NUMERO) == ;
											 (xFilial(cAlias) + cChaveGui) .And. BDX->BDX_TIPREG == "1" 

     if !Empty(BDX->BDX_ACAO)
			lRet := .F.
			
			cMsg := "Guia já possui itens analisados."
			cHelp	:= "Esta Guia já possui itens analisados, não será possível glosa-la integralmente."

			if !lPeg
				Help(,,'NAODISP',,cHelp, 1, 0)
			else
				aAdd(aCrit,{cOpeGui + "." + cAnoGui + "." + cMesGui + "." + cNumGui,cMsg})
				aAdd(aSkip,&(cAlias)->(RecNo()))			
			endif

			//Sai do loop
			exit

		endif
	
		BDX->(DbSkip())
	Enddo
endIf
*/

//Verifica se possui mais de um prestador executante se for no nivel do PEG
BD7->(DbSetOrder(1)) //BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO
if lPeg .And. BD7->(MsSeek(xFilial("BD7") + cChaveGui))
	while !BD7->(Eof()) .And. BD7->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO) == ;
								  			xFilial("BD7") + cChaveGui
								  			
			if BCI->BCI_CODRDA <> BD7->BD7_CODRDA
				cMsg := "Existem Prestadores na composição dos eventos diferentes do Prestador do PEG."
				aAdd(aCrit,{cOpeGui + "." + cAnoGui + "." + cMesGui + "." + cNumGui,cMsg})
				aAdd(aSkip,&(cAlias)->(RecNo()))
				lRet	:= .F.
				exit
			endif  
			BD7->(DbSkip())
			
	enddo
endif

return {lRet}

/*/{Protheus.doc} RetVlGlGui
Retorna os valores da guia para glosa integral
@type function
@author victor.silva
@since 27/09/2016
@param cAlias    , caracter, Alias da guia
@param cChaveGui , caracter, Chave da guia
@param cFase     , caracter, Fase da guia
@return aRet, Array com os valores do evento: saldo, apresentado/contratado, glosa e pagamento  
/*/
static function RetVlGlGui(cAlias,cChaveGui,cFase)
local nVlrApr 	:= 0
local nVlrPag 	:= 0
local nVlrCon 	:= 0
local nVlrGlo 	:= 0
local nVlrMan 	:= 0
local nVlrSld 	:= 0
local nVlrOri 	:= 0
local aRet		 	:= {}
local lVlrApr		:= .F. 

if BD6->(dbSeek(xFilial("BD6") + cChaveGui))
	while !BD6->(Eof()) .And. 	BD6->(BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO) == ;
											xFilial("BD6") + cChaveGui
											
		nQtdExe := Iif(BD6->BD6_QTDPRO > 0,BD6->BD6_QTDAPR,1)
		nQtdApr	:= Iif(BD6->BD6_QTDAPR > 0,BD6->BD6_QTDAPR,nQtdExe)
		nVlrApr += BD6->BD6_VLRAPR * nQtdApr
		nVlrPag += BD6->BD6_VLRPAG
		nVlrCon += BD6->BD6_VLRBPR
		nVlrGlo += BD6->BD6_VLRGLO
		nVlrMan	+= BD6->BD6_VLRMAN
		
		//Se o valor apresentado for maior que o contratado, usa ele como referencia
		if (BD6->BD6_VLRAPR * nQtdApr) > BD6->BD6_VLRBPR
			nVlrSld += ((BD6->BD6_VLRAPR * nQtdApr) - BD6->BD6_VLRGLO)
			nVlrOri += BD6->BD6_VLRAPR * nQtdApr
			lVlrApr := .T.
		else
			nVlrSld += (BD6->BD6_VLRPAG - BD6->BD6_VLRGLO)
			nVlrOri += BD6->BD6_VLRPAG
		endif
		
	BD6->(DbSkip())
	
	enddo
endif

aRet := {nVlrSld,nVlrOri,nVlrGlo,nVlrMan,lVlrApr}

return aRet

/*/{Protheus.doc} PlsGloBD6
Inclui a glosa integral na Guia, Evento e Composicao
@type function
@author victor.silva
@since 27/09/2016
@param cCodGlo       , caracter, Codigo da Glosa
@param cDesGlo       , caracter, Descricao da Glosa
@param cChave        , caracter, Chave da Guia
@param cObs          , caracter, Observacao da Glosa
@param nVlrOriginal  , numerico, Valor Original do Evento
@param nVlrJaGlosado , numerico, Valor ja Glosado do Evento
@param nVlrSaldo     , numerico, Saldo do Evento
@param nValorPag     , numerico, Valor de Pagamento do Evento
@param aItensGl      , array   , Array com as informações do evento para realizar a mudanca de fase
/*/
static function PlsGloBD6(cCodGlo,cDesGlo,cChave,cObs,nVlrOriginal,nVlrJaGlosado,nVlrSaldo,nValorPag,aItensGl)
	LOCAL lBDX_QTDPRO 	:= BDX->(FieldPos("BDX_QTDPRO")) > 0
	LOCAL lBDX_DATPRO := BDX->(FieldPos("BDX_DATPRO")) > 0
	LOCAL lBDX_ACAO := BDX->(FieldPos("BDX_ACAO")) > 0
	LOCAL lBDX_GLACAO := BDX->(FieldPos("BDX_GLACAO")) > 0

	DEFAULT aItensGl	:= {}

	If BD6->(MsSeek(xFilial("BD6") + cChave))
		While !BD6->(Eof()) .AND. 	BD6->(BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO)== ;
				xFilial("BD6") + cChave

			If BD6->BD6_FASE $ "2,3" //Valida se o item esta PRONTA ou EM CONFERENCIA
				//Atualiza os valores do evento.
				BD6->(Reclock("BD6",.F.))
				BD6->BD6_VLRGLO := BD6->BD6_VLRMAN	// Glosa 100%: o Valor da glosa é proprio valor de pagamento.
				BD6->BD6_VLRPAG := 0	// Glosa 100%: o Valor pago será 0.
				
				//Zera a coparticipação
				BD6->BD6_VLRBPF := 0
				BD6->BD6_VLRPF  := 0
				BD6->BD6_VLRTPF := 0
				BD6->BD6_PERCOP := 0
				
				BD6->(MsUnlock())

				nVlrOriginal	+= BD6->BD6_VLRBPR
				nVlrJaGlosado	+= BD6->BD6_VLRGLO
				nVlrSaldo		+= BD6->BD6_VLRPAG
				nValorPag		+= BD6->BD6_VLRMAN

				BD7->( DbSetOrder(1) )
				If BD7->(MsSeek(xFilial("BD7") + cChave + BD6->(BD6_ORIMOV + BD6_SEQUEN)))
					While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) ==;
							xFilial("BD7") + cChave + BD6->(BD6_ORIMOV + BD6_SEQUEN)
						//Valida a fase da composicao
						If BD7->BD7_FASE $ "2,3"
							//Atualiza os valores da composicao
							BD7->(Reclock("BD7",.F.))
							BD7->BD7_VLRGLO := BD7->BD7_VLRMAN		// Glosa 100%: o Valor da glosa e o proprio valor de pagamento.
							BD7->BD7_VLRPAG := 0							// Glosa 100%: o Valor pago sera 0.
							
							//Zera copart
							BD7->BD7_VLRTPF := 0
							BD7->BD7_VLRBPF := 0
							
							BD7->(MsUnlock())
						EndIf
						BD7->(DbSkip())
					EndDo
				EndIf

				//Se o item ja foi glosado, exclui as glosas anteriores para criar a nova
				BDX->(DbSetOrder(1)) //BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN+BDX_CODGLO
				If BDX->(MsSeek(xFilial("BDX") + cChave + BD6->(BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO + BD6_SEQUEN)))
					While !BDX->(Eof()) .And.	BDX->(BDX_FILIAL + BDX_CODOPE + BDX_CODLDP + BDX_CODPEG + BDX_NUMERO + BDX_ORIMOV + BDX_CODPAD + BDX_CODPRO + BDX_SEQUEN) ==;
							xFilial("BDX") + cChave + BD6->(BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO + BD6_SEQUEN)

						BDX->(Reclock("BDX",.F.))
						BDX->(DbDelete())
						BDX->( MsUnlock() )

						BDX->(DbSkip())
					Enddo

				EndIf

				//Alimenta o array para mudanca de fase da opcao de glosar todos os eventos.
				AaDd(aItensGl,{	BD6->BD6_SEQUEN,;
					0,;
					BD6->BD6_VLRGLO,;
					"0",;
					0,;
					0,;
					Iif(lBDX_GLACAO,"1",""),;
					"2",;
					"",;
					0,;
					"1",;
					100,;
					""})


				BDX->(Reclock("BDX",.T.))

				BDX->BDX_FILIAL := xFilial("BDX")
				BDX->BDX_IMGSTA := "BR_VERMELHO"

				BDX->BDX_CODOPE := BD6->BD6_CODOPE
				BDX->BDX_CODLDP := BD6->BD6_CODLDP
				BDX->BDX_CODPEG := BD6->BD6_CODPEG
				BDX->BDX_NUMERO := BD6->BD6_NUMERO

				BDX->BDX_CODPAD := BD6->BD6_CODPAD
				BDX->BDX_CODPRO := BD6->BD6_CODPRO
				BDX->BDX_DESPRO := BD6->BD6_DESPRO
				BDX->BDX_SEQUEN := BD6->BD6_SEQUEN
				BDX->BDX_CODGLO := cCodGlo
				BDX->BDX_GLOSIS := cCodGlo
				BDX->BDX_DESGLO := cDesGlo
				BDX->BDX_INFGLO := ""
				BDX->BDX_NIVEL  := BCT->(Posicione("BCT",1,xFilial("BCT")+PlsIntPad()+cCodGlo,"BCT_NIVEL")) //If(!Empty(aBDXSeAnGl[2][nInd][1]),'1','')
				BDX->BDX_TIPREG := "1"
				BDX->BDX_TIPGLO := "2"
				BDX->BDX_ORIMOV := BD6->BD6_ORIMOV

				BDX->BDX_PERGLO := 100
				BDX->BDX_VLRGLO := BD6->BD6_VLRGLO

				BDX->BDX_RESPAL := cObs
				If BDX->(FieldPos("BDX_OBS")) > 0
					BDX->BDX_OBS := cObs
				EndIf

				BDX->BDX_VLRPAG := BD6->BD6_VLRPAG
				BDX->BDX_VLRMAN := BD6->BD6_VLRMAN
				BDX->BDX_VLRBPR := BD6->BD6_VLRBPR

				BDX->BDX_DTACAO := dDataBase

				If lBDX_ACAO
					BDX->BDX_ACAO :="1"
				EndIf

				If lBDX_GLACAO
					BDX->BDX_GLACAO :="1"
				Endif

				If lBDX_QTDPRO
					BDX->BDX_QTDPRO := BD6->BD6_QTDPRO
				EndIf
				If lBDX_DATPRO
					BDX->BDX_DATPRO := BD6->BD6_DATPRO
				EndIf

				nVlrApr := BD6->BD6_VLRAPR
				If nVlrApr == 0
					nVlrApr :=  PlsVlTxAP(1)
				EndIf

				BDX->BDX_VLRAPR := nVlrApr

				If GetNewPar("MV_PLSREGL",.F.)
					If !EMPTY(BDX->BDX_NIVEL)
						BDX->BDX_VLRAP2 := BDX->BDX_VLRGLO
						BDX->BDX_PERGL2 := BDX->BDX_VLRGLO
						BDX->BDX_VLRGL2 := BDX->BDX_VLRGLO
					EndIf
				EndIf
				BDX->(MsUnLock())

			ElseIf BD6->BD6_FASE $ "4" //Itens faturados apenas sao adicionados nos contadores
				nVlrOriginal	+= BD6->BD6_VLRBPR
				nVlrJaGlosado	+= BD6->BD6_VLRGLO
				nVlrSaldo		+= BD6->BD6_VLRPAG
				nValorPag		+= BD6->BD6_VLRMAN
			EndIf
			
			BD6->(DbSkip())
			
		EndDo
	EndIf


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSVLDB3N

Verifica e realiza gravação dos itens da BD6 que sofreram alterações na guia passada na chave.

@author Rodrigo Morgon
@since 13/01/2016
@version P12
/*/
//-------------------------------------------------------------------
function PLSVLDB3N(oBrwBD6,cChave)
	Local aAreaBD6 := BD6->(GetArea())
	Local nI := 1
	Local nLenBrwBD6 := Len(oBrwBD6:aCols)
	Local nPosCodPro := aScan(oBrwBD6:aHeader,{|x| x[2] == "BD6_CODPRO"})
	Local nPosSequen := aScan(oBrwBD6:aHeader,{|x| x[2] == "BD6_SEQUEN"})

	BD6->(DbSetOrder(1)) //BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
	For nI := 1 to nLenBrwBD6
		If 	BD6->(MsSeek(xFilial("BD6") + cChave + oBrwBD6:aCols[nI][nPosSequen])) 	.and.;	//Se posicionou na BD6 (foi encontrado o sequencial)
			(BD6->BD6_CODPRO <> oBrwBD6:aCols[nI][nPosCodPro]) 						.and.;	//E o código do procedimento for igual
			!oBrwBD6:aCols[nI][Len(oBrwBD6:aCols[nI])] 								//E o registro não estiver deletado no oBrwBD6 - última posição do aCols

			//Grava o histórico
			PLSGRVB3N({"A",BD6->BD6_CODOPE,BD6->BD6_CODLDP,BD6->BD6_CODPEG,BD6->BD6_NUMERO,BD6->BD6_ORIMOV,BD6->BD6_SEQUEN})
		EndIf
	Next

	RESTAREA(aAreaBD6)
return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA500BX6ºAutor  ³Microsiga           º Data ³  11/13/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exibe tabela complemento da BD6                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA500BX6(nOpc)
Local aAreaBD6   := BD6->(GetArea())
Local oDlgBX6
Local oBrwBX6
Local nOpca      := 0
Local aCampos    := {}
Local nPos       := 0
Local nPosSequen := 0
Local nAtBD6     := oBrwBD6:oBrowse:nAt
Local nCont
                    //Adicionar aqui campos que nao serao exibidos na MsMget
Local cCmpNaoUsa := "BX6_FILIAL/BX6_CODOPE/BX6_CODLDP/BX6_CODPEG/BX6_NUMERO/BX6_ORIMOV/BX6_SEQUEN/BX6_CODPAD/BX6_CODPRO"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega os campos que serao apresentadas na MsmGet                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
If SX3->(DbSeek("BX6"))
	While SX3->X3_ARQUIVO == "BX6" .And. !SX3->(Eof())
		If !SX3->X3_CAMPO $ cCmpNaoUsa
    		Aadd(aCampos,SX3->X3_CAMPO)
    	EndIf
    	SX3->(Dbskip())
    EndDo
EndIf

If nOpc == 2 //Visualizar
	BX6->(DbSetOrder(1))//BX6_FILIAL + BX6_CODOPE + BX6_CODLDP + BX6_CODPEG + BX6_NUMERO + BX6_ORIMOV + BX6_SEQUEN + BX6_CODPAD + BX6_CODPRO
	If! BX6->(DbSeek(xFilial("BX6")+cChaveBX6+M->BD6_SEQUEN))
		MsgInfo(STR0326)//"Não foram encontradas informações complementares para este registro."
		Return
	EndIf
Else
	cSequenBD6 := M->BD6_SEQUEN
	nPosSequen := Ascan(aHeaderBX6,{|x|x[2] == "BX6_SEQUEN"})

	RegToMemory("BX6",.T.)
	If (nPosBX6 := aScan(aColsBX6,{|x|x[nPosSequen] == cSequenBD6})) > 0
		For nCont := 1 to len(aHeaderBX6)
			&("M->"+aHeaderBX6[nCont][2]) := aColsBX6[nPosBX6][nCont]
		Next
	EndIf

	M->BX6_CODPAD := M->BD6_CODPAD
	M->BX6_CODPRO := M->BD6_CODPRO
EndIf

DEFINE MSDIALOG oDlgBX6 TITLE STR0325 FROM 8.2,10.3 To 36,100.3 OF GetWndDefault() //"Complemento Evento"
oDlgBX6:lEscClose := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Browse dos Procedimentos                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrwBX6 := MSMGet():New("BX6",,nOpc,,,,aCampos,{32,1,197,355},/*aCampos*/,,,,,oDlgBX6,,,.T.,,,.T.)

ACTIVATE DIALOG oDlgBX6 CENTERED ON INIT ( EnchoiceBar(oDlgBX6, {|| nOpca:=1,oDlgBX6:End()},{|| nOpca:= 0,oDlgBX6:End()} ))

If nOpca == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza aCols com as informacoes digitadas                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc <> 2
		If nPosBX6 > 0
			For nCont := 1 to len(aHeaderBX6)
				If aHeaderBX6[nCont][2] == "BX6_SEQUEN"
					aColsBX6[nPosBX6][nCont] := cSequenBD6
				Else
					aColsBX6[nPosBX6][nCont] := &("M->"+aHeaderBX6[nCont][2])
				EndIf
			Next
		Else
			Aadd(aColsBX6,{})
			For nCont := 1 to len(aHeaderBX6)
				If aHeaderBX6[nCont][2] == "BX6_SEQUEN"
					aAdd(aColsBX6[len(aColsBX6)],cSequenBD6)
				Else
					aAdd(aColsBX6[len(aColsBX6)],&("M->"+aHeaderBX6[nCont][2]))
				EndIf
			Next
			aAdd(aColsBX6[len(aColsBX6)],.F.)//Adiciona o Delete
		EndIf
	EndIf
EndIf

RestArea(aAreaBD6)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PL500EVGEN   ºAutor  ³Microsiga        º Data ³  17/09/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se o evento e um OPME para digitacao de dados de  º±±
±±º          ³ intercambio                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PL500EVGEN()
Local lRet := .F.
Local aArea := BR8->(GetArea())

//Verifica se e um OPME definido na BR8
BR8->(DbSetOrder(1))//BR8_FILIAL + BR8_CODPAD + BR8_CODPSA + BR8_ANASIN
If BR8->(DbSeek(xFilial("BR8")+M->BD6_CODPAD+M->BD6_CODPRO)) .And. BR8->BR8_TPPROC == '5'
	lRet := .T.
EndIf

//Verifica se e um OPME generico
If !lRet .And. P090PTUGEN('2')
	lRet := .T.
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PLCANCPEG

Cancela todas as guias da PEG

@author Thiago Guilherme
@since 07/2016
@version P12
/*/
//-------------------------------------------------------------------
Function PLCANCPEG()

LOCAL cFiltro  := ""
LOCAL cCodOpe  := BCI->BCI_CODOPE
LOCAL cCodLDP  := BCI->BCI_CODLDP
LOCAL cCodPEG  := BCI->BCI_CODPEG
LOCAL cCodRDA  := BCI->BCI_CODRDA
LOCAL lAltStat := .T.
LOCAL cSql		 := ""
LOCAL cAlias   := IIF(BCI->BCI_TIPGUI $ "03,05", "BE4", IIF (BCI->BCI_TIPGUI $ "07,08,09", "B4A", "BD5"))
Local aAliasIt := {"BD6", "BD7"}
Local cAliasBD := RetSqlName(cAlias)
Local cDados	 := ""
Local aDadCan	 := {}
Local cDadNum	 := ""
Local cDadOri	 := ""
Local nI		 := 1

If PLVLDBLQCO(dDataBase, {"PLS003"}, .T.) //se a data do sistema esta no periodo bloqueado pela contabilidade, não pode executar a ação

	If BCI->BCI_STTISS == "4"
	
		MsgAlert(STR0329,STR0290) //"Este PEG já foi cancelado." # "Atenção"
	
	ElseIf BCI->BCI_STTISS == "3" 
	
		MsgAlert(STR0337,STR0290) //"Não é permitido cancelar PEGs que foram liberados para pagamento." # "Atenção" 
	
	ElseIf BCI->BCI_FASE == "4"
	
		Help("",1,"PLSA500FAT")
		
	Else
		
		cSql := " SELECT " + cAliasBD + ".R_E_C_N_O_ RECNO, "
		If cAlias $ "BD5"
			cSql += cAlias + "_FILIAL FILIAL, " + cAlias + "_OPEMOV OPEMOV, " + cAlias + "_CODLDP CODLDP, " + cAlias + "_CODPEG CODPEG, " + cAlias + "_NUMERO NUMERO, " + cAlias + "_ORIMOV ORIMOV, "
			cSql += cAlias + "_ANOAUT ANOAUT, " + cAlias + "_MESAUT MESAUT, " + cAlias + "_NUMAUT NUMAUT "
		ElseIf cAlias $ "BE4" 
			cSql += cAlias + "_FILIAL FILIAL, " + cAlias + "_CODOPE OPEMOV, " + cAlias + "_CODLDP CODLDP, " + cAlias + "_CODPEG CODPEG, " + cAlias + "_NUMERO NUMERO, " + cAlias + "_ORIMOV ORIMOV, "
			cSql += cAlias + "_ANOINT ANOAUT, " + cAlias + "_MESINT MESAUT, " + cAlias + "_NUMINT NUMAUT "
		Else
			cSql += cAlias + "_FILIAL FILIAL, " + cAlias + "_OPEMOV OPEMOV, " + cAlias + "_ANOAUT CODLDP, " + cAlias + "_MESAUT CODPEG, " + cAlias + "_NUMAUT NUMERO, " + cAlias + "_ORIMOV ORIMOV, "
			cSql += " '' ANOAUT, '' MESAUT, '' NUMAUT "
		EndIf	
		
		cSql += " FROM " + cAliasBD
		cSql += " WHERE "
		cSql += cAlias + "_FILIAL = '" + xFilial(cAlias)  + "' AND "
		cSql += cAlias + "_CODOPE = '" + alltrim(cCodOpe) + "' AND "
		cSql += cAlias + "_CODLDP = '" + alltrim(cCodLDP) + "' AND "
		cSql += cAlias + "_CODPEG = '" + alltrim(cCodPEG) + "' AND "
		cSql += cAlias + "_CODRDA = '" + alltrim(cCodRda) + "'"
		
		cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbCanc",.F.,.T.)
		
		If !(TrbCanc->(EOF()))
	
			If MsgYesNo(STR0330) //"Tem certeza que deseja cancelar o PEG? O processo não poderá ser desfeito." //13-07
				
				Begin Transaction
					//Progress Bar ADVPL -> 3 etapas
					ProcRegua(5)			
	
					While !(TrbCanc->(EOF()))
						cDados +=  STR(TrbCanc->RECNO) + ','	
						aAdd(aDadCan, {TrbCanc->FILIAL, TrbCanc->OPEMOV, TrbCanc->CODLDP, TrbCanc->CODPEG, TrbCanc->NUMERO, TrbCanc->ORIMOV, TrbCanc->ANOAUT, TrbCanc->MESAUT, TrbCanc->NUMAUT } )
						cDadNum += "'" + TrbCanc->NUMERO + "'" + ',' 
						cDadOri += Iif (TrbCanc->ORIMOV $ cDadOri, '', "'" + TrbCanc->ORIMOV + "'" + ',' )
						TrbCanc->(DbSkip())
					EndDo
					cDados := LEFT(cDados, LEN(cDados)-1)
					cDadNum := Iif (RIGHT(cDadNum, 1) $ ",", LEFT(cDadNum, LEN(cDadNum)-1), "")
					cDadOri := Iif (RIGHT(cDadOri, 1) $ ",", LEFT(cDadOri, LEN(cDadOri)-1), "")
					TrbCanc->(dbCloseArea())
												
					IncProc()  //1º Incremento
				

					//Atualizo o cabeçalho
					cSql := " UPDATE " + cAliasBD + " SET "
					cSql += cAlias+"_SITUAC = '2' WHERE "  //2 -cancelado
					cSql += cAliasBD + ".R_E_C_N_O_ IN ( " + cDados + ")
					cSql := MsParse( cSql,alltrim( TcGetDB() ) )
					TCSqlExec(cSql)
	
					IncProc()  //2º Incremento	
							
					//Atualizo BD6/BD7 relacionadas
					For nI := 1 To Len(aAliasIt)
						cSql := " UPDATE " + RetSqlName(aAliasIt[nI]) + " SET "
						cSql += aAliasIt[nI]+"_SITUAC = '2' WHERE "  //2 -cancelado
						cSql += aAliasIt[nI]+"_FILIAL = '" + xFilial(aAliasIt[nI]) + "' AND " + aAliasIt[nI]+"_CODOPE = '" + cCodOpe + "' AND " + aAliasIt[nI]+"_CODLDP = '" + cCodLDP + "' AND "
						cSql += aAliasIt[nI]+"_CODPEG = '" + cCodPeg + "' AND " + aAliasIt[nI]+"_NUMERO IN (" + cDadNum + ") AND " + aAliasIt[nI]+"_ORIMOV IN (" + cDadori + ")"
						cSql := MsParse( cSql,alltrim( TcGetDB() ) )
						TCSqlExec(cSql)
					Next	
													
					IncProc()  //3º Incremento

					//Atualizo a B53 - Auditoria, caso tenha guias que passaram pela auditoria.
					If cAlias <> "B4A"
						cSql := " UPDATE " + RetSqlName("B53") + " SET "
						cSql += " B53_STATUS = '6'  WHERE "  //6 -cancelado
						cSql += " B53_FILIAL = '" + xFilial("B53") + "' AND B53_CODOPE = '" + cCodOpe + "' AND B53_CODLDP = '" + cCodLDP + "' "
						cSql += " AND B53_CODPEG = '" + cCodPeg + "' AND B53_NUMERO IN (" + cDadNum + ") AND B53_ORIMOV IN (" + cDadori + ")"
						cSql += " AND B53_CODRDA = '" + cCodRDA + "'"                                                                           
						cSql := MsParse( cSql,alltrim( TcGetDB() ) )
						TCSqlExec(cSql)
					EndIf
	
					IncProc()  //4º Incremento
						
					//Chamo função para verificar se entre essas guias tem anexos e se algum anexo passou em auditoria.
					PlCanAdAnM(aDadCan, BCI->BCI_TIPGUI)	
												
					IncProc()  //5º Incremento
					
					//Gravo na BCI a situação de Cancelado e atualizo o BCI_STTISS
					BCI->(RecLock("BCI", .F.))
						BCI->BCI_SITUAC := '2'
						BCI->BCI_STTISS := '4'
					BCI->(Msunlock())
				
					MsgInfo(STR0331) //"Cancelamento concluído!"
				
				End Transaction
							
			EndIf
	
		Else
			MsgAlert(STR0332, STR0290) //"Esta PEG não possui guias." # "Atenção"
			TrbCanc->(dbCloseArea())
			Return
		EndIf		
		
	EndIf
	
If Select("TrbCanc") > 0
	TrbCanc->(DbCloseArea())
EndIf
	
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA500AGA

Analisa se tem glosas que foram analisadas anteriormente

@author Fábio Siqueira dos Santos
@since 07/2016
@version P12
/*/
//-------------------------------------------------------------------
Static Function PLSA500AGA(cCodOpe,cCodLDP,cCodPeg,cNumero,lGloMan)
Local cQuery	:= ""
Local aRet		:= {}

Default lGloMan := .F.

cQuery := "SELECT BDX_FILIAL, BDX_IMGSTA, BDX_CODOPE, BDX_CODLDP, BDX_CODPEG, BDX_NUMERO, BDX_CODPAD, BDX_ORIMOV, BDX_CODPRO, "
cQuery += "BDX_DESPRO, BDX_DESGLO, BDX_ACAO, BDX_PERGLO, BDX_VLRGLO, BDX_SEQUEN, R_E_C_N_O_, BDX_CODGLO, BDX_REGREC, BDX_TIPGLO FROM "+RetSQLName("BDX")+" WHERE "
cQuery += "BDX_FILIAL = '"+xFilial("BDX")+"' AND "
cQuery += "BDX_CODOPE = '"+cCodOpe+"' AND "
cQuery += "BDX_CODLDP = '"+cCodLDP+"' AND "
cQuery += "BDX_CODPEG = '"+cCodPeg+"' AND "
cQuery += "BDX_NUMERO = '"+cNumero+"' AND "
If GetNewPar("MV_PLSCGMA",.F.)
	cQuery += "BDX_TIPGLO IN ('1','2') AND "
Else
	cQuery += "BDX_TIPGLO = '1' AND "
Endif
cQuery += "BDX_REGREC <> 'S' AND "
cQuery += "BDX_ACAO <> '' AND "
cQuery += "D_E_L_E_T_ = '*' "
cQuery += "ORDER BY BDX_CODPRO, R_E_C_N_O_ DESC "

PLSQUERY(cQuery,"PLSA500AGA")

If !PLSA500AGA->(Eof())
	If MsgYesNo("Existem análises realizadas nessa guia anteriormente, deseja avaliá-las?")
		PLSA500MTA()
	EndIf
EndIf

Return //aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA500MTA

Monta a tela com os dados retornados da query

@author Fábio Siqueira dos Santos
@since 07/2016
@version P12
/*/
//-------------------------------------------------------------------
Function PLSA500MTA()
Local oDlg
Local oChk
Local oListEve
Local oListCrit
Local cCadastro		:= "Análise de Glosa"
Local aDadProc		:= {}
Local aDadC			:= {}
Local aSize			:= {}
Local aEven 		:= {}
Local aCrit 		:= {}
Local aRet			:= {}
Local aAux			:= {}
Local nLinhaIni		:= 0
Local nColunaIni	:= 0
Local lCheck		:= .F.
Local nOpca			:= 0
Local nCont			:= 0
Local nIte			:= 0
Local nPos			:= 0
Local nReg			:= 0
Local cChaveIte		:= ""
Local cCodPro		:= ""
Local aMarca	:= {}
Local nMarca	:= 0
Local aSel := {}

PLSA500AGA->(DbGoTop())
BD6->(DbSetOrder(1))//BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO

While !PLSA500AGA->(Eof())

	aadd(aMarca, PLSA500AGA->R_E_C_N_O_)
	If PLSA500AGA->BDX_CODPRO <> cCodPro .AND. EmpTy(PLSA500AGA->BDX_REGREC)
		cCodPro := PLSA500AGA->BDX_CODPRO
		//verifico se o procedimento glosado não foi excluído
		If BD6->(DbSeek(xFilial("BD6")+PLSA500AGA->BDX_CODOPE+PLSA500AGA->BDX_CODLDP+PLSA500AGA->BDX_CODPEG+PLSA500AGA->BDX_NUMERO+PLSA500AGA->BDX_ORIMOV+PLSA500AGA->BDX_SEQUEN+PLSA500AGA->BDX_CODPAD+PLSA500AGA->BDX_CODPRO))
			aadd(aDadProc, {PLSA500AGA->BDX_SEQUEN,;
							PLSA500AGA->BDX_CODPRO,;
							PLSA500AGA->BDX_DESPRO,;
							PLSA500AGA->BDX_VLRGLO,;
							PLSA500AGA->BDX_PERGLO,;
							PLSA500AGA->BDX_CODOPE,;
							PLSA500AGA->BDX_CODLDP,;
							PLSA500AGA->BDX_CODPEG,;
							PLSA500AGA->BDX_NUMERO,;
							PLSA500AGA->BDX_ORIMOV,;
							PLSA500AGA->BDX_CODPAD,;
							PLSA500AGA->BDX_IMGSTA,;
							PLSA500AGA->BDX_ACAO,;
							PLSA500AGA->BDX_CODGLO,;
							.F.})
		EndIf
	EndIf
	PLSA500AGA->(DbSkip())
End

//Em algumas situações o aDadProc não estava sendo atualizado gerando error.log na montagem do dialogo
If Len(aDadProc) == 0
   MsgStop("Não existem criticas a serem analisadas.") 
   Return
Endif   

aSize := MsAdvSize()

nLinhaIni := aSize[1]  + 005  //005
nColunaIni := aSize[2]  + 005 //035

DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],0 TO aSize[6],aSize[5] of oMainWnd PIXEL

@ nColunaIni, nLinhaIni SAY "Eventos" SIZE 100,010 PIXEL OF oDlg

oListEve := TCBROWSE():New(nColunaIni + 010,nLinhaIni, aSize[5] * 0.49, aSize[3]*0.16, ,	{}, {}, oDlg,,,,, {||},, ,,,,,.F.,,.T.,,.F.,,, )

ADD COLUMN To oListEve BitMap Data { || LoadBitMap( GetResources(), Iif(!aDadProc[oListEve:nAt,Len(aDadProc[oListEve:nAt])] ,EVal({|| lCheck := .F.,"LBNO"}),"LBOK" ) )} Title "" WIDTH 015 ALIGN CENTERED NOHILITE
oListEve:AddColumn(TcColumn():New('Item',{ || aDadProc[oListEve:nAt, 1] },"@C",nil,nil,nil,025,.F.,.F.,nil,nil,nil,.F.,nil))
oListEve:AddColumn(TcColumn():New('Código Evento',{ || aDadProc[oListEve:nAt, 2] },"@C",nil,nil,nil,050,.F.,.F.,nil,nil,nil,.F.,nil))
oListEve:AddColumn(TcColumn():New('Descrição',{ || aDadProc[oListEve:nAt, 3] },"@C",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))
oListEve:AddColumn(TcColumn():New('Valor Glosa'  ,{ || Transform(aDadProc[oListEve:nAt, 4], "@R 999,999,999.99") },"@C",nil,nil,nil,050,.F.,.F.,nil,nil,nil,.F.,nil))
oListEve:AddColumn(TcColumn():New('%',{ || Transform(aDadProc[oListEve:nAt, 5], "@R 999.99") },"@C",nil,nil,nil,035,.F.,.F.,nil,nil,nil,.F.,nil))

oListEve:SetArray(aDadProc)

oListEve:BLDBLCLICK := { || MarcaLinha(oListEve:nAt,aDadProc,lCheck) ,  oListEve:Refresh(), aadd(aSel, aDadProc[oListEve:nAt])}

@ ((aSize[3]*0.16)+050),10 CHECKBOX oChk VAR lCheck PROMPT "Marca e Desmarca todos" OF oDlg SIZE 100,8 //"Marca e Desmarca todos"
oChk:bChange := {|| MarcaLinha('',aDadProc,lCheck), oListEve:Refresh(), aadd(aSel, aDadProc[oListEve:nAt])}

@ nColunaIni + 160, nLinhaIni SAY "Críticas" SIZE 100,010 PIXEL OF oDlg

oListCrit := TCBROWSE():New(nColunaIni + 175,nLinhaIni,aSize[5]*0.49 ,aSize[3]*0.16 ,,;
	{},{}, oDlg,,,,, {||},, ,,,,,.F.,,.T.,,.F.,,, )

oListCrit:AddColumn(TcColumn():New('Item'      ,{ || aDadC[oListCrit:nAt, 1] },"@C",nil,nil,nil,025,.F.,.F.,nil,nil,nil,.F.,nil))
oListCrit:AddColumn(TcColumn():New('Cód. Glosa',{ || aDadC[oListCrit:nAt, 2] },"@C",nil,nil,nil,050,.F.,.F.,nil,nil,nil,.F.,nil))
oListCrit:AddColumn(TcColumn():New('Descrição' ,{ || aDadC[oListCrit:nAt, 3] },"@C",nil,nil,nil,300,.F.,.F.,nil,nil,nil,.F.,nil))
oListCrit:AddColumn(TcColumn():New('Ação'      ,{ || aDadC[oListCrit:nAt, 4] },"@C",nil,nil,nil,050,.F.,.F.,nil,nil,nil,.F.,nil))

oListEve:bChange := {|| oListCrit:SetArray(aDadC:=PLSA500CRI(;
	aDadProc[oListEve:nAt, 6], aDadProc[oListEve:nAt,  7], aDadProc[oListEve:nAt,  8],;
	aDadProc[oListEve:nAt, 9], aDadProc[oListEve:nAt, 10], aDadProc[oListEve:nAt, 11],;
	aDadProc[oListEve:nAt, 1], aDadProc[oListEve:nAt,  2], aDadC,GetNewPar("MV_PLSCGMA",.F.))), oListCrit:Refresh()}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg ,{|| nOpca := 1, If(PLSA500SEL(aDadProc),oDlg:End(),nOpca := 2)}, {||nOpca:=0, oDlg:End()}) Centered

If  nOpca == 1
	
	//Deleta as críticas atuais geradas na mudança de fase, serão recuperadas as críticas anteriores
	BDX->(DbSetOrder(1))
	For nReg := 1 To Len(aSel)
		if BDX->(MsSeek(xFilial("BDX") + aSel[nReg][6] + aSel[nReg][7] + aSel[nReg][8] + aSel[nReg][9] + aSel[nReg][10] + aSel[nReg][11] + aSel[nReg][2] + aSel[nReg][1]))
			while BDX->(!EoF()) .and. Empty(BDX->BDX_ACAO) .and. (BDX->BDX_CODGLO == aSel[nReg][14]) 
				BDX->(RecLock("BDX", .F.))
				BDX->BDX_REGREC := "S"
				BDX->(Dbdelete())
				BDX->(MsUnLock())
				BDX->(DbSkip())
			EndDo		
		endif
	Next
	
	//Recupera (através de recall) as críticas que foram selecionadas para recuperação
	For nCont := 1 To Len(aDadProc)
		If aDadProc[nCont,Len(aDadProc[nCont])]
			aDadC := PLSA500CRI(aDadProc[nCont,6],aDadProc[nCont,7],aDadProc[nCont,8],aDadProc[nCont,9],aDadProc[nCont,10],aDadProc[nCont,11],aDadProc[nCont,1],aDadProc[nCont,2],aDadC,GetNewPar("MV_PLSCGMA",.F.))

			For nReg := 1 To Len(aDadc)
				BDX->(DbGoTo(aDadc[nReg,36]))
				If BDX->(Deleted())           	//se o registro está deletado
					BDX->(RecLock("BDX",.F.))
					BDX->(DbRecall())			//restaura os registro removidos
					BDX->BDX_REGREC := ""
					BDX->(MsUnLock())
				EndIf
			Next nReg
		EndIf
	Next nCont
Endif

Return //aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA500CRI

Carrega as críticas de acordo com o evento selecionado.

@author Fábio Siqueira dos Santos
@since 07/2016
@version P12
/*/
//-------------------------------------------------------------------
function PLSA500CRI(cCodOpe, cCodLDP, cCodPeg, cNumero, cOrimov, cCodPad, cSequen, cCodPro, aDadC, lGloMan, lRecuGlo)
local aArea		:= BD6->(getArea())
local cQuery	:= ""
local cCodGlo	:= ""
local cTipoBD	:= alltrim( upper( tcGetDB() ) )

default lGloMan  := .F.
default lRecuGlo := .F.
default cCodPad  := ""
default cCodPro  := ""
default cSequen  := ""
 
aDadC := {}

cQuery := " SELECT BDX_CODOPE, BDX_CODLDP, BDX_CODPEG, BDX_NUMERO, BDX_ORIMOV, BDX_CODPAD, BDX_CODPRO, BDX_SEQUEN, BDX_CODGLO, "
cQuery += "        BDX_DESGLO, BDX_ACAO, BDX_NIVEL, BDX_CRIANA, BDX_INFGLO, BDX_TIPREG, BDX_TIPGLO, BDX_CODTPA, BDX_VLRAP2, "
cQuery += "        BDX_VLRBP2, BDX_VLRGL2, BDX_VLRMA2, BDX_VLRPA2, BDX_QTDINF, BDX_VLRINF, BDX_GLACAO, BDX_VLGREA, BDX_PERGL2, "
cQuery += "        BDX_QTDPRO, BDX_QTDGLO, BDX_QTDREC, BDX_VLRREC, BDX_DATPRO, BDX_REGREC, BDX_IMGSTA, BDX.R_E_C_N_O_ RECNO, "

if cTipoBD == "MYSQL" .or. cTipoBD == "MSSQL"
	
	cQuery += " ISNULL(CONVERT(VARCHAR(2047), CONVERT(VARBINARY(2047), BDX_OBS)),'') AS OBS "
	
elseIf cTipoBD == "ORACLE"
	
	cQuery += " NVL( UTL_RAW.CAST_TO_VARCHAR2( BDX_OBS ),' ' ) AS OBS "
	
else
	
	cQuery += " ' ' AS OBS "
	
endIf

if !empty( cCodPad + cSequen + cCodPro )
	cQuery += "FROM " + retSQLName("BDX") + " BDX WHERE "
else
	cQuery += "FROM " + retSQLName("BDX") + " BDX, " + retSqlName("BD6") + " BD6 WHERE "
endIf

cQuery += " BDX_FILIAL = '" + xFilial("BDX") + "' AND "
cQuery += " BDX_CODOPE = '" + cCodOpe + "' AND "
cQuery += " BDX_CODLDP = '" + cCodLDP + "' AND "
cQuery += " BDX_CODPEG = '" + cCodPeg + "' AND "

if !empty(cNumero)
	cQuery += " BDX_NUMERO = '" + cNumero + "' AND "
endIf	

if !empty(cOrimov)
	cQuery += " BDX_ORIMOV = '" + cOrimov + "' AND "
endIf

if !empty(cCodPad + cSequen + cCodPro)
	
	cQuery += " BDX_CODPAD = '" + cCodPad + "' AND "
	cQuery += " BDX_CODPRO = '" + cCodPro + "' AND "
	cQuery += " BDX_SEQUEN = '" + cSequen + "' AND "
	
//Se ele não informou, daí temos que ver se algum da guia está na condição, pra não puxar coisa errada	
else
	
	cQuery += " BD6_FILIAL = '" + xFilial("BD6") + "' AND "
	
	if empty(cNumero)
		cQuery += " BDX_NUMERO = BD6_NUMERO AND "
	endIf
	
	if empty(cOrimov)	
		cQuery += " BDX_ORIMOV = BD6_ORIMOV AND "
	endIf	
	
	cQuery += " BDX_CODPAD = BD6_CODPAD AND "
	cQuery += " BDX_CODPRO = BD6_CODPRO AND "
	cQuery += " BDX_SEQUEN = BD6_SEQUEN AND "	
	
	cQuery += " BD6.D_E_L_E_T_ <> '*' AND "
	
endIf

if lRecuGlo .and. lGloMan
	
	cQuery += " BDX_TIPGLO = '2' AND " //Somente recuperação de glosa manual, que ocorre na mudança de fase após recuperação das glosas automáticas
	
elseIf lGloMan

	cQuery += " BDX_TIPGLO IN ('1','2') AND "
	
else

	cQuery += " BDX_TIPGLO = '1' AND "
	
endIf

cQuery += " BDX_ACAO <> '' AND BDX_TIPREG <> '3' AND " //Não recupera críticas de alerta
cQuery += " BDX.D_E_L_E_T_ = '*' "

cQuery += " ORDER BY BDX.R_E_C_N_O_ DESC "

PLSQUERY(cQuery,"PLSA500CRI")

PLSA500CRI->(DbGoTop())

cCodGlo	:= PLSA500CRI->BDX_CODGLO

restArea(aArea)

while !PLSA500CRI->(Eof())

	aadd(aDadC, {PLSA500CRI->BDX_SEQUEN, PLSA500CRI->BDX_CODGLO, PLSA500CRI->BDX_DESGLO,;
		 		iIf(PLSA500CRI->BDX_ACAO == "1","Glosar",iIf(PLSA500CRI->BDX_ACAO == "2","Reconsiderar","Manter")),;
		 		PLSA500CRI->BDX_CODOPE, PLSA500CRI->BDX_CODLDP, PLSA500CRI->BDX_CODPEG, PLSA500CRI->BDX_NUMERO, PLSA500CRI->BDX_ORIMOV,;
		 		PLSA500CRI->BDX_CODPAD, PLSA500CRI->BDX_CODPRO, PLSA500CRI->BDX_SEQUEN, PLSA500CRI->BDX_NIVEL, PLSA500CRI->BDX_CRIANA,;
		 		PLSA500CRI->BDX_INFGLO, PLSA500CRI->BDX_TIPREG, PLSA500CRI->BDX_TIPGLO, PLSA500CRI->BDX_CODTPA, PLSA500CRI->BDX_VLRAP2,;
				PLSA500CRI->BDX_VLRBP2, PLSA500CRI->BDX_VLRGL2, PLSA500CRI->BDX_VLRMA2, PLSA500CRI->BDX_VLRPA2, PLSA500CRI->BDX_QTDINF,;
				PLSA500CRI->BDX_VLRINF, PLSA500CRI->BDX_GLACAO, PLSA500CRI->BDX_VLGREA, PLSA500CRI->BDX_PERGL2, PLSA500CRI->BDX_QTDPRO,;
		 		PLSA500CRI->BDX_QTDGLO, PLSA500CRI->BDX_QTDREC, PLSA500CRI->BDX_VLRREC, PLSA500CRI->BDX_DATPRO, PLSA500CRI->OBS,;
		 		PLSA500CRI->BDX_IMGSTA, PLSA500CRI->RECNO, PLSA500CRI->BDX_ACAO})
		 
		cCodGlo := PLSA500CRI->BDX_CODGLO
		
PLSA500CRI->(dbSkip())
endDo

return aDadC

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA500SEL

Checa se alguma linha foi selecionada.

@author Fábio Siqueira dos Santos
@since 07/2016
@version P12
/*/
//-------------------------------------------------------------------
Static Function PLSA500SEL(aArray)
Local nFor			:= 0
Local lSelecionado	:= .F.

For nFor := 1 To Len(aArray)

	If aArray[nFor, Len(aArray[nFor])] //Campo que verifica se foi marcado
		lSelecionado := .T.
		Exit
	EndIf

Next nFor

If !lSelecionado
	MsgAlert('É necessário selecionar pelo menos um procedimento.')
EndIf

Return(lSelecionado)



//-------------------------------------------------------------------
/*/{Protheus.doc} PLSVRDRPY

Verifica se algum procedimento da PEG/Guia selecionada tem redução de custo aplicada e alerta o usuário, quando revalorar o pagamento
cTipoAt: "1" - Apenas verifica se existe redução de custo / "2" - Realiza atualização no campo BD7_REDCUS
@author Renan Martins
@since 09/2016
@version P12
/*/
//-------------------------------------------------------------------
Function PLSVRDRPY(cChave, cTipoAt, lMFPeg)
Local aArea7 		:= BD7->(GetArea())
Local nFor			:= 0
Local lRet			:= .F.
Local cChavPes	:= ""
Default cChave	:= ""
Default lMFPeg	:= .F.

If (lMFPeg)
	cChave 	:= LEFT(cChave,16)
	cChavPes	:= 'BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG)'
Else
	cChavPes	:= 'BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)'
Endif

BD7->(dbSetOrder(1))  

IF (BD7->(DbSeek(xFilial("BD7") + cChave)))

	If (cTipoAt == "1")	
		While (!BD7->(EOF()) .AND. &(cChavpes) == xFilial("BD7")+cChave )
			IF (BD7->BD7_REDCUS == "1")
				lRet := .T.  //Se encontrou algum, pode sair do laço	
				Exit
			ENDIF  
			BD7->(DbSkip())
		EndDo
		
	Else
		While (!BD7->(EOF()) .AND. &(cChavpes) == xFilial("BD7")+cChave )
			BD7->(RecLock("BD7", .F.))
			BD7->BD7_REDCUS := ""
			BD7->(MsUnlock())
			BD7->(DbSkip())
		EndDo	
	ENDIF	
ENDIF	
BD7->(RestArea(aArea7))

Return(lRet)

/*/{Protheus.doc} PLSVLEBSBD5
Função para replicar o código do beneficiário da BD5 para a BD6. Função semelhante à que ajusta o código da especialidade em caso de troca.
@type function
@author Oscar Zanin
@since 21/12/2016
@version 12
/*/
//TODO
Function PLSVLEBSBD5()
	LOCAL aRetFun
	LOCAL lRet := .T.
	LOCAL nX
	Local nCodRDABD7 := ""
	Local nCoIntBD6	:= 0
	Local nCoempBD6	:= 0
	Local nMatricBD6	:= 0
	Local ntipRegBD6	:= 0
	Local nDigitoBD6	:= 0
	Local nCoIntBD7	:= 0
	Local nCoempBD7	:= 0
	Local nMatricBD7	:= 0
	Local ntipRegBD7	:= 0
	Local nDigitoBD7	:= 0
	Local aArea		:= BD6->(getArea())
	
	//Não esquecer as descrições
	
//-------------------------------------------------
// ajustando a matricula, no caso do usuário trocar a matrícula
//-------------------------------------------------
	If Type("oBrwBD6") <> "U" .And. Type("oBrwBD7") <> "U" .And. lRet

//Nas guias que tem os objetos da BD6 e BD7, o problema não ocorre. Caso ocorra algum dia, só descomentar esse bloco.
/*		nCoIntBD6 	:= Ascan(oBrwBD6:aHeader,{|X| AllTrim(X[2]) == "BD6_OPEUSR"})
		nCoIntBD7	:= Ascan(oBrwBD7:aHeader,{|X| AllTrim(X[2]) == "BD7_OPEUSR"})
		nCoempBD6 	:= Ascan(oBrwBD6:aHeader,{|X| AllTrim(X[2]) == "BD6_CODEMP"})
		nCoempBD7	:= Ascan(oBrwBD7:aHeader,{|X| AllTrim(X[2]) == "BD7_CODEMP"})
		nMatricBD6	:= Ascan(oBrwBD6:aHeader,{|X| AllTrim(X[2]) == "BD6_MATRIC"})
		nMatricBD7	:= Ascan(oBrwBD7:aHeader,{|X| AllTrim(X[2]) == "BD7_MATRIC"})				
		ntipRegBD6	:= Ascan(oBrwBD6:aHeader,{|X| AllTrim(X[2]) == "BD6_TIPREG"})
		ntipRegBD7	:= Ascan(oBrwBD7:aHeader,{|X| AllTrim(X[2]) == "BD7_TIPREG"})
		nDigitoBD6	:= Ascan(oBrwBD6:aHeader,{|X| AllTrim(X[2]) == "BD6_DIGITO"})
		nDigitoBD7	:= Ascan(oBrwBD7:aHeader,{|X| AllTrim(X[2]) == "BD7_DIGITO"})
						

		If Len(oBrwBD6:aCols) > 0 .And. nCoIntBD6 > 0 .AND. nCoempBD6 > 0 .AND. nMatricBD6 > 0 .AND. ntipRegBD6 > 0 .AND. nDigitoBD6 > 0
			For nX:= 1 to Len(oBrwBD6:aCols)
				oBrwBD6:aCols[nX,nCoIntBD6] := Iif( !(Empty(M->BD5_OPEUSR)) ,M->BD5_OPEUSR,Space(TamSX3("BD6_OPEUSR")[1]))
				oBrwBD6:aCols[nX,nCoempBD6] := Iif( !(Empty(M->BD5_CODEMP)) ,M->BD5_CODEMP,Space(TamSX3("BD6_CODEMP")[1]))
				oBrwBD6:aCols[nX,nMatricBD6] := Iif( !(Empty(M->BD5_MATRIC)) ,M->BD5_MATRIC,Space(TamSX3("BD6_MATRIC")[1]))
				oBrwBD6:aCols[nX,ntipRegBD6] := Iif( !(Empty(M->BD5_TIPREG)) ,M->BD5_TIPREG,Space(TamSX3("BD6_TIPREG")[1]))
				oBrwBD6:aCols[nX,nDigitoBD6] := Iif( !(Empty(M->BD5_DIGITO)) ,M->BD5_DIGITO,Space(TamSX3("BD6_DIGITO")[1]))
			Next
			oBrwBD6:ForceRefresh()
			oBrwBD6:lAltered := .T.
		Endif

		If Len(oBrwBD7:aCols) > 0 .And. nCoIntBD7 > 0 .AND. nCoempBD7 > 0 .AND. nMatricBD7 > 0 .AND. ntipRegBD7 > 0 .AND. nDigitoBD7 > 0
			For nX:= 1 to Len(oBrwBD7:aCols)
				If AllTrim(oBrwBD7:aCols[nX,nCodRDABD7]) == Alltrim(M->BD5_CODRDA)
					oBrwBD7:aCols[nX,nCoIntBD7] := Iif( !(Empty(M->BD5_OPEUSR)) ,M->BD5_OPEUSR,Space(TamSX3("BD7_OPEUSR")[1]))
					oBrwBD7:aCols[nX,nCoempBD7] := Iif( !(Empty(M->BD5_CODEMP)) ,M->BD5_CODEMP,Space(TamSX3("BD7_CODEMP")[1]))
					oBrwBD7:aCols[nX,nMatricBD7] := Iif( !(Empty(M->BD5_MATRIC)) ,M->BD5_MATRIC,Space(TamSX3("BD7_MATRIC")[1]))
					oBrwBD7:aCols[nX,ntipRegBD7] := Iif( !(Empty(M->BD5_TIPREG)) ,M->BD5_TIPREG,Space(TamSX3("BD7_TIPREG")[1]))
					oBrwBD7:aCols[nX,nDigitoBD7] := Iif( !(Empty(M->BD5_DIGITO)) ,M->BD5_DIGITO,Space(TamSX3("BD7_DIGITO")[1]))
				Endif
			Next
			oBrwBD7:ForceRefresh()
			oBrwBD7:lAltered := .T.
		Endif
*/
	ElseIF BD5->BD5_TIPGUI == "01" .AND. !INCLUI //Na guia de consulta ele não tem (ou pode não ter) o objeto, então fazemos na mão.
		
		IF M->BD5_OPEUSR + M->BD5_CODEMP + M->BD5_MATRIC + M->BD5_TIPREG + M->BD5_DIGITO <> BD5->BD5_OPEUSR + BD5->BD5_CODEMP + BD5->BD5_MATRIC + BD5->BD5_TIPREG + BD5->BD5_DIGITO
			BD6->(DbSetOrder(1))
			IF BD6->(MsSeek(xFilial("BD6")+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO))
				BD6->(RecLock("BD6", .F.))
					BD6->BD6_OPEUSR := M->BD5_OPEUSR
					BD6->BD6_CODEMP := M->BD5_CODEMP
					BD6->BD6_MATRIC := M->BD5_MATRIC
					BD6->BD6_TIPREG := M->BD5_TIPREG
					BD6->BD6_DIGITO := M->BD5_DIGITO
					BD6->BD6_NOMUSR := M->BD5_NOMUSR
				BD6->(MsUnLock())
			EndIf
		EndIf
		BD6->(RestArea(aArea))
	Endif

Return(lRet)

/*/{Protheus.doc} Acao
Função para ajustar a ação manter para críticas que bloqueiam o pagamento do item
@type Static function
@author Oscar Zanin
@since 09/05/2017
@version 12
/*/
static function Acao(oBrwIte, nInd)

Local cRet := ""
Local aAreaBD6 := BD6->(GetArea())
If oBrwIte:FieldGet("BDX_ACAO",nInd) == "3" .AND. BD6->(MsSeek(xFilial("BD6")+BDX->(BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_SEQUEN)))
	If (BD6->(BD6_BLOPAG) == "1" .OR. !(EmpTy(Alltrim(BD6->BD6_MOTBPG))))
		cRet := "1"
	else
		cRet := "3"
	EndIf
else
	cRet := oBrwIte:FieldGet("BDX_ACAO",nInd)
EndIf
RestArea(aAreaBD6)
return cRet


/*/{Protheus.doc} 
Função para cancelar guias que estão em auditoria ou possuem anexos quando a opção Cancelar PEG for ativada.
@author Renan Martins
@since 06/2017
@version 12
/*/
Function PlCanAdAnM (aDadCan, cTipGui)	
Local nI		:= 1
Local cChave	:= ""
Local cChaveG	:= ""

Begin Transaction	
	For nI := 1 TO Len(ADadCan)
		If cTipGui $ "01/02/03"
			B4A->(dbSetOrder(4))
			B53->(dbSetOrder(1))
			cChaveG := ADadCan[nI,1] + ADadCan[nI,2] + ADadCan[nI,7] + ADadCan[nI,8] + ADadCan[nI,9]  //Montagem da chave de Guia principal: FILIAL + OPEMOV + ANOAUT + MESAUT + NUMAUT 

			If ( B4A->(DbSeek(cChaveG)) )
				While !B4A->(EOF()) .AND. (xFilial("B4A") + B4A->B4A_GUIREF) == cChaveG
					B4A->(Reclock("B4A",.F.))
						B4A->B4A_CANCEL := '1'
						B4A->B4A_STATUS := '3'
						B4A->B4A_STTISS := '6'  //Cancelada
					B4A->(MsUnlock())
					//Cancelo os Anexos na Auditoria
					If B53->(MsSeek(xFilial("B4A") + B4A->(B4A_OPEMOV + B4A_ANOAUT + B4A_MESAUT + B4A_NUMAUT)))
		 				B53->(Reclock("B53",.F.)) 
						B53->B53_STATUS := '6'
						B53->(MsUnlock())
		 			EndIf
		 			B4A->(dbSkip())
		 		EndDo
		 	EndIf
		 EndIf
	Next
End Transaction
Return


