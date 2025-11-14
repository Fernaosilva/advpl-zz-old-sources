#include "rwmake.ch"
//
/*/
+----------------------------------------------------------------------------+
| Rotina | SF1100I    |Autor |Wesley A. Justiniano (SigaSIS)| Data | 13/06/13|
+--------+-------------------------------------------------------------------+
| Descr. | Rotina para gravar infomações em Notas Fiscais de Entrada         |
|        | com Formulário Próprio e Importação                               |
+--------+-------------------------------------------------------------------+
| Uso    | Ponto de Entrada após Gravação da Nota Fiscal                     |
+----------------------------------------------------------------------------+
/*/

User Function SF1100I()

Local cArea    := GetArea()        		// salva área do arquio atual
Local cAreaSA1 := SA1->(GetArea()) 		// salva área do arquivo SA1
Local cAreaSA2 := SA2->(GetArea())  	// salva área do arquivo SA2
Local cAreaSA4 := SA4->(GetArea())  	// salva área do arquivo SA4
Local cAreaSD1 := SD1->(GetArea())  	// salva área do arquivo SD1
Local cAreaSF1 := SF1->(GetArea())  	// salva área do arquivo SF1

If SF1->F1_FORMUL <> "S" 				// .OR. SF1->F1_ESPECIE <> "SPED"
   RETURN .T.
EndIf

ManutNF()

SF1->(RestArea(cAreaSF1))  		// restaura área do arquivo SF1
SD1->(RestArea(cAreaSD1))  		// restaura área do arquivo SD1
SA4->(RestArea(cAreaSA4))  		// restaura área do arquivo SA4
SA2->(RestArea(cAreaSA2))  		// restaura área do arquivo SA2
SA1->(RestArea(cAreaSA1))  		// restaura área do arquivo SA1

RestArea(cArea)        			// restaura área do arquivo atual

Return(.T.)

/*/
+----------------------------------------------------------------------------+
| Rotina | ZSF1100CAN |Autor |Wesley A. Justiniano (SigaSIS)| Data | 24/05/13|
+--------+-------------------------------------------------------------------+
| Descr. | Confirmar o cancelamento do lançamento das informações            |
|        |                                                                   |
+--------+-------------------------------------------------------------------+
| Uso    | Ponto de Entrada após Gravação da Nota Fiscal                     |
+----------------------------------------------------------------------------+
/*/

STATIC FUNCTION ZSF1100CAN()

MsgInfo('Deve Preencher os campos pertinentes...','Nota Fiscal Entrada...')

Return


/*/
+----------------------------------------------------------------------------+
| Rotina | ZSF1100CON |Autor |Wesley A. Justiniano (SigaSIS)| Data | 24/05/13|
+--------+-------------------------------------------------------------------+
| Descr. | Confirmar a Gravação das informações                              |
|        |                                                                   |
+--------+-------------------------------------------------------------------+
| Uso    | Ponto de Entrada após Gravação da Nota Fiscal                     |
+----------------------------------------------------------------------------+
/*/

STATIC FUNCTION ZSF1100CON()
If lImp
/*
	If VAZIO(nAuxDI)
		MsgBox("Necessário informar o Número do Documento de Importação...","Nota de Importação")
		Return .T.
	EndIf
	
	If VAZIO(dDtDI)
		MsgBox("Necessário informar a Data do Documento de Importação...","Nota de Importação")
		Return .T.
	EndIf
	
	If VAZIO(cLcDes)
		MsgBox("Necessário informar o Local do Desembaraço Aduaneiro...","Nota de Importação")
		Return .T.
	EndIf
	
	If VAZIO(cUFDes)
		MsgBox("Necessário informar a UF do Desembaraço Aduaneiro...","Nota de Importação")
		Return .T.
	EndIf
	
	If VAZIO(dDTDes)
		MsgBox("Necessário informar a Data do Desembaraço Aduaneiro...","Nota de Importação")
		Return .T.
	EndIf
*/
EndIf

RecLock("SF1",.F.)

SF1->F1_VOLUME1 := nQtdVol
SF1->F1_ESPECI1 := nEspecie
SF1->F1_PBRUTO  := nPesBto
SF1->F1_PLIQUI  := nPesLiq
SF1->F1_ZTRANSP := _cTransp 
SF1->F1_ZZIOF   := nIOF   
SF1->F1_ZZDESPA := nDESPAD
SF1->F1_ZPIS    := nPIS
SF1->F1_ZCOFINS := nCOFINS
SF1->F1_ZOBS	:= cObs1

If lImp     // Se for Nota de Importação
	SF1->F1_DI      := nAuxDI
	SF1->F1_ZZDATDI := dDtDI
	SF1->F1_ZZLCDES := cLcDes
	SF1->F1_ZZUFDES := cUFDes
	SF1->F1_ZZDTDES := dDTDes
	SF1->F1_ZZEXPOR := cExpor
	SF1->F1_FATURA  := nAuxFAT
	SF1->F1_ZZHAWB  := nAuxHAWB
	SF1->F1_DTA     := nAuxDTA
	SF1->F1_BL      := nAuxBL
	SF1->F1_ZCFR    := nCFR
	SF1->F1_ZII     := nII
	SF1->F1_ZZBASII := nBaseII
	SF1->F1_ZSCOMEX := nSISCOMEX
	SF1->F1_REFIMP  := cREFIMP
EndIf

MsUnlock()

MsgInfo("Informações Gravadas para a Nota de Entrada...")

Close(Odlg)

Return


////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////
////     MANUTENÇÃO NF ENTRADA - IMPORTAÇÃO             ////
////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////
Static Function ManutNF
Local aArea := GetArea()

dbSelectArea("SF1")
nQtdVol   := F1_VOLUME1
nEspecie  := F1_ESPECI1
nPesBto   := F1_PBRUTO
nPesLiq   := F1_PLIQUI
nAuxDI    := F1_DI
dDtDI	  := F1_ZZDATDI
cLcDes	  := F1_ZZLCDES
cUFDes	  := F1_ZZUFDES
dDtDes	  := F1_ZZDTDES
cExpor    := F1_ZZEXPOR
nAuxFAT   := F1_FATURA
nAuxHAWB  := F1_ZZHAWB
nAuxDTA   := F1_DTA
nAuxBL    := F1_BL     
_cTransp  := F1_ZTRANSP
nCFR      := F1_ZCFR
nBaseII   := F1_ZZBASII
nII       := F1_ZII
nDespAd	  := F1_ZZDESPA
nIOF	  := F1_ZZIOF
nPIS      := F1_ZPIS
nCOFINS   := F1_ZCOFINS
nSISCOMEX := F1_ZSCOMEX
cREFIMP   := F1_REFIMP
cObs1	  := F1_ZOBS
lImp	  := (F1_EST == 'EX')

//@ 010,025 TO 650,700 DIALOG oDlg TITLE "Dados Complementares da Nota Fiscal"
@ 010,025 TO 450,500 DIALOG oDlg TITLE "Dados Complementares da Nota Fiscal"

//@ 010,030 SAY "Quantidade Volume:"  ; @ 010,160 GET nQtdVol   PICTURE "@E 99999"          		SIZE 85,5
//@ 022,030 SAY "Especie do Volume:"  ; @ 022,160 GET nEspecie  PICTURE "@!"                		SIZE 85,5
//@ 034,030 SAY "Peso Bruto.......:"  ; @ 034,160 GET nPesBto   PICTURE "@E 999,999.99"     		SIZE 85,5
//@ 046,030 SAY "Peso Liquido.....:"  ; @ 046,160 GET nPesLiq   PICTURE "@E 999,999.99"     		SIZE 85,5
//@ 058,030 SAY "Numero da D.I....:"  ; @ 058,160 GET nAuxDI    PICTURE "@!"                		SIZE 85,5
//@ 070,030 SAY "Data da D.I......:"  ; @ 070,160 GET dDtDI     PICTURE "@!"                		SIZE 85,5
//@ 082,030 SAY "Local Desembarque:"  ; @ 082,160 GET cLcDes    PICTURE "@!"                		SIZE 85,5

@ 010,030 SAY "Nr.Fatura/Invoice:"  ; @ 130,160 GET nAuxFAT   PICTURE "@!"                		SIZE 85,5
@ 022,030 SAY "Numero do HAWB...:"  ; @ 142,160 GET nAuxHAWB  PICTURE "@!"                		SIZE 85,5
@ 034,030 SAY "Numero da D.I....:"  ; @ 058,160 GET nAuxDI    PICTURE "@!"                		SIZE 85,5
@ 046,030 SAY "Data da D.I......:"  ; @ 070,160 GET dDtDI     PICTURE "@!"                		SIZE 85,5
@ 058,030 SAY "Local Desembarque:"  ; @ 082,160 GET cLcDes    PICTURE "@!"                		SIZE 85,5
@ 070,030 SAY "UF Desembarque...:"  ; @ 094,160 GET cUFDes    PICTURE "@!"                		SIZE 85,5
@ 082,030 SAY "Dt Desembarque...:"  ; @ 106,160 GET dDtDes    PICTURE "@!"                		SIZE 85,5
@ 094,030 SAY "Base II..........:"  ; @ 202,160 GET nBaseII   PICTURE "@E 999,999,999.99" SIZE 85,5
@ 106,030 SAY "Valor II.........:"  ; @ 214,160 GET nII       PICTURE "@E 999,999,999.99" SIZE 85,5
@ 118,030 SAY "Desp. Aduaneiro..:"  ; @ 226,160 GET nDespAd   PICTURE "@E 999,999,999.99" SIZE 85,5
@ 130,030 SAY "IOF..............:"  ; @ 238,160 GET nIOF      PICTURE "@E 999,999,999.99" SIZE 85,5
@ 142,030 SAY "PIS..............:"  ; @ 250,160 GET nPIS      PICTURE "@E 999,999,999.99" SIZE 85,5
@ 154,030 SAY "COFINS...........:"  ; @ 262,160 GET nCOFINS   PICTURE "@E 999,999,999.99" SIZE 85,5
@ 166,030 SAY "SISCOMEX.........:"  ; @ 274,160 GET nSISCOMEX PICTURE "@E 999,999,999.99" SIZE 85,5
@ 178,030 SAY "Quantidade Volume:"  ; @ 010,160 GET nQtdVol   PICTURE "@E 99999"          		SIZE 85,5
@ 190,030 SAY "Especie do Volume:"  ; @ 022,160 GET nEspecie  PICTURE "@!"                		SIZE 85,5
@ 202,030 SAY "Peso Bruto.......:"  ; @ 034,160 GET nPesBto   PICTURE "@E 999,999.99"     		SIZE 85,5
@ 214,030 SAY "Peso Liquido.....:"  ; @ 046,160 GET nPesLiq   PICTURE "@E 999,999.99"     		SIZE 85,5
@ 226,030 SAY "Exportador.......:"  ; @ 118,160 GET cExpor    PICTURE "@!"                		SIZE 85,5
@ 238,030 SAY "Numeno D.T.A.....:"  ; @ 154,160 GET nAuxDTA   PICTURE "@!"                		SIZE 85,5
@ 250,030 SAY "Numero do B/L....:"  ; @ 166,160 GET nAuxBL    PICTURE "@!"                		SIZE 85,5
@ 262,030 SAY "Transportadora...:"  ; @ 178,160 GET _cTransp  PICTURE "@!" Valid .t. F3 "SA4" 	SIZE 85,5
@ 274,030 SAY "CFR/CIF..........:"  ; @ 190,160 GET nCFR      PICTURE "@E 999,999,999.99" SIZE 85,5
@ 286,030 SAY "REF. IMPORTAÇÃO..:"  ; @ 286,160 GET cREFIMP   PICTURE "@!"                SIZE 85,5
@ 298,030 SAY "OBSERVAÇÃO.......:"  ; @ 298,160 GET cObs1     PICTURE "@!"                SIZE 85,5

@ 312,160 BMPBUTTON TYPE 01 ACTION ZSF1100CON()
@ 312,225 BMPBUTTON TYPE 02 ACTION ZSF1100CAN()
ACTIVATE DIALOG oDlg CENTERED

RestArea(aArea)

RETURN(.T.)

