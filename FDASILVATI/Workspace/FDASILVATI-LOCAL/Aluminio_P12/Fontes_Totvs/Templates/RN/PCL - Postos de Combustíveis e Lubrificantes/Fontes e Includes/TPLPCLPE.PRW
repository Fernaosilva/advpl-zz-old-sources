#INCLUDE "TPLPCLPE.CH"
#INCLUDE "RWMAKE.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTPLPCLPE  บ Autor ณ PRICILA PREMICI    บ Data ณ  20/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao auxiliar para inclusao de Pontos de Entrada.        บฑฑ
ฑฑบ          ณ Pontos de Entrada descritos nessa rotina:                  บฑฑ
ฑฑบ          ณ LJ260TRA / LJ260FEC / SACI001 / SACI003 / LJ140DEL    	  บฑฑ
ฑฑบ          ณ / MT340D3 / LJ7001 / LJ7002                    			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TEMPLATE DE POSTOS DE COMBUSTIVEIS E LUBRIFICANTES         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณ LJ260TRA บ Autor ณ Nelson Junior      บ Data ณ  11/09/02    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออออนฑฑ
ฑฑบDescricao ณ PONTO DE ENTRADA QUE VERIFICA SE O CAIXA ESTA TENTANDO ABRIRบฑฑ
ฑฑบ          ณ O SEU CAIXA NO TURNO CORRETO SE NAO FOR O TURNO CERTO O     บฑฑ
ฑฑบ          ณ O SITEMA RETORNA FALSO E NAO ABRE O CAIXA.                  บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA                                                    บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Template Function LJ260TRA()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("PCL")

SetPrvt("cTurno,lRet")         

DbSelectArea("LEF")
DbSetOrder(3)
If DbSeek(xFilial("LEF")+cCAIXA)
	
	IF  cNivel <= 5
		cTurno  := space(01)
		lRet    := .T.
		
		@ 000,000 TO 200,300 DIALOG oDlg1 TITLE STR0001 //"ABERTURA DO CAIXA NO TURNO"
		@ 040,060 BMPBUTTON TYPE 1 ACTION ABE() //Rotina de abetura/fechamento dos encerrante
		@ 010,005 Say STR0002                             Size 70,8 //"Digite o Turno 1,2 ou 3"
		@ 010,080 Get cTurno picture "@! 9 "                                Size 20,8
		ACTIVATE DIALOG oDlg1 CENTERED
	ELSE
		Return .T.
	ENDIF
	If lRet
		Return (.T.)
	Else
		Return (.F.)
	EndIf

Endif
Return (.T.)
************************
Static Function ABE()
************************
DbSelectArea("LEF")
DbSetOrder(3)
If DbSeek(xFilial("LEF")+cCAIXA)
	If LEF->LEF_TURNO <> cTurno .or. LEF->LEF_STATUS = "F"
		MsgBox(STR0003) //"Voce esta tentando ABRIR o caixa em um turno DIFERENTE. Se o TURNO estiver CORRETO, entre primeiro na opcao ABRIR ENCERRANTES"
		lRet:= .F.
		Close(oDlg1)
		Return(.F.)
	Else
		Close(oDlg1)
		Return(.T.)
	Endif
EndIf

Close(oDlg1)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma  ณ LJ260FEC บ Autor ณ Nelson Junior      บ Data ณ  11/09/02     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบDescricao ณ PONTO DE ENTRADA QUE VERIFICA SE O OPERADOR ESTA TENTANDO    บฑฑ
ฑฑบ          ณ FECHAR O SEU CAIXA NO TURNO CORRETO SE NAO FOR O TURNO       บฑฑ
ฑฑบ          ณ CERTO O SISTEMA RETORNA FALSO E NAO FECHA O CAIXA.           บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA                                                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function LJ260FEC()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("PCL")
SetPrvt("cTurno,lRet")
DbSelectArea("LEF")
DbSetOrder(3)
If DbSeek(xFilial("LEF")+cCAIXA)
	IF  cNivel <= 5
		cTurno  := space(01)
		lRet    := .T.

		@ 000,000 TO 200,300 DIALOG oDlg1 TITLE STR0004 //"FECHAMENTO DO CAIXA NO TURNO"
		@ 040,060 BMPBUTTON TYPE 1 ACTION FEC() //Rotina de abetura/fechamento dos encerrante
		@ 010,005 Say STR0002                             Size 70,8 //"Digite o Turno 1,2 ou 3"
		@ 010,080 Get cTurno picture "@! 9 "                                Size 20,8
		ACTIVATE DIALOG oDlg1 CENTERED
		If lRet
			Return (.T.)
		Else
			Return (.F.)
		EndIf
	ELSE
		Return(.T.)
	EndIf
Endif
Return(.T.)
************************
Static Function FEC()
************************
DbSelectArea("LEF")
DbSetOrder(3)
If DbSeek(xFilial("LEF")+cCAIXA)
	If LEF->LEF_TURNO <> cTurno
		MsgBox(STR0005) //"Voce esta tentando FECHAR o caixa em um turno diferente. Verifique!!!!"
		lRet:= .F.
		Close(oDlg1)
		Return(.F.)
	ElseIf LEF->LEF_STATUS <> "F"
		MsgBox(STR0006) //"ENTRE NA ROTINA - FECHAR ENCERRANTES - ANTES DE FECHAR O CAIXA..."
		lRet:= .F.
		Close(oDlg1)
		Return(.F.)
	Else
		Close(oDlg1)
		Return(.F.)
	EndIf
EndIf
Close(oDlg1)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSACI001   บAutor  ณRafael P. Rizzatto  บ Data ณ  26/02/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPreenchimento do campo L1_BICO para empresas que trabalham  บฑฑ
ฑฑบ          ณsem concentradores. 										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณTemplate - Posto de Combustํvel e Lubrificantes			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function SACI001()
Local _aArea	:= GetArea()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("PCL")
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณINSERE O VALOR DO BICO NO BROWSER(SL1)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While !SL2->(EOF()) .AND. SL2->L2_NUM == SL1->L1_NUM
	If !Empty(SL2->L2_BICO)
		RecLock("SL1",.F.)
		REPLACE SL1->L1_BICO WITH SL2->L2_BICO
		MsUnlock()
	Endif
	SL2->(DbSkip())
End
RestArea(_aArea)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSACI003   บAutor  ณRafael P. Rizzatto  บ Data ณ  26/02/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualizacao de Encerrantes qdo trabalham sem concentradores บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณTemplate - Posto de Combustํvel e Lubrificantes			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function SACI003()
Local _aArea	:=	GetArea()
Local _lRet     := U_LJ001()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("PCL")
// Posiciona o SL2
SL2->(DbSeek(xFilial('SL2')+SL1->L1_NUM))
If SuperGetMV("MV_CONCENT") == "M" .and. _lRet
	While !SL2->(EOF()) .AND. SL2->L2_NUM == SL1->L1_NUM
		If !Empty(SL2->L2_BICO)
			DbSelectArea("LEF")
			DbSetOrder(2)
			If DbSeek(xFilial("LEF") + SL2->L2_BICO)
				RecLock("LEF",.F.)
				REPLACE LEF->LEF_ENCER  WITH LEF->LEF_ENCER + SL2->L2_QUANT
				REPLACE LEF->LEF_CORVAL WITH LEF->LEF_CORVAL + SL2->L2_VLRITEM
				MsUnlock()
			Endif
		Endif
		SL2->(DbSkip())
	End
Endif
DbSelectArea("LEF")
DbCloseArea()
RestArea(_aArea)

Return _lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออัอออออออัอออออออออออออออออออออออัออออออัออออออออออปฑฑ
ฑฑบFuncao    ณ LJ001    ณ Autor ณ Pricila Premici       ณ Data ณ 17/01/01 บฑฑ
ฑฑฬออออออออออุออออออออออฯอออออออฯอออออออออออออออออออออออฯออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Programa de autorizacao de abastecimento em aberto para um บฑฑ
ฑฑบ          ณ mesmo bico de bomba.			                              บฑฑ
ฑฑฬออออออออออุออออออออัออออออัออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data   ณBops  ณManutencao Efetuada                         บฑฑ
ฑฑฬออออออออออุออออออออุออออออุออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบThiago H. ณ12/07/07ณ126790ณOtimizacao do modo de consulta dos          บฑฑ
ฑฑบ          ณ        ณ      ณorcamentos em aberto para um mesmo BICO     บฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

/*/
User Function LJ001()
Local cBico        	:= ""        	//Codigo do BICO
Local cCaixa       	:= xNumCaixa() 	//Codigo do Caixa
Local cNum	 	   := ""			//Numero do documento	
Local cQuery       := ""          	//Conteudo da query
Local cAliasSL1    := ""			//Alias SL1
Local cChave	   := ""			//Chave de busca
Local cCond 	   := ""			//Condicao de busca
Local nIndex	   := 0				//Indice atual da tabela SL1
Local aTamSL1      := {}			//Array que armazena o tamanho dos campos
Local aStruTRB     := {}			//Estrutura Temporaria
Local nX		   := 0				//Controle de loop
Local nRec1        := 0  			//Recno da tabela SL1
Local cUser 	   := ""			//Nome do usuario que digitou a senha
Local lRetorno     := .T.			//Retorno da funcao

aStruTRB := {}
aTamSL1  := {}
cQuery   := ""
nX		 := 0

DbSelectArea("SL1")
DbSetOrder(1)
cNum	 	:= L1_DOC
cBico   	:= L1_BICO  		//Grava o numero do bico do registro atual
nRec1   	:= Recno()       	//Grava o registro atual

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Funcao para validacao de caixa relacionado ao codigo do bico        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Empty(cBico)
	Return(.T.)
Else
	LEF->(DbSetOrder(2))
	If !LEF->(DbSeek(xFilial("LEF")+cBico))
		MsgBox(STR0017)
		Return(.F.)
	Else
		If LEF->LEF_CAIXA  <> cCaixa
			MsgBox("CAIXA sem permissใo para Finalizar essa Venda !!!")
			Return(.F.)
		Endif
	Endif
Endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Funcao para validacao de orcamento em aberto para o mesmo Bico      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#IFDEF TOP	
	cAliasSL1 	:= CriaTrab(Nil,.F.)
	
	//Seleciona os titulos a receber gerados pela financiamento(cartao Moderna) cujo campo E1_NUMCRD esta em branco
	//O campo deve estar preenchido para identificar a relacao entre o contrato(arquivos MAH e MAL) e o titulo(SE1)
	cQuery := " SELECT COUNT(*) AS CONTADOR"
	cQuery += " FROM  " + RetSqlName("SL1") + " SL1 " 
	cQuery += " WHERE "
	cQuery += " SL1.L1_FILIAL  =  '" + xFilial("SL1") + "' AND "
	cQuery += " SL1.L1_NUM     <> '" + cNum +" ' AND"   
	cQuery += " SL1.L1_DOC     =  ' ' AND"   
	cQuery += " SL1.L1_BICO    =  '" + cBico   + "' AND "  
	cQuery += " SL1.L1_DTLIM   >=  '" + DtoS(dDataBase)  + "' AND "  
	cQuery += " SL1.D_E_L_E_T_ =  ' '
	
	cQuery := ChangeQuery(cQuery)
	MemoWrite("TPLOTC01.SQL",cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSL1,.F.,.T.)
	
	aTamSL1 := TamSX3("L1_NUM")
	AAdd( aStruTRB, {"L1_NUM","C",aTamSL1[1],aTamSL1[2]} )

	aTamSL1 := TamSX3("L1_DOC")
	AAdd( aStruTRB, {"L1_DOC","C",aTamSL1[1],aTamSL1[2]} )
	
	aTamSL1 := TamSX3("L1_BICO")
	AAdd( aStruTRB, {"L1_BICO","C",aTamSL1[1],aTamSL1[2]} )
	
	For nX := 1 To Len(aStruTRB)
	   TcSetField( cAliasSL1, aStruTRB[nX,1], aStruTRB[nX,2], aStruTRB[nX,3])
	Next nX
	
	DbSelectArea(cAliasSL1)
	If (cAliasSL1)->CONTADOR  > 0
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCaso haja um orcamento aberto para o mesmo bico, valida com senha de nivel=9.       ณ
	//ณGrava-se o nome deste usuario e marca um registro com um flag                       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If MsgBox(STR0007,STR0021,"YESNO") //"A V I S O" ## //"Ha um orcamento em aberto para um mesmo bico deseja realizar esta venda???"
			lRetorno := T_VldTelaAcesso(STR0019, 2, @cUser) //"Tela de Liberacao de Abastecimentos"
			
			If lRetorno 
				SL1->(DbGoto(nRec1))
				RecLock("SL1",.F.)
				REPLACE SL1->L1_AUTORIZ WITH cUser	//Atualizacao necessaria p/ que seja possivel emissao do relatorio de autorizacao
				MsUnlock() 
			Endif			
			
		Else
			MsgAlert(STR0011) //"Essa Operacao foi Cancelada !!!"
			DbGoto(nRec1)
			lRetorno:= .F.
		Endif
	Endif
#ELSE 
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria indice temporario na tabela SL1ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea("SL1")
	cAliasSL1	:= CriaTrab(NIL,.F.)
	cChave 		:= "L1_FILIAL+L1_NUM+L1_DOC+L1_BICO"
	cCond 		:= ' SL1->L1_FILIAL  =  "' + xFilial("SL1") + '" .AND. '
	cCond 		+= ' SL1->L1_NUM     <> "' + cNum + '"  .AND. '
	cCond 		+= ' SL1->L1_DOC     =  " "  .AND. '   
	cCond 		+= ' SL1->L1_BICO    =  "' + cBico + '" .AND. '   
	cCond 		+= ' SL1->L1_DTLIM   >=  "' + DtoS(dDataBase)+'" 

	IndRegua("SL1",cAliasSL1,cChave,,cCond,STR0020)//"Verificando Or็amentos..."
	nIndex := RetIndex("SL1")                                      
	DbSetIndex(cAliasSL1+OrdBagExt())
	DbSetOrder(nIndex+1) 			//PEGA O INDICE CRIADO    
	DbSeek(xFilial("SL1"), .T.)
	If !Eof()
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCaso haja um orcamento aberto para o mesmo bico, valida com senha de nivel=9.       ณ
	//ณGrava-se o nome deste usuario e marca um registro com um flag                       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If MsgBox(STR0007,STR0021,"YESNO") // "A V I S O" ## //"Ha um orcamento em aberto para um mesmo bico deseja realizar esta venda???"
			lRetorno := T_VldTelaAcesso(STR0019, 2, @cUser)//"Tela de Liberacao de Abastecimentos"
			
			If lRetorno 
				SL1->(DbGoto(nRec1))
				RecLock("SL1",.F.)
				REPLACE SL1->L1_AUTORIZ WITH cUser	//Atualizacao necessaria p/ que seja possivel emissao do relatorio de autorizacao
				MsUnlock() 
			Endif			
			
		Else
			MsgAlert(STR0011) //"Essa Operacao foi Cancelada !!!"
			DbGoto(nRec1)
			lRetorno:= .F.
		Endif
	Endif		
#ENDIF

DbGoTo(nRec1)

Return(lRetorno)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ Lj140Del   บ Autor บ Pricila Premici   บ Data บ MAR/2004 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Ponto de entrada executado apos a exclusao da venda      บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       บ Template de Postos de Combustiveis e Lubrificantes       บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function Lj140Del()
Local _aArea	:=	GetArea()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("PCL")
// Posiciona o SL2
SL2->(DbSeek(xFilial('SL1')+SL1->L1_NUM))
If SuperGetMV("MV_CONCENT") == "M"
	While !SL2->(EOF()) .AND. SL2->L2_NUM == SL1->L1_NUM
		If !Empty(SL2->L2_BICO)
			DbSelectArea("LEF")
			DbSetOrder(2)
			If DbSeek(xFilial("LEF") + SL2->L2_BICO)
				RecLock("LEF",.F.)
				REPLACE LEF->LEF_ENCER  WITH LEF->LEF_ENCER - SL2->L2_QUANT
				REPLACE LEF->LEF_CORVAL WITH LEF->LEF_CORVAL - SL2->L2_VLRITEM
				MsUnlock()
			Endif
		Endif
		SL2->(DbSkip())
	End
Endif
DbSelectArea("LEF")
DbCloseArea()
RestArea(_aArea)

Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT340D3   บ Autor ณ PRICILA PREMICI    บ Data ณ  06/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de Entrada na rotina de Acerto de Inventario para    บฑฑ
ฑฑบ          ณ atualizacao dos campos do L.M.C.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template Postos de Combustiveis e Lubrificantes            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function MT340D3
Local cVTAQ    := ""
Local Areas    := GetArea()
Local AreasSD3 := SD3->(GetArea())
Local AreasLF1 := LF1->(GetArea())
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("PCL")

DbSelectArea("LF1")
DbSetOrder(1)
If DbSeek(xFilial("LF1")+SD3->D3_COD+DTOS(SD3->D3_EMISSAO))
	cVTAQ := "LF1->LF1_VTAQ"+SD3->D3_LOCAL
	Reclock("LF1",.F.)
	IF SD3->D3_TM == "999"
		REPLACE LF1->LF1_ESTFEC WITH  LF1->LF1_ESTFEC - SD3->D3_QUANT
		&cVTAQ          := &cVTAQ - SD3->D3_QUANT
		REPLACE LF1->LF1_PERDA  WITH  SD3->D3_QUANT
	ElseIf SD3->D3_TM == "499"
		REPLACE LF1->LF1_ESTFEC WITH LF1->LF1_ESTFEC + SD3->D3_QUANT
		&cVTAQ          := &cVTAQ + SD3->D3_QUANT
		REPLACE LF1->LF1_GANHOS WITH SD3->D3_QUANT
	Endif
	MsUnlock()
Endif
RestArea(AreasSD3)
RestArea(AreasLF1)
RestArea(Areas)
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ LJ7001   บ Autor ณ PRICILA PREMICI    บ Data ณ  05/05/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de Entrada para substituicao dos PE LJCNFGRV, para   บฑฑ
ฑฑบ          ณ utilizacao na rotina de Venda Assistida.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template Postos de Combustiveis e Lubrificantes            บฑฑ
ฑฑฬออออออออออุออออออออัออออออัออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data   ณBops  ณManutencao Efetuada                         บฑฑ
ฑฑฬออออออออออุออออออออุออออออุออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบThiago H. ณ12/07/07ณ126790ณOtimizacao do modo de consulta dos          บฑฑ
ฑฑบ          ณ        ณ      ณorcamentos em aberto para um mesmo BICO     บฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function LJ7001
Local cBico        	:= ""				//Codigo do bico de abastecimento
Local _aArea	   	:= GetArea()		//Area atual
Local _nRet        	:= Paramixb[1]		//
Local cCaixa       	:= xNumCaixa()		//Codigo do Caixa
Local cNum	 	   	:= ""				//Numero do documento	
Local cQuery       	:= ""          		//Conteudo da query
Local cAliasSL1    	:= ""				//Alias SL1
Local cChave	   	:= ""				//Chave de busca
Local cCond 	   	:= ""				//Condicao de busca
Local nIndex	   	:= 0				//Indice atual da tabela SL1
Local aTamSL1      	:= {}				//Array que armazena o tamanho dos campos
Local aStruTRB     	:= {}				//Estrutura Temporaria
Local nX		   	:= 0				//Controle de loop
Local nPosTABELA  	:= aScan(aHeaderDet,{|x| UPPER(AllTrim(x[2]))=="LR_TABELA"  })
Local nPosPRCTAB  	:= aScan(aHeaderDet,{|x| UPPER(AllTrim(x[2]))=="LR_PRCTAB"  })
Local nPosPRODUTO 	:= aScan(aHeader   ,{|x| UPPER(AllTrim(x[2]))=="LR_PRODUTO" })
Local nPosBICO    	:= aScan(aHeader   ,{|x| UPPER(AllTrim(x[2]))=="LR_BICO"    })
Local nRec1      	:= 0  				//Recno da tabela SL1
Local cUser	 		:= ""				//Nome do usuario que digitou a senha
Local lRetorno   	:= .T.				//Retorno da funcao 


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Quando PDV PAF-ECF nao possui tabelas do temaplate e nao valida LEI ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !(FindFunction("LjxBGetPaf") .AND. LjxBGetPaf()[2])

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CHKTEMPLATE("PCL")
	
	For nX := 1 to Len(aCols)
		If !Empty(aCols[nX,nPosBICO])
			aColsDet[nX,nPosTABELA] := Posicione("LEI",1,xFilial("LEI")+aCols[nX,nPosBICO],"LEI->LEI_TABELA")
			aColsDet[nX,nPosPRCTAB] := Posicione("SB0",1,xFilial("SB0")+aCols[nX,nPosPRODUTO],"SB0->B0_PRV" + aColsDet[nX,nPosTABELA])
		Endif
	Next nX
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Funcao para validacao de orcamento em aberto para o mesmo Bico      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If _nRet == 1
		DbSelectArea("SL1")
		DbSetOrder(1)
		cNum 		:= M->LQ_NUM
		cBico       := M->LQ_BICO   //Grava o numero do bico do registro atual
		nRec1       := Recno()       //Grava o registro atual
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Funcao para validacao de caixa relacionado ao codigo do bico        ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Empty(cBico)
			Return(.T.)
		Else
			LEF->(DbSetOrder(2))
			If !LEF->(DbSeek(xFilial("LEF")+cBico))
				MsgBox(STR0017)
				Return(.F.)
			Else
				If LEF->LEF_CAIXA  <> cCaixa
					MsgBox(STR0018)
					Return(.F.)
				Endif
			Endif
		Endif
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCaso haja um orcamento aberto para o mesmo bico, valida com senha de nivel=9.       ณ
		//ณGrava-se o nome deste usuario e marca um registro com um flag                       ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		#IFDEF TOP	
			cAliasSL1 	:= CriaTrab(Nil,.F.)
			
			//Seleciona os titulos a receber gerados pela financiamento(cartao Moderna) cujo campo E1_NUMCRD esta em branco
			//O campo deve estar preenchido para identificar a relacao entre o contrato(arquivos MAH e MAL) e o titulo(SE1)
			cQuery := " SELECT COUNT(*) AS CONTADOR"
			cQuery += " FROM  " + RetSqlName("SL1") + " SL1 " 
			cQuery += " WHERE "
			cQuery += " SL1.L1_FILIAL  =  '" + xFilial("SL1") + "' AND "
			cQuery += " SL1.L1_NUM     <> '" + cNum +" ' AND"   
			cQuery += " SL1.L1_DOC     =  ' ' AND"   
			cQuery += " SL1.L1_BICO    =  '" + cBico   + "' AND "  
			cQuery += " SL1.L1_DTLIM   >=  '" + DtoS(dDataBase)  + "' AND "  
			cQuery += " SL1.D_E_L_E_T_ =  ' '
			
			cQuery := ChangeQuery(cQuery)
			MemoWrite("TPLOTC02.SQL",cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSL1,.F.,.T.)
			
			aTamSL1 := TamSX3("L1_NUM")
			AAdd( aStruTRB, {"L1_NUM","C",aTamSL1[1],aTamSL1[2]} )
		
			aTamSL1 := TamSX3("L1_DOC")
			AAdd( aStruTRB, {"L1_DOC","C",aTamSL1[1],aTamSL1[2]} )
			
			aTamSL1 := TamSX3("L1_BICO")
			AAdd( aStruTRB, {"L1_BICO","C",aTamSL1[1],aTamSL1[2]} )
			
			For nX := 1 To Len(aStruTRB)
			   TcSetField( cAliasSL1, aStruTRB[nX,1], aStruTRB[nX,2], aStruTRB[nX,3])
			Next nX
			
			DbSelectArea(cAliasSL1)
			If (cAliasSL1)->CONTADOR  > 0
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCaso haja um orcamento aberto para o mesmo bico, valida com senha de nivel=9.       ณ
			//ณGrava-se o nome deste usuario e marca um registro com um flag                       ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If MsgBox(STR0007,STR0021,"YESNO") //"A V I S O" ## //"Ha um orcamento em aberto para um mesmo bico deseja realizar esta venda???"
					lRetorno := T_VldTelaAcesso(STR0019, 2, @cUser) //"Tela de Liberacao de Abastecimentos"
					
					If lRetorno 
						M->LQ_AUTORIZ := cUser	//Atualizacao necessaria p/ que seja possivel emissao do relatorio de autorizacao
					Endif
					
				Else
					MsgAlert(STR0011) //"Essa Operacao foi Cancelada !!!"
					DbGoto(nRec1)
					lRetorno:= .F.
				Endif
			Endif
	    #ELSE 
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCria indice temporario na tabela SL1ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			DbSelectArea("SL1")
			cAliasSL1	:= CriaTrab(NIL,.F.)
			cChave 		:= "L1_FILIAL+L1_NUM+L1_DOC+L1_BICO"
			cCond 		:= ' SL1->L1_FILIAL  =  "' + xFilial("SL1") + '" .AND. '
			cCond 		+= ' SL1->L1_NUM     <> "' + cNum + '"  .AND. '
			cCond 		+= ' SL1->L1_DOC     =  " "  .AND. '   
			cCond 		+= ' SL1->L1_BICO    =  "' + cBico + '" .AND. '   
			cCond 		+= ' SL1->L1_DTLIM   >=  "' + DtoS(dDataBase)+'" 
	
			IndRegua("SL1",cAliasSL1,cChave,,cCond,STR0020)//"Verificando Or็amentos..."
			nIndex := RetIndex("SL1")                                      
			DbSetIndex(cAliasSL1+OrdBagExt())
			DbSetOrder(nIndex+1) 			//PEGA O INDICE CRIADO    
			DbSeek(xFilial("SL1"), .T.)
			If !Eof()
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCaso haja um orcamento aberto para o mesmo bico, valida com senha de nivel=9.       ณ
			//ณGrava-se o nome deste usuario e marca um registro com um flag                       ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If MsgBox(STR0007,STR0021,"YESNO") //"A V I S O" ## //"Ha um orcamento em aberto para um mesmo bico deseja realizar esta venda???"
					lRetorno := T_VldTelaAcesso(STR0019, 2, @cUser) //"Tela de Liberacao de Abastecimentos"
					
					If lRetorno 
						M->LQ_AUTORIZ := cUser	//Atualizacao necessaria p/ que seja possivel emissao do relatorio de autorizacao
					Endif
					
				Else
					MsgAlert(STR0011) //"Essa Operacao foi Cancelada !!!"
					DbGoto(nRec1)
					lRetorno:= .F.
				Endif
			Endif		
	    #ENDIF       
	EndIf	    
	
	DbGoto(nRec1)
EndIf	
	
RestArea(_aArea)

Return(lRetorno)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ LJ7002   บ Autor ณ PRICILA PREMICI    บ Data ณ  05/05/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de Entrada para substituicao dos PE SACI003,         บฑฑ
ฑฑบ          ณ para utilizacao na rotina de Venda Assistida.   			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template Postos de Combustiveis e Lubrificantes            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function LJ7002
Local _aArea	   := GetArea()
Local _nRet        := Paramixb[1]
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("PCL")
If _nRet == 2
	// Substituicao do PE SACI003()
	// Posiciona o SL2
	SL2->(DbSeek(xFilial('SL2')+SL1->L1_NUM))
	If SuperGetMV("MV_CONCENT") == "M"
		While !SL2->(EOF()) .AND. SL2->L2_NUM == SL1->L1_NUM
			If !Empty(SL2->L2_BICO)
				DbSelectArea("LEF")
				DbSetOrder(2)
				If DbSeek(xFilial("LEF") + SL2->L2_BICO)
					RecLock("LEF",.F.)
					REPLACE LEF->LEF_ENCER  WITH LEF->LEF_ENCER + SL2->L2_QUANT
					REPLACE LEF->LEF_CORVAL WITH LEF->LEF_CORVAL + SL2->L2_VLRITEM
					MsUnlock()
				Endif
			Endif
			SL2->(DbSkip())
		End
	Endif
	DbSelectArea("LEF")
	DbCloseArea()
Endif
RestArea(_aArea)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ LJ7030   บ Autor ณ Vendas Clientes    บ Data ณ  23/09/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de Entrada para Validacao dos itens caso sejam       บฑฑ
ฑฑบ          ณ na tabela de "LEI" de Produto X Bico.           			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template Postos de Combustiveis e Lubrificantes            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function LJ7030    
Local lRet    := .T.   
Local nPosBic := aScan(aHeader,{|x| UPPER(AllTrim(x[2]))=="LR_BICO" })   
Local nPosPro := aScan(aHeader,{|x| UPPER(AllTrim(x[2]))=="LR_PRODUTO" })   
Local cBico   := aCols[n,nPosBic]
Local cCodigo := aCols[n,nPosPro]

DbSelectArea("LEI")
DBSetOrder(2)

//Deve-se verificar se o registro estแ deletado, se a chamada da fun็ใo foi pelo importamento pois nใo ้ permitido o lan็amento manual
If !aCols[n][Len(aCols[n])] .AND. IsInCallStack("TpPclImpLeg") .AND. MsSeek(xFilial("LEI")+ cCodigo) .AND. AllTrim(cBico) == ""
    MsgAlert(STR0022)  // "Preencha o campo Bico"
	lRet := .F.	
EndIf

Return (lRet)
