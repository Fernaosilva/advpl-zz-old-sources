#INCLUDE "PLSA498.CH"
#INCLUDE "PLSMGER.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE 'MSOBJECT.CH'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "PLSMCCR.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"

#define K_RetFas     6
#define K_RevPag     7
#define K_Analise    7
#define K_RetCob     8
#define K_RetCP      9
#define K_AnaGlo   	  10
#define RECBRANCO    " "
#define SEMRECURSO   "0"
#define RECPROTOCO   "1"
#define RECANALISE   "2"
#define RECAUTORIZ   "3"
#define RECNEGADO    "4"
#define RECAUTPARC   "5"
#define HASH_COMPO   1 
#define HASH_RETTAB  2 
#define HASH_USNIV   3 
#define HASH_RETUCO  4 
#define HASH_RETREA  5 
#define HASH_RETCOQT 6 
#define HASH_CALCEVE 7 
#define HASH_CALCCOP 8 
#define HASH_AUTP    9 
#define HASH_BYPFAS  10

STATIC cFiltroBCI	:= ""
STATIC aMatGui		:= ""
STATIC cCodOpe    	:= ""
STATIC __oCompo		:= THashMap():New()
STATIC __oRetTab	:= THashMap():New()
STATIC __oRETUSNV	:= THashMap():New()
STATIC __oRETUco	:= THashMap():New()
STATIC __oRETRea	:= THashMap():New()
STATIC __oRETCopQt	:= THashMap():New()
STATIC __oPlsCalcEv	:= THashMap():New()
STATIC __aCalcCop	:= THashMap():New()
STATIC __aPlsAutp	:= THashMap():New()
STATIC __oBypFas	:= NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA498 ³ Autor ³ Totvs		          ³ Data ³ 14.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Guias por PEG											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSA498(cProcesso)
LOCAL __nFor     	:= 0
LOCAL nI			:= 0
LOCAL lFiltroAd  := .F.
LOCAL lFiltroAd2 := .F.
LOCAL cAlias     := "BCI"
LOCAL cSQL		 := ""
LOCAL aCores     := {}
LOCAL aOrdCmp	 := {}
LOCAL aFilAdic   := iIf(empty(cProcesso),PLSA498FAD(),{})
LOCAL cOperad    := PLSRtCdUsr()
LOCAL cIntPad    := PlsIntPad()

PRIVATE aCdCores 	:= {}
PRIVATE aRotina  	:= menuDef(cProcesso)
PRIVATE oBrwBCI	:= NIL
PRIVATE cCadastro	:= STR0011 //"Digitacao de Contas Medicas - Selecione o PEG"
PRIVATE __nRecBE4	:= 0								// Guarda o Recno da BE4 especificamente para ser restaurado ao acessar a consulta padrão do campo BE4_GUIINT
PRIVATE lEnvEmail	:= GetNewPar("MV_PLEMAIG",.T.) // retira a obrigatoriaedade de enviar email para o preatador

DEFAULT cProcesso:= ''

//TISS 2.2 - Requisitos minimos é a existencia da tabela BRI e a existencia da função PLSRETLDP
If ! ( PLSALIASEX("BRI") .And. FindFunction("PLSRETLDP") )
	Final("Necessário atualizar pacote da TISS 2.2 para se utilizar esta funcionalidade.")
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Filtro
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if empty(cProcesso)
	if ! aFilAdic[1]
		Return
	else
		lFiltroAd  := !empty(aFilAdic[2])
		lFiltroAd2 := !empty(aFilAdic[3])
	endif
endIf

AjustaSX3()
AjustaSx7()
PL498CarCr()

SetKey(VK_F2 ,{|| PL498fil() })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados do aCores...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLSMCorCM(aCores,aCdCores,"BCI")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta filtro padrao...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if empty(cProcesso)
	cFiltroBCI := "BCI_FILIAL == '"+xFilial("BCI")+"' .and. BCI_CODOPE == '"+PLSINTPAD()+"' "
else
	cFiltroBCI := "BCI_FILIAL == '"+xFilial("BCI")+"' .and. BCI_CODOPE == '"+PLSINTPAD()+"' .and. BCI_PROCES == '"+cProcesso+"' "
endIf

If lFiltroAd
   cFiltroBCI += " .and. BCI_TIPGUI $ '" + allTrim(aFilAdic[2]) + "'"
EndIf

If lFiltroAd2
	cFiltroBCI += AllTrim(aFilAdic[3])
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Browse
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
BX4->(DbSetOrder(1))
If BX4->(MsSeek(xFilial("BX4") + cOperad + cCodOpe ) )

	If  BX4->(FieldPos("BX4_CLARDA")) > 0 .And. BX4->(FieldPos("BX4_AUDITO")) > 0 .And. BCI->(FieldPos("BCI_TIPPRE")) > 0

		cRDA := AllTrim(BX4->BX4_CLARDA)

		If BX4->BX4_AUDITO == "1" .And. !empty(cRDA)
			cFiltroBCI += " .and. BCI_TIPPRE $ '" + cRDA +"' "
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Ordem de exibicao no browse
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
SX3->(DbSetOrder(2))
SX3->(DbSeek("BCI_CODPEG")) ; aadd(aOrdCmp,{X3TITULO(),"BCI_CODPEG"})
SX3->(DbSeek("BCI_CODRDA")) ; aadd(aOrdCmp,{X3TITULO(),"BCI_CODRDA"})
SX3->(DbSeek("BCI_NOMRDA")) ; aadd(aOrdCmp,{X3TITULO(),"BCI_NOMRDA"})
SX3->(DbSeek("BCI_ANO"))    ; aadd(aOrdCmp,{X3TITULO(),"BCI_ANO"})
SX3->(DbSeek("BCI_MES"))    ; aadd(aOrdCmp,{X3TITULO(),"BCI_MES"})
SX3->(DbSeek("BCI_DATREC")) ; aadd(aOrdCmp,{X3TITULO(),"BCI_DATREC"})
SX3->(DbSeek("BCI_DTDIGI")) ; aadd(aOrdCmp,{X3TITULO(),"BCI_DTDIGI"})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Area e idx
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
dbSelectArea("BCI")
BCI->(dbSetOrder(1)) //BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG+BCI_FASE+BCI_SITUAC
BCI->(dbGotop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Browse
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oBrwBCI := FWmBrowse():New()
oBrwBCI:setAlias('BCI')
oBrwBCI:setDescription(cCadastro)
oBrwBCI:setFilterDefault(cFiltroBCI)
oBrwBCI:setFields(aOrdCmp)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui legenda
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if len(aCores)>0
	for nI:=1 to len(aCores)
		if ( nPos := aScan(aCdCores,{|x| x[1] == aCores[nI,2]}) ) > 0
			oBrwBCI:addLegend( aCores[nI,1], aCores[nI,2], aCdCores[nPos,2] )
		endIf
	next
endif

oBrwBCI:activate()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA498AUX ³ Autor ³ Totvs 		      ³ Data ³ 17.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Recebe do mBrowse e chama a funcao correta...              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA498AUX(cAlias,nReg,nOpc,cChavGui)
LOCAL lRet 		:= .F.
LOCAL nRec			:= BCI->(recno())
LOCAL cRdmake   := ""
LOCAL cAliasBrw := ""
DEFAULT cChavGui:= ""

//Alteração para atender os status da TISS
If BCI->BCI_STTISS < "2"
	BCI->(reclock("BCI",.F.))
	BCI->BCI_STTISS := "2"
	BCI->( MsUnlock() )
EndIf

If PLSBCIxBXX()
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se e o operador de gerenciamento
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if !PLSVEROPE()
	return
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Posiciona no Tipo de Guia...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If ValType(cChavGui) <> 'C'
	cChavGui := ""
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Posiciona no Tipo de Guia...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
BCL->( DbSetOrder(1) ) //BCL_FILIAL + BCL_CODOPE + BCL_TIPGUI
If !BCL->( MsSeek(xFilial("BCL")+BCI->(BCI_CODOPE+BCI_TIPGUI) ) )
	Help("",1,"PLSA498BCL")
	Return
EndIf

cAliasBrw 	:= BCL->BCL_ALIAS

If ExistBlock("PLS498LC")
	lRet := ExecBlock("PLS498LC",.F.,.F., {nReg})
	If ! lRet
		Return
	EndIf
EndIf

If nOpc == K_Visualizar
	nOpc := K_Alterar
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Tratamento das guias ( PLSA500 )
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If BCL->BCL_TIPORD == "1"
	cRdMake   :=  "{ || "+AllTrim(BCL->BCL_RDMAKE)+"(cAliasBrw,nReg,nOpc,cChavGui) } "
Else
	cRdMake   := "{ || U_"+AllTrim(BCL->BCL_RDMAKE)+"(cAliasBrw,nReg,nOpc,cChavGui) } "
EndIf

Eval(&cRdMake)

dbSelectArea("BCI")
BCI->(dbGoTo(nRec))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina Principal...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA498PES ³ Autor ³ Totvs             ³ Data ³ 17.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa					                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSA498PES(cAlias,nReg,nOpc,lProcesso)
LOCAL nFor		:= 0
LOCAL nTipo 	:= 0
LOCAL nOrdBCI   := BCI->(IndexOrd())
LOCAL cTipGui	:= ""
LOCAL cNil  	:= ""
LOCAL oDlg		:= nil
LOCAL oCombGui  := nil
LOCAL oPesquisa	:= nil
LOCAL oNil		:= nil
LOCAL oFolder	:= nil
LOCAL aAux		:= {}
LOCAL cCadastro := "Pesquisar"
LOCAL bOK       := {|| nTipo := oFolder:nOption,oDlg:End() }
LOCAL bCancel   := {|| oDlg:End() }
LOCAL cCodOpe   := PLSINTPAD()
LOCAL cCodLDP   := BCI->BCI_CODLDP
LOCAL nTamPEG   := TamSX3("BCI_CODPEG")[1]
LOCAL nTamRDA   := TamSX3("BCI_CODRDA")[1]
LOCAL cPEG      := space( TamSX3("BCI_CODPEG")[1] )
LOCAL cCodRDA   := space( TamSX3("BCI_CODRDA")[1] )
LOCAL cNomRDA   := space( TamSX3("BAU_NOME")  [1] )
LOCAL cNumGuia	:= space( TamSX3("BE4_NUMERO")[1] )
LOCAL cNumImp	:= space( TamSX3("BE4_NUMIMP")[1] )
LOCAL cNumSen	:= space( TamSX3("BE4_SENHA") [1] )
LOCAL cNuSeOp	:= space( TamSX3("BE4_NRAOPE")[1] )
LOCAL cNuNuAut	:= space( TamSX3("BEA_ANOAUT")[1]+TamSX3("BEA_MESAUT")[1]+TamSX3("BEA_NUMAUT")[1] )

DEFAULT lProcesso:= .f.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ se nao tem tipo de guia conforme filtro monta do bcl
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if empty(aMatGui)
	PLSMCorCM(,aAux,"BCI")

   	aMatGui := {}
   	for nFor := 1 to len(aAux)
   		aadd(aMatGui, allTrim(str(val(aAux[nFor,3]))) + '=' + aAux[nFor,2] )
   	next
   	aAux := {}
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Define dialogo...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008.2,008.3 TO 025,060 OF GetWndDefault()
oDlg:lEscClose := .F.
odlg:nwidth    := 603
odlg:ntop      := 155
odlg:nleft     := 100

SIX->(dbSetOrder(1))
If  SIX->(msSeek("BD59")) .And. SIX->(msSeek("BE49")) .And. SIX->(msSeek("BCI7"))

    @ 034,003 FOLDER oFolder SIZE 290,069 OF oDlg PIXEL PROMPTS  STR0012,; //"Numero do PEG <F5>"
                                                                  STR0013,; //"Codigo da Rede de Atendimento <F6>"
                                                                  STR0014,; //"Nome do Prestador <F7>"
                                                                  STR0015,;	 //"Numero da Guia <F8>"
                                                                  STR0016,;	 //"Numero Impresso <F9>"
                                                                  STR0017,;	 //"Senha <F10>"
                                                                  STR0018,; //"Nr Aut Operadora <F11>"
                                                                  STR0019 //"Nr Autor./Liber. <F12>"
	ofolder:nwidth := 580
Else
    @ 034,003 FOLDER oFolder SIZE 196,069 OF oDlg PIXEL PROMPTS  STR0012,; //"Numero do PEG <F5>"
                                                                  STR0013,; //"Codigo da Rede de Atendimento <F6>"
                                                                  STR0014 //"Nome do Prestador <F7>"
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Configura Keys...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
SetKey(VK_F5 ,{|| oFolder:SetOption(1) })
SetKey(VK_F6 ,{|| oFolder:SetOption(2) })
SetKey(VK_F7 ,{|| oFolder:SetOption(3) })
SetKey(VK_F8 ,{|| oFolder:SetOption(4) })
SetKey(VK_F9 ,{|| oFolder:SetOption(5) })
SetKey(VK_F10,{|| oFolder:SetOption(6) })
SetKey(VK_F11,{|| oFolder:SetOption(7) })
SetKey(VK_F12,{|| oFolder:SetOption(8) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fonte
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
DEFINE FONT oFontAutor NAME "Currie" SIZE 000,-011
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ 1 - Numero do PEG <F5>
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
@ 005,005 SAY "Codigo Operadora      :" SIZE 100,010 PIXEL OF oFolder:aDialogs[1] FONT oFontAutor
@ 003,090 MSGET oPes03 VAR cCodOpe PICTURE "@R !.!!!" SIZE 010,010 PIXEL OF oFolder:aDialogs[1] F3 "BA0OPE" hasbutton

@ 020,005 SAY "Codigo Local Digitacao:" SIZE 100,010 PIXEL OF oFolder:aDialogs[1] FONT oFontAutor
@ 018,090 MSGET oPes04 VAR cCodLDP PICTURE "@!" SIZE 010,010 PIXEL OF oFolder:aDialogs[1]

@ 035,005 SAY "Numero da PEG         :" SIZE 100,010 PIXEL OF oFolder:aDialogs[1] FONT oFontAutor
@ 032,090 MSGET oPes05 VAR cPEG PICTURE "@!"  SIZE 035,010 PIXEL OF oFolder:aDialogs[1]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ 2 - Codigo da Rede de Atendimento <F6>
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
@ 005,005 SAY "Codigo Operadora      :" SIZE 100,010 PIXEL OF oFolder:aDialogs[2]  FONT oFontAutor
@ 003,090 MSGET oPes06 VAR cCodOpe PICTURE "@R !.!!!" SIZE 010,010 PIXEL OF oFolder:aDialogs[2] F3 "BA0OPE" hasbutton

@ 020,005 SAY "Codigo Rede Atend.    :" SIZE 100,010 PIXEL OF oFolder:aDialogs[2]  FONT oFontAutor
@ 018,090 MSGET oPes07 VAR cCodRDA PICTURE "@!"  SIZE 035,010 PIXEL OF oFolder:aDialogs[2]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ 3 - Nome do Prestador <F7>
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
@ 005,005 SAY "Nome da Rede Atend.   :" SIZE 100,010 PIXEL OF oFolder:aDialogs[3]  FONT oFontAutor
@ 003,090 MSGET oPes08 VAR cNomRDA PICTURE "@!" SIZE 100,010 PIXEL OF oFolder:aDialogs[3]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ 4 - Numero da Guia <F8>
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
@ 005,005 SAY "Tipo de Guia          :" PIXEL OF oFolder:aDialogs[4]  FONT oFontAutor
@ 003,090 MSCOMBOBOX oCombGui VAR cTipGui ITEMS aMatGui SIZE 100,010 PIXEL OF oFolder:aDialogs[4]

@ 020,005 SAY "Codigo Local Digitacao:" SIZE 100,010 PIXEL OF oFolder:aDialogs[4] FONT oFontAutor
@ 018,090 MSGET oPes09 VAR cCodLDP PICTURE "@!" SIZE 010,010 PIXEL OF oFolder:aDialogs[4]

@ 035,005 SAY "Numero da Guia        :" SIZE 100,010 PIXEL OF oFolder:aDialogs[4] FONT oFontAutor
@ 032,090 MSGET oPes10 VAR cNumGuia PICTURE "@!"  SIZE 035,010 PIXEL OF oFolder:aDialogs[4]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ 5 - Numero Impresso <F9>
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
@ 005,005 SAY "Numero Impresso:" SIZE 100,010 PIXEL OF oFolder:aDialogs[5] FONT oFontAutor
@ 003,063 MSGET oPes11 VAR cNumImp PICTURE "@!" SIZE 070,010 PIXEL OF oFolder:aDialogs[5]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ 6 - Senha <F10>
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
@ 005,005 SAY "Senha:" SIZE 100,010 PIXEL OF oFolder:aDialogs[6] FONT oFontAutor
@ 003,030 MSGET oPes12 VAR cNumSen PICTURE "@!" SIZE 035,010 PIXEL OF oFolder:aDialogs[6]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ 7 - Nr Aut Operadora <F11>
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
@ 005,005 SAY "Nr Autorizacao Operadora:" SIZE 100,010 PIXEL OF oFolder:aDialogs[7] FONT oFontAutor
@ 003,096 MSGET oPes13 VAR cNuSeOp PICTURE "@!" SIZE 035,010 PIXEL OF oFolder:aDialogs[7]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ 8 - Nr Autor./Liber. <F12>
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
@ 005,005 SAY "Nr Autorizacao/Liberacao:" SIZE 100,010 PIXEL OF oFolder:aDialogs[8] FONT oFontAutor
@ 003,096 MSGET oPes14 VAR cNuNuAut PICTURE "@!" SIZE 100,010 PIXEL OF oFolder:aDialogs[8]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Ativa dialogo...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ACTIVATE MSDIALOG oDlg ON INIT Eval( {||enChoiceBar(oDlg,bOK,bCancel,.F.,{}) } ) CENTERED
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Desativa keys...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
SET KEY VK_F5  TO
SET KEY VK_F6  TO
SET KEY VK_F7  TO
SET KEY VK_F8  TO
SET KEY VK_F9  TO
SET KEY VK_F10 TO
SET KEY VK_F11 TO
SET KEY VK_F12 TO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Opcao selecionada
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if nTipo <> 0
	do case
	case nTipo == 1
		PLSA498LOC(cCodOpe,cCodLDP,nTamPEG,cPEG,"1",/*cCodRDA*/,/*cNomRDA*/,/*nTamRDA*/,/*cTipGui*/,/*cNumGuia*/,/*cNumImp*/,/*cNumSen*/,/*cNuSeOp*/,lProcesso)
	case nTipo == 2
		PLSA498LOC(cCodOpe,/*cCodLDP*/,/*nTamPEG*/,/*cPEG*/,"2",cCodRDA,/*cNomRDA*/,nTamRDA,/*cTipGui*/,/*cNumGuia*/,/*cNumImp*/,/*cNumSen*/,/*cNuSeOp*/,lProcesso)
	case nTipo == 3
		PLSA498LOC(/*cCodOpe*/,/*cCodLDP*/,/*nTamPEG*/,/*cPEG*/,"3",/*cCodRDA*/,cNomRDA,/*nTamRDA*/,/*cTipGui*/,/*cNumGuia*/,/*cNumImp*/,/*cNumSen*/,/*cNuSeOp*/,lProcesso)
	case nTipo == 4
		PLSA498LOC(cCodOpe,cCodLDP,/*nTamPEG*/,/*cPEG*/,"4",/*cCodRDA*/,/*cNomRDA*/,/*nTamRDA*/,cTipGui,cNumGuia,/*cNumImp*/,/*cNumSen*/,/*cNuSeOp*/,lProcesso)
	case nTipo == 5
		PLSA498LOC(cCodOpe,cCodLDP,/*nTamPEG*/,/*cPEG*/,"5",/*cCodRDA*/,/*cNomRDA*/,/*nTamRDA*/,/*cTipGui*/,/*cNumGuia*/,cNumImp,/*cNumSen*/,/*cNuSeOp*/,lProcesso)
	case nTipo == 6
		PLSA498LOC(cCodOpe,cCodLDP,/*nTamPEG*/,/*cPEG*/,"6",/*cCodRDA*/,/*cNomRDA*/,/*nTamRDA*/,/*cTipGui*/,/*cNumGuia*/,/*cNumImp*/,cNumSen,/*cNuSeOp*/,lProcesso)
	case nTipo == 7
		PLSA498LOC(cCodOpe,cCodLDP,/*nTamPEG*/,/*cPEG*/,"7",/*cCodRDA*/,/*cNomRDA*/,/*nTamRDA*/,/*cTipGui*/,/*cNumGuia*/,/*cNumImp*/,/*cNumSen*/,cNuSeOp,lProcesso)
	case nTipo == 8
		PLSA498LOC(cCodOpe,cCodLDP,/*nTamPEG*/,/*cPEG*/,"8",/*cCodRDA*/,/*cNomRDA*/,/*nTamRDA*/,/*cTipGui*/,/*cNumGuia*/,/*cNumImp*/,/*cNumSen*/,cNuNuAut,lProcesso)
	endCase
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nTipo == 1 .And. FunName() == "PLSA175"
	BCI->(DbSetOrder(1))
Else
	BCI->(DbSetOrder(nOrdBCI))
Endif

return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA498LOC ³ Autor ³ Totvs		      ³ Data ³ 15.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Localiza dados			                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSA498LOC(cCodOpe,cCodLDP,nTamPEG,cPEG,cTipo,cCodRDA,cNomRDA,nTamRDA,cTipGui,cNumGuia,cNumImp,cNumSen,cNuSeOp,lProcesso)
LOCAL nIdx		:= 0
LOCAL lRet		:= .T.
LOCAL cCodPeg	:= ""
LOCAL cAlias	:= ""
LOCAL cChave	:= ""
LOCAL cNumAux	:= ""
LOCAL cNumero	:= ""
LOCAL cAliasPes	:= ""
LOCAL aMostra	:= {}
LOCAL aRet		:= {}

DEFAULT cNumGuia	:= ""
DEFAULT cTipGui		:= ""
DEFAULT cNumImp		:= ""
DEFAULT cNumSen		:= ""
DEFAULT cNuSeOp		:= ""
DEFAULT lProcesso	:= .f.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ PEG...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if cTipo == "1" .And. !empty(cPEG)
	BCI->(dbSetOrder(1)) //BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_FASE + BCI_SITUAC
	lRet := BCI->( msSeek( xFilial("BCI") + cCodOpe + cCodLDP + strZero( val(cPEG),nTamPEG ) ) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Rda
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ElseIf cTipo == "2" .And. ! Empty(cCodRda)
	BCI->(dbSetOrder(5)) //BCI_FILIAL+BCI_OPERDA+BCI_CODRDA+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG+BCI_FASE+BCI_SITUAC
	lRet := BCI->(msSeek( xFilial("BCI") + cCodOpe + strZero( val(cCodRDA),nTamRDA ) ) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Nome Rda
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ElseIf cTipo == "3" .And. ! Empty(cNomRDA)
	BCI->(dbSetOrder(6)) //BCI_FILIAL+BCI_NOMRDA+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG+BCI_FASE+BCI_SITUAC
	lRet := BCI->( MsSeek(xFilial("BCI") + AllTrim(cNomRDA) ) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Numero da Guia
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
elseIf cTipo == "4" .and. !empty(cNumGuia)

	if empty(cTipGui) .Or. empty(cNumGuia) .Or. empty(cCodLDP)
		aviso("Atenção","Necessário preencher todos os parâmetros",{"Ok"},1)
		return(.f.)
	endIf

	cTipGui  := strZero(val(cTipGui),2)
	cNumGuia := strZero(val(cNumGuia),len(cNumGuia))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Tipo de Guia ...
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BCL->(dbSetOrder(1)) //BCL_FILIAL + BCL_CODOPE + BCL_TIPGUI
	BCL->(msSeek(xFilial('BCL') + cCodOpe + cTipGui))

	cAlias := BCL->BCL_ALIAS

	if cAlias <> 'BD5'
		cChave := cCodOpe + cCodLDP + cNumGuia
	else
		cChave := cCodOpe + cCodLDP + cNumGuia + cTipGui
	endIf

	&( cAlias+'->( DbSetOrder(9) )' ) //XXX_FILIAL + XXX_CODOPE + XXX_CODLDP + XXX_NUMERO  + ( XXX_TIPGUI )
	&( cAlias+'->( MsSeek( xFilial("'+cAlias+'")+"'+cChave+'") )' )

	cCodPeg := &( cAlias+'->'+cAlias+'_CODPEG' )

	dbSelectArea("BCI")
	dbSetOrder(7) //BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_TIPGUI
	lRet := MsSeek( xFilial("BCI")+cCodOpe+cCodLDP+cCodPeg+cTipGui )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Numero do Impresso
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
elseIf cTipo $ "5,6,7"
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Pega consulta															³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do Case
	Case cTipo == "5"
		cCamPes  := '_NUMIMP'
		cNumAux	:= cNumImp
		nIdx 	:= 6
	Case cTipo == "6"
		cCamPes  := '_SENHA'
		cNumAux	:= cNumSen
		nIdx		:= 7
	Case cTipo == "7"
		cCamPes  := '_NRAOPE'
		cNumAux	:= cNuSeOp
		nIdx		:= 8
	EndCase
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Msg se em branco
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If Empty(cNumAux)
		aviso("Atenção","Necessário preencher o parâmetro",{"Ok"},1)
		Return(.F.)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Tipo de Guia ...
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BCL->(dbSetOrder(1)) //BCL_FILIAL + BCL_CODOPE + BCL_TIPGUI
	if !BCL->(msSeek(xFilial('BCL')+cCodOpe))
		aviso("Atenção",STR0031+cCodOpe,{"Ok"},1)
		return
	endIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Procura todos os numeros de impressos iguais								³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAliasPes := ""

	While !BCL->(Eof()) .And. BCL->BCL_CODOPE == cCodOpe

		nRecBCL := BCL->( Recno() )

		If !(BCL->BCL_ALIAS $ cAliasPes)

			cAlias := AllTrim(BCL->BCL_ALIAS)

			If cAlias $ "B4A/B4D"
				BCL->(dbGoTo(nRecBCL))
				BCL->(dbSkip())
				Loop
			Endif

			cAliasPes += "," + cAlias
			(cAlias)->( DbSetOrder(nIdx) )

			If PlFoundImp(cAlias,cNumAux,nIdx,cTipo)

				While .T.

					AaDd( aMostra,{	;
						Posicione("BCL",1,xFilial("BCL") + cCodOpe + (cAlias)->&( cAlias+'_TIPGUI' ),"BCL_DESCRI"),; 	//1
						(cAlias)->&( cAlias+'_OPEUSR + ' + cAlias+'_CODEMP + ' + cAlias+'_MATRIC + ' + cAlias+'_TIPREG' ),; //2
						(cAlias)->&( cAlias+'_MATANT' ),;                                                             	//3
						(cAlias)->&( cAlias+'_NOMUSR' ),;                                                              //4
						(cAlias)->&( cAlias+'_CODRDA' ) + ' - ' + (cAlias)->&( cAlias+'_NOMRDA' ),;                   //5
						(cAlias)->&( cAlias+'_CODOPE' ),;                                                              //6
						(cAlias)->&( cAlias+'_CODLDP' ),;                                                              //7
						(cAlias)->&( cAlias+'_CODPEG' ),;                                                              //8
						(cAlias)->&( cAlias+'_NUMERO' ),;                                                              //9
						(cAlias)->&( cAlias+'_SENHA'  ),;                                                              //10
						(cAlias)->&( cAlias+'_NRAOPE' ),;                                                              //11
						(cAlias)->&( cAlias+'_DTDIGI' ),;                                                              //12
						(cAlias)->&( cAlias+'_DATPRO' ),;                                                              //13
						(cAlias)->&( cAlias+'_TIPGUI' ) } )

					(cAlias)->( DbSkip() )

					If cNumAux <> (cAlias)->&( cAlias+cCamPes )
						Exit
					EndIf
				EndDo
			EndIf
		EndIf

		BCL->(dbGoTo(nRecBCL))
		BCL->(dbSkip())
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifica se encontrou mais de um
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If Len(aMostra) > 0
		If Len(aMostra) > 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Crigen
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			aRet := PLSCRIGEN(aMostra,{	;
				{STR0032,"@C",60},; 	   		//1-"Tipo de Guia"
				{STR0033,__cPictUsr,70 },; 		//2-"Matricula"
				{STR0034,"@C",70 },; 			//3-"Matricula Ant."
				{STR0035,"@C",100 },; 	   		//4-"Usuario"
				{"RDA","@C",100 },;            //5-"Rda"
				{STR0036,"@C",40 },; 			//6-"Operadora"
				{STR0037,"@C",40 },; 			//7-"Cd LOCAL Dig"
				{STR0038,"@C",40 },; 			//8-"Codigo PEG"
				{STR0039,"@C",40 },; 			//9-"Guia"
				{STR0040,"@C",40 },; 			//10-"Senha"
				{STR0041,"@C",70 },; 			//11-"Nr. Aut. Operadora"
				{STR0042,"@C",50 },; 			//12-"Dt. Digitacao"
				{STR0043,"@C",50 } },STR0044) 	//13-"Dt. Evento"###"Selecione o registro desejado"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Resultado
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If aRet[1]
				cCodLDP := aMostra[aRet[2],7]
				cCodPeg := aMostra[aRet[2],8]
				cTipGui := aMostra[aRet[2],14]
				cNumero := aMostra[aRet[2],9]
			Else
				Return(aRet[1])
			EndIf

		Else
			cCodLDP := aMostra[1,7]
			cCodPeg := aMostra[1,8]
			cTipGui := aMostra[1,14]
			cNumero := aMostra[1,9]
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Posiciona no registro encontrado
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		BCI->( DbSetOrder(7) ) //BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_TIPGUI
		lRet := BCI->( MsSeek( xFilial("BCI") + cCodOpe + cCodLDP + cCodPeg + cTipGui ) )
		if lRet
			PLSA498AUX("BCI",BCI->(Recno()),K_Alterar, cCodOpe + cCodLDP + cCodPeg + cNumero)
		endIf
	Else
		lRet := .F.
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Numero da Autorizacao Operadora
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
elseIf cTipo $ "8"
	BEA->(dbSetOrder(1)) //BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT
	lRet := BEA->(msSeek( xFilial("BEA")+cCodOpe + AllTrim(cNuSeOp) ) )

	if lRet
		cCodLDP := BEA->BEA_CODLDP
		cCodPeg := BEA->BEA_CODPEG
		cTipGui := BEA->BEA_TIPGUI
		cNumero := BEA->BEA_NUMGUI

		BCI->(dbSetOrder(7) ) //BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_TIPGUI
		BCI->(msSeek( xFilial("BCI") + cCodOpe + cCodLDP + cCodPeg + cTipGui ) )

		PLSA498AUX("BCI",BCI->(recno()),K_Alterar, cCodOpe + cCodLDP + cCodPeg + cNumero )
	endIf
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ processo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if lRet
	if lProcesso
		if !empty(BCI->BCI_PROCES)
			BRI->(dbSetOrder(1)) //BRI_FILIAL + BRI_CODOPE + BRI_CODIGO
			BRI->(msSeek(xFilial("BRI") + BCI->(BCI_CODOPE+BCI_PROCES)))
		else
			aviso("Atenção","PEG encontrado mais não esta vinculado a nenhum PROCESSO",{"Ok"},1)
		endIf
	endIf
else
	aviso("Atenção","PEG não encontrado com os parâmetro(s) informado(s)",{"Ok"},1)
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA498FAD ³ Autor ³ Totvs			  ³ Data ³ 16.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pede para selecionar um filtro de tipo de guias...         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA498FAD(lFase)

LOCAL oDlg := NIL
LOCAL oChkCab := NIL
LOCAL oGrupo := NIL
LOCAL oCombFase := NIL
LOCAL oSayTipo := NIL
LOCAL oSay := NIL
LOCAL nOpca := 0
LOCAL nInd := 0
LOCAL nFor := 0
LOCAL nColIni := 015
LOCAL nLinIni := 056
LOCAL cFiltro := ""
LOCAL cFiltro2 := ""
LOCAL cOpcFase := ""
LOCAL cGuia := "'',"
LOCAL dDatPagto := CtoD("")
LOCAL cTipoPre := Space(50)
LOCAL cProtDe := Space(TamSx3("BCI_CODPEG")[1])
LOCAL cProtAte := cProtDe
LOCAL cFase := Space(01)
LOCAL lChk01 := .F.
LOCAL lChk02 := .F.
LOCAL lChk03 := .F.
LOCAL lChk04 := .F.
LOCAL lChk05 := .F.
LOCAL lChk06 := .F.
LOCAL lChk10 := .F.
LOCAL aCombFase := { "",STR0045,"2=Conferência",STR0046,STR0047 }  //"1=Em digitacao"###"3=Pronto"###"4=Faturada"
LOCAL bOK     := { || nOpca := 1, If(valtype(oDlg) == 'O',oDlg:End(),oDlg:End()) }
LOCAL bCancel := { || nOpca := 0, If(valtype(oDlg) == 'O',oDlg:End(),oDlg:End()) }
LOCAL aCores := {}
LOCAL aCdCores := {}
LOCAL lAdd := .F.
LOCAL lAllCheck := .T.
LOCAL aChk := {}
LOCAL lFiltro := .F.

PRIVATE cRDADe		:= Space(06)
PRIVATE cRDAAt		:= Space(06)
PRIVATE cLocalDe	:= Space(04)
PRIVATE clocalAt	:= Space(04)
PRIVATE cMesDe		:= Space(02)
PRIVATE cMesAt		:= Space(02)
PRIVATE cAnoDe		:= Space(04)
PRIVATE cAnoAt		:= Space(04)
PRIVATE _oCheckBox	:= nil

DEFAULT lFase := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Define dialogo...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
DEFINE MSDIALOG oDlg TITLE "Seleção de Dados" FROM 0015,0015 TO 037, 090 OF GetWndDefault()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Busca propriedades de guias x cores...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PLSMCorCM(aCores,aCdCores,"BCI")

@ 045, 005  TO 150, 120 PIXEL OF oDlg LABEL 'Tipos de Guia'
@ 045, 123  TO 150, 280 PIXEL OF oDlg LABEL 'Filtros'
For nFor  := 1 To Len(aCdCores)
	If     nFor == 1
		lChk01 := lFase
		@ nLinIni,nColIni CHECKBOX oChkCab VAR lChk01 PROMPT aCdCores[1,2] PIXEL SIZE 100, 09 OF oDlg
		lAdd := .T.
		aadd(aChk, oChkCab)
	ElseIf nFor == 2
		lChk02 := lFase
		@ nLinIni,nColIni CHECKBOX oChkCab VAR lChk02 PROMPT aCdCores[2,2] PIXEL SIZE 100, 09 OF oDlg
		lAdd := .T.
		aadd(aChk, oChkCab)
	ElseIf nFor == 3
		lChk03 := lFase
		@ nLinIni,nColIni CHECKBOX oChkCab VAR lChk03 PROMPT aCdCores[3,2] PIXEL SIZE 100, 09 OF oDlg
		lAdd := .T.
		aadd(aChk, oChkCab)
	ElseIf nFor == 4
		lChk04 := lFase
		@ nLinIni,nColIni CHECKBOX oChkCab VAR lChk04 PROMPT aCdCores[4,2] PIXEL SIZE 100, 09 OF oDlg
		lAdd := .T.
		aadd(aChk, oChkCab)
	ElseIf nFor == 5
		lChk05 := lFase
		@ nLinIni,nColIni CHECKBOX oChkCab VAR lChk05 PROMPT aCdCores[5,2] PIXEL SIZE 100, 09 OF oDlg
		lAdd := .T.
		aadd(aChk, oChkCab)
	ElseIf nFor == 6
		lChk06 := lFase
		@ nLinIni,nColIni CHECKBOX oChkCab VAR lChk06 PROMPT aCdCores[6,2] PIXEL SIZE 100, 09 OF oDlg
		lAdd := .T.
		aadd(aChk, oChkCab)
	ElseIf nFor == 10
		lChk10 := lFase
		@ nLinIni,nColIni CHECKBOX oChkCab VAR lChk10 PROMPT aCdCores[10,2] PIXEL SIZE 100, 09 OF oDlg
		lAdd := .T.
		aadd(aChk, oChkCab)
	EndIf
	If lAdd
		nLinIni += 12
		lAdd := .F.
	EndIf
Next
nLinIni := 56
@ nLinIni, 156 SAY  STR0049 PIXEL OF oDlg //"Mes de: "
@ nLinIni, 178 MSGET oSay VAR cMesDe SIZE 010,008 PIXEL OF oDlg
@ nLinIni, 211 SAY  STR0050 PIXEL  OF oDlg //"Mes ate: "
@ nLinIni, 234 MSGET oSay VAR cMesAt SIZE 010,008 PIXEL OF oDlg
nLinIni += 16
@ nLinIni, 156 SAY  STR0051 PIXEL OF oDlg //"Ano de: "
@ nLinIni, 178 MSGET oSay VAR cAnoDe SIZE 010,008 PIXEL OF oDlg
@ nLinIni, 211 SAY  STR0052 PIXEL  OF oDlg //"Ano ate: "
@ nLinIni, 234 MSGET oSay VAR cAnoAt SIZE 010,008 PIXEL OF oDlg
nLinIni += 16
@ nLinIni, 156 SAY  STR0053 PIXEL OF oDlg //"RDA de: "
@ nLinIni, 178 MSGET cRDADe F3 "BA0PLS" SIZE 010,008 PIXEL OF oDlg
@ nLinIni, 211 SAY  STR0054 PIXEL  OF oDlg //"RDA ate: "
@ nLinIni, 234 MSGET cRDAAt F3 "BA0PLS" SIZE 010,008 PIXEL OF oDlg
nLinIni += 16
@ nLinIni, 130 SAY  STR0055 PIXEL OF oDlg //"Local Digitacao de:"
@ nLinIni, 178 MSGET cLocalDe F3 "B6GPLS" SIZE 010,008 PIXEL OF oDlg
@ nLinIni, 222 SAY  STR0056 PIXEL  OF oDlg //"Ate: "
@ nLinIni, 234 MSGET cLocalAt F3 "B6GPLS" SIZE 010,008 PIXEL OF oDlg
nLinIni += 16
@ nLinIni, 140 SAY  "Protocolo de:" PIXEL OF oDlg
@ nLinIni, 178 MSGET cProtDe F3 "BCI" SIZE 010,008 PIXEL OF oDlg
@ nLinIni, 222 SAY  " Ate:" PIXEL  OF oDlg
@ nLinIni, 234 MSGET cProtAte F3 "BCI" SIZE 010,008 PIXEL OF oDlg
nLinIni += 16
@ nLinIni, 162 SAY  STR0057 PIXEL  OF oDlg //"Fase: "
@ nLinIni, 178 MSCOMBOBOX oCombFase VAR cOpcFase ITEMS aCombFase SIZE 050,008 PIXEL OF oDlg

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Checkbox marca e desmarca todos
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
_oCheckBox := TCheckBox():New(35,5,"Marca/Desmarca todos",{||lAllCheck},oDlg,100,09,,,,,,,,.T.)
_oCheckBox:bChange := {|| PLSCheckAll(aChk, @lAllCheck, @lChk01, @lChk02, @lChk03, @lChk04, @lChk05, @lChk06, @lChk10)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Ativa a dialogo...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) CENTER

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta filtro dinamico...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !empty(cMesDe)
	cMesDe   := strzero(val(cMesDe),2)
Endif
If !empty(cMesAt)
	cMesAt   := strzero(val(cMesAt),2)
Endif
If !Empty(cProtDe)
	cProtDe  := strzero(val(cProtDe),TamSX3("BCI_CODPEG")[1])
Endif
If !Empty(cProtAte)
	cProtAte := strzero(val(cProtAte),TamSX3("BCI_CODPEG")[1])
Endif
If nOpca == K_OK
	For nFor := 1 To Len(aCdCores)
		If     nFor == 01 .And. lChk01
			lFiltro := .T.
		ElseIf nFor == 02 .And. lChk02
			lFiltro := .T.
		ElseIf nFor == 03 .And. lChk03
			lFiltro := .T.
		ElseIf nFor == 04 .And. lChk04
			lFiltro := .T.
		ElseIf nFor == 05 .And. lChk05
			lFiltro := .T.
		ElseIf nFor == 06 .And. lChk06
			lFiltro := .T.
		ElseIf nFor == 10 .And. lChk10
			lFiltro := .T.
		EndIf
		IF lFiltro
			cFiltro += aCdCores[nFor, 3] + "/"
			cGuia   += "'" + AllTrim(Str(Val(aCdCores[nFor, 3]))) + '=' + aCdCores[nFor, 2] + "',"
			lFiltro := .F.
		ENDIF
	Next
	cFiltro := LEFT(cFiltro, LEN(cFiltro) - 1)
	cGuia   := LEFT(cGuia  , LEN(cGuia  ) - 1)
	For nFor := 1 To 7
		If nFor == 1
			If !Empty(cMesDe) .or. !Empty(cMesAt)
				cFiltro2 += " .and. BCI_MES >= '" + AllTrim(cMesDe) + "'
				cFiltro2 += " .and. BCI_MES <= '" + AllTrim(cMesAt) + "'
			EndIf
		ElseIf nFor == 2
			If !Empty(cAnoAt)
				cFiltro2 += " .and. BCI_ANO >= '" + AllTrim(cAnoDe) + "'
				cFiltro2 += " .and. BCI_ANO <= '" + AllTrim(cAnoAt) + "'
			EndIf
		ElseIf nFor == 3
			If !Empty(cRDAAt)
				cFiltro2 += " .and. BCI_CODRDA >= '" + AllTrim(cRDADe) + "'
				cFiltro2 += " .and. BCI_CODRDA <= '" + AllTrim(cRDAAt) + "'
			EndIf
		ElseIf nFor == 4
			If !Empty(cLOCALAt)
				cFiltro2 += " .and. BCI_CODLDP >= '" + AllTrim(cLOCALDe) + "'
				cFiltro2 += " .and. BCI_CODLDP <= '" + AllTrim(cLOCALAt) + "'
			EndIf
		ElseIf nFor == 5
			If !Empty(dDatPagto)
				cFiltro2 += " .and. BCI_DATPAG == '" + dTos(dDatPagto) + "'
			EndIf
		ElseIf nFor == 6
			If !Empty(cOpcFase)
				cFiltro2 += " .and. BCI_FASE == '" + AllTRIM(cOpcFase) + "'
			EndIf
		ElseIf nFor == 7
			If !Empty(cProtDe)
				cFiltro2 += " .and. BCI_CODPEG >= '" + AllTrim(cProtDe) + "'
				cFiltro2 += " .and. BCI_CODPEG <= '" + AllTrim(cProtAte) + "'
			EndIf
		EndIf
	Next
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Retorna para a matric de pesquisa somente as guias selecionadas no filtro
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aMatGui := {}
aMatGui := &( '{'+cGuia+'}' )
If Len(aMatGui) == 2
	aMatGui := {aMatGui[2]}
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return( {if(nOpca==K_OK,.T.,.F.),cFiltro,cFiltro2 } )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA498TPG ³ Autor ³ Totvs		      ³ Data ³ 17.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a inclusao do tipo de guia na inclusao da protocolo ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA498TPG(cCodOpe,cTipGui)
LOCAL lRet 	:= .F.
LOCAL aArea	:= GetArea()

BCL->( DbSetOrder(1) ) //BCL_FILIAL + BCL_CODOPE + BCL_TIPGUI
lRet := BCL->( MsSeek( xFilial("BCL") + cCodOpe + cTipGui ) )

If ! lRet
	Help("",1,"REGNOIS")
Else
	lRet := BCL->BCL_PERINC == "1"

	If ! lRet
		Help("",1,"PLSA500NPI")
	EndIf
EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA498MOV ³ Autor ³ Totvs		      ³ Data ³ 17.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclusao de peg/protocolo								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA498MOV()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclusao do procotolo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PLSA175MOV("BCI",0,K_Incluir)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA498Leg ³ Autor ³ Totvs		      ³ Data ³ 15.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Legenda                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSA498Leg()
LOCAL aArea := GetArea()

brwLegenda("PEG","Legenda",aCdCores)

RestArea(aArea)

return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA498VIS ³ Autor ³ Totvs		      ³ Data ³ 13.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualizar                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA498VIS(cAlias,nReg,nOpc)
BCI->(AXVisual(cAlias,nReg,nOpc))
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PlFoundImp ³ Autor ³ Totvs		      ³ Data ³ 13.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa numero do impresso                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlFoundImp(cAlias,cNumAux,nIdx,cTipo)
LOCAL lRet := .F.
LOCAL nDif := 0
LOCAL nTotZ:= 0
LOCAL nTot := 0
LOCAL nTam := TamSX3(cAlias+"_NUMIMP")[1]

If cTipo <> '5'
	lRet := &( cAlias + '->( MsSeek( xFilial("' + cAlias + '")+"' + cNumAux + '") )' )
Else
	lRet := &( cAlias + '->( MsSeek( xFilial("' + cAlias + '")+"' + cNumAux + '") )' )

	If !lRet
		cNumAux := AllTrim(cNumAux)

		nTotZ:= nTam-(Len(cNumAux))
		While nTot + Len(cNumAux) <> SX3->X3_TAMANHO .And. !lRet

			nDif := nTotZ - (nTam-(Len(cNumAux)))
			lRet := &( cAlias+'->( MsSeek( xFilial("' + cAlias + '")+"' + StrZero(0,nTam-(Len(cNumAux) ) ) + cNumAux + Space(nDif) + '") )' )
			If lRet == .F.
				Exit
			EndIf
			nTot++
			nTam--
		EndDo
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Totvs			        ³ Data ³13.04.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static function menuDef(cProcesso)
local aPtoEnt	:= {}
local aRotina	:= {}
local oPMile 	:= nil
local lHabilitThr := GetNewPar("MV_PLTHRE",.F.) // Habilita a Theads na mudança de fase para as Guias.

default cProcesso := ""

aadd(aRotina,{ STR0001				,'PLSA498PES',0,K_Pesquisar		,0,.f.}) //"Pesquisar"
aadd(aRotina,{ STR0002  				,'PLSA498VIS',0,K_Visualizar	,0,nil}) //"Visualizar"

if empty(cProcesso)
	aadd(aRotina,{ "Incluir"			,'PLSA498MOV',0,K_Incluir		,0,nil})
else
	aadd(aRotina,{ "Vinc / Desv PEG"	,'PLSA499VIN',0,K_Incluir		,0,nil})
endIf

aadd(aRotina,{ "Selecionar"				,'PLSA498AUX',0,K_Visualizar	,0,nil}) //"Selecionar"
//aadd(aRotina,{ "Cancelar PEG"			,'PLSA498CAN',0,0				,0,nil}) //"Cancelar PEG"
If lHabilitThr
	If FindFunction("PLSMDFGRI") .And. PLSMDFGRI(.F.)
		Aadd(aRotina,{ "Mudança Fase (LOTE)" 			,'PLSSTMLT(1)', 0 ,	K_Visualizar , 0, Nil})
	Else
		Aadd(aRotina,{ "Mudança Fase (LOTE)" 			,'PLSSTMLT(2)', 0 ,	K_Visualizar , 0, Nil})
	EndIf
EndIf
aadd(aRotina,{ STR0005  				,'PLSA175FAS',0,K_RetFas    	,0,nil}) //"Mudanca Fase"
aadd(aRotina,{ STR0006  				,'PLSA175RGR',0,K_RetFas	 	,0,nil}) //"Retorno Fase"
aadd(aRotina,{ STR0007					,'PLSA175RGR',0,K_RevPag	 	,0,nil}) //"Revalor. Pagto"
aadd(aRotina,{ STR0008					,'PLSA175RGR',0,K_RetCob	 	,0,nil}) //"Revalor. Cobr."
aadd(aRotina,{ STR0009					,'PLSA175RGR',0,K_RetCP		 	,0,nil}) //"Rev.Cobr./Pagto"
aadd(aRotina,{ STR0059					,'PLSA498RPT',0,0			 	,0,nil}) //"Conf. Intern. Pag."
aadd(aRotina,{ "Status do Peg"			,'PLSA498STP',0,0		 		,0,nil})
aadd(aRotina,{ "Gerenciar Peg"			,'PLSA498RES',0,0		 		,0,nil})
aadd(aRotina,{ "Transferência Guia"		,'PLSA498TRA',0,0		 		,0,nil})
aadd(aRotina,{ "Imp. Capa PEG"			,'PLSA498IMP',0,0 	 		 	,0,nil})

if getNewPar("MV_PLSDTPG",.F.)
	aadd(aRotina,{ "Reconsid. Geral" 	,'PLSA498ANG',0,K_AnaGlo		,0,nil}) //"Reconsid. Geral"
endIf
aadd(aRotina,{'&Proc. Red. Custo','PLSM250',0,0,0,nil})

if existBlock("PLS498MN")

	aPtoEnt := execBlock("PLS498MN",.F.,.F.)

	if valType(aPtoEnt) <> "A"
		CoNout("SIGAPLS - Retorno do ponto de entrada PLS498MN diferente de array por favor verifique.")
	else
		if len(aPtoEnt) >= 4
			aadd(aRotina,{aPtoEnt[1],aPtoEnt[2],aPtoEnt[3],aPtoEnt[4],0,nil})
		else
			CoNout("SIGAPLS - Retorno do ponto de entrada PLS498MN invalido.")
		endIf
	endIf
endIf
aadd(aRotina,{ STR0010 ,'PLSA498LEG',0,0,0,.f.}) //"Legenda"

if PLSALIASEX("BOZ")
	AaDd(aRotina,{ "Histórico GIH"			,'PLSGIH(BCI->(BCI_CODOPE+BCI_ANO+BCI_MES+BCI_CODPEG))' , 0 ,	K_Visualizar , 0, Nil}) // Historico GIH
endIF

If PLSALIASEX("BVO")
	aadd(aRotina,{ "Glosar PEG Integralmente",'PlsGloPeg(.T.,"BCI")', 0, K_Analise,0,nil }) //Glosa manual
EndIf

aadd(aRotina,{ "F2-Filtro",'PL498fil()', 0, 4,0,nil })

if FindFunction("PLSMILE")
	oPMile := PLSMILE():new('PLMOVMI',aRotina)
endIf

If GETNEWPAR("MV_STATISS",.F.)
	aadd(aRotina,{ "Liberar para pagamento",' MsgRun("Processo em andamento...","Aguarde",{|| PLRTGUPEG()})', 0 ,K_Visualizar})
endIf

aadd(aRotina,{ "Cancelar PEG",'PLSSTCPG',0,0,0,nil})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(aRotina)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSA498ANG ³ Autor ³ Totvs	          ³ Data ³ 18.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Reconsidera geral										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA498ANG()
LOCAL oGetBDX	:= NIL
LOCAL oDlg		:= NIL
LOCAL nFreeze 	:= 000
LOCAL nMax 		:= 999
LOCAL nOpca 	:= 0
LOCAL lRet		:= .T.
LOCAL cChvBCI 	:= BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)
LOCAL cSuperDel := ""
LOCAL cLinOk 	:= "AllwaysTrue"
LOCAL cFieldOk 	:= "AllwaysTrue"
LOCAL cDelOk 	:= "AllwaysFalse"
LOCAL bOk 		:= {|| IIf(PLSA498GLO(BCI->BCI_CODOPE,BCI->BCI_CODLDP,BCI->BCI_CODPEG,oGetBDX:aCols[oGetBDX:nAt,3]),(nOpca := 1,oDlg:End()),nil)}
LOCAL bDblClick := {|| IIf(PLSA498GLO(BCI->BCI_CODOPE,BCI->BCI_CODLDP,BCI->BCI_CODPEG,oGetBDX:aCols[oGetBDX:nAt,3]),(nOpca := 1,oDlg:End()),nil)}
LOCAL bCancel 	:= {|| oDlg:End() }
LOCAL aCols		:= {}
LOCAL aHeader 	:= {}
LOCAL aTrab		:= {}
LOCAL aColsCri	:= {}
LOCAL aHeadCri 	:= {}
LOCAL aTrabCri	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se e o operador de gerenciamento
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if !PLSVEROPE()
	return
endIf

BDX->(dbSetOrder(1))
BCT->( DbSetOrder(1) ) //BCT_FILIAL + BCT_CODOPE + BCT_PROPRI + BCT_CODGLO

If BDX->( dbSeek(xFilial("BDX")+cChvBCI) )

	STORE HEADER "BDX" TO aHeader For (AllTrim(SX3->X3_CAMPO) $ "BDX_IMGCRI,BDX_NIVEL,BDX_CODGLO,BDX_DESGLO,BDX_INFGLO")

	If ! BDX->(MsSeek(xFilial("BDX")+cChvBCI))
		Help("",1,"PLSA500AC3")
		Return
	EndIf

	STORE COLS "BDX" TO aCols FROM aHeader VETTRAB aTrab;
		While BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG) == xFilial("BDX")+cChvBCI;
		For (aScan(aCols, {|x| x[3]== BDX->BDX_CODGLO}) == 0) .And. BDX->BDX_CRIANA <> '1' .And. BDX->BDX_TIPGLO <> '3' .And.;
		!Empty(BDX->BDX_NIVEL) .And. IiF( BCT->( DbSeek( xFilial("BCT")+BDX->(BDX_CODOPE+BDX_CODGLO))),BCT->BCT_RECGER == "1",.F.)

EndIf

If Len(aCols) == 0
	Aviso("Atenção","Não existem mais glosas para RECONSIDERAÇÃO GERAL",{"Ok"},1)
	lRet := .F.
EndIf

If lRet

	aSize 	 := MsAdvSize()
	aObjects := {}

	AAdd( aObjects, { 100, 50 , .T., .F., .F. } )
	AAdd( aObjects, { 100, 100, .T., .T., .F. } )

	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )

	DEFINE MSDIALOG oDlg TITLE "Reconsideração Geral" FROM aSize[7],0 To aSize[6],aSize[5] OF GetWndDefault() Pixel

	@ aPosObj[1,1]+005,aPosObj[1,2]+005 SAY oSay PROMPT "Operadora:"   		SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+005,aPosObj[1,2]+060 SAY oSay PROMPT BCI->BCI_CODOPE 		SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

	@ aPosObj[1,1]+015,aPosObj[1,2]+005 SAY oSay PROMPT "Local de Digitação:"	SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+015,aPosObj[1,2]+060 SAY oSay PROMPT BCI->BCI_CODLDP 		SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

	@ aPosObj[1,1]+005,aPosObj[1,2]+105 SAY oSay PROMPT "Código da PEG:"   	SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+005,aPosObj[1,2]+160 SAY oSay PROMPT BCI->BCI_CODPEG 		SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

	@ aPosObj[1,1]+015,aPosObj[1,2]+105 SAY oSay PROMPT "Rd. Atendimento:"   	SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+015,aPosObj[1,2]+160 SAY oSay PROMPT BCI->BCI_CODRDA+' - '+BCI->BCI_NOMRDA SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

	oGetBDX := MsNewGetDados():New(040,001,aPosObj[2][3]-005,aPosObj[2][4]-005,,,,,,,nMax,,,,oDLG,aHeader,aCols)
	oGetBDX:OBrowse:BlDblClick := bDblClick

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) })
EndIf

If nOpca == 1
	PLSA498ANG()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSA498GLO ³ Autor ³ Totvs	          ³ Data ³ 18.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Digitacao das contas medicas de acordo com o PEG		      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA498GLO(cCodOpe,cCodLDP,cCodPeg,cCodGlo)
LOCAL oDlg		:= NIL
LOCAL oGetBDX	:= NIL
LOCAL oGetCri	:= NIL
LOCAL lRet		:= .T.
LOCAL lBCT		:= .F.
LOCAL lNextFase	:= .T.
LOCAL lProc		:= .F.
LOCAL lFindGui	:= .F.
LOCAL nFreeze 	:= 000
LOCAL nMax 		:= 999
LOCAL nOpca 	:= 0
LOCAL nIdx		:= 1
LOCAL cLinOk 	:= "AllwaysTrue"
LOCAL cDelOk 	:= "AllwaysFalse"
LOCAL cFieldOk 	:= "AllwaysTrue"
LOCAL cSuperDel := ""
LOCAL cTexto	:= ""
LOCAL cAlias	:= ""
LOCAL cNumero 	:= ""
LOCAL cGuias	:= ""
LOCAL bOk 		:= {|| nOpca := Aviso("Reconsiderar","Reconsiderar por Guia ou PEG?",{"GUIA","PEG"},1,"Selecione uma opção"),;
						( aRet := PL498RESP(),IIf(aRet[1],(cTexto:= aRet[2],oDlg:End()),(nOpca:= 0,.F.) ))}
LOCAL bCancel 	:= {|| oDlg:End() }
LOCAL aCols		:= {}
LOCAL aHeader 	:= {}
LOCAL aTrab		:= {}
LOCAL aColsCri	:= {}
LOCAL aHeadCri 	:= {}
LOCAL aTrabCri	:= {}
LOCAL aInfo 	:= {}
LOCAL aPosObj 	:= {}
LOCAL aSize 	:= {}
LOCAL aObjects 	:= {}
LOCAL aItensGlo	:= {}
LOCAL aRet		:= {.F.}

DEFAULT cCodOpe := ""
DEFAULT cCodLDP := ""
DEFAULT cCodPeg := ""
DEFAULT cCodGlo := ""

If BCI->BCI_TIPGUI $ '01,02,04,06'
	cAlias := 'BD5'
ElseIf BCI->BCI_TIPGUI $ '03,05'
	cAlias := 'BE4'
EndIf

BDX->(dbSetOrder(1))
BCT->(dbSetOrder(1)) //BCT_FILIAL+BCT_CODOPE+BCT_PROPRI+BCT_CODGLO

If BCT->( DbSeek(xFilial("BCT") + cCodOpe + cCodGlo ) )
	lBCT := .T.
EndIf

STORE HEADER "BDX" TO aHeader For (AllTrim(SX3->X3_CAMPO) $ "BDX_CODOPE,BDX_CODLDP,BDX_CODPEG,BDX_NUMERO")

If ! BDX->(MsSeek(xFilial("BDX")+cCodOpe+cCodLDP+cCodPeg))
   Help("",1,"PLSA500AC3")
   Return .F.
EndIf

STORE HEADER "BDX" TO aHeadCri For (AllTrim(SX3->X3_CAMPO) $ "BDX_CODPAD,BDX_CODPRO,BDX_DESPRO,BDX_NUMERO,BDX_CODTPA")

STORE COLS "BDX" TO aCols 	FROM aHeader VETTRAB aTrab;
							While BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG) == xFilial("BDX")+cCodOpe+cCodLDP+cCodPeg;
							For(aScan(aCols, {|x| x[4]== BDX->BDX_NUMERO}) == 0) .And. !Empty(BDX_NIVEL) .And.;
								 BDX->BDX_CODGLO == cCodGLo .And. BDX->BDX_CRIANA <> '1'

STORE COLS "BDX" TO aColsCri FROM aHeadCri VETTRAB aTrabCri;
							 While BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG) == xFilial("BDX")+cCodOpe+cCodLDP+cCodPeg;
							 For !Empty(BDX_NIVEL) .And. BDX->BDX_CODGLO == cCodGlo .And. BDX->BDX_CRIANA <> '1'

aSize 	:= MsAdvSize()
aObjects:= {}

AAdd( aObjects, { 100, 50 , .T., .F., .F. } )
AAdd( aObjects, { 100, 100, .T., .T., .F. } )
AAdd( aObjects, { 100, 100, .T., .T., .F. } )

aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oDlg TITLE "Análise de Glosas" FROM aSize[7],0 To aSize[6],aSize[5] OF GetWndDefault() Pixel

@ aPosObj[1,1]+005,aPosObj[1,2]+005 SAY oSay PROMPT "Glosa:"	SIZE 220,010 OF oDlg PIXEL
@ aPosObj[1,1]+005,aPosObj[1,2]+060 SAY oSay PROMPT cCodGlo  	SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

If lBCT
	@ aPosObj[1,1]+005,aPosObj[1,2]+105 SAY oSay PROMPT "Descrição:"		SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+005,aPosObj[1,2]+160 SAY oSay PROMPT BCT->BCT_DESCRI 	SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

	@ aPosObj[1,1]+015,aPosObj[1,2]+005 SAY oSay PROMPT "Glosa Tiss:"		SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+015,aPosObj[1,2]+060 SAY oSay PROMPT BCT->BCT_GLTISS 	SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

	@ aPosObj[1,1]+015,aPosObj[1,2]+105 SAY oSay PROMPT "Descrição Tiss:"	SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+015,aPosObj[1,2]+160 SAY oSay PROMPT BCT->BCT_DESTIS	SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE
EndIf

oGetBDX			:= TPLSBrw():New(050,001,aPosObj[2][4]-005,aPosObj[2][3]-005,,oDlg,,{||},,,,.T.,,.T.,,aHeader,aCols,.F.,"BDX",K_Visualizar,"Reconsiderar",,,,aTrab,,,)
oGetBDX:bChange	:= {|| oGetCri:ForceRefresh(oGetBDX)}

bFilter := {|nLine,aCols,aHeader| aCols[nLine,PLRETPOS("BDX_NUMERO",aHeader)] == oGetBDX:FieldGet("BDX_NUMERO") .and. !aCols[nLine][Len(aCols[nLine])] }
oGetCri := TPLSBrw():New(aPosObj[3][1],aPosObj[3][2],aPosObj[3][4]-005,aPosObj[3][3]-005,,oDlg,,{||},,,,.T.,,.T.,,aHeadCri,aColsCri,.F.,"BDX",K_Visualizar,"Reconsiderar",,,,aTrabCri,,,bFilter)

oGetCri:oPai 	:= oGetBDX
oGetCri:aOrigem := {"BDX_NUMERO"}
oGetCri:aRelac  := {"BDX_NUMERO"}

ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) })

nAt 	:= oGetBDX:oBrowse:nAt
cNumero	:= oGetBDX:FieldGet("BDX_NUMERO",nAt)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ GUIA
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nOpca == 1

	If BDX->(dbSeek(xFilial("BDX")+cCodOpe+cCodLDP+cCodPEG+cNumero))

		lFindGui := .F.

		While BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO) == xFilial("BDX")+cCodOpe+cCodLDP+cCodPEG+cNumero

			If !Empty(BDX->BDX_NIVEL) .And. BDX->BDX_CRIANA <> '1'

				If BDX->BDX_CODGLO == cCodGLo

					BDX->( Reclock("BDX",.F.) )

					BDX->BDX_GLACAO	:= "2"
					BDX->BDX_PERGL2	:= 100
					BDX->BDX_VLRGL2	:= 0

					If BDX->(FieldPos("BDX_VLRPA2")) > 0 .and. BDX->(FieldPos("BDX_VLRREC")) > 0
						BDX->BDX_VLRPA2	:= BDX->BDX_VLRMA2
						BDX->BDX_VLRREC	:= BDX->BDX_VLRMA2
					EndIf

					BDX->BDX_CRIANA	:= "1"
					BDX->BDX_RESPAL	:= cTexto

					BDX->( MsUnlock() )

					AaDd(aItensGlo,{	;
						BDX->BDX_SEQUEN,;
						BDX->BDX_VLRPAG,;
						0,;
						"0",;
						0,;
						0,;
						"2",;//Acao -> 2 Reconsiderar
						"2",;//Parametro novo que indica se foi analisado pela crítica (1-Procedimento 2-Crítica)
						BDX->BDX_CODTPA} )

					(cAlias)->( DbSetOrder(nIdx) ) //XXX_FILIAL + XXX_CODOPE + XXX_CODLDP + XXX_CODPEG + XXX_NUMERO + XXX_SITUAC + XXX_FASE + DtoS(XXX_DATPRO) + XXX_OPERDA + XXX_CODRDA
					lFindGui := (cAlias)->( DbSeek( xFilial(cAlias) + BDX->(BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV) ) )

				Else
					lNextFase := .F.
				EndIf
			EndIf
			BDX->( DbSkip() )
		EndDo
	EndIf

	If lNextFase .And. lFindGui
		PLSXMUDFAS(cAlias,"3","",BCI->BCI_TIPGUI,ctod(""),.F.,"3",nil,nil,.T.,aItensGlo,nil,nil,nil,nil)
	EndIf

	Aviso("Log do Processo","Guia analisada | Fase da guia:"+CRLF+Replicate("_",70)+CRLF+CRLF+"Guia - "+cCodOpe+"."+cCodLDP+"."+cCodPEG+"."+cNumero+" | Fase atual - "+IIf(lNextFase,"Pronta","Conferência"),{"Ok"},3,"Finalizado com sucesso")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ PEG
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ElseIf nOpca == 2

	If BDX->(dbSeek(xFilial("BDX")+cCodOpe+cCodLDP+cCodPEG))

		While BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG) == xFilial("BDX")+cCodOpe+cCodLDP+cCodPEG

			If Empty(BDX->BDX_NIVEL) .Or. BDX->BDX_CRIANA == '1'
				BDX->(dbSkip())
				Loop
			EndIf

			cNumOld 	:= BDX->BDX_NUMERO
			lProc 		:= .F.
			lNextFase 	:= .T.
			lFindGui	:= .F.
			aItensGlo	:= {}

			While BDX->BDX_NUMERO == cNumOld

				If Empty(BDX->BDX_NIVEL) .Or. BDX->BDX_CRIANA == '1'
					BDX->(dbSkip())
					Loop
				EndIf

				If BDX->BDX_CODGLO = cCodGLo
					BDX->(Reclock("BDX",.F.))
					BDX->BDX_GLACAO	:= "2"
					BDX->BDX_PERGL2	:= 100
					BDX->BDX_VLRGL2	:= 0
					If BDX->(FieldPos("BDX_VLRPA2")) > 0 .and. BDX->(FieldPos("BDX_VLRREC")) > 0
						BDX->BDX_VLRPA2	:= BDX->BDX_VLRMA2
						BDX->BDX_VLRREC	:= BDX->BDX_VLRMA2
					Endif
					BDX->BDX_CRIANA	:= "1"
					BDX->BDX_RESPAL	:= cTexto
					BDX->(MsUnlock())

					AaDd(aItensGlo,{	BDX->BDX_SEQUEN,;
						BDX->BDX_VLRPAG,;
						0,;
						"0",;
						0,;
						0,;
						"2",;//Acao -> 2 Reconsiderar
						"2",;//Parametro novo que indica se foi analisado pela crítica (1-Procedimento 2-Crítica)
						BDX->BDX_CODTPA})

					If !lProc
						cGuias += "Guia - "+BDX->BDX_CODOPE+"."+BDX->BDX_CODLDP+"."+BDX->BDX_CODPEG+"."+BDX->BDX_NUMERO
					EndIf

					(cAlias)->( DbSetOrder(nIdx) )//XXX_FILIAL + XXX_CODOPE + XXX_CODLDP + XXX_CODPEG + XXX_NUMERO + XXX_SITUAC + XXX_FASE + DtoS(XXX_DATPRO) + XXX_OPERDA + XXX_CODRDA
					lFindGui := (cAlias)->( DbSeek( xFilial(cAlias) + BDX->(BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV) ) )

					lProc := .T.
				Else
					lNextFase := .F.
				EndIf

				BDX->( DbSkip() )
			EndDo

			If lNextFase .And. lFindGui
				PLSXMUDFAS(cAlias,"3","",BCI->BCI_TIPGUI,ctod(""),.F.,"3",nil,nil,.T.,aItensGlo,nil,nil,nil,nil)
			EndIf

			If lProc
				cGuias += " | Fase atual - " + IiF(lNextFase,"Pronta","Conferência")+CRLF
			EndIf
		EndDo
	EndIf

	Aviso("Log do Processo","Guias analisadas | Fase das guias:" + CRLF + Replicate("_",70) + CRLF + CRLF + cGuias,{"Ok"},3,"Finalizado com sucesso")

Else
	lRet := .F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³Pl498Resp ³ Autor ³ Totvs		            ³ Data ³ 17.02.12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida o preenchimento do campo BDX_RESPAL                 ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PL498RESP()
LOCAL aArea 	:= GetArea()
LOCAL oDlg		:= NIL
LOCAL oSay		:= NIL
LOCAL oEdit		:= NIL
LOCAL lOk		:= .F.
LOCAL bOk 	    := {|| lOk := .T.,oDlg:End()}
LOCAL bCancel	:= {|| lOk := .F.,oDlg:End()}
LOCAL cTexto 	:= Space(120)

DEFINE MSDIALOG oDlg TITLE "Justificar" FROM 0,0 To 90,390 OF GetWndDefault() Pixel

@ 015,005 SAY oSay PROMPT "Justificar"	SIZE 080,040 OF oDlg 			PIXEL
@ 025,005 MsGet oEdit Var cTexto 		SIZE 185,010 COLOR CLR_BLACK 	PIXEL OF oDlg Valid !Empty(cTexto)

ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) })

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {lOk,cTexto} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PL498DAT  ³ Autor ³ Totvs		            ³ Data ³ 17.04.12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida o preenchimento do campo Data Pagto 	              ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PL498DAT()
LOCAL lRet		:= .T.
LOCAL aFeriados	:= RetFeriados()
LOCAL cAlias    := Substr(ReadVar(),4,3)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ ReadVar
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If ReadVar() == "M->"+cAlias+"_DATPAG"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifica se a data de pagemento eh sabado, domingo ou feriado.
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If AllTrim( Str( Dow( &("M->"+cAlias+"_DATPAG") ) )  ) $ "7/1" .Or. ( aScan( aFeriados , DtoS(&("M->"+cAlias+"_DATPAG")) ) > 0 )
		Aviso('Aviso',"A data de pagamento não pode ser Sabado, Domingo ou Feriado",{"Ok"},2,"")
		lRet:=.F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifica se a data de pagamento eh maior que o mes da competencia.
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If &("M->"+cAlias+"_DATPAG") < dDataBase
	    Aviso('Aviso',"A data de pagamento não pode ser  menor que a Data Atual do Sistema",{"Ok"},2,"")
		lRet:=.F.
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLPEGPOS ³ Autor ³ Totvs		            ³ Data ³ 16.04.12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Retorna posicao em uma Matriz                              ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLPEGPOS(cCampo,aHdr)
LOCAL nCol
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ aScan
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Len(aHdr) > 0
	nCol := Ascan( aHdr[1] , { |a| AllTrim(a[1]) $ AllTrim(cCampo) } )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(nCol)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ AjustaSX3 ³ Autor ³ Microsiga 		     ³ Data ³ 09.12.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX3                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function AjustaSX3()
Local cRelacao := 'If(Inclui .Or. Empty(BD5->BD5_REGEXE),"",Posicione("BB0",4,xFilial("BB0")+BD5->(BD5_ESTEXE+BD5_REGEXE+BD5_SIGEXE),"BB0_NOME"))'
dbSelectArea("SX3")
SX3->(dbSetOrder(2))
If SX3->(dbSeek("BD5_NOMEXE")) .And. SX3->X3_RELACAO <> cRelacao
	SX3->(RecLock("SX3",.F.))
		SX3->X3_RELACAO := cRelacao
	SX3->(MsUnlock())
EndIf

If SX3->(dbSeek("BD5_DATPRO")) .And. SX3->X3_VALID <> 'dtos(M->BD5_DATPRO) <= dtos(Date()) .and. PLSVLDRDG(M->BD5_CODRDA)'
	SX3->(RecLock("SX3",.F.))
		SX3->X3_VALID := 'dtos(M->BD5_DATPRO) <= dtos(Date()) .and. PLSVLDRDG(M->BD5_CODRDA)'
	SX3->(MsUnlock())
EndIf

If SX3->(dbSeek("BD5_SIGLA")) .And. Alltrim(SX3->X3_F3) <> "B53PLS"
	SX3->(RecLock("SX3",.F.))
		SX3->X3_F3    := "B53PLS"
		SX3->X3_VALID  := 'If(Empty(M->BD5_SIGLA),.T.,ExistCpo("BAH",M->BD5_SIGLA))'
	SX3->(MsUnlock())
EndIf
If SX3->(dbSeek("BD5_SIGEXE")) .And. Alltrim(SX3->X3_F3)<>"B53PLS"
	SX3->(RecLock("SX3",.F.))
		SX3->X3_F3     := "B53PLS"
		SX3->X3_VALID  := 'If(Empty(M->BD5_SIGEXE),.T.,ExistCpo("BAH",M->BD5_SIGEXE))'
	SX3->(MsUnlock())
EndIf

dbSelectArea("SX3")
SX3->(dbSetOrder(2))
If SX3->(dbSeek("BD5_CODPRO")) .And. SX3->X3_VALID <> '(BR8->(ExistCpo("BR8",M->BD5_CODPAD+M->BD5_CODPRO,1)).AND. PlsCkCon(BCI->BCI_TIPGUI,M->BD5_CODPAD,M->BD5_CODPRO)).OR. VAZIO()'

	SX3->(RecLock("SX3",.F.))
		SX3->X3_VALID := '(BR8->(ExistCpo("BR8",M->BD5_CODPAD+M->BD5_CODPRO,1)).AND. PlsCkCon(BCI->BCI_TIPGUI,M->BD5_CODPAD,M->BD5_CODPRO)).OR. VAZIO()'
	SX3->(MsUnlock())
EndIf

If SX3->(dbSeek("BD6_SIGLA")) .And. Alltrim(SX3->X3_F3) <> "B53PLS"
	SX3->(RecLock("SX3",.F.))
		SX3->X3_F3      := "B53PLS"
		SX3->X3_VISUAL := ""
		SX3->X3_VALID   := 'If(Empty(M->BD6_SIGLA),.T.,ExistCpo("BAH",M->BD6_SIGLA))'
		SX3->X3_RELACAO := 'GETMV("MV_PLSIGLA")'
	SX3->(MsUnlock())
EndIf
If SX3->(dbSeek("BD6_SIGEXE")) .And. Alltrim(SX3->X3_F3)<>"B53PLS"
	SX3->(RecLock("SX3",.F.))
		SX3->X3_F3     := "B53PLS"
		SX3->X3_VISUAL := ""
		SX3->X3_VALID  := 'If(Empty(M->BD6_SIGEXE),.T.,ExistCpo("BAH",M->BD6_SIGEXE))'
		SX3->X3_RELACAO := 'GETMV("MV_PLSIGLA")'
	SX3->(MsUnlock())
EndIf

If SX3->(dbSeek("BD6_DATPRO")) .And. SX3->X3_VALID <> 'Iif(FindFunction("PlReAl498"),PlReAl498(),.T.)'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID  := 'Iif(FindFunction("PlReAl498"),PlReAl498(),.T.)'
	SX3->(MsUnlock())
Endif
If SX3->(dbSeek("BD7_SIGLA")) .And. Alltrim(SX3->X3_F3) <> "B53PLS"
	SX3->(RecLock("SX3",.F.))
		SX3->X3_F3    := "B53PLS"
		SX3->X3_VALID  := 'If(Empty(M->BD7_SIGLA),.T.,ExistCpo("BAH",M->BD7_SIGLA))'
	SX3->(MsUnlock())
EndIf
If SX3->(dbSeek("BD7_ESTPRE")) .And. Alltrim(SX3->X3_TITULO) <> "UF Executant"
	SX3->(RecLock("SX3",.F.))
		SX3->X3_TITULO  := "UF Executant"
		SX3->X3_TITSPA  := "Est Ejec. "
		SX3->X3_TITENG  := "Prov. SMB "

	SX3->(MsUnlock())
EndIf

If SX3->(dbSeek("BCI_DATREC")) .And. SX3->X3_VALID <> 'PLSVDTRPEG(M->BCI_DATREC,M->BCI_CODOPE,M->BCI_CODRDA,M->BCI_TIPGUI) .AND. PLSVLDRDG(M->BCI_CODRDA)'
	SX3->(RecLock("SX3",.F.))
		SX3->X3_VALID  := 'PLSVDTRPEG(M->BCI_DATREC,M->BCI_CODOPE,M->BCI_CODRDA,M->BCI_TIPGUI) .AND. PLSVLDRDG(M->BCI_CODRDA)'
	SX3->(MsUnlock())
EndIf

// Desabilita para alteração o campo  Data de internação
If SX3->(dbSeek("BE4_DATPRO")) .And. SX3->X3_VISUAL <> 'V'
	SX3->(RecLock("SX3",.F.))
		SX3->X3_VISUAL  := 'V'
	SX3->(MsUnlock())
EndIf

// Desabilita para alteração o campo  Hora de internação
If SX3->(dbSeek("BE4_HORPRO")) .And. SX3->X3_VISUAL <> 'V'
	SX3->(RecLock("SX3",.F.))
		SX3->X3_VISUAL  := 'V'
	SX3->(MsUnlock())
EndIf

If SX3->(dbSeek("BDX_ACAO")) .And. (SX3->X3_CBOX <> '1=Glosar;2=Reconsiderar;3=Manter' .Or. SX3->X3_CBOXSPA <> '1=Glosar;2=Reconsiderar;3=Manter' .Or. ;
		SX3->X3_CBOXENG <> '1=Disallow;2=Reconsider;3=Maintain')
	SX3->(RecLock("SX3",.F.))
		SX3->X3_CBOX    := '1=Glosar;2=Reconsiderar;3=Manter'
		SX3->X3_CBOXSPA := '1=Glosar;2=Reconsiderar;3=Manter'
		SX3->X3_CBOXENG := '1=Disallow;2=Reconsider;3=Maintain'
	SX3->(MsUnlock())
EndIf

If SX3->(dbSeek("BCI_CODLDP"))
	SX3->(RecLock("SX3",.F.))
		SX3->X3_VALID  := 'ExistCpo("BCG",M->BCI_CODLDP,1)'
	SX3->(MsUnlock())
EndIf

SX3->(dbSetOrder(2))
If msSeek("BDX_CODLDP") .And. SX3->X3_VISUAL != "V"
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VISUAL := "V"
	SX3->(msUnLock())
EndIf

If msSeek("BDX_CODOPE") .And. SX3->X3_VISUAL != "V"
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VISUAL := "V"
	SX3->(msUnLock())
EndIf

If msSeek("BDX_CODPEG") .And. SX3->X3_VISUAL != "V"
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VISUAL := "V"
	SX3->(msUnLock())
EndIf

If msSeek("BDX_NUMERO") .And. SX3->X3_VISUAL != "V"
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VISUAL := "V"
	SX3->(msUnLock())
EndIf

If SX3->(msSeek("BD7_ANOPAG")) .And. SX3->X3_USADO != "€€€€€€€€€€€€€€ "
	SX3->(RecLock("SX3",.F.))
	SX3->X3_USADO := "€€€€€€€€€€€€€€ "
	SX3->(MsUnlock())
EndIf

If SX3->(msSeek("BD7_MESPAG")) .And. SX3->X3_USADO != "€€€€€€€€€€€€€€ "
	SX3->(RecLock("SX3",.F.))
	SX3->X3_USADO := "€€€€€€€€€€€€€€ "
	SX3->(MsUnlock())
EndIf

If SX3->(dbSeek("BD7_CODRDA"))
	SX3->(RecLock("SX3",.F.))
		SX3->X3_VALID  := 'PLSZero() .And. ExistCpo("BAU",M->BD7_CODRDA,1) .And. PLSBD7RDA() .AND. PL498BLO()'
	SX3->(MsUnlock())
EndIf


Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx7 ºAutor  ³Microsiga           º Data ³  02/01/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta SX7                                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function AjustaSx7()
Local aArea 	:=	GetArea()
Local aAreaSX7	:=	SX7->(GetArea())
Local aEstrut	:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
Local i,j		:=0
Local aSX7		:={}



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta Criado devido o sistema estava zerando os valores no momento		 ³
//³da glosa sendo calculado errado, principalmente em que o valor apresentado³
//³apresentado e maior que o valor contratado.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


DbSelectArea("SX7")
DbSetOrder(1)
DbGotop()

/* item foi retirado devido estar interferindo na analise de glosa no momento em que recosidero 100% não esta zerando o valro de glosa.
DbSetOrder(1)
DbGotop()
If DbSeek("BDX_ACAO  003") .and. SX7->X7_PROPRI=="S" .and. Alltrim(SX7->X7_REGRA) == '0'
	SX7->(RecLock("SX7",.F.))
	SX7->( dbDelete())
	SX7->(MsUnLock())
EndIf
*/
If !DbSeek("BDX_ACAO"+Space(len(SX7->X7_CAMPO)-len("BDX_ACAO"))+"003")
	aAdd(aSX7,{"BDX_ACAO","003","0","BDX_VLRGLO","P","N","",0,"","S",'M->BDX_ACAO=="2" .and. M->BDX_PERGLO>99'})
ElseIf !Alltrim(SX7->X7_CONDIC) == 'M->BDX_ACAO=="2" .and. M->BDX_PERGLO>99' .And. SX7->X7_PROPRI=="S"
	SX7->(RecLock("SX7",.F.))
	SX7->X7_REGRA  := "0"
	SX7->X7_CDOMIN := "BDX_VLRGLO"
	SX7->X7_TIPO   := "P"
	SX7->X7_ORDEM  := 0
	SX7->X7_CONDIC := 'M->BDX_ACAO=="2" .and. M->BDX_PERGLO>99'
	SX7->(MsUnLock())
EndIf

If !DbSeek("BDX_ACAO"+Space(len(SX7->X7_CAMPO)-len("BDX_ACAO"))+"004")
	aAdd(aSX7,{"BDX_ACAO","004","0","BDX_PERGLO","P","N","",0,"","S",'M->BDX_ACAO=="2"'})
ElseIf !Alltrim(SX7->X7_CONDIC) == 'M->BDX_ACAO=="2"' .And. SX7->X7_PROPRI=="S"
	SX7->(RecLock("SX7",.F.))
	SX7->X7_REGRA  := "0"
	SX7->X7_CDOMIN := "BDX_PERGLO"
	SX7->X7_TIPO   := "P"
	SX7->X7_ORDEM  := 0
	SX7->X7_CONDIC := 'M->BDX_ACAO=="2"'
	SX7->(MsUnLock())

EndIf

If !DbSeek("BDX_ACAO"+Space(len(SX7->X7_CAMPO)-len("BDX_ACAO"))+"005")
	aAdd(aSX7,{"BDX_ACAO","005","PL498MANT('1')","BDX_PERGLO","P","N","",0,"","S",'M->BDX_ACAO=="1"'})
ElseIf (!Alltrim(SX7->X7_CONDIC) == 'M->BDX_ACAO=="1"' .Or. !Alltrim(SX7->X7_REGRA ) == "PL498MANT('1')" ).And. SX7->X7_PROPRI=="S"
	SX7->(RecLock("SX7",.F.))
	SX7->X7_REGRA  := "PL498MANT('1')"//BDX->BDX_PERGLO
	SX7->X7_CDOMIN := "BDX_PERGLO"
	SX7->X7_TIPO   := "P"
	SX7->X7_ORDEM  := 0
	SX7->X7_CONDIC := 'M->BDX_ACAO=="1"'
	SX7->(MsUnLock())
EndIf

If !DbSeek("BDX_ACAO"+Space(len(SX7->X7_CAMPO)-len("BDX_ACAO"))+"006")
	aAdd(aSX7,{"BDX_ACAO","006","PL498MANT('2')","BDX_VLRGLO","P","N","",0,"","S",'M->BDX_ACAO=="2"'})
ElseIf (!Alltrim(SX7->X7_CONDIC) == 'M->BDX_ACAO=="3"' .Or. !Alltrim(SX7->X7_REGRA ) == "PL498MANT('2')") .And. SX7->X7_PROPRI=="S"
	SX7->(RecLock("SX7",.F.))
	SX7->X7_REGRA  := "PL498MANT('2')"//BDX->BDX_VLRGLO
	SX7->X7_CDOMIN := "BDX_VLRGLO"
	SX7->X7_TIPO   := "P"
	SX7->X7_ORDEM  := 0
	SX7->X7_CONDIC := 'M->BDX_ACAO=="2"'
	SX7->(MsUnLock())

EndIf


If !DbSeek("BDX_ACAO"+Space(len(SX7->X7_CAMPO)-len("BDX_ACAO"))+"007")
	aAdd(aSX7,{"BDX_ACAO","007","PL498MANT('3')","BDX_VLRPAG","P","N","",0,"","S",'M->BDX_ACAO=="3"'})
ElseIf (!Alltrim(SX7->X7_CONDIC) == 'M->BDX_ACAO=="3"' .Or. !Alltrim(SX7->X7_REGRA ) == "PL498MANT('3')") .And. SX7->X7_PROPRI=="S"
	SX7->(RecLock("SX7",.F.))
	SX7->X7_REGRA  := "PL498MANT('3')"//BDX->BDX_VLRGLO
	SX7->X7_CDOMIN := "BDX_VLRPAG"
	SX7->X7_TIPO   := "P"
	SX7->X7_ORDEM  := 0
	SX7->X7_CONDIC := 'M->BDX_ACAO=="3"'
	SX7->(MsUnLock())

EndIf



If len(aSX7) > 0
	For i:= 1 To Len(aSX7)
		If !Empty(aSX7[i][1])
			If !dbSeek(aSX7[i,1]+aSX7[i,2])
				RecLock("SX7",.T.)
				For j:=1 To Len(aSX7[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
					EndIf
				Next j
				dbCommit()
				MsUnLock()
				DbSelectArea("SX3")
				dbSetOrder(2)
				If MsSeek(aSX7[i,1])
					RecLock("SX3")
					SX3->X3_TRIGGER := "S"
					dbCommit()
				    MsUnLock()
				EndIf
				DbSelectArea("SX3")
				dbSetOrder(1)
			EndIf
		EndIf
		dbSelectArea("SX7")
	Next i
EndIf

DbGotop()

If DbSeek("BD5_LOCATE004") .and. Alltrim(SX7->X7_CDOMIN) == "BD5_CODESP" .and. Alltrim(SX7->X7_CHAVE) != 'xFilial("BAX")+M->BD5_CODRDA+M->BD5_OPERDA+Substr(M->BD5_LOCATE,1,3)'
	SX7->(RecLock("SX7",.F.))
	SX7->X7_CHAVE := 'xFilial("BAX")+M->BD5_CODRDA+M->BD5_OPERDA+Substr(M->BD5_LOCATE,1,3)'
	SX7->(MsUnLock())
EndIf

RestArea(aArea)
RestArea(aAreaSX7)

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PlReAl498 ³ Autor ³ Totvs			        ³ Data ³05/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlReAl498()
LOCAL lRet := .T.
LOCAL cRet := ""

If Type("M->BE4_CODRDA") <> 'U'
	cRet := M->BE4_CODRDA
EndIf

If Type("M->BD5_CODRDA") <> 'U'
	cRet := M->BD5_CODRDA
EndIf

If Type("M->BE4_DATPRO") <> 'U' .And. !Empty(M->BD6_DATPRO) .And. (M->BD6_DATPRO < M->BE4_DATPRO)
	lRet := .F.
	MsgInfo(STR0069)//"Não é possível infomar uma data de procedimento inferior a data de atendimento."
EndIf

If Type("M->BD5_DATPRO") <> 'U' .And. !Empty(M->BD6_DATPRO) .And. (M->BD6_DATPRO < M->BD5_DATPRO)
	lRet := .F.
	MsgInfo(STR0069)//"Não é possível infomar uma data de procedimento inferior a data de atendimento."
EndIf

If lRet .And. !Empty(M->BD6_CODPRO)
	lRet := PlMonQtPer(M->BD6_SEQUEN,M->BD6_CODPAD,M->BD6_CODPRO,M->BD6_QTDPRO,.t.,NIL,M->BD6_DATPRO,.t.) .AND. PLSVLDRDG(cRet)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³Pls498Vld ³ Autor ³ Totvs		            ³ Data ³ 17.04.12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ 	            											  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Pls498Vld()
LOCAL lRet := .T.

lRet :=  (PlMonQtPer(M->BD6_SEQUEN,M->BD6_CODPAD,M->BD6_CODPRO,M->BD6_QTDPRO,.t.,NIL,M->BD6_DATPRO,.t.) .and.;
	PLSVLDRDG(If(BCL->BCL_ALIAS=="BD5",M->BD5_CODRDA,M->BE4_CODRDA)))

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSA498RPT³ Autor ³ Everton M. Fernandes  ³ Data ³ 15/10/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Chama o relatório de Conferencia interna de pagamento      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSA498RPT()
LOCAL aPar := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se e o operador de gerenciamento
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if !PLSVEROPE()
	return
endIf

aAdd (aPar,{      	BCI->BCI_CODOPE  ,;   //	Operadora	                   	MV_PAR01
				    BCI->BCI_CODRDA  ,;   //	RDA De?	                   	MV_PAR02
				    BCI->BCI_CODRDA  ,;   //	RDA Até?	                   	MV_PAR03
				    BCI->BCI_ANO     ,;   //	Ano base?                    	MV_PAR04
				    BCI->BCI_MES     ,;   //	Mês Base?	                   	MV_PAR05
				    BCI->BCI_CODPEG  ,;   //	Peg De ?	                   	MV_PAR06
				    BCI->BCI_CODPEG  ,;   //	Peg Até?	                   	MV_PAR07
				    1           ,;   //	Tipo de Relatório? 			 	MV_PAR08 1=Analitico
				    4           ,;   //	Fase?			                	MV_PAR09 4=pronta e faturada
				    1           ,;   //	Imprimir?					      	MV_PAR10 1=Numero Guia
				    3           ,;   //	Imprimir Bloqueada?			  	MV_PAR11 4=Nenhuma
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
				    BCI->BCI_CODLDP          ,;   //	Local Digitação De?	          	MV_PAR26
				    BCI->BCI_CODLDP      ,;   //	Local Digitação Ate?	       	MV_PAR27
				    ""          ,;   //	Empresa De?	                 	MV_PAR28
				    "ZZZZ"      ,;   //	Empresa Até?	               	MV_PAR29
				    ""          ,;   //	Contrato De?	               	MV_PAR30
				    "ZZZZZZZZZZZZ",; //	Contrato Ate?	               	MV_PAR31
				    ""          ,;   //	Subcontrato De?	              MV_PAR32
				    "ZZZZZZZZZ" ,;   //	Subcontrato Ate?	           	MV_PAR33
				    ""          ,;   //	Plano De?	                   	MV_PAR34
				    "ZZZZ"      ,;   //	Plano Até?	                   	MV_PAR35
				    ""          ,;   //	Procedimento De?	           	MV_PAR36
				    "ZZZZZZZZ"  ,;   //	Procedimento Até?	           	MV_PAR37
				    1           ,;   //	Imp. Matricula? 				   	MV_PAR38 1=Utilizada
				    2           ,;   //	Imprimir Loc Requisição?	   		MV_PAR39 2=Não
				    1           ,;   //	Imprimir Co-Participação?	   	MV_PAR40 1=Sim
				    ""          ,;   //	Numero da Guia De?	          	MV_PAR41
				    "ZZZZZZZZ"  ,;   //	Numero de Guia Até? 	          	MV_PAR42
				    StoD(""),; // Data Digitação De ?	          			MV_PAR43
				    StoD("20501231"),; // Data Digitação Até?	   			MV_PAR44
				    "",;                                                             //45 NFSS
				    "",;                                                             //46 NFSS
				    1           ,;   //	Glosa Junto do Proc 			   	MV_PAR47 1=Sim
		})

If ExistBlock('PLSA49R')
	aPar := execBlock('PLSA49R',.F.,.F.,{aPar})
Endif

PLSR673(aPar)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSA498STP³ Autor ³ Totvs					³ Data ³ 15/10/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Muda status do peg conforme status das guias				  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSA498STP()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se e o operador de gerenciamento
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if !PLSVEROPE()
	return
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ atualiza status peg
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PLSM190Pro(,,,,,,,,,,,.F.,.T.,BCI->(Recno()),.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Alerta
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
msgalert("Status atualizado!")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSA498RES³ Autor ³ Totvs					³ Data ³ 15/10/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ gerenciamento do peg										  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSA498RES()
LOCAL cCodOpe := PLSRtCdUsr()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ verificar se e administrador do sistema
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if BCI->(fieldPos("BCI_OPERES")) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ se sou administrador e ja tem operador gerenciando
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	if !empty(BCI->BCI_OPERES) .and. FWIsAdmin()

		if msgYesNo("PEG sendo gerenciado pelo operador ["+allTrim(usrRetName(BCI->BCI_OPERES))+"], confirma a liberação?")
			BCI->(reclock("BCI",.F.))
				BCI->BCI_OPERES	:= ""
			BCI->(msUnlock())
		endIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ e o mesmo operador que esta gerenciando
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	elseif BCI->BCI_OPERES == cCodOpe

		if msgYesNo("Confirma a liberação do PEG numero ["+BCI->BCI_CODPEG+"]")
			BCI->(reclock("BCI",.F.))
				BCI->BCI_OPERES	:= ""
			BCI->(msUnlock())
		endIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ vai pegar para gerenciamento
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	elseif empty(BCI->BCI_OPERES)

		if msgYesNo("Confirma o gerenciamento do PEG numero ["+BCI->BCI_CODPEG+"]")
			BCI->(reclock("BCI",.F.))
				BCI->BCI_OPERES	:= cCodOpe
			BCI->(msUnlock())
		endIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ nao e o operador do peg
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	else
		aviso("Atenção","Outro operador esta fazendo o gerenciamento do PEG ["+BCI->BCI_CODPEG+"]",{"Ok"},1)
	endIf
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nil)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSVEROPE ³ Autor ³ Totvs					³ Data ³ 15/10/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica se o operador e o que esta gerenciando			  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSVEROPE(lPeg)
LOCAL cCodOpe 	:= PLSRtCdUsr()
LOCAL lRet		:= .t.
DEFAULT lPeg	:= .t.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ verificar se e administrador do sistema
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if lPeg
	if BCI->(fieldPos("BCI_OPERES")) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ se sou administrador e ja tem operador gerenciando
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		if !FWIsAdmin()
			if !empty(BCI->BCI_OPERES) .and. BCI->BCI_OPERES <> cCodOpe
				lRet := .f.
				aviso("Atenção","PEG ["+BCI->BCI_CODPEG+"] sendo gerenciado pelo operador ["+allTrim(usrRetName(BCI->BCI_OPERES))+"]",{"Ok"},1)
			endIf
	    endIf
	endIf
else
	if BRI->(fieldPos("BRI_OPERES")) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ se sou administrador e ja tem operador gerenciando
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		if !FWIsAdmin()
			if !empty(BRI->BRI_OPERES) .and. BRI->BRI_OPERES <> cCodOpe
				lRet := .f.
				aviso("Atenção","PROCESSO ["+BRI->BRI_CODIGO+"] sendo gerenciado pelo operador ["+allTrim(usrRetName(BRI->BRI_OPERES))+"]",{"Ok"},1)
			endIf
	    endIf
	endIf
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSA498TRA³ Autor ³ Totvs					³ Data ³ 15/10/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Transferencia de guia entre PEGs							  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSA498TRA()
LOCAL aArea 	:= GetArea()
LOCAL nI		:= 0
LOCAL nQtLin 	:= 0
LOCAL nQtdF		:= 0
LOCAL bCol		:= ""
LOCAL cPegDes	:= space(16)
LOCAL cTexTit	:= "Selecione a(s) guias(s) a serem transferidas"
LOCAL cTexChk	:= "Marca e Desmarca todos"
LOCAL lOk		:= .f.
LOCAL lCheck	:= .f.
LOCAL lMostra	:= .t.
LOCAL lChkQt	:= .f.
LOCAL bOK       := {|| lOk := PLSVLDOK(cPegDes,aMatLin),iIf(lOk,oDlg:End(),nil) }
LOCAL bCancel   := {|| lOk := .f.,oDlg:End() }
LOCAL bBotao02  := {|| pFilTrGu(_cChkOri,@aMatLin,oObjGrid,.T.,.T.) }
LOCAL bBotao03	:= {|| PLSATRPES(aMatLin,oObjGrid) }
LOCAL oDlg		:= nil
LOCAL oObjGrid	:= nil
LOCAL oCheck	:= nil
LOCAL aMatLin	:= {}
LOCAL aMatCol	:= {}
LOCAL aSize 	:= {}
LOCAL aObjects 	:= {}
LOCAL aInfo		:= {}
LOCAL aPosObj	:= {}
LOCAL aButtons	:= {}
PRIVATE _cFilTra:= BCI->(BCI_CODRDA+BCI_TIPGUI+BCI_TIPSER)
PRIVATE _cChkOri:= BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se e o operador de gerenciamento
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if !PLSVEROPE()
	return
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ verifica se as guias do peg podem ser transferidas
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if !empty(BCI->BCI_ARQUIV)
	aviso("Atenção","Impossível mover as guias de um protocolo originado da importação XML!",{"Ok"},1)
	return
endIf
pFilTrGu(_cChkOri,@aMatLin,NIL,.f.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ verifica se tem alguma guia no peg
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if len(aMatLin)==0
	aviso("Atenção","Protocolo sem guia(s) a ser(em) transferida(s)!",{"Ok"},1)
	return
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Colunas do browse
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

oSize := FwDefSize():New()
oSize:AddObject( "TRAGUI" 	,  100, 100, .T., .T. ) // Totalmente dimensionave
oSize:lProp 	:= .T. // Proporcional
oSize:Process() 	   // Dispara os calculos


aadd( aMatCol,{"Situacao"			,'@!',040} )
aadd( aMatCol,{"Fase"				,'@!',040} )
aadd( aMatCol,{"Data"				,'@!',050} )
aadd( aMatCol,{"Guia"				,'@!',050} )
aadd( aMatCol,{"Liberação Origem"	,'@!',070} )
aadd( aMatCol,{"Matricula"			,'@!',070} )
aadd( aMatCol,{"Nome Beneficiario"	,'@!',200} )
aadd( aMatCol,{"Valor"				,'@!',200} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia controle a ultima posicao sempre deve ser um valor logico		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nQtLin := Len(aMatLin[1])
aEval( aMatLin,{|x| Iif( x[nQtLin],nQtdF++,0 ) } )

aadd(aButtons,{"FILTRAR",bBotao02,'Filtrar <F5>','Filtrar <F5>'})
SetKey(VK_F5,bBotao02)

aadd(aButtons,{"PESQUISAR",bBotao03,'Pesquisar <F6>','Pesquisar <F6>'})
SetKey(VK_F6,bBotao03)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Definicao de tela
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

DEFINE MSDIALOG oDlg TITLE cTexTit FROM oSize:aWindSize[1],oSize:aWindSize[2] To oSize:aWindSize[3],oSize:aWindSize[4] of oMainWnd PIXEL

 	nLinIni := oSize:GetDimension("TRAGUI","LININI")
 	nColIni := oSize:GetDimension("TRAGUI","COLINI")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Marca/Desmarca
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	@ nLinIni+06,nColIni checkbox oCheck var lCheck PROMPT cTexChk of oDlg size 100,8
	oCheck:bChange := {|| msAguarde( {|| PLSMD(aMatLin,lCheck) ,oObjGrid:Refresh() } ) }
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ peg de origem
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	cPedOri := BCI->(BCI_CODOPE+"-"+BCI_CODLDP+"-"+BCI_CODPEG)
   	@ nLinIni+06,nColIni+82 say oSay prompt "Origem: " + cPedOri size 180,010 of oDlg pixel
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ peg de destino
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	@ nLinIni+06,nColIni+205 say oSay prompt "Destino: " size 080,010 of oDlg pixel
   	@ nLinIni+03,nColIni+239 msGet cPegDes picture "@!" valid empty(cPegDes) .or. existCpo("BCI",cPegDes,1) size 090,010 f3 "BCWPLS" 	of oDlg pixel
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Tabelas
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	oObjGrid := tcBrowse():New( oSize:GetDimension("TRAGUI","LININI")+15,;
							    oSize:GetDimension("TRAGUI","COLINI"),;
							    oSize:GetDimension("TRAGUI","XSIZE"),;
							    oSize:GetDimension("TRAGUI","YSIZE");
							    ,,,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.)

	oObjGrid:lHScroll := .F.
	oObjGrid:lVScroll := .T.

	oObjGrid:AddColumn(TcColumn():New(" ",Iif(lMostra,{|| LoadBitmap( GetResources(), Iif(aMatLin[oObjGrid:nAt,nQtLin],"LBOK","LBNO") ) },{||}),"@c",nil,nil,nil,010,.T.,.T.,nil,nil,nil,.T.,nil))

	for nI:=1 to len(aMatCol)
		bCol :=  "{|| oObjGrid:AddColumn(TcColumn():New(aMatCol["+AllTrim(Str(nI))+",1],{||OemToAnsi( aMatLin[oObjGrid:nAt,"+AllTrim(Str(nI))+"] )},+aMatCol["+AllTrim(Str(nI))+",2],nil,nil,nil,aMatCol["+AllTrim(Str(nI))+",3],.F.,.F.,nil,nil,nil,.F.,nil) ) }"
		eval( &bCol )
	next

	oObjGrid:SetArray(aMatLin)
	oObjGrid:GoTop()
	oObjGrid:Refresh()

	oObjGrid:bLDblClick := {|| aMatLin[oObjGrid:nAt,nQtLin] := Iif( aMatLin[oObjGrid:nAt,nQtLin] ,Eval( {|| nQtdF--,.F. } ), Iif( lChkQt .And. nQtdF==(Len(aMatLin)-1) ,.F., Eval( {|| nQtdF++,.T. } )) ) }


ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,aButtons)
SET KEY VK_F5  TO
SET KEY VK_F6  TO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
RestArea(aArea)
return(nil)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSTRAGUI ³ Autor ³ Totvs					³ Data ³ 15/10/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Transferencia de guia entre PEGs							  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSTRAGUI(cChaveOri,cChaveDes,aMatLin)
LOCAL nI		:= 0
LOCAL nTam		:= 0
LOCAL nQtdGuiT	:= 0
LOCAL cOpeOri	:= ""
LOCAL cLdpOri	:= ""
LOCAL cPegOri	:= ""
LOCAL cOpeDes	:= ""
LOCAL cLdpDes	:= ""
LOCAL cPegDes	:= ""
LOCAL cGuiOri	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ operadora Origem
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nTam 		:= tamSX3("BCI_CODOPE")[1]
cOpeOri		:= left(cChaveOri,nTam)
cChaveOri 	:= subStr(cChaveOri,nTam+1,len(cChaveOri))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ local de origem
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nTam 		:= tamSX3("BCI_CODLDP")[1]
cLdpOri		:= left(cChaveOri,nTam)
cChaveOri 	:= subStr(cChaveOri,nTam+1,len(cChaveOri))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ peg origem
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nTam 		:= tamSX3("BCI_CODPEG")[1]
cPegOri		:= left(cChaveOri,nTam)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ operadora Destino
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nTam 		:= tamSX3("BCI_CODOPE")[1]
cOpeDes		:= left(cChaveDes,nTam)
cChaveDes 	:= subStr(cChaveDes,nTam+1,len(cChaveDes))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ local Destino
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nTam 		:= tamSX3("BCI_CODLDP")[1]
cLdpDes		:= left(cChaveDes,nTam)
cChaveDes 	:= subStr(cChaveDes,nTam+1,len(cChaveDes))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ local Destino
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nTam 		:= tamSX3("BCI_CODPEG")[1]
cPegDes		:= left(cChaveDes,nTam)

procRegua(len(aMatLin))

nRecBCI := BCI->(Recno())
nOrdBCI := BCI->(IndexOrd())
BCI->(DbSetORder(1))
If BCI->(MsSeek(xFilial('BCI')+cOpeDes+cLdpDes+cPegDes))
	If BCI->BCI_TIPGUI $ "03,05"
		cAliCab := "BE4"
	Else
		cAliCab := "BD5"
	Endif
Endif
BCI->(DbSetORder(nOrdBCI))
BCI->(DbGoTo(nRecBCI))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ somente guias selecionadas
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aMatLin)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ somente a selecionada
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	if aMatLin[nI,len(aMatLin[nI])]

		nQtdGuiT++
		cGuiOri := aMatLin[nI,4]
		incProc("Transferindo guia ["+cGuiOri+"]")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ retira a guia do peg origem e colocar no destino (guia a guia)
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		PLSATUPEG(cOpeOri,cLdpOri,cPegOri,cGuiOri,cOpeDes,cLdpDes,cPegDes,cAliCab)
	endIf
next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ atualiza quantidade de evento,valor apr e guias do peg
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PLSATUPP(,,nQtdGuiT,.t.,cOpeDes,cLdpDes,cPegDes,(cOpeOri+cLdpOri+cPegOri))

msgAlert("Transferência concluída com sucesso")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nil)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSVLDOK  ³ Autor ³ Totvs					³ Data ³ 15/10/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ valida bok 												  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function PLSVLDOK(cPegDes,aMatLin)
LOCAL lRet 	:= .t.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ verifica se peg destino foi informado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if empty(cPegDes)
	aviso("Atenção","Necessário informar o protocolo de destino!",{"Ok"},1)
	lRet := .f.
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se alguma guia foi selecionada
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if lRet
	if aScan(aMatLin,{|x| x[len(aMatLin[1])] == .t.}) == 0
		aviso("Atenção","Nenhuma guia selecionada!",{"Ok"},1)
		lRet := .f.
	endIf
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ processa
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if lRet
	if MsgYesNo('Deseja mesmo transferir a(s) guia(s) do Protocolo ['+_cChkOri+'] para o Protocolo ['+cPegDes+'] ?')
		processa( {|| PLSTRAGUI(_cChkOri,cPegDes,aMatLin) }, "Transferencia", "Transferindo guias...", .T.)
	Endif
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSA498IMP³ Autor ³ Totvs					³ Data ³ 15/10/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Imprimi capa do PEG										  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSA498IMP()

if msgYesNo("Confirma a impressão da capa de lote numero [ "+BCI->BCI_CODPEG+" ]")
	processa({|| PLSRCPRT(BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)) }, "Impressão", "Imprimindo capa de lote...", .t.)
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSA498CAN³ Autor ³ Totvs					³ Data ³ 15/10/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Cancelar PEG										   		  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSA498CAN()
LOCAL cAlias := ""
LOCAL cChaveBDH := ""
LOCAL lCanPEG	:= .T.
LOCAL aRetMSG	:= {}
LOCAL cMsg		:= ""

If MsgYesNo("Deseja Cancelar a PEG [ "+BCI->BCI_CODPEG+" ]")
	
	If BCI->BCI_SITUAC == "2"
		MsgAlert("A PEG [ "+BCI->BCI_CODPEG+" ] já está cancelada!")
		Return(NiL)
	ElseIf BCI->BCI_FASE $ "2,4"
		MsgAlert("Não será possível cancelar a PEG [ "+BCI->BCI_CODPEG+" ], a mesma já está " + IIF(BCI->BCI_FASE == "2", "Em Conferência!", "Faturada!"))
		Return(NiL)
	EndIf
	
	If  BCI->BCI_TIPGUI $ "03,05,11"
	 	cAlias := "BE4"
	ElseIF BCI->BCI_TIPGUI $ "01,02,04,06,10"
		cAlias := "BD5"
	EndIf
		
	cSql := " SELECT "+cAlias+"_CODOPE CODOPE, "+cAlias+"_CODLDP CODLDP, "+cAlias+"_CODPEG CODPEG, "+cAlias+"_NUMERO NUMERO, "+cAlias+"_ORIMOV ORIMOV ,
	cSql += cAlias+"_OPEUSR OPEUSR, "+cAlias+"_CODEMP CODEMP, "+cAlias+"_MATRIC MATRIC, "+cAlias+"_TIPREG TIPREG, "+cAlias+"_ANOPAG ANOPAG, "+cAlias+"_MESPAG MESPAG, "+cAlias+"_SEQPF SEQPF,
	cSql += " R_E_C_N_O_ REC, "
	IF cAlias $ "BE4,BD5"
		cSql += cAlias+"_FASE FASE "
	EndIf
	
	cSql += "FROM "+RetSqlName(cAlias)
	cSql += " WHERE "+cAlias+"_FILIAL = '"+xFilial(cAlias)+"' "
	cSql += " AND   "+cAlias+"_CODOPE = '"+BCI->BCI_CODOPE+"' "
	cSql += " AND   "+cAlias+"_CODLDP = '"+BCI->BCI_CODLDP+"' "
	cSql += " AND   "+cAlias+"_CODPEG = '"+BCI->BCI_CODPEG+"' "
	cSql += " AND   "+cAlias+"_SITUAC IN ('1','3') "
	
	IF cAlias $ "BE4,BD5"
		cSql += " AND   "+cAlias+"_FASE IN ('1','3') "
	EndIf
	
	cSql += " AND   D_E_L_E_T_ =  ' ' "

	PlsQuery(cSql,'TrbPEG')
	
	While !TrbPEG->(Eof())
			
			cSql := " SELECT BEA_OPEMOV, BEA_CODLDP, BEA_CODPEG, BEA_NUMGUI, BEA_ORIMOV,  R_E_C_N_O_ REC
			cSql += " FROM "+RetSqlName("BEA")
			cSql += " WHERE BEA_FILIAL = '"+xFilial(cAlias)+"' "
			cSql += " AND   BEA_CODLDP = '"+TrbPEG->CODLDP+"' "
			cSql += " AND   BEA_CODPEG = '"+TrbPEG->CODPEG+"' "
			cSql += " AND   BEA_NUMGUI = '"+TrbPEG->NUMERO+"' "
			cSql += " AND   BEA_ORIMOV = '"+TrbPEG->ORIMOV+"' "
			cSql += " AND   BEA_CANCEL = '0' "
			cSql += " AND   D_E_L_E_T_ =  ' ' "
			
			
			PlsQuery(cSql,'TrbBEA')
			
			IF !TrbBEA->(Eof())
				cMsg := PLSA090CAN(.T.,,TrbBEA->REC)
				If cMsg != NIL .AND. !Empty(cMsg)
					aadd(aRetMSG,{"A Guia [" +TrbPEG->NUMERO+ "] apresentou a inconsistencia: "+cMsg})
					lCanPEG := .F.
					TrbBEA->(DbCloseArea())
					TrbPEG->(DbSkip())
					LOOP
				EndIf
			EndIf
			TrbBEA->(DbCloseArea())
			
			cChaveBDH := TrbPEG->OPEUSR+TrbPEG->CODEMP+TrbPEG->MATRIC+TrbPEG->TIPREG+TrbPEG->ANOPAG+TrbPEG->MESPAG+TrbPEG->SEQPF

			BDH->(DbSetOrder(3))
			If BDH->(DbSeek(xFilial("BDH")+cChaveBDH))
				PLSM180Del() //Se esta consolidado exclui todos as ligacoes de eventos relativos a esta consolidacao
				BDH->(RecLock("BDH",.F.)) //Exclui a consolidacao referente a guia atual e a outras que estajam ligadas
				BDH->(DbDelete())
				BDH->(MsUnLock())
			Endif
		
			DbSelectArea(cAlias)
			If cAlias =="BD5"
				BD5->(DbGoto(TrbPEG->REC))
				BD5->(RecLock("BD5",.F.))
					BD5->BD5_SITUAC := "2" //Cancelado
				BD5->(MsUnLock())
			ElseIf cAlias =="BE4"
				BE4->(DbGoTo(TrbPEG->REC))
				BE4->(RecLock("BE4",.F.))
					BE4->BE4_SITUAC := "2" //Cancelado
				BE4->(MsUnLock())
			EndIf
		
			BD6->(DbSetOrder(1))
			If BD6->(MsSeek(xFilial("BD6")+BCI->(BCI->BCI_CODOPE+BCI->BCI_CODLDP+BCI->BCI_CODPEG+TrbPEG->NUMERO+TrbPEG->ORIMOV)))
				While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
						xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+TrbPEG->NUMERO+TrbPEG->ORIMOV)
						
						BD6->(RecLock("BD6",.F.))
						BD6->BD6_SITUAC := "2" //Cancelado
						BD6->(MsUnLock())
					
						BD6->(DbSkip())
				Enddo
			Endif
			
			BD7->(DbSetOrder(1))	
			If BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+TrbPEG->NUMERO+TrbPEG->ORIMOV)))
				While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV) == ;
						xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+TrbPEG->NUMERO+TrbPEG->ORIMOV)
		                  
					BD7->(RecLock("BD7",.F.))
					BD7->BD7_SITUAC := "2" //Cancelado
					BD7->(MsUnLock())
		
					BD7->(DbSkip())
				Enddo
			Endif
				
		TrbPEG->(DbSkip())
	Enddo
	TrbPEG->(DbCloseArea())
	
	cSql := " SELECT R_E_C_N_O_ REC, "+cAlias+"_NUMERO NUMERO, "
	IF cAlias $ "BE4,BD5"
		cSql += cAlias+"_FASE FASE "
	EndIf
	cSql += "FROM "+RetSqlName(cAlias)
	cSql += " WHERE "+cAlias+"_FILIAL = '"+xFilial(cAlias)+"' "
	cSql += " AND   "+cAlias+"_CODOPE = '"+BCI->BCI_CODOPE+"' "
	cSql += " AND   "+cAlias+"_CODLDP = '"+BCI->BCI_CODLDP+"' "
	cSql += " AND   "+cAlias+"_CODPEG = '"+BCI->BCI_CODPEG+"' "
	cSql += " AND   "+cAlias+"_SITUAC IN ('1','3') "
	
	IF cAlias $ "BE4,BD5"
		cSql += " AND   "+cAlias+"_FASE NOT IN ('1','3') "
	EndIf
	
	cSql += " AND   D_E_L_E_T_ =  ' ' "

	PlsQuery(cSql,'TrbPNC')//Pegs Não Canceladas
	
	While !TrbPNC->(Eof())
		lCanPEG := .F.
		aadd(aRetMSG,{"A Guia [" +TrbPNC->NUMERO+ "] possui a fase: "+ IIf(TrbPNC->FASE == "2", "Guia em Conferência", "Guia Faturada")})
		TrbPNC->(DbSkip())
	Enddo
	TrbPNC->(DbCloseArea())
	
	IF lCanPEG
		BCI->(DbGoto(BCI->(recno())))
		BCI->(RecLock("BCI",.F.))
			BCI->BCI_SITUAC := "2" //Cancelado
		BCI->(MsUnLock())
		
		MsgAlert("PEG [ "+BCI->BCI_CODPEG+" ] Cancelada com sucesso.")
	Else
		PlsCriGen(aRetMSG, { {"Descrição","@C",1000} }, "Não foi possível cancelar a PEG [ "+BCI->BCI_CODPEG+" ]",,,,,,,,,,,,,,,,,,,,TFont():New("Courier New",7,14,,.F.,,,,.F.,.F.))
	EndIF
	
endIf;
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    |P498VRda  ³ Autor ³ Totvs					³ Data ³ 15/10/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Imprimi capa do PEG										  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function P498VRda()
return Vazio() .or. (If(GetNewPar("MV_PLSCZRE","1") == "1",PlsZero(),.T.) .And. ExistCpo("BAU",M->BCI_CODRDA,1) .And. PLSVLDRDG(M->BCI_CODRDA))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLS498trt ³ Autor ³ Daher			        ³ Data ³ 26.06.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao de campos autorizacao			   			      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLS498prt ³ Autor ³ Daher			        ³ Data ³ 26.06.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao de campos autorizacao			   			      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS498prt()
LOCAL cRet := "@#.T."

If Type('_cChkOri') <> 'U'
	cRet := "@#BCI_FILIAL == '"+xFilial("BCI")+"' .AND. BCI_CODOPE == '"+PlsIntPad()+"' .AND. "
	cRet += "  BCI_TIPGUI == '"+substr(_cFilTra,7,2)+"' .AND. "
	cRet += "  BCI_CODRDA == '"+substr(_cFilTra,1,6)+"' .AND. "
	cRet += "  BCI_ARQUIV == '"+space(tamSX3("BCI_ARQUIV")[1])+"' .AND. "
	cRet += "  BCI_CODPEG <> '"+substr(_cChkOri,9,17)+"' "
Else
	If !empty(cLocalAt)
		cRet := "@#BCI_FILIAL == '"+xFilial("BCI")+"' .AND. BCI_CODOPE == '"+PlsIntPad()+"' .AND. BCI_CODLDP >= '"+cLocalDe+"' .AND. BCI_CODLDP <= '"+cLocalAt+"' "

		If !empty(cRDAAt)
			cRet += " .AND. BCI_CODRDA >= '"+cRDADe+"' .AND. BCI_CODRDA <= '"+cRDAAt+"' "
		Endif

		If !empty(cAnoAt)
			cRet += " .AND. BCI_ANO >= '"+cAnoDe+"' .AND. BCI_ANO <= '"+cAnoAt+"' "
		Endif

		If !empty(cMesAt)
			cRet += " .AND. BCI_MES >= '"+cMesDe+"' .AND. BCI_MES <= '"+cMesAt+"' "
		Endif

	Elseif  !empty(cRDAAt)
		cRet := "@#BCI_FILIAL == '"+xFilial("BCI")+"' .AND. BCI_OPERDA == '"+PlsIntPad()+"' .AND. BCI_CODRDA >= '"+cRDADe+"' .AND. BCI_CODRDA <= '"+cRDAAt+"' "

		If !empty(cAnoAt)
			cRet += " .AND. BCI_ANO >= '"+cAnoDe+"' .AND. BCI_ANO <= '"+cAnoAt+"' "
		Endif

		If !empty(cMesAt)
			cRet += " .AND. BCI_MES >= '"+cMesDe+"' .AND. BCI_MES <= '"+cMesAt+"' "
		Endif

	Elseif !empty(cAnoAt)
		cRet := "@#BCI_FILIAL == '"+xFilial("BCI")+"' .AND. BCI_CODOPE == '"+PlsIntPad()+"' .AND. BCI_ANO >= '"+cAnoDe+"' .AND. BCI_ANO <= '"+cAnoAt+"' "

		If !empty(cMesAt)
			cRet += " .AND. BCI_MES >= '"+cMesDe+"' .AND. BCI_MES <= '"+cMesAt+"' "
		Endif

	Endif
Endif
cRet += " @#"

return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    PLS498fit ³ Autor ³ Daher			        ³ Data ³ 26.06.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao de campos autorizacao			   			      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS498fit()
LOCAL cRet := "@#.T."
LOCAL cMatric := ''

If Type('M->BD5_USUARI') <> 'U'
	cMatric := M->BD5_USUARI
	cRet 	:= "@#BE4_FILIAL == '"+xFilial("BE4")+"' .AND. BE4_CODOPE =  '"+substr(cMatric,1,4)+"' .AND. BE4_CODEMP = '"+substr(cMatric,5,4)+"' .AND. BE4_MATRIC = '"+substr(cMatric,9,6)+"' .AND. BE4_TIPREG = '"+substr(cMatric,15,2)+"' .AND. BE4_TIPGUI == '03'"
Endif
If Type('M->B0D_NUMINT') <> 'U'
	cRet 	:= "@#BE4_FILIAL == '"+xFilial("BE4")+"' .AND. BE4_CODOPE =  '"+PlsIntPad()+"' .AND. BE4_TIPGUI == '03'"
Endif
If Type('M->BE4_GUIINT') <> 'U'


	cRet 	:= "@#BE4_FILIAL == '"+xFilial("BE4")+"' .AND. BE4_CODOPE =  '"+PlsIntPad()+"' .AND. BE4_TIPGUI == '03'"
Endif
cRet += " @#"

return cRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    PLS498vls ³ Autor ³ Daher			        ³ Data ³ 26.06.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao de campos autorizacao			   			      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS498vls(cConteudo)
LOCAL cCampo 	  := ReadVar()
LOCAL lFound 	  := .F.
LOCAL nForCpo 	  := 1
LOCAL cAlias  	  := substr(cCampo,4,3)
LOCAL cCampoNG	  := ''
LOCAL lRet   	  := .T.
LOCAL nRecBE4 	  := 0
LOCAL nResBE4 	  := Iif(__nRecBE4 <> 0,__nRecBE4,BE4->(Recno()))
LOCAL nIndBE4 	  := BE4->(IndexOrd())
LOCAL cRdaSol     := ''


cCampoNG += cCampo+","+cAlias+"_ANOPAG,"+cAlias+"_MESPAG,"+cAlias+"_USUARI,"+cAlias+"_RDAEDI,"+cAlias+"_DTPAGT,"+cAlias+"_DTANAL,"
cCampoNG += cAlias+"_OPELOT,"+cAlias+"_NUMLOT,"+cAlias+"_VLRPAG,"+cAlias+"_VLRMAN,"+cAlias+"_VLRGLO,"+cAlias+"_VLRPF,"+cAlias+"_VLRBPR,"
cCampoNG += cAlias+"_FASE,"+cAlias+"_NUMINT,"+cAlias+"_BLOPAG,"+cAlias+"_ANOINT,"+cAlias+"_MESINT"

//se for um honorario individual que esta sendo digitado o sistema nao gatilha o campo CODRDA e aqueles relacionados a ele
//pois sempre o honorario eh pago para uma RDA diferente da RDA da guia principal - daher
//Estendendo o tratamento para a guia SADT
If BCI->BCI_TIPGUI $ '06,02'
	cCampoNG += ","+cAlias+"_CODRDA,"+cAlias+"_LOCATE,"+cAlias+"_CODESP,"+cAlias+"_NOMRDA,"+cAlias+"_DESLOC,"+cAlias+"_CODLOC"
Endif

If Existblock("PLS498BT")
	cCampoNG := execBlock("PLS498BT",.F.,.F.,{cCampoNG})
Endif

If !Empty(cConteudo) 

	BE4->(DbSetORder(2))//BE4_FILIAL + BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT
	If BE4->(MsSeek(xFilial("BE4")+padr(cConteudo,18)))
		&cCampo   := BE4->BE4_CODOPE+BE4->BE4_CODLDP+BE4->BE4_CODPEG+BE4->BE4_NUMERO
		cConteudo := BE4->BE4_CODOPE+BE4->BE4_CODLDP+BE4->BE4_CODPEG+BE4->BE4_NUMERO
		lFound 	  := .T.
		nRecBE4	  := BE4->(Recno())
		cRdaSol   := BE4->BE4_CODRDA
	Else
		BE4->( DbSetOrder(7) )//BE4_FILIAL + BE4_SENHA
		If BE4->(MsSeek(xFilial("BE4")+padr(cConteudo,16)))
			&cCampo   := BE4->BE4_CODOPE+BE4->BE4_CODLDP+BE4->BE4_CODPEG+BE4->BE4_NUMERO
		   	cConteudo := BE4->BE4_CODOPE+BE4->BE4_CODLDP+BE4->BE4_CODPEG+BE4->BE4_NUMERO
			lFound	  := .t.
			nRecBE4	  := BE4->(Recno())
			cRdaSol   := BE4->BE4_CODRDA
		Else
	        aviso(STR0061,STR0062,{STR0063},1)//"Atenção"###"Guia de Solicitacao de Internacao nao encontrada"###"Ok"
	        lFound := .F.
	        lRet   := .F.
		Endif
	Endif
Endif

If lFound  
	//se a solicitacao esta com data de alta significa que o paciente ja nao esta mais iternado e eu estou tentando incluir uma GRI
	If  BCI->BCI_TIPGUI == '05'
		//se eu estiver em uma guia de resumo e a RDA da solicitacao for diferente da rda do BCI eu nao mexo nos dados da rda
		If	cRdaSol <> BCI->BCI_CODRDA
			cCampoNG += ","+cAlias+"_CODRDA,"+cAlias+"_LOCATE,"+cAlias+"_CODESP,"+cAlias+"_NOMRDA,"+cAlias+"_DESLOC,"+cAlias+"_CODLOC,"
		Endif


		cSql := " select BE4_CODOPE+'.'+BE4_CODLDP+'.'+BE4_CODPEG+'.'+BE4_NUMERO GUIA, BE4_CODOPE CODOPE, BE4_TIPALT TIPALT from "+RetSqlName("BE4")
       cSql += " where BE4_FILIAL = '"+xFilial("BE4")+"' "
       cSql += " and   BE4_GUIINT = '"+cConteudo+"' "
       cSql += " and   BE4_TIPFAT IN ('2','T') "
       cSql += " and   BE4_TIPGUI = '05' "
      	cSql += " and   BE4_DTFIMF < '"+DtoS(BE4->BE4_DTFIMF)+"' "
       cSql += " and   D_E_L_E_T_ =  ' ' "
 
		PlsQuery(cSql,'trbBe4y')

		while !trbBe4y->(Eof())
			cTipAl1 := Posicione('BIY',1,xFilial('BIY')+trbBe4y->CODOPE+trbBe4y->TIPALT,'BIY_MOTSAI')
			If  alltrim(cTipAl1) <> '31' //tabela de dominio tipo de saida por transferencia para outro estabelecimento
				Aviso(STR0061,STR0064+trbBe4y->GUIA+STR0065,{STR0063},1)//"Atenção"###"Já existe a GRI nro ["###"] vinculada a solicitação informada que está com tipo de faturamento total. Não será possível digitar uma nova GRI."###"Ok"
				lFound := .F.
				lRet   := .F.
				exit
			Endif
			trbBe4y->(Dbskip())
		Enddo
		trbBe4y->(DbCloseArea())
	Endif
Endif

If INCLUI .AND. lFound //Caso informe a guia na alteração, ocorre erro de chave duplicada.
	aCposPad := Eval( { || DbSelectArea("BE4"), DbStruct() })
    BE4->(DbGoTo(nRecBE4))
    DbSelectArea(cAlias)
	&("M->"+cAlias+"_USUARI")  := BE4->BE4_CODOPE+BE4->BE4_CODEMP+BE4->BE4_MATRIC+BE4->BE4_TIPREG+BE4->BE4_DIGITO
	&("M->"+cAlias+"_DATPRO")	:= BE4->BE4_DATPRO //Carregando a data da internação para o valid do usuário funcionar certo
	
	SX3->(DbSetOrder(2))
	SX3->(MsSeek(cAlias+"_USUARI"))

	If Eval(&(" { || "+AllTrim(SX3->X3_VALID)+" }"))

		If ExistTrigger(cAlias+'_USUARI')
			RunTrigger(1,nil,nil,,cAlias+'_USUARI')
		Endif

	 	For nForCpo := 1 To Len(aCposPad)
	  		cMacro 	 := ("M->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10))
	    	cCampoSl := ("BE4->"+"BE4_"+Subs(aCposPad[nForCpo,1],5,10))
	    	If Type(cMacro) <> "U" .and. !(cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10) $ cCampoNG)
	            &cMacro := &cCampoSl
		        If ExistTrigger(cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10))
		        	RunTrigger(1,nil,nil,,cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10))
		    	Endif
	     	Endif
	    Next
	Endif
Endif

BE4->(DbGoTo(nResBE4))
BE4->(DbSetORder(nIndBE4))

//Zera o Recno para que nao seja restaurado incorretamente caso o valid do campo seja acionado sem a consulta padrao
__nRecBE4 := 0

return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    PLS498fit ³ Autor ³ Daher			        ³ Data ³ 26.06.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao de campos autorizacao			   			      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function pFilTrGu(_cChkOri,aMatLin,oObjGrid,lRefresh,lPergunte)
DEFAULT oObjGrid  := nil
DEFAULT lRefresh  := .T.
DEFAULT lPergunte := .F.

PlsAtuSX1()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inicia pergunta
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if lPergunte .and. !pergunte("PLSFIL498",.T.,"Parametros Filtragem")
	return
Endif

aMatLin := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ monta guias do peg selecionado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if !(BCI->BCI_TIPGUI $ '03,05')
	BD5->(dbSetOrder(1)) //BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_SITUAC + BD5_FASE + dtos(BD5_DATPRO) + BD5_OPERDA + BD5_CODRDA
	if BD5->(msSeek(xFilial("BD5")+_cChkOri))

		while !BD5->(eof()) .and. BD5->(BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG) == xFilial("BCI")+_cChkOri
			If lPergunte .and. !Empty(MV_PAR02) .and. (BD5->BD5_DATPRO < MV_PAR01 .or. BD5->BD5_DATPRO > MV_PAR02)
				BD5->(dbSkip())
				LOOP
			Endif

			If BD5->BD5_FASE == '4'
				BD5->(dbSkip())
				LOOP
			Endif

			If lPergunte .and. !Empty(MV_PAR03) .and. BD5->BD5_FASE <> alltrim(str(MV_PAR03)) .and. MV_PAR03 <> 4
				BD5->(dbSkip())
				LOOP
			Endif

			If lPergunte .and. !Empty(MV_PAR04) .and. BD5->BD5_SITUAC <> alltrim(str(MV_PAR04)) .and. MV_PAR04 <> 4
				BD5->(dbSkip())
				LOOP
			Endif

			aadd(aMatLin,{RETCBOX("BD5_SITUAC",BD5->BD5_SITUAC),;
						  RETCBOX("BD5_FASE",BD5->BD5_FASE),;
						  DTOC(BD5->BD5_DATPRO),;
						  BD5->BD5_NUMERO,;
						  TransForm(BD5->BD5_NRLBOR,PesqPict("BE1","BE1_NUMAUT")),;
						  TransForm(BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG+BD5_DIGITO),"@R !!!!.!!!!.!!!!!!-!!.!"),;
						  allTrim(BD5->BD5_NOMUSR),;
						  Transform(BD5->BD5_VLRPAG,"@E 999,999,999.99"),;
						  .f.})

			BD5->(dbSkip())
		endDo

	endIf
else
	BE4->(dbSetOrder(1)) //BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO + BE4_SITUAC + BE4_FASE
	if BE4->(msSeek(xFilial("BE4")+_cChkOri))

		while !BE4->(eof()) .and. BE4->(BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG) == xFilial("BCI")+_cChkOri

			If lPergunte .and. !Empty(MV_PAR02) .and. (BE4->BE4_DATPRO < MV_PAR01 .or. BE4->BE4_DATPRO > MV_PAR02)
				BE4->(dbSkip())
				LOOP
			Endif

			If BD5->BD5_FASE == '4'
				BE4->(dbSkip())
				LOOP
			Endif

			If lPergunte .and. !Empty(MV_PAR03) .and. BE4->BE4_FASE <> alltrim(str(MV_PAR03)) .and. MV_PAR03 <> 4
				BE4->(dbSkip())
				LOOP
			Endif

			If lPergunte .and. !Empty(MV_PAR04) .and. BE4->BE4_SITUAC <> alltrim(str(MV_PAR04)) .and. MV_PAR04 <> 4
				BE4->(dbSkip())
				LOOP
			Endif

			xChave  := BE4->BE4_GUIINT//pego o nro da solicitacao que originou o resumo ou o honorario
			xChvOri := ""
			nRecBE4 := BE4->(Recno())
			nOrdBE4 := BE4->(IndexOrd())

			BE4->(dbSetOrder(1)) //BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO + BE4_SITUAC + BE4_FASE
			If BE4->(msSeek(xFilial("BE4")+xChave))
		    	xChvOri := BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)
			Endif

			BE4->(dbSetOrder(nOrdBE4))
			BE4->(DbGoTo(nRecBE4))

			aadd(aMatLin,{RETCBOX("BD5_SITUAC",BD5->BD5_SITUAC),;
						  RETCBOX("BE4_FASE",BE4->BE4_FASE),;
						  DTOC(BE4->BE4_DATPRO),;
						  BE4->BE4_NUMERO,;
						  TransForm(xChvOri,PesqPict("BE1","BE1_NUMAUT")),;
						  TransForm(BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG+BE4_DIGITO),"@R !!!!.!!!!.!!!!!!-!!.!"),;
						  allTrim(BE4->BE4_NOMUSR),;
						  transform(BE4->BE4_VLRPAG,"@E 999,999,999,999.99"),;
						  .f.})

			BE4->(dbSkip())
		endDo

	endIf
endIf

If lRefresh
	oObjGrid:SetArray(aMatLin)
	oObjGrid:GoTop()
	oObjGrid:Refresh()
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA498PES ³ Autor ³ Totvs             ³ Data ³ 17.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa					                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static function PlsAtuSX1()

LOCAL aRegs := {}
LOCAL cPerg := padr("PLSFIL498",len(SX1->X1_GRUPO))

DbSelectArea("SX1")
SX1->( DbSetOrder(1) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ PLSFILPRO
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aRegs := {}

aAdd(aRegs,{cPerg,"01","Data Movimentação de?"	,"","","MV_CH1","D",8  ,0,1,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","@D",""})
aAdd(aRegs,{cPerg,"02","Data Movimentação ate?"	,"","","MV_CH2","D",8  ,0,1,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","@D",""})
aAdd(aRegs,{cPerg,"03","Fase?"					,"","","MV_CH3","N",1  ,0,1,"C","","MV_PAR03","Digitacao","","","","","Conferencia","","","","","Pronta","","","","","Todas","","","","","","","","","","S","","","",""})
aAdd(aRegs,{cPerg,"04","Situacao?"				,"","","MV_CH4","N",1  ,0,1,"C","","MV_PAR04","Ativa","","","","","Cancelada","","","","","Bloqueada","","","","","Todas","","","","","","","","","","S","","","",""})

PlsVldPerg(aRegs)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSATRPES ³ Autor ³ Totvs             ³ Data ³ 17.04.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa					                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSATRPES(aMatLin,oObjGrid)
LOCAL nFor		:= 0
LOCAL nTipo 	:= 0
LOCAL nOrdBCI   := BCI->(IndexOrd())
LOCAL cTipGui	:= ""
LOCAL cNil  	:= ""
LOCAL oDlg		:= nil
LOCAL oCombGui  := nil
LOCAL oPesquisa	:= nil
LOCAL oNil		:= nil
LOCAL oFolder	:= nil
LOCAL aAux		:= {}
LOCAL cCadastro := "Pesquisar"
LOCAL bOK       := {|| nTipo := oFolder:nOption,oDlg:End() }
LOCAL bCancel   := {|| oDlg:End() }
LOCAL cCodOpe   := PLSINTPAD()
LOCAL cCodLDP   := BCI->BCI_CODLDP
LOCAL nI		:= 0
LOCAL cMatric   := space( TamSX3("BA1_CODINT")[1]+TamSX3("BA1_CODEMP")[1]+TamSX3("BA1_MATRIC")[1]+TamSX3("BA1_TIPREG")[1]+TamSX3("BA1_DIGITO")[1] )
LOCAL cNome     := space( TamSX3("BA1_NOMUSR")[1] )
LOCAL cGuia     := space( TamSX3("BD5_NUMERO")[1] )
LOCAL cNumGuia	:= space( TamSX3("BE4_NUMERO")[1] )
LOCAL cNumLib	:= space( TamSX3("BE1_NUMAUT")[1] )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Define dialogo...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008.2,008.3 TO 025,060 OF GetWndDefault()
oDlg:lEscClose := .F.
odlg:nwidth    := 603
odlg:ntop      := 155
odlg:nleft     := 100

@ 034,003 FOLDER oFolder SIZE 296,59 OF oDlg PIXEL PROMPTS  'Nome Beneficiario <F7>',;
															 'Matricula Beneficiario <F8>',;
                                                             'Numero Guia <F9>',;
                                                             'Liberacao Origem <F10>'


SetKey(VK_F7 ,{|| oFolder:SetOption(1) })
SetKey(VK_F8 ,{|| oFolder:SetOption(2) })
SetKey(VK_F9 ,{|| oFolder:SetOption(3) })
SetKey(VK_F10,{|| oFolder:SetOption(4) })

DEFINE FONT oFontAutor NAME "Currie" SIZE 000,-011

@ 005,005 SAY "Nome Benef.     :" SIZE 100,010 PIXEL OF oFolder:aDialogs[1] FONT oFontAutor
@ 003,090 MSGET oPes03 VAR cNome PICTURE "@!" SIZE 100,010 PIXEL OF oFolder:aDialogs[1]

@ 005,005 SAY "Matricula       :" SIZE 100,010 PIXEL OF oFolder:aDialogs[2]  FONT oFontAutor
@ 003,090 MSGET oPes04 VAR cMatric PICTURE "@R !!!!.!!!!.!!!!!!-!!.!" SIZE 100,010 PIXEL OF oFolder:aDialogs[2]

@ 005,005 SAY "Nro Guia        :" SIZE 100,010 PIXEL OF oFolder:aDialogs[3]  FONT oFontAutor
@ 003,090 MSGET oPes05 VAR cGuia PICTURE "@!" SIZE 100,010 PIXEL OF oFolder:aDialogs[3]

@ 005,005 SAY "Nro Liberacao   :" PIXEL OF oFolder:aDialogs[4]  FONT oFontAutor
@ 003,090 MSGET oPes06 VAR cNumLib PICTURE	PesqPict("BE1","BE1_NUMAUT") SIZE 100,010 PIXEL OF oFolder:aDialogs[4]

ACTIVATE MSDIALOG oDlg ON INIT Eval( {||enChoiceBar(oDlg,bOK,bCancel,.F.,{}) } ) CENTERED
SET KEY VK_F7 TO
SET KEY VK_F8 TO
SET KEY VK_F9 TO
SET KEY VK_F10 TO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Desativa keys...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Opcao selecionada
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

if nTipo <> 0
   do case
      case nTipo == 1
            nI:= aScan(aMatLin,{|x|  alltrim(cNome)$ alltrim(x[7])  })
      case nTipo == 2
      		cVar:= alltrim(TransForm(cMatric,"@R !!!!.!!!!.!!!!!!-!!.!"))
      		nI  := aScan(aMatLin,{|x| alltrim(x[6]) == cVar })
      case nTipo == 3
      		cVar := strzero(val(cGuia),TamSX3("BD5_NUMERO")[1])
      		nI:= aScan(aMatLin,{|x| alltrim(x[4]) == cVar })
      case nTipo == 4
      		cVar:=alltrim(TransForm(cNumLib,PesqPict("BE1","BE1_NUMAUT")))
      		nI:= aScan(aMatLin,{|x| alltrim(x[5]) == cVar })
   endCase
   If nI == 0
       MsgAlert('Nenhum registro encontrado')
   Else
       oObjGrid:nat:= nI
       oObjGrid:Refresh()
       Eval(oObjGrid:bLDblClick)
       Eval(oObjGrid:BCHANGE)
       oObjGrid:Refresh()
   Endif
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

BCI->(DbSetOrder(nOrdBCI))
return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA498REC³ Autor ³ Everton M. Fernandes	³ Data ³ 06.03.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Movimentacao do Recurso de Glosa                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSA498REC(cSeqB4D)

Local oSize 		:= Nil
Local oDlgRec		:= Nil
Local oGetBDX		:= Nil
Local oPes01		:= Nil

Local oScroll		:= Nil
Local oPanel		:= Nil
Local oGTecla		:= Nil
Local oGLeg	   		:= Nil
Local cTitulo		:= ""
Local cSql			:= ""
Local bOK			:= {|| nOpca := 1,oDlgRec:End() }
Local bCancel		:= {|| oDlgRec:End()}
Local bDblCliIte	:= {||PLSA498ANR(ATRBB4E[oGetB4E:Linha()],@oGetB4E,.F.,.F.),oDlgRec:Refresh()} // Envia o numero do registro do B4E
Local nOpca 		:= 0
Local dDatInt		:= ""
Local aCampos 		:= {}
Local aButtons		:= {}
Local aCabB4E		:= {}
Local aDadB4E		:= {}
Local aTrbB4E		:= {}

//Variáveis de tamanho
Local nLinIni 	:= 0
Local nLinEnd 	:= 0
Local nColIni 	:= 0
Local nColEnd 	:= 0
Local nPosSit		:= 0
Local nPosImg		:= 0
Local nI			:= 0

// Painel cabe'calho
LOCAL oGuia
LOCAL cGuia
LOCAL oMatricula
LOCAL cMatricula
LOCAL oSolic
LOCAL cSolic
LOCAL oSenha
LOCAL cSenha
LOCAL oIdade
LOCAL cIdade
LOCAL oRDA
LOCAL cRDA
LOCAL oDataEve
LOCAL dDataEve
LOCAL oSexo
LOCAL cSexo
LOCAL oCID
LOCAL cCID
LOCAL oDataInt
LOCAL dDataInt
LOCAL oPlano
LOCAL cPlano
LOCAL cChave := ""
LOCAL lRet := .T.
LOCAL nCnt := 0
LOCAL cAliasCab := ""
LOCAL cMsg	:= ""
LOCAL cTipGui	:= ""
LOCAL aAcho	:= {}

PRIVATE aRotina  := menuDef()

DEFAULT cSeqB4D	:= ""

oSize := FwDefSize():New()
oSize:AddObject( "BD5" ,  100, 40, .T., .T. ) // Totalmente dimensionavel
oSize:AddObject( "ATA" ,  100, 10, .T., .T. ) // Totalmente dimensionavel
oSize:AddObject( "LEG" ,  100, 10, .T., .T. ) // Totalmente dimensionavel
oSize:AddObject( "B4E" ,  100, 40, .T., .T. ) // Totalmente dimensionavel
oSize:lProp 	:= .T. // Proporcional
oSize:aMargins 	:= { 0, 0, 0, 0 } // Espaco ao lado dos objetos 0, entre eles 3
oSize:Process() 	   // Dispara os calculos


If Empty(cSeqB4D) //Se vier em branco indica que veio do dig. contas.
	cTipGui := BCI->BCI_TIPGUI
Else
	cTipGui := B4D->B4D_TIPGUI
EndIf

If cTipGui $ '03,05'
	If !Empty(cSeqB4D)
		cChave := B4D->(B4D_OPEMOV+B4D_CODLDP+B4D_CODPEG+B4D_NUMAUT)
	Else
		cChave := BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)
	EndIf
	cChavePEG := BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG)
	cAliasCab := "BE4"
Else
	If !Empty(cSeqB4D)
		cChave := B4D->(B4D_OPEMOV+B4D_CODLDP+B4D_CODPEG+B4D_NUMAUT)
	Else
		cChave := BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO)
	EndIf
	cChavePEG := BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG)
	cAliasCab := "BD5"
EndIf

DbSelectArea("B4D")
B4D->(dbSetorder(5))
B4E->(dbSetorder(3))

If B4D->( MsSeek(xFilial("B4D") + cChave) )
	If !B4E->(MsSeek(xFilial("B4E")+B4D->(B4D_OPEMOV+B4D_CODLDP+B4D_CODPEG+B4D_NUMAUT) ))
		cMsg := STR0070 //"Esta guia foi glosa integralmente. O recurso deve ser incluído pelo Gerenciador de Recurso de Glosa."
	EndIf
ElseIf B4D->( MsSeek(xFilial("B4D") + cChavePEG) )
	cMsg := STR0070 //"Esta PEG foi glosada integralmente. O recurso deve ser incluído pelo Gerenciador de Recurso de Glosa."
Else
	cMsg := STR0071 //"Não existem recursos de glosa disponíveis para esta guia."
EndIf

If !Empty(cMsg)
	MsgAlert(cMsg)
	Return(.F.)
EndIf

//Monta aCols e aHeader da B4E
cCampos :=	"B4E_IMGSTA,B4E_STATUS,B4E_SEQUEN,B4E_CODPAD,B4E_CODPRO,B4E_DESPRO,B4E_VLRGLO,B4E_VLRREC,B4E_VLRACA"
Store Header "B4E" TO aCabB4E For ( alltrim(SX3->X3_CAMPO) $ cCampos )

Store COLS "B4E" TO aDadB4E FROM aCabB4E VETTRAB aTrbB4E While B4E->(B4E_FILIAL+B4E_OPEMOV+B4E_CODLDP+B4E_CODPEG+B4E_NUMAUT) ==;
								  xFilial("B4E")+cChave //For B4D->(B4D_VLRGLO) > 0

DbSelectArea("BEA")
BEA->(DbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
If BEA->(MsSeek(xFilial("BEA")+ B4D->(B4D_OPEMOV+B4D_CODLDP+B4D_CODPEG+B4D_NUMAUT+B4D_ORIMOV) ))
	//Posiciona BA1
	DbSelectArea("BA1")
	BA1->(DbSetOrder(2))//BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
	BA1->(MsSeek(xFilial("BA1")+ &(cAliasCab)->(&(cAliasCab+"_OPEUSR")+&(cAliasCab+"_CODEMP")+&(cAliasCab+"_MATRIC")+;
				&(cAliasCab+"_TIPREG"))))
EndIf

cMatricula := &(cAliasCab)->(&(cAliasCab+"_OPEUSR")+&(cAliasCab+"_CODEMP")+&(cAliasCab+"_MATRIC")+;
				&(cAliasCab+"_TIPREG"))+"-"+&(cAliasCab)->(&(cAliasCab+"_NOMUSR"))

If Len(aDadB4E) == 0
	MsgAlert(STR0072)//"Não foi encontrado nenhum evento para esta guia. "

	Return(.F.)
Endif

For nCnt := 1 to Len(aDadB4E)
	nPosSit := GDFieldPos("B4E_STATUS", aCabB4E)
	nPosImg := GDFieldPos("B4E_IMGSTA", aCabB4E)
	If aDadB4E[nCnt][nPosSit] == SEMRECURSO
		aDadB4E[nCnt][nPosImg] := "BR_BRANCO"

	Elseif aDadB4E[nCnt][nPosSit] == RECPROTOCO
		aDadB4E[nCnt][nPosImg] := "BR_AMARELO"

	Elseif aDadB4E[nCnt][nPosSit] == RECANALISE
		aDadB4E[nCnt][nPosImg] := "BR_LARANJA"

	Elseif aDadB4E[nCnt][nPosSit] == RECAUTORIZ
		aDadB4E[nCnt][nPosImg] := "BR_VERDE"

	Elseif aDadB4E[nCnt][nPosSit] == RECNEGADO
		aDadB4E[nCnt][nPosImg] := "BR_VERMELHO"
	Elseif aDadB4E[nCnt][nPosSit] == RECAUTPARC
		aDadB4E[nCnt][nPosImg] := "BR_PRETO"

	Elseif Empty(aDadB4E[nCnt][nPosSit])
		aDadB4E[nCnt][nPosImg] := "BR_BRANCO"

	Endif
Next

cTitulo:="Recurso de Glosa"  //Recurso de Glosa
DEFINE MSDIALOG oDlgRec TITLE cTitulo FROM oSize:aWindSize[1],oSize:aWindSize[2];
TO oSize:aWindSize[3],oSize:aWindSize[4] of oMainWnd Pixel

nLinIni := oSize:GetDimension("BD5","LININI")
nColIni := oSize:GetDimension("BD5","COLINI")
nLinEnd := oSize:GetDimension("BD5","LINEND")
nColEnd := oSize:GetDimension("BD5","COLEND")

//oScroll := TScrollBox():Create( oDlgRec, nLinIni, nColIni, nLinEnd, nColEnd , .T., .T., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Enchoice...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RegToMemory("B4D",.F.)

Enchoice( "B4D", , 2, , , , /*aAcho*/, {nLinIni,nColIni,nLinEnd,nColEnd}, /*aCpos*/, , , , "AlwaysTrue()", oDlgRec/*oScroll*/)

nLinIni := oSize:GetDimension("ATA","LININI")
nColIni := oSize:GetDimension("ATA","COLINI")
nLinEnd := oSize:GetDimension("ATA","LINEND")
nColEnd := oSize:GetDimension("ATA","COLEND")

oGTecla := TGroup():New(nLinIni,nColIni,nLinEnd,nColEnd,STR0073	, , , ,.T.) //"Teclas de Atalho"
@ nLinIni + 15,nColIni + 10  SAY STR0074 	SIZE 070,020 PIXEL OF oGTecla //"F5 - Incluir Regurso de Glosa"
@ nLinIni + 15,nColIni + 110 SAY STR0075	SIZE 060,020 PIXEL OF oGTecla //"F6 - Analisar Recuso"
@ nLinIni + 15,nColIni + 210  SAY STR0076	SIZE 100,020 PIXEL OF oGTecla //"F7 - Visualizar Histórico"
@ nLinIni + 15,nColIni + 310  SAY STR0077	SIZE 100,020 PIXEL OF oGTecla //"F8 - Reenviar último email"

nLinIni := oSize:GetDimension("LEG","LININI")
nColIni := oSize:GetDimension("LEG","COLINI")
nLinEnd := oSize:GetDimension("LEG","LINEND")
nColEnd := oSize:GetDimension("LEG","COLEND")
//nColIni := nColEnd/2.1
oGLeg := TGroup():New(nLinIni,nColIni,nLinEnd,nColEnd,"Legenda"			, , , ,.T.) // //"Legenda"

@ nLinIni + 15,nColIni + 10 BitMap NAME "BR_BRANCO" SIZE 8, 8 NOBORDER Of  oGLeg PIXEL
@ nLinIni + 15,nColIni + 20 Say STR0078 Of  oGLeg PIXEL // "Sem recurso de Glosa"

@ nLinIni + 15,nColIni + 80 BitMap NAME "BR_AMARELO" SIZE 8, 8 NOBORDER Of  oGLeg PIXEL
@ nLinIni + 15,nColIni + 90 Say STR0079 Of oGLeg PIXEL // "Recurso Protocolado"

@ nLinIni + 15,nColIni + 150 BitMap NAME "BR_LARANJA" SIZE 8, 8 NOBORDER Of  oGLeg PIXEL
@ nLinIni + 15,nColIni + 160 Say STR0080 Of  oGLeg PIXEL // "Recurso em análise"

@ nLinIni + 15,nColIni + 220 BitMap NAME "BR_VERDE" SIZE 8, 8 NOBORDER Of  oGLeg PIXEL
@ nLinIni + 15,nColIni + 230 Say STR0081 Of  oGLeg PIXEL // "Recurso Autorizado"

@ nLinIni + 15,nColIni + 290 BitMap NAME "BR_VERMELHO" SIZE 8, 8 NOBORDER Of  oGLeg PIXEL
@ nLinIni + 15,nColIni + 300 Say STR0082 Of  oGLeg PIXEL //"Recurso Negado"

@ nLinIni + 15,nColIni + 370 BitMap NAME "BR_PRETO" SIZE 8, 8 NOBORDER Of  oGLeg PIXEL
@ nLinIni + 15,nColIni + 380 Say STR0083 Of  oGLeg PIXEL // "Recurso Autorizado Parcial"

nLinIni := oSize:GetDimension("B4E","LININI")
nColIni := oSize:GetDimension("B4E","COLINI")
nLinEnd := oSize:GetDimension("B4E","LINEND")
nColEnd := oSize:GetDimension("B4E","COLEND")

//Cria a getdados
oGetB4E := TPLSBrw():New(nLinIni,nColIni,nColEnd,nLinEnd,nil,oDlgRec,nil,bDblCliIte,nil,nil,nil,.T.,nil,.T.,nil,aCabB4E,aDadB4E,.F.,"B4E",K_Alterar,STR0084,nil,nil,nil,ATRBB4E,nil,nil,nil,nil) //"Recurso de Glosa"
oGetB4E:lAddLine := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura Keys...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey(VK_F5 ,{||PLSA498ANR(ATRBB4E[oGetB4E:Linha()],@oGetB4E,.F.,.T.),oDlgRec:Refresh()})
SetKey(VK_F6 ,{||PLSA498ANR(ATRBB4E[oGetB4E:Linha()],@oGetB4E,.T.,.F.),oDlgRec:Refresh()})
SetKey(VK_F7 ,{||PL498HIS(ATRBB4E[oGetB4E:Linha()] )})
SetKey(VK_F8 ,{||PL498REE(ATRBB4E[oGetB4E:Linha()] )})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlgRec ON INIT Eval({ || EnchoiceBar(oDlgRec,bOk,bCancel,.F.,aButtons) }) CENTERED
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca retorno contido no aRetorno...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET KEY VK_F5 TO
SET KEY VK_F6 TO
SET KEY VK_F7 TO
SET KEY VK_F8 TO
SET KEY VK_F9 TO
SET KEY VK_F10 TO
SET KEY VK_F11 TO
SET KEY VK_F12 TO

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA498ANR³ Autor ³ Everton M. Fernandes	³ Data ³ 06.03.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gravação da Guia do Recurso de Glosa                      	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSA498ANR(NREGB4E, oGetB4E, lParecer,lOpcaoIncluir)

Local lRet 		:= .F.
Local lAlt			:= .F. //Informa se é a passagem de Protocolado para em Análise
//Variáveis usadas na tela
Local oDlgRec		:= Nil
Local oBtnBanco	:= Nil
Local oBtnFechar	:= Nil
Local oBtnSalvar	:= Nil
Local oData		:= Nil
Local oSay1		:= Nil
Local oSay2		:= Nil
Local oSayData	:= Nil
Local oUsuario	:= Nil
Local oJusRda		:= Nil
Local cJusRda		:= ""
Local oObs			:= Nil
Local oSay3		:= Nil
Local oSay4		:= Nil
Local oSay5		:= Nil
Local oSay6		:= Nil
Local oSay7		:= Nil
Local oSay8		:= Nil
Local oSay9		:= Nil
Local oDente		:= Nil
Local oFace		:= Nil
Local oParecer	:= Nil
Local oProc		:= Nil
Local oDtPar		:= Nil
Local oDtAn		:= Nil
Local oBtnAnexa := Nil

Local cProc		:= ""
Local cParecer 	:= "0"
Local cChave

Local dData 		:= Date()
Local dDtPar 		:= StoD("")
Local dDtAn 		:= StoD("")
Local cObs 		:= ""
Local aRet			:= {}
Local cUsuario 	:= __cUserId + " - " + cUserName
Local bSalva		:= {||aRet := PLSAGRVREC(B4E->B4E_OPEMOV,B4E->B4E_CODLDP,B4E->B4E_CODPEG,B4E->B4E_NUMAUT,B4E->B4E_ORIMOV,;
										/*cTipGui*/,B4D->B4D_CODRDA,/*cCodLoc*/,/**/,B4E->B4E_CODPAD,;
										B4E->B4E_CODPRO,/*Regiao*/,/*cFace*/,B4E->B4E_SEQUEN,/*QtdPro*/,;
										/*DatPro*/,B4E->B4E_VLRGLO,nVlrAct,dData,Nil,;
										Nil,Nil,Nil,Nil,B4E->B4E_STATUS,;
										cObs, __cUserId,cParecer,.F.,B4E->B4E_SEQREC,;
										dDtAn, dDtPar,nVlrAct,B4D->B4D_NGLOPE,B4D->B4D_SEQB4D,;
										nVlrRec,"I",,,,;
										cJusRDA ),oDlgRec:End()}
										
Local lRefresh	:=.F.
LOCAL oQtdOri
LOCAL nQtdOri := 0
LOCAL oVlrGlo
LOCAL nVlrGlo := 0
LOCAL oQtdGlo
LOCAL oVlrAct
LOCAL nVlrAct := 0
LOCAL oQtdAct
LOCAL BVOStatus	:= 0 //0=Pendente; 1=Concluído
LOCAL nVlrRec	:= 0
LOCAL oVlrRec

Default NREGB4E 	:= 0
Default lParecer	:= .F.

// Protecao primaria.
If NREGB4E == 0
	// Mensagem de alerta
	Return(.f.)
Endif

// Posiciona o BD6
B4E->(dbGoto(NREGB4E))

// Protecao redundante.
If B4E->(Eof())
	// Mensagem de alerta
	Return(.F.)
Endif

//Guarda a chave para pesquisa no bco de conhecimento
cChave  := B4D->(B4D_FILIAL+B4D_OPEMOV+B4D_ANOAUT+B4D_MESAUT+B4D_NUMAUT)// B4E->(B4E_OPEMOV+B4E_CODLDP+B4E_CODPEG+B4E_NUMAUT+B4E_ORIMOV+B4E_SEQUEN+B4E_CODPAD+B4E_CODPRO+B4E_SEQB4D)
cStatus := B4E->B4E_STATUS

DbSelectArea("BVO")
BVO->(DbSetOrder(1))
If !B4E->B4E_STATUS $ " ,0,4,5" .AND. BVO->(MsSeek(xFilial("BVO") + B4E->(B4E_SEQB4D+B4E_SEQREC+B4E_SEQUEN)))
	nVlrRec := BVO->BVO_VLRREC
Else
	nVlrRec := B4E->B4E_SLDREC
EndIf
nVlrGlo := B4E->B4E_VLRGLO
nVlrAct	:= 0

If lOpcaoIncluir .and. cStatus $ ("1,2,3")//(val(cStatus)>0)
	msgAlert(STR0085+ CRLF + STR0086) //"O evento selecionado já possui" #
	return(.f.)
Endif

//Valida o status para decidir a operaçao a realizar.
If cStatus $ " ,0,4,5" //Sem Recurso

	//---------------------------------------
	// Monta a Dialog para incluir um recurso
	//---------------------------------------
	cTitulo := STR0087  //"Incluir recurso de glosa"

	DEFINE MSDIALOG oDlgRec TITLE cTitulo FROM 0,0 TO 295,400 of oMainWnd Pixel

	@ 008, 009 SAY oSayData PROMPT STR0088 SIZE 053, 007 OF oDlgRec PIXEL //"Data da solicitação"
	@ 016, 009 MSGET oData VAR dData SIZE 057, 010 OF oDlgRec VALID !Empty(dData) PICTURE "@D" PIXEL

	@ 009, 100 SAY oSay1 PROMPT STR0089 SIZE 090, 007 OF oDlgRec PIXEL //"Usuário da solicitação"
	@ 016, 100 MSGET oUsuario VAR cUsuario SIZE 090, 010 OF oDlgRec WHEN .F. PICTURE "@D" PIXEL

	@ 028, 009 SAY oSay8 PROMPT STR0090 SIZE 50, 007 OF oDlgRec PIXEL //"Valor Recursado:"
	@ 035, 009 MSGET oVlrRec VAR nVlrRec SIZE 060, 010 OF oDlgRec WHEN .T. PICTURE X3Picture("BD6_VLRMAN") VALID (nVlrRec > 0 .AND. VldGlosa(B4E->B4E_SLDREC,nVlrRec)) PIXEL

	@ 050, 009 SAY oSay2 PROMPT STR0091 SIZE 033, 007 OF oDlgRec PIXEL //"Observações"
	@ 057, 009 GET oObs VAR cObs OF oDlgRec MULTILINE SIZE 185, 058 HSCROLL PIXEL

	@ 130, 004 BUTTON oBtnBanco  PROMPT STR0092 SIZE 055, 012 OF oDlgRec ACTION Pls498Bco(K_Incluir) PIXEL //"Bco conhecimento"
	@ 130, 064 BUTTON oBtnAnexa  PROMPT STR0093 SIZE 055, 012 OF oDlgRec ACTION PLSDOcs("B4D", B4D->( Recno() ) ,1) PIXEL //"Anexar arquivo"
	@ 130, 123 BUTTON oBtnSalvar PROMPT STR0094 SIZE 037, 012 OF oDlgRec ACTION IIF(PLSA498VLD(.T., cObs, dData,,,,,nVlrRec),eval(bSalva),) PIXEL //"Salvar"
	@ 130, 164 BUTTON oBtnFechar PROMPT STR0095 SIZE 037, 012 OF oDlgRec ACTION oDlgRec:End() PIXEL //"Fechar"

	ACTIVATE MSDIALOG oDlgRec CENTER

ElseIf  cStatus $ "1,2"

	//Inicia as variáveis
	DbSelectArea("BVO")
	BVO->(DbSetOrder(2))
	If BVO->(MsSeek(xFilial("BVO")+B4E->(B4E_OPEMOV+B4E_CODLDP+B4E_CODPEG+B4E_NUMAUT+B4E_SEQUEN+B4E_SEQREC)) )
		dData	:= BVO->BVO_DATREC
		cJusRDA := BVO->BVO_JUSRDA
		cObs	:= BVO->BVO_JUSOPE
		dDtAn	:= IIf( Empty(BVO->BVO_DATRES), Date(), BVO->BVO_DATRES)
		If B4E->B4E_STATUS =="3"
			cParecer := "1"
		ElseIf B4E->B4E_STATUS =="4"
			cParecer := "2"
		Else
			cParecer := "0"
		EndIf
	EndIf

	DbSelectArea("BR8")
	BR8->(DbSetOrder(1))
	If BR8->(MsSeek(xFilial("BR8")+PlsIntPad()+B4E->(B4E_CODPAD+B4E->B4E_CODPRO) ) )
		cProc := BR8->(BR8_CODPAD+BR8_CODPSA) + " - " + BR8->(BR8_DESCRI)
	Else
		cProc := B4E->(B4E_CODPAD+B4E->B4E_CODPRO)
	EndIf

	//Verifica se deve iniciar a análise e
	//Se os campos podem ser alterados.
	If cStatus $ "1" .AND. MsgYesNo( STR0096, STR0097 ) //"Iniciar Analisa do Recurso?" ## "Recurso de Glosa"
		lAlt := .T.
		dDtAn := Date()
	ElseIf cStatus $ "2"
		lAlt := .T.
	Else
		lAlt := .F.
	EndIf

	//Define a Dialog
	DEFINE MSDIALOG oDlgRec TITLE STR0097 FROM 000, 000  TO 490, 595 PIXEL //"Recurso de Glosa"

	@ 007, 005 SAY oSay4 PROMPT STR0099 SIZE 038, 007 OF oDlgRec PIXEL //"Proc. da Guia:"
	@ 017, 005 MSGET oProc VAR cProc SIZE 082, 010 OF oDlgRec WHEN .F. PICTURE "@!" PIXEL

	@ 007, 230 SAY oSay8 PROMPT STR0100 SIZE 50, 007 OF oDlgRec PIXEL //"Valor Recursado:"
	@ 017, 230 MSGET oVlrRec VAR nVlrRec SIZE 060, 010 OF oDlgRec WHEN .F. PICTURE  X3Picture("BD6_VLRMAN") VALID (nVlrRec > 0 .AND. VldGlosa(B4E->B4E_SLDREC,nVlrRec)) PIXEL

	@ 040, 005 SAY oSay1 PROMPT STR0101 SIZE 100, 007 OF oDlgRec PIXEL //"Usuário da Solicitação"
	@ 050, 006 MSGET oUsuario VAR cUsuario SIZE 082, 010 OF oDlgRec WHEN .F. PICTURE "@!" PIXEL

	@ 040, 100 SAY oSayData PROMPT STR0102 SIZE 053, 007 OF oDlgRec PIXEL //"Data da Solicitação"
	@ 050, 100 MSGET oData VAR dData SIZE 050, 010 OF oDlgRec WHEN .F. PICTURE "@D" PIXEL

	@ 040, 165 SAY oSay5 PROMPT STR0103 SIZE 053, 007 OF oDlgRec PIXEL //"Data da Análise"
	@ 050, 165 MSGET oDtAn VAR dDtAn SIZE 050, 010 OF oDlgRec WHEN .F. PICTURE "@D" PIXEL

	@ 040, 230 SAY oSay8 PROMPT STR0104 SIZE 50, 007 OF oDlgRec PIXEL //"Valor Glosado:"
	@ 050, 230 MSGET oVlrGlo VAR nVlrGlo SIZE 060, 010 OF oDlgRec WHEN .F. PICTURE X3Picture("BD6_VLRGLO")  PIXEL

	@ 070, 005 SAY oSay3 PROMPT STR0105 SIZE 025, 007 OF oDlgRec PIXEL//"Parecer"
	@ 080, 005 MSCOMBOBOX oParecer VAR cParecer ITEMS {STR0106,STR0107,STR0108} SIZE 080, 010 OF oDlgRec ;
										WHEN !(BVO->BVO_STATUS $ "3,4") .AND. lAlt ON CHANGE fVldParecer(@cParecer,@dDtPar,@nVlrAct,nVlrRec) PIXEL //"0=Sem Parecer"#"1=Autorizado" #"2=Negado"

	@ 070, 100 SAY oSay7 PROMPT STR0109 SIZE 053, 007 OF oDlgRec PIXEL //"Data do Parecer"
	@ 080, 100 MSGET oDtPar VAR dDtPar SIZE 050, 010 OF oDlgRec WHEN lAlt PICTURE "@D" PIXEL

	@ 070, 165 SAY oSay8 PROMPT STR0110 SIZE 50, 007 OF oDlgRec PIXEL //"Valor Acatado:"
	@ 080, 165 MSGET oVlrAct VAR nVlrAct SIZE 060, 010 OF oDlgRec WHEN cParecer=="1" PICTURE X3Picture("BD6_VLRMAN") VALID (Positivo(nVlrAct) .AND. VldGlosa(nVlrRec,nVlrAct)) PIXEL

	@ 095, 006 SAY oSay9 PROMPT STR0111 SIZE 033, 007 OF oDlgRec PIXEL //"Just. RDA"
	@ 105, 004 GET oJusRDA VAR cJusRDA OF oDlgRec MULTILINE SIZE 280, 035 HSCROLL WHEN .F. PIXEL

	@ 145, 006 SAY oSay2 PROMPT STR0112 SIZE 053, 007 OF oDlgRec PIXEL //"Just. Operadora"
	@ 155, 004 GET oObs VAR cObs OF oDlgRec MULTILINE SIZE 280, 070 HSCROLL WHEN lAlt PIXEL

	@ 230, 005 BUTTON oBtnBanco PROMPT STR0113 SIZE 064, 012 OF oDlgRec ACTION Pls498Bco(IIF(lAlt,K_Incluir, K_Visualizar)) PIXEL
	If lAlt
		@ 230, 074 BUTTON oBtnAnexa PROMPT STR0114 		SIZE 064, 012 OF oDlgRec ACTION PLSDOcs("B4D", B4D->( Recno() ) ,1) PIXEL //"Anexar arquivo"
	EndIf

	If lAlt
		@ 230, 210 BUTTON oBtnSalvar PROMPT STR0094 SIZE 037, 012 OF oDlgRec ;
			ACTION IIF(PLSA498VLD(.F.,cObs, dData, dDtAn, dDtPar, cParecer,,,nVlrAct),eval(bSalva),)  PIXEL //"Salvar"
	EndIf
	@ 230, 250 BUTTON oBtnFechar PROMPT STR0095  SIZE 037, 012 OF oDlgRec ACTION oDlgRec:End() PIXEL //"Fechar"

	ACTIVATE MSDIALOG oDlgRec CENTERED

Endif

If Len(aRet) > 0
	If aRet[1]
		//Atualiza a varivel de controle do Status
		cStatus := aRet[4]
		lRefresh := .T.
	Else
		MsgAlert(aRet[2]) //aRet[2] ==> cCritica
	EndIf

	lRet := aRet[1]
EndIf

//Atualiza o grid e altera as cores das legendas.
If lRefresh
	oGetB4E:FieldPut("B4E_STATUS",cStatus,oGetB4E:Linha())

	PLSATUGRID(@oGetB4E, @oGetB4E:aCols, oGetB4E:aHeader)
EndIf

Return lRet

/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fVldParecer³ Autor ³ Everton M. Fernandes	³ Data ³ 06.03.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida o parecer do recurso. Usado no gatilho do parecer   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fVldParecer(cParecer,dDtPar,nVlrAct,nVlrRec)

nVlrAct := 0
If	cParecer == '0'
	dDtPar := Stod("")
	nVlrAct := 0
Else
	If cParecer == '1'
		dDtPar :=Date()
		nVlrAct:=nVlrRec
	Endif
EndIf

Return

/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSAGRVREC³ Autor ³ Everton M. Fernandes	³ Data ³ 06.03.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gravação do Recurso de Glosa                           	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSAGRVREC(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,;
						cTipGui,cCodRDA,cCodLoc,cCodEsp,cCodPad,;
						cCodPro,cDenReg,cFace,cSequen,cQtdPro,;
						dDatPro,nVlrGlo, nVlrPag,dData,cGuiOpe,;
						cGuiLdp,cGuiPeg,cGuiNum,cGuiTip,cStatus,;
						cObs, cOperador, cParecer, lWeb,cSeqRec,;
						dDtAn, dDtPar,nVlrAct,nGlOpe,cSeqB4D,;
						nVlrRec,cTipRec, lOnline, cNumLotPr,cNumGuiPre,;
						cJusRDA)


Local cSeq			:= "000"
Local lRet			:= .T.
Local lInclui		:= .T.
LOCAL cCritica	:= ""
LOCAL nQtd			:= 0
Local nMax			:= 0
Local aRetGui		:= {}
Local cStatusBVO	:= "0"
Local cStatusB4D	:= ""
Local nAcaPar		:= 0
Local nNeg			:= 0
Local nRec			:= 0
Local nAna			:= 0
Local nApr			:= 0
Local cChave		:= ""
Local lLimit		:= .F.
Local lNoQuest	:= .T.
local cCodCri    	:= ""
local aOnline    	:= nil

DEFAULT cCodOpe	:= ""
DEFAULT cCodLdp	:= ""
DEFAULT cCodPeg	:= ""
DEFAULT cNumero	:= ""
DEFAULT cOriMov	:= ""
DEFAULT cTipGui	:= ""
DEFAULT cCodRDA	:= ""
DEFAULT cCodLoc	:= ""
DEFAULT cCodEsp	:= ""
DEFAULT cCodPad	:= ""
DEFAULT cCodPro	:= ""
DEFAULT cDenReg	:= ""
DEFAULT cFace		:= ""
DEFAULT cSequen	:= "   "
DEFAULT cQtdPro	:= ""
DEFAULT dDatPro	:= ""
DEFAULT nVlrGlo	:= 0
DEFAULT nVlrPag	:= 0
DEFAULT dData		:= StoD("")
DEFAULT dDtAn		:= StoD("")
DEFAULT dDtPar	:= StoD("")
DEFAULT cGuiOpe	:= ""
DEFAULT cGuiLdp	:= ""
DEFAULT cGuiPeg	:= ""
DEFAULT cGuiNum	:= ""
DEFAULT cGuiTip	:= ""
DEFAULT cStatus	:= ""
DEFAULT cObs		:= ""
DEFAULT cJusRDA	:= ""
DEFAULT cOperador	:= ""
DEFAULT cSeqRec	:= "000"
DEFAULT lWeb		:= .F.
DEFAULT lOnline	:= .F.
DEFAULT cParecer	:= ""
DEFAULT cTipRec	:= "I"
DEFAULT cNumLotPr := ""
default cNumGuiPre := ""

DbSelectArea("BVO")
DbSelectArea("B4D")
DbSelectArea("B4E")
B4D->(DbSetOrder(1))	//B4D_FILIAL+B4D_OPEMOV+B4D_CODLDP+B4D_CODPEG+B4D_NUMAUT
B4E->(DbSetOrder(1))	//B4E_FILIAL+B4E_OPEMOV+B4E_ANOAUT+B4E_MESAUT+B4E_NUMAUT+B4E_SEQUEN
BVO->(DbSetOrder(2))	//BVO_FILIAL+BVO_OPEMOV+BVO_CODLDP+BVO_CODPEG+BVO_NUMAUT+BVO_SEQUEN+BVO_SEQREC

// Retiro caracteres que causam problemas no portal
cJusRDA := StrTran(StrTran(StrTran(StrTran(cJusRDA, "}", ")"),"{", "("),Chr(13)+Chr(10), " / "),Chr(13), " ")
cObs := StrTran(StrTran(StrTran(StrTran(cObs, "}", ")"),"{", "("),Chr(13)+Chr(10), " / "),Chr(13), " ")

If Empty(cSeqB4D) .OR. !BVO->(MsSeek(xFilial("BVO")+cCodOpe+cCodLdp+cCodPeg+cNumero+cSequen))
	// Não Existe recurso cadastrado.
	lInclui := .T.
	cStatus := "1"
	cSeq := ProxSeq(cSeqB4D)

Else
	If cStatus $ "5,4,0, "  .OR. (lOnline)//Sem Recurso

		//Seleciona a sequencia
		While !BVO->(EOF()) .AND. ;
				alltrim(BVO->(BVO_FILIAL+BVO_OPEMOV+BVO_CODLDP+BVO_CODPEG+BVO_NUMAUT+BVO_SEQUEN)) == ;
				alltrim(xFilial("BVO")+cCodOpe+cCodLdp+cCodPeg+cNumero+cSequen)

			If BVO->BVO_STATUS == "0"
				cCritica := STR0115 //"Este evento já possui um recurso protocolado aguardando analise."
				If lOnline
					cCodCri := "2904"
					cCritica := Posicione("BTQ", 1, xFilial("BTQ")+"382904", "BTQ_DESTER")
				EndIf
			Endif

			//Verifica se existem outros recursos em aberto.
			If !Empty(cCritica)
				lRet := .F.
				Exit
			EndIf

			BVO->(DbSkip())
		EndDo

		If lRet
			DbSelectArea("BA0")
			BA0->(DbSetOrder(1))
			If BA0->( MsSeek(xFilial("BA0")+ PlsIntPad() ) )
				nMax := BA0->BA0_MAXRG
			EndIf

			//Posicionar na B4D ou B4E, de acordo com o tipo.
			//Tenta posicionar na B4E (Itens) caso o recurso seja por item e exista exista registros na B4E.
			If B4D->B4D_OBJREC == "2" .and. B4E->(MsSeek(xFilial("B4E")+cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov+cSequen))
				nQtd := B4E->B4E_QTDIRP
			Else
				nQtd := B4D->B4D_QTDIRP
			EndIf

			If nMax > 0 .and. nQtd >= nMax
				If lOnline
					cCodCri := BA0->BA0_CRILIM
					cCritica := Posicione("BTQ", 1, xFilial("BTQ")+BA0->BA0_TABLIM+BA0->BA0_CRILIM, "BTQ_DESTER")
					lRet := .F.
				ElseIf !MsgYesNo(STR0116)//"O limite de tentativas de recurso dessa glosa já foi atingido, deseja continuar mesmo assim?"
					cCritica := STR0117 //"Limite de tentativas de recurso atingido!"
					lRet := .F.
				EndIf
			ElseIf BA0->BA0_PRZREC > 0 .AND. Empty(cCritica) .AND. B4D->B4D_DATSOL < (dDataBase - BA0->BA0_PRZREC)// Valido prazo maximo para recurso
				If lOnline
					cCodCri := BA0->BA0_CRIPRZ
					cCritica := Posicione("BTQ", 1, xFilial("BTQ")+BA0->BA0_TABPRZ+BA0->BA0_CRIPRZ, "BTQ_DESTER")
					lRet := .F.
				Else
					cCritica := STR0118 //"O prazo limite para recurso dessa glosa já foi atingido! "
					lRet := .F.
				EndIf
			Else

				cSeq := ProxSeq(cSeqB4D)
				cStatus := "1"
				lInclui := .T.

			EndIf

		EndIf

	Elseif cStatus $ "1" .AND. (!lWeb .OR. lOnline) // Protocolado e não pode ser da Web

		cSeq := cSeqRec
	 	//Permite gravar e altera o status.
		lRet := .T.
		lInclui := .F.
		//Analisa o parecer
		If cParecer == '0' //Sem Parecer

			cStatus := "2"
			cStatusBVO := "0"

		ElseIf cParecer ==	'1' //Autorizado

			//Guarda o status aprovado
			If nVlrRec > nVlrPag
				cStatus := "5" //Acatado parcial
				cStatusBVO := "1"
			Else
				cStatus := "3" //Acatado Total
				cStatusBVO := "1"
			EndIf

			//Gera a nova guia do recurso, a função já realiza o tratamento para PEG, GUIA ou PROCEDIMENTO
			if(lOnline)
				aRetGui := PLS498CPG(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec)
			else
				MsAguarde({|| aRetGui := PLS498CPG(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec)},;
				"", STR0119, .T.) //"Gerando nova movimentação..."
			endif

			If !aRetGui[1]
				lRet := .F.
				cCritica := aRetGui[2]
			EndIf

		ElseIf cParecer ==	'2'//Negado

			cStatus := "4"
			cStatusBVO := "1"

		EndIf

	Elseif cStatus $ "2" //Em análise

		cSeq := cSeqRec

		//Analisa o parecer
		If cParecer == '0' //Sem Parecer

			cStatus := "2" // Continua em analise.
			cStatusBVO := "0"

		ElseIf cParecer ==	'1' //Autorizado

			//MSGALERT("GUIA GERADA...")
			//Gera a nova guia do recurso, a função já realiza o tratamento para PEG, GUIA ou PROCEDIMENTO
			//PLS498CPG(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec)
			if (lOnline)
				aRetGui := PLS498CPG(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec)
			else
				MsAguarde({|| aRetGui := PLS498CPG (cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec)},;
				"", STR0119, .F./*.T.*/) //"Gerando nova movimentação..."
			endIf
			//Guarda o status aprovado
			If aRetGui[1]
				If nVlrRec > nVlrPag
					cStatus := "5" //Acatado parcial
					cStatusBVO := "1"
				Else
					cStatus := "3" //Acatado Total
					cStatusBVO := "1"
				EndIf
			Else
				lRet := .F.
				cCritica := aRetGui[2]
			EndIf

		Else//Negado
			cStatus := "4"
			cStatusBVO := "1"
		EndIf

		lRet := .T.
		lInclui := .F.

	Elseif cStatus $ "3" // Autorizado
		lRet := .F.

	Endif
Endif

If lRet

	//Se não for inclusão, posiciona no reg a alterar
	If !lInclui
		BVO->(MsSeek(xFilial("BVO")+cCodOpe+cCodLdp+cCodPeg+cNumero+cSequen+cSeqRec ))
	EndIf

	Begin Transaction
	//Grava os dados do recurso de glosa
		PLRGGRVH(cSeqB4D, cObs, If(lInclui,nVlrRec,nVlrPag) , cCodPad, cCodPro,;
				cSequen, , , If(lInclui,"",cSeq),cCodOpe,;
				cCodLdp,cCodPeg,cNumero,nGlOpe,cTipRec != "I",;
				cParecer, cNumLotPr, cNumGuiPre, B4D->B4D_CODRDA,lInclui,;
				cJusRDA)

		If cTipRec == "I"
			//Grava o status do recurso na B4D e BDE
			DbSelectArea("B4E")
			B4E->(DbSetOrder(3))
			If B4E->(MsSeek(xFilial("B4E")+cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov+cSequen))
				B4E->(RecLock("B4E",.F.))
				B4E->B4E_STATUS  := cStatus
				B4E->B4E_SEQREC  := cSeq
				B4E->B4E_VLRREC  := nVlrRec
				If cParecer == "2"
					B4E->B4E_JUSOPE  := cObs //Replace(cObs
				EndIf
				If cStatusBVO == "0"
					B4E->B4E_SLDREC  := nVlrRec
					if lInclui
						B4E->B4E_QTDIRP  := B4E->B4E_QTDIRP++
					endIf
				Else
					B4E->B4E_SLDREC  := B4E->B4E_SLDREC - nVlrPag
				EndIf
				B4E->B4E_VLRACA  += nVlrPag
				B4E->(MsUnlock())

				B4D->(RecLock("B4D",.F.))
				B4D->B4D_TOTACA += nVlrPag
				B4D->B4D_DATREC := dData
				//B4D->B4D_STATUS	:= cStatusB4D // atualizo o status depois do Begin tran
				B4D->B4D_SEQREC	:= cSeq
				B4D->(MsUnlock())
			EndIf
		ElseIf cTipRec $ "G,P"
			B4D->(RecLock("B4D",.F.))
			B4D->B4D_TOTACA += nVlrPag
			if lInclui
				B4D->B4D_QTDIRP := B4D->B4D_QTDIRP++
			endIf
			B4D->B4D_DATREC := dData
			B4D->(MsUnlock())
		EndIf

	End Transaction
	// Atualizo o status da B4D apos as alterações nos itens
	PAtuStB4D(cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov, cTipRec, cSeqB4D, dData, cCodPeg)

	If !BVO->(Eof())
		PLS498EML (cStatus, BVO->(Recno()))
	Endif

EndIf

Return {lRet,cCritica,BVO->BVO_SEQREC,cStatus,cCodCri, Iif(BVO->(FieldPos("BVO_ENVXML")) > 0, BVO->BVO_ENVXML, '')}


Static Function ProxSeq(cSeqB4D)

Local cSeqRec := ""
DEFAULT cSeqB4D := ""

//	PRÓXIMO NÚMERO DE SEQUÊNCIA DISPONÍVEL
BVO->(DbSetOrder(1))
IF BVO->(MsSeek(xFilial("BVO") + cSeqB4D)) // existe sequência do recurso
	WHILE !BVO->(EOF()) .AND. XFILIAL("B4D") + cSeqB4D == BVO->(BVO_FILIAL + BVO_SEQB4D)
		cSeqRec := BVO->BVO_SEQREC
		BVO->(DBSKIP())
	ENDDO
ELSE
	cSeqRec := REPLICATE("0", LEN(BVO->BVO_SEQREC))
ENDIF

cSeqRec := Soma1(cSeqRec)


Return cSeqRec


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSATUGRID³ Autor ³ Everton M. Fernandes	³ Data ³ 06.03.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza o grid da B4E				                      	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PLSATUGRID(oGrid, aDados, aCab)

Local lRet 	:= .T.
Local nPosSit := 0
Local nPosImg := 0
Local nI		:= 0

Default aDados := {}

nPosSit := GDFieldPos("B4E_STATUS", aCab)
nPosImg := GDFieldPos("B4E_IMGSTA", aCab)
If nPosSit > 0 .AND. nPosImg > 0
	For nI:=1 to len(aDados)
		If aDados[nI][nPosSit] $ RECBRANCO + "," + SEMRECURSO
			aDados[nI][nPosImg] := "BR_BRANCO"

		Elseif aDados[nI][nPosSit] $ RECPROTOCO
			aDados[nI][nPosImg] := "BR_AMARELO"

		Elseif aDados[nI][nPosSit] $ RECANALISE
			aDados[nI][nPosImg] := "BR_LARANJA"

		Elseif aDados[nI][nPosSit] $ RECAUTORIZ
			aDados[nI][nPosImg] := "BR_VERDE"

		Elseif aDados[nI][nPosSit] $ RECNEGADO
			aDados[nI][nPosImg] := "BR_VERMELHO"

		Elseif aDados[nI][nPosSit] $ RECAUTPARC
			aDados[nI][nPosImg] := "BR_PRETO"
		Endif

	Next i
EndIf
If ValType(oGrid) <> 'U'
	oGrid:ForceRefresh()
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA498VLD³ Autor ³ Everton M. Fernandes	³ Data ³ 06.03.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a gravaçao do parecer do Recurso de Glosa          	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSA498VLD(lInclui, cObs, dData, dDtAn, dDtPar,;
						cParecer,lReembolso, nVlrRec, nVlrAct)

Local cCritica		:= ""
Local lRet			:= .T.
Local lEnvEmail   := GetNewPar("MV_PLEMAIG",.T.)

DEFAULT cObs		:= ""
DEFAULT dData		:= StoD("")
DEFAULT dDtAn		:= StoD("")
DEFAULT dDtPar		:= StoD("")
DEFAULT cParecer	:= "0"
DEFAULT lReembolso  := .F.
DEFAULT nVlrAct	:= 0

If cParecer <> "0"
	If MsgYesNo(STR0120 + ' "' + IIf (cParecer =="1", "Aprovado", "Negado") + '". ' + STR0121) //"O parecer informado foi"##"Confirma o parecer?"
		If cParecer != "2" .and. nVlrAct <=0
			cCritica := STR0122 //"O valor acatado deve ser maior que zero."
			lRet := .F.
		ElseIf !lReembolso
			If lEnvEmail
				If !MsgYesNo(STR0123 + Chr(13) + Chr(10) +;
				  			  STR0124 + Chr(13) + Chr(10) +;
				  			  STR0125) //"Deseja enviar o email para o prestador informando o parecer?" ## "O email será tratado como um documento. Em caso de dúvida, cancele" ##" a operação e realize novamente a análise."

					cCritica := STR0126//"Operação cancelada pelo operador."
					lRet := .F.
				EndIf
			Endif
		Endif
	Else
		cCritica := STR0126//"Operação cancelada pelo operador."
		lRet := .F.
	EndIF
EndIf

If Empty(cObs)
	cCritica := STR0127 //"Preencha o campo Observação."
	lRet := .F.
EndIf
If Empty(dDATA)
	cCritica := STR0128 // "Preencha o campo Data da Solicitação."
	lRet := .F.
EndIf
If lInclui .AND. nVlrRec <= 0
	cCritica := STR0129 //"O valor recursado deve ser maior que Zero."
	lRet := .F.
EndIf

//Se for a tela de análise valida os campos específicos.
If lRet .AND. !lInclui
	If Empty(dDtAn)
		cCritica := STR0130 //"Preencha o campo Data de Análise."
		lRet := .F.
	EndIf
	If lRet .AND. cParecer <> "0" .AND. Empty(dDtPar)
		cCritica := STR0131 //"Preencha o campo Data do Parecer."
		lRet := .F.
	EndIf

	If lRet .AND. dData > dDtAn
		cCritica := STR0132 + Chr(13) + Chr(10) + STR0133 //"A data de Análise deve ser maior ou igual a " ##"data da Solicitação"
		lRet := .F.
	EndIf

	If lRet .AND. cParecer <> "0" .AND. dDtAn > dDtPar
		cCritica := STR0134 + Chr(13) + Chr(10) + STR0135 //"A data do Parecer deve ser maior ou igual a " ##"data de Análise"
		lRet := .F.
	EndIf

	If lRet .AND. cParecer <> "0" .AND. dData > dDtPar
		cCritica := STR0136 + Chr(13) + Chr(10) +  STR0137//"A data do Parecer deve ser maior ou igual a "##"data da Solicitação"
		lRet := .F.
	EndIf

	If lRet .AND. cParecer == "0" .AND. !Empty(dDtPar)
		cCritica := STR0138 + Chr(13) + Chr(10) +;
					 STR0139 + Chr(13) + Chr(10) + ;
					 STR0140 //"A data do Parecer foi preenchida. "## "Informe um parecer ou remova a " ## "data informada."
		lRet := .F.
	EndIf

EndIf
If !Empty(cCritica)
	MsgAlert(cCritica)
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³Pls498Bco³ Autor ³ Henry Fila             ³ Data ³ 18.05.06 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Banco de conhecimento dos itens                            ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ Pls498Bco()                                                ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³          ³      ³             ³                                       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Pls498Bco(nOpc, cAlias)
Default nOpc	:= 1
DEFAULT cAlias	:= "B4D"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Ativa o banco de conhecimento
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
lRet := MsDocument( cAlias, &(cAlias)->( Recno() ) ,nOpc)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL498HIS ³ Autor ³ Everton M. Fernandes	³ Data ³ 29.02.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exibe o Histórico do recurso								    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PL498HIS(NREGB4E)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nOpca		:= 0
LOCAL nI			:= 0
LOCAL nLarg		:= 0
LOCAL nAlt			:= 0
LOCAL nLeft		:= 0
LOCAL nTop			:= 0
LOCAL nBottom		:= 0
LOCAL oObs
LOCAL oMemo
LOCAL cChave	:= ""
LOCAL cObs		:= ""
LOCAL cTexto	:= ""
LOCAL oDlg
LOCAL oFontNum
LOCAL oFontAutor
LOCAL oFontTit
LOCAL oGet
LOCAL aPosObj	:= {}
LOCAL aObjects	:= {}
LOCAL aSize		:= {}
LOCAL aPGet		:= {}
LOCAL aInfo		:= {}
LOCAL aReg			:= {}
LOCAL aButton		:= {}
LOCAL aAlter		:= {}
LOCAL aBVOHeader	:= {}
LOCAL aBVOCols	:= {}
LOCAL aAcho		:= {}
lOCAL NUDADOS		:= 0
LOCAL bOK			:= {|| nOpca := 1,oDlg:End(),oDlg:End(),.F.  }
LOCAL bCancel		:= {|| oDlg:End()}

PRIVATE oSay
PRIVATE cCadastro:= STR0003  //"Autorização de reembolso"

DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-012 BOLD

DEFAULT NREGB4E := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aCols e aHeader...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "BVO"  TO aBVOHeader For .T.

// Protecao primaria.
If NREGB4E == 0
	// Mensagem de alerta
	Return(.f.)
Endif

// Posiciona o B4E
B4E->(dbGoto(NREGB4E))

// Protecao redundante.
If B4E->(Eof())
	// Mensagem de alerta
	Return(.F.)
Endif

dbSelectArea("BVO")
BVO->(DbSetOrder(1))

If BVO->(MsSeek(xFilial("BVO")+B4E->(B4E_SEQB4D)) )

	Store COLS "BVO" TO aBVOCols FROM aBVOHeader While BVO->(BVO_FILIAL+BVO_SEQB4D) == xFilial("BVO")+B4E->(B4E_SEQB4D)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta tamanho dos objetos.                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize()
	AAdd( aObjects, { 010, 050, .T., .F. } )
	AAdd( aObjects, { 010, 100, .T., .T. } )

	aInfo := { aSize[1],aSize[2],aSize[3],aSize[4], 5, 5 }
	aPosObj := MsObjSize( aInfo, aObjects )


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Dialogo...                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg TITLE "Recurso de Glosa" FROM aSize[7],0 To aSize[6],aSize[5] OF GetWndDefault() Pixel //"Recurso de Glosa"
	DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Enchoice...                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aAcho,"B4E_OPEMOV")
	aAdd(aAcho,"B4E_CODLDP")
	aAdd(aAcho,"B4E_CODPEG")
	aAdd(aAcho,"B4E_NUMAUT")
	aAdd(aAcho,"B4E_VLRGLO")
	aAdd(aAcho, "NOUSER")

	RegToMemory("B4E",.F.)

	Enchoice( "B4E", , 2, , , , aAcho, aPosObj[1], {}, , , , "AlwaysTrue()", oDlg)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//Ajusta a posiçao e tamanho do Get
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	nLarg 		:= aPosObj[2,4]*0.8
	nTop 		:= aPosObj[2,1]
	nLeft 		:= aPosObj[2,2]
	nBottom	:= aPosObj[2,3]

	oGet := MSNewGetDados():New(nTop, nLeft, nBottom, nLarg, /*[nStyle]*/, "AlwaysTrue()", "AlwaysTrue()", "" , {}, 0, 9999, "AlwaysTrue()", "AlwaysTrue()", "AlwaysTrue()", oDlg, aBVOHeader, aBVOCols, , "" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//Ajusta a posiçao e tamanho do MEMO
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	nLeft += nLarg
	nLarg := aPosObj[2,4] * 0.19
	nBottom *= 0.80

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//Inicializa a variável do Memo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	cTexto := "Justificativa do prestador: " + BVO->BVO_JUSRDA + CRLF + CRLF + "Justificativa da operadora: " + BVO->BVO_JUSOPE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//Cria o Memo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	@ nTop, nLeft Get oMemo Var cTexto Memo When .F. Size nLarg, nBottom Of oDlg Pixel

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//Seta a função para alterar dinâmicamente o Memo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	oGet:bChange  := {||PLBVOCNG(@cTexto, oMemo, oGet)}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa o Dialogo...                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACTIVATE MSDIALOG oDlg ON INIT Eval({ || EnchoiceBar(oDlg,bOk,bCancel,.F.,aButton)  })
Else
	MsgAlert("Não existem recursos para este procedimento!")
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLBVOCNG ³ Autor ³ Everton M. Fernandes	³ Data ³ 29.02.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exibe as observações no memo   							    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLBVOCNG(cTexto, oObj, oGet)
LOCAL nPosRDA := GDFieldPos("BVO_JUSRDA",oGet:aHeader)
LOCAL nPosOPE := GDFieldPos("BVO_JUSOPE",oGet:aHeader)

If ValType(oObj) <> 'U'
	cTexto := STR0141 + oGet:aCols[oGet:nAt][nPosRDA] + CRLF +;
				STR0142 + oGet:aCols[oGet:nAt][nPosOPE] //"Justificativa do prestador: "##"Justificativa da operadora: "
	oObj:Refresh()
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA498GUI³ Autor ³ Everton M. Fernandes	³ Data ³ 06.03.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gravação da Guia do Recurso de Glosa                      	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSA498GUI(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,;
						cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec,lRecursada,;
						cCodOpeRC,cCodLdpRC,cCodPegRC,cNumeroRC,cOriMovRC)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL aHeader 	:= {}
LOCAL aCols   	:= {}
LOCAL aVetTrab	:= {}
LOCAL aRet    	:= {.F.,""}
LOCAL aRetGrv 	:= {}
LOCAL aDadBEA 	:= {}

LOCAL lRdaOK  	:= .F.

LOCAL cRet			:= ""

// Variavel define se a guia da marcacao de consultas sera gerada bloqueada ou nao.
LOCAL lBlqMov 	:= .F.// (GetNewPar("MV_PLSBGMC","1")=='1')
LOCAL cRecBD5 	:= ""
LOCAL cRecBEA 	:= ""
LOCAL cChave	 	:= ""
LOCAL cCodUsr		:= ""
LOCAL cRCCodLDP     := GetNewPar("MV_PLCLDRC","0010")
LOCAL cSQL
LOCAL cFilBD6    := xFilial("BD6")
LOCAL cFilB4D    := xFilial("B4D")
LOCAL cFilB4E    := xFilial("B4E")
LOCAL cFilBVO    := xFilial("BVO")
LOCAL cB4DName   := B4D->(RetSQLName("B4D"))
LOCAL cB4EName   := B4D->(RetSQLName("B4E"))
LOCAL cBVOName   := BVO->(RetSQLName("BVO"))
LOCAL cFilBD5    := xFilial("BD5")
LOCAL cFilBD7    := xFilial("BD7")
LOCAL cBD5Name   := BD6->(RetSQLName("BD5"))
LOCAL lCheckGui
LOCAL nForY
LOCAL nQtdPro
LOCAL dDatPro
LOCAL nForCpo

LOCAL aAreaBE4	:= BE4->(GetArea())
LOCAL aAreaBD5	:= BD5->(GetArea())
LOCAL aAreaBD6	:= BD6->(GetArea())
LOCAL aAreaBD7	:= BD7->(GetArea())
LOCAL aAreaBCI	:= BCI->(GetArea())
LOCAL aRetRC 		:= {}


PRIVATE aDadUsr 	:= {}
PRIVATE aDadRda 	:= {}
PRIVATE aRetAux 	:= {}

DEFAULT cCodPad	:= ""
DEFAULT cCodPro	:= ""
DEFAULT cCodOpe	:= ""
DEFAULT cCodLdp	:= ""
DEFAULT cCodPeg	:= ""
DEFAULT cNumero	:= ""
DEFAULT cOriMov	:= ""
DEFAULT cSequen	:= ""
DEFAULT dDtPar	:= dDataBase
DEFAULT lRecursada := .F.
DEFAULT cCodOpeRC	:= ""
DEFAULT cCodLdpRC	:= ""
DEFAULT cCodPegRC	:= ""
DEFAULT cNumeroRC	:= ""
DEFAULT cOriMovRC	:= ""
DEFAULT cTipRec	:= ""
DEFAULT lRecursada := .F.
If !lRecursada
	If cTipRec == "I"
		//se pelo menos um evento desta [guia] ja foi recursado nao guia uma guia nova e sim somente o novo evento
		cSQL := "SELECT B4E_SEQREC, B4E_OPEMOV, B4E_CODLDP, B4E_CODPEG, B4E_NUMAUT,B4E_ORIMOV FROM "+cB4EName+" WHERE "
		cSQL += "B4E_FILIAL = '"+cFilB4E+"' AND "
		cSQL += "B4E_OPEMOV = '"+cCodOpe+"' AND "
		cSQL += "B4E_CODLDP = '"+cCodLdp+"' AND "
		cSQL += "B4E_CODPEG = '"+cCodPeg+"' AND "
		cSQL += "B4E_NUMAUT = '"+cNumero+"' AND "
		cSQL += "B4E_ORIMOV = '"+cOriMov+"' AND "
		cSQL += "(B4E_STATUS = '3' OR B4E_STATUS = '5')  AND "
		cSQL += "D_E_L_E_T_ = ' '"
		/*cSQL += "("
			cSQL += "BD6_SEQUEN <> '"+cSequen+"' OR BD6_SEQUEN = ''"
		cSQL += ") AND "*/

	Else
			//se pelo menos um evento desta [guia] ja foi recursado nao guia uma guia nova e sim somente o novo evento
			cSQL := "SELECT B4D_SEQREC, B4D_OPEMOV, B4D_CODLDP, B4D_CODPEG, B4D_NUMAUT,B4D_ORIMOV FROM "+cB4DName+" WHERE "
			cSQL += "B4D_FILIAL = '"+cFilB4D+"' AND "
			cSQL += "B4D_OPEMOV = '"+cCodOpe+"' AND "
			cSQL += "B4D_CODLDP = '"+cCodLdp+"' AND "
			cSQL += "B4D_CODPEG = '"+cCodPeg+"' AND "
			cSQL += "("
				cSQL += "B4D_NUMAUT = '"+cNumero+"' OR B4D_NUMAUT = ''"
			cSQL += ") AND "
			cSQL += "B4D_ORIMOV = '"+cOriMov+"' AND "
			cSQL += "D_E_L_E_T_ = ' ' AND "
			/*cSQL += "("
				cSQL += "BD6_SEQUEN <> '"+cSequen+"' OR BD6_SEQUEN = ''"
			cSQL += ") AND "*/
			cSQL += "( B4D_STATUS = '3' OR B4D_STATUS = '5') "

	EndIf

	PLSQuery(cSQL,"TrbB4DRC")
	If ! TrbB4DRC->(Eof())
	   lRecursada := .T.
	ElseIf cTipRec == "I"
		TrbB4DRC->(DbCloseArea())
		//se pelo menos um evento desta [guia] ja foi recursado nao guia uma guia nova e sim somente o novo evento
		cSQL := "SELECT BVO_SEQREC, BVO_OPEMOV, BVO_CODLDP, BVO_CODPEG, BVO_NUMAUT FROM "+cBVOName+" WHERE "
		cSQL += "BVO_FILIAL = '"+cFilBVO+"' AND "
		cSQL += "BVO_OPEMOV = '"+cCodOpe+"' AND "
		cSQL += "BVO_CODLDP = '"+cCodLdp+"' AND "
		cSQL += "BVO_CODPEG = '"+cCodPeg+"' AND "
		cSQL += "BVO_NUMAUT = '"+cNumero+"' AND "
		//cSQL += "BVO_ORIMOV = '"+cOriMov+"' AND "
		cSQL += "BVO_VLRACA > 0  AND "
		cSQL += "D_E_L_E_T_ = ' '"

		PLSQuery(cSQL,"TrbB4DRC")

		If ! TrbB4DRC->(Eof())
	   		lRecursada := .T.
	   EndIf
	Endif
	TrbB4DRC->(DbCloseArea())

	If lRecursada //buscar a nova guia gerada pelo bd5_guiori
	   cSQL := "SELECT BD5_CODOPE, BD5_CODLDP, BD5_CODPEG, BD5_NUMERO,BD5_ORIMOV FROM "+cBD5Name+" WHERE "
	   cSQL += "BD5_FILIAL = '"+cFilBD5+"' AND "
	   cSQL += "BD5_GUIORI = '"+cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov+"' AND "
	   cSQL += "BD5_SITUAC = '1' AND BD5_FASE <> '4' AND "
	   cSQL += "D_E_L_E_T_ = ' ' "
	   PLSQuery(cSQL,"TrbBD5RC")
	   If TrbBD5RC->(Eof())
	   		lRecursada := .F.
	   Else
		   cCodOpeRC  := TrbBD5RC->BD5_CODOPE
		   cCodLdpRC  := TrbBD5RC->BD5_CODLDP
		   cCodPegRC  := TrbBD5RC->BD5_CODPEG
		   cNumeroRC  := TrbBD5RC->BD5_NUMERO
		   cOriMovRC  := TrbBD5RC->BD5_ORIMOV
		EndIf
	   TrbBD5RC->(DbCloseArea())
	Endif
EndIf
//Chave de busca da BD6
cChave := cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov+cSequen+cCodPad+cCodPro

cCodUsr := BD6->(BD6_CODOPE+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Produto																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodPro := cCodPro+Space(16-Len(cCodPro))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no codigo do procedimento...                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BR8->(DbSetOrder(1))
If ! BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro))
   aRet := {.F.,"2"}
   Return(aRet)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados do usuario...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDadUsr := PLSDADUSR(cCodUsr,"1",.F.,dDataBase,cCodPad,cCodPro)

If ! aDadUsr[1]
   aRet := {.F.,"3"}
   Return(aRet)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados da rda...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDadRDA := PLSDADRDA(BD6->BD6_CODOPE,BD6->BD6_CODRDA,"1",dDataBase,Subs(BD6->BD6_CODLOC,1,3),BD6->BD6_CODESP)

lRDAOK := aDadRda[1]

If ! lRDAOK
   PLSMOVCRI("3",{},aDadRDA[2])
   aRet := {.F.,"0"}
   Return(aRet)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta calendario de pagamento...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetAux := PLSXVLDCAL(BD6->BD6_DATPRO,BD6->BD6_CODOPE,.T.,"","")

If ! aRetAux[1]
   aRet := {.F.,"5"}
   Return(aRet)
Endif

nQtdPro := 1//BD6->BD6_QTDPRO
nVlrApr := BD6->BD6_VLRAPR
dDatPro := BD6->BD6_DATPRO

If ! lRecursada
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o aHeader com os dados do item da consulta....                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(2))
	SX3->(MsSeek("BE2_CODPAD"))
	aadd(aHeader,{trim(X3TITULO()),SX3->X3_CAMPO,;
	              SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,;
	              SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})

	SX3->(MsSeek("BE2_CODPRO"))
	aadd(aHeader,{trim(X3TITULO()),SX3->X3_CAMPO,;
	              SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,;
	              SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})

	SX3->(MsSeek("BE2_DESPRO"))
	aadd(aHeader,{trim(X3TITULO()),SX3->X3_CAMPO,;
	              SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,;
	              SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})

	SX3->(MsSeek("BE2_QTDPRO"))
	aadd(aHeader,{trim(X3TITULO()),SX3->X3_CAMPO,;
	              SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,;
	              SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})

	SX3->(MsSeek("BE2_SEQUEN"))
	aadd(aHeader,{trim(X3TITULO()),SX3->X3_CAMPO,;
	              SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,;
	              SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})

	SX3->(MsSeek("BE2_STATUS"))
	aadd(aHeader,{trim(X3TITULO()),SX3->X3_CAMPO,;
	              SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,;
	              SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})

	SX3->(MsSeek("BE2_NIVAUT"))
	aadd(aHeader,{trim(X3TITULO()),SX3->X3_CAMPO,;
	              SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,;
	              SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})

	SX3->(MsSeek("BE2_CHVNIV"))
	aadd(aHeader,{trim(X3TITULO()),SX3->X3_CAMPO,;
	              SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,;
	              SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})

	SX3->(MsSeek("BE2_VLRAPR"))
	aadd(aHeader,{trim(X3TITULO()),SX3->X3_CAMPO,;
	              SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,;
	              SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT})

	aRetNiv := PLSAUTPDIR(BD6->BD6_CODOPE,cCodUsr,cCodPad,cCodPro,aDadUsr,BD6->BD6_DATPRO,,,aDadRDA,.F.,,1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o aCols baseado no aHeader...                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aCols,{cCodPad,cCodPro,BR8->BR8_DESCRI,nQtdPro,"001","1",aRetNiv[3],aRetNiv[4],nVlrAct,.F.})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava demais campos...                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


	aadd(aVetTrab,0)

	    aadd(aDadBEA,{"BEA_ORIMOV",	"1"})
	    aadd(aDadBEA,{"BEA_OPEMOV",	BD6->BD6_CODOPE})
	    aadd(aDadBEA,{"BEA_REGEXE",	BD6->BD6_REGEXE})
	    aadd(aDadBEA,{"BEA_CANCEL",	"0"})

	    aadd(aDadBEA,{"BEA_CID",BD6->BD6_CID})
	    aadd(aDadBEA,{"BEA_DESCID",Posicione("BA9",1,xFilial("BA9")+BD6->BD6_CID,"BA9_DOENCA")})
	    aadd(aDadBEA,{"BEA_MATVID",BD6->BD6_MATVID})

	    aadd(aDadBEA,{"BEA_SIGLA",BD6->BD6_SIGLA})
	    aadd(aDadBEA,{"BEA_ESTSOL",BD6->BD6_ESTSOL})
	    aadd(aDadBEA,{"BEA_REGSOL",BD6->BD6_REGSOL})
	    aadd(aDadBEA,{"BEA_NOMSOL",BD6->BD6_NOMSOL})
	    aadd(aDadBEA,{"BEA_CDPFSO",BD6->BD6_CDPFSO})
	    aadd(aDadBEA,{"BEA_DTDIGI",DATE()})
	    aadd(aDadBEA,{"BEA_DATNAS",BD6->BD6_DATNAS})
	    aadd(aDadBEA,{"BEA_MATUSA",BD6->BD6_MATUSA})
	    aadd(aDadBEA,{"BEA_PACOTE",BD6->BD6_PACOTE})
	    aadd(aDadBEA,{"BEA_OPEEXE",BD6->BD6_OPEEXE})
	    aadd(aDadBEA,{"BEA_PAGATO",BD6->BD6_PAGATO})


	    aadd(aDadBEA,{"BEA_TIPO",	"10"})
	    aadd(aDadBEA,{"BEA_CODLOC",	BD6->BD6_CODLOC})
	    aadd(aDadBEA,{"BEA_USUOPE",	PLSRtCdUsr()})
	    aadd(aDadBEA,{"BEA_DESOPE",	PLRETOPE()})
	    aadd(aDadBEA,{"BEA_LOCAL",	BD6->BD6_LOCAL})
	    aadd(aDadBEA,{"BEA_DESLOC",	BD6->BD6_DESLOC})
	    aadd(aDadBEA,{"BEA_ENDLOC",	BD6->BD6_ENDLOC})
	    aadd(aDadBEA,{"BEA_CODESP",	BD5->BD5_CODESP})
	    aadd(aDadBEA,{"BEA_DESESP",	BAQ->(Posicione("BAQ",1,xFilial("BAQ")+BD6->(BD6_CODOPE+BD6->BD6_CODESP),"BAQ_DESCRI"))})

	    aadd(aDadBEA,{"BEA_TIPADM",	"0"})
	    aadd(aDadBEA,{"BEA_TIPPAC",	"1"})
	    aadd(aDadBEA,{"BEA_DATPRO",	BD6->BD6_DATPRO})
	    aadd(aDadBEA,{"BEA_CODRDA",	BD6->BD6_CODRDA})
	    aadd(aDadBEA,{"BEA_OPERDA",	BD6->BD6_CODOPE})
	    aadd(aDadBEA,{"BEA_NOMRDA",	aDadRDA[6]})
	    aadd(aDadBEA,{"BEA_MATANT",	aDadUsr[3]})
	    aadd(aDadBEA,{"BEA_NOMUSR",	aDadUsr[6]})
	    aadd(aDadBEA,{"BEA_TIPCON",	"1"})
	    aadd(aDadBEA,{"BEA_TIPSAI",	"3"})

	    aadd(aDadBEA,{"BEA_SEQPF",	BD6->BD6_SEQPF})
	    aadd(aDadBEA,{"BEA_CODESP",	BD6->BD6_CODESP})

	    aadd(aDadBEA,{"BE1_TIPPAC",	GetNewPar("MV_PLSTPAA","1")})

	    aadd(aDadBEA,{"BEA_OPEUSR",Subs(cCodUsr,atCodOpe[1],atCodOpe[2])})
	    aadd(aDadBEA,{"BEA_CODEMP",Subs(cCodUsr,atCodEmp[1],atCodEmp[2])})
	    aadd(aDadBEA,{"BEA_MATRIC",Subs(cCodUsr,atMatric[1],atMatric[2])})
	    aadd(aDadBEA,{"BEA_TIPREG",Subs(cCodUsr,atTipReg[1],atTipReg[2])})
	    aadd(aDadBEA,{"BEA_DIGITO",Subs(cCodUsr,atDigito[1],atDigito[2])})

	    aadd(aDadBEA,{"BEA_CONEMP",if(len(aDadUsr)>=9,aDadUsr[9],"")})
	    aadd(aDadBEA,{"BEA_VERCON",if(len(aDadUsr)>=39,aDadUsr[39],"")})
	    aadd(aDadBEA,{"BEA_SUBCON",if(len(aDadUsr)>=41,aDadUsr[41],"")})
	    aadd(aDadBEA,{"BEA_VERSUB",if(len(aDadUsr)>=42,aDadUsr[42],"")})

		aadd(aDadBEA,{"BEA_HORPRO",BD6->BD6_HORPRO })
	    aadd(aDadBEA,{"BEA_HHDIGI",StrTran(Time(),":","")})
	    aadd(aDadBEA,{"BEA_OPEINT",""})
	    aadd(aDadBEA,{"BEA_NOMTIT",aDadUsr[6]})
	    aadd(aDadBEA,{"BEA_ATEAMB","1"})
	    aadd(aDadBEA,{"BEA_ANOAUT",BD5->BD5_ANOAUT})
	    aadd(aDadBEA,{"BEA_MESAUT",BD5->BD5_MESAUT})
	    aadd(aDadBEA,{"BEA_ANOPAG",aRetAux[4]})
	    aadd(aDadBEA,{"BEA_MESPAG",aRetAux[5]})
	If BEA->(FieldPos("BEA_NUMATE")) > 0
	   aadd(aDadBEA, {"BEA_NUMATE",BD6->BD6_NUMATE} )
	EndIf
	If BEA->(FieldPos("BEA_TIPPRE")) > 0
	   	AaDd(aDadBEA,{"BEA_TIPPRE",Iif(len(aDadRDA) >= 27, aDadRDA[27],'')})
	Endif
	    If  existblock("PLMVMBEA")
		aDadBEA := execblock("PLMVMBEA",.F.,.F.,{aDadBEA})
	EndIf
	aadd(aDadBEA,{"BEA_GUIORI",cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama a rotina de Gravação da guia											    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRetGrv := PLSA090Grv(aCols,aHeader,aDadBEA,K_Incluir,aVetTrab,{},cCodUsr,BD6->BD6_DATPRO,BD6->BD6_HORPRO,;
		   		   			 	 "1",aRetAux[4],aRetAux[5],"10",.F.,nil,nil,nil,.T.,nil,cRCCodLDP,nil,nil,nil,lBlqMov,;
		   		   			 	 /*lVeioComu*/,/*lNMudFase*/,/*cAliasIte*/,/*cAliasCri*/,/*lAjusta*/,/*lEvolu*/,/*aDadBE4*/,;
								/*lGerSenha*/,/*lWeb*/,/*aDadB43*/,/*aCabB43*/,/*aTrbB43*/,/*oBrwEven*/,/*lExcluiAte*/,/*oBrwB47*/,"BEA"/*cAliasCab*/,/*lReembolso*/,/*oBrwB46*/,;
		                    	/*oBrwB44*/,/*lIncNeg*/,/*cObsoleto*/,/*lSolicit*/,/*cTpGrv*/,/*aColsDF*/,/*aHeaderDF*/,/*aVetDF*/,/*aDaSenPro*/,/*lGuiHoRe*/,/*aMatBd6*/,;
		                    	/*aMatCom*/,/*lResInt*/,/*cAliasCmp*/,/*lOdontoWeb*/,/*cNumLib*/,/*cArqImp*/,/*lEvoSadt*/,/*cSituac*/,/*lProtoc*/,/*aPartic*/,/*aColsB4B*/,;
		                    	/*aHeaderB4B*/,/*aVetB4B*/,,.T./*lRecGlo*/)
    lCheckGui := .T.
    aRetRC := {BEA->BEA_OPEMOV,BEA->BEA_CODLDP,BEA->BEA_CODPEG,BEA->BEA_NUMGUI,BEA->BEA_ORIMOV}
Else
    //incluir o evento (bd6) manualmente no processamento de contas para a guia que ja existe
   lCheckGui := .F.
   If cOriMovRC == "1" //BD5
      BD5->(DbSetOrder(1))
      BD5->(MsSeek(xFilial("BD5")+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC))
      cOpeMov := BD5->BD5_OPEMOV
      cAnoAut := BD5->BD5_ANOAUT
      cMesAut := BD5->BD5_MESAUT
      cNumAut := BD5->BD5_NUMAUT
      BD5->(Reclock("BD5",.F.))
      BD5->BD5_FASE = "1"
      BD5->(MsUnLock())
   Else //BE4
      BE4->(DbSetOrder(1))
      IF(BE4->(MsSeek(xFilial("BE4")+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC)))
	      cOpeMov := BE4->BE4_CODOPE
	      cAnoAut := BE4->BE4_ANOINT
	      cMesAut := BE4->BE4_MESINT
	      cNumAut := BE4->BE4_NUMINT
	      BE4->(Reclock("BE4",.F.))
	      BE4->BE4_FASE = "1"
	      BE4->(MsUnLock())
      Endif

   Endif

 //---------
 	aCpoNiv := PLSUpCpoNv(cCodPad,cCodPro,"BD6")

	BD6->(DbSetOrder(1))
   BD6->(MsSeek(xFilial("BD6")+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC+Replicate("Z",Len(BD6->BD6_SEQUEN)),.T.))
   BD6->(DbSkip(-1))

   If BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC
      cNewSeq := Soma1(BD6->BD6_SEQUEN)
   Else
      cNewSeq := StrZero(1,Len(BD6->BD6_SEQUEN))
   Endif
 	BR8->( DbSetOrder(1) )
	BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )


 	BD6->( RecLock("BD6",.T.) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Nivel
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	For nForY := 1 To Len(aCpoNiv)
		&(aCpoNiv[nForY,1]) := (aCpoNiv[nForY,2])
	Next

	cAliasPLS := "BD5"
	aCposPad := Eval( { || DbSelectArea(cAliasPLS), DbStruct() })
	cCamposNao := "BD6_VLRBPR,BD6_VLRACB, BD6_VLRMAN, BD6_VLRGLO, BD6_VLRPAG, BD6_VLTXPG, BD6_VLRBPF, BD6_VLRPF, BD6_PERCOP, "
	cCamposNao  += "BD6_VLRTAD,BD6_PERTAD,BD6_VLRTPF,BD6_ALIAPF,BD6_PERVIA"
	cCamposNao  += "BD6_CNPJED,BD6_VLRAPR,BD6_TPRDAE,BD6_QTDAPR,BD6_TIPUSR,BD6_RDAEDI,BD6_NOMEDI,BD6_TRDAED,BD6_RPEDI,BD6_ESPEDI"

	For nForCpo := 1 To Len(aCposPad)
		cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
		If Type(cMacro) <> "U" .and. !(alltrim("BD6_"+Subs(aCposPad[nForCpo,1],5,10)) $ cCamposNao)
			cCampoOri := cAliasPLS+"->"+cAliasPLS+"_"+Subs(aCposPad[nForCpo,1],5,10)
			&(cMacro) := &(cCampoOri)
		Endif
	Next

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Detalhe
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BD6->BD6_FILIAL := xFilial("BD6")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Evento
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BD6->BD6_SEQUEN := cNewSeq
	BD6->BD6_CODPAD := cCodPad
	BD6->BD6_CODPRO := cCodPro
	BD6->BD6_DESPRO := BR8->BR8_DESCRI
	BD6->BD6_NIVEL  := BR8->BR8_NIVEL
	BD6->BD6_CODOPE := cCodOpeRC
	BD6->BD6_CODLDP := cCodLdpRC
	BD6->BD6_CODPEG := cCodPegRC
	BD6->BD6_NUMERO := cNumeroRC
	BD6->BD6_ORIMOV := cOriMovRC



	BD6->BD6_CODESP := BD5->BD5_CODESP
	BD6->BD6_OPEUSR := BD5->BD5_OPEUSR
	BD6->BD6_CODEMP := BD5->BD5_CODEMP
	BD6->BD6_MATRIC := BD5->BD5_MATRIC
	BD6->BD6_TIPREG := BD5->BD5_TIPREG
	BD6->BD6_DIGITO := BD5->BD5_DIGITO
	BD6->BD6_CONEMP := BD5->BD5_CONEMP
	BD6->BD6_SUBCON := BD5->BD5_SUBCON


	BD6->BD6_QTDPRO := nQtdPro
	//BD6->BD6_QTDAPR := nQtdPro
	BD6->BD6_VLRAPR := nVlrApr
	//BD6->BD6_PERVIA := nPerVia
	//BD6->BD6_VIA 	:= cCodVia

	If !Empty(BD6->BD6_VIA) .and. BD6->BD6_VIA >= "1"
        	 BD6->BD6_PROCCI := "1"
   		Endif

	BD6->BD6_DATPRO := dDatPro
	//If !Empty(cHorIni)
	//	BD6->BD6_HORPRO := cHorIni
	//Endif
	//If !Empty(cHorFim)
	//	BD6->BD6_HORFIM := cHorFim
	//EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ usuario
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BD6->BD6_OPEORI := BA1->BA1_OPEORI
	BD6->BD6_MATANT := BA1->BA1_MATANT
	BD6->BD6_CODPLA := BA3->BA3_CODPLA
	BD6->BD6_MODCOB := BA3->BA3_MODPAG
	BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
	BD6->BD6_STATUS := "1"
	BD6->BD6_TPGRV  := "1"
	BD6->BD6_CODLOC := BD5->BD5_CODLOC
	BD6->BD6_VERCON := BD5->BD5_VERCON
	BD6->BD6_VERSUB := BD5->BD5_VERSUB
	BD6->BD6_TIPGUI := "10"
	BD6->BD6_GUIORI := cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Complemento
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BD6->BD6_INCAUT := '1'
	BD6->BD6_STATUS := "1"
	BD6->BD6_CHVNIV := ""
	BD6->BD6_NIVAUT := ""
	BD6->BD6_INTERC := '0'

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Retorna tabela
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
						 BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
						 BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"2","1")

	If aCodTab[1]
		BD6->BD6_CODTAB := aCodTab[3]
		BD6->BD6_ALIATB := aCodTab[4]
	EndIf
	BD6->BD6_VLRAPR := nVlrAct
	BD6->( MsUnLock() )
	nRecBD6 := BD6->(Recno())
	cAlias := "BD5"
	cTipGui := &(cAlias+'->'+cAlias+"_TIPGUI")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ crio novas unidades
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	PLSCriaUnd()

	BD6->(DbSetOrder(1))
    BD6->(MsSeek(cFilBD6+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC))
    While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == cFilBD6+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC
          BD6->(RecLock("BD6",.F.))
          BD6->BD6_FASE = "1"
          BD6->(MsUnLock())
    BD6->(DbSkip())
    Enddo

    BD7->(DbSetOrder(1))
    BD7->(MsSeek(cFilBD7+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC))
    While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV) == cFilBD7+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC
          BD7->(RecLock("BD7",.F.))
          BD7->BD7_FASE = "1"
          BD7->(MsUnLock())
    BD7->(DbSkip())
    Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Complemento do evento
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BD6->(DbGoTo(nRecBD6))


	aCompo     	:= PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO,cTipGui,,,,,,,,)



	PLS720IBD7('',BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
				BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
				cOriMovRC,"10",BD6->BD6_DATPRO,NIL,aCompo,NIL,NIL,NIL,NIL,NIL,NIL,,,,,aCompo,,,lRecursada)

    PLSA500FAS("BD5",BD5->(Recno()),5,nil,.F.,.F.,.T.)

 	//---------
 	//BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO)
   aRetRC := {BD5->BD5_CODOPE,BD5->BD5_CODLDP,BD5->BD5_CODPEG,BD5->BD5_NUMERO,BD5->BD5_ORIMOV}
   aRetGRV := {.T.,BD5->BD5_CODOPE,BD5->BD5_ANOAUT,BD5->BD5_MESAUT,BD5->BD5_NUMERO,.T.}

Endif

If lCheckGui
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o processo de gravacao											 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aRetGrv[1]
	   BEA->( DbSetOrder(1) )//BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
	   If !BEA->( MsSeek(xFilial("BEA")+aRetGrv[2]+aRetGrv[3]+aRetGrv[4]+aRetGrv[5]) )
	      MsgAlert( 'Base inconsistente, favor verificar a chave (BEA)'+':'+aRetGrv[2]+aRetGrv[3]+aRetGrv[4]+aRetGrv[5] )  //'Base inconsistente, favor verificar a chave (BEA)'
	      aRet := {.F.,"0"}
	      Return(aRet)
	   Else
		  BD5->( DbSetOrder(1) ) //BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_SITUAC + BD5_FASE + dtos(BD5_DATPRO) + BD5_OPERDA + BD5_CODRDA
		  If !BD5->( MsSeek(xFilial("BD5")+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI) ) )
	 	      MsgAlert( 'Base inconsistente, favor verificar a chave (BD5)'+':'+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI) )//'Base inconsistente, favor verificar a chave (BD5)'
	    	  aRet := {.F.,"0"}
		      Return(aRet)
		  EndIf
	   EndIf
	Else
	   aRet := {.F.,"6"}
	   Return(aRet)
	EndIf
Endif

cRet := BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aRet																	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cRecBD5) .And. !Empty(cRecBEA)
	aRet := { .T. , cRet,cRecBD5,cRecBEA, aRetGrv, aRetRC }
Else
	aRet := { .T. , cRet,       ,       , aRetGrv, aRetRC }
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaBE4)
RestArea(aAreaBD5)
RestArea(aAreaBD6)
RestArea(aAreaBD7)
RestArea(aAreaBCI)
Return(aRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLS498CPG ³ Autor ³ Everton M. Fernandes	³ Data ³ 29.02.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria a guia de recurso de glosa							    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLS498CPG (cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec)
Local aRetGui 	:= {.F.,""}
Local cChave		:= ""
Local cChaveGui	:= ""
Local cAlias		:= ""

DEFAULT cNumero	:= ""

DbSelectArea("BCI")
DbSelectArea("BD5")
DbSelectArea("BD6")
DbSelectArea("BE4")
DbSelectArea("BEA")

BEA->(DbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
BCI->(DbSetOrder(1)) //BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG+BCI_FASE+BCI_SITUAC
BD5->(DbSetOrder(1)) //BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_SITUAC+BD5_FASE+dtos(BD5_DATPRO)+BD5_OPERDA+BD5_CODRDA
BD6->(DbSetOrder(1)) //BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
BE4->(DbSetOrder(13)) //BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_SITUAC+BE4_FASE
//Inicio a copia da peg
If BCI->(MsSeek(xFilial("BCI")+cCodOpe+cCodLdp+cCodPeg))////BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG+BCI_FASE+BCI_SITUAC
	If BCI->BCI_TIPGUI $ "03,05"
		cAlias := "BE4"
	ElseIf BCI->BCI_TIPGUI $ "04"
		cAlias := "BD5"
	Else
		cAlias := "BD5"
	EndIf
EndIf
If cTipRec=="P"
	cChave := xFilial(cAlias)+ cCodOpe+cCodLdp+cCodPeg
	If &(cAlias)->(MsSeek(cChave))
		cChaveGui := xFilial(cAlias) + &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG)")
		If !BCI->(Eof())
			lRecursada := .F.
			//Variaveis que guardam a guia de origem
			cCodOpeRC := &(cAlias+"->"+cAlias+"_OPEMOV")
			cCodLdpRC := &(cAlias+"->"+cAlias+"_CODLDP")
			cCodPegRC := &(cAlias+"->"+cAlias+"_CODPEG")
			cNumeroRC := &(cAlias+"->"+cAlias+"_ORIMOV")
			cOriMovRC := IIf(cAlias == "BE4",&(cAlias+"->"+cAlias+"_NUMINT"),&(cAlias+"->"+cAlias+"_NUMERO"))

			If BD6->(MsSeek(cChaveGui))
				While !BD6->(Eof()) .AND. xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG) ==;
											cChaveGui

						If cNumero <> BD6->BD6_NUMERO
							lRecursada := .F.
						EndIf
						//Variaveis para geração da nova guia
						cCodOpe := BD6->BD6_CODOPE
						cCodLdp := BD6->BD6_CODLDP
						cCodPeg := BD6->BD6_CODPEG
						cOriMov := BD6->BD6_ORIMOV
						cNumero := BD6->BD6_NUMERO

						aRetGui := PLSA498GUI(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,BD6->BD6_SEQUEN,;
												BD6->BD6_CODPAD,BD6->BD6_CODPRO,dDtPar,/*nVlrAct*/BD6->BD6_VLRGLO,cTipRec, lRecursada,;
												cCodOpeRC,cCodLdpRC,cCodPegRC,cNumeroRC,cOriMovRC)

						//Posiciona na guia
						If aRetGui[1]
							If aRetGui[5][1]
								lRecursada := .T.
								//Posiciona na guia
								BEA->(DbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
								If BEA->(MsSeek(xFilial("BEA")+aRetGui[6][1]+aRetGui[6][2]+aRetGui[6][3]+aRetGui[6][4]+aRetGui[6][5] ))
									//Atualiza BVO
									cCodOpeRC := BEA->BEA_OPEMOV
									cCodLdpRC := BEA->BEA_CODLDP
									cCodPegRC := BEA->BEA_CODPEG
									cNumeroRC := BEA->BEA_NUMGUI
									cOriMovRC := BEA->BEA_ORIMOV
								EndIf
							EndIf
						Else
							aRetGui[2] := STR0143 //"Dados inconsistentes para a geração da guia. O processo não pode ser concluído"
							Return aRetGui
						EndIf
					BD6->(DbSkip())
				EndDo
			EndIf
		EndIf
	Else
		aRetGui[2] := STR0143 //"Dados inconsistentes para a geração da guia. O processo não pode ser concluído"
		Return aRetGui
	EndIf

ElseIf cTipRec=="G"

	lRecursada := .F.
	//Variaveis que guardam a guia de origem
	cCodOpeRC := cCodOpe
	cCodLdpRC := cCodLdp
	cCodPegRC := cCodPeg
	cNumeroRC := cNumero
	cOriMovRC := cOriMov

	cChaveGui := xFilial(cAlias) + cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov
	cChave := BCI->(BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)
	If BD6->(MsSeek(cChaveGui))
		While !BD6->(Eof()) .AND. xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) ==;
									cChaveGui

				aRetGui := PLSA498GUI(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,BD6->BD6_SEQUEN,;
										BD6->BD6_CODPAD,BD6->BD6_CODPRO,dDtPar,/*nVlrAct*/BD6->BD6_VLRGLO,cTipRec, lRecursada,;
										cCodOpeRC,cCodLdpRC,cCodPegRC,cNumeroRC,cOriMovRC)

				//Posiciona na guia
				If aRetGui[1]
					If aRetGui[5][1]
						lRecursada := .T.
						//Posiciona na guia
						BEA->(DbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
						If BEA->(MsSeek(xFilial("BEA")+aRetGui[6][1]+aRetGui[6][2]+aRetGui[6][3]+aRetGui[6][4]+aRetGui[6][5] ))
							//Atualiza BVO
							cCodOpeRC := BEA->BEA_OPEMOV
							cCodLdpRC := BEA->BEA_CODLDP
							cCodPegRC := BEA->BEA_CODPEG
							cNumeroRC := BEA->BEA_NUMGUI
							cOriMovRC := BEA->BEA_ORIMOV
						EndIf
					EndIf
				Else
					aRetGui[2] := STR0143 //"Dados inconsistentes para a geração da guia. O processo não pode ser concluído"
					Return aRetGui
				EndIf
			BD6->(DbSkip())
		EndDo
	Else
		aRetGui[2] := STR0143//"Dados inconsistentes para a geração da guia. O processo não pode ser concluído"
		Return aRetGui
	EndIf
Else

	If BD6->(MsSeek(xFilial("BD6")+cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov+cSequen+cCodPad+cCodPro))
		aRetGui := PLSA498GUI(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,;
							cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec, .F.,;
							/*cCodOpeRC*/,/*cCodLdpRC*/,/*cCodPegRC*/,/*cNumeroRC*/,/*cOriMovRC*/)
	EndIf
	If aRetGui[1]
		//Verifica se a guia foi gerada
		If aRetGui[5][1]
			//Posiciona na guia
			BEA->(DbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
			If BEA->(MsSeek(xFilial("BEA")+aRetGui[6][1]+aRetGui[6][2]+aRetGui[6][3]+aRetGui[6][4]+aRetGui[6][5] ))
				//Atualiza BVO
				cCodOpeRC := BEA->BEA_OPEMOV
				cCodLdpRC := BEA->BEA_CODLDP
				cCodPegRC := BEA->BEA_CODPEG
				cNumeroRC := BEA->BEA_NUMGUI
				cOriMovRC := BEA->BEA_ORIMOV
			EndIf
		Else
			MsgAlert(STR0144) //"A guia não pode ser gerada."
		EndIf
	Else
		aRetGui[2] := STR0143 //"Dados inconsistentes para a geração da guia. O processo não pode ser concluído"
		Return aRetGui
	EndIf
EndIf


MsgInfo("Peg  Número     : "+cCodPegRC+Chr(13)+"Guia Gerada nr.:  "+cNumeroRC+Chr(13)+"Guia Número     : "+cNumeroRC+Chr(13)+ "Local Digitação : "+cCodLdpRC+Chr(13))


Return aRetGui


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLS498EML ³ Autor ³ Everton M. Fernandes	³ Data ³ 29.02.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza o envio de email									    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLS498EML(cStatus, nRegBVO, lPortal)

Local cRemet		:= ""
Local cDestino	:= ""
Local cAssunto	:= "Recurso de Glosa nº "

Local cBody		:= ""
Local cNome		:= ""

Local nTentat 	:= 0
Local lEnviado	:= .T.

Local cSMTPServer := GetNewPar("MV_RELSERV","")
Local cAccount    := GetNewPar("MV_RELFROM","")
Local cPassword   := GetNewPar("MV_RELPSW" ,"")
Local lEnvEmail   := GetNewPar("MV_PLEMAIG",.T.)
Default cStatus	:= ""
Default nRegBVO	:= 0
Default lPortal	:= .F.

If nRegBVO > 0
	//Posiciona na tabela de Recurso de Glosa
	BVO->(DbGoto(nRegBVO))
	cRec := BVO->BVO_NGLOPE
	cAssunto += cRec + " Seq. " + BVO->BVO_SEQREC
	DbSelectArea("B4D")
	DbSetOrder(6)
	B4D->(MsSeek(xFilial("B4D")+BVO->BVO_SEQB4D) )

	//Posiciona na tabela de RDA
	//e retonar o email do prestador
	DbSelectArea("BAU")
	DbSetOrder(1)
	If BAU->(MsSeek(xFilial("BAU")+B4D->B4D_CODRDA) )
		cNome :=	AllTrim(BAU->BAU_NOME)
		cDestino := AllTrim(BAU->BAU_EMAIL)
	EndIf
	//Posiciona na tabela da Operadora
	//e retorna o email da operadora
	DbSelectArea("BA0")
	DbSetOrder(1)
	If BA0->(MsSeek(xFilial("BA0")+ PlsIntPad()) )
		cRemet := AllTrim(BA0->BA0_EMAIL)
	EndIf
	If lEnvEmail
		If cDestino <> ""
			Do Case
				Case cStatus == "1"

					cBody := STR0145 + cNome + "<br>" //"Prezado prestador "
					cBody += STR0146 + cRec + "</strong>.<br>" //"Foi realizado a solicitação de um Recurso de Glosa registrado com o número <strong>"
					cBody += STR0147 //"O recurso será encaminhado para análise.<br>"

				Case cStatus == "2"
					cBody := STR0145 + cNome + "<br>" //"Prezado prestador "
					cBody += STR0148 + cRec + STR0149 //"O recurso de glosa número <strong>"##"</strong> foi encaminhado para análise.<br>"

				Case cStatus == "3"
					cBody := STR0145 + cNome + "<br>" //"Prezado prestador "
					cBody += STR0148 + cRec + STR0150 //"O recurso de glosa número <strong>"##"</strong> foi deferido pela análise.<br>"
				Case cStatus == "4"
					cBody := STR0145 + cNome + "<br>" //"Prezado prestador "
					cBody += STR0148 + cRec + STR0151 //"O recurso de glosa número <strong>"##"</strong> foi indeferido pela análise.<br>"
				Case cStatus == "5"
					cBody := STR0145 + cNome + "<br>" //"Prezado prestador "
					cBody += STR0148 + cRec + STR0152	//"O recurso de glosa número <strong>"##"</strong> foi deferido parcialmente.<br>"
			End Case

			If !Empty(BVO->BVO_DESPRO)
				cBody += STR0153 + Alltrim(BVO->BVO_DESPRO) + " <br> " //"Item: "
			EndIf
			cBody += STR0154 //"<br>Observações:<br>"
			cBody += "<pre>" + STR0141 + BVO->BVO_JUSRDA + CRLF + STR0142 + BVO->BVO_JUSOPE + "</pre>" //"Justificativa do prestador: " ##"Justificativa da operadora: "
			aCposEDataWF := {{"TEXTO",cBody}}
			PlsWFProc( "000001", STR0155 , cAssunto, "", cDestino,"" ,SuperGetMv("MV_RSPCMAIL",,"") ,"\workflow\WfRecGloPadrao.htm" , aCposEDataWF , , ) //"WF - Recurso de glosa"
		Else
			If !lPortal
				MsgAlert(STR0156 + Chr(13) + Chr(10) + STR0157) //"Não foi possível enviar o e-mail. " ## "Verifique se a operadora e o prestador possuem emails válidos!"
			Else
				CoNout(STR0156 + Chr(13) + Chr(10) + STR0157 + " [" + cNome + "]") //"Não foi possível enviar o e-mail. " ## "Verifique se a operadora e o prestador possuem emails válidos!"
			EndIf
		EndIf
	Endif
EndIf
Return lEnviado

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA498REE³ Autor ³ Everton M. Fernandes	³ Data ³ 06.03.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gravação da Guia do Recurso de Glosa                      	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PL498REE(NREGB4E)

Default NREGB4E := 0

If NREGB4E > 0
	// Posiciona o BD6
	B4E->(dbGoto(NREGB4E))

	//Posiciona BVO
	DbSelectArea("BVO")
	BVO->(DbSetOrder(2))
	If BVO->(MsSeek(xFilial("BVO")+B4E->(B4E_OPEMOV+B4E_CODLDP+B4E_CODPEG+B4E_NUMAUT+B4E_SEQUEN+B4E_SEQREC)) )
		PLS498EML(B4E->B4E_STATUS, BVO->(Recno()) )
		MsgAlert(STR0159) //"O email será reenviado pelo processo de Workflow."
	EndIf
EndIf

Return

Static Function VldGlosa(nVlrGlo, nVlrAct)
lRet := .T.

If nVlrAct > nVlrGlo
	MsgAlert(STR0160) //"O valor do recurso não pode ser maior que o valor já recursado."
	lRet := .F.
Endif

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PL498CarCr                   	 	        | Data ³ 24/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Carrega as criticas    									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PL498CarCr()

PutHelp("PPL498SEG01",{STR0161,STR0162,STR0163},{},{},.F.) //"Os campos referentes à segmentação"##"não estão configurados"##"corretamente"
PutHelp("SPL498SEG01",{STR0164,STR0165,STR0166},{},{},.F.)//"Verifique a segmentação referente ao"##"produto do beneficiário, acesse a rotina" ##"segmentação e efetue a configuração"

PutHelp("PPL498SEG02",{STR0167,STR0168,""},{},{},.F.) //"O beneficiário não possui plano"##"odontológico ou medicinal"
PutHelp("SPL498SEG02",{STR0169,STR0170,""},{},{},.F.)//"Verifique a segmentação do produto"##"do beneficiário"

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PL498MANT                   	 	        | Data ³ 24/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Carrega as criticas    									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PL498MANT(cAcao)
Local aArea := BDX->(GetArea())
Local nRet  := 0

BDX->(DbSetOrder(1))//BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN+BDX_CODGLO
If BDX->(DbSeek(xFilial("BDX")+M->(BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN)))
	If cAcao == '1'
		nRet := M->BDX_PERGLO
		M->BDX_VLRPAG := BDX->BDX_VLRMAN - M->BDX_VLRGLO
	ElseIf cAcao == '2'
		nRet := BDX->BDX_VLRGLO
	Else

		If BAU->BAU_TPCALC == "2" 		//valor contratado
			nRet := BDX->BDX_VLRPAG
			M->BDX_VLRGLO := 0
			M->BDX_PERGLO := 0
		ElseIf  BAU->BAU_TPCALC == "3"	//valor apresentado
			nRet := BDX->BDX_VLRMAN
			M->BDX_VLRGLO := 0
			M->BDX_PERGLO := 0
		Else  // menor valor
			nRet := If(BDX->BDX_VLRMAN<=BDX->BDX_VLRPAG,BDX->BDX_VLRMAN,BDX->BDX_VLRPAG)
			If BDX->BDX_VLRMAN == BDX->BDX_VLRPAG
				M->BDX_VLRGLO :=0
				M->BDX_PERGLO := 0
			Else
				M->BDX_PERGLO := BDX->BDX_PERGLO
			Endif

		Endif
	EndIf
EndIf

RestArea(aArea)
Return(nRet)


Function PL498BLO()

If (Posicione("BAU",1,xFilial("BAU")+M->BD7_CODRDA,"BAU_DATBLO")) <> CTOD("")
	MsgInfo(STR0068)
	Return(.F.)
Else
	Return(.T.)
EndIf
Return()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PAtuStB4D                   	 	        | Data ³ 24/06/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualizo o status atual do Recurso de Glosa de acordo com   ³±±
±±³Descricao ³os itens  										  				    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PAtuStB4D(cChaveB4E, CTipRec, cSequenB4D, dDatRec, cCodPeg)
Local aArea 	:= GetArea()
Local nAna		:= 0
Local nAcaPar	:= 0
Local nNeg		:= 0
Local nApr		:= 0
Local nSem 	:= 0
Local nProt	:= 0
Local nSemRec	:= 0
Local nRec	:= 0
Local cStatusB4D := ""
Local cSeqB4D	:= ""
local lAchou := .T.

Default cTipRec := "I"
Default cSequenB4D := ""
Default dDatRec := stod("")

B4D->(dbSelectArea("B4D"))
if (cTipRec == "P" .or. cTipRec == "G")
	B4D->(DbSetOrder(6))
	If B4D->(MsSeek(xFilial("B4D")+cSequenB4D))
		B4D->(RecLock("B4D",.F.))
			B4D->B4D_STATUS	:= RECPROTOCO
			B4D->B4D_DATREC := dDatRec
		B4D->(MsUnlock())
	EndIf
else

	B4E->(DbSelectArea("B4E"))
	B4E->(DbSetOrder(3))
	If B4E->(MsSeek(xFilial("B4E")+cChaveB4E))
		cSeqB4D := B4E->B4E_SEQB4D
		//Verifica se deve atualizar a B4D
		//Analisa se todos os itens estão finalizados
		While !B4E->(EOF()) .AND. B4E->(B4E_FILIAL+B4E_OPEMOV+B4E_CODLDP+B4E_CODPEG+B4E_NUMAUT+B4E_ORIMOV) ==;
	 								xFilial("B4E")+cChaveB4E
			If B4E->B4E_STATUS = RECBRANCO .OR. B4E->B4E_STATUS = SEMRECURSO
				nSemRec++
			ElseIf B4E->B4E_STATUS == RECPROTOCO
				nProt++
			ElseIf B4E->B4E_STATUS == RECANALISE
				nAna++
			ElseIf B4E->B4E_STATUS == RECAUTPARC
				nAcaPar++
			ElseIf B4E->B4E_STATUS == RECNEGADO
				nNeg++
			ElseIf B4E->B4E_STATUS == RECAUTORIZ
				nApr++
			EndIf

			nRec++
			B4E->(DbSkip())
		EndDo

		If nAna > 0
			cStatusB4D := RECANALISE
		ElseIf nNeg == nRec
			cStatusB4D := RECNEGADO
		ElseIf nSemRec + nNeg == nRec
			cStatusB4D := SEMRECURSO
		ElseIf nApr == nRec
			cStatusB4D := RECAUTORIZ
		ElseIf nAcaPar > 0 .OR. nApr > 0
			cStatusB4D := RECAUTPARC
		ElseIf nProt > 0
			cStatusB4D := RECPROTOCO
		Else
			cStatusB4D := RECANALISE
		EndIf

		B4D->(DbSetOrder(6))
		If B4D->(MsSeek(xFilial("B4D")+cSeqB4D))
			B4D->(RecLock("B4D",.F.))
				B4D->B4D_STATUS	:= cStatusB4D // atualizo o status depois do Begin tran
				B4D->B4D_DATREC := dDatRec
			B4D->(MsUnlock())
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  PLSCheckAll   ºAutor  ³Microsiga       º Data ³  06/05/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Marcar/Desmarcar todos os CheckBox de Guias                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSCheckAll(aChk, lAllCheck, lChk01, lChk02, lChk03, lChk04, lChk05, lChk06, lChk10)
Local n := 1

lAllCheck := !lAllCheck
lChk01 := lAllCheck
lChk02 := lAllCheck
lChk03 := lAllCheck
lChk04 := lAllCheck
lChk05 := lAllCheck
lChk06 := lAllCheck
lChk10 := lAllCheck

For n:=1 to Len(aChk)
	aChk[n]:Refresh()
Next

Return(nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSDIARET                   	 	        | Data ³ 24/06/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna os dias Retroativos de uma RDA e a permissão de   ³±±
±±³Digitação das guias no Portal 					  				    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
FUNCTION PLSDIARET(cCodInt,cCodRda,cCodloc,ccUsr,dDatAtd)
Local aArea		:= GetArea()
Local cRet			:= ""
Local dDataLim	:= CTOD("")

BSO->(DbSetOrder(1)) //BSO_FILIAL, BSO_CODUSR, BSO_CODIGO, BSO_CODLOC, BSO_CODINT
If BSO->(MsSeek(xFilial("BSO")+ccUsr+cCodRda+cCodloc+cCodInt))
	If BSO->BSO_GUIRET = '1'
		//Calcula a data retroativa limite para digitação da guia no portal
		SET CENTURY ON
		dDataLim := DaySub(dDataBase, BSO->BSO_DIARET)
		IF (dDataLim > (CtoD(dDatAtd)) )
			cRet := "false|Data de Atendimento é anterior ao limite de dias permitido para digitação de guias do Prestador."
		ELSEIF (CtoD(dDatAtd) > dDatabase)
			cRet:= "false|Data de Atendimento inserida é maior que a data atual!"
		ELSE
			cRet := DTOC(dDataLim)
			SET CENTURY OFF
		ENDIF
	Else
		cRet := "false|Sem permissão para digitar guias para esse prestador"
	EndIf
Endif

RestArea(aArea)

return(cRet)

/*-------------------------------------------------------------------
{Protheus.doc} PLBAXINTSXB
Executa a consulta padrao (Especialidades)
author  PLS TEAM
version P12
since   22-03-16
-------------------------------------------------------------------*/
Function PL498BAXSXB()

Local cSql := ""
Local lRet := .F.
Local aHeader := {}
Local aIndices := {}
Local oConsulta := Nil
Local aArea := GetArea()

//Monta a query da consulta padrao
cSql := " SELECT BAX_CODESP, BAQ_DESCRI "
cSql +=   " FROM " + RetSQLName("BAX") + " BAX, " + RetSQLName("BAQ") + " BAQ "
cSql +=  " WHERE BAX.D_E_L_E_T_ = ' ' AND BAQ.D_E_L_E_T_ = ' ' "
cSql +=    " AND BAX_CODINT || BAX_CODESP = BAQ_CODINT || BAQ_CODESP "
cSql +=    " AND BAX_CODIGO || BAX_CODINT || BAX_CODLOC = '" + M->(BD5_CODRDA + BD5_OPERDA + SUBSTR(BD5_LOCATE,1,3)) + "' "
cSql := ChangeQuery(cSql)

//Monta a aHeader da consulta
SX3->(dbSetOrder(2))
If SX3->(dbSeek("BAX_CODESP", .F.))
	SX3->(Aadd(aHeader, {X3_TITULO, 'BAX_CODESP', X3_PICTURE, X3_TAMANHO, X3_DECIMAL, "AlwaysTrue()", X3_USADO, "C", "", "V"}))
	SX3->(aAdd(aIndices, {"BAX_CODESP", X3_TITULO}))
Endif
If SX3->(dbSeek("BAQ_DESCRI", .F.))
	SX3->(Aadd(aHeader, {X3_TITULO, 'BAQ_DESCRI', X3_PICTURE, X3_TAMANHO, X3_DECIMAL, "AlwaysTrue()", X3_USADO, "C", "", "V"}))
Endif

//Monta a consulta padrao
oConsulta:=PlsIntSxb():New()
oConsulta:cTitle := "Especialidades" //Titulo da Consulta
oConsulta:cQuery := cSql             //Query dos dados a serem apresentados
oConsulta:aIndex := aIndices         //Indices disponiveis (deve usar os mesmos campos da query)
oConsulta:aHeader := aHeader         //Header da grid presente consulta (deve usar os mesmos campos da query)
oConsulta:aReturn := {'BAX_CODESP'}  //Campos de retorno da consulta (deve usar os mesmos campos da query)
oConsulta:lDataBaseRM := .T.         //Indica se a query eh executada na base do protheus ou da RM
oConsulta:Show()

//Coleta o retorno
If Len(oConsulta:aRetSXB) > 0
	VAR_IXB := oConsulta:aRetSXB[1]
	lRet :=.t.
EndIf
RestArea(aArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PL498fil   ºAutor  ³Microsiga           º Data ³  04/29/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP Filtra a Mbrowse das PEGS                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PL498fil()
Local cFiltroBCI:=""
Local lFiltroAd  := .F.
Local lFiltroAd2 := .F.

aFilAdic   := PLSA498FAD(.T.)
lFiltroAd  := !empty(aFilAdic[2])
lFiltroAd2 := !empty(aFilAdic[3])


cFiltroBCI := "BCI_FILIAL == '"+xFilial("BCI")+"' .and. BCI_CODOPE == '"+PLSINTPAD()+"' "

If lFiltroAd
   cFiltroBCI += " .and. BCI_TIPGUI $ '" + allTrim(aFilAdic[2]) +"' "
EndIf

If lFiltroAd2
	cFiltroBCI += AllTrim(aFilAdic[3])
EndIf
oBrwBCI:setFilterDefault(cFiltroBCI)
oBrwBCI:ExecuteFilter ( .T. )

//If(valtype(oDlg) == 'O',oDlg:End(),nil)


Return(nil)

//-------------------------------------------------------------------
/*/{Protheus.doc} PLRTGUPEG

Libera para pagamento de acordo com os status da TISS

@author Thiago Guilherme
@since 07/2016
@version P12
/*/
//-------------------------------------------------------------------
Function PLRTGUPEG()

LOCAL cFiltro  := ""
LOCAL cCodOpe  := BCI->BCI_CODOPE
LOCAL cCodLDP  := BCI->BCI_CODLDP
LOCAL cCodPEG  := BCI->BCI_CODPEG
LOCAL cCodRDA  := BCI->BCI_CODRDA
LOCAL lAltStat := .T.
LOCAL cSql	   := ''
LOCAL AliasTMP := getNextAlias()
Local cAlias   := "BD5"

If PLVLDBLQCO(dDataBase, {"PLS001"}, .T.) //se a data do sistema esta no periodo bloqueado pela contabilidade, não pode executar a ação
	If BCI->BCI_STTISS == "3"
	
		MsgAlert(STR0171, STR0061) //"Este PEG já foi liberada para pagamento." # "Atenção"

	ElseIf BCI->BCI_STTISS == "4" 
	
		MsgAlert(STR0176, STR0061) //"Não é possível liberar para pagamento PEGs que foram cancelados." # "Atenção" 
		
	Else
	
		If BCI->BCI_TIPGUI $ "03,05" 
			cAlias := "BE4"
		endIf

		cSql += " SELECT "+cAlias+"_FASE FASE, "+cAlias+"_SITUAC SITUAC, COUNT(1)  FROM "+RetSqlName(cAlias)+" "+cAlias
		cSql += " WHERE "+cAlias+"_FILIAL = '"+xFilial(cAlias)+"' "
		cSql += "   AND "+cAlias+"_CODOPE = '"+cCodOpe+"' "
		cSql += "   AND "+cAlias+"_CODLDP = '"+cCodLDP+"' "
		cSql += "   AND "+cAlias+"_CODPEG = '"+cCodPEG+"' "
		cSql += "   AND "+cAlias+"_CODRDA = '"+cCodRDA+"' "
		cSql += "   AND "+cAlias+".D_E_L_E_T_ = ' ' "
		cSql += " GROUP BY "+cAlias+"_FASE, "+cAlias+"_SITUAC "

		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),AliasTMP,.F.,.T.)
		
		//Se é final de arquivo, significa que não achou nenhuma guia nas condições acima
		If !(AliasTMP)->(EOF())
	
			While !(AliasTMP)->(EOF())
				//SITUAC - 1=Ativa;2=Cancelada;3=Bloqueada
			   	//FASE - 1=Digitacao;2=Conferencia;3=Pronta;4=Faturada
			   	//Critérios para Liberar para pagamento
			   	//   FASE           SITUACAO    - LIBERA?
			   	//1-Digitação                     1-Ativa - Não
			   	//1-Digitação                     2-cancelada - Sim
			   	//1-Digitação                     3-bloqueada - Sim
			   	//2-Conferência              1-Ativa - Não
			   	//2-Conferência              2-Cancelada - Sim
			   	//2-Conferência              3-bloqueada - Sim
			   	//3-pronta                         1-ativa - Sim
			   	//3-pronta                         2-cancelada - Sim
			  	//3-pronta                         3-bloqueada - Sim
			   	If (AliasTMP)->(FASE) $ "12" .And. (AliasTMP)->(SITUAC) == "1" 
					lAltStat := .F.
					EXIT
				EndIf
				
				(AliasTMP)->(dbSkip())
				
			EndDo
		
			If lAltStat
	
				If MsgYesNo( STR0172 ) //"Tem certeza que deseja liberar para pagamento? O processo não poderá ser desfeito."  
				
					//Alteração para atender os status da TISS
					BCI->(reclock("BCI",.F.))
					BCI->BCI_STTISS := "3"
					If BCI->(FieldPos("BCI_USRLIB")) > 0 .And. BCI->(FieldPos("BCI_DTHRLB")) > 0
						BCI->BCI_USRLIB	:= __cuserid
						BCI->BCI_DTHRLB	:= Dtos(dDatabase) + " - " + Time()
					EndIf
					BCI->(MsUnlock())
										
					//TODO Criacao PE PLS498OK
					If ExistBlock( "PLS498OK" )
						ExecBlock("PLS498OK",.F.,.F.)
					EndIf

					If BCI->BCI_VLRGUI == 0
						PLSATUPP(,,,.T.,cCodOpe,cCodLDP,cCodPEG)	
					EndIf
					MsgInfo(STR0173) //"Concluído com sucesso!"    
				Endif
			Else
				MsgAlert(STR0174, STR0061) //"Não será possível liberar para pagamento! Todas as guias devem estar com a fase pronta." # "Atenção"
			EndIf
		Else
			MsgAlert(STR0175, STR0061) //"Esta PEG não possui guias." # "Atenção"
		EndIf
		
		(AliasTMP)->(DbCloseArea())
	EndIf
EndIf

Return
/*/{Protheus.doc} PLSRetHash
//Carrega/inicializa o objeto HashMap solicitado
@author victor.silva
@since 19/10/2016
@version 1.0
@param nHashId, numerico, ID do Hash a ser retornado
@return tHashMap, objeto solicitado conforme ID.
/*/
function PLSRetHash(nHashId)
local lHashMap 	:= !IsSrvUnix()

//Inicializa/Retorna o objeto solicitado
do case
case nHashId == HASH_COMPO  
	
	if ValType(__oCompo) == "U"
		PLSHashIni(@__oCompo,lHashMap)
	endif
	
	return __oCompo
	
case nHashId == HASH_RETTAB 
	
	if ValType(__oRetTab) == "U"
		PLSHashIni(@__oRetTab,lHashMap)
	endif
	
	return __oRetTab
	
case nHashId == HASH_USNIV  
	
	if ValType(__oRETUSNV) == "U"
		PLSHashIni(@__oRETUSNV,lHashMap)
	endif
	
	return __oRETUSNV
	
case nHashId == HASH_RETUCO 
	
	if ValType(__oRETUco) == "U"
		PLSHashIni(@__oRETUco,lHashMap)
	endif
	
	return __oRETUco
	
case nHashId == HASH_RETREA 
	
	if ValType(__oRETRea) == "U"
		PLSHashIni(@__oRETRea,lHashMap)
	endif
	
	return __oRETRea
	
case nHashId == HASH_RETCOQT
	
	if ValType(__oRETCopQt) == "U"
		PLSHashIni(@__oRETCopQt,lHashMap)
	endif
	
	return __oRETCopQt
	
case nHashId == HASH_CALCEVE
	
	if ValType(__oPlsCalcEv) == "U"
		PLSHashIni(@__oPlsCalcEv,lHashMap)
	endif
	
	return __oPlsCalcEv
	
case nHashId == HASH_CALCCOP
	
	if ValType(__aCalcCop) == "U"
		PLSHashIni(@__aCalcCop,lHashMap)
	endif
	
	return __aCalcCop
	
case nHashId == HASH_AUTP   

	if ValType(__aPlsAutp) == "U"
		PLSHashIni(@__aPlsAutp,lHashMap)
	endif

	return __aPlsAutp

case nHashId == HASH_BYPFAS 
	
	if ValType(__oBypFas) == "U"
		PLSHashIni(@__oBypFas,lHashMap)
	endif
	
	return __oBypFas
	
endcase

return NIL

/*/{Protheus.doc} PLSHashIni
Inicializa a variavel de controle de itens que ja foram auditados
@type function
@author victor.silva
@since 18/10/2016
/*/
function PLSHashIni(xObj,lHashMap)

if lHashMap
	xObj := THashMap():New()
else
	xObj := {} 
endif

return

/*/{Protheus.doc} PLSSetHash
//Alimenta o objeto HashMap (ou array caso o servidor for LINUX )
@author victor.silva
@since 20/10/2016
@version 1.0
@param xKey, caracter, Chave para guardar o conteudo a ser acessado posteriormente
@param xVarRet, caracter, Variavel onde sera armazenado o retorno 
@param xObj, caracter, Objeto/Array pai
@return boolean, localizou o objeto no Hash solicitado?
/*/

function PLSSetHash(xKey,xVarPut,xObj)
local nPos		:= 0
local lRet		:= .F. 
local lHashMap 	:= !IsSrvUnix()

if lHashMap
	lRet := xObj:Set(xKey,xVarPut)
else
	lRet := .T.
	aAdd(xObj,{xKey,xVarPut})
endif

return lRet

/*/{Protheus.doc} PLSGetHash
Retorna objeto Contido dentro de um HashMap (ou array caso o servidor for LINUX) e o transfere parauma variavel de referencia 
@author victor.silva
@since 20/10/2016
@version 1.0
@param xKey, caracter, Chave para guardar o conteudo a ser acessado posteriormente
@param xVarRet, caracter, Variavel onde sera armazenado o retorno 
@param xObj, caracter, Objeto/Array pai
@return boolean, localizou o objeto no Hash solicitado?
/*/
function PLSGetHash(xKey,xVarRet,xObj)
local nPos		:= 0
local lRet		:= .F. 
local lHashMap 	:= !IsSrvUnix()

//Retorna o objeto de dados conforme configuracao do servidor
if lHashMap
	lRet := xObj:Get(xKey,xVarRet)
else
	if (Len(xObj) > 0) .And. (lRet := (nPos := aScan(xObj,{|x| x[1] == xKey})) > 0)
		if ValType(xObj[nPos,2]) == "A"
			xVarRet := aClone(xObj[nPos,2])
		else
			xVarRet := xObj[nPos,2]
		endif
	endif
endif

return lRet

/*/{Protheus.doc} PRetoCompo
//Carrega o array para ser utilizado com o objeto THashMap para melhora de performace.
@author totvs
@since 11/07/2016
/*/
Function PRetoCompo()
Return(__oCompo)


/*/{Protheus.doc} PRetoRetTab
//Carrega o array para ser utilizado com o objeto THashMap para melhora de performace.
@author totvs
@since 11/07/2016
/*/

Function PRetoRetTab()
Return(__oRetTab)

/*/{Protheus.doc} PRetoRetUsNv
//Carrega o array para ser utilizado com o objeto THashMap para melhora de performace.
@author totvs
@since 11/07/2016
/*/
Function PRetoRetUsNv()
Return(__oRETUSNV)

/*/{Protheus.doc} PRetoRetUco
//Carrega o array para ser utilizado com o objeto THashMap para melhora de performace.
@author totvs
@since 11/07/2016
/*/
Function PRetoRetUco()
Return(__oRETUco)

/*/{Protheus.doc} PRetoRetRea
//Carrega o array para ser utilizado com o objeto THashMap para melhora de performace.
@author totvs
@since 11/07/2016
/*/
Function PRetoRetRea()
Return(__oRETRea)

/*/{Protheus.doc} PRetoRetRea
//Carrega o array para ser utilizado com o objeto THashMap para melhora de performace.
@author totvs
@since 11/07/2016
/*/
Function PRetoRetCop()
Return(__oRETCopQt)

/*/{Protheus.doc} PRetCalEve
//Carrega o array para ser utilizado com o objeto THashMap para melhora de performace.
@author totvs
@since 11/07/2016
/*/
Function PRetCalEve()
Return(__oPlsCalcEv)


/*/{Protheus.doc} PRetoCalcCop
//Carrega o array para ser utilizado com o objeto THashMap para melhora de performace.
@author totvs
@since 11/07/2016
/*/
Function PRetoCalcCop()
Return(__aCalcCop)


/*/{Protheus.doc} PRetAutp
//Carrega o array para ser utilizado com o objeto THashMap para melhora de performace.
@author totvs
@since 11/07/2016
/*/
Function PRetAutp()
Return(__aPlsAutp)


/*/{Protheus.doc} PLBE4USUAR
//Função para o X3_VALID do campo BE4_USUARI, para que se comporte diferente no proc contas (Resumo) e no atendimento (Solicitação)
@author Oscar Zanin
@since 12/04/2017
/*/
Function PLBE4USUAR()

Local lRet := .F.

If(Empty(M->BE4_USUARI))
	lRet := .T.
Else
	If IsInCallStack("PLSA500")
		lRet := (PLSA090USR(M->BE4_USUARI,IIF(EmpTy(M->BE4_DATPRO), dDataBase, M->BE4_DATPRO),M->BE4_HORPRO,"BE4",,,,,,,,,,,,,,,,,,,.T.))
	else
		lRet := (PLSA090USR(M->BE4_USUARI,dDataBase,M->BE4_HORPRO,"BE4",,,,,,,,,,,,,,,,,,,.T.))                      
	EndIf
EndIf
Return lRet

/*/{Protheus.doc} PLSBCIxBXX
//Função para verificar se o XML referente à geração de um PEG foi completamente importado
//lRet = .T. = Arquivo não importado totalmente
//Tem que estar posicionado no BCI!!
@author Oscar Zanin
@since 12/04/2017
/*/
Function PLSBCIxBXX(lHelp)
Local lRet := .F.
Default lHelp := .T.

If BCI->BCI_CODLDP == PLSRetLdp(2)
	If BCI->(FieldPos("BCI_IDXML")) > 0 .AND. !(empTy(BCI->(BCI_IDXML)))
		BXX->(DbSetOrder(8))
		If BXX->(MsSeek(xFilial("BXX") + BCI->(BCI_CODOPE+BCI_CODRDA+BCI_IDXML))) .AND. BXX->BXX_STATUS <> '3'
			If lHelp
				MsgStop("O arquivo referente à este Protocolo ainda não foi Importado ou sua importação foi incompleta. Somente será possível prosseguir após a importação completa do arquivo", "Alerta")
			Else
				ConOut(BCI->( BCI_CODOPE + BCI_CODLDP + BCI_CODPEG) + ": O arquivo referente à este Protocolo ainda não foi Importado ou sua importação foi incompleta. Somente será possível prosseguir após a importação completa do arquivo")
			EndIf
			lRet := .T.
			EndIf
	else
		BXX->(DbSetOrder(2))
		If BXX->(MsSeek(xFilial("BXX") + BCI->(BCI_CODOPE+BCI_CODRDA+BCI_CODPEG))) .AND. BXX->BXX_STATUS <> '3'
			If lHelp
				MsgStop("O arquivo referente à este Protocolo ainda não foi Importado ou sua importação foi incompleta. Somente será possível prosseguir após a importação completa do arquivo", "Alerta")
			Else
				ConOut(BCI->( BCI_CODOPE + BCI_CODLDP + BCI_CODPEG) + ": O arquivo referente à este Protocolo ainda não foi Importado ou sua importação foi incompleta. Somente será possível prosseguir após a importação completa do arquivo")
			EndIf
			lRet := .T.
		EndIf
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} PLSSTCPG
//Função para a chamada do botão de cancelar PEG.
//Necessária para verificação se o arquivo XML foi completamente imprtado.
@author Oscar Zanin
@since 25/04/2017
/*/
function PLSSTCPG()

Local xRet := Nil

	If !(PLSBCIxBXX())
		xRet := PLCANCPEG()
	EndIf
Return xRet

/*/{Protheus.doc} PLSSTMLT
//Função para a chamada do botão de mudança de fase em lote.
//Necessária para verificação se o arquivo XML foi completamente importado
@author Oscar Zanin
@since 25/04/2017
/*/
function PLSSTMLT(nOpt)
	If !(PLSBCIxBXX())
	
		If nopt == 1
			Processa({||PLSA475FST(.T.,"PLS475    ",.T.,1)},"Processamento De Guias Por Lote","Processando Peg ... ",.T.)
		elseIf nOpt == 2
			PLSA475FST(.T.,"PLS475    ",.T.)
		EndIf
	EndIf
Return 
