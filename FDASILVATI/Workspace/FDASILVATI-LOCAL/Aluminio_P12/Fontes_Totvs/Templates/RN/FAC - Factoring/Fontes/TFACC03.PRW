#include "protheus.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TFACC03  º Autor ³ Jose Choite Kita Jrº Data ³  02/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Consulta Titulos em Aberto                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function TFACC03
Private aVetor  := {" "}
Private lSai := .f.
Private oFont:=TFont():New( "Mono AS", 6, 15 )
ChkTemplate("FAC")

cCodCli := space(6)
cLoja   := "01"
cNomCli := space(40)
dVencDe := ddatabase
dVencAte:= ddatabase+365
cTipo  := Space(1)
aTipo  := {OemtoAnsi("CH e DP"),OemtoAnsi("DP"),OemtoAnsi("CH")}

nOpca := 2
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Consulta Titulos em Aberto") From 3,0 to 37,86 of oMainWnd
@ 020,005 SAY OemtoAnsi("Codigo") OF oDlg PIXEL COLOR CLR_BLUE
@ 020,025 MSGET oCodCli VAR cCodCli  PICTURE "@!" valid if(lSai,.t.,existcpo("SA2",cCodCli,1)) F3 "SA2" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK
@ 020,075 SAY OemtoAnsi("Loja") OF oDlg PIXEL COLOR CLR_BLUE
@ 020,090 MSGET oLoja  VAR cLoja  PICTURE "99"  VALID if(lsai,.t.,existcpo("SA2",cCodCli+cLoja,1)) SIZE 15,4 OF oDlg PIXEL COLOR CLR_BLACK
@ 020,115 MSGET oNomCli VAR cNomCli PICTURE "@!" SIZE 120,4 OF oDlg PIXEL COLOR CLR_BLACK when .f.

@ 035,005 SAY OemtoAnsi("Vencto") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,025 MSGET oVencDe VAR dVencDe  PICTURE "@D" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK
@ 035,075 SAY OemtoAnsi("Ate") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,090 MSGET oVencAte VAR dVencAte PICTURE "@E 999,999.99" VALID dVencDe <= dVencAte SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK

@ 035,160 SAY OemtoAnsi("Tipo Doc.") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,190 MSCOMBOBOX oTipo VAR cTipo SIZE 40,40 COLOR CLR_BLACK ITEMS aTipo VALID Processa({|| Exibe()}) OF oDlg PIXEL


@ 050,005 LISTBOX oLbox FIELDS HEADER;
OemToAnsi("Pref Numero Par Tp Vencimento        Valor  Sacado");
COLSIZES 200 SIZE 330,200 OF oDlg FONT oFont PIXEL ON DBLCLICK (nPos:=oLbox:nAt,FS_Marc(),oLbox:Refresh(),oLbox:nAt:=nPos)

oLbox:SetArray(aVetor)
oLbox:bLine := { || { aVetor[oLbox:nAt] } }

ACTIVATE MSDIALOG oDlg ON INIT EnFacc03(oDlg,{||nOpca := 1,oDlg:End()},{||nOpca := 2,oDlg:End() }) CENTER
oFont:End()

return()


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Exibe    º Autor ³ Jose Choite Kita Jrº Data ³  02/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Exibe dados da consulta                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION Exibe()
dbSelectArea("SA2")             //Fornecedores
dbSetOrder(1)                   //filial,codigo
SA2->(DbSeek(xFilial("SA2")+cCodCli+cLoja))
nValMov := SA2->A2_VALMOV
nValAbe := SA2->A2_SALDUP
cNomCli := SA2->A2_NOME
nLCli   := SA2->A2_LCRE
nSaldo  := (SA2->A2_LCRE-SA2->A2_SALDUP)



aVetor  := {} // Vetor de exibicao
nTotAbe := 0 //Total em aberto do cliente


#IFDEF TOP
	// Titulos do sacado, a listar
	cSql2 := "SELECT SE1.E1_NUM,SE1.E1_PREFIXO,SE1.E1_TIPO,SE1.E1_SALDO,SE1.E1_PARCELA,SE1.E1_VENCTO,SE1.E1_VENCREA,SE1.E1_CLIFAC,SE1.E1_LOJFAC,"
	cSql2 += "SA1.A1_CGC,SA1.A1_NOME,SA1.A1_LC,SA1.A1_SALDUP,SA1.A1_VALMOV "
	cSql2 += "FROM "+ RetSqlName("SE1") + " SE1, "
	cSql2 += " " + RetSqlName("SA1") + " SA1 "
	cSql2 += "WHERE SE1.E1_CLIENTE = SA1.A1_COD AND "
	cSql2 += "SE1.E1_LOJA = SA1.A1_LOJA AND "
	cSql2 += "SE1.E1_SALDO > 0 AND "
	IF alltrim(cTipo) == "CH e DP"
		cSql2 += "SE1.E1_TIPO IN ('CH', 'DP') AND "
	ELSEIF alltrim(cTipo) == "CH"
		cSql2 += "SE1.E1_TIPO IN ('CH') AND "
	ELSEIF alltrim(cTipo) == "DP"
		cSql2 += "SE1.E1_TIPO IN ('DP') AND "
	ENDIF
	cSql2 += "SE1.E1_VENCREA BETWEEN '" + DTOS(dVencDe) + "' AND '" + DTOS(dVencAte) + "' AND "
	cSql2 += "SE1.E1_CLIFAC = '" + cCodCli + "' AND "
	cSql2 += "SE1.E1_LOJFAC = '" + cLoja + "' AND "
	cSql2 += "SE1.E1_FILIAL = '" + XFILIAL("SE1") + "' AND "
	cSql2 += "SA1.A1_FILIAL = '" + XFILIAL("SA1") + "' AND "
	cSql2 += "SE1.D_E_L_E_T_ <> '*' AND "
	cSql2 += "SA1.D_E_L_E_T_ <> '*' "
	cSql2 += "ORDER BY SE1.E1_VENCREA"
	
	TCQUERY cSql2 NEW ALIAS "TIT"
	
	DbSelectArea("TIT")
	
	
	nTotAbe  := 0
	dVenc := TIT->E1_VENCREA
	nTotVenc := 0
	DO WHILE !eof()
		cLinha := TIT->E1_PREFIXO + "  " + TIT->E1_NUM + " " + TIT->E1_PARCELA + "   " + TIT->E1_TIPO + "  " + DTOC(STOD(TIT->E1_VENCREA)) + " " +;
		transform(TIT->E1_SALDO,"@E 9,999,999.99") + "  " +;
		alltrim(transform(TIT->A1_CGC,"@R 99.999.9999999-99")) + " " + substr(TIT->A1_NOME,1,25)
		aadd(aVetor,cLinha)
		nTotAbe += TIT->E1_SALDO
		nTotVenc+= TIT->E1_SALDO
		DbSkip()
		IF dVenc#TIT->E1_VENCREA
			aadd(aVetor,"Subtotal: " + space(18) + transform(nTotVenc,"@E 999,999,999.99"))
			aadd(aVetor," ")
			dVenc := TIT->E1_VENCREA
			nTotVenc := 0
		ENDIF
	ENDDO
	IF nTotAbe>0
		aadd(aVetor,"Total: " + space(21) + transform(nTotAbe,"@E 999,999,999.99"))
	ENDIF
	
	DbSelectArea("TIT")
	DbCloseArea()
	
#ELSE
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	
	
	DbSelectArea("SE1")
	DBOrderNickName("FACE101")  // clifac+lojfac+STATUS+VENCREA
	DbSeek(xFilial("SE1")+cCodCli+cLoja+"A"+DTOS(dVencDe),.T.)
	
	
	nTotAbe  := 0
	dVenc := SE1->E1_VENCREA
	nTotVenc := 0
	DO WHILE cCodCli+cLoja==SE1->E1_CLIFAC+SE1->E1_LOJFAC .and. SE1->E1_STATUS=="A" .and. xFilial("SE1")==SE1->E1_FILIAL .AND. !eof()
		
		IF SE1->E1_VENCREA>dVencAte
			DbSkip()
			LOOP
		ENDIF
		
		IF alltrim(cTipo) == "CH e DP" .AND. !SE1->E1_TIPO$"CH $DP "
			DbSkip()
			LOOP
		ENDIF
		
		IF alltrim(cTipo) == "CH" .AND. !SE1->E1_TIPO$"CH "
			DbSkip()
			LOOP
		ENDIF
		
		IF alltrim(cTipo) == "DP" .AND. !SE1->E1_TIPO$"DP "
			DbSkip()
			LOOP
		ENDIF
		
		SA1->(DbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA))
		cLinha := SE1->E1_PREFIXO + "  " + SE1->E1_NUM + " " + SE1->E1_PARCELA + "   " + SE1->E1_TIPO + "  " + DTOC(SE1->E1_VENCREA) + " " +;
		transform(SE1->E1_SALDO,"@E 9,999,999.99") + "  " +;
		alltrim(transform(SA1->A1_CGC,"@R 99.999.9999999-99")) + " " + substr(SA1->A1_NOME,1,25)
		aadd(aVetor,cLinha)
		nTotAbe += SE1->E1_SALDO
		nTotVenc+= SE1->E1_SALDO
		DbSkip()
		IF dVenc#SE1->E1_VENCREA
			aadd(aVetor,"Subtotal: " + space(18) + transform(nTotVenc,"@E 999,999,999.99"))
			aadd(aVetor," ")
			dVenc := SE1->E1_VENCREA
			nTotVenc := 0
		ENDIF
	ENDDO
	IF nTotAbe>0
		aadd(aVetor,"Total: " + space(21) + transform(nTotAbe,"@E 999,999,999.99"))
	ENDIF
	
	
#ENDIF


dbSelectArea("SA2")


IF LEN(aVetor)==0
	alert("Nenhum titulo foi encontrado")
	aVetor  := {" "}
ENDIF

oLbox:SetArray(aVetor)
oLbox:nAt := 1
oLbox:bLine := { || { aVetor[oLbox:nAt] } }
oLbox:refresh()

oNomCli:refresh()

RETURN(.T.)









/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ImpFACC03³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Titulos em aberto do cliente                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Projeto Factoring                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ImpFACC03()
IF len(aVetor)<2
   return(.t.)
ENDIF
cPerg := NIL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PAG    		:= 0
cString   	:= "SE1"
cTitulo		:= "Titulos em aberto"
Wnrel		:= "TFACC03"
cDesc1  	:= "Emite Titulos em aberto do cliente"
cDesc2  	:= ""
cDesc3  	:= ""
lHabilDict	:= .F.    // habilita dicionario
aOrdemIndex := NIL    // array ordem de indexacao
lHabilCompr := .T.    // habilita compressao
cTamRelato  := "P"    // "P"=80, "M"=132, "G"=220

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o Set Default                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReturn                 := { "Branco ", 1,"Factoring", 2, 2, 1, "",1}
nLastKey                := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o Cabe‡alho do Relatorio                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCabec1		:= "Fornecedor: " + cCodCli  + "-" + cLoja + " " + cNomCli
cCabec2		:= "Pref Numero Par Tp Vencimento        Valor  Sacado"
NomeProg	:= "TFACC03"
nTipo		:= 15
nLin 		:= 80
m_pag      	:= 01
lAbortPrint := .F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia Controle Para a Funcao SETPRINT                             ³
//³   nome arq. = arq.principal / nome relat / perg. / 4 x descr.rel .³
//³   dicionario / compr.rel./tamanho                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WNREL := SetPrint(cString,NomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lHabilDict,aOrdemIndex,lHabilCompr,cTamRelato)

If nLastKey == 27
	Set Device to Screen
	Return
Endif

SetDefault(aReturn,cString)

nTipo := If(aReturn[4]==1,15,18)


RptStatus({|| CImp()},cTitulo)
Return


Static Function CImp()

Local _n:=0

SetRegua(len(aVetor))
FOR _n := 1 TO len(aVetor)
	
	IncRegua()
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	IF nLin>55
		nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)+1
	ENDIF
	
	@ nLin,000 PSAY aVetor[_n]
	nLin++
	
NEXT
SET DEVICE TO SCREEN

If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ EnFacc03 ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 15/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Coloca a Enchoicebar na Tela                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function EnFacc03(oDlg,bOk1,bCancel)
Local oBar, bSet6, bSet15, bSet24, lOk, oBtCan, oBtCotB, oBtImp, oBtVdaSim, oBtParc, oBtOK
Local lVolta :=.f.

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg
DEFINE BUTTON RESOURCE "S4WB008N" OF oBar GROUP ACTION Calculadora() TOOLTIP "Calculadora..."
DEFINE BUTTON RESOURCE "S4WB016N" OF oBar GROUP ACTION HelProg() TOOLTIP "Help de Programa..."
DEFINE BUTTON oBtImp  RESOURCE "IMPRESSAO" OF oBar ACTION (nopca:=0,ImpFACC03())  TOOLTIP "Impressão da Titulos em Aberto"
oBar:nGroups += 6


DEFINE BUTTON oBtnCan RESOURCE "CANCEL" OF oBar ACTION (lSai:=.t.,lLoop:=.F.,EVAL(bCancel)) TOOLTIP "Cancelar - <Ctrl-X>"

SETKEY(24,oBtnCan:bAction)

oDlg:bSet24:=oBtnCan:bAction
oBar:bRClicked:={||AllwaysTrue()}

RETURN
Return nil

