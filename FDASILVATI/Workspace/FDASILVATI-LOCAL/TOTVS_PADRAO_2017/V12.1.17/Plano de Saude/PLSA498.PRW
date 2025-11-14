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
#define K_AnaGlo   	 10

#DEFINE G_CONSULTA  "01"
#DEFINE G_SADT_ODON "02"
#DEFINE G_SOL_INTER "03"
#DEFINE G_REEMBOLSO "04"
#DEFINE G_RES_INTER "05"
#DEFINE G_HONORARIO "06"
#DEFINE G_ANEX_QUIM "07"
#DEFINE G_ANEX_RADI "08"
#DEFINE G_ANEX_OPME "09"
#DEFINE G_REC_GLOSA "10"
#DEFINE G_PROR_INTE "11"

#define RECBRANCO    " "
#define SEMRECURSO   "0"
#define RECPROTOCO   "1"
#define RECANALISE   "2"
#define RECAUTORIZ   "3"
#define RECNEGADO    "4"
#define RECAUTPARC   "5"

STATIC cFiltroBCI	:= ""
STATIC aMatGui		:= ""
STATIC cCodOpe    	:= ""

/*/{Protheus.doc} PLSA498
@description Guias por PEG 
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498(cProcesso)
local __nFor     := 0
local nI		 := 0
local lFiltroAd  := .F.
local lFiltroAd2 := .F.
local cAlias     := "BCI"
local cSQL		 := ""
local aCores     := {}
local aOrdCmp	 := {}
local aFilAdic   := iif(empty(cProcesso),PLSA498FAD(),{})
local cOperad    := PLSRtCdUsr()
local cIntPad    := PlsIntPad()
local cCampos 	 := "BCI_DESGUI, BCI_DESFAS, BCI_DESSTA, BCI_CODOPE, BCI_CODLDP, BCI_CODPEG, BCI_PROTOC, BCI_SEQNFS, BCI_TIPSER, BCI_DESSER, BCI_CODRDA, BCI_NOMRDA, BCI_ANO, BCI_MES, " + ;
					"BCI_DATREC, BCI_DTDIGI ,BCI_QTDEVE, BCI_QTDEVD, BCI_QTDDIG, BCI_VLRGLO, BCI_VLRAPR "
local aAux 	  	 := strToArray(cCampos,',')

private aCdCores 	:= {}
private aRotina  	:= menuDef(cProcesso)
private oBrwBCI		:= nil
private cCadastro	:= STR0011 //"Digitacao de Contas Medicas - Selecione o PEG"
private __nRecBE4	:= 0								// Guarda o recno da BE4 especificamente para ser restaurado ao acessar a consulta padrão do campo BE4_GUIINT
private lenvEmail	:= GetNewPar("MV_PLEMAIG",.T.) // retira a obrigatoriaedade de enviar email para o preatador
private cCodIntSxb	:= ""

default cProcesso:= ''

if !findFunction("PLS720FUN") .or. !findFunction("PLSEXMCTB")
	Final('Necessário atualizar ambiente fonte PLS720FUN/PLSXFUN')
endIf

//TISS 2.2 - Requisitos minimos é a existencia da tabela BRI e a existencia da função PLSRETLDP
if ! ( PLSALIASEX("BRI") .And. findFunction("PLSRETLDP") )
	Final("Necessário atualizar pacote da TISS 2.2 para se utilizar esta funcionalidade.")
endIf

//Filtro
if empty(cProcesso)
	if ! aFilAdic[1]
		return
	else
		lFiltroAd  := !empty(aFilAdic[2])
		lFiltroAd2 := !empty(aFilAdic[3])
	endIf
endIf

PL498CarCr()

setKey(VK_F2 ,{|| PL498fil() })

//Monta dados do aCores...                                            
PLSMCorCM(aCores,aCdCores,"BCI")

//Monta filtro padrao...
if empty(cProcesso)
	cFiltroBCI := "BCI_FILIAL == '" + xFilial("BCI") + "' .and. BCI_CODOPE == '" + PLSINTPAD() + "' "
else
	cFiltroBCI := "BCI_FILIAL == '" + xFilial("BCI") + "' .and. BCI_CODOPE == '" + PLSINTPAD() + "' .and. BCI_PROCES == '" + cProcesso + "' "
endIf

if lFiltroAd
   cFiltroBCI += " .and. BCI_TIPGUI $ '" + allTrim(aFilAdic[2]) + "'"
endIf

if lFiltroAd2
	cFiltroBCI += allTrim(aFilAdic[3])
endIf

//Browse
BX4->(dbSetOrder(1))
if BX4->(MsSeek(xFilial("BX4") + cOperad + cCodOpe ) )

	if  BX4->(fieldPos("BX4_CLARDA")) > 0 .And. BX4->(fieldPos("BX4_AUDITO")) > 0 .And. BCI->(fieldPos("BCI_TIPPRE")) > 0

		cRDA := allTrim(BX4->BX4_CLARDA)

		if BX4->BX4_AUDITO == "1" .And. !empty(cRDA)
			cFiltroBCI += " .and. BCI_TIPPRE $ '" + cRDA +"' "
		endIf
	endIf
endIf

for nI := 1 To Len(aaux)
	If getSX3Cache(aAux[nI], "X3_BROWSE") == "S"
		aadd(aOrdCmp, {getSX3Cache(aAux[nI], "X3_TITULO"), aAux[nI], getSX3Cache(aAux[nI], "X3_TIPO"), , , getSX3Cache(aAux[nI], "X3_TAMANHO"), getSX3Cache(aAux[nI], "X3_DECIMAL")})
	EndIf
Next

//Area e idx
dbSelectArea("BCI")
BCI->(dbSetOrder(1)) //BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG+BCI_FASE+BCI_SITUAC
BCI->(dbGotop())

//Browse
oBrwBCI := FWmBrowse():New()
oBrwBCI:setAlias('BCI')
oBrwBCI:setDescription(cCadastro)
oBrwBCI:setFilterdefault(cFiltroBCI)
oBrwBCI:setFields(aOrdCmp)

//Inclui legenda
if len(aCores) > 0

	for nI := 1 to len(aCores)
		if ( nPos := aScan(aCdCores,{|x| x[1] == aCores[nI,2]}) ) > 0
			oBrwBCI:addLegend( aCores[nI,1], aCores[nI,2], aCdCores[nPos,2] )
		endIf
	next
	
endIf

oBrwBCI:activate()

//Limpa objetos HASH da memoria. 
PLClearHM(1)

return

/*/{Protheus.doc} PLSA498AUX
@description Recebe do mBrowse e chama a funcao correta...
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498AUX(cAlias,nReg,nOpc,cChavGui)
local lRet 		:= .F.
local nRec		:= BCI->(recno())
local cRdmake   := ""
local cAliasBrw := ""
default cChavGui:= ""

//Alteração para atender os status da TISS
if BCI->BCI_STTISS < "2"
	BCI->(reclock("BCI",.F.))
		BCI->BCI_STTISS := "2"
	BCI->( MsUnlock() )
endIf

if PLSBCIxBXX()
	return
endIf


//Verifica se e o operador de gerenciamento

if !PLSVEROPE()
	return
endIf

//Posiciona no Tipo de Guia...

if valType(cChavGui) <> 'C'
	cChavGui := ""
endIf

//Posiciona no Tipo de Guia...

BCL->( dbSetOrder(1) ) //BCL_FILIAL + BCL_CODOPE + BCL_TIPGUI
if !BCL->( MsSeek(xFilial("BCL")+BCI->(BCI_CODOPE+BCI_TIPGUI) ) )
	Help("",1,"PLSA498BCL")
	return
endIf

cAliasBrw 	:= BCL->BCL_ALIAS

if existBlock("PLS498LC")
	lRet := execBlock("PLS498LC",.F.,.F., {nReg})
	if ! lRet
		return
	endIf
endIf

if nOpc == K_Visualizar
	nOpc := K_Alterar
endIf

//Tratamento das guias ( PLSA500 )

if BCL->BCL_TIPORD == "1"
	cRdMake   :=  "{ || "+allTrim(BCL->BCL_RDMAKE)+"(cAliasBrw,nReg,nOpc,cChavGui) } "
else
	cRdMake   := "{ || U_"+allTrim(BCL->BCL_RDMAKE)+"(cAliasBrw,nReg,nOpc,cChavGui) } "
endIf

eval(&cRdMake)

dbSelectArea("BCI")
BCI->(dbGoto(nRec))

return

/*/{Protheus.doc} PLSA498PES
@description Pesquisa
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498PES(cAlias,nReg,nOpc,lProcesso)
local nFor		:= 0
local nTipo 	:= 0
local nOrdBCI   := BCI->(indexOrd())
local cTipGui	:= ""
local cnil  	:= ""
local oDlg		:= nil
local oCombGui  := nil
local oPesquisa	:= nil
local onil		:= nil
local oFolder	:= nil
local aAux		:= {}
local cCadastro := "Pesquisar"
local bOK       := {|| nTipo := oFolder:nOption,oDlg:End() }
local bCancel   := {|| oDlg:End() }
local cCodOpe   := PLSINTPAD()
local cCodLDP   := BCI->BCI_CODLDP
local nTamPEG   := tamSX3("BCI_CODPEG")[1]
local nTamRDA   := tamSX3("BCI_CODRDA")[1]
local cPEG      := space( tamSX3("BCI_CODPEG")[1] )
local cCodRDA   := space( tamSX3("BCI_CODRDA")[1] )
local cNomRDA   := space( tamSX3("BAU_NOME")  [1] )
local cNumGuia	:= space( tamSX3("BE4_NUMERO")[1] )
local cNumImp	:= space( tamSX3("BE4_NUMIMP")[1] )
local cNumSen	:= space( tamSX3("BE4_SENHA") [1] )
local cNuSeOp	:= space( tamSX3("BE4_NRAOPE")[1] )
local cNuNuAut	:= space( tamSX3("BEA_ANOAUT")[1]+tamSX3("BEA_MESAUT")[1]+tamSX3("BEA_NUMAUT")[1] )

default lProcesso:= .f.

//se nao tem tipo de guia conforme filtro monta do bcl
if empty(aMatGui)

	PLSMCorCM(,aAux,"BCI")

   	aMatGui := {}
   	for nFor := 1 to len(aAux)
   		aadd(aMatGui, allTrim(str(val(aAux[nFor,3]))) + '=' + aAux[nFor,2] )
   	next
   	aAux := {}
   	
endIf

//Define dialogo...

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008.2,008.3 TO 025,060 OF GetWnddefault()
oDlg:lEscClose := .F.
odlg:nwidth    := 603
odlg:ntop      := 155
odlg:nleft     := 100

SIX->(dbSetOrder(1))
if  SIX->(msSeek("BD59")) .And. SIX->(msSeek("BE49")) .And. SIX->(msSeek("BCI7"))

    @ 034,003 FOLDER oFolder SIZE 290,069 OF oDlg PIXEL PROMPTS  STR0012,; //"Numero do PEG <F5>"
                                                                  STR0013,; //"Codigo da Rede de Atendimento <F6>"
                                                                  STR0014,; //"Nome do Prestador <F7>"
                                                                  STR0015,;	 //"Numero da Guia <F8>"
                                                                  STR0016,;	 //"Numero Impresso <F9>"
                                                                  STR0017,;	 //"Senha <F10>"
                                                                  STR0018,; //"Nr Aut Operadora <F11>"
                                                                  STR0019 //"Nr Autor./Liber. <F12>"
	ofolder:nwidth := 580
else
    @ 034,003 FOLDER oFolder SIZE 196,069 OF oDlg PIXEL PROMPTS  STR0012,; //"Numero do PEG <F5>"
                                                                  STR0013,; //"Codigo da Rede de Atendimento <F6>"
                                                                  STR0014 //"Nome do Prestador <F7>"
endIf

//Configura Keys...

setKey(VK_F5 ,{|| oFolder:SetOption(1) })
setKey(VK_F6 ,{|| oFolder:SetOption(2) })
setKey(VK_F7 ,{|| oFolder:SetOption(3) })
setKey(VK_F8 ,{|| oFolder:SetOption(4) })
setKey(VK_F9 ,{|| oFolder:SetOption(5) })
setKey(VK_F10,{|| oFolder:SetOption(6) })
setKey(VK_F11,{|| oFolder:SetOption(7) })
setKey(VK_F12,{|| oFolder:SetOption(8) })

//Fonte

DEFINE FONT oFontAutor NAME "Currie" SIZE 000,-011

//1 - Numero do PEG <F5>

@ 005,005 SAY "Codigo Operadora      :" SIZE 100,010 PIXEL OF oFolder:aDialogs[1] FONT oFontAutor
@ 003,090 MSGET oPes03 VAR cCodOpe PICTURE "@R !.!!!" SIZE 010,010 PIXEL OF oFolder:aDialogs[1] F3 "BA0OPE" hasbutton

@ 020,005 SAY "Codigo local Digitacao:" SIZE 100,010 PIXEL OF oFolder:aDialogs[1] FONT oFontAutor
@ 018,090 MSGET oPes04 VAR cCodLDP PICTURE "@!" SIZE 010,010 PIXEL OF oFolder:aDialogs[1]

@ 035,005 SAY "Numero da PEG         :" SIZE 100,010 PIXEL OF oFolder:aDialogs[1] FONT oFontAutor
@ 032,090 MSGET oPes05 VAR cPEG PICTURE "@!"  SIZE 035,010 PIXEL OF oFolder:aDialogs[1]

//2 - Codigo da Rede de Atendimento <F6>

@ 005,005 SAY "Codigo Operadora      :" SIZE 100,010 PIXEL OF oFolder:aDialogs[2]  FONT oFontAutor
@ 003,090 MSGET oPes06 VAR cCodOpe PICTURE "@R !.!!!" SIZE 010,010 PIXEL OF oFolder:aDialogs[2] F3 "BA0OPE" hasbutton

@ 020,005 SAY "Codigo Rede Atend.    :" SIZE 100,010 PIXEL OF oFolder:aDialogs[2]  FONT oFontAutor
@ 018,090 MSGET oPes07 VAR cCodRDA PICTURE "@!"  SIZE 035,010 PIXEL OF oFolder:aDialogs[2]

//3 - Nome do Prestador <F7>

@ 005,005 SAY "Nome da Rede Atend.   :" SIZE 100,010 PIXEL OF oFolder:aDialogs[3]  FONT oFontAutor
@ 003,090 MSGET oPes08 VAR cNomRDA PICTURE "@!" SIZE 100,010 PIXEL OF oFolder:aDialogs[3]

//4 - Numero da Guia <F8>

@ 005,005 SAY "Tipo de Guia          :" PIXEL OF oFolder:aDialogs[4]  FONT oFontAutor
@ 003,090 MSCOMBOBOX oCombGui VAR cTipGui ITEMS aMatGui SIZE 150,010 PIXEL OF oFolder:aDialogs[4]

@ 020,005 SAY "Codigo local Digitacao:" SIZE 100,010 PIXEL OF oFolder:aDialogs[4] FONT oFontAutor
@ 018,090 MSGET oPes09 VAR cCodLDP PICTURE "@!" SIZE 010,010 PIXEL OF oFolder:aDialogs[4]

@ 035,005 SAY "Numero da Guia        :" SIZE 100,010 PIXEL OF oFolder:aDialogs[4] FONT oFontAutor
@ 032,090 MSGET oPes10 VAR cNumGuia PICTURE "@!"  SIZE 035,010 PIXEL OF oFolder:aDialogs[4]

//5 - Numero Impresso <F9>

@ 005,005 SAY "Numero Impresso:" SIZE 100,010 PIXEL OF oFolder:aDialogs[5] FONT oFontAutor
@ 003,063 MSGET oPes11 VAR cNumImp PICTURE "@!" SIZE 070,010 PIXEL OF oFolder:aDialogs[5]

//6 - Senha <F10>

@ 005,005 SAY "Senha:" SIZE 100,010 PIXEL OF oFolder:aDialogs[6] FONT oFontAutor
@ 003,030 MSGET oPes12 VAR cNumSen PICTURE "@!" SIZE 035,010 PIXEL OF oFolder:aDialogs[6]

//7 - Nr Aut Operadora <F11>

@ 005,005 SAY "Nr Autorizacao Operadora:" SIZE 100,010 PIXEL OF oFolder:aDialogs[7] FONT oFontAutor
@ 003,096 MSGET oPes13 VAR cNuSeOp PICTURE "@!" SIZE 035,010 PIXEL OF oFolder:aDialogs[7]

//8 - Nr Autor./Liber. <F12>

@ 005,005 SAY "Nr Autorizacao/Liberacao:" SIZE 100,010 PIXEL OF oFolder:aDialogs[8] FONT oFontAutor
@ 003,096 MSGET oPes14 VAR cNuNuAut PICTURE "@!" SIZE 100,010 PIXEL OF oFolder:aDialogs[8]

//Ativa dialogo...

ACTIVATE MSDIALOG oDlg ON INIT eval( {||enChoiceBar(oDlg,bOK,bCancel,.F.,{}) } ) CENTERED

//Desativa keys...

SET KEY VK_F5  TO
SET KEY VK_F6  TO
SET KEY VK_F7  TO
SET KEY VK_F8  TO
SET KEY VK_F9  TO
SET KEY VK_F10 TO
SET KEY VK_F11 TO
SET KEY VK_F12 TO

//Opcao selecionada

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

//Fim da Rotina...

if nTipo == 1 .And. FunName() == "PLSA175"
	BCI->(dbSetOrder(1))
else
	BCI->(dbSetOrder(nOrdBCI))
endIf

return

/*/{Protheus.doc} PLSA498LOC
@description localiza dados
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
static function PLSA498LOC(cCodOpe,cCodLDP,nTamPEG,cPEG,cTipo,cCodRDA,cNomRDA,nTamRDA,cTipGui,cNumGuia,cNumImp,cNumSen,cNuSeOp,lProcesso)
local nIdx		:= 0
local nIdxFixo 	:= 0
local lRet		:= .T.
local cCodPeg	:= ""
local cAlias	:= ""
local cChave	:= ""
local cNumAux	:= ""
local cNumero	:= ""
local cAliasPes	:= ""
local aMostra	:= {}
local aRet		:= {}

default cNumGuia	:= ""
default cTipGui		:= ""
default cNumImp		:= ""
default cNumSen		:= ""
default cNuSeOp		:= ""
default lProcesso	:= .f.

//PEG...

if cTipo == "1" .And. !empty(cPEG)
	BCI->(dbSetOrder(1)) //BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_FASE + BCI_SITUAC
	lRet := BCI->( msSeek( xFilial("BCI") + cCodOpe + cCodLDP + strZero( val(cPEG),nTamPEG ) ) )

//Rda

elseIf cTipo == "2" .And. ! empty(cCodRda)
	BCI->(dbSetOrder(5)) //BCI_FILIAL+BCI_OPERDA+BCI_CODRDA+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG+BCI_FASE+BCI_SITUAC
	lRet := BCI->(msSeek( xFilial("BCI") + cCodOpe + strZero( val(cCodRDA),nTamRDA ) ) )

//Nome Rda

elseIf cTipo == "3" .And. ! empty(cNomRDA)
	BCI->(dbSetOrder(6)) //BCI_FILIAL+BCI_NOMRDA+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG+BCI_FASE+BCI_SITUAC
	lRet := BCI->( MsSeek(xFilial("BCI") + allTrim(cNomRDA) ) )

//Numero da Guia

elseIf cTipo == "4" .and. !empty(cNumGuia)

	if empty(cTipGui) .Or. empty(cNumGuia) .Or. empty(cCodLDP)
		aviso("Atenção","Necessário preencher todos os parâmetros",{"Ok"},1)
		return(.f.)
	endIf

	cTipGui  := strZero(val(cTipGui),2)
	cNumGuia := strZero(val(cNumGuia),len(cNumGuia))
	
	//Tipo de Guia ...
	
	BCL->(dbSetOrder(1)) //BCL_FILIAL + BCL_CODOPE + BCL_TIPGUI
	BCL->(msSeek(xFilial('BCL') + cCodOpe + cTipGui))

	cAlias := BCL->BCL_ALIAS

	if cAlias <> 'BD5'
		cChave := cCodOpe + cCodLDP + cNumGuia
	else
		cChave := cCodOpe + cCodLDP + cNumGuia + cTipGui
	endIf

	&( cAlias+'->( dbSetOrder(9) )' ) //XXX_FILIAL + XXX_CODOPE + XXX_CODLDP + XXX_NUMERO  + ( XXX_TIPGUI )
	&( cAlias+'->( MsSeek( xFilial("'+cAlias+'")+"'+cChave+'") )' )

	cCodPeg := &( cAlias+'->'+cAlias+'_CODPEG' )

	dbSelectArea("BCI")
	dbSetOrder(7) //BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_TIPGUI
	lRet := MsSeek( xFilial("BCI")+cCodOpe+cCodLDP+cCodPeg+cTipGui )

//Numero do Impresso
elseIf cTipo $ "5,6,7"
	   
	//Pega consulta															
	Do Case
		Case cTipo == "5"
			cCamPes	:= '_NUMIMP'
			cNumAux	:= cNumImp
			nIdx 	:= 6
		Case cTipo == "6"
			cCamPes := '_SENHA'
			cNumAux	:= cNumSen
			nIdx	:= 7
		Case cTipo == "7"
			cCamPes := '_NRAOPE'
			cNumAux	:= cNuSeOp
			nIdx	:= 8
	EndCase
	
	//Msg se em branco
	
	if empty(cNumAux)
		aviso("Atenção","Necessário preencher o parâmetro",{"Ok"},1)
		return(.F.)
	endIf
	
	//Tipo de Guia ...
	
	BCL->(dbSetOrder(1)) //BCL_FILIAL + BCL_CODOPE + BCL_TIPGUI
	if !BCL->(msSeek(xFilial('BCL')+cCodOpe))
		aviso("Atenção",STR0031+cCodOpe,{"Ok"},1)
		return
	endIf
	
	//Procura todos os numeros de impressos iguais								
	
	cAliasPes := ""
	nIdxFixo  := nIdx
	
	while !BCL->(Eof()) .And. BCL->BCL_CODOPE == cCodOpe

		nRecBCL := BCL->( recno() )

		if !(BCL->BCL_ALIAS $ cAliasPes)

			cAlias := allTrim(BCL->BCL_ALIAS)

			if cAlias $ "B4A/B4D"
				BCL->(dbGoto(nRecBCL))
				BCL->(dbSkip())
				loop
			endIf
			
			if cAlias $ "B4Q"
				nIdx := 6
			else
				nIdx := nIdxFixo
			endIf

			cAliasPes += "," + cAlias
			(cAlias)->( dbSetOrder(nIdx) )

			if PlFoundImp(cAlias,cNumAux,nIdx,cTipo)

				while .T.

					aadd( aMostra,{	;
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

					if cNumAux <> (cAlias)->&( cAlias+cCamPes )
						Exit
					endIf
				endDo
			endIf
		endIf

		BCL->(dbGoto(nRecBCL))
		BCL->(dbSkip())
	endDo
	
	//Verifica se encontrou mais de um
	
	if len(aMostra) > 0
		if len(aMostra) > 1
			
			//Crigen
			
			aRet := PLSCRIGEN(aMostra,{	;
				{STR0032,"@C",60},; 	   		//1-"Tipo de Guia"
				{STR0033,__cPictUsr,70 },; 		//2-"Matricula"
				{STR0034,"@C",70 },; 			//3-"Matricula Ant."
				{STR0035,"@C",100 },; 	   		//4-"Usuario"
				{"RDA","@C",100 },;            //5-"Rda"
				{STR0036,"@C",40 },; 			//6-"Operadora"
				{STR0037,"@C",40 },; 			//7-"Cd local Dig"
				{STR0038,"@C",40 },; 			//8-"Codigo PEG"
				{STR0039,"@C",40 },; 			//9-"Guia"
				{STR0040,"@C",40 },; 			//10-"Senha"
				{STR0041,"@C",70 },; 			//11-"Nr. Aut. Operadora"
				{STR0042,"@C",50 },; 			//12-"Dt. Digitacao"
				{STR0043,"@C",50 } },STR0044) 	//13-"Dt. Evento"###"Selecione o registro desejado"
			
			//Resultado
			
			if aRet[1]
				cCodLDP := aMostra[aRet[2],7]
				cCodPeg := aMostra[aRet[2],8]
				cTipGui := aMostra[aRet[2],14]
				cNumero := aMostra[aRet[2],9]
			else
				return(aRet[1])
			endIf

		else
			cCodLDP := aMostra[1,7]
			cCodPeg := aMostra[1,8]
			cTipGui := aMostra[1,14]
			cNumero := aMostra[1,9]
		endIf
		
		//Posiciona no registro encontrado
		
		BCI->( dbSetOrder(7) ) //BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_TIPGUI
		lRet := BCI->( MsSeek( xFilial("BCI") + cCodOpe + cCodLDP + cCodPeg + cTipGui ) )
		if lRet
			PLSA498AUX("BCI",BCI->(recno()),K_Alterar, cCodOpe + cCodLDP + cCodPeg + cNumero)
		endIf
	else
		lRet := .F.
	endIf

//Numero da Autorizacao Operadora

elseIf cTipo $ "8"
	BEA->(dbSetOrder(1)) //BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT
	lRet := BEA->(msSeek( xFilial("BEA")+cCodOpe + allTrim(cNuSeOp) ) )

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

//processo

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

//Fim da Rotina...

return(lRet)

/*/{Protheus.doc} PLSA498FAD
Pede para selecionar um filtro de tipo de guias.
@type function
@author PLS TEAM
@since 15.08.02
@version 1.0
/*/
function PLSA498FAD(lFase)
local oDlg 		:= nil
local oCombFase := nil
local oSay 		:= nil
local nOpca 	:= 0
local nFor 		:= 0
local nColIni 	:= 005
local nLinIni 	:= 010
local cFiltro 	:= ""
local cFiltro2 	:= ""
local cOpcFase 	:= ""
local cGuia 	:= ""
local xGrvChk	:= ""
local cNameChk	:= ""
local dDatPagto := cTod("")
local cProtDe 	:= space(tamSX3("BCI_CODPEG")[1])
local cProtAte 	:= cProtDe
local aCombFase := { "",STR0045,"2=Conferência",STR0046,STR0047 }  //"1=Em digitacao"###"3=Pronto"###"4=Faturada"
local bOK     	:= { || nOpca := 1, iif(valType(oDlg) == 'O',oDlg:End(),oDlg:End()) }
local bCancel 	:= { || nOpca := 0, iif(valType(oDlg) == 'O',oDlg:End(),oDlg:End()) }
local aCores 	:= {}
local aCdCores 	:= {}
local aChk 		:= {}
local lAllCheck := .t.
local aMatFilt  := {.T., "", ""}

private cRDADe		:= space(06)
private cRDAAt		:= space(06)
private clocalDe	:= space(04)
private clocalAt	:= space(04)
private cMesDe		:= space(02)
private cMesAt		:= space(02)
private cAnoDe		:= space(04)
private cAnoAt		:= space(04)
private _oCheckBox	:= nil

default lFase := .T.

//Define dialogo...
DEFINE MSDIALOG oDlg TITLE "Seleção de Dados" FROM 0015,0015 TO 037, 090 OF GetWnddefault()

//Busca propriedades de guias x cores...
PLSMCorCM(aCores,aCdCores,"BCI")

@ 045, 005  TO 150, 120 PIXEL OF oDlg LABEL 'Tipos de Guia'
@ 045, 123  TO 150, 280 PIXEL OF oDlg LABEL 'Filtros'

oScr := tScrollBox():new(oDlg,051,006,97,113,.t.,.t.,.f.)

for nFor := 1 to len(aCdCores)

	xGrvChk				:= "lChk" + strZero(nFor,2)
	&xGrvChk			:=	lFase
	
	cNameChk 			:= "oChk" + strZero(nFor,2)
	&cNameChk			:= tCheckBox():create(oScr)
	&cNameChk:cCaption	:= aCdCores[nFor,2]
	&cNameChk:nTop 		:= nLinIni
	&cNameChk:nLeft	 	:= nColIni
	&cNameChk:nWidth 	:= 240
	&cNameChk:nHeight 	:= 009
	&cNameChk:bSetGet 	:= &( "{|u| iif( pCount() == 0, " + xGrvChk + "," + xGrvChk + " := u ) } " )    
	
	aadd(aChk, &('oChk' + strZero(nFor,2)) )

	nLinIni += 20
	
next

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
@ nLinIni, 130 SAY  STR0055 PIXEL OF oDlg //"local Digitacao de:"
@ nLinIni, 178 MSGET clocalDe F3 "B6GPLS" SIZE 010,008 PIXEL OF oDlg
@ nLinIni, 222 SAY  STR0056 PIXEL  OF oDlg //"Ate: "
@ nLinIni, 234 MSGET clocalAt F3 "B6GPLS" SIZE 010,008 PIXEL OF oDlg

nLinIni += 16
@ nLinIni, 140 SAY  "Protocolo de:" PIXEL OF oDlg
@ nLinIni, 178 MSGET cProtDe F3 "BCI" SIZE 010,008 PIXEL OF oDlg
@ nLinIni, 222 SAY  " Ate:" PIXEL  OF oDlg
@ nLinIni, 234 MSGET cProtAte F3 "BCI" SIZE 010,008 PIXEL OF oDlg

nLinIni += 16
@ nLinIni, 162 SAY  STR0057 PIXEL  OF oDlg //"Fase: "
@ nLinIni, 178 MSCOMBOBOX oCombFase VAR cOpcFase ITEMS aCombFase SIZE 050,008 PIXEL OF oDlg

//Checkbox marca e desmarca todos
_oCheckBox := TCheckBox():New(35,5,"Marca/Desmarca todos",{||lAllCheck},oDlg,100,09,,,,,,,,.T.)
_oCheckBox:bChange := {|| PLSCheckAll(aChk, @lAllCheck, aCdCores)}

//Ativa a dialogo...
ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) CENTER

//Monta filtro dinamico...
if !empty(cMesDe)
	cMesDe   := strzero(val(cMesDe),2)
endIf

if !empty(cMesAt)
	cMesAt   := strzero(val(cMesAt),2)
endIf

if !empty(cProtDe)
	cProtDe  := strzero(val(cProtDe),tamSX3("BCI_CODPEG")[1])
endIf

if !empty(cProtAte)
	cProtAte := strzero(val(cProtAte),tamSX3("BCI_CODPEG")[1])
endIf

if nOpca == K_OK

	for nFor := 1 to len(aCdCores)

		xGrvChk := "lChk" + strZero(nFor,2)
		
		if &xGrvChk
			cFiltro += aCdCores[nFor, 3] + "/"
			cGuia   += allTrim(str(val(aCdCores[nFor, 3]))) + '=' + aCdCores[nFor, 2] + ","
		endIf
		
	next
	
	cFiltro := left(cFiltro, len(cFiltro) - 1)
	cGuia   := left(cGuia  , len(cGuia  ) - 1)
	
	for nFor := 1 to 7
	
		if nFor == 1
		
			if !empty(cMesDe) .or. !empty(cMesAt)
				cFiltro2 += " .and. BCI_MES >= '" + allTrim(cMesDe) + "'
				cFiltro2 += " .and. BCI_MES <= '" + allTrim(cMesAt) + "'
			endIf
			
		elseIf nFor == 2
		
			if !empty(cAnoAt)
				cFiltro2 += " .and. BCI_ANO >= '" + allTrim(cAnoDe) + "'
				cFiltro2 += " .and. BCI_ANO <= '" + allTrim(cAnoAt) + "'
			endIf
			
		elseIf nFor == 3
		
			if !empty(cRDAAt)
				cFiltro2 += " .and. BCI_CODRDA >= '" + allTrim(cRDADe) + "'
				cFiltro2 += " .and. BCI_CODRDA <= '" + allTrim(cRDAAt) + "'
			endIf
			
		elseIf nFor == 4
		
			if !empty(clocalAt)
				cFiltro2 += " .and. BCI_CODLDP >= '" + allTrim(clocalDe) + "'
				cFiltro2 += " .and. BCI_CODLDP <= '" + allTrim(clocalAt) + "'
			endIf
			
		elseIf nFor == 5
		
			if !empty(dDatPagto)
				cFiltro2 += " .and. BCI_DATPAG == '" + dTos(dDatPagto) + "'
			endIf
			
		elseIf nFor == 6
		
			if !empty(cOpcFase)
				cFiltro2 += " .and. BCI_FASE == '" + allTrim(cOpcFase) + "'
			endIf
			
		elseIf nFor == 7
		
			if !empty(cProtDe)
				cFiltro2 += " .and. BCI_CODPEG >= '" + allTrim(cProtDe) + "'
				cFiltro2 += " .and. BCI_CODPEG <= '" + allTrim(cProtAte) + "'
			endIf
			
		endIf
		
	next
	
endIf

//Retorna para a matric de pesquisa somente as guias selecionadas no filtro
aMatGui := strToArray(cGuia,',')

// Ponto de entrada para manipulação dos filtros das PEG´s
aMatFilt := { nOpca==K_OK, cFiltro, cFiltro2 }

If ExistBlock("PLS498FL")
  aMatFilt  := ExecBlock( "PLS498FL",.F.,.F., {aMatFilt} )
  cFiltro   := aMatFilt[2]
  cFiltro2  := aMatFilt[3]
EndIf

return( { iif(nOpca == K_OK,.t.,.f.),cFiltro,cFiltro2 } )

/*/{Protheus.doc} PLSA498TPG
@description Valida a inclusao do tipo de guia na inclusao da protocolo
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498TPG(cCodOpe,cTipGui)
local lRet 	:= .F.
local aArea	:= getArea()

BCL->( dbSetOrder(1) ) //BCL_FILIAL + BCL_CODOPE + BCL_TIPGUI
lRet := BCL->( MsSeek( xFilial("BCL") + cCodOpe + cTipGui ) )

if ! lRet
	Help("",1,"REGNOIS")
else
	lRet := BCL->BCL_PERINC == "1"

	if ! lRet
		Help("",1,"PLSA500NPI")
	endIf
endIf

restArea(aArea)

//Fim da Rotina...

return(lRet)

/*/{Protheus.doc} PLSA498MOV
@description Inclusao de peg/protocolo
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498MOV()

//Inclusao do procotolo

PLSA175MOV("BCI",0,K_Incluir)

//Fim da Rotina...

return

/*/{Protheus.doc} PLSA498Leg
@description Legenda
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498Leg()
local aArea := getArea()

brwLegenda("PEG","Legenda",aCdCores)

restArea(aArea)

return

/*/{Protheus.doc} PLSA498VIS
@description Visualizar
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498VIS(cAlias,nReg,nOpc)
BCI->(AXVisual(cAlias,nReg,nOpc))
return

/*/{Protheus.doc} PlFoundImp
@description Pesquisa numero do impresso
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PlFoundImp(cAlias,cNumAux,nIdx,cTipo)
local lRet := .F.
local nDif := 0
local nTotZ:= 0
local nTot := 0
local nTam := iif((cAlias)->( fieldPos(cAlias+"_NUMIMP") ) > 0,tamSX3(cAlias+"_NUMIMP")[1],0)

lRet := &( cAlias + '->( MsSeek( xFilial("' + cAlias + '")+"' + cNumAux + '") )' )

if cTipo == '5'

	if ! lRet
		
		cNumAux := allTrim(cNumAux)

		nTotZ := nTam-(len(cNumAux))
		
		while nTot + len(cNumAux) <> SX3->X3_TAMANHO .And. !lRet

			nDif := nTotZ - (nTam-(len(cNumAux)))
		
			lRet := &( cAlias+'->( MsSeek( xFilial("' + cAlias + '")+"' + StrZero(0,nTam-(len(cNumAux) ) ) + cNumAux + Space(nDif) + '") )' )
		
			if lRet == .F.
				Exit
			endIf
			
			nTot++
			nTam--
		endDo
		
	endIf
	
endIf

return lRet

/*/{Protheus.doc} menuDef
@description Utilizacao de menu Funcional 
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
static function menuDef(cProcesso)
local aPtoEnt	:= {}
local oPMile 	:= nil

Private aRotina	:= {}

default cProcesso := ""

aadd(aRotina,{ STR0001					,'PLSA498PES',0,K_Pesquisar		,0,.f.}) //"Pesquisar"
aadd(aRotina,{ STR0002  				,'PLSA498VIS',0,K_Visualizar	,0,nil}) //"Visualizar"

if empty(cProcesso)
	aadd(aRotina,{ "Incluir"			,'PLSA498MOV',0,K_Incluir		,0,nil})
else
	aadd(aRotina,{ "Vinc / Desv PEG"	,'PLSA499VIN',0,K_Incluir		,0,nil})
endIf

aadd(aRotina,{ "Selecionar"				,'PLSA498AUX',0,K_Visualizar	,0,nil}) //"Selecionar"
aadd(aRotina,{ STR0005  				,'PLSA175FAS',0,K_RetFas    	,0,nil}) //"Mudanca Fase"
aadd(aRotina,{ STR0006  				,'PLSPROCRGR',0,K_RetFas	 	,0,nil}) //"Retorno Fase"
aadd(aRotina,{ STR0007					,'PLSPROCRGR',0,K_RevPag	 	,0,nil}) //"Revalor. Pagto"
aadd(aRotina,{ STR0008					,'PLSPROCRGR',0,K_RetCob	 	,0,nil}) //"Revalor. Cobr."
aadd(aRotina,{ STR0009					,'PLSPROCRGR',0,K_RetCP		 	,0,nil}) //"Rev.Cobr./Pagto"
aadd(aRotina,{ STR0059					,'PLSA498RPT',0,0			 	,0,nil}) //"Conf. Intern. Pag."
aadd(aRotina,{ "Status do Peg"			,'PLSA498STP',0,0		 		,0,nil})
aadd(aRotina,{ "Gerenciar Peg"			,'PLSA498RES',0,0		 		,0,nil})
aadd(aRotina,{ "Transferência Guia"		,'PLSA498TRA',0,0		 		,0,nil})
aadd(aRotina,{ "Imp. Capa PEG"			,'PLSA498IMP',0,0 	 		 	,0,nil})

if getNewPar("MV_PLSDTPG",.F.)
	aadd(aRotina,{ "Reconsid. Geral" 	,'PLSA498ANG',0,K_AnaGlo		,0,nil}) //"Reconsid. Geral"
endIf
aadd(aRotina,{'&Proc. Red. Custo','PLSM250',0,0,0,nil})
aadd(aRotina,{ STR0010 ,'PLSA498LEG',0,0,0,.f.}) //"Legenda"

if PLSALIASEX("BOZ")
	aadd(aRotina,{ "Histórico GIH"			,'PLSGIH(BCI->(BCI_CODOPE+BCI_ANO+BCI_MES+BCI_CODPEG))' , 0 ,	K_Visualizar , 0, nil}) // Historico GIH
endIf

if PLSALIASEX("BVO")
	aadd(aRotina,{ "Glosar PEG Integralmente",'PlsGloPeg(.T.)', 0, K_Analise,0,nil }) //Glosa manual
endIf

aadd(aRotina,{ "F2-Filtro",'PL498fil()', 0, 4,0,nil })

if findFunction("PLSMILE")
	oPMile := PLSMILE():new('PLMOVMI',aRotina)
endIf

if getNewPar("MV_STATISS",.f.)
	aadd(aRotina,{ "Liberar para pagamento",' MsgRun("Processo em andamento...","Aguarde",{|| PLRTGUPEG()})', 0 ,K_Visualizar})
endIf

aadd(aRotina,{ "Cancelar PEG",'PLSSTCPG',0,0,0,nil})

if existBlock("PLS498MN")

	aPtoEnt := execBlock("PLS498MN",.F.,.F.)

	if valType(aPtoEnt) <> "A"
		
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "SIGAPLS - Retorno do ponto de entrada PLS498MN diferente de array por favor verifique." , 0, 0, {})
		
	else
		if len(aPtoEnt) >= 4
			aadd(aRotina,{aPtoEnt[1],aPtoEnt[2],aPtoEnt[3],aPtoEnt[4],0,nil})
		else
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "SIGAPLS - Retorno do ponto de entrada PLS498MN invalido." , 0, 0, {})	
		endIf
	endIf
endIf
return(aRotina)

/*/{Protheus.doc} PLSA498ANG
@description Reconsidera geral
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498ANG()
local oGetBDX	:= nil
local oDlg		:= nil
local nFreeze 	:= 000
local nMax 		:= 999
local nOpca 	:= 0
local lRet		:= .T.
local cChvBCI 	:= BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)
local cSuperDel := ""
local cLinOk 	:= "AllwaysTrue"
local cFieldOk 	:= "AllwaysTrue"
local cDelOk 	:= "AllwaysFalse"
local bOk 		:= {|| iif(PLSA498GLO(BCI->BCI_CODOPE,BCI->BCI_CODLDP,BCI->BCI_CODPEG,oGetBDX:aCols[oGetBDX:nAt,3]),(nOpca := 1,oDlg:End()),nil)}
local bDblClick := {|| iif(PLSA498GLO(BCI->BCI_CODOPE,BCI->BCI_CODLDP,BCI->BCI_CODPEG,oGetBDX:aCols[oGetBDX:nAt,3]),(nOpca := 1,oDlg:End()),nil)}
local bCancel 	:= {|| oDlg:End() }
local aCols		:= {}
local aHeader 	:= {}
local aTrab		:= {}
local aColsCri	:= {}
local aHeadCri 	:= {}
local aTrabCri	:= {}

//Verifica se e o operador de gerenciamento

if !PLSVEROPE()
	return
endIf

BDX->(dbSetOrder(1))
BCT->( dbSetOrder(1) ) //BCT_FILIAL + BCT_CODOPE + BCT_PROPRI + BCT_CODGLO

if BDX->( msSeek(xFilial("BDX")+cChvBCI) )

	STORE HEADER "BDX" TO aHeader For (allTrim(SX3->X3_CAMPO) $ "BDX_IMGCRI,BDX_NIVEL,BDX_CODGLO,BDX_DESGLO,BDX_INFGLO")

	if ! BDX->(MsSeek(xFilial("BDX")+cChvBCI))
		Help("",1,"PLSA500AC3")
		return
	endIf

	STORE COLS "BDX" TO aCols FROM aHeader VETTRAB aTrab;
							  while BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG) == xFilial("BDX")+cChvBCI;
								For (aScan(aCols, {|x| x[3]== BDX->BDX_CODGLO}) == 0) .And. BDX->BDX_CRIANA <> '1' .And. BDX->BDX_TIPGLO <> '3' .And.;
									!empty(BDX->BDX_NIVEL) .And. iif( BCT->( msSeek( xFilial("BCT")+BDX->(BDX_CODOPE+BDX_CODGLO))),BCT->BCT_RECGER == "1",.F.)

endIf

if len(aCols) == 0
	Aviso("Atenção","Não existem mais glosas para RECONSIDERAÇÃO GERAL",{"Ok"},1)
	lRet := .F.
endIf

if lRet

	aSize 	 := MsAdvSize()
	aObjects := {}

	aadd( aObjects, { 100, 50 , .T., .F., .F. } )
	aadd( aObjects, { 100, 100, .T., .T., .F. } )

	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )

	DEFINE MSDIALOG oDlg TITLE "Reconsideração Geral" FROM aSize[7],0 To aSize[6],aSize[5] OF GetWnddefault() Pixel

	@ aPosObj[1,1]+005,aPosObj[1,2]+005 SAY oSay PROMPT "Operadora:"   		SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+005,aPosObj[1,2]+060 SAY oSay PROMPT BCI->BCI_CODOPE 		SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

	@ aPosObj[1,1]+015,aPosObj[1,2]+005 SAY oSay PROMPT "local de Digitação:"	SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+015,aPosObj[1,2]+060 SAY oSay PROMPT BCI->BCI_CODLDP 		SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

	@ aPosObj[1,1]+005,aPosObj[1,2]+105 SAY oSay PROMPT "Código da PEG:"   	SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+005,aPosObj[1,2]+160 SAY oSay PROMPT BCI->BCI_CODPEG 		SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

	@ aPosObj[1,1]+015,aPosObj[1,2]+105 SAY oSay PROMPT "Rd. Atendimento:"   	SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+015,aPosObj[1,2]+160 SAY oSay PROMPT BCI->BCI_CODRDA+' - '+BCI->BCI_NOMRDA SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

	oGetBDX := MsNewGetDados():New(040,001,aPosObj[2][3]-005,aPosObj[2][4]-005,,,,,,,nMax,,,,oDLG,aHeader,aCols)
	oGetBDX:OBrowse:BlDblClick := bDblClick

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) })
endIf

if nOpca == 1
	PLSA498ANG()
endIf

//Fim da Rotina...

return

/*/{Protheus.doc} PLSA498GLO
@description Digitacao das contas medicas de acordo com o PEG
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498GLO(cCodOpe,cCodLDP,cCodPeg,cCodGlo)
local oDlg		:= nil
local oGetBDX	:= nil
local oGetCri	:= nil
local lRet		:= .T.
local lBCT		:= .F.
local lNextFase	:= .T.
local lProc		:= .F.
local lFindGui	:= .F.
local nFreeze 	:= 000
local nMax 		:= 999
local nOpca 	:= 0
local nIdx		:= 1
local cLinOk 	:= "AllwaysTrue"
local cDelOk 	:= "AllwaysFalse"
local cFieldOk 	:= "AllwaysTrue"
local cSuperDel := ""
local cTexto	:= ""
local cAlias	:= ""
local cNumero 	:= ""
local cGuias	:= ""
local bOk 		:= {|| nOpca := Aviso("Reconsiderar","Reconsiderar por Guia ou PEG?",{"GUIA","PEG"},1,"Selecione uma opção"),;
						( aRet := PL498RESP(),iif(aRet[1],(cTexto:= aRet[2],oDlg:End()),(nOpca:= 0,.F.) ))}
local bCancel 	:= {|| oDlg:End() }
local aCols		:= {}
local aHeader 	:= {}
local aTrab		:= {}
local aColsCri	:= {}
local aHeadCri 	:= {}
local aTrabCri	:= {}
local aInfo 	:= {}
local aPosObj 	:= {}
local aSize 	:= {}
local aObjects 	:= {}
local aItensGlo	:= {}
local aRet		:= {.F.}
local lBDXVLTXPG:= BDX->( fieldPos("BDX_VLTXPG") ) > 0
local lBDXVLRGTX:= BDX->( fieldPos("BDX_VLRGTX") ) > 0

default cCodOpe := ""
default cCodLDP := ""
default cCodPeg := ""
default cCodGlo := ""

if BCI->BCI_TIPGUI $ '01,02,04,06'
	cAlias := 'BD5'
elseIf BCI->BCI_TIPGUI $ '03,05'
	cAlias := 'BE4'
endIf

BDX->(dbSetOrder(1))
BCT->(dbSetOrder(1)) //BCT_FILIAL+BCT_CODOPE+BCT_PROPRI+BCT_CODGLO

if BCT->( msSeek(xFilial("BCT") + cCodOpe + cCodGlo ) )
	lBCT := .T.
endIf

STORE HEADER "BDX" TO aHeader For (allTrim(SX3->X3_CAMPO) $ "BDX_CODOPE,BDX_CODLDP,BDX_CODPEG,BDX_NUMERO")

if ! BDX->(MsSeek(xFilial("BDX")+cCodOpe+cCodLDP+cCodPeg))
   Help("",1,"PLSA500AC3")
   return .F.
endIf

STORE HEADER "BDX" TO aHeadCri For (allTrim(SX3->X3_CAMPO) $ "BDX_CODPAD,BDX_CODPRO,BDX_DESPRO,BDX_NUMERO,BDX_CODTPA")

STORE COLS "BDX" TO aCols 	FROM aHeader VETTRAB aTrab;
							while BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG) == xFilial("BDX")+cCodOpe+cCodLDP+cCodPeg;
							For(aScan(aCols, {|x| x[4]== BDX->BDX_NUMERO}) == 0) .And. !empty(BDX_NIVEL) .And.;
								 BDX->BDX_CODGLO == cCodGLo .And. BDX->BDX_CRIANA <> '1'

STORE COLS "BDX" TO aColsCri FROM aHeadCri VETTRAB aTrabCri;
							 while BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG) == xFilial("BDX")+cCodOpe+cCodLDP+cCodPeg;
							 For !empty(BDX_NIVEL) .And. BDX->BDX_CODGLO == cCodGlo .And. BDX->BDX_CRIANA <> '1'

aSize 	:= MsAdvSize()
aObjects:= {}

aadd( aObjects, { 100, 50 , .T., .F., .F. } )
aadd( aObjects, { 100, 100, .T., .T., .F. } )
aadd( aObjects, { 100, 100, .T., .T., .F. } )

aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oDlg TITLE "Análise de Glosas" FROM aSize[7],0 To aSize[6],aSize[5] OF GetWnddefault() Pixel

@ aPosObj[1,1]+005,aPosObj[1,2]+005 SAY oSay PROMPT "Glosa:"	SIZE 220,010 OF oDlg PIXEL
@ aPosObj[1,1]+005,aPosObj[1,2]+060 SAY oSay PROMPT cCodGlo  	SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

if lBCT
	@ aPosObj[1,1]+005,aPosObj[1,2]+105 SAY oSay PROMPT "Descrição:"		SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+005,aPosObj[1,2]+160 SAY oSay PROMPT BCT->BCT_DESCRI 	SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

	@ aPosObj[1,1]+015,aPosObj[1,2]+005 SAY oSay PROMPT "Glosa Tiss:"		SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+015,aPosObj[1,2]+060 SAY oSay PROMPT BCT->BCT_GLTISS 	SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE

	@ aPosObj[1,1]+015,aPosObj[1,2]+105 SAY oSay PROMPT "Descrição Tiss:"	SIZE 220,010 OF oDlg PIXEL
	@ aPosObj[1,1]+015,aPosObj[1,2]+160 SAY oSay PROMPT BCT->BCT_DESTIS	SIZE 205,010 OF oDlg PIXEL COLOR CLR_HBLUE
endIf

oGetBDX			:= TPLSBrw():New(050,001,aPosObj[2][4]-005,aPosObj[2][3]-005,,oDlg,,{||},,,,.T.,,.T.,,aHeader,aCols,.F.,"BDX",K_Visualizar,"Reconsiderar",,,,aTrab,,,)
oGetBDX:bChange	:= {|| oGetCri:ForceRefresh(oGetBDX)}

bFilter := {|nLine,aCols,aHeader| aCols[nLine,PLRETPOS("BDX_NUMERO",aHeader)] == oGetBDX:FieldGet("BDX_NUMERO") .and. !aCols[nLine][len(aCols[nLine])] }
oGetCri := TPLSBrw():New(aPosObj[3][1],aPosObj[3][2],aPosObj[3][4]-005,aPosObj[3][3]-005,,oDlg,,{||},,,,.T.,,.T.,,aHeadCri,aColsCri,.F.,"BDX",K_Visualizar,"Reconsiderar",,,,aTrabCri,,,bFilter)

oGetCri:oPai 	:= oGetBDX
oGetCri:aOrigem := {"BDX_NUMERO"}
oGetCri:aRelac  := {"BDX_NUMERO"}

ACTIVATE MSDIALOG oDlg CENTERED ON INIT eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) })

nAt 	:= oGetBDX:oBrowse:nAt
cNumero	:= oGetBDX:FieldGet("BDX_NUMERO",nAt)

//GUIA
if nOpca == 1

	if BDX->(msSeek(xFilial("BDX")+cCodOpe+cCodLDP+cCodPEG+cNumero))

		lFindGui := .F.

		while BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO) == xFilial("BDX")+cCodOpe+cCodLDP+cCodPEG+cNumero

			if !empty(BDX->BDX_NIVEL) .And. BDX->BDX_CRIANA <> '1'

				if BDX->BDX_CODGLO == cCodGLo

					BDX->( Reclock("BDX",.F.) )
						BDX->BDX_GLACAO	:= "2"
						BDX->BDX_PERGL2	:= 100
						BDX->BDX_VLRGL2	:= 0
	
						if BDX->(fieldPos("BDX_VLRPA2")) > 0 .and. BDX->(fieldPos("BDX_VLRREC")) > 0
							BDX->BDX_VLRPA2	:= BDX->BDX_VLRMA2
							BDX->BDX_VLRREC	:= BDX->BDX_VLRMA2
						endIf
	
						BDX->BDX_CRIANA	:= "1"
						BDX->BDX_RESPAL	:= cTexto
					BDX->( MsUnlock() )

					aadd(aItensGlo,{BDX->BDX_SEQUEN,;												//01
									BDX->BDX_VLRMAN,;												//02
									BDX->BDX_VLRGLO,;												//03
									BDX->BDX_ACAOTX,;						 						//04
									iif(lBDXVLRGTX, BDX->BDX_VLRGTX, 0),; 							//05
									BDX->BDX_TIPGLO,; 															//06
									iif(empty(BDX->BDX_ACAO), BDX->BDX_GLACAO, BDX->BDX_ACAO),;		//07
									iif(empty(BDX->BDX_ACAO), "2", "1"),;							//08 //Parametro novo que indica se foi analisado pela crítica (1-Procedimento 2-Crítica)
									BDX->BDX_CODTPA,; 												//09
									BDX->BDX_QTDGLO,; 	   											//10
									BDX->BDX_TIPREG,;												//11
									BDX->BDX_CODGLO,;												//12
									BDX->BDX_VLRPAG,;												//13
									BDX->BDX_PERGLO,;												//14
									iif(lBDXVLTXPG,BDX->BDX_VLTXPG,0),;								//15									
									iIf(BDX->BDX_TIPGLO == '3',.t.,.f.)})							//16

					(cAlias)->( dbSetOrder(nIdx) ) //XXX_FILIAL + XXX_CODOPE + XXX_CODLDP + XXX_CODPEG + XXX_NUMERO + XXX_SITUAC + XXX_FASE + DtoS(XXX_DATPRO) + XXX_OPERDA + XXX_CODRDA
					lFindGui := (cAlias)->( msSeek( xFilial(cAlias) + BDX->(BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV) ) )

				else
					lNextFase := .F.
				endIf
			endIf
			BDX->( DbSkip() )
		endDo
	endIf

	if lNextFase .And. lFindGui
		PLSXMUDFAS(cAlias,"3","",BCI->BCI_TIPGUI,ctod(""),.F.,"3",nil,nil,.T.,aItensGlo,nil,nil,nil,nil)
	endIf

	Aviso("Log do Processo","Guia analisada | Fase da guia:"+CRLF+Replicate("_",70)+CRLF+CRLF+"Guia - "+cCodOpe+"."+cCodLDP+"."+cCodPEG+"."+cNumero+" | Fase atual - "+iif(lNextFase,"Pronta","Conferência"),{"Ok"},3,"Finalizado com sucesso")

//PEG
elseIf nOpca == 2

	if BDX->(msSeek(xFilial("BDX")+cCodOpe+cCodLDP+cCodPEG))

		while BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG) == xFilial("BDX")+cCodOpe+cCodLDP+cCodPEG

			if empty(BDX->BDX_NIVEL) .Or. BDX->BDX_CRIANA == '1'
				BDX->(dbSkip())
				loop
			endIf

			cNumOld 	:= BDX->BDX_NUMERO
			lProc 		:= .F.
			lNextFase 	:= .T.
			lFindGui	:= .F.
			aItensGlo	:= {}

			while BDX->BDX_NUMERO == cNumOld

				if empty(BDX->BDX_NIVEL) .Or. BDX->BDX_CRIANA == '1'
					BDX->(dbSkip())
					loop
				endIf

				if BDX->BDX_CODGLO = cCodGLo
				
					BDX->(Reclock("BDX",.F.))
						BDX->BDX_GLACAO	:= "2"
						BDX->BDX_PERGL2	:= 100
						BDX->BDX_VLRGL2	:= 0
						if BDX->(fieldPos("BDX_VLRPA2")) > 0 .and. BDX->(fieldPos("BDX_VLRREC")) > 0
							BDX->BDX_VLRPA2	:= BDX->BDX_VLRMA2
							BDX->BDX_VLRREC	:= BDX->BDX_VLRMA2
						endIf
						BDX->BDX_CRIANA	:= "1"
						BDX->BDX_RESPAL	:= cTexto
					BDX->(MsUnlock())

					aadd(aItensGlo,{BDX->BDX_SEQUEN,;												//01
									BDX->BDX_VLRMAN,;												//02
									BDX->BDX_VLRGLO,;												//03
									BDX->BDX_ACAOTX,;						 						//04
									iif(lBDXVLRGTX, BDX->BDX_VLRGTX, 0),; 							//05
									BDX->BDX_TIPGLO,; 															//06
									iif(empty(BDX->BDX_ACAO), BDX->BDX_GLACAO, BDX->BDX_ACAO),;		//07
									iif(empty(BDX->BDX_ACAO), "2", "1"),;							//08 //Parametro novo que indica se foi analisado pela crítica (1-Procedimento 2-Crítica)
									BDX->BDX_CODTPA,; 												//09
									BDX->BDX_QTDGLO,; 	   											//10
									BDX->BDX_TIPREG,;												//11
									BDX->BDX_CODGLO,;												//12
									BDX->BDX_VLRPAG,;												//13
									BDX->BDX_PERGLO,;												//14
									iif(lBDXVLTXPG,BDX->BDX_VLTXPG,0),;								//15									
									iIf(BDX->BDX_TIPGLO == '3',.t.,.f.)})							//16

					if !lProc
						cGuias += "Guia - "+BDX->BDX_CODOPE+"."+BDX->BDX_CODLDP+"."+BDX->BDX_CODPEG+"."+BDX->BDX_NUMERO
					endIf

					(cAlias)->( dbSetOrder(nIdx) )//XXX_FILIAL + XXX_CODOPE + XXX_CODLDP + XXX_CODPEG + XXX_NUMERO + XXX_SITUAC + XXX_FASE + DtoS(XXX_DATPRO) + XXX_OPERDA + XXX_CODRDA
					lFindGui := (cAlias)->( msSeek( xFilial(cAlias) + BDX->(BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV) ) )

					lProc := .T.
				else
					lNextFase := .F.
				endIf

				BDX->( DbSkip() )
			endDo

			if lNextFase .And. lFindGui
				PLSXMUDFAS(cAlias,"3","",BCI->BCI_TIPGUI,ctod(""),.F.,"3",nil,nil,.T.,aItensGlo,nil,nil,nil,nil)
			endIf

			if lProc
				cGuias += " | Fase atual - " + iif(lNextFase,"Pronta","Conferência")+CRLF
			endIf
		endDo
	endIf

	Aviso("Log do Processo","Guias analisadas | Fase das guias:" + CRLF + Replicate("_",70) + CRLF + CRLF + cGuias,{"Ok"},3,"Finalizado com sucesso")

else
	lRet := .F.
endIf

return lRet

/*/{Protheus.doc} PL498RESP
@description Valida o preenchimento do campo BDX_RESPAL
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PL498RESP()
local aArea 	:= getArea()
local oDlg		:= nil
local oSay		:= nil
local oEdit		:= nil
local lOk		:= .F.
local bOk 	    := {|| lOk := .T.,oDlg:End()}
local bCancel	:= {|| lOk := .F.,oDlg:End()}
local cTexto 	:= Space(120)

DEFINE MSDIALOG oDlg TITLE "Justificar" FROM 0,0 To 90,390 OF GetWnddefault() Pixel

@ 015,005 SAY oSay PROMPT "Justificar"	SIZE 080,040 OF oDlg 			PIXEL
@ 025,005 MsGet oEdit Var cTexto 		SIZE 185,010 COLOR CLR_BLACK 	PIXEL OF oDlg Valid !empty(cTexto)

ACTIVATE MSDIALOG oDlg CENTERED ON INIT eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) })

restArea(aArea)

//Fim da Rotina

return( {lOk,cTexto} )

/*/{Protheus.doc} PL498DAT
@description alida o preenchimento do campo Data Pagto
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PL498DAT()
local lRet		:= .T.
local aFeriados	:= RetFeriados()
local cAlias    := subStr(ReadVar(),4,3)

//ReadVar

if ReadVar() == "M->"+cAlias+"_DATPAG"
	
	//Verifica se a data de pagemento eh sabado, domingo ou feriado.
	
	if allTrim( Str( Dow( &("M->"+cAlias+"_DATPAG") ) )  ) $ "7/1" .Or. ( aScan( aFeriados , DtoS(&("M->"+cAlias+"_DATPAG")) ) > 0 )
		Aviso('Aviso',"A data de pagamento não pode ser Sabado, Domingo ou Feriado",{"Ok"},2,"")
		lRet:=.F.
	endIf
	
	//Verifica se a data de pagamento eh maior que o mes da competencia.
	
	if &("M->"+cAlias+"_DATPAG") < dDataBase
	    Aviso('Aviso',"A data de pagamento não pode ser  menor que a Data Atual do Sistema",{"Ok"},2,"")
		lRet:=.F.
	endIf
endIf

//Fim da Rotina

return lRet

/*/{Protheus.doc} PLPEGPOS
@description Retorna posicao em uma Matriz 
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLPEGPOS(cCampo,aHdr)
local nCol
ÄÄ
//aScan
ÄÄ
if len(aHdr) > 0
	nCol := Ascan( aHdr[1] , { |a| allTrim(a[1]) $ allTrim(cCampo) } )
endIf
ÄÄ
//Fim da Rotina
ÄÄ
return(nCol)

/*/{Protheus.doc} DescrGen
@description Trata a edição do BD6_DESPRO caso o procedimento seja generico
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function DescrGen()
local cCodMedGen := getNewPar("MV_PLMEDPT","")
local cCodMatGen := getNewPar("MV_PLMATPT","")
local cCodTaxGen := getNewPar("MV_PLTAXPT","")
local cCodOpmGen := getNewPar("MV_PLOPMPT","")

if allTrim(M->BD6_CODPRO) $(cCodMedGen+"-"+ cCodMatGen+"-"+ cCodTaxGen+"-"+ cCodOpmGen) //Verifica eventos genericos
	return (.T.)
endIf

return (.f.)

/*/{Protheus.doc} PlReAl498
@description Utilizacao de menu Funcional 
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PlReAl498()
local lRet := .T.
local cRet := ""

if Type("M->BE4_CODRDA") <> 'U'
	cRet := M->BE4_CODRDA
endIf

if Type("M->BD5_CODRDA") <> 'U'
	cRet := M->BD5_CODRDA
endIf

if Type("M->BE4_DATPRO") <> 'U' .And. !empty(M->BD6_DATPRO) .And. (M->BD6_DATPRO < M->BE4_DATPRO)
	lRet := .F.
	msgInfo(STR0069)//"Não é possível infomar uma data de procedimento inferior a data de atendimento."
endIf

if Type("M->BD5_DATPRO") <> 'U' .And. !empty(M->BD6_DATPRO) .And. (M->BD6_DATPRO < M->BD5_DATPRO)
	lRet := .F.
	msgInfo(STR0069)//"Não é possível infomar uma data de procedimento inferior a data de atendimento."
endIf

if lRet .And. !empty(M->BD6_CODPRO)
	lRet := PlMonQtPer(M->BD6_SEQUEN,M->BD6_CODPAD,M->BD6_CODPRO,M->BD6_QTDPRO,.t.,nil,M->BD6_DATPRO,.t.) .AND. PLSVLDRDG(cRet)
endIf
ÄÄ
//Fim da Rotina
ÄÄ
return lRet

/*/{Protheus.doc} Pls498Vld
@description ---
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function Pls498Vld()
local lRet := .T.

lRet :=  (PlMonQtPer(M->BD6_SEQUEN,M->BD6_CODPAD,M->BD6_CODPRO,M->BD6_QTDPRO,.t.,nil,M->BD6_DATPRO,.t.) .and. PLSVLDRDG(if(BCL->BCL_ALIAS=="BD5",M->BD5_CODRDA,M->BE4_CODRDA)))

return(lRet)

/*/{Protheus.doc} PLSA498RPT
@description Chama o relatório de Conferencia interna de pagamento--
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498RPT()
local aPar := {}

//Verifica se e o operador de gerenciamento
if !PLSVEROPE()
	return
endIf

aadd (aPar,{      	BCI->BCI_CODOPE  ,;   //	Operadora	                   	MV_PAR01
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
				    ""          ,;   //	local Atendimento De ?	       MV_PAR20
				    "ZZZ"       ,;   //	local Atendimento Ate?	       MV_PAR21
				    StoD(""),; // Data do Procedimento De ?	   			MV_PAR22
				    StoD("20501231"),; // Data do Proc Ate?		 		MV_PAR23
				    ""          ,;   //	Especialidade De?	           	MV_PAR24
				    "ZZZ"       ,;   //	Especialidade Até?	          	MV_PAR25
				    BCI->BCI_CODLDP          ,;   //	local Digitação De?	          	MV_PAR26
				    BCI->BCI_CODLDP      ,;   //	local Digitação Ate?	       	MV_PAR27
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

if existBlock('PLSA49R')
	aPar := execBlock('PLSA49R',.F.,.F.,{aPar})
endIf

PLSR673(aPar)

return

/*/{Protheus.doc} PLSA498STP
@description Muda status do peg conforme status das guias
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498STP()

//Verifica se e o operador de gerenciamento
if !PLSVEROPE()
	return
endIf

//atualiza status peg
PLSM190Pro(,,,,,,,,,,,.f.,.t.,BCI->(recno()),.t.,.t.)

//Alerta
msgAlert("Status atualizado!")

return

/*/{Protheus.doc} PLSA498RES
@description gerenciamento do peg	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498RES()
local cCodOpe := PLSRtCdUsr()

//verificar se e administrador do sistema
if BCI->(fieldPos("BCI_OPERES")) > 0
	
	//se sou administrador e ja tem operador gerenciando
	if ! empty(BCI->BCI_OPERES) .and. FWIsAdmin()

		if msgYesNo("PEG sendo gerenciado pelo operador [" + allTrim(usrRetName(BCI->BCI_OPERES)) + "], confirma a liberação?")
			
			BCI->(reclock("BCI",.F.))
				BCI->BCI_OPERES	:= ""
			BCI->(msUnlock())
			
		endIf
	
	//e o mesmo operador que esta gerenciando
	elseIf BCI->BCI_OPERES == cCodOpe

		if msgYesNo("Confirma a liberação do PEG numero [" + BCI->BCI_CODPEG + "]")
			
			BCI->(reclock("BCI",.F.))
				BCI->BCI_OPERES	:= ""
			BCI->(msUnlock())
			
		endIf
	
	//vai pegar para gerenciamento
	elseIf empty(BCI->BCI_OPERES)

		if msgYesNo("Confirma o gerenciamento do PEG numero [" + BCI->BCI_CODPEG + "]")
			
			BCI->(reclock("BCI",.F.))
				BCI->BCI_OPERES	:= cCodOpe
			BCI->(msUnlock())
			
		endIf
	
	//nao e o operador do peg
	else
		aviso("Atenção","Outro operador esta fazendo o gerenciamento do PEG [" + BCI->BCI_CODPEG + "]",{"Ok"},1)
	endIf
endIf

//Fim da Rotina...

return(nil)

/*/{Protheus.doc} PLSVEROPE
@description Verifica se o operador e o que esta gerenciando	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSVEROPE(lPeg)
local cCodOpe 	:= PLSRtCdUsr()
local lRet		:= .t.
default lPeg	:= .t.

//verificar se e administrador do sistema
if lPeg

	if BCI->(fieldPos("BCI_OPERES")) > 0
		
		//se sou administrador e ja tem operador gerenciando
		if ! FWIsAdmin()
			
			if ! empty(BCI->BCI_OPERES) .and. BCI->BCI_OPERES <> cCodOpe
				lRet := .f.
				aviso("Atenção","PEG ["+BCI->BCI_CODPEG+"] sendo gerenciado pelo operador ["+allTrim(usrRetName(BCI->BCI_OPERES))+"]",{"Ok"},1)
			endIf
			
	    endIf
	    
	endIf
	
else
	
	if BRI->(fieldPos("BRI_OPERES")) > 0
		
		//se sou administrador e ja tem operador gerenciando
		if ! FWIsAdmin()

			if !empty(BRI->BRI_OPERES) .and. BRI->BRI_OPERES <> cCodOpe
				lRet := .f.
				aviso("Atenção","PROCESSO ["+BRI->BRI_CODIGO+"] sendo gerenciado pelo operador ["+allTrim(usrRetName(BRI->BRI_OPERES))+"]",{"Ok"},1)
			endIf
			
	    endIf
	    
	endIf
	
endIf

return(lRet)

/*/{Protheus.doc} PLSA498TRA
@description Transferencia de guia entre PEGs	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498TRA()
local aArea 	:= getArea()
local nI		:= 0
local nQtLin 	:= 0
local nQtdF		:= 0
local bCol		:= ""
local cPegDes	:= space(16)
local cTexTit	:= "Selecione a(s) guias(s) a serem transferidas"
local cTexChk	:= "Marca e Desmarca todos"
local lOk		:= .f.
local lCheck	:= .f.
local lMostra	:= .t.
local lChkQt	:= .f.
local bOK       := {|| lOk := PLSVLDOK(cPegDes,aMatLin),iif(lOk,oDlg:End(),nil) }
local bCancel   := {|| lOk := .f.,oDlg:End() }
local bBotao02  := {|| pFilTrGu(_cChkOri,@aMatLin,oObjGrid,.T.,.T.) }
local bBotao03	:= {|| PLSATRPES(aMatLin,oObjGrid) }
local oDlg		:= nil
local oObjGrid	:= nil
local oCheck	:= nil
local aMatLin	:= {}
local aMatCol	:= {}
local aSize 	:= {}
local aObjects 	:= {}
local aInfo		:= {}
local aPosObj	:= {}
local aButtons	:= {}

private _cFilTra:= BCI->(BCI_CODRDA+BCI_TIPGUI+BCI_TIPSER)
private _cChkOri:= BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)

//Verifica se e o operador de gerenciamento
if ! PLSVEROPE()
	return
endIf

//verifica se as guias do peg podem ser transferidas

if ! empty(BCI->BCI_ARQUIV)
	aviso("Atenção","Impossível mover as guias de um protocolo originado da importação XML!",{"Ok"},1)
	return
endIf

pFilTrGu(_cChkOri,@aMatLin,nil,.f.)

//verifica se tem alguma guia no peg

if len(aMatLin) == 0
	aviso("Atenção","Protocolo sem guia(s) a ser(em) transferida(s)!",{"Ok"},1)
	return
endIf

//Colunas do browse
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

//Inicia controle a ultima posicao sempre deve ser um valor logico		 

nQtLin := len(aMatLin[1])
aeval( aMatLin,{|x| iif( x[nQtLin],nQtdF++,0 ) } )

aadd(aButtons,{"FILTRAR",bBotao02,'Filtrar <F5>','Filtrar <F5>'})
setKey(VK_F5,bBotao02)

aadd(aButtons,{"PESQUISAR",bBotao03,'Pesquisar <F6>','Pesquisar <F6>'})
setKey(VK_F6,bBotao03)


//Definicao de tela
DEFINE MSDIALOG oDlg TITLE cTexTit FROM oSize:aWindSize[1],oSize:aWindSize[2] To oSize:aWindSize[3],oSize:aWindSize[4] of oMainWnd PIXEL

 	nLinIni := oSize:GetDimension("TRAGUI","LININI")
 	nColIni := oSize:GetDimension("TRAGUI","COLINI")
	
	//Marca/Desmarca
	
	@ nLinIni+06,nColIni checkbox oCheck var lCheck PROMPT cTexChk of oDlg size 100,8
	oCheck:bChange := {|| msAguarde( {|| PLSMD(aMatLin,lCheck) ,oObjGrid:Refresh() } ) }
	
	//peg de origem
	
	cPedOri := BCI->(BCI_CODOPE+"-"+BCI_CODLDP+"-"+BCI_CODPEG)
   	@ nLinIni+06,nColIni+82 say oSay prompt "Origem: " + cPedOri size 180,010 of oDlg pixel
	
	//peg de destino
	
   	@ nLinIni+06,nColIni+205 say oSay prompt "Destino: " size 080,010 of oDlg pixel
   	@ nLinIni+03,nColIni+239 msGet cPegDes picture "@!" valid PLVLDPEG(cPegDes) size 090,010 f3 "BCWPLS" 	of oDlg pixel
	
	//Tabelas
	
	oObjGrid := tcBrowse():New( oSize:GetDimension("TRAGUI","LININI")+15,;
							    oSize:GetDimension("TRAGUI","COLINI"),;
							    oSize:GetDimension("TRAGUI","XSIZE"),;
							    oSize:GetDimension("TRAGUI","YSIZE");
							    ,,,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.)

	oObjGrid:lHScroll := .F.
	oObjGrid:lVScroll := .T.

	oObjGrid:AddColumn(TcColumn():New(" ",iif(lMostra,{|| LoadBitmap( GetResources(), iif(aMatLin[oObjGrid:nAt,nQtLin],"LBOK","LBNO") ) },{||}),"@c",nil,nil,nil,010,.T.,.T.,nil,nil,nil,.T.,nil))

	for nI:=1 to len(aMatCol)
		bCol :=  "{|| oObjGrid:AddColumn(TcColumn():New(aMatCol["+allTrim(Str(nI))+",1],{||OemToAnsi( aMatLin[oObjGrid:nAt,"+allTrim(Str(nI))+"] )},+aMatCol["+allTrim(Str(nI))+",2],nil,nil,nil,aMatCol["+allTrim(Str(nI))+",3],.F.,.F.,nil,nil,nil,.F.,nil) ) }"
		eval( &bCol )
	next

	oObjGrid:SetArray(aMatLin)
	oObjGrid:GoTop()
	oObjGrid:Refresh()

	oObjGrid:bLDblClick := {|| aMatLin[oObjGrid:nAt,nQtLin] := iif( aMatLin[oObjGrid:nAt,nQtLin] ,eval( {|| nQtdF--,.F. } ), iif( lChkQt .And. nQtdF==(len(aMatLin)-1) ,.F., eval( {|| nQtdF++,.T. } )) ) }


ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,aButtons)
SET KEY VK_F5  TO
SET KEY VK_F6  TO

//Fim da Rotina...

restArea(aArea)
return(nil)

/*/{Protheus.doc} PLSTRAGUI
@description Transferencia de guia entre PEGs	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSTRAGUI(cChaveOri,cChaveDes,aMatLin)
local nI		:= 0
local nTam		:= 0
local nQtdGuiT	:= 0
local cOpeOri	:= ""
local cLdpOri	:= ""
local cPegOri	:= ""
local cOpeDes	:= ""
local cLdpDes	:= ""
local cPegDes	:= ""
local cGuiOri	:= ""

//operadora Origem
nTam 		:= tamSX3("BCI_CODOPE")[1]
cOpeOri		:= left(cChaveOri,nTam)
cChaveOri 	:= subStr(cChaveOri,nTam+1,len(cChaveOri))

//local de origem
nTam 		:= tamSX3("BCI_CODLDP")[1]
cLdpOri		:= left(cChaveOri,nTam)
cChaveOri 	:= subStr(cChaveOri,nTam+1,len(cChaveOri))

//peg origem
nTam 		:= tamSX3("BCI_CODPEG")[1]
cPegOri		:= left(cChaveOri,nTam)

//operadora Destino
nTam 		:= tamSX3("BCI_CODOPE")[1]
cOpeDes		:= left(cChaveDes,nTam)
cChaveDes 	:= subStr(cChaveDes,nTam+1,len(cChaveDes))

//local Destino
nTam 		:= tamSX3("BCI_CODLDP")[1]
cLdpDes		:= left(cChaveDes,nTam)
cChaveDes 	:= subStr(cChaveDes,nTam+1,len(cChaveDes))

//local Destino
nTam 		:= tamSX3("BCI_CODPEG")[1]
cPegDes		:= left(cChaveDes,nTam)

procRegua(len(aMatLin))

nRecBCI := BCI->(recno())
nOrdBCI := BCI->(indexOrd())

BCI->(dbSetOrder(1))
if BCI->(MsSeek(xFilial('BCI')+cOpeDes+cLdpDes+cPegDes))
	
	if BCI->BCI_TIPGUI $ "03,05"
		cAliCab := "BE4"
	else
		cAliCab := "BD5"
	endIf
	
endIf

BCI->(dbSetOrder(nOrdBCI))
BCI->(dbGoto(nRecBCI))

//somente guias selecionadas
for nI := 1 to len(aMatLin)
	
	// somente a selecionada
	if aMatLin[nI,len(aMatLin[nI])]

		nQtdGuiT++
		cGuiOri := aMatLin[nI,4]
		incProc("Transferindo guia ["+cGuiOri+"]")

		// retira a guia do peg origem e colocar no destino (guia a guia)
		PLSATUPEG(cOpeOri,cLdpOri,cPegOri,cGuiOri,cOpeDes,cLdpDes,cPegDes,cAliCab)
		
	endIf
	
next

//atualiza quantidade de evento,valor apr e guias do peg
PLSATUPP(,,nQtdGuiT,.t.,cOpeDes,cLdpDes,cPegDes,(cOpeOri+cLdpOri+cPegOri))

msgAlert("Transferência concluída com sucesso")

return(nil)

/*/{Protheus.doc} PLSVLDOK
@description valida bok	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
static function PLSVLDOK(cPegDes,aMatLin)
local lRet 	:= .t.

//verifica se peg destino foi informado
if empty(cPegDes)
	aviso("Atenção","Necessário informar o protocolo de destino!",{"Ok"},1)
	lRet := .f.
endIf

//Verifica se alguma guia foi selecionada
if lRet
	if aScan(aMatLin,{|x| x[len(aMatLin[1])] == .t.}) == 0
		aviso("Atenção","Nenhuma guia selecionada!",{"Ok"},1)
		lRet := .f.
	endIf
endIf

//processa
if lRet
	if msgYesNo('Deseja mesmo transferir a(s) guia(s) do Protocolo ['+_cChkOri+'] para o Protocolo ['+cPegDes+'] ?')
		processa( {|| PLSTRAGUI(_cChkOri,cPegDes,aMatLin) }, "Transferencia", "Transferindo guias...", .T.)
	endIf
endIf

//Fim da Rotina...

return(lRet)

/*/{Protheus.doc} PLSA498IMP
@description Imprimi capa do PEG
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498IMP()

if msgYesNo("Confirma a impressão da capa de lote numero [ "+BCI->BCI_CODPEG+" ]")
	processa({|| PLSRCPRT(BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)) }, "Impressão", "Imprimindo capa de lote...", .t.)
endIf

//Fim da Rotina...

return(nil)

/*/{Protheus.doc} PLSA498CAN
@description Cancelar PEG	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498CAN()
local cAlias 	:= ""
local cChaveBDH := ""
local lCanPEG	:= .T.
local aRetMSG	:= {}
local cMsg		:= ""
local cTexto	:= ""
local lCanGui	:= .t.
local l090Can	:= .f.

//se a data do sistema esta no periodo bloqueado pela contabilidade, não pode executar a ação
if PLVLDBLQCO(dDataBase, {"PLS003"}, .T.) 
	
	if msgYesNo(STR0177+" [ "+BCI->BCI_CODPEG+" ]")
	
		if BCI->BCI_STTISS == "3"
	
			msgAlert(STR0178,STR0179) //"Não é permitido cancelar PEGs que foram liberados para pagamento." # "Atenção" //13-07
			return(nil)
				
		elseIf BCI->BCI_SITUAC == "2" .or. BCI->BCI_STTISS == "4"
			
			msgAlert("A PEG [ "+BCI->BCI_CODPEG+" ] já está cancelada!")
			return(nil)
			
		elseIf BCI->BCI_FASE $ "4"
		
			msgAlert("Não será possível cancelar a PEG [ "+BCI->BCI_CODPEG+" ], a mesma já está " + iif(BCI->BCI_FASE == "2", "Em Conferência!", "Faturada!"))
			return(nil)
			
		endIf
	
		if  BCI->BCI_TIPGUI $ "03,05,11"
		 	cAlias := "BE4"
		elseIf BCI->BCI_TIPGUI $ "01,02,04,06,10"
			cAlias := "BD5"
		endIf
	
		cSql := " SELECT "+cAlias+"_CODOPE CODOPE, "+cAlias+"_CODLDP CODLDP, "+cAlias+"_CODPEG CODPEG, "+cAlias+"_NUMERO NUMERO, "+cAlias+"_ORIMOV ORIMOV ,
		cSql += cAlias+"_OPEUSR OPEUSR, "+cAlias+"_CODEMP CODEMP, "+cAlias+"_MATRIC MATRIC, "+cAlias+"_TIPREG TIPREG, "+cAlias+"_ANOPAG ANOPAG, "+cAlias+"_MESPAG MESPAG, "+cAlias+"_SEQPF SEQPF,
		cSql += " R_E_C_N_O_ REC, "
		
		if cAlias $ "BE4,BD5"
			cSql += cAlias+"_FASE FASE "
		endIf
	
		cSql += "FROM " + retSqlName(cAlias)
		cSql += " WHERE "+cAlias+"_FILIAL = '"+xFilial(cAlias)+"' "
		cSql += " AND   "+cAlias+"_CODOPE = '"+BCI->BCI_CODOPE+"' "
		cSql += " AND   "+cAlias+"_CODLDP = '"+BCI->BCI_CODLDP+"' "
		cSql += " AND   "+cAlias+"_CODPEG = '"+BCI->BCI_CODPEG+"' "
		
		cSql += " AND   "+cAlias+"_SITUAC IN ('1','3') " //1=Ativa;2=Cancelada;3=Bloqueada
		
		if cAlias $ "BE4,BD5"
			cSql += " AND   "+cAlias+"_FASE IN ('1','2','3') " //1=Digitacao;2=Conferencia;3=Pronta;4=Faturada 
		endIf
	
		cSql += " AND   D_E_L_E_T_ =  ' ' "
	
		PlsQuery(cSql,'TrbGUIA')
		
		if !TrbGUIA->(Eof())
		
			while !TrbGUIA->(Eof())
		
					cSql := " SELECT BEA_OPEMOV, BEA_CODLDP, BEA_CODPEG, BEA_NUMGUI, BEA_ORIMOV,  R_E_C_N_O_ REC
					cSql += " FROM "+retSqlName("BEA")
					cSql += " WHERE BEA_FILIAL = '"+xFilial(cAlias)+"' "
					cSql += " AND   BEA_OPEMOV = '"+TrbGUIA->CODOPE+"' "
					cSql += " AND   BEA_CODLDP = '"+TrbGUIA->CODLDP+"' "
					cSql += " AND   BEA_CODPEG = '"+TrbGUIA->CODPEG+"' "
					cSql += " AND   BEA_NUMGUI = '"+TrbGUIA->NUMERO+"' "
					cSql += " AND   BEA_ORIMOV = '"+TrbGUIA->ORIMOV+"' "
					cSql += " AND   BEA_CANCEL = '0' "
					cSql += " AND   D_E_L_E_T_ =  ' ' "
		
					PlsQuery(cSql,'TrbBEA')
					
					l090Can := .f.
					
					if !TrbBEA->(eof())
					
						l090Can := .t.
						cMsg 	:= PLSA090CAN(.t.,,TrbBEA->REC)
						
						if !empty(cMsg)
						
							aadd(aRetMSG,{"A Guia [" +TrbGUIA->NUMERO+ "] apresentou a inconsistencia: "+cMsg})
						
							lCanPEG := .f.
							TrbBEA->(dbCloseArea())
							TrbGUIA->(dbSkip())
							loop
						endIf
						
					endIf
					
					TrbBEA->(dbCloseArea())
		
					cChaveBDH := TrbGUIA->(OPEUSR+CODEMP+MATRIC+TIPREG+ANOPAG+MESPAG+SEQPF)
		
					BDH->(dbSetOrder(3))
					if BDH->(msSeek(xFilial("BDH")+cChaveBDH))
						
						PLSM180Del() //Se esta consolidado exclui todos as ligacoes de eventos relativos a esta consolidacao
						
						BDH->(RecLock("BDH",.F.)) //Exclui a consolidacao referente a guia atual e a outras que estajam ligadas
							BDH->(dbDelete())
						BDH->(MsUnLock())
					endIf
		
					dbSelectArea(cAlias)
					
					if cAlias == "BD5"
					
						BD5->(dbGoto(TrbGUIA->REC))
					
						BD5->(RecLock("BD5",.F.))
							BD5->BD5_SITUAC := "2" //Cancelado
						BD5->(MsUnLock())
						
					elseIf cAlias == "BE4"
						
						BE4->(dbGoto(TrbGUIA->REC))
						
						BE4->(RecLock("BE4",.F.))
							BE4->BE4_SITUAC := "2" //Cancelado
						BE4->(MsUnLock())
					endIf
					
					BD6->(dbSetOrder(1))
					if BD6->(MsSeek(xFilial("BD6")+BCI->(BCI->BCI_CODOPE+BCI->BCI_CODLDP+BCI->BCI_CODPEG+TrbGUIA->NUMERO+TrbGUIA->ORIMOV)))
						
						while ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
													xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+TrbGUIA->NUMERO+TrbGUIA->ORIMOV)
		
							BD6->(RecLock("BD6",.F.))
								BD6->BD6_SITUAC := "2" //Cancelado
							BD6->(MsUnLock())
							
							//caso nao tenha sido ajustado saldo na PLSA090CAN ajusta aqui. So entra na PLSA090CAN se a guia do contas 
							//for gerado pelo atendimento
							if !l090Can .and. BD6->BD6_FASE == '3'
								setRetSaldo(cAlias, BD6->BD6_TIPGUI, .t.)
							endIf
							
						BD6->(DbSkip())
						endDo
						
					endIf
		
					BD7->(dbSetOrder(1))
					if BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+TrbGUIA->NUMERO+TrbGUIA->ORIMOV)))
						
						while ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV) == ;
								xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+TrbGUIA->NUMERO+TrbGUIA->ORIMOV)
		
							BD7->(RecLock("BD7",.F.))
								BD7->BD7_SITUAC := "2" //Cancelado
							BD7->(MsUnLock())
		
							BD7->(DbSkip())
						endDo
						
					endIf
		
				TrbGUIA->(DbSkip())
			endDo
			
			TrbGUIA->(dbCloseArea())
		
			cSql := " SELECT R_E_C_N_O_ REC, "+cAlias+"_NUMERO NUMERO, "
			
			if cAlias $ "BE4,BD5"
				cSql += cAlias+"_FASE FASE, "
				cSql += cAlias+"_SITUAC SITUAC "
			endIf
			
			cSql += "FROM "+retSqlName(cAlias)
			cSql += " WHERE "+cAlias+"_FILIAL = '"+xFilial(cAlias)+"' "
			cSql += " AND   "+cAlias+"_CODOPE = '"+BCI->BCI_CODOPE+"' "
			cSql += " AND   "+cAlias+"_CODLDP = '"+BCI->BCI_CODLDP+"' "
			cSql += " AND   "+cAlias+"_CODPEG = '"+BCI->BCI_CODPEG+"' "
			cSql += " AND   "+cAlias+"_SITUAC IN ('1','3') "   //1=Ativa;2=Cancelada;3=Bloqueada
		
			cSql += " AND   D_E_L_E_T_ =  ' ' "
		
			PlsQuery(cSql,'TrbPNC') //Pegs Não Canceladas
		
			if TrbPNC->FASE == "4"
				cTexto := STR0180 //"Guia Faturada"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
			elseIf (TrbPNC->FASE == "1" .OR. TrbPNC->FASE == "3") .AND. TrbPNC->SITUAC == "3"
				cTexto := STR0181//"Guia Bloqueada"
			else
				lCanGui := .f.
			endIf
			
			while !TrbPNC->(eof()) .and. lCanGui
				lCanPEG := .f.
				aadd(aRetMSG,{"A Guia [" +TrbPNC->NUMERO+ "] possui a fase: "+ ctexto })
				TrbPNC->(dbSkip())
			endDo
			
			TrbPNC->(dbCloseArea())
		
			if lCanPEG
			
				BCI->( dbGoto(BCI->(recno())) )
				BCI->(RecLock("BCI",.F.))
					BCI->BCI_SITUAC := "2" //Cancelado
					BCI->BCI_STTISS := "4"// Cancelado
				BCI->(MsUnLock())
		
				msgAlert("PEG [ "+BCI->BCI_CODPEG+" ] Cancelada com sucesso.")
			else
				PlsCriGen(aRetMSG, { {"Descrição","@C",1000} }, "Não foi possível cancelar a PEG [ "+BCI->BCI_CODPEG+" ]",,,,,,,,,,,,,,,,,,,,TFont():New("Courier New",7,14,,.F.,,,,.F.,.F.))
			endIf
		
		else
			msgAlert(STR0182)//"Esta PEG não possui guias."
		endIf
		
	endIf

endIf

return(nil)

/*/{Protheus.doc} P498VRda
@description Imprimi capa do PEG		
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function P498VRda()
return Vazio() .or. PlsZero() .and. ExistCpo("BAU",M->BCI_CODRDA,1) .and. PLSVLDRDG(M->BCI_CODRDA)

/*/{Protheus.doc} PLS498prt
@description Validacao de campos autorizacao			
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLS498prt()
local cRet := "@#.T."
local cLocaL4 := PLSRETLDP(4) // 4=Digitação Offline 
local cLocal9 := PLSRETLDP(9) // 9=local Generico

if Type('_cChkOri') <> 'U'
	cRet := "@#BCI_FILIAL == '"+xFilial("BCI")+"' .AND. BCI_CODOPE == '"+PlsIntPad()+"' .AND. "
	cRet += "  BCI_TIPGUI == '"+subStr(_cFilTra,7,2)+"' .AND. "
	cRet += "  BCI_CODRDA == '"+subStr(_cFilTra,1,6)+"' .AND. "
	cRet += "  BCI_ARQUIV == '"+space(tamSX3("BCI_ARQUIV")[1])+"' .AND. "
	cRet += "  BCI_CODPEG <> '"+subStr(_cChkOri,9,17)+"' .AND. "
	cRet += "  BCI_FASE <> '4' .AND. "
	cRet += "  BCI_CODLDP <> '"+cLocaL4+"' .AND. BCI_CODLDP <> '"+cLocal9+"' "
else
	if !empty(clocalAt)
		cRet := "@#BCI_FILIAL == '"+xFilial("BCI")+"' .AND. BCI_CODOPE == '"+PlsIntPad()+"' .AND. BCI_CODLDP >= '"+clocalDe+"' .AND. BCI_CODLDP <= '"+clocalAt+"' "

		if !empty(cRDAAt)
			cRet += " .AND. BCI_CODRDA >= '"+cRDADe+"' .AND. BCI_CODRDA <= '"+cRDAAt+"' "
		endIf

		if !empty(cAnoAt)
			cRet += " .AND. BCI_ANO >= '"+cAnoDe+"' .AND. BCI_ANO <= '"+cAnoAt+"' "
		endIf

		if !empty(cMesAt)
			cRet += " .AND. BCI_MES >= '"+cMesDe+"' .AND. BCI_MES <= '"+cMesAt+"' "
		endIf

	elseIf  !empty(cRDAAt)
		cRet := "@#BCI_FILIAL == '"+xFilial("BCI")+"' .AND. BCI_OPERDA == '"+PlsIntPad()+"' .AND. BCI_CODRDA >= '"+cRDADe+"' .AND. BCI_CODRDA <= '"+cRDAAt+"' "

		if !empty(cAnoAt)
			cRet += " .AND. BCI_ANO >= '"+cAnoDe+"' .AND. BCI_ANO <= '"+cAnoAt+"' "
		endIf

		if !empty(cMesAt)
			cRet += " .AND. BCI_MES >= '"+cMesDe+"' .AND. BCI_MES <= '"+cMesAt+"' "
		endIf

	elseIf !empty(cAnoAt)
		cRet := "@#BCI_FILIAL == '"+xFilial("BCI")+"' .AND. BCI_CODOPE == '"+PlsIntPad()+"' .AND. BCI_ANO >= '"+cAnoDe+"' .AND. BCI_ANO <= '"+cAnoAt+"' "

		if !empty(cMesAt)
			cRet += " .AND. BCI_MES >= '"+cMesDe+"' .AND. BCI_MES <= '"+cMesAt+"' "
		endIf

	endIf
endIf
cRet += " @#"

return cRet

/*/{Protheus.doc} PLS498fit
@description Validacao de campos autorizacao			
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLS498fit()
local cRet := "@#.T."
local cMatric := ''

if Type('M->BD5_USUARI') <> 'U' .and. ! empty(M->BD5_USUARI)
	cMatric := M->BD5_USUARI
	cRet 	:= "@#BE4_FILIAL == '"+xFilial("BE4")+"' .AND. BE4_CODOPE ==  '"+subStr(cMatric,1,4)+"' .AND. BE4_CODEMP == '"+subStr(cMatric,5,4)+"' .AND. BE4_MATRIC == '"+subStr(cMatric,9,6)+"' .AND. BE4_TIPREG == '"+subStr(cMatric,15,2)+"' .AND. BE4_TIPGUI == '03'"
endIf

if Type('M->BE4_USUARI') <> 'U' .and. ! empty(M->BE4_USUARI)
	cMatric := M->BE4_USUARI
	cRet 	:= "@#BE4_FILIAL == '"+xFilial("BE4")+"' .AND. BE4_CODOPE ==  '"+subStr(cMatric,1,4)+"' .AND. BE4_CODEMP == '"+subStr(cMatric,5,4)+"' .AND. BE4_MATRIC == '"+subStr(cMatric,9,6)+"' .AND. BE4_TIPREG == '"+subStr(cMatric,15,2)+"' .AND. BE4_TIPGUI == '03'"
endIf

if Type('M->B0D_NUMINT') <> 'U'
	cRet 	:= "@#BE4_FILIAL == '"+xFilial("BE4")+"' .AND. BE4_CODOPE ==  '"+PlsIntPad()+"' .AND. BE4_TIPGUI == '03'  .AND. BE4_TIPFAT <> 'T' .AND. BE4_TIPFAT <> '4' "
endIf

if Type('M->BE4_GUIINT') <> 'U' .and. ! empty(M->BE4_USUARI)
	cMatric := M->BE4_USUARI 
	cRet 	:= "@#BE4_FILIAL == '"+xFilial("BE4")+"' .AND. BE4_CODOPE ==  '"+subStr(cMatric,1,4)+"' .AND. BE4_CODEMP == '"+subStr(cMatric,5,4)+"' .AND. BE4_MATRIC == '"+subStr(cMatric,9,6)+"' .AND. BE4_TIPREG == '"+subStr(cMatric,15,2)+"' .AND. BE4_TIPGUI == '03'"
endIf

if Type('M->BE4_GUIINT') <> 'U' .and. empty(M->BE4_USUARI)
	cRet := "@# .F. == .T. " //Por mais incrível que pareça, se deixar só .F. dá error.log...
endIf

cRet += " @#"

return cRet

/*/{Protheus.doc} PLS498vls
@description Validacao de campos autorizacao			
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLS498vls(cConteudo)
local cCampo 	  := ReadVar()
local lFound 	  := .F.
local nForCpo 	  := 1
local cAlias  	  := subStr(cCampo,4,3)
local cCampoNG	  := ''
local lRet   	  := .T.
local nRecBE4 	  := 0
local nResBE4 	  := iif(__nRecBE4 <> 0,__nRecBE4,BE4->(recno()))
local nIndBE4 	  := BE4->(indexOrd())
local cRdaSol     := ''

cCampoNG += cCampo+","+cAlias+"_ANOPAG,"+cAlias+"_MESPAG,"+cAlias+"_USUARI,"+cAlias+"_RDAEDI,"+cAlias+"_DTPAGT,"+cAlias+"_DTANAL,"
cCampoNG += cAlias+"_OPELOT,"+cAlias+"_NUMLOT,"+cAlias+"_VLRPAG,"+cAlias+"_VLRMAN,"+cAlias+"_VLRGLO,"+cAlias+"_VLRPF,"+cAlias+"_VLRBPR,"
cCampoNG += cAlias+"_FASE,"+cAlias+"_NUMINT,"+cAlias+"_BLOPAG,"+cAlias+"_ANOINT,"+cAlias+"_MESINT"

//se for um honorario individual que esta sendo digitado o sistema nao gatilha o campo CODRDA e aqueles relacionados a ele
//pois sempre o honorario eh pago para uma RDA diferente da RDA da guia principal
//Estendendo o tratamento para a guia SADT
if BCI->BCI_TIPGUI $ G_SADT_ODON + '|' + G_HONORARIO
	cCampoNG += ","+cAlias+"_CODRDA,"+cAlias+"_LOCATE,"+cAlias+"_CODESP,"+cAlias+"_NOMRDA,"+cAlias+"_DESLOC,"+cAlias+"_CODLOC"
endIf

if existBlock("PLS498BT")
	cCampoNG := execBlock("PLS498BT",.F.,.F.,{cCampoNG})
endIf

if ! empty(cConteudo)

	BE4->(dbSetOrder(2))//BE4_FILIAL + BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT
	if BE4->( msSeek( xFilial("BE4") + padr(cConteudo,18)))
	
		&cCampo   := BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)
		cConteudo := BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)
	
		lFound 	  := .t.
		nRecBE4	  := BE4->(recno())
		cRdaSol   := BE4->BE4_CODRDA
		
	else
	
		BE4->( dbSetOrder(7) )//BE4_FILIAL + BE4_SENHA
		if BE4->( msSeek( xFilial("BE4") + padr(cConteudo,16)))
	
			&cCampo   := BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)
		   	cConteudo := BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)
			lFound	  := .t.
			nRecBE4	  := BE4->(recno())
			cRdaSol   := BE4->BE4_CODRDA
			
		else
		    aviso(STR0061,STR0062,{STR0063},1)//"Atenção"###"Guia de Solicitacao de Internacao nao encontrada"###"Ok"
		    lFound := .F.
		    lRet   := .F.
		endIf
		
	endIf
	
endIf

if lFound

	//se a solicitacao esta com data de alta significa que o paciente ja nao esta mais iternado e eu estou tentando incluir uma GRI
	if  BCI->BCI_TIPGUI == G_RES_INTER

		//se eu estiver em uma guia de resumo e a RDA da solicitacao for diferente da rda do BCI eu nao mexo nos dados da rda
		if	cRdaSol <> BCI->BCI_CODRDA
			cCampoNG += ","+cAlias+"_CODRDA,"+cAlias+"_LOCATE,"+cAlias+"_CODESP,"+cAlias+"_NOMRDA,"+cAlias+"_DESLOC,"+cAlias+"_CODLOC,"
		endIf

		cSql := " SELECT BE4_CODOPE + '.' + BE4_CODLDP + '.' + BE4_CODPEG + '.' + BE4_NUMERO GUIA, BE4_CODOPE CODOPE, BE4_TIPALT TIPALT "
		cSql += "   FROM " + retSqlName("BE4")
       	cSql += "  WHERE BE4_FILIAL = '" + xFilial("BE4") + "' "
       	cSql += "    AND BE4_GUIINT = '" + cConteudo + "' "
       	cSql += "    AND BE4_TIPFAT IN ('T','P','1','2','4') "
       	cSql += "    AND BE4_TIPGUI = '05' "
      	cSql += "    AND BE4_DTFIMF < '" + dtos(BE4->BE4_DTFIMF) + "' "
       	cSql += "    AND D_E_L_E_T_ =  ' ' "

		PlsQuery(cSql,'trbBe4y')

		while ! trbBe4y->(Eof())
		
			cTipAl1 := Posicione('BIY',1,xFilial('BIY')+trbBe4y->CODOPE+trbBe4y->TIPALT,'BIY_MOTSAI')
		
			if  allTrim(cTipAl1) <> '31' //tabela de dominio tipo de saida por transferencia para outro estabelecimento
		
				aviso(STR0061,STR0064+trbBe4y->GUIA+STR0065,{STR0063},1)//"Atenção"###"Já existe a GRI nro ["###"] vinculada a solicitação informada que está com tipo de faturamento total. Não será possível digitar uma nova GRI."###"Ok"
		
				lFound := .f.
				lRet   := .f.
				exit
			endIf
			trbBe4y->(Dbskip())
		endDo
		
		trbBe4y->(dbCloseArea())
	endIf
	
endIf

if lFound
	&("M->"+cAlias+"_GUIPRI") := BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)
endIf

//Caso informe a guia na alteração, ocorre erro de chave duplicada.
if INCLUI .and. lFound  .and.  BCI->BCI_TIPGUI == G_RES_INTER
	
	aCposPad := eval( { || dbSelectArea("BE4"), DbStruct() })
    
    BE4->(dbGoto(nRecBE4))
    dbSelectArea(cAlias)
	
	&("M->"+cAlias+"_USUARI")	:= BE4->(BE4_CODOPE+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG+BE4_DIGITO)
	&("M->"+cAlias+"_DATPRO")	:= BE4->BE4_DATPRO //Carregando a data da internação para o valid do usuário funcionar certo
	
	SX3->(dbSetOrder(2))
	SX3->(MsSeek(cAlias+"_USUARI"))

	if eval(&(" { || "+allTrim(SX3->X3_VALID)+" }"))

		if ExistTrigger(cAlias+'_USUARI')
			RunTrigger(1,nil,nil,,cAlias+'_USUARI')
		endIf

	 	For nForCpo := 1 To len(aCposPad)
	  		
	  		cMacro 	 := ("M->" + cAlias + "_" + Subs(aCposPad[nForCpo,1],5,10))
	    	cCampoSl := ("BE4->" + "BE4_" + Subs(aCposPad[nForCpo,1],5,10))
	    	
	    	if TYPE(cMacro) <> "U" .and. ! ( cAlias + "_" + Subs(aCposPad[nForCpo,1],5,10) $ cCampoNG )
	        
	            &cMacro := &cCampoSl
		    
		        if ExistTrigger(cAlias + "_" + Subs(aCposPad[nForCpo,1],5,10) )
		        	runTrigger(1,nil,nil,,cAlias + "_" + Subs(aCposPad[nForCpo,1],5,10))
		    	endIf
		    	
	     	endIf
	     	
	    Next
	    
	endIf
	
endIf

BE4->(dbGoto(nResBE4))
BE4->(dbSetOrder(nIndBE4))

//Zera o recno para que nao seja restaurado incorretamente caso o valid do campo seja acionado sem a consulta padrao
__nRecBE4 := 0

return lRet

/*/{Protheus.doc} pFilTrGu
@description Validacao de campos autorizacao			
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function pFilTrGu(_cChkOri,aMatLin,oObjGrid,lRefresh,lPergunte)
default oObjGrid  := nil
default lRefresh  := .T.
default lPergunte := .F.

//Inicia pergunta
if lPergunte .and. ! pergunte("PLSFIL498",.T.,"Parametros Filtragem")
	return
endIf

aMatLin := {}

//monta guias do peg selecionado
if ! (BCI->BCI_TIPGUI $ G_SOL_INTER + '|' + G_RES_INTER)

	BD5->(dbSetOrder(1)) //BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_SITUAC + BD5_FASE + dtos(BD5_DATPRO) + BD5_OPERDA + BD5_CODRDA
	if BD5->(msSeek(xFilial("BD5")+_cChkOri))

		while !BD5->(eof()) .and. BD5->(BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG) == xFilial("BCI")+_cChkOri
		
			if lPergunte .and. ! empty(MV_PAR02) .and. (BD5->BD5_DATPRO < MV_PAR01 .or. BD5->BD5_DATPRO > MV_PAR02)
				BD5->(dbSkip())
				loop
			endIf

			if BD5->BD5_FASE == '4'
				BD5->(dbSkip())
				loop
			endIf

			if lPergunte .and. !empty(MV_PAR03) .and. BD5->BD5_FASE <> allTrim(str(MV_PAR03)) .and. MV_PAR03 <> 4
				BD5->(dbSkip())
				loop
			endIf

			if lPergunte .and. !empty(MV_PAR04) .and. BD5->BD5_SITUAC <> allTrim(str(MV_PAR04)) .and. MV_PAR04 <> 4
				BD5->(dbSkip())
				loop
			endIf

			aadd(aMatLin,{RETCBOX("BD5_SITUAC",BD5->BD5_SITUAC),;
						  RETCBOX("BD5_FASE",BD5->BD5_FASE),;
						  DTOC(BD5->BD5_DATPRO),;
						  BD5->BD5_NUMERO,;
						  transForm(BD5->BD5_NRLBOR,PesqPict("BE1","BE1_NUMAUT")),;
						  transForm(BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG+BD5_DIGITO),"@R !!!!.!!!!.!!!!!!-!!.!"),;
						  allTrim(BD5->BD5_NOMUSR),;
						  transForm(BD5->BD5_VLRPAG,"@E 999,999,999.99"),;
						  .f.})

			BD5->(dbSkip())
		endDo

	endIf
else
	BE4->(dbSetOrder(1)) //BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO + BE4_SITUAC + BE4_FASE
	if BE4->(msSeek(xFilial("BE4")+_cChkOri))

		while !BE4->(eof()) .and. BE4->(BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG) == xFilial("BCI")+_cChkOri

			if lPergunte .and. ! empty(MV_PAR02) .and. (BE4->BE4_DATPRO < MV_PAR01 .or. BE4->BE4_DATPRO > MV_PAR02)
				BE4->(dbSkip())
				loop
			endIf

			if BD5->BD5_FASE == '4'
				BE4->(dbSkip())
				loop
			endIf

			if lPergunte .and. ! empty(MV_PAR03) .and. BE4->BE4_FASE <> allTrim(str(MV_PAR03)) .and. MV_PAR03 <> 4
				BE4->(dbSkip())
				loop
			endIf

			if lPergunte .and. ! empty(MV_PAR04) .and. BE4->BE4_SITUAC <> allTrim(str(MV_PAR04)) .and. MV_PAR04 <> 4
				BE4->(dbSkip())
				loop
			endIf

			xChave  := BE4->BE4_GUIINT//pego o nro da solicitacao que originou o resumo ou o honorario
			xChvOri := ""
			nRecBE4 := BE4->(recno())
			nOrdBE4 := BE4->(indexOrd())

			BE4->(dbSetOrder(1)) //BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO + BE4_SITUAC + BE4_FASE
			if BE4->(msSeek(xFilial("BE4")+xChave))
		    	xChvOri := BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)
			endIf

			BE4->(dbSetOrder(nOrdBE4))
			BE4->(dbGoto(nRecBE4))

			aadd(aMatLin,{RETCBOX("BD5_SITUAC",BD5->BD5_SITUAC),;
						  RETCBOX("BE4_FASE",BE4->BE4_FASE),;
						  DTOC(BE4->BE4_DATPRO),;
						  BE4->BE4_NUMERO,;
						  transForm(xChvOri,PesqPict("BE1","BE1_NUMAUT")),;
						  transForm(BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG+BE4_DIGITO),"@R !!!!.!!!!.!!!!!!-!!.!"),;
						  allTrim(BE4->BE4_NOMUSR),;
						  transForm(BE4->BE4_VLRPAG,"@E 999,999,999,999.99"),;
						  .f.})

			BE4->(dbSkip())
		endDo

	endIf
endIf

if lRefresh
	oObjGrid:SetArray(aMatLin)
	oObjGrid:GoTop()
	oObjGrid:Refresh()
endIf

return

/*/{Protheus.doc} PLSATRPES
@description Pesquisa		
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSATRPES(aMatLin,oObjGrid)
local nFor		:= 0
local nTipo 	:= 0
local nOrdBCI   := BCI->(indexOrd())
local cTipGui	:= ""
local cnil  	:= ""
local oDlg		:= nil
local oCombGui  := nil
local oPesquisa	:= nil
local onil		:= nil
local oFolder	:= nil
local aAux		:= {}
local cCadastro := "Pesquisar"
local bOK       := {|| nTipo := oFolder:nOption,oDlg:End() }
local bCancel   := {|| oDlg:End() }
local cCodOpe   := PLSINTPAD()
local cCodLDP   := BCI->BCI_CODLDP
local nI		:= 0
local cMatric   := space( tamSX3("BA1_CODINT")[1]+tamSX3("BA1_CODEMP")[1]+tamSX3("BA1_MATRIC")[1]+tamSX3("BA1_TIPREG")[1]+tamSX3("BA1_DIGITO")[1] )
local cNome     := space( tamSX3("BA1_NOMUSR")[1] )
local cGuia     := space( tamSX3("BD5_NUMERO")[1] )
local cNumGuia	:= space( tamSX3("BE4_NUMERO")[1] )
local cNumLib	:= space( tamSX3("BE1_NUMAUT")[1] )

//Define dialogo...

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008.2,008.3 TO 025,060 OF GetWnddefault()
oDlg:lEscClose := .F.
odlg:nwidth    := 603
odlg:ntop      := 155
odlg:nleft     := 100

@ 034,003 FOLDER oFolder SIZE 296,59 OF oDlg PIXEL PROMPTS  'Nome Beneficiario <F7>',;
															 'Matricula Beneficiario <F8>',;
                                                             'Numero Guia <F9>',;
                                                             'Liberacao Origem <F10>'


setKey(VK_F7 ,{|| oFolder:SetOption(1) })
setKey(VK_F8 ,{|| oFolder:SetOption(2) })
setKey(VK_F9 ,{|| oFolder:SetOption(3) })
setKey(VK_F10,{|| oFolder:SetOption(4) })

DEFINE FONT oFontAutor NAME "Currie" SIZE 000,-011

@ 005,005 SAY "Nome Benef.     :" SIZE 100,010 PIXEL OF oFolder:aDialogs[1] FONT oFontAutor
@ 003,090 MSGET oPes03 VAR cNome PICTURE "@!" SIZE 100,010 PIXEL OF oFolder:aDialogs[1]

@ 005,005 SAY "Matricula       :" SIZE 100,010 PIXEL OF oFolder:aDialogs[2]  FONT oFontAutor
@ 003,090 MSGET oPes04 VAR cMatric PICTURE "@R !!!!.!!!!.!!!!!!-!!.!" SIZE 100,010 PIXEL OF oFolder:aDialogs[2]

@ 005,005 SAY "Nro Guia        :" SIZE 100,010 PIXEL OF oFolder:aDialogs[3]  FONT oFontAutor
@ 003,090 MSGET oPes05 VAR cGuia PICTURE "@!" SIZE 100,010 PIXEL OF oFolder:aDialogs[3]

@ 005,005 SAY "Nro Liberacao   :" PIXEL OF oFolder:aDialogs[4]  FONT oFontAutor
@ 003,090 MSGET oPes06 VAR cNumLib PICTURE	PesqPict("BE1","BE1_NUMAUT") SIZE 100,010 PIXEL OF oFolder:aDialogs[4]

ACTIVATE MSDIALOG oDlg ON INIT eval( {||enChoiceBar(oDlg,bOK,bCancel,.F.,{}) } ) CENTERED
SET KEY VK_F7 TO
SET KEY VK_F8 TO
SET KEY VK_F9 TO
SET KEY VK_F10 TO

//Opcao selecionada
if nTipo <> 0
   do case
      case nTipo == 1
            nI:= aScan(aMatLin,{|x|  allTrim(cNome)$ allTrim(x[7])  })
      case nTipo == 2
      		cVar:= allTrim(transForm(cMatric,"@R !!!!.!!!!.!!!!!!-!!.!"))
      		nI  := aScan(aMatLin,{|x| allTrim(x[6]) == cVar })
      case nTipo == 3
      		cVar := strzero(val(cGuia),tamSX3("BD5_NUMERO")[1])
      		nI:= aScan(aMatLin,{|x| allTrim(x[4]) == cVar })
      case nTipo == 4
      		cVar:=allTrim(transForm(cNumLib,PesqPict("BE1","BE1_NUMAUT")))
      		nI:= aScan(aMatLin,{|x| allTrim(x[5]) == cVar })
   endCase
   if nI == 0
       msgAlert('Nenhum registro encontrado')
   else
       oObjGrid:nat:= nI
       oObjGrid:Refresh()
       eval(oObjGrid:bLDblClick)
       eval(oObjGrid:BCHANGE)
       oObjGrid:Refresh()
   endIf
endIf

BCI->(dbSetOrder(nOrdBCI))
return

/*/{Protheus.doc} PLSA498REC
@description Movimentacao do Recurso de Glosa  		
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498REC(cSeqB4D)
local oSize 		:= nil
local oDlgRec		:= nil
local oGetBDX		:= nil
local oPes01		:= nil

local oScroll		:= nil
local oPanel		:= nil
local oGTecla		:= nil
local oGLeg	   		:= nil
local cTitulo		:= ""
local cSql			:= ""
local bOK			:= {|| nOpca := 1,oDlgRec:End() }
local bCancel		:= {|| oDlgRec:End()}
local bDblCliIte	:= {||PLSA498ANR(ATRBB4E[oGetB4E:Linha()],@oGetB4E,.F.,.F.),oDlgRec:Refresh()} // Envia o numero do registro do B4E
local nOpca 		:= 0
local dDatInt		:= ""
local aCampos 		:= {}
local aButtons		:= {}
local aCabB4E		:= {}
local aDadB4E		:= {}
local aTrbB4E		:= {}

//Variáveis de tamanho
local nLinIni 	:= 0
local nLinEnd 	:= 0
local nColIni 	:= 0
local nColend 	:= 0
local nPosSit		:= 0
local nPosImg		:= 0
local nI			:= 0

// Painel cabe'calho
local oGuia
local cGuia
local oMatricula
local cMatricula
local oSolic
local cSolic
local oSenha
local cSenha
local oIdade
local cIdade
local oRDA
local cRDA
local oDataEve
local dDataEve
local oSexo
local cSexo
local oCID
local cCID
local oDataInt
local dDataInt
local oPlano
local cPlano
local cChave := ""
local lRet := .T.
local nCnt := 0
local cAliasCab := ""
local cMsg	:= ""
local cTipGui	:= ""
local aAcho	:= {}

private aRotina  := menuDef()

default cSeqB4D	:= ""

oSize := FwDefSize():New()
oSize:AddObject( "BD5" ,  100, 40, .T., .T. ) // Totalmente dimensionavel
oSize:AddObject( "ATA" ,  100, 10, .T., .T. ) // Totalmente dimensionavel
oSize:AddObject( "LEG" ,  100, 10, .T., .T. ) // Totalmente dimensionavel
oSize:AddObject( "B4E" ,  100, 40, .T., .T. ) // Totalmente dimensionavel
oSize:lProp 	:= .T. // Proporcional
oSize:aMargins 	:= { 0, 0, 0, 0 } // Espaco ao lado dos objetos 0, entre eles 3
oSize:Process() 	   // Dispara os calculos


if empty(cSeqB4D) //Se vier em branco indica que veio do dig. contas.
	cTipGui := BCI->BCI_TIPGUI
else
	cTipGui := B4D->B4D_TIPGUI
endIf

if cTipGui $ '03,05'
	if !empty(cSeqB4D)
		cChave := B4D->(B4D_OPEMOV+B4D_CODLDP+B4D_CODPEG+B4D_NUMAUT)
	else
		cChave := BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)
	endIf
	cChavePEG := BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG)
	cAliasCab := "BE4"
else
	if !empty(cSeqB4D)
		cChave := B4D->(B4D_OPEMOV+B4D_CODLDP+B4D_CODPEG+B4D_NUMAUT)
	else
		cChave := BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO)
	endIf
	cChavePEG := BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG)
	cAliasCab := "BD5"
endIf

dbSelectArea("B4D")
B4D->(dbSetOrder(5))
B4E->(dbSetOrder(3))

if B4D->( MsSeek(xFilial("B4D") + cChave) )
	if !B4E->(MsSeek(xFilial("B4E")+B4D->(B4D_OPEMOV+B4D_CODLDP+B4D_CODPEG+B4D_NUMAUT) ))
		cMsg := STR0070 //"Esta guia foi glosa integralmente. O recurso deve ser incluído pelo Gerenciador de Recurso de Glosa."
	endIf
elseIf B4D->( MsSeek(xFilial("B4D") + cChavePEG) )
	cMsg := STR0070 //"Esta PEG foi glosada integralmente. O recurso deve ser incluído pelo Gerenciador de Recurso de Glosa."
else
	cMsg := STR0071 //"Não existem recursos de glosa disponíveis para esta guia."
endIf

if !empty(cMsg)
	msgAlert(cMsg)
	return(.F.)
endIf

//Monta aCols e aHeader da B4E
cCampos :=	"B4E_IMGSTA,B4E_STATUS,B4E_SEQUEN,B4E_CODPAD,B4E_CODPRO,B4E_DESPRO,B4E_VLRGLO,B4E_VLRREC,B4E_VLRACA"
Store Header "B4E" TO aCabB4E For ( allTrim(SX3->X3_CAMPO) $ cCampos )

Store COLS "B4E" TO aDadB4E FROM aCabB4E VETTRAB aTrbB4E while B4E->(B4E_FILIAL+B4E_OPEMOV+B4E_CODLDP+B4E_CODPEG+B4E_NUMAUT) ==;
								  xFilial("B4E")+cChave //For B4D->(B4D_VLRGLO) > 0

dbSelectArea("BEA")
BEA->(dbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
if BEA->(MsSeek(xFilial("BEA")+ B4D->(B4D_OPEMOV+B4D_CODLDP+B4D_CODPEG+B4D_NUMAUT+B4D_ORIMOV) ))
	//Posiciona BA1
	dbSelectArea("BA1")
	BA1->(dbSetOrder(2))//BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
	BA1->(MsSeek(xFilial("BA1")+ &(cAliasCab)->(&(cAliasCab+"_OPEUSR")+&(cAliasCab+"_CODEMP")+&(cAliasCab+"_MATRIC")+;
				&(cAliasCab+"_TIPREG"))))
endIf

cMatricula := &(cAliasCab)->(&(cAliasCab+"_OPEUSR")+&(cAliasCab+"_CODEMP")+&(cAliasCab+"_MATRIC")+;
				&(cAliasCab+"_TIPREG"))+"-"+&(cAliasCab)->(&(cAliasCab+"_NOMUSR"))

if len(aDadB4E) == 0
	msgAlert(STR0072)//"Não foi encontrado nenhum evento para esta guia. "

	return(.F.)
endIf

For nCnt := 1 to len(aDadB4E)
	
	nPosSit := GDfieldPos("B4E_STATUS", aCabB4E)
	nPosImg := GDfieldPos("B4E_IMGSTA", aCabB4E)
	
	if aDadB4E[nCnt][nPosSit] == SEMRECURSO
		aDadB4E[nCnt][nPosImg] := "BR_BRANCO"

	elseIf aDadB4E[nCnt][nPosSit] == RECPROTOCO
		aDadB4E[nCnt][nPosImg] := "BR_AMARELO"

	elseIf aDadB4E[nCnt][nPosSit] == RECANALISE
		aDadB4E[nCnt][nPosImg] := "BR_LARANJA"

	elseIf aDadB4E[nCnt][nPosSit] == RECAUTORIZ
		aDadB4E[nCnt][nPosImg] := "BR_VERDE"

	elseIf aDadB4E[nCnt][nPosSit] == RECNEGADO
		aDadB4E[nCnt][nPosImg] := "BR_VERMELHO"
	elseIf aDadB4E[nCnt][nPosSit] == RECAUTPARC
		aDadB4E[nCnt][nPosImg] := "BR_PRETO"

	elseIf empty(aDadB4E[nCnt][nPosSit])
		aDadB4E[nCnt][nPosImg] := "BR_BRANCO"

	endIf
Next

cTitulo:="Recurso de Glosa"  //Recurso de Glosa
DEFINE MSDIALOG oDlgRec TITLE cTitulo FROM oSize:aWindSize[1],oSize:aWindSize[2];
TO oSize:aWindSize[3],oSize:aWindSize[4] of oMainWnd Pixel

nLinIni := oSize:GetDimension("BD5","LININI")
nColIni := oSize:GetDimension("BD5","COLINI")
nLinEnd := oSize:GetDimension("BD5","LINEND")
nColend := oSize:GetDimension("BD5","COLEND")

//Monta Enchoice...                                                        
RegToMemory("B4D",.F.)

Enchoice( "B4D", , 2, , , , /*aAcho*/, {nLinIni,nColIni,nLinEnd,nColend}, /*aCpos*/, , , , "AlwaysTrue()", oDlgRec/*oScroll*/)

nLinIni := oSize:GetDimension("ATA","LININI")
nColIni := oSize:GetDimension("ATA","COLINI")
nLinEnd := oSize:GetDimension("ATA","LINEND")
nColend := oSize:GetDimension("ATA","COLEND")

oGTecla := TGroup():New(nLinIni,nColIni,nLinEnd,nColend,STR0073	, , , ,.T.) //"Teclas de Atalho"
@ nLinIni + 15,nColIni + 10  SAY STR0074 	SIZE 070,020 PIXEL OF oGTecla //"F5 - Incluir Regurso de Glosa"
@ nLinIni + 15,nColIni + 110 SAY STR0075	SIZE 060,020 PIXEL OF oGTecla //"F6 - Analisar Recuso"
@ nLinIni + 15,nColIni + 210  SAY STR0076	SIZE 100,020 PIXEL OF oGTecla //"F7 - Visualizar Histórico"
@ nLinIni + 15,nColIni + 310  SAY STR0077	SIZE 100,020 PIXEL OF oGTecla //"F8 - Reenviar último email"

nLinIni := oSize:GetDimension("LEG","LININI")
nColIni := oSize:GetDimension("LEG","COLINI")
nLinEnd := oSize:GetDimension("LEG","LINEND")
nColend := oSize:GetDimension("LEG","COLEND")
//nColIni := nColend/2.1
oGLeg := TGroup():New(nLinIni,nColIni,nLinEnd,nColend,"Legenda"			, , , ,.T.) // //"Legenda"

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
nColend := oSize:GetDimension("B4E","COLEND")

//Cria a getdados
oGetB4E := TPLSBrw():New(nLinIni,nColIni,nColend,nLinEnd,nil,oDlgRec,nil,bDblCliIte,nil,nil,nil,.T.,nil,.T.,nil,aCabB4E,aDadB4E,.F.,"B4E",K_Alterar,STR0084,nil,nil,nil,ATRBB4E,nil,nil,nil,nil) //"Recurso de Glosa"
oGetB4E:lAddLine := .F.


//Configura Keys...                                                        

setKey(VK_F5 ,{||PLSA498ANR(ATRBB4E[oGetB4E:Linha()],@oGetB4E,.F.,.T.),oDlgRec:Refresh()})
setKey(VK_F6 ,{||PLSA498ANR(ATRBB4E[oGetB4E:Linha()],@oGetB4E,.T.,.F.),oDlgRec:Refresh()})
setKey(VK_F7 ,{||PL498HIS(ATRBB4E[oGetB4E:Linha()] )})
setKey(VK_F8 ,{||PL498REE(ATRBB4E[oGetB4E:Linha()] )})


//Ativa o Dialogo...                                                       

ACTIVATE MSDIALOG oDlgRec ON INIT eval({ || EnchoiceBar(oDlgRec,bOk,bCancel,.F.,aButtons) }) CENTERED

//Busca retorno contido no aRetorno...                                     

SET KEY VK_F5 TO
SET KEY VK_F6 TO
SET KEY VK_F7 TO
SET KEY VK_F8 TO
SET KEY VK_F9 TO
SET KEY VK_F10 TO
SET KEY VK_F11 TO
SET KEY VK_F12 TO

return

/*/{Protheus.doc} PLSA498ANR
@description Gravação da Guia do Recurso de Glosa  		
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498ANR(NREGB4E, oGetB4E, lParecer,lOpcaoIncluir)
local lRet 		:= .F.
local lAlt			:= .F. //Informa se é a passagem de Protocolado para em Análise
local oDlgRec		:= nil
local oBtnBanco	:= nil
local oBtnFechar	:= nil
local oBtnSalvar	:= nil
local oData		:= nil
local oSay1		:= nil
local oSay2		:= nil
local oSayData	:= nil
local oUsuario	:= nil
local oJusRda		:= nil
local cJusRda		:= ""
local oObs			:= nil
local oSay3		:= nil
local oSay4		:= nil
local oSay5		:= nil
local oSay6		:= nil
local oSay7		:= nil
local oSay8		:= nil
local oSay9		:= nil
local oDente		:= nil
local oFace		:= nil
local oParecer	:= nil
local oProc		:= nil
local oDtPar		:= nil
local oDtAn		:= nil
local oBtnAnexa := nil

local cProc		:= ""
local cParecer 	:= "0"
local cChave

local dData 		:= Date()
local dDtPar 		:= StoD("")
local dDtAn 		:= StoD("")
local cObs 		:= ""
local aRet			:= {}
local cUsuario 	:= __cUserId + " - " + cUserName
local bSalva		:= {||aRet := PLSAGRVREC(B4E->B4E_OPEMOV,B4E->B4E_CODLDP,B4E->B4E_CODPEG,B4E->B4E_NUMAUT,B4E->B4E_ORIMOV,;
										/*cTipGui*/,B4D->B4D_CODRDA,/*cCodLoc*/,/**/,B4E->B4E_CODPAD,;
										B4E->B4E_CODPRO,/*Regiao*/,/*cFace*/,B4E->B4E_SEQUEN,/*QtdPro*/,;
										/*DatPro*/,B4E->B4E_VLRGLO,nVlrAct,dData,nil,;
										nil,nil,nil,nil,B4E->B4E_STATUS,;
										/* cObs */, __cUserId,cParecer,.F.,B4E->B4E_SEQREC,;
										dDtAn, dDtPar,nVlrAct,B4D->B4D_NGLOPE,B4D->B4D_SEQB4D,;
										nVlrRec,"I",,,,;
										cObs/*cJusRDA*/ ),oDlgRec:End()}

local lRefresh	:=.F.
local oQtdOri
local nQtdOri := 0
local oVlrGlo
local nVlrGlo := 0
local oQtdGlo
local oVlrAct
local nVlrAct := 0
local oQtdAct
local BVOStatus	:= 0 //0=Pendente; 1=Concluído
local nVlrRec	:= 0
local oVlrRec

default NREGB4E 	:= 0
default lParecer	:= .F.

// Protecao primaria.
if NREGB4E == 0
	// Mensagem de alerta
	return(.f.)
endIf

// Posiciona o BD6
B4E->(dbGoto(NREGB4E))

// Protecao redundante.
if B4E->(Eof())
	// Mensagem de alerta
	return(.F.)
endIf

//Guarda a chave para pesquisa no bco de conhecimento
cChave  := B4D->(B4D_FILIAL+B4D_OPEMOV+B4D_ANOAUT+B4D_MESAUT+B4D_NUMAUT)// B4E->(B4E_OPEMOV+B4E_CODLDP+B4E_CODPEG+B4E_NUMAUT+B4E_ORIMOV+B4E_SEQUEN+B4E_CODPAD+B4E_CODPRO+B4E_SEQB4D)
cStatus := B4E->B4E_STATUS

dbSelectArea("BVO")
BVO->(dbSetOrder(1))
if !B4E->B4E_STATUS $ " ,0,4,5" .AND. BVO->(MsSeek(xFilial("BVO") + B4E->(B4E_SEQB4D+B4E_SEQREC+B4E_SEQUEN)))
	nVlrRec := BVO->BVO_VLRREC
else
	nVlrRec := B4E->B4E_SLDREC
endIf
nVlrGlo := B4E->B4E_VLRGLO
nVlrAct	:= 0

if lOpcaoIncluir .and. cStatus $ ("1,2,3")//(val(cStatus)>0)
	msgAlert(STR0085+ CRLF + STR0086) //"O evento selecionado já possui" #
	return(.f.)
endIf

//Valida o status para decidir a operaçao a realizar.
if cStatus $ " ,0,4,5" //Sem Recurso

	//---------------------------------------
	// Monta a Dialog para incluir um recurso
	//---------------------------------------
	cTitulo := STR0087  //"Incluir recurso de glosa"

	DEFINE MSDIALOG oDlgRec TITLE cTitulo FROM 0,0 TO 295,400 of oMainWnd Pixel

	@ 008, 009 SAY oSayData PROMPT STR0088 SIZE 053, 007 OF oDlgRec PIXEL //"Data da solicitação"
	@ 016, 009 MSGET oData VAR dData SIZE 057, 010 OF oDlgRec VALID !empty(dData) PICTURE "@D" PIXEL

	@ 009, 100 SAY oSay1 PROMPT STR0089 SIZE 090, 007 OF oDlgRec PIXEL //"Usuário da solicitação"
	@ 016, 100 MSGET oUsuario VAR cUsuario SIZE 090, 010 OF oDlgRec WHEN .F. PICTURE "@D" PIXEL

	@ 028, 009 SAY oSay8 PROMPT STR0090 SIZE 50, 007 OF oDlgRec PIXEL //"Valor Recursado:"
	@ 035, 009 MSGET oVlrRec VAR nVlrRec SIZE 060, 010 OF oDlgRec WHEN .T. PICTURE X3Picture("BD6_VLRMAN") VALID (nVlrRec > 0 .AND. VldGlosa(B4E->B4E_SLDREC,nVlrRec)) PIXEL

	@ 050, 009 SAY oSay2 PROMPT STR0091 SIZE 033, 007 OF oDlgRec PIXEL //"Observações"
	@ 057, 009 GET oObs VAR cObs OF oDlgRec MULTILINE SIZE 185, 058 HSCROLL PIXEL

	@ 130, 004 BUTTON oBtnBanco  PROMPT STR0092 SIZE 055, 012 OF oDlgRec ACTION Pls498Bco(K_Incluir) PIXEL //"Bco conhecimento"
	@ 130, 064 BUTTON oBtnAnexa  PROMPT STR0093 SIZE 055, 012 OF oDlgRec ACTION PLSDOcs("B4D", B4D->( recno() ) ,1) PIXEL //"Anexar arquivo"
	@ 130, 123 BUTTON oBtnSalvar PROMPT STR0094 SIZE 037, 012 OF oDlgRec ACTION iif(PLSA498VLD(.T., cObs, dData,,,,,nVlrRec),eval(bSalva),) PIXEL //"Salvar"
	@ 130, 164 BUTTON oBtnFechar PROMPT STR0095 SIZE 037, 012 OF oDlgRec ACTION oDlgRec:End() PIXEL //"Fechar"

	ACTIVATE MSDIALOG oDlgRec CENTER

elseIf  cStatus $ "1,2"

	//Inicia as variáveis
	dbSelectArea("BVO")
	BVO->(dbSetOrder(2))
	if BVO->(MsSeek(xFilial("BVO")+B4E->(B4E_OPEMOV+B4E_CODLDP+B4E_CODPEG+B4E_NUMAUT+B4E_SEQUEN+B4E_SEQREC)) )
		dData	:= BVO->BVO_DATREC
		cJusRDA := BVO->BVO_JUSRDA
		cObs	:= BVO->BVO_JUSOPE
		dDtAn	:= iif( empty(BVO->BVO_DATRES), Date(), BVO->BVO_DATRES)
		if B4E->B4E_STATUS =="3"
			cParecer := "1"
		elseIf B4E->B4E_STATUS =="4"
			cParecer := "2"
		else
			cParecer := "0"
		endIf
	endIf

	dbSelectArea("BR8")
	BR8->(dbSetOrder(1))
	if BR8->(MsSeek(xFilial("BR8")+PlsIntPad()+B4E->(B4E_CODPAD+B4E->B4E_CODPRO) ) )
		cProc := BR8->(BR8_CODPAD+BR8_CODPSA) + " - " + BR8->(BR8_DESCRI)
	else
		cProc := B4E->(B4E_CODPAD+B4E->B4E_CODPRO)
	endIf

	//Verifica se deve iniciar a análise e
	//Se os campos podem ser alterados.
	if cStatus $ "1" .AND. msgYesNo( STR0096, STR0097 ) //"Iniciar Analisa do Recurso?" ## "Recurso de Glosa"
		lAlt := .T.
		dDtAn := Date()
	elseIf cStatus $ "2"
		lAlt := .T.
	else
		lAlt := .F.
	endIf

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

	@ 230, 005 BUTTON oBtnBanco PROMPT STR0113 SIZE 064, 012 OF oDlgRec ACTION Pls498Bco(iif(lAlt,K_Incluir, K_Visualizar)) PIXEL
	if lAlt
		@ 230, 074 BUTTON oBtnAnexa PROMPT STR0114 		SIZE 064, 012 OF oDlgRec ACTION PLSDOcs("B4D", B4D->( recno() ) ,1) PIXEL //"Anexar arquivo"
	endIf

	if lAlt
		@ 230, 210 BUTTON oBtnSalvar PROMPT STR0094 SIZE 037, 012 OF oDlgRec ;
			ACTION iif(PLSA498VLD(.F.,cObs, dData, dDtAn, dDtPar, cParecer,,,nVlrAct),eval(bSalva),)  PIXEL //"Salvar"
	endIf
	@ 230, 250 BUTTON oBtnFechar PROMPT STR0095  SIZE 037, 012 OF oDlgRec ACTION oDlgRec:End() PIXEL //"Fechar"

	ACTIVATE MSDIALOG oDlgRec CENTERED

endIf

if len(aRet) > 0
	if aRet[1]
		//Atualiza a varivel de controle do Status
		cStatus := aRet[4]
		lRefresh := .T.
	else
		msgAlert(aRet[2]) //aRet[2] ==> cCritica
	endIf

	lRet := aRet[1]
endIf

//Atualiza o grid e altera as cores das legendas.
if lRefresh
	oGetB4E:FieldPut("B4E_STATUS",cStatus,oGetB4E:Linha())

	PLSATUGRID(@oGetB4E, @oGetB4E:aCols, oGetB4E:aHeader)
endIf

return lRet

/*/{Protheus.doc} fVldParecer
@description Valida o parecer do recurso. Usado no gatilho do parecer  		
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
static function fVldParecer(cParecer,dDtPar,nVlrAct,nVlrRec)

nVlrAct := 0
if	cParecer == '0'
	dDtPar := Stod("")
	nVlrAct := 0
else
	if cParecer == '1'
		dDtPar :=Date()
		nVlrAct:=nVlrRec
	endIf
endIf

return

/*/{Protheus.doc} PLSAGRVREC
@description Gravação do Recurso de Glosa 		
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSAGRVREC(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cTipGui,cCodRDA,cCodLoc,cCodEsp,cCodPad,;
						cCodPro,cDenReg,cFace,cSequen,cQtdPro,dDatPro,nVlrGlo, nVlrPag,dData,cGuiOpe,;
						cGuiLdp,cGuiPeg,cGuiNum,cGuiTip,cStatus,cObs, cOperador, cParecer, lWeb,cSeqRec,;
						dDtAn, dDtPar,nVlrAct,nGlOpe,cSeqB4D,nVlrRec,cTipRec, lOnline, cNumLotPr,cNumGuiPre,cJusRDA)
local cSeq			:= "000"
local lRet			:= .T.
local lInclui		:= .T.
local cCritica	:= ""
local nQtd			:= 0
local nMax			:= 0
local aRetGui		:= {}
local cStatusBVO	:= "0"
local cStatusB4D	:= ""
local nAcaPar		:= 0
local nNeg			:= 0
local nRec			:= 0
local nAna			:= 0
local nApr			:= 0
local cChave		:= ""
local lLimit		:= .F.
local lNoQuest	:= .T.
local cCodCri    	:= ""
local aOnline    	:= nil

default cCodOpe	:= ""
default cCodLdp	:= ""
default cCodPeg	:= ""
default cNumero	:= ""
default cOriMov	:= ""
default cTipGui	:= ""
default cCodRDA	:= ""
default cCodLoc	:= ""
default cCodEsp	:= ""
default cCodPad	:= ""
default cCodPro	:= ""
default cDenReg	:= ""
default cFace		:= ""
default cSequen	:= "   "
default cQtdPro	:= ""
default dDatPro	:= ""
default nVlrGlo	:= 0
default nVlrPag	:= 0
default dData		:= StoD("")
default dDtAn		:= StoD("")
default dDtPar	:= StoD("")
default cGuiOpe	:= ""
default cGuiLdp	:= ""
default cGuiPeg	:= ""
default cGuiNum	:= ""
default cGuiTip	:= ""
default cStatus	:= ""
default cObs		:= ""
default cJusRDA	:= ""
default cOperador	:= ""
default cSeqRec	:= "000"
default lWeb		:= .F.
default lOnline	:= .F.
default cParecer	:= ""
default cTipRec	:= "I"
default cNumLotPr := ""
default cNumGuiPre := ""

dbSelectArea("BVO")
dbSelectArea("B4D")
dbSelectArea("B4E")
B4D->(dbSetOrder(1))	//B4D_FILIAL+B4D_OPEMOV+B4D_CODLDP+B4D_CODPEG+B4D_NUMAUT
B4E->(dbSetOrder(1))	//B4E_FILIAL+B4E_OPEMOV+B4E_ANOAUT+B4E_MESAUT+B4E_NUMAUT+B4E_SEQUEN
BVO->(dbSetOrder(2))	//BVO_FILIAL+BVO_OPEMOV+BVO_CODLDP+BVO_CODPEG+BVO_NUMAUT+BVO_SEQUEN+BVO_SEQREC

// Retiro caracteres que causam problemas no portal
cJusRDA := StrTran(StrTran(StrTran(StrTran(cJusRDA, "}", ")"),"{", "("),Chr(13)+Chr(10), " / "),Chr(13), " ")
cObs := StrTran(StrTran(StrTran(StrTran(cObs, "}", ")"),"{", "("),Chr(13)+Chr(10), " / "),Chr(13), " ")

if empty(cSeqB4D) .OR. !BVO->(MsSeek(xFilial("BVO")+cCodOpe+cCodLdp+cCodPeg+cNumero+cSequen))
	// Não Existe recurso cadastrado.
	lInclui := .T.
	cStatus := "1"
	cSeq := ProxSeq(cSeqB4D)

else
	if cStatus $ "5,4,0, "  .OR. (lOnline)//Sem Recurso

		//Seleciona a sequencia
		while !BVO->(EOF()) .AND. ;
				allTrim(BVO->(BVO_FILIAL+BVO_OPEMOV+BVO_CODLDP+BVO_CODPEG+BVO_NUMAUT+BVO_SEQUEN)) == ;
				allTrim(xFilial("BVO")+cCodOpe+cCodLdp+cCodPeg+cNumero+cSequen)

			if BVO->BVO_STATUS == "0"
				cCritica := STR0115 //"Este evento já possui um recurso protocolado aguardando analise."
				if lOnline
					cCodCri := "2904"
					cCritica := Posicione("BTQ", 1, xFilial("BTQ")+"382904", "BTQ_DESTER")
				endIf
			endIf

			//Verifica se existem outros recursos em aberto.
			if !empty(cCritica)
				lRet := .F.
				Exit
			endIf

			BVO->(DbSkip())
		endDo

		if lRet
			dbSelectArea("BA0")
			BA0->(dbSetOrder(1))
			if BA0->( MsSeek(xFilial("BA0")+ PlsIntPad() ) )
				nMax := BA0->BA0_MAXRG
			endIf

			//Posicionar na B4D ou B4E, de acordo com o tipo.
			//Tenta posicionar na B4E (Itens) caso o recurso seja por item e exista exista registros na B4E.
			if B4D->B4D_OBJREC == "2" .and. B4E->(MsSeek(xFilial("B4E")+cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov+cSequen))
				nQtd := B4E->B4E_QTDIRP
			else
				nQtd := B4D->B4D_QTDIRP
			endIf

			if nMax > 0 .and. nQtd >= nMax
				if lOnline
					cCodCri := BA0->BA0_CRILIM
					cCritica := Posicione("BTQ", 1, xFilial("BTQ")+BA0->BA0_TABLIM+BA0->BA0_CRILIM, "BTQ_DESTER")
					lRet := .F.
				elseIf !msgYesNo(STR0116)//"O limite de tentativas de recurso dessa glosa já foi atingido, deseja continuar mesmo assim?"
					cCritica := STR0117 //"Limite de tentativas de recurso atingido!"
					lRet := .F.
				endIf
			elseIf BA0->BA0_PRZREC > 0 .AND. empty(cCritica) .AND. B4D->B4D_DATSOL < (dDataBase - BA0->BA0_PRZREC)// Valido prazo maximo para recurso
				if lOnline
					cCodCri := BA0->BA0_CRIPRZ
					cCritica := Posicione("BTQ", 1, xFilial("BTQ")+BA0->BA0_TABPRZ+BA0->BA0_CRIPRZ, "BTQ_DESTER")
					lRet := .F.
				else
					cCritica := STR0118 //"O prazo limite para recurso dessa glosa já foi atingido! "
					lRet := .F.
				endIf
			else

				cSeq := ProxSeq(cSeqB4D)
				cStatus := "1"
				lInclui := .T.

			endIf

		endIf

	elseIf cStatus $ "1" .AND. (!lWeb .OR. lOnline) // Protocolado e não pode ser da Web

		cSeq := cSeqRec
	 	//Permite gravar e altera o status.
		lRet := .T.
		lInclui := .F.
		//Analisa o parecer
		if cParecer == '0' //Sem Parecer

			cStatus := "2"
			cStatusBVO := "0"

		elseIf cParecer ==	'1' //Autorizado

			//Guarda o status aprovado
			if nVlrRec > nVlrPag
				cStatus := "5" //Acatado parcial
				cStatusBVO := "1"
			else
				cStatus := "3" //Acatado Total
				cStatusBVO := "1"
			endIf

			//Gera a nova guia do recurso, a função já realiza o tratamento para PEG, GUIA ou PROCEDIMENTO
			if(lOnline)
				aRetGui := PLS498CPG(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec)
			else
				MsAguarde({|| aRetGui := PLS498CPG(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec)},;
				"", STR0119, .T.) //"Gerando nova movimentação..."
			endIf

			if !aRetGui[1]
				lRet := .F.
				cCritica := aRetGui[2]
			endIf

		elseIf cParecer ==	'2'//Negado

			cStatus := "4"
			cStatusBVO := "1"

		endIf

	elseIf cStatus $ "2" //Em análise

		cSeq := cSeqRec

		//Analisa o parecer
		if cParecer == '0' //Sem Parecer

			cStatus := "2" // Continua em analise.
			cStatusBVO := "0"

		elseIf cParecer ==	'1' //Autorizado

			//msgAlert("GUIA GERADA...")
			//Gera a nova guia do recurso, a função já realiza o tratamento para PEG, GUIA ou PROCEDIMENTO
			if (lOnline)
				aRetGui := PLS498CPG(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec)
			else
				MsAguarde({|| aRetGui := PLS498CPG (cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec)},;
				"", STR0119, .F./*.T.*/) //"Gerando nova movimentação..."
			endIf
			//Guarda o status aprovado
			if aRetGui[1]
				if nVlrRec > nVlrPag
					cStatus := "5" //Acatado parcial
					cStatusBVO := "1"
				else
					cStatus := "3" //Acatado Total
					cStatusBVO := "1"
				endIf
			else
				lRet := .F.
				cCritica := aRetGui[2]
			endIf

		else//Negado
			cStatus := "4"
			cStatusBVO := "1"
		endIf

		lRet := .T.
		lInclui := .F.

	elseIf cStatus $ "3" // Autorizado
		lRet := .F.

	endIf
endIf

if lRet

	//Se não for inclusão, posiciona no reg a alterar
	if !lInclui
		BVO->(MsSeek(xFilial("BVO")+cCodOpe+cCodLdp+cCodPeg+cNumero+cSequen+cSeqRec ))
	endIf

	Begin Transaction
	//Grava os dados do recurso de glosa
		PLRGGRVH(cSeqB4D, cObs, if(lInclui,nVlrRec,nVlrPag) , cCodPad, cCodPro,;
				cSequen, , , if(lInclui,"",cSeq),cCodOpe,;
				cCodLdp,cCodPeg,cNumero,nGlOpe,cTipRec != "I",;
				cParecer, cNumLotPr, cNumGuiPre, B4D->B4D_CODRDA,lInclui,;
				cJusRDA)

		if cTipRec == "I"
			//Grava o status do recurso na B4D e BDE
			dbSelectArea("B4E")
			B4E->(dbSetOrder(3))
			if B4E->(MsSeek(xFilial("B4E")+cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov+cSequen))
				B4E->(RecLock("B4E",.F.))
				B4E->B4E_STATUS  := cStatus
				B4E->B4E_SEQREC  := cSeq
				B4E->B4E_VLRREC  := nVlrRec
				if cParecer == "2"
					B4E->B4E_JUSOPE  := cObs //Replace(cObs
				endIf
				if cStatusBVO == "0"
					B4E->B4E_SLDREC  := nVlrRec
					if lInclui
						B4E->B4E_QTDIRP  := B4E->B4E_QTDIRP++
					endIf
				else
					B4E->B4E_SLDREC  := B4E->B4E_SLDREC - nVlrPag
				endIf
				B4E->B4E_VLRACA  += nVlrPag
				B4E->(MsUnlock())

				B4D->(RecLock("B4D",.F.))
				B4D->B4D_TOTACA += nVlrPag
				B4D->B4D_DATREC := dData
				//B4D->B4D_STATUS	:= cStatusB4D // atualizo o status depois do Begin tran
				B4D->B4D_SEQREC	:= cSeq
				B4D->(MsUnlock())
			endIf
		elseIf cTipRec $ "G,P"
			B4D->(RecLock("B4D",.F.))
			B4D->B4D_TOTACA += nVlrPag
			if lInclui
				B4D->B4D_QTDIRP := B4D->B4D_QTDIRP++
			endIf
			B4D->B4D_DATREC := dData
			B4D->(MsUnlock())
		endIf

	End Transaction
	// Atualizo o status da B4D apos as alterações nos itens
	PAtuStB4D(cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov, cTipRec, cSeqB4D, dData, cCodPeg)

	if !BVO->(Eof())
		PLS498EML (cStatus, BVO->(recno()))
	endIf

endIf

return {lRet,cCritica,BVO->BVO_SEQREC,cStatus,cCodCri, iif(BVO->(fieldPos("BVO_ENVXML")) > 0, BVO->BVO_ENVXML, '')}

/*/{Protheus.doc} ProxSeq
@description proxima sequencia	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
static function ProxSeq(cSeqB4D)
local cSeqRec := ""
default cSeqB4D := ""

//	PRÓXIMO NÚMERO DE SEQUÊNCIA DISPONÍVEL
BVO->(dbSetOrder(1))
if BVO->(MsSeek(xFilial("BVO") + cSeqB4D)) // existe sequência do recurso
	while !BVO->(EOF()) .AND. XFILIAL("B4D") + cSeqB4D == BVO->(BVO_FILIAL + BVO_SEQB4D)
		cSeqRec := BVO->BVO_SEQREC
		BVO->(DBSKIP())
	endDo
else
	cSeqRec := REPLICATE("0", len(BVO->BVO_SEQREC))
endIf

cSeqRec := Soma1(cSeqRec)


return cSeqRec

/*/{Protheus.doc} PLSATUGRID
@description Atualiza o grid da B4E	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
static function PLSATUGRID(oGrid, aDados, aCab)

local lRet 	:= .T.
local nPosSit := 0
local nPosImg := 0
local nI		:= 0

default aDados := {}

nPosSit := GDfieldPos("B4E_STATUS", aCab)
nPosImg := GDfieldPos("B4E_IMGSTA", aCab)
if nPosSit > 0 .AND. nPosImg > 0
	For nI:=1 to len(aDados)
		if aDados[nI][nPosSit] $ RECBRANCO + "," + SEMRECURSO
			aDados[nI][nPosImg] := "BR_BRANCO"

		elseIf aDados[nI][nPosSit] $ RECPROTOCO
			aDados[nI][nPosImg] := "BR_AMARELO"

		elseIf aDados[nI][nPosSit] $ RECANALISE
			aDados[nI][nPosImg] := "BR_LARANJA"

		elseIf aDados[nI][nPosSit] $ RECAUTORIZ
			aDados[nI][nPosImg] := "BR_VERDE"

		elseIf aDados[nI][nPosSit] $ RECNEGADO
			aDados[nI][nPosImg] := "BR_VERMELHO"

		elseIf aDados[nI][nPosSit] $ RECAUTPARC
			aDados[nI][nPosImg] := "BR_PRETO"
		endIf

	Next i
endIf
if valType(oGrid) <> 'U'
	oGrid:ForceRefresh()
endIf

return lRet

/*/{Protheus.doc} PLSA498VLD
@description Valida a gravaçao do parecer do Recurso de Glosa
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498VLD(lInclui, cObs, dData, dDtAn, dDtPar,cParecer,lReembolso, nVlrRec, nVlrAct)
local cCritica		:= ""
local lRet			:= .T.
local lenvEmail   := GetNewPar("MV_PLEMAIG",.T.)

default cObs		:= ""
default dData		:= StoD("")
default dDtAn		:= StoD("")
default dDtPar		:= StoD("")
default cParecer	:= "0"
default lReembolso  := .F.
default nVlrAct	:= 0

if cParecer <> "0"
	if msgYesNo(STR0120 + ' "' + iif (cParecer =="1", "Aprovado", "Negado") + '". ' + STR0121) //"O parecer informado foi"##"Confirma o parecer?"
		if cParecer != "2" .and. nVlrAct <=0
			cCritica := STR0122 //"O valor acatado deve ser maior que zero."
			lRet := .F.
		elseIf !lReembolso
			if lenvEmail
				if !msgYesNo(STR0123 + Chr(13) + Chr(10) +;
				  			  STR0124 + Chr(13) + Chr(10) +;
				  			  STR0125) //"Deseja enviar o email para o prestador informando o parecer?" ## "O email será tratado como um documento. Em caso de dúvida, cancele" ##" a operação e realize novamente a análise."

					cCritica := STR0126//"Operação cancelada pelo operador."
					lRet := .F.
				endIf
			endIf
		endIf
	else
		cCritica := STR0126//"Operação cancelada pelo operador."
		lRet := .F.
	endIf
endIf

if empty(cObs)
	cCritica := STR0127 //"Preencha o campo Observação."
	lRet := .F.
endIf
if empty(dDATA)
	cCritica := STR0128 // "Preencha o campo Data da Solicitação."
	lRet := .F.
endIf
if lInclui .AND. nVlrRec <= 0
	cCritica := STR0129 //"O valor recursado deve ser maior que Zero."
	lRet := .F.
endIf

//Se for a tela de análise valida os campos específicos.
if lRet .AND. !lInclui
	if empty(dDtAn)
		cCritica := STR0130 //"Preencha o campo Data de Análise."
		lRet := .F.
	endIf
	if lRet .AND. cParecer <> "0" .AND. empty(dDtPar)
		cCritica := STR0131 //"Preencha o campo Data do Parecer."
		lRet := .F.
	endIf

	if lRet .AND. dData > dDtAn
		cCritica := STR0132 + Chr(13) + Chr(10) + STR0133 //"A data de Análise deve ser maior ou igual a " ##"data da Solicitação"
		lRet := .F.
	endIf

	if lRet .AND. cParecer <> "0" .AND. dDtAn > dDtPar
		cCritica := STR0134 + Chr(13) + Chr(10) + STR0135 //"A data do Parecer deve ser maior ou igual a " ##"data de Análise"
		lRet := .F.
	endIf

	if lRet .AND. cParecer <> "0" .AND. dData > dDtPar
		cCritica := STR0136 + Chr(13) + Chr(10) +  STR0137//"A data do Parecer deve ser maior ou igual a "##"data da Solicitação"
		lRet := .F.
	endIf

	if lRet .AND. cParecer == "0" .AND. !empty(dDtPar)
		cCritica := STR0138 + Chr(13) + Chr(10) +;
					 STR0139 + Chr(13) + Chr(10) + ;
					 STR0140 //"A data do Parecer foi preenchida. "## "Informe um parecer ou remova a " ## "data informada."
		lRet := .F.
	endIf

endIf
if !empty(cCritica)
	msgAlert(cCritica)
endIf

return lRet

/*/{Protheus.doc} Pls498Bco
@description Banco de conhecimento dos itens
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function Pls498Bco(nOpc, cAlias)
default nOpc	:= 1
default cAlias	:= "B4D"
Ä
//Ativa o banco de conhecimento
Ä
lRet := MsDocument( cAlias, &(cAlias)->( recno() ) ,nOpc)

return lRet

/*/{Protheus.doc} PL498HIS
@description Exibe o Histórico do recurso	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PL498HIS(NREGB4E)
local nOpca		:= 0
local nI			:= 0
local nLarg		:= 0
local nAlt			:= 0
local nLeft		:= 0
local nTop			:= 0
local nBottom		:= 0
local oObs
local oMemo
local cChave	:= ""
local cObs		:= ""
local cTexto	:= ""
local oDlg
local oFontNum
local oFontAutor
local oFontTit
local oGet
local aPosObj	:= {}
local aObjects	:= {}
local aSize		:= {}
local aPGet		:= {}
local aInfo		:= {}
local aReg			:= {}
local aButton		:= {}
local aAlter		:= {}
local aBVOHeader	:= {}
local aBVOCols	:= {}
local aAcho		:= {}
local NUDADOS		:= 0
local bOK			:= {|| nOpca := 1,oDlg:End(),oDlg:End(),.F.  }
local bCancel		:= {|| oDlg:End()}

private oSay
private cCadastro:= STR0003  //"Autorização de reembolso"

DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-012 BOLD

default NREGB4E := 0


//Monta aCols e aHeader...                                                 

Store Header "BVO"  TO aBVOHeader For .T.

// Protecao primaria.
if NREGB4E == 0
	// Mensagem de alerta
	return(.f.)
endIf

// Posiciona o B4E
B4E->(dbGoto(NREGB4E))

// Protecao redundante.
if B4E->(Eof())
	// Mensagem de alerta
	return(.F.)
endIf

dbSelectArea("BVO")
BVO->(dbSetOrder(1))

if BVO->(MsSeek(xFilial("BVO")+B4E->(B4E_SEQB4D)) )

	Store COLS "BVO" TO aBVOCols FROM aBVOHeader while BVO->(BVO_FILIAL+BVO_SEQB4D) == xFilial("BVO")+B4E->(B4E_SEQB4D)

	
	//Ajusta tamanho dos objetos.                                              
	
	aSize := MsAdvSize()
	aadd( aObjects, { 010, 050, .T., .F. } )
	aadd( aObjects, { 010, 100, .T., .T. } )

	aInfo := { aSize[1],aSize[2],aSize[3],aSize[4], 5, 5 }
	aPosObj := MsObjSize( aInfo, aObjects )


	
	//Define Dialogo...                                                        
	
	DEFINE MSDIALOG oDlg TITLE "Recurso de Glosa" FROM aSize[7],0 To aSize[6],aSize[5] OF GetWnddefault() Pixel //"Recurso de Glosa"
	DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD

	
	//Monta Enchoice...                                                        
	
	aadd(aAcho,"B4E_OPEMOV")
	aadd(aAcho,"B4E_CODLDP")
	aadd(aAcho,"B4E_CODPEG")
	aadd(aAcho,"B4E_NUMAUT")
	aadd(aAcho,"B4E_VLRGLO")
	aadd(aAcho, "NOUSER")

	RegToMemory("B4E",.F.)

	Enchoice( "B4E", , 2, , , , aAcho, aPosObj[1], {}, , , , "AlwaysTrue()", oDlg)

	
	//Ajusta a posiçao e tamanho do Get
	
	nLarg 		:= aPosObj[2,4]*0.8
	nTop 		:= aPosObj[2,1]
	nLeft 		:= aPosObj[2,2]
	nBottom	:= aPosObj[2,3]

	oGet := MSNewGetDados():New(nTop, nLeft, nBottom, nLarg, /*[nStyle]*/, "AlwaysTrue()", "AlwaysTrue()", "" , {}, 0, 9999, "AlwaysTrue()", "AlwaysTrue()", "AlwaysTrue()", oDlg, aBVOHeader, aBVOCols, , "" )

	
	//Ajusta a posiçao e tamanho do MEMO
	
	nLeft += nLarg
	nLarg := aPosObj[2,4] * 0.19
	nBottom *= 0.80

	
	//Inicializa a variável do Memo
	
	cTexto := "Justificativa do prestador: " + BVO->BVO_JUSRDA + CRLF + CRLF + "Justificativa da operadora: " + BVO->BVO_JUSOPE

	
	//Cria o Memo
	
	@ nTop, nLeft Get oMemo Var cTexto Memo When .F. Size nLarg, nBottom Of oDlg Pixel

	
	//Seta a função para alterar dinâmicamente o Memo
	
	oGet:bChange  := {||PLBVOCNG(@cTexto, oMemo, oGet)}

	
	//Ativa o Dialogo...                                                       
	
	ACTIVATE MSDIALOG oDlg ON INIT eval({ || EnchoiceBar(oDlg,bOk,bCancel,.F.,aButton)  })
else
	msgAlert("Não existem recursos para este procedimento!")
endIf

return

/*/{Protheus.doc} PLBVOCNG
@description Exibe as observações no memo 	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
static function PLBVOCNG(cTexto, oObj, oGet)
local nPosRDA := GDfieldPos("BVO_JUSRDA",oGet:aHeader)
local nPosOPE := GDfieldPos("BVO_JUSOPE",oGet:aHeader)

if valType(oObj) <> 'U'
	cTexto := STR0141 + oGet:aCols[oGet:nAt][nPosRDA] + CRLF +;
				STR0142 + oGet:aCols[oGet:nAt][nPosOPE] //"Justificativa do prestador: "##"Justificativa da operadora: "
	oObj:Refresh()
endIf

return nil

/*/{Protheus.doc} PLSA498GUI
@description Gravação da Guia do Recurso de Glosa 	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSA498GUI(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec,lRecursada,;
					cCodOpeRC,cCodLdpRC,cCodPegRC,cNumeroRC,cOriMovRC)
local aHeader 	 := {}
local aCols   	 := {}
local aVetTrab	 := {}
local aRet    	 := {.F.,""}
local aRetGrv 	 := {}
local aDadBEA 	 := {}
local lRdaOK  	 := .F.
local cRet		 := ""
local lBlqMov 	 := .F.
local cRecBD5  	 := ""
local cRecBEA 	 := ""
local cChave	 := ""
local cCodUsr	 := ""
local cRCCodLDP	 := GetNewPar("MV_PLCLDRC","0010")
local cSQL
local cFilBD6    := xFilial("BD6")
local cFilB4D    := xFilial("B4D")
local cFilB4E    := xFilial("B4E")
local cFilBVO    := xFilial("BVO")
local cB4DName   := B4D->(retSqlName("B4D"))
local cB4EName   := B4D->(retSqlName("B4E"))
local cBVOName   := BVO->(retSqlName("BVO"))
local cFilBD5    := xFilial("BD5")
local cFilBD7    := xFilial("BD7")
local cBD5Name   := BD6->(retSqlName("BD5"))
local lCheckGui
local nForY
local nQtdPro
local dDatPro
local nForCpo

local aAreaBE4		:= BE4->(getArea())
local aAreaBD5		:= BD5->(getArea())
local aAreaBD6		:= BD6->(getArea())
local aAreaBD7		:= BD7->(getArea())
local aAreaBCI		:= BCI->(getArea())
local aRetRC 		:= {}

private aDadUsr 	:= {}
private aDadRda 	:= {}
private aRetAux 	:= {}

default cCodPad		:= ""
default cCodPro		:= ""
default cCodOpe		:= ""
default cCodLdp		:= ""
default cCodPeg		:= ""
default cNumero		:= ""
default cOriMov		:= ""
default cSequen		:= ""
default dDtPar		:= dDataBase
default lRecursada 	:= .F.
default cCodOpeRC	:= ""
default cCodLdpRC	:= ""
default cCodPegRC	:= ""
default cNumeroRC	:= ""
default cOriMovRC	:= ""
default cTipRec		:= ""
default lRecursada 	:= .F.

//alimenta variavel usada na PLSPOSGLO
setCTRVAr("PLSA498GUI")

if ! lRecursada

	if cTipRec == "I"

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

	else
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
			cSQL += "( B4D_STATUS = '3' OR B4D_STATUS = '5') "

	endIf

	PLSQuery(cSQL,"TrbB4DRC")
	
	if ! TrbB4DRC->(Eof())
	
	   lRecursada := .T.
	
	elseIf cTipRec == "I"
	
		TrbB4DRC->(dbCloseArea())
	
		//se pelo menos um evento desta [guia] ja foi recursado nao guia uma guia nova e sim somente o novo evento
		cSQL := "SELECT BVO_SEQREC, BVO_OPEMOV, BVO_CODLDP, BVO_CODPEG, BVO_NUMAUT FROM "+cBVOName+" WHERE "
		cSQL += "BVO_FILIAL = '"+cFilBVO+"' AND "
		cSQL += "BVO_OPEMOV = '"+cCodOpe+"' AND "
		cSQL += "BVO_CODLDP = '"+cCodLdp+"' AND "
		cSQL += "BVO_CODPEG = '"+cCodPeg+"' AND "
		cSQL += "BVO_NUMAUT = '"+cNumero+"' AND "
		cSQL += "BVO_VLRACA > 0  AND "
		cSQL += "D_E_L_E_T_ = ' '"

		PLSQuery(cSQL,"TrbB4DRC")

		if ! TrbB4DRC->(Eof())
	   		lRecursada := .T.
	   endIf
	   
	endIf
	
	TrbB4DRC->(dbCloseArea())

	if lRecursada //buscar a nova guia gerada pelo bd5_guiori
	
	   cSQL := "SELECT BD5_CODOPE, BD5_CODLDP, BD5_CODPEG, BD5_NUMERO,BD5_ORIMOV FROM "+cBD5Name+" WHERE "
	   cSQL += "BD5_FILIAL = '"+cFilBD5+"' AND "
	   cSQL += "BD5_GUIORI = '"+cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov+"' AND "
	   cSQL += "BD5_SITUAC = '1' AND BD5_FASE <> '4' AND "
	   cSQL += "D_E_L_E_T_ = ' ' "
	   
	   PLSQuery(cSQL,"TrbBD5RC")
	   
	   if TrbBD5RC->(Eof())
	   		lRecursada := .F.
	   else
		   cCodOpeRC  := TrbBD5RC->BD5_CODOPE
		   cCodLdpRC  := TrbBD5RC->BD5_CODLDP
		   cCodPegRC  := TrbBD5RC->BD5_CODPEG
		   cNumeroRC  := TrbBD5RC->BD5_NUMERO
		   cOriMovRC  := TrbBD5RC->BD5_ORIMOV
		endIf
		
	   TrbBD5RC->(dbCloseArea())
	   
	endIf
	
endIf

//Chave de busca da BD6
cChave := cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov+cSequen+cCodPad+cCodPro

cCodUsr := BD6->(BD6_CODOPE+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)

//Produto									
cCodPro := cCodPro+Space(16-len(cCodPro))

//Posiciona no codigo do procedimento...   
BR8->(dbSetOrder(1))
if ! BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro))
   
   aRet := {.F.,"2"}
   
   setCTRVAr("PLSA498GUI")
   
   return(aRet)
endIf

//Monta dados do usuario...
aDadUsr := PLSDADUSR(cCodUsr,"1",.F.,dDataBase,cCodPad,cCodPro)

if ! aDadUsr[1]
   aRet := {.F.,"3"}
   
   setCTRVAr("PLSA498GUI")
   
   return(aRet)
endIf

//Monta dados da rda...                                                    
aDadRDA := PLSDADRDA(BD6->BD6_CODOPE,BD6->BD6_CODRDA,"1",dDataBase,Subs(BD6->BD6_CODLOC,1,3),BD6->BD6_CODESP)

lRDAOK := aDadRda[1]

if ! lRDAOK
   PLSMOVCRI("3",{},aDadRDA[2])
   aRet := {.F.,"0"}
   
   setCTRVAr("PLSA498GUI")
   
   return(aRet)
endIf

//Monta calendario de pagamento...                                         
aRetAux := PLSXVLDCAL(BD6->BD6_DATPRO,BD6->BD6_CODOPE,.T.,"","")

if ! aRetAux[1]
   
   aRet := {.F.,"5"}
   
   setCTRVAr("PLSA498GUI")
   
   return(aRet)
   
endIf

nQtdPro := 1
dDatPro := BD6->BD6_DATPRO

if ! lRecursada

	//Monta o aHeader com os dados do item da consulta....                     
	SX3->(dbSetOrder(2))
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
	
	//Monta o aCols baseado no aHeader...                                      
	aadd(aCols,{cCodPad,cCodPro,BR8->BR8_DESCRI,nQtdPro,"001","1",aRetNiv[3],aRetNiv[4],nVlrAct,.F.})

	//Grava demais campos...                                                   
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
	    aadd(aDadBEA,{"BEA_local",	BD6->BD6_local})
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

	    aadd(aDadBEA,{"BE1_TIPPAC",	getNewPar("MV_PLSTPAA","05")})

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
	if BEA->(fieldPos("BEA_NUMATE")) > 0
	   aadd(aDadBEA, {"BEA_NUMATE",BD6->BD6_NUMATE} )
	endIf
	if BEA->(fieldPos("BEA_TIPPRE")) > 0
	   	aadd(aDadBEA,{"BEA_TIPPRE",iif(len(aDadRDA) >= 27, aDadRDA[27],'')})
	endIf
	    if  existBlock("PLMVMBEA")
		aDadBEA := execBlock("PLMVMBEA",.F.,.F.,{aDadBEA})
	endIf
	aadd(aDadBEA,{"BEA_GUIORI",cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov})

	//Chama a rotina de Gravação da guia											    
	aRetGrv := PLSA090Grv(aCols,aHeader,aDadBEA,K_Incluir,aVetTrab,{},cCodUsr,BD6->BD6_DATPRO,BD6->BD6_HORPRO,;
		   		   			 	 "1",aRetAux[4],aRetAux[5],"10",.F.,nil,nil,nil,.T.,nil,cRCCodLDP,nil,nil,nil,lBlqMov,;
		   		   			 	 /*lVeioComu*/,/*lNMudFase*/,/*cAliasIte*/,/*cAliasCri*/,/*lAjusta*/,/*lEvolu*/,/*aDadBE4*/,;
								/*lGerSenha*/,/*lWeb*/,/*aDadB43*/,/*aCabB43*/,/*aTrbB43*/,/*oBrwEven*/,/*lExcluiAte*/,/*oBrwB47*/,"BEA"/*cAliasCab*/,/*lReembolso*/,/*oBrwB46*/,;
		                    	/*oBrwB44*/,/*lIncNeg*/,/*cObsoleto*/,/*lSolicit*/,/*cTpGrv*/,/*aColsDF*/,/*aHeaderDF*/,/*aVetDF*/,/*aDaSenPro*/,/*lGuiHoRe*/,/*aMatBd6*/,;
		                    	/*aMatCom*/,/*lResInt*/,/*cAliasCmp*/,/*lOdontoWeb*/,/*cNumLib*/,/*cArqImp*/,/*lEvoSadt*/,/*cSituac*/,/*lProtoc*/,/*aPartic*/,/*aColsB4B*/,;
		                    	/*aHeaderB4B*/,/*aVetB4B*/,,.T./*lRecGlo*/)
    lCheckGui := .T.
    aRetRC := {BEA->BEA_OPEMOV,BEA->BEA_CODLDP,BEA->BEA_CODPEG,BEA->BEA_NUMGUI,BEA->BEA_ORIMOV}
else
    //incluir o evento (bd6) manualmente no processamento de contas para a guia que ja existe
   lCheckGui := .F.
   
   //BD5
   if cOriMovRC == "1" 
   
      BD5->(dbSetOrder(1))
      BD5->(MsSeek(xFilial("BD5")+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC))
   
      cOpeMov := BD5->BD5_OPEMOV
      cAnoAut := BD5->BD5_ANOAUT
      cMesAut := BD5->BD5_MESAUT
      cNumAut := BD5->BD5_NUMAUT
   
      BD5->(Reclock("BD5",.F.))
      BD5->BD5_FASE = "1"
      BD5->(MsUnLock())
   //BE4
   else 
   
      BE4->(dbSetOrder(1))
      if(BE4->(MsSeek(xFilial("BE4")+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC)))
	      cOpeMov := BE4->BE4_CODOPE
	      cAnoAut := BE4->BE4_ANOINT
	      cMesAut := BE4->BE4_MESINT
	      cNumAut := BE4->BE4_NUMINT
	      BE4->(Reclock("BE4",.F.))
	      BE4->BE4_FASE = "1"
	      BE4->(MsUnLock())
      endIf

   	endIf

   	aCpoNiv := PLSUpCpoNv(cCodPad,cCodPro,"BD6")

   	BD6->(dbSetOrder(1))
   	BD6->(MsSeek(xFilial("BD6")+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC+Replicate("Z",len(BD6->BD6_SEQUEN)),.T.))
   	BD6->(DbSkip(-1))

   	if BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC
      	cNewSeq := Soma1(BD6->BD6_SEQUEN)
   	else
      	cNewSeq := StrZero(1,len(BD6->BD6_SEQUEN))
   	endIf
 	BR8->( dbSetOrder(1) )
	BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )


 	BD6->( RecLock("BD6",.T.) )
	
	//Nivel
	
	For nForY := 1 To len(aCpoNiv)
		&(aCpoNiv[nForY,1]) := (aCpoNiv[nForY,2])
	Next

	cAliasPLS 	:= "BD5"
	aCposPad 	:= eval( { || dbSelectArea(cAliasPLS), DbStruct() })
	cCamposNao 	:= "BD6_VLRBPR,BD6_VLRACB, BD6_VLRMAN, BD6_VLRGLO, BD6_VLRPAG, BD6_VLTXPG, BD6_VLRBPF, BD6_VLRPF, BD6_PERCOP, "
	cCamposNao  += "BD6_VLRTAD,BD6_PERTAD,BD6_VLRTPF,BD6_ALIAPF,BD6_PERVIA"
	cCamposNao  += "BD6_CNPJED,BD6_VLRAPR,BD6_TPRDAE,BD6_QTDAPR,BD6_TIPUSR,BD6_RDAEDI,BD6_NOMEDI,BD6_TRDAED,BD6_RPEDI,BD6_ESPEDI"

	For nForCpo := 1 To len(aCposPad)
	
		cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
	
		if TYPE(cMacro) <> "U" .and. !(allTrim("BD6_"+Subs(aCposPad[nForCpo,1],5,10)) $ cCamposNao)
			cCampoOri := cAliasPLS+"->"+cAliasPLS+"_"+Subs(aCposPad[nForCpo,1],5,10)
			&(cMacro) := &(cCampoOri)
		endIf
		
	Next

	BD6->BD6_FILIAL := xFilial("BD6")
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
	BD6->BD6_VLRAPR := nVlrAct
	BD6->BD6_VALORI := nVlrAct * nQtdPro

	if ! empty(BD6->BD6_VIA) .and. BD6->BD6_VIA >= "1"
    	BD6->BD6_PROCCI := "1"
   	endIf

	BD6->BD6_DATPRO := dDatPro
	
	//usuario
	BD6->BD6_OPEORI := BA1->BA1_OPEORI
	BD6->BD6_MATANT := BA1->BA1_MATANT
	BD6->BD6_CODPLA := BA3->BA3_CODPLA
	
	BD6->BD6_MODCOB := aDadUsr[48]
	BD6->BD6_TIPUSR := iIf( len(aDadUsr) >= 90, aDadUsr[90], "")
	BD6->BD6_INTERC := iIf( len(aDadUsr) >= 91, aDadUsr[91], "")
	BD6->BD6_TIPINT := aDadUsr[43]

	BD6->BD6_STATUS := "1"
	BD6->BD6_TPGRV  := "1"
	BD6->BD6_CODLOC := BD5->BD5_CODLOC
	BD6->BD6_VERCON := BD5->BD5_VERCON
	BD6->BD6_VERSUB := BD5->BD5_VERSUB
	BD6->BD6_TIPGUI := "10"
	BD6->BD6_GUIORI := cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov

	//Complemento
	BD6->BD6_INCAUT := '1'
	BD6->BD6_STATUS := "1"
	BD6->BD6_CHVNIV := ""
	BD6->BD6_NIVAUT := ""
	

	//Retorna tabela
	aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
						 BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_local),;
						 BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"2","1")

	if aCodTab[1]
		BD6->BD6_CODTAB := aCodTab[3]
		BD6->BD6_ALIATB := aCodTab[4]
	endIf
	
	BD6->( MsUnLock() )
	
	nRecBD6 := BD6->(recno())
	
	cAlias := "BD5"
	
	cTipGui := &(cAlias+'->'+cAlias+"_TIPGUI")

	BD6->(dbSetOrder(1))
    BD6->(MsSeek(cFilBD6+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC))
    while ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == cFilBD6+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC
          BD6->(RecLock("BD6",.F.))
          BD6->BD6_FASE = "1"
          BD6->(MsUnLock())
    BD6->(DbSkip())
    endDo

    BD7->(dbSetOrder(1))
    BD7->(MsSeek(cFilBD7+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC))
    while ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV) == cFilBD7+cCodOpeRC+cCodLdpRC+cCodPegRC+cNumeroRC+cOriMovRC
          BD7->(RecLock("BD7",.F.))
          BD7->BD7_FASE = "1"
          BD7->(MsUnLock())
    BD7->(DbSkip())
    endDo

	//Complemento do evento
	BD6->(dbGoto(nRecBD6))

	aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO,cTipGui,,,,,,,,)

	PLS720IBD7('',BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
				BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_local),"1",BD6->BD6_SEQUEN,;
				cOriMovRC,"10",BD6->BD6_DATPRO,nil,aCompo,nil,nil,nil,nil,nil,nil,,,,,aCompo,,,lRecursada)

    PLSA500FAS("BD5",BD5->(recno()),5,nil,.F.,.F.,.T.)

   aRetRC 	:= {BD5->BD5_CODOPE,BD5->BD5_CODLDP,BD5->BD5_CODPEG,BD5->BD5_NUMERO,BD5->BD5_ORIMOV}
   aRetGRV 	:= {.T.,BD5->BD5_CODOPE,BD5->BD5_ANOAUT,BD5->BD5_MESAUT,BD5->BD5_NUMERO,.T.}

endIf

if lCheckGui

	//Verifica o processo de gravacao											 
	if aRetGrv[1]

	   BEA->( dbSetOrder(1) )//BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
	   if !BEA->( MsSeek(xFilial("BEA")+aRetGrv[2]+aRetGrv[3]+aRetGrv[4]+aRetGrv[5]) )

	      msgAlert( 'Base inconsistente, favor verificar a chave (BEA)'+':'+aRetGrv[2]+aRetGrv[3]+aRetGrv[4]+aRetGrv[5] )  //'Base inconsistente, favor verificar a chave (BEA)'
	      
	      aRet := {.F.,"0"}
	      
	      setCTRVAr("PLSA498GUI")
	      
	      return(aRet)

	   else

		  BD5->( dbSetOrder(1) ) //BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_NUMERO + BD5_SITUAC + BD5_FASE + dtos(BD5_DATPRO) + BD5_OPERDA + BD5_CODRDA
		  if !BD5->( MsSeek(xFilial("BD5")+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI) ) )

	 	      msgAlert( 'Base inconsistente, favor verificar a chave (BD5)'+':'+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI) )//'Base inconsistente, favor verificar a chave (BD5)'
	    	  
	    	  aRet := {.F.,"0"}
	    	  
	    	  setCTRVAr("PLSA498GUI")
	    	  
		      return(aRet)

		  endIf
	   endIf

	else
	   
	   aRet := {.F.,"6"}
	   
	   setCTRVAr("PLSA498GUI")
	   
	   return(aRet)
	endIf

endIf

cRet := BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO)

//aRet
if !empty(cRecBD5) .And. !empty(cRecBEA)
	aRet := { .T. , cRet,cRecBD5,cRecBEA, aRetGrv, aRetRC }
else
	aRet := { .T. , cRet,       ,       , aRetGrv, aRetRC }
endIf

restArea(aAreaBE4)
restArea(aAreaBD5)
restArea(aAreaBD6)
restArea(aAreaBD7)
restArea(aAreaBCI)

setCTRVAr("PLSA498GUI")

return(aRet)


/*/{Protheus.doc} PLS498CPG
@description Cria a guia de recurso de glosa		
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLS498CPG (cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec)
local aRetGui 	:= {.F.,""}
local cChave		:= ""
local cChaveGui	:= ""
local cAlias		:= ""

default cNumero	:= ""

dbSelectArea("BCI")
dbSelectArea("BD5")
dbSelectArea("BD6")
dbSelectArea("BE4")
dbSelectArea("BEA")

BEA->(dbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
BCI->(dbSetOrder(1)) //BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG+BCI_FASE+BCI_SITUAC
BD5->(dbSetOrder(1)) //BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_SITUAC+BD5_FASE+dtos(BD5_DATPRO)+BD5_OPERDA+BD5_CODRDA
BD6->(dbSetOrder(1)) //BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
BE4->(dbSetOrder(13)) //BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_SITUAC+BE4_FASE
//Inicio a copia da peg
if BCI->(MsSeek(xFilial("BCI")+cCodOpe+cCodLdp+cCodPeg))////BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG+BCI_FASE+BCI_SITUAC
	if BCI->BCI_TIPGUI $ "03,05"
		cAlias := "BE4"
	elseIf BCI->BCI_TIPGUI $ "04"
		cAlias := "BD5"
	else
		cAlias := "BD5"
	endIf
endIf
if cTipRec=="P"
	cChave := xFilial(cAlias)+ cCodOpe+cCodLdp+cCodPeg
	if &(cAlias)->(MsSeek(cChave))
		cChaveGui := xFilial(cAlias) + &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG)")
		if !BCI->(Eof())
			lRecursada := .F.
			//Variaveis que guardam a guia de origem
			cCodOpeRC := &(cAlias+"->"+cAlias+"_OPEMOV")
			cCodLdpRC := &(cAlias+"->"+cAlias+"_CODLDP")
			cCodPegRC := &(cAlias+"->"+cAlias+"_CODPEG")
			cNumeroRC := &(cAlias+"->"+cAlias+"_ORIMOV")
			cOriMovRC := iif(cAlias == "BE4",&(cAlias+"->"+cAlias+"_NUMINT"),&(cAlias+"->"+cAlias+"_NUMERO"))

			if BD6->(MsSeek(cChaveGui))
				while !BD6->(Eof()) .AND. xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG) ==;
											cChaveGui

						if cNumero <> BD6->BD6_NUMERO
							lRecursada := .F.
						endIf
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
						if aRetGui[1]
							if aRetGui[5][1]
								lRecursada := .T.
								//Posiciona na guia
								BEA->(dbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
								if BEA->(MsSeek(xFilial("BEA")+aRetGui[6][1]+aRetGui[6][2]+aRetGui[6][3]+aRetGui[6][4]+aRetGui[6][5] ))
									//Atualiza BVO
									cCodOpeRC := BEA->BEA_OPEMOV
									cCodLdpRC := BEA->BEA_CODLDP
									cCodPegRC := BEA->BEA_CODPEG
									cNumeroRC := BEA->BEA_NUMGUI
									cOriMovRC := BEA->BEA_ORIMOV
								endIf
							endIf
						else
							aRetGui[2] := STR0143 //"Dados inconsistentes para a geração da guia. O processo não pode ser concluído"
							return aRetGui
						endIf
					BD6->(DbSkip())
				endDo
			endIf
		endIf
	else
		aRetGui[2] := STR0143 //"Dados inconsistentes para a geração da guia. O processo não pode ser concluído"
		return aRetGui
	endIf

elseIf cTipRec=="G"

	lRecursada := .F.
	//Variaveis que guardam a guia de origem
	cCodOpeRC := cCodOpe
	cCodLdpRC := cCodLdp
	cCodPegRC := cCodPeg
	cNumeroRC := cNumero
	cOriMovRC := cOriMov

	cChaveGui := xFilial(cAlias) + cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov
	cChave := BCI->(BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)
	if BD6->(MsSeek(cChaveGui))
		while !BD6->(Eof()) .AND. xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) ==;
									cChaveGui

				aRetGui := PLSA498GUI(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,BD6->BD6_SEQUEN,;
										BD6->BD6_CODPAD,BD6->BD6_CODPRO,dDtPar,/*nVlrAct*/BD6->BD6_VLRGLO,cTipRec, lRecursada,;
										cCodOpeRC,cCodLdpRC,cCodPegRC,cNumeroRC,cOriMovRC)

				//Posiciona na guia
				if aRetGui[1]
					if aRetGui[5][1]
						lRecursada := .T.
						//Posiciona na guia
						BEA->(dbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
						if BEA->(MsSeek(xFilial("BEA")+aRetGui[6][1]+aRetGui[6][2]+aRetGui[6][3]+aRetGui[6][4]+aRetGui[6][5] ))
							//Atualiza BVO
							cCodOpeRC := BEA->BEA_OPEMOV
							cCodLdpRC := BEA->BEA_CODLDP
							cCodPegRC := BEA->BEA_CODPEG
							cNumeroRC := BEA->BEA_NUMGUI
							cOriMovRC := BEA->BEA_ORIMOV
						endIf
					endIf
				else
					aRetGui[2] := STR0143 //"Dados inconsistentes para a geração da guia. O processo não pode ser concluído"
					return aRetGui
				endIf
			BD6->(DbSkip())
		endDo
	else
		aRetGui[2] := STR0143//"Dados inconsistentes para a geração da guia. O processo não pode ser concluído"
		return aRetGui
	endIf
else

	if BD6->(MsSeek(xFilial("BD6")+cCodOpe+cCodLdp+cCodPeg+cNumero+cOriMov+cSequen+cCodPad+cCodPro))
		aRetGui := PLSA498GUI(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,;
							cCodPad,cCodPro,dDtPar,nVlrAct,cTipRec, .F.,;
							/*cCodOpeRC*/,/*cCodLdpRC*/,/*cCodPegRC*/,/*cNumeroRC*/,/*cOriMovRC*/)
	endIf
	if aRetGui[1]
		//Verifica se a guia foi gerada
		if aRetGui[5][1]
			//Posiciona na guia
			BEA->(dbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
			if BEA->(MsSeek(xFilial("BEA")+aRetGui[6][1]+aRetGui[6][2]+aRetGui[6][3]+aRetGui[6][4]+aRetGui[6][5] ))
				//Atualiza BVO
				cCodOpeRC := BEA->BEA_OPEMOV
				cCodLdpRC := BEA->BEA_CODLDP
				cCodPegRC := BEA->BEA_CODPEG
				cNumeroRC := BEA->BEA_NUMGUI
				cOriMovRC := BEA->BEA_ORIMOV
			endIf
		else
			msgAlert(STR0144) //"A guia não pode ser gerada."
		endIf
	else
		aRetGui[2] := STR0143 //"Dados inconsistentes para a geração da guia. O processo não pode ser concluído"
		return aRetGui
	endIf
endIf


msgInfo("Peg  Número     : "+cCodPegRC+Chr(13)+"Guia Gerada nr.:  "+cNumeroRC+Chr(13)+"Guia Número     : "+cNumeroRC+Chr(13)+ "local Digitação : "+cCodLdpRC+Chr(13))


return aRetGui

/*/{Protheus.doc} PLS498EML
@description Realiza o envio de email		
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLS498EML(cStatus, nRegBVO, lPortal)

local cRemet		:= ""
local cDestino	:= ""
local cAssunto	:= "Recurso de Glosa nº "

local cBody		:= ""
local cNome		:= ""

local nTentat 	:= 0
local lenviado	:= .T.

local cSMTPServer := GetNewPar("MV_RelseRV","")
local cAccount    := GetNewPar("MV_RELFROM","")
local cPassword   := GetNewPar("MV_RELPSW" ,"")
local lenvEmail   := GetNewPar("MV_PLEMAIG",.T.)
default cStatus	:= ""
default nRegBVO	:= 0
default lPortal	:= .F.

if nRegBVO > 0
	//Posiciona na tabela de Recurso de Glosa
	BVO->(dbGoto(nRegBVO))
	cRec := BVO->BVO_NGLOPE
	cAssunto += cRec + " Seq. " + BVO->BVO_SEQREC
	dbSelectArea("B4D")
	dbSetOrder(6)
	B4D->(MsSeek(xFilial("B4D")+BVO->BVO_SEQB4D) )

	//Posiciona na tabela de RDA
	//e retonar o email do prestador
	dbSelectArea("BAU")
	dbSetOrder(1)
	if BAU->(MsSeek(xFilial("BAU")+B4D->B4D_CODRDA) )
		cNome :=	allTrim(BAU->BAU_NOME)
		cDestino := allTrim(BAU->BAU_EMAIL)
	endIf
	//Posiciona na tabela da Operadora
	//e retorna o email da operadora
	dbSelectArea("BA0")
	dbSetOrder(1)
	if BA0->(MsSeek(xFilial("BA0")+ PlsIntPad()) )
		cRemet := allTrim(BA0->BA0_EMAIL)
	endIf
	if lenvEmail
		if cDestino <> ""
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

			if !empty(BVO->BVO_DESPRO)
				cBody += STR0153 + allTrim(BVO->BVO_DESPRO) + " <br> " //"Item: "
			endIf
			cBody += STR0154 //"<br>Observações:<br>"
			cBody += "<pre>" + STR0141 + BVO->BVO_JUSRDA + CRLF + STR0142 + BVO->BVO_JUSOPE + "</pre>" //"Justificativa do prestador: " ##"Justificativa da operadora: "
			aCposEDataWF := {{"TEXTO",cBody}}
			PlsWFProc( "000001", STR0155 , cAssunto, "", cDestino,"" ,getNewPar("MV_RSPCMAIL","") ,"\workflow\WfRecGloPadrao.htm" , aCposEDataWF , , ) //"WF - Recurso de glosa"
		else
			if !lPortal
				msgAlert(STR0156 + Chr(13) + Chr(10) + STR0157) //"Não foi possível enviar o e-mail. " ## "Verifique se a operadora e o prestador possuem emails válidos!"
			else
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', STR0156 + Chr(13) + Chr(10) + STR0157 + " [" + cNome + "]" , 0, 0, {})//"Não foi possível enviar o e-mail. " ## "Verifique se a operadora e o prestador possuem emails válidos!"
			endIf
		endIf
	endIf
endIf
return lenviado

/*/{Protheus.doc} PLSA498REE
@description Gravação da Guia do Recurso de Glosa 		
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PL498REE(NREGB4E)

default NREGB4E := 0

if NREGB4E > 0
	// Posiciona o BD6
	B4E->(dbGoto(NREGB4E))

	//Posiciona BVO
	dbSelectArea("BVO")
	BVO->(dbSetOrder(2))
	if BVO->(MsSeek(xFilial("BVO")+B4E->(B4E_OPEMOV+B4E_CODLDP+B4E_CODPEG+B4E_NUMAUT+B4E_SEQUEN+B4E_SEQREC)) )
		PLS498EML(B4E->B4E_STATUS, BVO->(recno()) )
		msgAlert(STR0159) //"O email será reenviado pelo processo de Workflow."
	endIf
endIf

return

/*/{Protheus.doc} VldGlosa
@description Valida glosa	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
static function VldGlosa(nVlrGlo, nVlrAct)
lRet := .T.

if nVlrAct > nVlrGlo
	msgAlert(STR0160) //"O valor do recurso não pode ser maior que o valor já recursado."
	lRet := .F.
endIf

return (lRet)

/*/{Protheus.doc} PL498CarCr
@description Carrega as criticas  	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PL498CarCr()

CheckHLP("PPL498SEG01",,,) //"Os campos referentes à segmentação"##"não estão configurados"##"corretamente"
CheckHLP("SPL498SEG01",,,)//"Verifique a segmentação referente ao"##"produto do beneficiário, acesse a rotina" ##"segmentação e efetue a configuração"

CheckHLP("PPL498SEG02",,,) //"O beneficiário não possui plano"##"odontológico ou medicinal"
CheckHLP("SPL498SEG02",,,)//"Verifique a segmentação do produto"##"do beneficiário"

return

/*/{Protheus.doc} PL498MANT
Ajusta valores na analise de critica
@type function
@author PLS TEAM
@since 24/07/13
@version 1.0
/*/
function PL498MANT(cTp)
local aAreaBD6 		:= {}
local nRet  		:= 0
local nPrTxPg		:= 0
local nVlrBase		:= 0
local nVlrBaseTX	:= 0
local lTaxa			:= .f. 
local lBD6Found		:= .t.
local lBD6_PRTXPG 	:= BD6->(fieldPos("BD6_PRTXPG")) > 0

//preciso saber se tem percentual de taxa e nao e guia PTU
if lBD6_PRTXPG

	if xFilial('BDX') + M->(BDX_CODOPE + BDX_CODLDP + BDX_CODPEG + BDX_NUMERO + BDX_ORIMOV + BDX_SEQUEN + BDX_CODPAD + BDX_CODPRO) !=;
	   BD6->(BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_SEQUEN + BD6_CODPAD + BD6_CODPRO) 
		
		aAreaBD6 := BD6->(getArea())
		
		BD6->(dbSetOrder(1)) //BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
		lBD6Found := BD6->( msSeek( xFilial("BD6") + M->(BDX_CODOPE + BDX_CODLDP + BDX_CODPEG + BDX_NUMERO + BDX_ORIMOV + BDX_SEQUEN + BDX_CODPAD + BDX_CODPRO)))
		 
	endIf
	
	if lBD6Found
		nPrTxPg 	:= BD6->BD6_PRTXPG
	endIf
		
	if len(aAreaBD6) > 0
		BD6->(restArea(aAreaBD6))
	endIf	
	
endIf	

nVlrBase 	:= ( BDX->BDX_VLRMAN + BDX->BDX_VLRGLO )
nVlrBaseTx 	:= ( BDX->BDX_VLTXPG + BDX->BDX_VLRGTX )

if cTp $ '1,2'
	
	//Gatilho campo BDX_ACAO //BDX_PERGLO
	if cTp == '1' 

		M->BDX_ACAOTX := M->BDX_ACAO

		//1=Glosar; 2=Reconsiderar;
		if empty(M->BDX_ACAO) .or. M->BDX_ACAO == "1"
		
			If EmpTy(BDX->BDX_PERGLO)
				nRet 		  := 100
			Else
				nRet 		  := BDX->BDX_PERGLO
			EndIf
			
			If empTy(BDX->BDX_VLRGLO)
				M->BDX_VLRGLO := nRet * BDX->BDX_VLRMAN / 100
			else
				M->BDX_VLRGLO := BDX->BDX_VLRGLO
			endIf

			M->BDX_PERGTX := BDX->BDX_PERGTX
			M->BDX_VLTXPG := BDX->BDX_VLTXPG
			M->BDX_VLRGTX := BDX->BDX_VLRGTX
			
		else
		
			nRet 		  := 100
			M->BDX_VLRMAN := nVlrBase
			M->BDX_VLRGLO := 0

			M->BDX_PERGTX := 100
			M->BDX_VLTXPG := nVlrBaseTx
			M->BDX_VLRGTX := 0

		endIf
			
	//Gatilho campo BDX_ACAOTX //BDX_PERGTX
	elseIf cTp == '2'
		
		lTaxa := .t.
		
		//1=Glosar Tx; 2=Reconsiderar Tx
		if empty(M->BDX_ACAOTX) .or. M->BDX_ACAOTX == "1"

			nRet 		  := BDX->BDX_PERGTX
			M->BDX_VLTXPG := BDX->BDX_VLTXPG
			M->BDX_VLRGTX := BDX->BDX_VLRGTX
			
		else
		
			nRet 		  := 100
			M->BDX_VLTXPG := (BDX->BDX_VLTXPG + BDX->BDX_VLRGTX)
			M->BDX_VLRGTX := 0
			  
		endIf
		
	endIf
	
endIf

//Atencao:
//Reconsiderar - E possivel aumentar o valor da glosa ou diminir.  
//Glosar - Vai glosar o valor 100%
//Os percentuais da funcionalidade reconsiderar sao apenas informativos
//Ex.: 100% reconsidera nao glosa nada. valor de glosa ZERO
//	   10%  reconsiderar paga 10% e glosa 90% do valor 
//     O percentual em tela sera 10% mais ao gravar deve ser ajustado para seguir o padrao de glosa
//     sera ajustado para 90% glosado.  

//gatilho do campo BDX_PERGLO para BDX_VLRGLO	
if cTp == '3'
	
	nRet 			:= ( nVlrBase * M->BDX_PERGLO ) / 100 //BDX_VLRGLO
	M->BDX_VLRGLO 	:= nRet
	
//gatilho do campo BDX_VLRGLO para BDX_PERGLO
elseIf cTp == '4'
	
	nRet := round( ( M->BDX_VLRGLO / nVlrBase ) * 100, 2) //BDX_PERGLO
	 
//gatilho do campo BDX_PERGTX para BDX_VLRGTX	
elseIf cTp == '5' 

	lTaxa 		  := .t.
	nRet		  := ( nVlrBaseTx * M->BDX_PERGTX ) / 100 	
	M->BDX_VLRGTX := nRet
	
	
//gatilho do campo BDX_VLRGTX para BDX_PERGTX 	
elseIf cTp == '6' 

	lTaxa 	:= .t.
	nRet	:= round ( ( M->BDX_VLRGTX / nVlrBaseTx ) * 100, 2)
	
endIf

//se nao for referente a taxa de pagamento ajusta o valor + percentual
if ! lTaxa
	
	M->BDX_VLRMAN := (nVlrBase - round(M->BDX_VLRGLO, 2) )
	
	//conforme mudanca do  BDX_VLRGLO ou BDX_PERGLO ajusta valor,glosa e percentual da taxa de pagamento
	if nPrTxPg > 0
	
		//novo valor de glosa
		if M->BDX_ACAOTX == '1'

			//novo valor
			M->BDX_VLTXPG := (M->BDX_VLRMAN * nPrTxPg) / 100
			M->BDX_VLRGTX := ( nVlrBaseTx - M->BDX_VLTXPG )
		
			//novo percentual de glosa
			if M->BDX_VLRGTX > 0
				M->BDX_PERGTX := ( M->BDX_VLRGTX / nVlrBaseTx ) * 100
			endIf
			
		endIf		
		
	endIf

//somente taxa	
else
	//manipulando BDX_PERGTX ou BDX_VLRGTX 
	if  cTp $ '5,6'
		M->BDX_VLTXPG := nVlrBaseTx - M->BDX_VLRGTX
	endIf
endIf

//valor de pagamento bruto	
M->BDX_VLRPAG := M->BDX_VLRMAN + M->BDX_VLTXPG	

return(nRet)

/*/{Protheus.doc} PL498BLO
Bloqueio
@type function
@author PLS TEAM
@since 24/07/13
@version 1.0
/*/
function PL498BLO()

if (Posicione("BAU",1,xFilial("BAU")+M->BD7_CODRDA,"BAU_DATBLO")) <> CTOD("")
	msgInfo(STR0068)
	return(.F.)
else
	return(.T.)
endIf
return()

/*/{Protheus.doc} PAtuStB4D
@description Atualizo o status atual do Recurso de Glosa de acordo com s itens   	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PAtuStB4D(cChaveB4E, CTipRec, cSequenB4D, dDatRec, cCodPeg)
local aArea 	:= getArea()
local nAna		:= 0
local nAcaPar	:= 0
local nNeg		:= 0
local nApr		:= 0
local nSem 		:= 0
local nProt		:= 0
local nSemRec	:= 0
local nRec		:= 0
local cStatusB4D:= ""
local cSeqB4D	:= ""
local lAchou 	:= .T.

default cTipRec 	:= "I"
default cSequenB4D 	:= ""
default dDatRec 	:= stod("")

B4D->(dbSelectArea("B4D"))
if (cTipRec == "P" .or. cTipRec == "G")
	B4D->(dbSetOrder(6))
	if B4D->(MsSeek(xFilial("B4D")+cSequenB4D))
		B4D->(RecLock("B4D",.F.))
			B4D->B4D_STATUS	:= RECPROTOCO
			B4D->B4D_DATREC := dDatRec
		B4D->(MsUnlock())
	endIf
else

	B4E->(dbSelectArea("B4E"))
	B4E->(dbSetOrder(3))
	if B4E->(MsSeek(xFilial("B4E")+cChaveB4E))
		cSeqB4D := B4E->B4E_SEQB4D
		//Verifica se deve atualizar a B4D
		//Analisa se todos os itens estão finalizados
		while !B4E->(EOF()) .AND. B4E->(B4E_FILIAL+B4E_OPEMOV+B4E_CODLDP+B4E_CODPEG+B4E_NUMAUT+B4E_ORIMOV) ==;
	 								xFilial("B4E")+cChaveB4E
	 								
			if B4E->B4E_STATUS = RECBRANCO .OR. B4E->B4E_STATUS = SEMRECURSO
				nSemRec++
			elseIf B4E->B4E_STATUS == RECPROTOCO
				nProt++
			elseIf B4E->B4E_STATUS == RECANALISE
				nAna++
			elseIf B4E->B4E_STATUS == RECAUTPARC
				nAcaPar++
			elseIf B4E->B4E_STATUS == RECNEGADO
				nNeg++
			elseIf B4E->B4E_STATUS == RECAUTORIZ
				nApr++
			endIf

			nRec++
			B4E->(DbSkip())
		endDo

		If  nProt == nRec
			cStatusB4D := RECPROTOCO
		ElseIf nAna + nProt > 0 
		    cStatusB4D := RECANALISE
		elseIf nNeg == nRec
			cStatusB4D := RECNEGADO
		elseIf nSemRec + nNeg == nRec
			cStatusB4D := SEMRECURSO
		elseIf nApr == nRec
			cStatusB4D := RECAUTORIZ
		elseIf nAcaPar > 0 .OR. nApr > 0
			cStatusB4D := RECAUTPARC
		else
			cStatusB4D := RECANALISE
		endIf

		B4D->(dbSetOrder(6))
		if B4D->(MsSeek(xFilial("B4D")+cSeqB4D))
			B4D->(RecLock("B4D",.F.))
				B4D->B4D_STATUS	:= cStatusB4D // atualizo o status depois do Begin tran
				B4D->B4D_DATREC := dDatRec
			B4D->(MsUnlock())
		endIf
	endIf
endIf

restArea(aArea)
return()

/*/{Protheus.doc} PLSCheckAll
Marcar/Desmarcar todos os CheckBox de Guias
@type function
@author PLS TEAM
@since 15.08.02
@version 1.0
/*/
function PLSCheckAll(aChk, lAllCheck, aCdCores)
local n 	:= 1

lAllCheck := !lAllCheck

for n := 1 to len(aCdCores)
	&('lChk' + strZero(n,2)) := lAllCheck
next

for n := 1 to len(aChk)
	aChk[n]:refresh()
next

return(nil)

/*/{Protheus.doc} PLSDIARET
@description Retorna os dias Retroativos de uma RDA e a permissão de Digitação das guias no Portal 	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PLSDIARET(cCodInt,cCodRda,cCodloc,ccUsr,dDatAtd)
local aArea		:= getArea()
local cRet			:= ""
local dDataLim	:= CTOD("")

BSO->(dbSetOrder(1)) //BSO_FILIAL, BSO_CODUSR, BSO_CODIGO, BSO_CODLOC, BSO_CODINT
if BSO->(MsSeek(xFilial("BSO")+ccUsr+cCodRda+cCodloc+cCodInt))

	if BSO->BSO_GUIRET = '1'

		//Calcula a data retroativa limite para digitação da guia no portal
		SET CENTURY ON
		dDataLim := DaySub(dDataBase, BSO->BSO_DIARET)
		if (dDataLim > (CtoD(dDatAtd)) )
			cRet := "false|Data de Atendimento é anterior ao limite de dias permitido para digitação de guias do Prestador."
		elseIf (CtoD(dDatAtd) > dDatabase)
			cRet:= "false|Data de Atendimento inserida é maior que a data atual!"
		else
			cRet := DTOC(dDataLim)
			SET CENTURY OFF
		endIf
	else
		cRet := "false|Sem permissão para digitar guias para esse prestador"
	endIf
endIf

restArea(aArea)

return(cRet)

/*/{Protheus.doc} PLBAXINTSXB
@description Executa a consulta padrao (Especialidades)	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PL498BAXSXB()
local cSql 		:= ""
local lRet 		:= .f.
local aHeader 	:= {}
local aIndices 	:= {}
local oConsulta := nil
local aArea 	:= getArea()

//Monta a query da consulta padrao
cSql := " SELECT BAX_CODESP, BAQ_DESCRI "
cSql += "   FROM " + retSqlName("BAX") + " BAX, " + retSqlName("BAQ") + " BAQ "
cSql += "  WHERE BAX.BAX_FILIAL = '" + xFilial('BAX') + "' "
cSql += "    AND BAX_CODIGO = '" + M->BD5_CODRDA + "' "
cSql += "    AND BAX_CODINT = '" + M->BD5_OPERDA + "' "
cSql += "    AND BAX_CODLOC = '" + subStr(M->BD5_LOCATE,1,3) + "' "
cSql += "    AND BAX.D_E_L_E_T_ = ' ' "
cSql += "    AND BAQ.BAQ_FILIAL = '" + xFilial('BAQ') + "' "
cSql += "    AND BAQ_CODINT = BAX_CODINT "
cSql += "    AND BAQ_CODESP = BAX_CODESP "
cSql += "    AND BAQ.D_E_L_E_T_ = ' ' "

cSql := changeQuery(cSql)

//Monta a aHeader da consulta
SX3->(dbSetOrder(2))
if SX3->(msSeek("BAX_CODESP", .F.))
	SX3->(aadd(aHeader, {X3_TITULO, 'BAX_CODESP', X3_PICTURE, X3_TAMANHO, X3_DECIMAL, "AlwaysTrue()", X3_USADO, "C", "", "V"}))
	SX3->(aadd(aIndices, {"BAX_CODESP", X3_TITULO}))
endIf

if SX3->(msSeek("BAQ_DESCRI", .F.))
	SX3->(aadd(aHeader, {X3_TITULO, 'BAQ_DESCRI', X3_PICTURE, X3_TAMANHO, X3_DECIMAL, "AlwaysTrue()", X3_USADO, "C", "", "V"}))
endIf

//Monta a consulta padrao
oConsulta:=PlsIntSxb():New()
oConsulta:cTitle := "Especialidades" //Titulo da Consulta
oConsulta:cQuery := cSql             //Query dos dados a serem apresentados
oConsulta:aIndex := aIndices         //Indices disponiveis (deve usar os mesmos campos da query)
oConsulta:aHeader := aHeader         //Header da grid presente consulta (deve usar os mesmos campos da query)
oConsulta:areturn := {'BAX_CODESP'}  //Campos de retorno da consulta (deve usar os mesmos campos da query)
oConsulta:lDataBaseRM := .T.         //Indica se a query eh executada na base do protheus ou da RM
oConsulta:show()

//Coleta o retorno
if len(oConsulta:aRetSXB) > 0
	VAR_IXB := oConsulta:aRetSXB[1]
	lRet :=.t.
endIf
restArea(aArea)

return lRet

/*/{Protheus.doc} PL498fil
@description AP Filtra a Mbrowse das PEGS 	
@author PLSTEAM
@since 14.04.2012
@version P12
/*/
function PL498fil()
local cFiltroBCI:=""
local lFiltroAd  := .F.
local lFiltroAd2 := .F.

aFilAdic   := PLSA498FAD(.T.)
lFiltroAd  := !empty(aFilAdic[2])
lFiltroAd2 := !empty(aFilAdic[3])


cFiltroBCI := "BCI_FILIAL == '"+xFilial("BCI")+"' .and. BCI_CODOPE == '"+PLSINTPAD()+"' "

if lFiltroAd
   cFiltroBCI += " .and. BCI_TIPGUI $ '" + allTrim(aFilAdic[2]) +"' "
endIf

if lFiltroAd2
	cFiltroBCI += allTrim(aFilAdic[3])
endIf
oBrwBCI:setFilterdefault(cFiltroBCI)
oBrwBCI:ExecuteFilter ( .T. )

return(nil)

/*/{Protheus.doc} PLRTGUPEG
Libera para pagamento de acordo com os status da TISS
@author PLSTEAM
@since 07/2016
@version P12
/*/
function PLRTGUPEG()
local cFiltro  := ""
local cCodOpe  := BCI->BCI_CODOPE
local cCodLDP  := BCI->BCI_CODLDP
local cCodPEG  := BCI->BCI_CODPEG
local cCodRDA  := BCI->BCI_CODRDA
local lAltStat := .T.
local cSql	   := ''
local AliasTMP := getNextAlias()
local cAlias   := "BD5"

if PLVLDBLQCO(dDataBase, {"PLS001"}, .T.) //se a data do sistema esta no periodo bloqueado pela contabilidade, não pode executar a ação

	if BCI->BCI_STTISS == "3"

		msgAlert(STR0171, STR0061) //"Este PEG já foi liberada para pagamento." # "Atenção"

	elseIf BCI->BCI_STTISS == "4"

		msgAlert(STR0176, STR0061) //"Não é possível liberar para pagamento PEGs que foram cancelados." # "Atenção"
	
	else

		if BCI->BCI_TIPGUI $ "03,05"
			cAlias := "BE4"
		endIf

		cSql += " SELECT "+cAlias+"_FASE FASE, "+cAlias+"_SITUAC SITUAC, COUNT(1)  FROM "+retSqlName(cAlias)+" "+cAlias
		cSql += " WHERE "+cAlias+"_FILIAL = '"+xFilial(cAlias)+"' "
		cSql += "   AND "+cAlias+"_CODOPE = '"+cCodOpe+"' "
		cSql += "   AND "+cAlias+"_CODLDP = '"+cCodLDP+"' "
		cSql += "   AND "+cAlias+"_CODPEG = '"+cCodPEG+"' "
		cSql += "   AND "+cAlias+"_CODRDA = '"+cCodRDA+"' "
		cSql += "   AND "+cAlias+".D_E_L_E_T_ = ' ' "
		cSql += " GROUP BY "+cAlias+"_FASE, "+cAlias+"_SITUAC "
		
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,changeQuery(cSql)),AliasTMP,.F.,.T.)
		
		//Se é final de arquivo, significa que não achou nenhuma guia nas condições acima
		if !(AliasTMP)->(eof())

			while !(AliasTMP)->(eof())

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
				
				if (AliasTMP)->(FASE) $ "12" .And. (AliasTMP)->(SITUAC) == "1" 
					lAltStat := .F.
					EXIT
				endIf
				
				(AliasTMP)->(dbSkip())
			endDo

			if lAltStat

				if msgYesNo( STR0172 ) //"Tem certeza que deseja liberar para pagamento? O processo não poderá ser desfeito."

					//Alteração para atender os status da TISS
					BCI->(reclock("BCI",.F.))
					BCI->BCI_STTISS := "3"
					if BCI->(fieldPos("BCI_USRLIB")) > 0 .And. BCI->(fieldPos("BCI_DTHRLB")) > 0
						BCI->BCI_USRLIB	:= __cuserid
						BCI->BCI_DTHRLB	:= Dtos(dDatabase) + " - " + Time()
					endIf
					BCI->(MsUnlock())

					if existBlock( "PLS498OK" )
						execBlock("PLS498OK",.F.,.F.)
					endIf

					if BCI->BCI_VLRGUI == 0
						PLSATUPP(,,,.T.,cCodOpe,cCodLDP,cCodPEG)
					endIf
					
					msgInfo(STR0173) //"Concluído com sucesso!"
					
				endIf
			else
				msgAlert(STR0174, STR0061) //"Não será possível liberar para pagamento! Todas as guias devem estar com a fase pronta." # "Atenção"
			endIf
		else
			msgAlert(STR0175, STR0061) //"Esta PEG não possui guias." # "Atenção"
		endIf
		
		(AliasTMP)->(dbCloseArea())
		
	endIf
	
endIf

return

/*/{Protheus.doc} PLBE4USUAR
//Função para o X3_VALID do campo BE4_USUARI, para que se comporte diferente no proc contas (Resumo) e no atendimento (Solicitação)
@author PLSTEAM
@since 12/04/2017
/*/
function PLBE4USUAR()
local lRet := .F.

if empty(M->BE4_USUARI)
	lRet := .t.
else

	if IsInCallStack("PLSA500")
		lRet := (PLSA090USR(M->BE4_USUARI,iif(empty(M->BE4_DATPRO), M->BE4_DTDIGI, M->BE4_DATPRO),M->BE4_HORPRO,"BE4",,,,,,,,,,,,,,,,,,,.T.))
	else
		lRet := (PLSA090USR(M->BE4_USUARI,M->BE4_DTDIGI,M->BE4_HORPRO,"BE4",,,,,,,,,,,,,,,,,,,.T.))                      
	endIf

endIf

return lRet

/*/{Protheus.doc} PLSBCIxBXX
Função para verificar se o XML referente à geração de um PEG foi completamente importado
lRet = .T. = Arquivo não importado totalmente
Tem que estar posicionado no BCI!!
@author PLSTEAM
@since 12/04/2017
/*/
function PLSBCIxBXX(lHelp)
local lRet := .F.
default lHelp := .T.

if BCI->BCI_CODLDP == PLSRetLdp(2)
	
	if BCI->(fieldPos("BCI_IDXML")) > 0 .AND. !(empty(BCI->(BCI_IDXML)))
		
		BXX->(dbSetOrder(8))
		
		if BXX->(MsSeek(xFilial("BXX") + BCI->(BCI_CODOPE+BCI_CODRDA+BCI_IDXML))) .AND. BXX->BXX_STATUS <> '3'
		
			if lHelp
				msgStop("O arquivo referente à este Protocolo ainda não foi Importado ou sua importação foi incompleta. Somente será possível prosseguir após a importação completa do arquivo", "Alerta")
			else

				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', BCI->( BCI_CODOPE + BCI_CODLDP + BCI_CODPEG) + ": O arquivo referente à este Protocolo ainda não foi Importado ou sua importação foi incompleta. Somente será possível prosseguir após a importação completa do arquivo" , 0, 0, {})
				
			endIf
		
			lRet := .T.
		
		endIf
		
	else
	
		BXX->(dbSetOrder(2))
		if BXX->(MsSeek(xFilial("BXX") + BCI->(BCI_CODOPE+BCI_CODRDA+BCI_CODPEG))) .AND. BXX->BXX_STATUS <> '3'
			
			if lHelp
				msgStop("O arquivo referente à este Protocolo ainda não foi Importado ou sua importação foi incompleta. Somente será possível prosseguir após a importação completa do arquivo", "Alerta")
			else

				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', BCI->( BCI_CODOPE + BCI_CODLDP + BCI_CODPEG) + ": O arquivo referente à este Protocolo ainda não foi Importado ou sua importação foi incompleta. Somente será possível prosseguir após a importação completa do arquivo" , 0, 0, {})
				
			endIf
			
			lRet := .T.	
		endIf
		
	endIf
	
endIf

return lRet

/*/{Protheus.doc} PLSSTCPG
Função para a chamada do botão de cancelar PEG.
Necessária para verificação se o arquivo XML foi completamente imprtado.
@author PLSTEAM
@since 25/04/2017
/*/
function PLSSTCPG()
local xRet := nil

if !(PLSBCIxBXX())
	xRet := Processa({|| PLCANCPEG()}, "Aguarde")
endIf

return xRet

/*/{Protheus.doc} PLVLDPEG
Valida a PEG destino informada na transferência de guias.
Não pode estar Faturada e nem estar nos locais: Dig.Offline e Generico.
@author PLSTEAM
@since 28/03/2018
/*/
function PLVLDPEG(cPegDes)
local lRet := .T.
local aArea := BCI->(GetArea())
local cLocais := (PLSRETLDP(9) + '|' + PLSRETLDP(4) ) // 4=Digitação Offline; 9=local Generico

default cPegDes := ""

If !existCpo("BCI",cPegDes,1)
  lRet := .F.
Else
	BCI->(dbSetOrder(1)) //BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_FASE + BCI_SITUAC
	if BCI->( msSeek( xFilial("BCI") + cPegDes ) )
	   If BCI->BCI_FASE == "4" .OR. (BCI->BCI_CODLDP $ cLocais)
	      lRet := .F.
	      MsgAlert(STR0183)
	   EndIf
	EndIf
Endif

RestArea(aArea)

Return lRet