#Include "PROTHEUS.Ch"     
#Include "CTBR461.Ch" 

STATIC aTamVal

/*                         
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ CTBR461  ณ Autor ณMARCOS HIRAKAWA        ณ Data ณ 30.03.10    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Demonstrativo Contas diversas por cobrar                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ CTBR461(void)                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ Generico                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nenhum                                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ctbr461()
Local cProg		:= ""
Local nCta		:= ""
Local nX		:= 0
Local nCombo	:= 0
Local nOpca		:= 0
Local aCtasRel	:= {}
Local aItens	:= {}
Local oDlg0
Local oCombo
Local cFilCT1 	:= xFilial("CT1")

Private aRelatorio	:= {}
Private cSelCta

AjustaSX1("CTR461") 

aCtasRel := {{"10","","CTBR462"},{"12","","CTBR461A"},{"14","","CTBR461A"},{"16","","CTBR461A"},{"19","","CTBR461A"},{"40","","CTBR461A"},{"41","","CTBR461A"},{"42","","CTBR463"},{"46","","CTBR463"},{"47","","CTBR463"},{"49","","CTBR461A"}}
CT1->(DbSetOrder(1))
For nX := 1 To Len(aCtasRel)
	If CT1->(msSeek(cFilCT1 + aCtasRel[nX,1]))
		aCtasRel[nX,2] := "(" + "Conta" + " " + aCtasRel[nX,1] + ") " + Lower(Alltrim(CT1->CT1_DESC01))
		Aadd(aItens,aCtasRel[nX,2])
	Else
		Aadd(aItens,aCtasRel[nX,2])
	Endif
Next

nOpca := 0
DEFINE MSDIALOG oDlg0 TITLE STR0013 FROM 000,000 TO 250,450 PIXEL
	@10,10 SAY (STR0014 + ": ") PIXEL OF oDlg0 SIZE 200, 9
	@20,10 LISTBOX oCombo VAR nCombo ITEMS aItens PIXEL OF oDlg0 SIZE 200, 90 ON DBLCLICK {||nOpca := oCombo:nAt,oDlg0:End()}
	oCombo:nAt := 1
	DEFINE SBUTTON FROM 115, 185 TYPE 1 ENABLE OF oDlg0 PIXEL ACTION ( (nOpca := oCombo:nAt ) , oDlg0:END() )
ACTIVATE DIALOG oDlg0 CENTER ON INIT {|| oCombo:SetFocus()}

If nOpca > 0
	cProg := "{|nOpca,cCta|," + aCtasRel[nOpca,3] + "(nOpca,cCta)" + "}"
	cCta := aCtasRel[nOpca,1]
	cSelCta:=cCta
	Eval(&cProg,nOpca,cCta)
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ CTBR461A ณ Autor ณMarcos Hirakawa        ณ Data ณ 19.04.10    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ 1 - "CLIENTES (CUENTA 12)"                                    ณฑฑ
ฑฑณDescri…o ณ 2- Demonstrativo Contas diversas por cobrar (CUENTA 16)       ณฑฑ
ฑฑณ          ณ 3 -PROVISIำN PARA CUENTAS DE COBRANZA DUDOSA (CUENTA 19)      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ CTBR461(nOpca)                                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ Generico                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ nOpca 1- Demonstrativo de Contas de Cliente (CUENTA 12)       ณฑฑ
ฑฑณ          ณ nOpca 2- Demonstrativo Contas diversas por cobrar  (CUENTA 16)ณฑฑ
ฑฑณ          ณ nOpca 3- Demonstrativo de Provisi๓n para Contas de Cobranza   ณฑฑ
ฑฑณ          ณ          Dudosa (CUENTA 19)                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ctbr461A(nOpca,cCta)
Local lRet		 	:= .T. 
Local CREPORT		:= ""
Local CTITULO		:= ""
Local CDESC			:= ""

Private titulo		:= ""
Private cDescMoeda	:= ""
Private cPicture	:= ""
Private cPerg	  	:= "CTR461"			  
Private nDecimais	:= 2
Private l1StQb		:= .T.
Private aSelFil  	:= {}
private aPergs      := {}
Private oReport

Private cCONTA2, cCONTA1

cCONTA1 := cCta
cCONTA2 := cCONTA1 + "zzz"

/*BEGINDOC
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCtDelSx1 -> Diminuiu a qtd de perguntas para PERU em relacao ao ATUSX .ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ENDDOC*/

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriacao da secao utilizada pelo relatorio                               ณ
//ณ                                                                        ณ
//ณTRSection():New                                                         ณ
//ณExpO1 : Objeto TReport que a secao pertence                             ณ
//ณExpC2 : Descricao da se็ao                                              ณ
//ณExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ณ
//ณ        sera considerada como principal para a se็ใo.                   ณ
//ณExpA4 : Array com as Ordens do relat๓rio                                ณ
//ณExpL5 : Carrega campos do SX3 como celulas                              ณ
//ณ        Default : False                                                 ณ
//ณExpL6 : Carrega ordens do Sindex                                        ณ
//ณ        Default : False                                                 ณ
//ณ                                                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 

If !Pergunte( cperg , .T. )
	lRet := .F.
EndIf

IF lRet
 	// seta a moeda
 	aCtbMoeda	:= CtbMoeda(mv_par03)
 	If Empty(aCtbMoeda[1])
 		Help(" ",1,"NOMOEDA")
 		lRet := .F.
 	EndIf	
Endif

If lRet .And. mv_par04 == 1 .And. Len( aSelFil ) <= 0 //SELECIONA FILIAIS
	aSelFil := AdmGetFil()
	If Len( aSelFil ) <= 0
		lRet := .F.
	EndIf
Else
	aSelFil := {cFilAnt} 
EndIf 
	
If !lRet	
	Set Filter To
	Return
EndIf

cDescMoeda 	:= aCtbMoeda[2]
nDecimais 	:= aCtbMoeda[5]

cPicture := Ctb461Pic(nDecimais)

If CT1->(msSeek(xFilial("CT1") + cConta1))
	CTITULO := STR0013
	CREPORT := STR0013

	If cConta1 == "14
		CDESC := STR0037 + " " + cConta1 + " - " + "Cuentas por cobrar a accionistas(o socios) y personal."
	Else
		CDESC := STR0037 + " " + cConta1 + " " + Lower(Alltrim(CT1->CT1_DESC01))
	EndIf
Endif

Do Case 
	Case cConta1 == "19"
		aRelatorio := {{.12,.12,.34,.17,.20,.22},{},{},{},{},{},{}}	//tamanho das celulas,detalhe,total,cabec1,cabec2
		/* Linha de detalhe */
		Aadd(aRelatorio[2],Nil)
		Aadd(aRelatorio[2],{"CTIPO",,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"CNUMERO",,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"CNOME",,"LEFT",,"14"})
		Aadd(aRelatorio[2],{"CDOCUM",,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"DTPGTO",,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"NVALOR",cPicture,"CENTER",,"134"})
		/* Linha de total */
		Aadd(aRelatorio[3],Nil)
		Aadd(aRelatorio[3],{"TOTFIL1",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL2",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL3",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL4",,"CENTER",{|| STR0015 },""}) 
		Aadd(aRelatorio[3],{"TOTFIL5",,"CENTER", {|| STR0016 },""})
		Aadd(aRelatorio[3],{"TOTVAL",cPicture,"CENTER",,"134"})
		/* Linha de cabecalho 1 */
		Aadd(aRelatorio[4],Nil)
		Aadd(aRelatorio[4],{"CABFIL1",,"CENTER",,"124"})
		Aadd(aRelatorio[4],{"CABFIL2",,"CENTER",,"24"})
		Aadd(aRelatorio[4],{"CABTER",,"LEFT",{|| STR0017 },"24"})
		Aadd(aRelatorio[4],{"CABDOC",,"RIGHT",{|| STR0018 },"124"})
		Aadd(aRelatorio[4],{"CABDAT",,"LEFT",{|| STR0019 },"24"})
		Aadd(aRelatorio[4],{"CABVAL",,"LEFT",{|| ""},"234"})
		/* Cabecalho 2 */
		Aadd(aRelatorio[5],Nil)
		Aadd(aRelatorio[5],{"CABTIPO",,"RIGHT",{|| STR0047 },"14"})
		Aadd(aRelatorio[5],{"CABNUM",,"LEFT",{|| STR0048},"4"})
		Aadd(aRelatorio[5],{"CABNOM",,"CENTER",{|| ""},"1"})
		Aadd(aRelatorio[5],{"CABDOC",,"CENTER",{|| ""},"1"})
		Aadd(aRelatorio[5],{"CABVAL",,"CENTER",{|| STR0026},"1"})
		Aadd(aRelatorio[5],{"CABDAT",,"CENTER",{|| ""},"13"})
		/* Linha de cabecalho 3 */
		Aadd(aRelatorio[6],Nil)
		Aadd(aRelatorio[6],{"CABTIPO",,"CENTER",{|| STR0021 },"1"})
		Aadd(aRelatorio[6],{"CABNUM",,"CENTER", {|| STR0022 },"1"})
		Aadd(aRelatorio[6],{"CABNOM",,"CENTER", {|| STR0059},"1"})
		Aadd(aRelatorio[6],{"CABDOC",,"CENTER", {|| STR0025 },"1"})
		Aadd(aRelatorio[6],{"CABDAT",,"CENTER", {|| STR0029+STR0061},"1"})
		Aadd(aRelatorio[6],{"CABVAL",,"RIGHT",  {|| STR0027 },"13"})
		/* Linha de cabecalho 4 */
		Aadd(aRelatorio[7],Nil)
		Aadd(aRelatorio[7],{"CABFIL1",,"CENTER",,"14"})
		Aadd(aRelatorio[7],{"CABFIL2",,"CENTER",,"14"})
		Aadd(aRelatorio[7],{"CABTER",,"CENTER",{|| STR0060 },"14"})
		Aadd(aRelatorio[7],{"CABDOC",,"LEFT",{|| ""},"14"})
		Aadd(aRelatorio[7],{"CABDAT",,"RIGHT",{|| STR0062 },"14"})
		Aadd(aRelatorio[7],{"CABVAL",,"LEFT",,"134"})
	Case cConta1 $ "12"	
		aRelatorio := {{.1,.1,.54,.15,.12},{},{},{},{},{}}	//tamanho das celulas,detalhe,total,cabec1,cabec2
		//detalhe
		Aadd(aRelatorio[2],Nil)
		Aadd(aRelatorio[2],{"CTIPO",,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"CNUMERO",,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"CNOME",,"LEFT",,"14"})
		Aadd(aRelatorio[2],{"NVALOR",cPicture,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"DTPGTO",,"CENTER",,"134"})
		//total
		Aadd(aRelatorio[3],Nil)
		Aadd(aRelatorio[3],{"TOTFIL1",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL2",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL3",,"CENTER",{|| STR0030 },""}) 
		Aadd(aRelatorio[3],{"TOTVAL",cPicture,"CENTER",,"14"}) 
		Aadd(aRelatorio[3],{"TOTFIL4",,"CENTER",,"1"}) 
		//Cabecalho 1
		Aadd(aRelatorio[4],Nil)
		Aadd(aRelatorio[4],{"CABFIL1",,"CENTER",,"124"})
	 	Aadd(aRelatorio[4],{"CABFIL2",,"CENTER",,"24"})
	 	Aadd(aRelatorio[4],{"CABTER",,"LEFT",  {|| STR0063 },"24"})
		Aadd(aRelatorio[4],{"CABVAL",,"CENTER",{|| STR0032 },"12"})
		Aadd(aRelatorio[4],{"CABDAT",,"CENTER",{|| STR0026 },"123"})
		/* Cabecalho 2 */
		Aadd(aRelatorio[5],Nil)
		Aadd(aRelatorio[5],{"CABTIPO",,"RIGHT",{|| STR0047 },"14"})
		Aadd(aRelatorio[5],{"CABNUM",,"LEFT",{|| STR0048},"4"})
		Aadd(aRelatorio[5],{"CABNOM",,"CENTER",{|| STR0059},"1"}) 
		Aadd(aRelatorio[5],{"CABVAL",,"CENTER",{|| ""},"1"})
		Aadd(aRelatorio[5],{"CABDAT",,"CENTER",{|| ""},"13"})
		/* Cabecalho 3 */
		Aadd(aRelatorio[6],Nil)
		Aadd(aRelatorio[6],{"CABTIPO",,"CENTER", {|| STR0021 },"14"})
		Aadd(aRelatorio[6],{"CABNUM",,"CENTER",  {|| STR0022 },"14"})
		Aadd(aRelatorio[6],{"CABNOM",,"CENTER",  {|| STR0060 },"14"})
		Aadd(aRelatorio[6],{"CABVAL",,"CENTER",  {|| STR0035 },"14"})
		Aadd(aRelatorio[6],{"CABDAT",,"CENTER",  {|| STR0036 },"134"})
	Case cConta1 $ "14"	
		aRelatorio := {{.1,.1,.48,.2,.12},{},{},{},{},{}}	//tamanho das celulas,detalhe,total,cabec1,cabec2
		//detalhe
		Aadd(aRelatorio[2],Nil)
		Aadd(aRelatorio[2],{"CTIPO"	,,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"CNUMERO",,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"CNOME",,"LEFT",,"14"}) 
		Aadd(aRelatorio[2],{"NVALOR",cPicture,"CENTER",,"14"}) 
		Aadd(aRelatorio[2],{"DTPGTO",,"CENTER",,"134"})
		//total
		Aadd(aRelatorio[3],Nil)
		Aadd(aRelatorio[3],{"TOTFIL1",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL2",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL3",,"CENTER",{|| STR0030 },""})
		Aadd(aRelatorio[3],{"TOTVAL",cPicture,"CENTER",,"14"}) 
		Aadd(aRelatorio[3],{"TOTFIL4",,"CENTER",,"1"})
		//Cabecalho 1
		Aadd(aRelatorio[4],Nil)
		Aadd(aRelatorio[4],{"CABFIL1",,"CENTER",,"124"})
	 	Aadd(aRelatorio[4],{"CABFIL2",,"CENTER",,"24"})
	 	Aadd(aRelatorio[4],{"CABTER",,"LEFT",  {|| STR0052 },"24"})
		Aadd(aRelatorio[4],{"CABVAL",,"CENTER",{|| STR0054 },"12"})
		Aadd(aRelatorio[4],{"CABDAT",,"CENTER",{|| STR0055 },"123"})
		/* Cabecalho 2 */
		Aadd(aRelatorio[5],Nil)
		Aadd(aRelatorio[5],{"CABTIPO",,"RIGHT",{|| STR0047 },"14"})
		Aadd(aRelatorio[5],{"CABNUM",,"LEFT",{|| STR0048},"4"})
		Aadd(aRelatorio[5],{"CABNOM",,"CENTER",{|| STR0059},"1"})
		Aadd(aRelatorio[5],{"CABVAL",,"CENTER",{|| ""},"1"})
		Aadd(aRelatorio[5],{"CABDAT",,"CENTER",{|| ""},"13"})
		/* Cabecalho 3 */
		Aadd(aRelatorio[6],Nil)
		Aadd(aRelatorio[6],{"CABTIPO",,"CENTER", {|| STR0021 },"14"})
		Aadd(aRelatorio[6],{"CABNUM",,"CENTER",  {|| STR0022 },"14"})
		Aadd(aRelatorio[6],{"CABNOM",,"CENTER",  {|| STR0060 },"14"})
		Aadd(aRelatorio[6],{"CABVAL",,"CENTER",  {|| STR0035 },"14"})
		Aadd(aRelatorio[6],{"CABDAT",,"CENTER",  {|| STR0056 },"134"})
	Case cConta1 $ "16"	
		aRelatorio := {{.1,.1,.54,.15,.16},{},{},{},{},{}}	//tamanho das celulas,detalhe,total,cabec1,cabec2
		//detalhe
		Aadd(aRelatorio[2],Nil)
		Aadd(aRelatorio[2],{"CTIPO",,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"CNUMERO",,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"CNOME",,"LEFT",,"14"})
		Aadd(aRelatorio[2],{"NVALOR",cPicture,"CENTER",,"14"}) 
		Aadd(aRelatorio[2],{"DTPGTO",,"CENTER",,"134"})
		//total
		Aadd(aRelatorio[3],Nil)
		Aadd(aRelatorio[3],{"TOTFIL1",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL2",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL3",,"CENTER",{|| STR0030 },""}) 
		Aadd(aRelatorio[3],{"TOTVAL",cPicture,"CENTER",,"14"}) 
		Aadd(aRelatorio[3],{"TOTFIL4",,"CENTER",,"1"})
		//Cabecalho 1
		Aadd(aRelatorio[4],Nil)
		Aadd(aRelatorio[4],{"CABFIL1",,"CENTER",,"124"})
	 	Aadd(aRelatorio[4],{"CABFIL2",,"CENTER",,"24"})
	 	Aadd(aRelatorio[4],{"CABTER",,"LEFT",  {|| STR0031 },"24"})
		Aadd(aRelatorio[4],{"CABVAL",,"CENTER",{|| STR0032 },"12"})
		Aadd(aRelatorio[4],{"CABDAT",,"CENTER",{|| STR0026 },"123"})
		/* Cabecalho 2 */
		Aadd(aRelatorio[5],Nil)
		Aadd(aRelatorio[5],{"CABTIPO",,"RIGHT",{|| STR0047 },"14"})
		Aadd(aRelatorio[5],{"CABNUM",,"LEFT",{|| STR0048},"4"})
		Aadd(aRelatorio[5],{"CABNOM",,"CENTER",{|| STR0059},"1"})
		Aadd(aRelatorio[5],{"CABVAL",,"CENTER",{|| ""},"1"})
		Aadd(aRelatorio[5],{"CABDAT",,"CENTER",{|| STR0029 + " "+ STR0061},"13"})
		/* Cabecalho 3 */
		Aadd(aRelatorio[6],Nil)
		Aadd(aRelatorio[6],{"CABTIPO",,"CENTER", {|| STR0021 },"14"})
		Aadd(aRelatorio[6],{"CABNUM",,"CENTER",  {|| STR0022 },"14"})
		Aadd(aRelatorio[6],{"CABNOM",,"CENTER",  {|| STR0060 },"14"})
		Aadd(aRelatorio[6],{"CABVAL",,"CENTER",  {|| STR0035 },"14"})
		Aadd(aRelatorio[6],{"CABDAT",,"CENTER",  {|| STR0062 },"134"})		
	Case cConta1 == "40"	
		aRelatorio	:= {{.20,.60,.20,},{},{},{},{}/*,{}*/}	//tamanho das celulas,detalhe,total,cabec1,cabec2
		//detalhe
		Aadd(aRelatorio[2],Nil)
		Aadd(aRelatorio[2],{"CCODIGO",,"LEFT",,"14"})
		Aadd(aRelatorio[2],{"CDESCRI",,"LEFT",,"14"})
		Aadd(aRelatorio[2],{"NVALOR",cPicture,"RIGHT",,"134"})
		//total
		Aadd(aRelatorio[3],Nil)
		Aadd(aRelatorio[3],{"TOTFIL1",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL2",,"RIGHT",{|| STR0015},""})
		Aadd(aRelatorio[3],{"TOTVAL",cPicture,"RIGHT",,"134"})
		//Cabecalho 1
		Aadd(aRelatorio[4],Nil)
		Aadd(aRelatorio[4],{"CABFIL1",,"CENTER",,"124"})
	 	Aadd(aRelatorio[4],{"CABTER",,"LEFT",{|| STR0039 },"24"})
		Aadd(aRelatorio[4],{"CABVAL",,"CENTER",{|| STR0040 },"1234"})
		/* Cabecalho 2 */
		Aadd(aRelatorio[5],Nil)
		Aadd(aRelatorio[5],{"CABTIPO",,"CENTER",{|| STR0041 },"14"})
		Aadd(aRelatorio[5],{"CABNOM",,"CENTER", {|| STR0042 },"14"})
		Aadd(aRelatorio[5],{"CABVAL",,"CENTER", {|| ""},"13"})
	Case cConta1 == "41"	
		aRelatorio	:= {{.06,.24,.07,.24,.1,.1,.19},{},{},{},{},{} }	//tamanho das celulas,detalhe,total,cabec1,cabec2
		//detalhe
		Aadd(aRelatorio[2],Nil)
		Aadd(aRelatorio[2],{"CCODIGO",,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"CDESCRI",,"LEFT",,"14"})
		Aadd(aRelatorio[2],{"CCODIGO2",,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"CDESCRI2",,"LEFT",,"14"})
		Aadd(aRelatorio[2],{"CTIPO",,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"CRG",,"CENTER",,"14"})
		Aadd(aRelatorio[2],{"NVALOR",cPicture,"RIGHT",,"134"})
		//total
		Aadd(aRelatorio[3],Nil)
		Aadd(aRelatorio[3],{"TOTFIL1",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL2",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL3",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL4",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL5",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL6",,"RIGHT",{|| STR0015},""})
		Aadd(aRelatorio[3],{"TOTVAL",cPicture,"RIGHT",,"134"})
		//Cabecalho 1
		Aadd(aRelatorio[4],Nil)
		Aadd(aRelatorio[4],{"CABFIL1",,"CENTER",,"12"})
	 	Aadd(aRelatorio[4],{"CABTER",,"LEFT",{|| STR0045},	"2"})
		Aadd(aRelatorio[4],{"CABFIL1",,"CENTER",,"124"})
	 	Aadd(aRelatorio[4],{"CABTER2",,"RIGHT",{|| STR0046},"24"})
		Aadd(aRelatorio[4],{"CABFIL1",,"CENTER",,"24"})
		Aadd(aRelatorio[4],{"CABFIL1",,"CENTER",,"24"})
		Aadd(aRelatorio[4],{"CABVAL",,"CENTER",{|| STR0040},"123"})
		/* Cabecalho 2 */
		Aadd(aRelatorio[5],Nil)
		Aadd(aRelatorio[5],{"CABFIL1",,"CENTER",{|| ""},"1"})
		Aadd(aRelatorio[5],{"CABFIL2",,"CENTER",{|| ""},""})
		Aadd(aRelatorio[5],{"CABCOD2",,"CENTER",{|| STR0041},"1"})
		Aadd(aRelatorio[5],{"CABNOM2",,"CENTER",{|| STR0023},"1"})
		Aadd(aRelatorio[5],{"CABRG" ,,"RIGHT",  {|| STR0047},"12"})
		Aadd(aRelatorio[5],{"CABFIL3",,"LEFT",  {|| STR0048},""})
		Aadd(aRelatorio[5],{"CABFIL4",,"CENTER",{|| ""},"13"})
		/* Cabecalho 3 */
		Aadd(aRelatorio[6],Nil)
		Aadd(aRelatorio[6],{"CABCOD1",,"CENTER",{|| STR0041 },"124"})
		Aadd(aRelatorio[6],{"CABNOM",,"CENTER", {|| STR0042 },"124"})
		Aadd(aRelatorio[6],{"CABFIL1",,"CENTER",{|| ""},"14"})
		Aadd(aRelatorio[6],{"CABFIL2",,"CENTER",{|| ""},"14"})
		Aadd(aRelatorio[6],{"CABFIL3",,"CENTER",{|| STR0021 },"124"})
		Aadd(aRelatorio[6],{"CABFIL2",,"CENTER",{|| STR0022 },"124"})
		Aadd(aRelatorio[6],{"CABVAL",,"CENTER", {|| ""},"134"})   
	Case cConta1 == "49"	
		aRelatorio	:= {{.60,.22,.20,},{},{},{}/*,{}*/}	//tamanho das celulas,detalhe,total,cabec1,cabec2
		//detalhe
		Aadd(aRelatorio[2],Nil)
		Aadd(aRelatorio[2],{"CDESCRI",,"LEFT",,"14"})
		Aadd(aRelatorio[2],{"CNUM",,"LEFT",,"14"})
		Aadd(aRelatorio[2],{"NVALOR",cPicture,"RIGHT",,"134"})
		//total
		Aadd(aRelatorio[3],Nil)
		Aadd(aRelatorio[3],{"TOTFIL1",,"CENTER",,""})
		Aadd(aRelatorio[3],{"TOTFIL2",,"RIGHT",{|| STR0015 },""})
		Aadd(aRelatorio[3],{"TOTVAL",cPicture,"RIGHT",,"134"})
		/* Cabecalho 2 */
		Aadd(aRelatorio[4],Nil)
		Aadd(aRelatorio[4],{"CABTIPO",,"CENTER",{|| "Concepto" },"124"})
		Aadd(aRelatorio[4],{"CABNOM",,"CENTER", {|| "N๚mero de Comprobante de Pago Relacionado" },"124"})
		Aadd(aRelatorio[4],{"CABVAL",,"CENTER", {|| STR0040},"1234"})		
EndCase

oReport := CTB461Def(CREPORT,CTITULO,CPERG,CDESC) 
oReport:SetAction({|oReport| ReportPrint(oReport)})

IF Valtype( oReport ) == 'O'
	If !Empty( oReport:uParam )
		Pergunte( oReport:uParam, .F. )
	EndIf
	oReport:PrintDialog()      
Endif

oReport := Nil
Return                                

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณReportPrintณ Autor ณ Roberto Rog้rio Mezzalira ณ Data ณ 30/12/09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณImprime o relatorio definido pelo usuario de acordo com as       ณฑฑ
ฑฑณ          ณsecoes/celulas criadas na funcao ReportDef definida acima.       ณฑฑ
ฑฑณ          ณNesta funcao deve ser criada a query das secoes se SQL ou        ณฑฑ
ฑฑณ          ณdefinido o relacionamento e filtros das tabelas em CodeBase.     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ReportPrint(oReport)                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณEXPO1: Objeto do relat๓rio                                       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportPrint(oReport)
Local cPerg	   		:= "CTR461"
Local oSection1 	:= aRelatorio[2,1]
Local lImpLivro		:=.t.
Local lImpTermos	:=.f.
Local i				:= 0
Local nMaxLin		:= 55
Local lSalLin 		:= .F. // IIF(mv_par13==1,.T.,.F.)
Local lResetPag		:= .T.
Local m_pag			:= 1 // controle de numera็ใo de pagina
Local l1StQb		:= .T.
Local nPagIni		:= 1
Local nPagFim		:= 99999
Local nReinicia		:= 1
Local nBloco		:= 0
Local nBlCount		:= 1
Local nPaginas      := 999999
Local nToDiaD		:= 0
Local nToMesC		:= 0
Local nToMesD		:= 0
Local nK			:= 0
Local nY			:= 0
Local nX			:= 0
Local nSaldoFin		:= 0
Local cFilOld	    := cFilAnt
Local aArea			:= GetArea()
Local aAreaSM0		:= SM0->(GetArea())
Local nValor		:= 0

Local lOracle		:= "ORACLE"   $ Alltrim(Upper(TCGetDB()))
Local lPostgres 	:= "POSTGRES" $ Alltrim(Upper(TCGetDB()))
Local lDB2			:= "DB2"      $ Alltrim(Upper(TCGetDB()))
Local lInformix 	:= "INFORMIX" $ Alltrim(Upper(TCGetDB()))
Local cOpConcat  	:= If( lOracle .Or. lPostgres .Or. lDB2 .Or. lInformix, " || ", " + " )
Local nReg			:= 0
Local nTotQuebra, cQuebra
Local cFilCT1 		:= ''
Local cFilSRA 		:= ''
Local cFilCT2 		:= ''
Local cFilSA1 		:= ''
Local cFilCV3 		:= ''
Local cFilSE1 		:= ''
Local cFilCT7 		:= ''
Local cFilSA2 		:= ''
Local cFilSE2 		:= ''

Ctb461Dim(oReport)

For nK := 1 to Len(aSelFil)
	cFilAnt := aSelFil[nK]
	SM0->(msSeek(cEmpAnt+cFilAnt))
	nToDiaD		:= 0
	nToMesC		:= 0
	nToMesD		:= 0

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//| titulo do relatorio                                          |
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If cConta1 == "14"
		titulo := STR0037 + " " + cConta1 + " - " + "Cuentas por cobrar a accionistas(o socios) y personal."
	Else    
		If CT1->(msSeek(cFilCT1 + cConta1))
			titulo := STR0037 + " " + cConta1 + " " + Lower(Alltrim(CT1->CT1_DESC01))
		Endif
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//| cabe็alho do relatorio                                       |
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤcฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
//	oReport:SetCustomText( {|| (Pergunte(CPERG,.F.),CtCGCCabTR(,,,,,mv_par02,titulo,,,,,oReport,.T.,@lResetPag,@nPagIni,@nPagFim,@nReinicia,@m_pag,@nBloco,@nBlCount,@l1StQb,MV_PAR01)) } )
	oReport:SetCustomText( {|| CTB461CabL(oReport,titulo,MV_PAR01,MV_PAR02,(MV_PAR04 == 1))} )
	
	cAliasqry := GetNextAlias()
	IF Select( cAliasqry ) > 0
		dbSelectArea( cAliasqry )
		dbCloseArea()
	EndIf

	If cConta1 $ "12,16,19" // CLIENTES (CUENTA 12) // "POR COBRAR DIVERSAS (CUENTA 16)"
		if cConta1 ==  '16' //deve ser ordenado por conta -> Chamado TFJCIV
			cFilCT2 := xFilial('CT2')
			cFilCV3 := xFilial('CV3')
			cFilSE1 := xFilial('SE1')
			cFilSA1 := xFilial('SA1')
			cFilCT1 := xFilial('CT1')

			BeginSql alias cAliasqry  
			
	  		SELECT CT1.CT1_CONTA,CT1.CT1_DESC01,CT2.CT2_DATA,CT2.CT2_VALOR,CT2.CT2_DEBITO,CT2.CT2_CREDIT,CT2_EC05DB,CT2_EC05CR,CT2.CT2_NODIA,CV3.CV3_SEQUEN,SA1.A1_NOME,SA1.A1_CGC,SA1.A1_PFISICA,SA1.A1_TIPDOC,SE1.E1_EMISSAO,SE1.E1_NUM
			FROM %table:CT1% CT1 
			LEFT JOIN %table:CT2% CT2 ON CT2.CT2_FILIAL=(%exp:cFilCT2%) AND CT2_DEBITO = CT1_CONTA AND CT2.CT2_DATA BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND CT2.%notDel%  
			LEFT JOIN %table:CV3% CV3 ON CV3.CV3_FILIAL=(%exp:cFilCV3%) AND CV3_DEBITO = CT1_CONTA AND CV3.CV3_SEQUEN = CT2.CT2_SEQUEN AND CV3_TABORI = 'SE1' AND CV3.%notDel% 
			LEFT JOIN %table:SE1% SE1 ON SE1.E1_FILIAL =(%exp:cFilSE1%) AND E1_NODIA = CT2_NODIA AND SE1.E1_EMISSAO BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND SE1.%notDel% 
			LEFT JOIN %table:SA1% SA1 ON SA1.A1_FILIAL =(%exp:cFilSA1%) AND A1_COD = E1_CLIENTE AND SA1.A1_LOJA = SE1.E1_LOJA AND SA1.%notDel% 
			WHERE CT1.CT1_FILIAL = (%exp:cFilCT1%)
			AND SUBSTRING(CT1_CONTA,1,2) = (%exp:cSelCta%) AND CT1.%notDel%  
			AND CT2.CT2_MOEDLC = (%exp:mv_par03%) AND CT2.CT2_VALOR <> 0                	
			UNION
	  		SELECT CT1.CT1_CONTA,CT1.CT1_DESC01,CT2.CT2_DATA,CT2.CT2_VALOR,CT2.CT2_DEBITO,CT2.CT2_CREDIT,CT2_EC05DB,CT2_EC05CR,CT2.CT2_NODIA,CV3.CV3_SEQUEN,SA1.A1_NOME,SA1.A1_CGC,SA1.A1_PFISICA,SA1.A1_TIPDOC,SE1.E1_EMISSAO,SE1.E1_NUM
			FROM %table:CT1% CT1 
			LEFT JOIN %table:CT2% CT2 ON CT2.CT2_FILIAL=(%exp:cFilCT2%) AND CT2_CREDIT = CT1_CONTA AND CT2.CT2_DATA BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND CT2.%notDel%  
			LEFT JOIN %table:CV3% CV3 ON CV3.CV3_FILIAL=(%exp:cFilCV3%) AND CV3_CREDIT = CT1_CONTA AND CV3.CV3_SEQUEN = CT2.CT2_SEQUEN AND CV3_TABORI = 'SE1' AND CV3.%notDel% 
			LEFT JOIN %table:SE1% SE1 ON SE1.E1_FILIAL =(%exp:cFilSE1%) AND E1_NODIA = CT2_NODIA AND SE1.E1_EMISSAO BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND SE1.%notDel% 
			LEFT JOIN %table:SA1% SA1 ON SA1.A1_FILIAL =(%exp:cFilSA1%) AND A1_COD = E1_CLIENTE AND SA1.A1_LOJA = SE1.E1_LOJA AND SA1.%notDel% 
			WHERE CT1.CT1_FILIAL = (%exp:cFilCT1%)
			AND SUBSTRING(CT1_CONTA,1,2) = (%exp:cSelCta%) AND CT1.%notDel%
			AND CT2.CT2_MOEDLC = (%exp:mv_par03%) AND CT2.CT2_VALOR <> 0                	
			ORDER BY CT1_CONTA
			
			EndSql

        Else

			cFilCT2 := xFilial('CT2')
			cFilCV3 := xFilial('CV3')
			cFilSE1 := xFilial('SE1')
			cFilSA1 := xFilial('SA1')
   			cFilCT1 := xFilial('CT1')
   			cFilSF2 := xFilial('SF2')
			BeginSql alias cAliasqry  
			
	  		SELECT CT1.CT1_CONTA,CT1.CT1_DESC01,CT2.CT2_DATA,CT2.CT2_VALOR,CT2.CT2_DEBITO,CT2.CT2_CREDIT,CT2_EC05DB,CT2_EC05CR,CT2.CT2_NODIA,CV3.CV3_SEQUEN,SA1.A1_NOME,SA1.A1_CGC,SA1.A1_TIPDOC,SE1.E1_EMISSAO,SE1.E1_NUM,SF2.F2_TPDOC,SF2.F2_SERIE,CT2.R_E_C_N_O_ 
			FROM %table:CT1% CT1 
			LEFT JOIN %table:CT2% CT2 ON CT2.CT2_FILIAL=(%exp:cFilCT2%) AND CT2_DEBITO = CT1_CONTA AND CT2.CT2_DATA BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND CT2.%notDel%  
			LEFT JOIN %table:CV3% CV3 ON CV3.CV3_FILIAL=(%exp:cFilCV3%) AND CV3_DEBITO = CT1_CONTA AND CV3.CV3_SEQUEN = CT2.CT2_SEQUEN AND CV3_TABORI = 'SE1' AND CV3.%notDel% 
			LEFT JOIN %table:SE1% SE1 ON SE1.E1_FILIAL =(%exp:cFilSE1%) AND E1_NODIA = CT2_NODIA AND SE1.E1_EMISSAO BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND SE1.%notDel% 
			LEFT JOIN %table:SA1% SA1 ON SA1.A1_FILIAL =(%exp:cFilSA1%) AND A1_COD = E1_CLIENTE AND SA1.A1_LOJA = SE1.E1_LOJA AND SA1.%notDel% 
			LEFT JOIN %table:SF2% SF2 ON SF2.F2_FILIAL =(%exp:cFilSF2%) AND SF2.F2_DOC = SE1.E1_NUM AND SF2.F2_SERIE = SE1.E1_PREFIXO AND SF2.%notDel%  
			WHERE CT1.CT1_FILIAL = (%exp:cFilCT1%)
			AND SUBSTRING(CT1_CONTA,1,2) = (%exp:cSelCta%) AND CT1.%notDel%  
			AND CT2.CT2_MOEDLC = (%exp:mv_par03%) AND CT2.CT2_VALOR <> 0             	
			UNION
	  		SELECT CT1.CT1_CONTA,CT1.CT1_DESC01,CT2.CT2_DATA,CT2.CT2_VALOR,CT2.CT2_DEBITO,CT2.CT2_CREDIT,CT2_EC05DB,CT2_EC05CR,CT2.CT2_NODIA,CV3.CV3_SEQUEN,SA1.A1_NOME,SA1.A1_CGC,SA1.A1_TIPDOC,SE1.E1_EMISSAO,SE1.E1_NUM,SF2.F2_TPDOC,SF2.F2_SERIE,CT2.R_E_C_N_O_ 
			FROM %table:CT1% CT1 
			LEFT JOIN %table:CT2% CT2 ON CT2.CT2_FILIAL=(%exp:cFilCT2%) AND CT2_CREDIT = CT1_CONTA AND CT2.CT2_DATA BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND CT2.%notDel%  
			LEFT JOIN %table:CV3% CV3 ON CV3.CV3_FILIAL=(%exp:cFilCV3%) AND CV3_CREDIT = CT1_CONTA AND CV3.CV3_SEQUEN = CT2.CT2_SEQUEN AND CV3_TABORI = 'SE1' AND CV3.%notDel% 
			LEFT JOIN %table:SE1% SE1 ON SE1.E1_FILIAL =(%exp:cFilSE1%) AND E1_NODIA = CT2_NODIA AND SE1.E1_EMISSAO BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND SE1.%notDel% 
			LEFT JOIN %table:SA1% SA1 ON SA1.A1_FILIAL =(%exp:cFilSA1%) AND A1_COD = E1_CLIENTE AND SA1.A1_LOJA = SE1.E1_LOJA AND SA1.%notDel% 
			LEFT JOIN %table:SF2% SF2 ON SF2.F2_FILIAL =(%exp:cFilSF2%) AND SF2.F2_DOC = SE1.E1_NUM AND SF2.F2_SERIE = SE1.E1_PREFIXO AND SF2.%notDel%   
			WHERE CT1.CT1_FILIAL = (%exp:cFilCT1%)
			AND SUBSTRING(CT1_CONTA,1,2) = (%exp:cSelCta%) AND CT1.%notDel%
			AND CT2.CT2_MOEDLC = (%exp:mv_par03%) AND CT2.CT2_VALOR <> 0     	
			ORDER BY CT2_DATA, CT1_CONTA, A1_CGC
			
			EndSql
		EndIf
		
	ElseIf cConta1 == "14" // CLIENTES (CUENTA 14)
		If lOracle .Or. lPostgres .Or. lDB2 .Or. lInformix

			cFilCT1 := xFilial('CT1')
			cFilCV3 := xFilial('CV3')
			cFilSE1 := xFilial('SE1')
			cFilSA1 := xFilial('SA1')

			BeginSql alias cAliasqry  			
				SELECT distinct SA1.A1_TIPDOC, SA1.A1_CGC , SA1.A1_NOME , SE1.E1_VALOR , SE1.E1_EMISSAO, CV3_SEQUEN, CT2.CT2_DEBITO, CT2.CT2_VALOR
				FROM %table:CT1% CT1, %table:CT2% CT2, %table:SE1% SE1, %table:SA1% SA1, %table:CV3% CV3
				WHERE CT1.CT1_FILIAL = (%exp:cFilCT1%)                              // FILTRO CT1 FILIAL
				AND CT1.%notDel%                                                           	// FILTRO CT1 DELET
				AND CT1.CT1_CONTA  BETWEEN (%exp:cCONTA1%) AND (%exp:cCONTA2%)   			// FILTRO CT1_CONTA
				AND CT2.CT2_FILIAL = (%exp:cFilAnt%)                                       	// FILTRO CT2 FILIAL
				AND CT2.%notDel%                                                           	// FILTRO CT2 DELET
				AND CT2.CT2_MOEDLC = (%exp:mv_par03%)                                      	// FILTRO CT2_MOEDLC MV_PAR03 //	   
				AND CV3.CV3_FILIAL = (%exp:cFilCV3%)                                // FILTRO CV3 FILIAL
				AND CV3.%notDel%                                                           	// FILTRO CV3 DELET
				AND CV3_TABORI     = 'SE1'                                                 	// FILTRO CV3_TABORI PARA SE1
				AND SE1.E1_FILIAL  = (%exp:cFilSE1%)                                // FILTRO E1 FILIAL
				AND SE1.%notDel%                                                           	// FILTRO E1 DELET
				AND SE1.E1_EMISSAO BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%)           // FILTRO E1_EMISSAO MV_PAR01 / Data inicial e MV_PAR02 final)
				AND SA1.A1_FILIAL  = (%exp:cFilSA1%)                                // FILTRO A1 FILIAL
				AND SA1.%notDel%                                                           	// FILTRO A1 DELET                                                                   
				AND CT1.CT1_CONTA  = CT2.CT2_DEBITO                                        	//  RELACIONAMENTO CT1 / CT2 devido ao parametro referente CT1_GRUPO.
				AND CT2.CT2_SEQUEN = CV3.CV3_SEQUEN                                        	//  RELACIONAMENTO CT2 / CV3 .
				AND SE1.E1_EMISSAO = CT2.CT2_DATA		                                    //  RELACIONAMENTO CT2 / SE1 .
				AND CT2_NODIA      = SE1.E1_NODIA                                          	//  RELACIONAMENTO CT2 / SE1 .
				AND SE1.E1_CLIENTE = SA1.A1_COD										       	//  RELACIONAMENTO SE1 / SA1 Referente ao cliente e RUC / CGC
				AND SE1.E1_LOJA    = SA1.A1_LOJA											//  RELACIONAMENTO SE1 / SA1 Referente ao cliente e RUC / CGC
				AND CT2.CT2_KEY    = SE1.E1_FILIAL || SE1.E1_PREFIXO || SE1.E1_NUM || SE1.E1_PARCELA || SE1.E1_TIPO
				ORDER BY SE1.E1_EMISSAO, SA1.A1_CGC , CV3_SEQUEN			                //  ORDENACAO
			EndSql
		Else
			cFilCT1 := xFilial('CT1')
			cFilCV3 := xFilial('CV3')
			cFilSE1 := xFilial('SE1')
			cFilSA1 := xFilial('SA1')
			
	 		BeginSql alias cAliasqry  			
				SELECT distinct SA1.A1_TIPDOC, SA1.A1_CGC , SA1.A1_NOME , SE1.E1_VALOR , SE1.E1_EMISSAO, CV3_SEQUEN, CT2.CT2_DEBITO, CT2.CT2_VALOR,CT2_NODIA 
				FROM %table:CT1% CT1, %table:CT2% CT2, %table:SE1% SE1, %table:SA1% SA1, %table:CV3% CV3
				WHERE CT1.CT1_FILIAL = (%exp:cFilCT1%)                              // FILTRO CT1 FILIAL
				AND CT1.%notDel%                                                           	// FILTRO CT1 DELET
				AND CT1.CT1_CONTA  BETWEEN (%exp:cCONTA1%) AND (%exp:cCONTA2%)   			// FILTRO CT1_CONTA
				AND CT2.CT2_FILIAL = (%exp:cFilAnt%)                                       	// FILTRO CT2 FILIAL
				AND CT2.%notDel%                                                           	// FILTRO CT2 DELET
				AND CT2.CT2_MOEDLC = (%exp:mv_par03%)                                      	// FILTRO CT2_MOEDLC MV_PAR03 //	   
				AND CV3.CV3_FILIAL = (%exp:cFilCV3%)                                // FILTRO CV3 FILIAL
				AND CV3.%notDel%                                                           	// FILTRO CV3 DELET
				AND CV3_TABORI     = 'SE1'                                                 	// FILTRO CV3_TABORI PARA SE1
				AND SE1.E1_FILIAL  = (%exp:cFilSE1%)                                // FILTRO E1 FILIAL
				AND SE1.%notDel%                                                           	// FILTRO E1 DELET
				AND SE1.E1_EMISSAO BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%)           // FILTRO E1_EMISSAO MV_PAR01 / Data inicial e MV_PAR02 final)
				AND SA1.A1_FILIAL  = (%exp:cFilSA1%)                                // FILTRO A1 FILIAL
				AND SA1.%notDel%                                                           	// FILTRO A1 DELET                                                                   
				AND CT1.CT1_CONTA  = CT2.CT2_DEBITO                                        	//  RELACIONAMENTO CT1 / CT2 devido ao parametro referente CT1_GRUPO.
				AND CT2.CT2_SEQUEN = CV3.CV3_SEQUEN                                        	//  RELACIONAMENTO CT2 / CV3 .
				AND SE1.E1_EMISSAO = CT2.CT2_DATA		                                    //  RELACIONAMENTO CT2 / SE1 .
				AND CT2_NODIA      = SE1.E1_NODIA                                          	//  RELACIONAMENTO CT2 / SE1 .
				AND SE1.E1_CLIENTE = SA1.A1_COD										       	//  RELACIONAMENTO SE1 / SA1 Referente ao cliente e RUC / CGC
				AND SE1.E1_LOJA    = SA1.A1_LOJA											//  RELACIONAMENTO SE1 / SA1 Referente ao cliente e RUC / CGC
				AND CT2.CT2_KEY    = SE1.E1_FILIAL + SE1.E1_PREFIXO + SE1.E1_NUM + SE1.E1_PARCELA + SE1.E1_TIPO
				ORDER BY SE1.E1_EMISSAO, SA1.A1_CGC , CV3_SEQUEN			                //  ORDENACAO
			EndSql
		EndIf	  
		
	elseif cConta1 == "40" // DETALHE DE SALDO DA CONTA 40 - TRIBUTOS A PAGAR
		cFilCT7 := xFilial('CT7')
		cFilCT1 := xFilial('CT1')

		BeginSql alias cAliasqry

			SELECT CT7_CONTA, CT1_DESC01, SUM( CT7_DEBITO ) AS CT7_DEBITO, SUM( CT7_CREDIT ) AS CT7_CREDIT
			FROM %table:CT7% CT7
			LEFT JOIN %table:CT1% CT1 ON CT1_CONTA = CT7_CONTA
			WHERE CT7.%notDel% AND
			CT7_FILIAL = (%exp:cFilCT7%) AND
			CT7_TPSALD = '1' AND
			CT7_MOEDA = (%exp:MV_PAR03%) AND
			substring( CT7_CONTA, 1, 2 ) = '40' AND
			CT7_DATA BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND
			CT1_FILIAL = (%exp:cFilCT1%) AND
			CT1.%notDel%
			GROUP BY CT7_CONTA, CT1_DESC01
			ORDER BY CT7_CONTA
			
		EndSql
		
	ElseIf cConta1 == "41" // DETALHE DE SALDO DA CONTA 41 - REMUNERACAO A PAGAR

		cFilCT1 := xFilial('CT1')
		cFilCT2 := xFilial('CT2')
		cFilSRA := xFilial('SRA')

		BeginSql alias cAliasqry

			SELECT CT1_CONTA, CT1_DESC01, RA_MAT, RA_NOME, RA_TPDOCTO, RA_RG, CT2_DATA, CT2_DEBITO, CT2_CREDIT, CT2_VALOR, CT2_EC05DB, CT2_EC05CR
			FROM %table:CT1% CT1
			LEFT JOIN %table:CT2% CT2 ON CT2.CT2_FILIAL=(%exp:cFilCT2%) AND CT2_DEBITO = CT1_CONTA AND CT2.CT2_DATA BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND CT2.%notDel%  
			LEFT JOIN %table:SRA% SRA ON SRA.RA_FILIAL = (%exp:cFilSRA%) AND	RA_RG <> ' ' AND ( RA_RG = CT2_EC05DB OR RA_RG = CT2_EC05CR ) AND SRA.%notDel%
			WHERE CT1.CT1_FILIAL = (%exp:cFilCT1%)
			AND SUBSTRING(CT1_CONTA,1,2) = (%exp:cSelCta%) AND CT1.%notDel%  
			AND CT2.CT2_MOEDLC = (%exp:mv_par03%) AND CT2.CT2_VALOR <> 0                	
			UNION
			SELECT CT1_CONTA, CT1_DESC01, RA_MAT, RA_NOME, RA_TPDOCTO, RA_RG, CT2_DATA, CT2_DEBITO, CT2_CREDIT, CT2_VALOR, CT2_EC05DB, CT2_EC05CR
			FROM %table:CT1% CT1
			LEFT JOIN %table:CT2% CT2 ON CT2.CT2_FILIAL=(%exp:cFilCT2%) AND CT2_CREDIT = CT1_CONTA AND CT2.CT2_DATA BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND CT2.%notDel%  
			LEFT JOIN %table:SRA% SRA ON SRA.RA_FILIAL = (%exp:cFilSRA%) AND	RA_RG <> ' ' AND ( RA_RG = CT2_EC05DB OR RA_RG = CT2_EC05CR ) AND SRA.%notDel%
			WHERE CT1.CT1_FILIAL = (%exp:cFilCT1%)
			AND SUBSTRING(CT1_CONTA,1,2) = (%exp:cSelCta%) AND CT1.%notDel%  
			AND CT2.CT2_MOEDLC = (%exp:mv_par03%) AND CT2.CT2_VALOR <> 0                	
			ORDER BY CT2_DATA, CT1_CONTA, RA_MAT


		EndSql  

	ElseIf cConta1 == "49" // DETALHE DE SALDO DA CONTA 49

		cFilCT1 := xFilial('CT1')
		cFilCT2 := xFilial('CT2')
		cFilCV3 := xFilial('CV3')
		cFilSA2 := xFilial('SA2')
		cFilSE2 := xFilial('SE2')
		
		BeginSql alias cAliasqry
			
	  		SELECT CT1.CT1_CONTA,CT1.CT1_DESC01,CT2.CT2_DATA,CT2.CT2_VALOR,CT2.CT2_DEBITO,CT2.CT2_CREDIT,CT2_EC05DB,CT2_EC05CR,CT2.CT2_NODIA,CV3.CV3_SEQUEN,SA2.A2_NOME,SA2.A2_CGC,SA2.A2_TIPDOC,SE2.E2_EMISSAO,SE2.E2_NUM
			FROM %table:CT1% CT1 
			LEFT JOIN %table:CT2% CT2 ON CT2.CT2_FILIAL=(%exp:cFilCT2%) AND CT2_DEBITO = CT1_CONTA AND CT2.CT2_DATA BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND CT2.%notDel%  
			LEFT JOIN %table:CV3% CV3 ON CV3.CV3_FILIAL=(%exp:cFilCV3%) AND CV3_DEBITO = CT1_CONTA AND CV3.CV3_SEQUEN = CT2.CT2_SEQUEN AND CV3_TABORI = 'SE2' AND CV3.%notDel% 
			LEFT JOIN %table:SE2% SE2 ON SE2.E2_FILIAL =(%exp:cFilSE2%) AND E2_NODIA = CT2_NODIA AND SE2.E2_EMISSAO BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND SE2.%notDel% 
			LEFT JOIN %table:SA2% SA2 ON SA2.A2_FILIAL =(%exp:cFilSA2%) AND A2_COD = E2_FORNECE AND A2_LOJA = E2_LOJA AND SA2.%notDel% 
			WHERE CT1.CT1_FILIAL = (%exp:cFilCT1%)
			AND SUBSTRING(CT1_CONTA,1,2) = (%exp:cSelCta%) AND CT1.%notDel%  
			AND CT2.CT2_MOEDLC = (%exp:mv_par03%) AND CT2.CT2_VALOR <> 0                	
			UNION
	  		SELECT CT1.CT1_CONTA,CT1.CT1_DESC01,CT2.CT2_DATA,CT2.CT2_VALOR,CT2.CT2_DEBITO,CT2.CT2_CREDIT,CT2_EC05DB,CT2_EC05CR,CT2.CT2_NODIA,CV3.CV3_SEQUEN,SA2.A2_NOME,SA2.A2_CGC,SA2.A2_TIPDOC,SE2.E2_EMISSAO,SE2.E2_NUM
			FROM %table:CT1% CT1 
			LEFT JOIN %table:CT2% CT2 ON CT2.CT2_FILIAL=(%exp:cFilCT2%) AND CT2_CREDIT = CT1_CONTA AND CT2.CT2_DATA BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND CT2.%notDel%  
			LEFT JOIN %table:CV3% CV3 ON CV3.CV3_FILIAL=(%exp:cFilCV3%) AND CV3_CREDIT = CT1_CONTA AND CV3.CV3_SEQUEN = CT2.CT2_SEQUEN AND CV3_TABORI = 'SE2' AND CV3.%notDel% 
			LEFT JOIN %table:SE2% SE2 ON SE2.E2_FILIAL =(%exp:cFilSE2%) AND E2_NODIA = CT2_NODIA AND SE2.E2_EMISSAO BETWEEN (%exp:MV_PAR01%) AND (%exp:MV_PAR02%) AND SE2.%notDel% 
			LEFT JOIN %table:SA2% SA2 ON SA2.A2_FILIAL =(%exp:cFilSA2%) AND A2_COD = E2_FORNECE AND A2_LOJA = E2_LOJA AND SA2.%notDel% 
			WHERE CT1.CT1_FILIAL = (%exp:cFilCT1%)
			AND SUBSTRING(CT1_CONTA,1,2) = (%exp:cSelCta%) AND CT1.%notDel%  
			AND CT2.CT2_MOEDLC = (%exp:mv_par03%) AND CT2.CT2_VALOR <> 0                	
			ORDER BY CT2_DATA, CT1_CONTA, A2_CGC

		EndSql		
		
	Endif
	
	DBSelectArea(cAliasqry)
	DBGOTOP()
	
	oREPORT:SETMETER(RECCOUNT())
	nSaldoFin := 0
	If cConta1 $ '16;41' .And. (cAliasqry)->(!Eof())
		nTotQuebra := 0
		cQuebra := (cAliasqry)->(CT1_CONTA)
	EndIf		
	DO WHILE (cAliasqry)->(!Eof())
	 	nReg++	
		IF oREPORT:CANCEL()
			EXIT
		ENDIF
		
		oSECTION1:INIT()
		
		If cConta1 == "40"
			nValor := (cAliasqry)->CT7_CREDIT - (cAliasqry)->CT7_DEBITO
			oSection1:Cell("CCODIGO" ):SetBlock( { || (cAliasqry)->CT7_CONTA } )
			oSection1:Cell("CDESCRI" ):SetBlock( { || (cAliasqry)->CT1_DESC01  } )
			oSection1:Cell("NVALOR"  ):SetBlock( { || nValor } )

			nSaldoFin += nValor

		ElseIf cConta1 == "41"
			If Substr((cAliasqry)->CT2_CREDIT,1,2)=cConta1
				nValor=(cAliasqry)->CT2_VALOR*(-1)
			Else
				nValor=(cAliasqry)->CT2_VALOR
			Endif				
			oSection1:Cell("CCODIGO" ):SetBlock( { || PadC( (cAliasqry)->CT1_CONTA,  10 ) } )
			oSection1:Cell("CDESCRI" ):SetBlock( { || PadR( (cAliasqry)->CT1_DESC01, 40 ) } )
			oSection1:Cell("CCODIGO2" ):SetBlock( { || (cAliasqry)->RA_MAT } )
			oSection1:Cell("CDESCRI2" ):SetBlock( { || (cAliasqry)->RA_NOME  } )
			oSection1:Cell("CTIPO" ):SetBlock( { || (cAliasqry)->RA_TPDOCTO } )
			oSection1:Cell("CRG" ):SetBlock( { || (cAliasqry)->RA_RG  } )
			oSection1:Cell("NVALOR"  ):SetBlock( { || nValor } )

			nSaldoFin += nValor 
			
		Elseif cConta1 == "49"
			If Substr((cAliasqry)->CT2_CREDIT,1,2)=cConta1
				nValor=(cAliasqry)->CT2_VALOR*(-1)
			Else
				nValor=(cAliasqry)->CT2_VALOR
			Endif			
				
			oSection1:Cell("CDESCRI" )	:SetBlock( { || (cAliasqry)->CT1_DESC01 } )
			oSection1:Cell("CNUM" )		:SetBlock( { || (cAliasqry)->E2_NUM } )
			oSection1:Cell("NVALOR"  )	:SetBlock( { || nValor } )

			nSaldoFin += nValor
			
		Else
			If Substr((cAliasqry)->CT2_DEBITO,1,2)=cConta1
				nValor=(cAliasqry)->CT2_VALOR
			Else
				nValor=(cAliasqry)->CT2_VALOR*(-1)
			Endif				
			oSection1:Cell("CTIPO"     ):SetBlock( { || (cAliasqry)->A1_TIPDOC } )
			If cConta1 == '16'
				nTotQuebra += nValor
				oSection1:Cell("CNUMERO"   ):SetBlock( { || If ((cAliasqry)->A1_TIPDOC == '01',(cAliasqry)->A1_PFISICA,(cAliasqry)->A1_CGC) } )
			Else
				oSection1:Cell("CNUMERO"   ):SetBlock( { || (cAliasqry)->A1_CGC } )
			EndIf
			oSection1:Cell("CNOME"	   ):SetBlock( { || (cAliasqry)->A1_NOME} )						
			oSection1:Cell("NVALOR"    ):SetBlock( { || nValor } )
			oSection1:Cell("DTPGTO"    ):SetBlock( { || STOD((cAliasqry)->E1_EMISSAO) } )
			nSaldoFin += nValor
		EndIf

		IF cConta1 == "19"
 			oSection1:Cell("CDOCUM"    ):SetBlock( { || (cAliasqry)->E1_NUM  } )
		ENDIF
				
		oSECTION1:PRINTLINE()
		
		DBSELECTAREA(cAliasqry)
		DBSKIP()
		
		If cConta1 $ '16;41' .And. ( cQuebra != (cAliasqry)->CT1_CONTA .OR. (cAliasqry)->(Eof()) )
			CTB461Tot({{"TOTVAL",nTotQuebra}},"",cConta1)
			oSection1:SetCellBorder(1)
			cQuebra := (cAliasqry)->(CT1_CONTA)
			nTotQuebra := 0
		EndIf                                 
		
		// oREPORT:SKIPLINE()
		oREPORT:INCMETER()
		
	ENDDO
	
	If nReg == 0  
		oReport:PrintText(" ")
		oReport:PrintText(" ")
		oReport:PrintText(STR0057)
	Else  
		CTB461Tot({{"TOTVAL",nSaldoFin}})
		oReport:EndPage()
		oReport:SetPageNumber(1)
	Endif
	
Next nK

DBSelectArea(cAliasqry)
DBGOTOP()
 
If MV_PAR05 == 1           
	IF MSGYESNO(STR0065) 
	   Processa({|| GerArq(AllTrim(MV_PAR06),cAliasqry)},,STR0066)
	Endif   
EndIf
dbCloseArea()

cFilAnt := cFilOld
RestArea(aAreaSM0)
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCtDelSx1  บAutor  ณMARCOS HIRAKAWA     บ Data ณ  04/15/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Excluir perguntas do SX1 se for acima da quantidade -nQtd1 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ cPERGSX1( cx1_grupo , nQtd1)                               บฑฑ
ฑฑบ          ณ cx1_grupo -> C๓digo da Pergunta no SX1                     บฑฑ
ฑฑบ          ณ nQtd1 ->  nova quantidade de perguntas                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSx1(cPERGSX1)
Local nQtd1		:= 6
Local nI		:= 0 
Local nJ		:= 0
Local aSx1		:= {}
Local aEstrut	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local aHelpPor	:= {}
Local aArea1	:= Getarea()

aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME","X1_HELP","X1_PICTURE"}

cPERGSX1	:= UPPER(PadR(cPERGSX1,Len(SX1->X1_GRUPO)))
DBSELECTAREA("SX1")
DBSETORDER1(1)
If msSeek( cPERGSX1 )
	nREG:= SX1->(RECNO())
	COUNT TO nI1 WHILE (UPPER(SX1->X1_GRUPO) == cPERGSX1) .AND. SX1->(!EOF())
	IF nI1 <> 0 .AND. nI1 > nQtd1
		msGoto(nREG)
		Do While SX1->(!EOF()) .And. (UPPER(SX1->X1_GRUPO) == cPERGSX1)
			RecLock("SX1",.F.)
			SX1->(DbDelete())
			SX1->(MsUnlock())
			SX1->(dbSkip())
		EndDo
	Endif
EndIf
aAdd(aSx1, {cPERGSX1,"01", "Data inicial", "Fecha inicial", "Initial date",;
			"MV_CH1", "D", 8, 0, 0,"G", "", "MV_PAR01", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S","",""})
aAdd(aSx1, {cPERGSX1,"02", "Data final", "Fecha final","Final date",;
			"MV_CH2", "D", 8, 0, 0,"G", "", "MV_PAR02", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S","","" })
aAdd(aSx1, {cPERGSX1,"03", "Moeda", "Moneda","Currency",;
			"MV_CH3", "C", 2, 0, 0,"G", "", "MV_PAR03", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "CTO", "", "S","","" })
aAdd(aSx1, {cPERGSX1,"04","Seleciona Filiais?","ฟSelecciona Sucursales?","Select Branches ?",;
			"MV_CH4", "N", 1, 0, 0,"C","","MV_PAR04","Sim","Si","Yes","" ,"","Nao","No","No","",;
			"","","","","","","","","","","","","","","","   ","","S"})

aAdd(aSx1, {cPERGSX1,"05","Gera Arquivo?","ฟGenera Archivo?","Generates file?",; 
			"MV_CH5", "N", 1, 0, 0,"C","","MV_PAR05","Sim","Si","Yes","" ,"","Nao","No","No","",;
			"","","","","","","","","","","","","","","","","","S"})
			
aAdd(aSx1, {cPERGSX1,"06", "Diretorio?", "Directorio?","Directory?",; 
			"MV_CH6", "C", 40, 0, 0,"G", "", "MV_PAR06", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "DIR", "", "","","" })
			
			
			
dbSelectArea("SX1")
dbSetOrder(1)
For nI:= 1 To Len(aSX1)
	If !Empty(aSX1[nI][1])
		If !msSeek(aSX1[nI,1]+aSX1[nI,2])
			lSX1 := .T.
			RecLock("SX1",.T.)
			For nJ:=1 To Len(aSX1[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX1[nI,nJ])
				EndIf
			Next 
			MsUnLock()
			dbCommit()
		EndIf
	EndIf
Next
/*..*/
AADD(aHelpPor,"Informe a data inicial do intervalo de")
AADD(aHelpPor,"datas para que se obtenha o resultado")
AADD(aHelpPor,"desejado no relat๓rio.")
Aadd(aHelpSpa,"Digite la fecha inicial del intervalo")
Aadd(aHelpSpa,"de fechas para que se obtenga el")
Aadd(aHelpSpa,"resultado deseado en el informe.")
Aadd(aHelpEng,"Enter the initial date of the dates")
Aadd(aHelpEng,"interval in order to obtain the desired")
Aadd(aHelpEng,"result in the bank statement.")
PutSX1Help("P." + AllTrim(cPERGSX1) + "01.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}
/*..*/
AADD(aHelpPor,"Informe a data final do intervalo de")
AADD(aHelpPor,"datas para que se obtenha o resultado")
AADD(aHelpPor,"desejado no relat๓rio.")
Aadd(aHelpSpa,"Digite la fecha final del intervalo")
Aadd(aHelpSpa,"de fechas para que se obtenga el")
Aadd(aHelpSpa,"resultado deseado en el informe.")
Aadd(aHelpEng,"Enter the final date of the dates")
Aadd(aHelpEng,"interval in order to obtain the desired")
Aadd(aHelpEng,"result in the bank statement.")
PutSX1Help("P." + AllTrim(cPERGSX1) + "02.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}
/*..*/
AADD(aHelpPor,"Informe a moeda desejada para este")
AADD(aHelpPor,"relat๓rio.")
Aadd(aHelpSpa,"Indique la moneda deseada para este")
Aadd(aHelpSpa,"informe.")
Aadd(aHelpEng,"Enter the currency for this report.")
PutSX1Help("P." + AllTrim(cPERGSX1) + "03.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}
/*..*/
AADD(aHelpPor,"Escolha Sim se deseja selecionar")        
AADD(aHelpPor,"as filiais.")
Aadd(aHelpSpa,"Escoja Si, cuando desee seleccionar")
Aadd(aHelpSpa,"las sucursales")
Aadd(aHelpEng,"Choose Yes if you want to select")
Aadd(aHelpEng,"branches.")
PutSX1Help("P." + AllTrim(cPERGSX1) + "04.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}
/*..*/
AADD(aHelpPor,"Informe se deve ser gerado o arquivo magnetico")        
Aadd(aHelpSpa,"Informe si debe generar arquivo magnetico")
Aadd(aHelpEng,"Generate a magnetic file")
PutSX1Help("P." + AllTrim(cPERGSX1) + "05.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}
/*..*/
AADD(aHelpPor,"Diretorio do arquivo")        
Aadd(aHelpSpa,"Directorio de los archivos")
Aadd(aHelpEng,"Directory file determination")
PutSX1Help("P." + AllTrim(cPERGSX1) + "06.",aHelpPor,aHelpEng,aHelpSpa,.T.)
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}

RestArea(aArea1)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBR461DefบAutor  ณMarcello            บFecha ณ  05/03/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInicia o relatorio conforme especificacao                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTB - Inventarios e balancos - Peru                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTB461Def(cReport,cTitulo,cPerg,cDesc,cAcao)
Local nX	:= 0
Local nY	:= 0

Default cReport	:= ""
Default cTitulo	:= ""
Default cPerg	:= ""
Default cDesc	:= ""
Default cAcao	:= ""

If Type("aRelatorio") <> "A"
	aRelatorio := {}
Endif
oReport	:= TReport():New(cReport,cTitulo,cPerg,,cDesc) 
oReport:SetTotalInLine(.F.)
oReport:EndPage(.T.)
oReport:SetPortrait(.T.)  
oReport:SetEdit(.T.)
oReport:OnPageBreak({|| CTB461Cab()})
oReport:HideFooter()   
oReport:SetEdit(.F.)                   // Nใo permite personilizar o relat๓rio, desabilitando o botใo <Personalizar>
If !Empty(cAcao)
	oReport:SetAction(&cAcao.)
Endif
For nX := 2 To Len(aRelatorio)
	aRelatorio[nX,1] := TRSection():New( oReport,"",,,.F.,.F.,,,,,,,,,,.F./*AutoAjuste*/,)
	aRelatorio[nX,1]:SetHeaderBreak(.F.)
	aRelatorio[nX,1]:SetHeaderSection(.F.)
	aRelatorio[nX,1]:SetLinesBefore(0)
	For nY := 2 To Len(aRelatorio[nX])
		TRCell():New(aRelatorio[nX,1],aRelatorio[nX,nY,1],,,aRelatorio[nX,nY,2]/*Picture*/,,/*lPixel*/,If(!Empty(aRelatorio[nX,nY,4]),aRelatorio[nX,nY,4],Nil)/*CodeBlock*/,aRelatorio[nX,nY,3])  //"TIPO"
	Next
Next
Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBR461CABบAutor  ณMarcello            บFecha ณ  05/03/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o cabecalho padrao para os livros de inventario e   บฑฑ
ฑฑบ          ณbalancos                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTB - Inventarios e balancos - Peru                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTB461Cab()
Local nX	:= 0

If Type("aRelatorio") <> "A"
	aRelatorio := {}
Endif
For nX := 4 To Len(aRelatorio)
	aRelatorio[nX,1]:Init()
	aRelatorio[nX,1]:PrintLine()
Next
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBR461DimบAutor  ณMarcello            บFecha ณ  05/03/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDefine o tamanho das celulas para impressao do relatorio    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTB - Inventarios e balancos - Peru                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTB461Dim(oReport)
Local nAreaImp	:= 0
Local nX		:= 0
Local nY		:= 0


If Type("aRelatorio") <> "A"
	aRelatorio := {}
Endif
nAreaImp := oReport:GetWidth() / oReport:GetFontSize()[2]
For nX := 2 To Len(aRelatorio)
	For nY := 1 To (Len(aRelatorio[nX]) - 1)
		aRelatorio[nX,1]:Cell(nY):SetSize(nAreaImp * aRelatorio[1,nY])
		cBorda := aRelatorio[nX,nY+1,5]
		If "1" $ cBorda
			aRelatorio[nX,1]:Cell(nY):SetBorder("LEFT")
		Endif
		If "2" $ cBorda
			aRelatorio[nX,1]:Cell(nY):SetBorder("TOP")
		Endif
		If "3" $ cBorda
			aRelatorio[nX,1]:Cell(nY):SetBorder("RIGHT")
		Endif
		If "4" $ cBorda
			aRelatorio[nX,1]:Cell(nY):SetBorder("BOTTOM")
		Endif
	Next
Next
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBR461TotบAutor  ณMarcello            บFecha ณ  05/03/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime a sessao de total do relatorio                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTB - Inventarios e balancos - Peru                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTB461Tot(aValores, cTitulo,cConta)
Local nX	:= 0

Default aValores	:= {}
Default cTitulo := STR0030

If Type("aRelatorio") <> "A"
	aRelatorio := {}
Endif
If cTitulo != STR0030
	If cConta $  '16|42'
		aRelatorio[3,1]:Cell("TOTFIL3"):SetValue(cTitulo)
	ElseIf cConta == '41'
		aRelatorio[3,1]:Cell("TOTFIL6"):SetValue(cTitulo)
	ElseIf cConta == '46'
		aRelatorio[3,1]:Cell("TOTFIL5"):SetValue(cTitulo)
	EndIf
EndIf
If !Empty(aValores)
	aRelatorio[3,1]:Init()
	For nX := 1 To Len(aValores)
		aRelatorio[3,1]:Cell(aValores[nX,1]):SetValue(aValores[nX,2])
	Next nX
	aRelatorio[3,1]:PrintLine()
Endif
If cTitulo != STR0030
	If cConta $  '16|42'
		aRelatorio[3,1]:Cell("TOTFIL3"):SetValue(STR0040+ " " +STR0030)
	ElseIf cConta == '41'
		aRelatorio[3,1]:Cell("TOTFIL6"):SetValue(STR0030)
	ElseIf cConta == '46'
		aRelatorio[3,1]:Cell("TOTFIL5"):SetValue(STR0030)
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTB461CabLบAutor  ณMarcello            บFecha ณ  05/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o cabecalho padrao para os livros                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTB - Inventarios e balancos - Peru                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTB461CabL(oReport,titulo,dDataIni,dDataFim,lFilial)
Local aCabec  := {}
Local cChar   := chr(160)  // caracter dummy para alinhamento do cabe็alho
Local nAno    := YEAR(dDataIni)
Local cConta  := Alltrim(CT1->CT1_CONTA)

Default titulo		:= ""
Default dDataIni	:= dDataBase
Default dDataFim	:= dDataBase
Default lFilial		:= .F.

RptFolha := GetNewPar( "MV_CTBPAG" , RptFolha )

Aadd(aCabec,"__LOGOEMP__") 
Aadd(aCabec,cChar)

If cConta = '10'
	Aadd(aCabec,STR0064 + " 3.2: " + Alltrim(STR0013) + ":" + cChar + AllTrim(titulo))
ElseIf cConta = '12'
	Aadd(aCabec,STR0064 + " 3.3: " + Alltrim(STR0013) + ":" + cChar + AllTrim(titulo))
ElseIf cConta = '14'
	Aadd(aCabec,STR0064 + " 3.4: " + Alltrim(STR0013) + ":" + cChar + AllTrim(titulo))
ElseIf cConta = '16'
	Aadd(aCabec,STR0064 + " 3.5: " + Alltrim(STR0013) + ":" + cChar + AllTrim(titulo))
ElseIf cConta = '19'
	Aadd(aCabec,STR0064 + " 3.6: " + Alltrim(STR0013) + ":" + cChar + AllTrim(titulo)) 
ElseIf cConta = '41'
	Aadd(aCabec,STR0064 + " 3.11: " + Alltrim(STR0013) + ":" + cChar + AllTrim(titulo))	
ElseIf cConta = '42'
	Aadd(aCabec,STR0064 + " 3.12: " + Alltrim(STR0013) + ":" + cChar + AllTrim(titulo))
ElseIf cConta = '46'
	Aadd(aCabec,STR0064 + " 3.13: " + Alltrim(STR0013) + ":" + cChar + AllTrim(titulo))
ElseIf cConta = '47'
	Aadd(aCabec,STR0064 + " 3.14: " + Alltrim(STR0013) + ":" + cChar + AllTrim(titulo))
ElseIf cConta = '49'
	Aadd(aCabec,STR0064 + " 3.15: " + Alltrim(STR0013) + ":" + cChar + AllTrim(titulo))
Else
	Aadd(aCabec," " + Alltrim(STR0013) + ":" + cChar + AllTrim(titulo))
EndIf    

Aadd(aCabec," Ejercicio:" + cChar + Alltrim(STR(nAno)))//DTOC(dDataIni) + STR0005 + DTOC(dDataFim))
Aadd(aCabec, STR0050 + cChar + Alltrim(SM0->M0_CGC)) 
Aadd(aCabec, STR0058 + cChar + AllTrim( SM0->M0_NOMECOM ))                              
If lFilial
	Aadd(aCabec,AllTrim(OemToAnsi(STR0007)) + cChar + cFilAnt)
Endif
Aadd(aCabec,Alltrim(RptFolha) + cChar + AllTrim(Transform(oReport:Page(),'999999')))
Return(Aclone(aCabec))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTB461PIC บAutor  ณMicrosiga           บFecha ณ  04/04/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ctb461Pic(nDecimais)
Local nTamPic		:= 0
Local nGrpMil		:= 0
Local nPos			:= 0
Local cPic			:= ""

Default nDecimais	:= 0
Default aTamVal 	:= TamSX3("CT2_VALOR")

nTamPic := aTamVal[1]
If aTamVal[2] <> 0
	nTamPic -= (aTamVal[2] + 1)
Endif
nTamPic += 4
nGrpMil := nTamPic / 3
nTamPic += NoRound(nGrpMil,0)
If (nGrpMil - NoRound(nGrpMil,0)) == 0
   nTamPic--
Endif
If nDecimais > 0
	nTamPic += (nDecimais + 1)
Endif
cPic := TM(0,nTamPic,nDecimais)
nPos := At("9",cPic)
cPic := AllTrim(Substr(cPic,1,nPos-1)) + ") " + Alltrim(Substr(cPic,nPos))
Return(cPic)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ Funcao     ณ GerArq   ณ Autor ณ                     ณ Data ณ 10.05.2016 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Descricao  ณ 3.3, 3.4, 3.5, 3.6, 3.11 LIBRO DE INVENTARIOS Y BALANCES   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Parametros ณ cDir - Diretorio de criacao do arquivo.                    ณฑฑ
ฑฑณ            ณ cArq - Nome do arquivo com extensao do arquivo.            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Retorno    ณ Nulo                                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso        ณ Fiscal Peru                  - Arquivo Magnetico           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function GerArq(cDir,cAliasqry)

Local nHdl  := 0
Local cLin  := ""
Local cSep  := "|"
Local nCont := 0
Local cArq  := ""
Local nT1   := 0

FOR nCont:=LEN(ALLTRIM(cDir)) TO 1 STEP -1
	IF SUBSTR(cDir,nCont,1)=='\'
		cDir:=Substr(cDir,1,nCont)
		EXIT
	ENDIF	
NEXT

DBSelectArea(cAliasqry)
DBGOTOP()
 
cArq += "LE"                                  // Fixo  'LE'
cArq +=  AllTrim(SM0->M0_CGC)                 // Ruc
cArq +=  AllTrim(Str(Year(MV_PAR02)))         // Ano
cArq +=  AllTrim(Strzero(Month(MV_PAR02),2))  // Mes
cArq +=  AllTrim(Strzero(Day(MV_PAR02),2))    // Dia
If cConta1 == "14"
	cArq += "030400" 						  // Fixo '030400'
ElseIf 	cConta1 == "16" .Or. cConta1 == "17"
	cArq += "030500" 	                      // Fixo '030500'
ElseIf 	cConta1 == "19"	
	cArq += "030600"                          // Fixo '030600'
ElseIf cConta1 == "41"	
	cArq += "031100"                          // Fixo '031100'
ElseIf cConta1 == "12"	.Or. cConta1 == "13"
	cArq += "030300"                          // conta12  Fixo '030300'
EndIf	                           
cArq += "01"                         
cArq += "1"
cArq += "1"
cArq += "1"
cArq += "1"
cArq += ".TXT" // Extensao

nHdl := fCreate(cDir+cArq)
If nHdl <= 0
	ApMsgStop(STR0067)
Else
		
		DO WHILE (cAliasqry)->(!Eof())
		
			cLin := ""
			
			If cConta1 == "41"
				//01 - Periodo
				cLin += SubStr(DTOS(mv_par02),1,8)
				cLin += cSep			
				
				//02 - C๓digo ฺnico de la Operaci๓n (CUO), que es la llave ๚nica o clave ๚nica o clave primaria del 
				//software contable que identifica de manera unํvoca el asiento contable. Debe ser el mismo consignado en el Libro Diario.
				cLin += AllTrim(CT2_NODIA)
				cLin += cSep			
				
				//03 - N๚mero correlativo del asiento contable identificado en el campo 2. 
				cLin += "M" + Right(AllTrim(CT2_NODIA),9)		
				cLin += cSep			
				
				//04 - C๓digo de la cuenta contable desagregado en subcuentas al nivel mแximo de dํgitos utilizado, seg๚n la estructura 5.3
				cLin += AllTrim(CT1_CONTA)
				
				//05 - Tipo de Documento de Identidad del trabajador
				cLin += AllTrim(RA_TPDOCTO)
				cLin += cSep		
				
				//06 - N๚mero de Documento de Identidad del trabajador
				cLin += AllTrim(RA_RG)
				cLin += cSep				
				
				//07 - C๓digo del trabajador
				cLin += AllTrim(RA_MAT)
				cLin += cSep					
				
				//08 - Apellidos y Nombres del trabajador
				cLin += AllTrim(RA_NOME)
				cLin += cSep			
				
				//09 - Saldo Final
		        cLin +=	AllTrim(StrTran(Transform(CT2_VALOR,"@E 999999999.99"),",","."))
		        cLin += cSep				
				
				//10 - Indica el estado de la operaci๓n
				cLin += "1"
				cLin += cSep			
								
			Else
			
				//01 - Periodo
				cLin += SubStr(DTOS(mv_par02),1,8)
				cLin += cSep
				
				//02 - C๓digo ฺnico de la Operaci๓n (CUO), que es la llave ๚nica o clave ๚nica o clave primaria del software contable que identifica de 
				//     manera unํvoca el asiento contable. Debe ser el mismo consignado en el Libro Diario.
				cLin += AllTrim(CT2_NODIA)
				cLin += cSep		
						
				//03 - N๚mero correlativo del asiento contable identificado en el campo 2. 
				cLin += "M" + Right(AllTrim(CT2_NODIA),9)		
				cLin += cSep		
				
				//04 - Tipo de Documento de Identidad del cliente		
				cLin += Right(AllTrim(A1_TIPDOC),1)
				cLin += cSep		
				
				//05 - N๚mero de Documento de Identidad del cliente
				cLin += AllTrim(A1_CGC)
				cLin += cSep		
						
				//06 - Apellidos y Nombres, Denominaci๓n o Raz๓n Social del cliente
				cLin += AllTrim(A1_NOME)
				cLin += cSep		
				
				If cConta1 == "19"
				//07 - Tipo de Comprobante de Pago de la cuenta por cobrar provisionada, en caso sea aplicable - TABELA 10		
					If Empty((cAliasqry)->F2_TPDOC)
						cLin += "00"
					Else		
						cLin += (cAliasqry)->F2_TPDOC
					EndIf
				Else			
				//07 - Fecha de emisi๓n o fecha de referencia del Comprobante de Pago
					cData := ""
					cData := STOD(E1_EMISSAO)
					cLin += SubStr(DTOC(cData),1,6)+SubStr(DTOS(cData),1,4)
				EndIf
				
				cLin += cSep		
				
				If cConta1 == "19"
				//08 - N๚mero serie del comprobante de pago o documento o n๚mero de serie de la maquina registradora de la cuenta por cobrar provisionada, en caso sea aplicable		
					cSerNf := ""
					cSerNf := (cAliasqry)->F2_SERIE
					nT1 := Len(cSerNf)+1
															
					For nT1:= Len(cSerNf)+1 to 4
						cSerieNf:="0"+cSerNf
					Next
					
					cSerNf := cSerieNf
															
					cLin += Alltrim(cSerNf)
											
				ElseIf cConta1 == "14"
				//08 - Monto de cada cuenta por cobrar del accionista, socio o personal
					cLin += AllTrim(StrTran(Transform(CT2_VALOR,"@E 999999999.99"),",","."))			
				Else					
				//08 - Monto de cada cuenta por cobrar del cliente
					cLin += AllTrim(StrTran(Transform(CT2_VALOR,"@E 999999999.99"),",","."))			
				EndIf
				cLin += cSep
				
				If cConta1 == "19"
				//09 - N๚mero de Comprobante de Pago de la cuenta por cobrar provisionada, en caso sea aplicable
					cLin += Right(AllTrim(E1_NUM),8)  // Validou apenas com 8
				Else		
				//09 - Indica el estado de la operaci๓n 		
					cLin += "1"
				EndIf	
				cLin += cSep
				
				If cConta1 == "19"
				//10 - Fecha de emisi๓n del Comprobante de Pago o Fecha de inicio de la operaci๓n
					cData := ""
					cData := STOD(E1_EMISSAO)
					cLin += SubStr(DTOC(cData),1,6)+SubStr(DTOS(cData),1,4)
					cLin += cSep
				EndIf	
				
				If cConta1 == "19"
				//11 - Monto de cada provisi๓n del deudor
				
					If Substr((cAliasqry)->CT2_DEBITO,1,2)=cConta1
						cLin += AllTrim(StrTran(Transform((cAliasqry)->CT2_VALOR,"@E 999999999.99"),",","."))
						cLin += cSep
					Else
						cLin += AllTrim(StrTran(Transform((cAliasqry)->CT2_VALOR*(-1),"@E 999999999.99"),",",".")) // TEM QUE SER NEGATIVO OU 0.00
						cLin += cSep
					Endif	
				
				EndIf	
								
				If cConta1 == "19"
				//12 - Indica el estado de la operaci๓n
					cLin += "1"
					cLin += cSep
				EndIf	
			
			EndIf
										
			cLin += chr(13)+chr(10)
			fWrite(nHdl,cLin)
					
			dbSelectArea(cAliasqry)
			dbSkip() 
		
		EndDo
		fClose(nHdl)
	 MsgAlert(STR0068)
EndIf

Return Nil
