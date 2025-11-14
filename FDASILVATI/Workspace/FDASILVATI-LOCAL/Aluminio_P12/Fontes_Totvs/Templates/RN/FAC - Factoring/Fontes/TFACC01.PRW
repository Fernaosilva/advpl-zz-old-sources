#include "protheus.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TFACC01  บ Autor ณ Jose Choite Kita Jrบ Data ณ  02/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Status de Fornecedor de Documentos                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ                  f
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function TFACC01
Private aVetor  := {" "}
Private oFont:=TFont():New( "Mono AS", 6, 15 )
Private lSai := .f.
ChkTemplate("FAC")


cCodCli := space(6)
cLoja   := "01"
cNomCli := space(40)
nLCli   := 0
nValAbe := 0
nSaldo  := 0
nValMov := 0


nOpca := 2
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Status de Fornecedor de Documentos") From 3,0 to 37,86 of oMainWnd
@ 020,005 SAY OemtoAnsi("Codigo") OF oDlg PIXEL COLOR CLR_BLUE
@ 020,025 MSGET oCodCli VAR cCodCli  PICTURE "@!" valid if(lSai,.t.,existcpo("SA2",cCodCli,1)) F3 "SA2" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK
@ 020,075 SAY OemtoAnsi("Loja") OF oDlg PIXEL COLOR CLR_BLUE
@ 020,090 MSGET oLoja  VAR cLoja  PICTURE "99"  VALID if(lSai,.t.,existcpo("SA2",cCodCli+cLoja,1)) .AND. Processa({|| Exibe()}) SIZE 15,4 OF oDlg PIXEL COLOR CLR_BLACK
@ 020,115 MSGET oNomCli VAR cNomCli PICTURE "@!" SIZE 120,4 OF oDlg PIXEL COLOR CLR_BLACK when .f.
@ 035,005 SAY OemtoAnsi("Limite") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,025 MSGET oLCli VAR nLCli  PICTURE "@E 999,999.99" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK when .f.
@ 035,095 SAY OemtoAnsi("Aberto") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,115 MSGET oValAbe VAR nValAbe PICTURE "@E 999,999.99" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK when .f.
@ 035,175 SAY OemtoAnsi("Saldo") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,195 MSGET oSaldo VAR nSaldo PICTURE "@E 9,999,999.99" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK when .f.
@ 035,250 SAY OemtoAnsi("Movimentado") OF oDlg PIXEL COLOR CLR_BLUE
@ 035,285 MSGET oValMov VAR nValMov PICTURE "@E 9,999,999.99" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK when .f.


@ 050,005 LISTBOX oLbox FIELDS HEADER OemToAnsi("Pref Numero   Par   Tp   Vencimento         Valor")  ;
COLSIZES 200 SIZE 330,200 OF oDlg FONT oFont PIXEL
oLbox:SetArray(aVetor)
oLbox:bLine:={ || { aVetor[oLbox:nAt] } }


ACTIVATE MSDIALOG oDlg ON INIT EnFacc01(oDlg,{||nOpca := 1,oDlg:End()},{||nOpca := 2,oDlg:End() }) CENTER
oFont:End()

return()


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Exibe    บ Autor ณ Jose Choite Kita Jrบ Data ณ  02/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Exibe dados da consulta                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION Exibe()
Local Y:=0
Local k :=0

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
	// Seleciona todos os sacados que tem titulo com o fornecedor de docs
	cSql1 := "SELECT SE1.E1_CLIENTE,SE1.E1_LOJA "
	cSql1 += "FROM "+ RetSqlName("SE1") + " SE1 "
	cSql1 += "WHERE SE1.E1_SALDO > 0 AND "
	cSql1 += "SE1.E1_CLIFAC = '" + cCodCli + "' AND "
	cSql1 += "SE1.E1_LOJFAC = '" + cLoja   + "' AND "
	cSql1 += "SE1.E1_FILIAL = '" + XFILIAL("SE1") + "' AND "
	cSql1 += "SE1.D_E_L_E_T_ <> '*' "
	cSql1 += "GROUP BY SE1.E1_CLIENTE,SE1.E1_LOJA "
	cSql1 += "ORDER BY SE1.E1_CLIENTE,SE1.E1_LOJA"
	TCQUERY cSql1 NEW ALIAS "SAC"
	
	
	DbSelectArea("SAC")
	ProcRegua(200)
	
	DbGoTop()
	DO WHILE !eof()
		IncProc("Consultando titulos")
		
		cCodSac := SAC->E1_CLIENTE
		cLojSac := SAC->E1_LOJA
		aVetTem := {} // Vetor temporario
		
		// Titulos do sacado, a listar
		cSql2 := "SELECT SE1.E1_NUM,SE1.E1_PREFIXO,SE1.E1_TIPO,SE1.E1_SALDO,SE1.E1_PARCELA,SE1.E1_VENCREA,SE1.E1_CLIFAC,SE1.E1_LOJFAC,"
		cSql2 += "SA1.A1_CGC,SA1.A1_NOME,SA1.A1_LC,SA1.A1_SALDUP,SA1.A1_VALMOV "
		cSql2 += "FROM "+ RetSqlName("SE1") + " SE1, "
		cSql2 += " "+ RetSqlName("SA1") + " SA1 "
		cSql2 += "WHERE SE1.E1_CLIENTE = SA1.A1_COD AND "
		cSql2 += "SE1.E1_LOJA = SA1.A1_LOJA AND "
		cSql2 += "SE1.E1_SALDO > 0 AND "
		cSql2 += "SE1.E1_CLIENTE = '" + cCodSac + "' AND "
		cSql2 += "SE1.E1_LOJA = '" + cLojSac + "' AND "
		cSql2 += "SE1.E1_FILIAL = '" + XFILIAL("SE1") + "' AND "
		cSql2 += "SA1.A1_FILIAL = '" + XFILIAL("SA1") + "' AND "
		cSql2 += "SE1.D_E_L_E_T_ <> '*' AND "
		cSql2 += "SA1.D_E_L_E_T_ <> '*' "
		cSql2 += "ORDER BY SE1.E1_VENCREA"
		TCQUERY cSql2 NEW ALIAS "TIT"
		
		DbSelectArea("TIT")
		
		nTotCH   := 0
		nTotDP   := 0
		nTotNP   := 0
		nTotAbe  := 0  //ABERTO DO SACADO PARA O CLIENTE
		nTotAbeG :=0   //ABERTO DO SACADO GERAL
		cLinha := "CPF:" + alltrim(transform(TIT->A1_CGC,"@R 99.999.9999999-99")) + " " + TIT->A1_NOME
		aadd(aVetor,cLinha)
		nLSac 	:= TIT->A1_LC      // Limite do sacado
		nMovSac := TIT->A1_VALMOV  // Movimentado do sacado
		
		DO WHILE !EOF()
			IF TIT->E1_CLIFAC==cCodCli .AND. TIT->E1_LOJFAC==cLoja
				cLinha := TIT->E1_PREFIXO + "  " + TIT->E1_NUM + "   " + TIT->E1_PARCELA + "     " + TIT->E1_TIPO + "   " + DTOC(STOD(TIT->E1_VENCREA)) + "   " +;
				transform(TIT->E1_SALDO,"@E 9,999,999.99")
				aadd(aVetTem,cLinha)
				IF TIT->E1_TIPO == "CH "
					nTotCH += TIT->E1_SALDO
				ELSEIF TIT->E1_TIPO == "DP "
					nTotDP += TIT->E1_SALDO
				ELSEIF TIT->E1_TIPO == "NP "
					nTotNP += TIT->E1_SALDO
				ENDIF
				
				nTotAbe += TIT->E1_SALDO
			ENDIF
			nTotAbeG += TIT->E1_SALDO
			DbSkip()
		ENDDO
		
		cLinha := "Limite:    " + transform(nLSac,"@E 999,999.99")         + space(5)
		cLinha += "Aberto:    " + transform(nTotAbe,"@E 9,999,999.99")       + space(5)
		cLinha += "Saldo:     " + transform(nLSac-nTotAbe,"@E 9,999,999.99") + space(5)
		cLinha += "Movimentado:"    + transform(nMovSac,"@E 9,999,999.99")     + space(5)
		aadd(aVetor,cLinha)
		cLinha := "Cheques:   " + transform(nTotCH,"@E 999,999.99") + space(5)
		cLinha += "Duplic.:   " + transform(nTotDP,"@E 9,999,999.99") + space(5)
		//cLinha += "Nota Prom.:" + transform(nTotNP,"@E 9,999,999.99") + space(5)
		cLinha += "Aberto (G): " + transform(nTotAbeG,"@E 9,999,999.99")     + space(5)
		aadd(aVetor,cLinha)
		FOR k:=1 TO len(aVetTem)
			aadd(aVetor,aVetTem[k])
		NEXT
		aadd(aVetor,space(1))
		aadd(aVetor,space(1))
		
		
		DbSelectArea("TIT")
		DbCloseArea()
		
		DbSelectArea("SAC")
		DbSkip()
		
	ENDDO
	
	DbSelectArea("SAC")
	DbCloseArea()
	
	
#ELSE
	
	DbSelectArea("SE1")
	DBOrderNickName("FACE101")  // clifac+lojfac+STATUS+VENCREA
	DbSeek(xFilial("SE1")+cCodCli+cLoja+"A")
	aSacados := {}
	WHILE xFilial("SE1")==SE1->E1_FILIAL .AND. cCodCli+cLoja==SE1->E1_CLIFAC+SE1->E1_LOJFAC .and. SE1->E1_STATUS=="A" .and. !EOF()
		IF SE1->E1_SALDO>0
			nPos := Ascan(aSacados,{|x| x[1] == SE1->E1_CLIENTE+SE1->E1_LOJA})
			IF nPos==0
				aadd(aSacados,{SE1->E1_CLIENTE+SE1->E1_LOJA})
			ENDIF
		ENDIF
		DbSkip()
	END
	asort(aSacados,,,{|x,y| x[1] < y[1]})  // Ordena por sacado
	
	DbSelectArea("SE1")
	DbSetOrder(8) //E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_STATUS+DTOS(E1_VENCREA)
	ProcRegua(len(aSacados))
	
	FOR k := 1 to len(aSacados)
		IncProc("Consultando titulos")
		
		DbSelectArea("SE1")
		DbSetOrder(8)
		IF DbSeek(xFilial("SE1")+aSacados[k,1]+"A")
			
			// Posiciona Sacado
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial("SA1")+aSacados[k,1])
			nLSac 	:= SA1->A1_LC      // Limite do sacado
			nMovSac := SA1->A1_VALMOV  // Movimentado do sacado
			aVetTem := {} // Vetor temporario
			cLinha := "CPF:" + alltrim(transform(SA1->A1_CGC,"@R 99.999.9999999-99")) + " " + SA1->A1_NOME
			aadd(aVetor,cLinha)
			
			nTotCH   := 0
			nTotDP   := 0
			nTotNP   := 0
			nTotAbe  := 0  //ABERTO DO SACADO PARA O CLIENTE
			nTotAbeG :=0   //ABERTO DO SACADO GERAL
			
			DbSelectArea("SE1")
			WHILE aSacados[k,1]==SE1->E1_CLIENTE+SE1->E1_LOJA .and. SE1->E1_STATUS=="A" .and. xFilial("SE1")==SE1->E1_FILIAL .AND. !eof()
				
				IF SE1->E1_CLIFAC==cCodCli .AND. SE1->E1_LOJFAC==cLoja
					cLinha := SE1->E1_PREFIXO + "  " + SE1->E1_NUM + "   " + SE1->E1_PARCELA + "     " + SE1->E1_TIPO + "   " + DTOC(SE1->E1_VENCREA) + "   " +;
					transform(SE1->E1_SALDO,"@E 9,999,999.99")
					aadd(aVetTem,cLinha)
					IF SE1->E1_TIPO == "CH "
						nTotCH += SE1->E1_SALDO
					ELSEIF SE1->E1_TIPO == "DP "
						nTotDP += SE1->E1_SALDO
					ELSEIF SE1->E1_TIPO == "NP "
						nTotNP += SE1->E1_SALDO
					ENDIF
					
					nTotAbe += SE1->E1_SALDO
				ENDIF
				nTotAbeG += SE1->E1_SALDO
				DbSkip()
			ENDDO
			FOR Y:=1 TO len(aVetTem)
				aadd(aVetor,aVetTem[Y])
			NEXT
			
			cLinha := "Limite:    " + transform(nLSac,"@E 999,999.99")         + space(5)
			cLinha += "Aberto:    " + transform(nTotAbe,"@E 9,999,999.99")       + space(5)
			cLinha += "Saldo:     " + transform(nLSac-nTotAbe,"@E 9,999,999.99") + space(5)
			cLinha += "Movimentado:"    + transform(nMovSac,"@E 9,999,999.99")     + space(5)
			aadd(aVetor,cLinha)
			cLinha := "Cheques:   " + transform(nTotCH,"@E 999,999.99") + space(5)
			cLinha += "Duplic.:   " + transform(nTotDP,"@E 9,999,999.99") + space(5)
			//cLinha += "Nota Prom.:" + transform(nTotNP,"@E 9,999,999.99") + space(5)
			cLinha += "Aberto (G): " + transform(nTotAbeG,"@E 9,999,999.99")     + space(5)
			aadd(aVetor,cLinha)
			aadd(aVetor,space(1))
			aadd(aVetor,space(1))
			
			
		ENDIF
	NEXT
	
#ENDIF


dbSelectArea("SA2") // Para nao ocorrer erro em F3


IF LEN(aVetor)==0
	alert("Nenhum titulo foi encontrado")
	aVetor  := {" "}
ENDIF

oLbox:SetArray(aVetor)
oLbox:nAt := 1
oLbox:bLine := { || { aVetor[oLbox:nAt] } }
oLbox:refresh()
oDlg:refresh()
RETURN(.T.)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ EnFacc01 ณ Autor ณ Jose Choite Kita Jr   ณ Data ณ 15/10/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Coloca a Enchoicebar na Tela                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function EnFacc01(oDlg,bOk1,bCancel)
Local oBar, bSet6, bSet15, bSet24, lOk, oBtCan, oBtCotB, oBtImp, oBtVdaSim, oBtParc, oBtOK
Local lVolta :=.f.

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg
DEFINE BUTTON RESOURCE "S4WB008N" OF oBar GROUP ACTION Calculadora() TOOLTIP "Calculadora..."
DEFINE BUTTON RESOURCE "S4WB016N" OF oBar GROUP ACTION HelProg() TOOLTIP "Help de Programa..."
oBar:nGroups += 6


DEFINE BUTTON oBtnCan RESOURCE "CANCEL" OF oBar ACTION (lSai:=.t.,lLoop:=.F.,EVAL(bCancel)) TOOLTIP "Cancelar - <Ctrl-X>"

SETKEY(24,oBtnCan:bAction)

oDlg:bSet24:=oBtnCan:bAction
oBar:bRClicked:={||AllwaysTrue()}

RETURN
Return nil

