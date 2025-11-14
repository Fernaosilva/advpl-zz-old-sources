#INCLUDE "Protheus.ch" 
#INCLUDE "SM3M140.ch"
#INCLUDE "SDIC.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ Funo   ณ SM3M140  ณ Rev.  ณWilson Jorge Tedokon   ณ Data ณ03/02/11  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤณฑฑ
ฑฑณ Descrioณ Gera็ใo de Ordens de Producao                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ FIRST                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ            ณ        ณ      ณ                                          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ'ฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SM3M140()
Local cPerg       := "M3M140"
Local lRet         := .F.
Local aPerg       := {}
Local aOps	      := {}
Local aPedVen    := {}
Local aOpsGeradas  := {}
Local aPergm060

Private Inclui    := .T.
Private lGeraSc   := GETMV("MV_GERASC")
Private lGeraOPI  := GETMV("MV_GERAOPI")
Private aDataOPC1 := {}
Private aOPC1     := {}
Private aSolLot   := {}
Private lIncl     := .T.     

Aadd(aPerg,{cPerg,"01","Produto De         ?","จProduto De        ?","Produto De         ?","mv_ch1","C",15,0,0, "G"," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{cPerg,"02","Produto At้        ?","จProduto At้       ?","Produto At้        ?","mv_ch2","C",15,0,0, "G"," ","mv_par02"," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{cPerg,"03","Armazem De         ?","จDe Deposito       ?","Consid.from Wareh. ?","mv_ch3","C", 2,0,0, "G"," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"04","Armazem At้        ?","จA  Deposito       ?","To Warehouse       ?","mv_ch4","C", 2,0,0, "G"," ","mv_par04"," "," "," ","ZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"05","Qtde abertura OP   ?","จQtde abertura OP  ?","Qtde abertura OP   ?","mv_ch5","N", 1,0,1, "C"," ","mv_par05","Lote Econ.","Lote Econ.","Lote Econ."," "," ","Lote Mํnimo","Lote Mํnimo","Lote Mํnimo"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"06","Considera Pedidos  ?","Considera Pedidos  ?","Considera pedidos  ?","mv_ch6","N", 1,0,2, "C"," ","mv_par06","Sim","Sim","Sim","","","Nใo","Nใo","Nใo","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{cPerg,"07","Pedido de Venda De ?","Pedido de Venda De ?","Pedido de Venda De ?","mv_ch7","C", 6,0,0, "G"," ","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SC5"})
Aadd(aPerg,{cPerg,"08","Pedido de Venda At้?","Pedido de Venda At้?","Pedido de Venda At้?","mv_ch8","C", 6,0,0, "G"," ","mv_par08","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SC5"})

CreateSX1(aPerg)
aPergm060:= CriArrPerg()
CreateSX1 (aPergm060)

If Pergunte(cPerg)
		
    aOPs := ProcOP(aPedVen)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Executa grava็ใo                                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(aOPs)
		lRet := GrvOP(@aOPs,,@aPedVen,@aOpsGeradas)
	EndIf		
EndIf

If !lRet
	MsgAlert(STR0003) // "Nenhum ordem de produ็ใo foi gerada. Verifique os cadastros de produto, estrutura de produto, saldo em estoque e ou parโmetros da rotina"
Else
	Show(aOpsGeradas)
EndIf	

Return

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณCalcSaldo ณ Autor ณWilson Jorge Tedokon   ณ Data ณ 03/02/11 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Calcula o saldo do estoque                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ CalcSaldo(ExpC1,ExpC2,ExpC3)                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Produto                                            ณฑฑ
ฑฑณ          ณ ExpC2 = Local de                                           ณฑฑ
ฑฑณ          ณ ExpC3 = Local Ate                                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SM3M140                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function CalcSaldo(cCodProd, cLocalDe, cLocalAte)
Local nRet       := 0
Local aArea      := GetArea()
Local nLocalPad  := MV_PAR01 //Pergunte da rotina de OP(SM3M060) para executar a valida็ใo de armaz้m padrใo.
Local cLocal     := ""

DbSelectArea("SAG")
DbSetOrder(1)

DbSelectArea("SB2")
DbSetOrder(1)
DbSeek(xFilial("SB2")+cCodProd+cLocalDe, .T.)

While 	!SB2->( Eof() ) .And. ;
		xFilial("SB2") == SB2->B2_FILIAL .And.;
		cCodProd       == SB2->B2_CODPROD  .And.;
		SB2->B2_LOCAL  >= cLocalDe .And.;
		SB2->B2_LOCAL  <= cLocalAte 
	
	cLocal:= Posicione("SB1", 1, cCodProd, "B1_LOCAL")	
	
	If nLocalPad == 1 .And. SB2->B2_LOCAL != cLocal
		SB2->( DbSkip() )
		Loop
	EndIf
	
	If SAG->( DbSeek(xFilial("SAG")+SB2->B2_LOCAL) )
		If SAG->AG_ATIVO == "1"
			nRet += SMSaldoSB2()
		EndIf
	EndIf
		
	SB2->( DbSkip() )	
EndDo

RestArea( aArea )

Return nRet

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณProcOP    ณ Autor ณWilson Jorge Tedokon   ณ Data ณ 03/02/11 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Avalia a necessidade de produzir                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ProcOP(ExpC1,ExpC2,ExpC3,ExpC4,ExpN5,ExpC6,ExpN7)          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Produto De                                         ณฑฑ
ฑฑณ          ณ ExpC2 = Produto Ate                                        ณฑฑ
ฑฑณ          ณ ExpC3 = Local de                                           ณฑฑ
ฑฑณ          ณ ExpC4 = Local Ate                                          ณฑฑ
ฑฑณ          ณ ExpN5 = Tipo de Quantidade(1-Lote Economico/2-Lote Minimo) ณฑฑ
ฑฑณ          ณ ExpC6 = Pedido de Venda                                    ณฑฑ
ฑฑณ          ณ ExpN7 = Quantidade do Item do Pedido de Venda              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SM3M140                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function ProcOP(aPedVen)
Local nQuant     	:= 0
Local nSaldo     	:= 0
Local nPrazo     	:= 0
Local lEstru     	:= .T.
Local aRet       	:= {}
Local aProd       := {}
Local cProdDe     := ""
Local cProdAte    := ""
Local cLocalDe    := ""
Local cLocalAte   := ""
Local nTipoQtd    := 0
Local nConPed     := 0
Local nQTdCon     := 0
Local nRecSB1     := 0
Local cPedDe      := ""
Local cPedAte     := ""  
Local lLote       := .F.
Local lRet        := .T.
Local i           := 0
Local aLote       := {}

Default aPedVen    := {}
Pergunte("M3M140",.F.)
cProdDe    := MV_PAR01
cProdAte   := MV_PAR02
cLocalDe   := MV_PAR03
cLocalAte  := MV_PAR04
nTipoQtd   := MV_PAR05
nConPed    := MV_PAR06
cPedDe     := MV_PAR07
cPedAte    := MV_PAR08  

DbSelectArea("SG1")
DbSetOrder(1)

DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+cProdDe, .T.)

// ษ necessแrio que execute a carga dos MV_PAR... da rotina de abertura de OP (SM3M060) para executar a valida็ใo 
// e grava็ใo da OP.
Pergunte("M3M060",.F.)
DbSelectArea("SC2") //Ordem de Produ็ใo
DbSetOrder(4) //C2_FILIAL+C2_PEDIDO
				
DbSelectArea("SC6") //Item do Pedido de Venda
DbSetOrder(2) //C6_FILIAL+C6_CODPROD+C6_NUM+C6_ITEM
				
DbSelectArea("SC5") //Pedido de Venda
DbSetOrder(1) //C5_FILIAL+C5_NUM

While 	SB1->( !Eof() ) .And. ;
		xFilial("SB1") == SB1->B1_FILIAL .And. ;
		SB1->B1_CODPROD >= cProdDe .And. SB1->B1_CODPROD <= cProdAte
		
	If SB1->B1_LOCAL >= cLocalDe .And. SB1->B1_LOCAL <= cLocalAte
		
		lEstru := SG1->(DbSeek(xFilial("SG1")+SB1->B1_CODPROD))
		
		If	lEstru .And.;
			( SB1->B1_TIPO   == '3' .And.;// Produto Acabado
			((SB1->B1_EMIN    >  0  .And.;// Ponto de Pedido
	          SB1->B1_LE	    >  0  .And.;// Lote Econ๔mico
	          SB1->B1_LM	    >  0) .And.;// Lote Mํnimo
	          SB1->B1_ATIVO   == '1' ))    // Ativo
	        
			nSaldo := CalcSaldo(SB1->B1_CODPROD, cLocalDe, cLocalAte)
			If nTipoQTd == 1
				nQuant := SB1->B1_LE
			Else
				nQuant := SB1->B1_LM
			EndIf
				
			If SB1->B1_EMIN  >= nSaldo .And. SB1->B1_EMIN <= nQuant  
	
			   	If nConPed == 2 //Nใo considera pedido de venda				
					If nSaldo < 0
						// Soma o valor negativo.
						nQuant += (nSaldo * -1)
					EndIf
					nPrazo := CalcPrazo(SB1->B1_CODPROD,nQuant)
					nQTdCon := SMConvUM(SB1->B1_CODPROD,nQuant,"2")
					aAdd(aProd, { SB1->B1_CODPROD,;	// C๓digo do Produto
									SB1->B1_LOCAL,; // Armazem
									nQuant,; // Quantidade
									SB1->B1_CODUM,; // Unidade de Medida
									nQTdCon ,; // Quantidade na segunda unidade de medida 
									SB1->B1_SEGUM,; // Segunda Unidade de Medida
									nPrazo,;// Prazo em dias
									"",;// Pedido de Venda
									SB1->B1_RASTRO,;//Possui Lote
									Space( TamSX3("C6_LOTE")[1]),; // Lote
									cToD(""),; // Data de Fabrica็ใo
									cToD("");// Data de Validade
									})			
				Else 
					If SC6->(DbSeek(xFilial("SC6")+SB1->B1_CODPROD)) 
						While !SC6->(Eof()) .And. SC6->C6_FILIAL == xFilial("SC6") .And. ;
							SB1->B1_CODPROD == SC6->C6_CODPROD
							If SC6->C6_NUM >= cPedDe .And. SC6->C6_NUM <= cPedAte .And. ;
									SC6->C6_LOCAL >= cLocalDe .And. SC6->C6_LOCAL <= cLocalAte .AND.;
										 POSICIONE("SF4",1,SC6->C6_TES,"F4_ESTOQUE") != "2"
								SC5->( DbSeek(xFilial("SC5")+SC6->C6_NUM))
								nRecSB1 := SB1->(Recno())
								If SC5->C5_STATUS $ '1|6' //Pedido em aberto e faturado parcialmente.
									If  (!SC2->(DbSeek(xFilial("SC2")+SC5->C5_NUM)) .Or. Empty(SC6->C6_NUMOP)) .And. SC6->C6_QTDFAT == 0 //Somente itens que nใo tem OP e produtos que nใo foram faturados.
										aAdd(aPedVen,{SC6->(Recno()),SC6->C6_CODPROD})
										If (nPos := aScan(aProd, { |X| X[1] == SC6->C6_CODPROD .And. X[2] == SC6->C6_LOCAL .And. ;
																		   X[4] == SC6->C6_CODUM .And. X[6] == SC6->C6_SEGUM .And. ; 
																		   X[10] == SC6->C6_LOTE }) ) == 0
											nPrazo := CalcPrazo(SC6->C6_CODPROD,SC6->C6_QUANT)
											nQTdCon := SMConvUM(SC6->C6_CODPROD,SC6->C6_QUANT,"2")
											aAdd(aProd, { SC6->C6_CODPROD,;	// C๓digo do Produto
															SC6->C6_LOCAL,; // Armazem
															SC6->C6_QUANT,; // Quantidade
															SC6->C6_CODUM,; // Unidade de Medida
															nQTdCon ,; // Quantidade na segunda unidade de medida 
															SC6->C6_SEGUM,; // Segunda Unidade de Medida
															nPrazo,;// Prazo em dias
															SC5->C5_NUM,;// Pedido de Venda
															SB1->B1_RASTRO,;//Possui Lote
															SC6->C6_LOTE,; // Lote
															SC6->C6_DTFABRI,; // Data de Fabrica็ใo
															SC6->C6_DTVALID ;// Data de Validade
															})
										Else
											aProd[nPos][3] += SC6->C6_QUANT
											aProd[nPos][5] += SMConvUM(SC6->C6_CODPROD,SC6->C6_QUANT,"2")
										EndIf
									EndIf
								EndIf
								SB1->(DbGoTo(nRecSB1))
							EndIf
							SC6->(DbSkip())		
						EndDo
					EndIf						
				EndIf
			EndIf		
		EndIf		
	EndIF
	SB1->( DbSkip())
EndDo

If !Empty(aProd) 
	aLote := {}
	For i := 1 To Len(aProd)
		If AllTrim(Upper(aProd[i][9])) == "L"
			aAdd(aLote,aProd[i])
		EndIf
	Next

	If !Empty(aLote)
		lRet := InfoLote(@aLote)//Preenche as informa็๕es do Lote
	EndIf
	
	For i := 1 To Len(aLote)
		If (nPos := aScan(aProd, { |X| X[1] == aLote[i][1] .And. X[2] == aLote[i][2] .And. ;
								   X[4] == aLote[i][4] .And. X[6] == aLote[i][6] }) ) > 0
			aProd[nPos][10] := aLote[i][10]
			aProd[nPos][11] := aLote[i][11]
			aProd[nPos][12] := aLote[i][12]  
		EndIf
	Next
EndIf

If lRet
	aRet := aProd
EndIf

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGrvOP  บAutor  ณDavid Moraes           บ Data ณ  10/04/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava na tabela SC2 a Ordem de Producao                    บฑฑ
ฑฑบ          ณ GrvOP(ExpC1,ExpC2,ExpC3,ExpC4)                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ ExpC1 = Array contendo os Produtos                         ณฑฑ
ฑฑณ          ณ ExpC2 = Mensagem de ๊xito                                  ณฑฑ
ฑฑณ          ณ ExpC3 = Array contendo as informa็ใo do Produto COM LOTE   ณฑฑ
ฑฑณ          ณ ExpC4 = nConPed := 1//Cons. Pedido de Venda                ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GeraOp                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GrvOP(aOPs, cMsg, aPedVen, aOpsGeradas)
Local nI         := 0
Local i          := 0
Local nTam       := Len(aOPs) 
Local lRet       := .T.
Local oTLogger   := SmGetTblogger("database")

Private aEstruLote := {}
Private aDataOPC1:={},aOPC1:={},aSolLot := {}

Default aPedVen      := {}
Default aOpsGeradas  := {}
Default cMsg         := ""

If lRet
	For nI := 1 to nTam
		RegToMemory("SC2", .T.)
		//Se o PA controlar lote, abre a tela pedindo os lotes dos PIs
		aEstruLote := {}
		If !Empty(aOPs[nI][10])
			AbreStru(aOPs[nI][1],aEstruLote,aOPs[nI][3] )
			If !Empty(aEstruLote)
				If !InfoLotePI()//retorna .T. se as OPs foram incluidas
					Help(2,"LOTE",STR0018,STR0019)//"OPs nใo foram criadas."###"Fa็a novamente a inclusใo."
					aEstruLote := {}
					lRet := .F.
				EndIf
			EndIf
		EndIf
		
		If !lRet
			//se cancelar a cria็ใo das OPs intermediarias cancela a inclusใo de todas as OPs
			Exit
		EndIf
		
		M->C2_NUM      := GetSX8Num("SC2","C2_NUM")
		M->C2_ITEM     := "01"
		M->C2_SEQUEN   := "001"
		M->C2_CODPROD  := aOPs[nI][1] // Produto
		M->C2_LOCAL    := aOPs[nI][2] // Local
		M->C2_QUANT    := aOPs[nI][3] // Quantidade
		M->C2_CODUM    := aOPs[nI][4] // Unidade de Medida
		M->C2_UNSVEN   := aOPs[nI][5] // Quantidade na segunda unidade de Medida
		M->C2_SEGUM    := aOPs[nI][6] // Segunda unidade de Medida
		M->C2_DATPRI   := dDatabase() // Previsใo inicial
		M->C2_DATPRF   := dDatabase() + aOPs[nI][7]// Entrega
		M->C2_EMISSAO  := dDatabase() // Emissใo
		M->C2_OBS      := Iif(!Empty(cMsg) .And. IsInCallStack("SM3M350"),cMsg,STR0001) //"OP GERADA PELA ROTINA - SM3M140 ( GERAวรO DE ORDENS DE PRODUวรO)"
		M->C2_PEDIDO   := aOPs[nI][8] //Numero do Pedido
		If aOPs[nI][9] == 'L' 	//Produto com lote	
			M->C2_LOTE     := aOPs[nI][10]// Lote
			M->C2_DTFABRI  := aOPs[nI][11]//Data de Fabricao
			M->C2_DTVALID  := aOPs[nI][12]//Data de Validade
		EndIf
			
		If lRet
			Begin Transaction
			
			RecLock("SC2", .T.)
			C2_FILIAL   := xFilial("SC2")
			C2_NUM      := M->C2_NUM
			C2_ITEM     := M->C2_ITEM
			C2_SEQUEN   := M->C2_SEQUEN
			C2_CODPROD  := M->C2_CODPROD // Informar o c๓digo do produto
			C2_LOCAL    := M->C2_LOCAL 	 //Armazem
			C2_QUANT    := M->C2_QUANT
			C2_CODUM    := M->C2_CODUM
			C2_UNSVEN   := M->C2_UNSVEN // Quantiddade na segunda unidade de medida
			C2_SEGUM    := M->C2_SEGUM 	// Segunda unidade de medida
			C2_DATPRI   := M->C2_DATPRI // Previsใo inicial
			C2_DATPRF   := M->C2_DATPRF // Entrega
			C2_EMISSAO  := M->C2_EMISSAO // Emissใo
			C2_OBS      := M->C2_OBS 	// Emissใo
			C2_PEDIDO   := M->C2_PEDIDO //Pedido de Venda
			If aOPs[nI][9] == 'L'  //Produto com lote	
				C2_LOTE	    := M->C2_LOTE            
				C2_DTVALID  := M->C2_DTVALID
				C2_DTFABRI  := M->C2_DTFABRI
			EndIf 
			MsUnlock()
			oTLogger:Insert("SC2")
			
			If FunName() == "SM3M350"
				cNumOP := SC2->C2_NUM
			EndIf
			
			ConfirmSX8()
			//Executa a grava็ใo
			M3M060Grv()	
			
			If Empty(cMsg)
				cMsg := STR0002 + CRLF //"OP             Produto"
			EndIf
			
			cMsg += SC2->C2_NUM + " - " + SC2->C2_CODPROD + " - " + SB1->B1_DESCRI + CRLF

			End Transaction				
		EndIf
		
		For i := 1 To Len(aPedVen)
			If AllTrim(Upper(aPedVen[i][2])) == AllTrim(Upper(M->C2_CODPROD))
				SC6->(DbGoTo(aPedVen[i][1]))
				RecLock("SC6",.F.)
				SC6->C6_NUMOP := M->C2_NUM
				SC6->(MsUnLock())
			EndIf
		Next
		
		aAdd(aOpsGeradas,{M->C2_NUM,M->C2_ITEM})
	Next nI 
	SmIncSolOp(aOPC1, aDataOPC1)
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGeraOp    บAutor  ณDavid Moraes        บ Data ณ  10/04/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para informar o lote do produto                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function InfoLote(aOPsLote)
Local oDlg
Local nX		  := 0
Local nY		  := 0
Local nOpca		  := 0
Local nCount	  := 0 
Local cDentro	  := "C2_CODPROD/C2_LOTE/C2_DTFABRI/C2_DTVALID" 
Local lRet       := .F.

Private aHeader	  := CriaAhead2("SC2",cDentro)
Private aCols     := {}
Private oGetDados := {}

aHeader[1][14] := .T.//Campo Visual
aHeader[2][9]  := "" //Sem Consulta Padrao
aHeader[2][16] := {} //Nใo necessita de gatinho  para o campo C2_LOTE

MontaCols(aOPsLote)  //Carrega o aCols

DEFINE MSDIALOG oDlg TITLE STR0007 From 005,000 To 030,072 OF oMainWnd  //Gera็ใo de OP  
	 
oGetDados 			:= MsGetDados():New(015, 06, 180, 280,aHeader,3,,,"M3M140LOk","M3M140TOK",,,,,,,,)
oGetDados:aCols 	:= aCols
oGetDados:aHeader	:= oGetDados:aHeader

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,;
			{||nOpca:=1,If(lRet := M3M140TOK(),oDlg:End(),nOpca := 0)},;
			{||nOpca:=2,oDlg:End()}) ;
			VALID nOpca != 0 CENTERED	

//Carrega as informa็๕es do Lote no array aOPsLote.			
IF nOpca == 1
	For nX := 1 To Len(aCols)
		If !oGetDados:aCols[nX][Len(aHeader)+1]				 
			For nY:= 1 To Len(aHeader)
				aOPsLote[nX][1]  := aCols[nX][1] 
				aOPsLote[nX][10] := aCols[nX][2]
				aOPsLote[nX][11] := aCols[nX][3]		
				aOPsLote[nX][12] := aCols[nX][4]		
			Next nY
		EndIf
	Next nX
EndIf		

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMontaCols บAutor  ณDavid Moraes        บ Data ณ  10/04/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega o aCols do Produto                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GeraOp                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaCols(aOPsLote)
Local 	nXi			:= 0
Local 	nX			:= 0

Default aCols 		:= {}
Default aHeader		:= {}

For nX := 1 To Len(aOPsLote)
	If aOPsLote[nX][9] == 'L'
		aAdd(aCols,Array(Len(aHeader)+1))       
		For nXi:= 1 To Len(aHeader)
			aCols[Len(aCols)][1] := aOPsLote[nX][1]
			aCols[Len(aCols)][2] := aOPsLote[nX][10]
			aCols[Len(aCols)][3] := aOPsLote[nX][11]		
			aCols[Len(aCols)][4] := aOPsLote[nX][12]		
		Next nXi                                                         
		aCols[Len(aCols)][Len(aHeader)+1] := .F.	
	EndIf
Next nX	

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM3M140LOk    บAutor  ณDavid Moraes     บ Data ณ  10/04/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Linha do aCols                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GeraOp                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M3M140LOk(nCount)
Local cProduto   := ""//C๓digo do Produto
Local cLote		 := ""//Nome do Lote 
Local dValidade	 := ""//Data de Validade do Lote
Local dFabrica   := ""//Data de Fabricacao do Lote
Local nPosProd 	 := Ascan(aHeader,{ |x| Alltrim(x[2])=="C2_CODPROD"})
Local nPosLote 	 := Ascan(aHeader,{ |x| Alltrim(x[2])=="C2_LOTE"})
Local lUseLote   := .F.
Local lRet     	 := .T.
Local nPos       := 0
Local nConPed    := 0
Default nCount   := oGetDados:nAt

Pergunte("M3M140",.F.)
nConPed    := MV_PAR06

If ValType(nCount) == "O"
	nCount := oGetDados:nAt
EndIf

If !(oGetDados:aCols[nCount][Len(oGetDados:aCols[nCount])]) .And. nConPed == 2
	If Empty(oGetDados:aCols[nCount][nPosProd])
		lRet := .F.
	EndIf
	//Devolve o conteudo do campo da GetDados  	
	cLote    := GdFieldGet('C2_LOTE',nCount,,oGetDados:aHeader,oGetDados:aCols)
	cProduto := GdFieldGet('C2_CODPROD',nCount,,oGetDados:aHeader,oGetDados:aCols)
	dFabrica :=	GdFieldGet('C2_DTFABRI',nCount,,oGetDados:aHeader,oGetDados:aCols)
	dValid	 :=	GdFieldGet('C2_DTVALID',nCount,,oGetDados:aHeader,oGetDados:aCols)	
	lUseLote := SmUseLote(cProduto) $ "L/F"
	
	If lUseLote .And. !Empty(dFabrica) .And. dFabrica < dDataBase()
		Help(2,"FABRICA",STR0008,STR0009)//"A data de fabrica็ใo ้ menor que a data base.", "Verfique a data de fabrica็ใo informada!"
		lRet := .F.
	ElseIf lUseLote .And. Empty(cLote) 
		Help(2,"LOTE",STR0005,STR0006)//"Lote obrigat๓rio","Favor informar lote do produto"
		lRet := .F.
	ElseIf Empty(dFabrica)
		Help(2,"DTFABRICACAO",STR0010,STR0011)//"Data de Fabricacใo Obrigat๓rio","Favor informar data de fabricacใo do produto"
		lRet := .F.
	ElseIf Empty(dValid)
		Help(2,"DTVALIDADE",STR0012,STR0013)//"Data de Validade Obrigat๓rio","Favor informar data de validade do produto"
		lRet := .F. 
	ElseIf dFabrica > dValid 
		Help(2,"DTVALID",STR0014,STR0015)//"A data de validade ้ menor que a data de fabrica็ใo.", "Verifique a data de fabrica็ใo informada!"
		lRet := .F.										
    EndIf
    //Varre a tabela de Saldos em Estoque e verifica se o lote jแ estแ cadastrado.   
    DbSelectArea("SB2")
	DbSetOrder(2)
    If  DbSeek(xFilial("SB2")+cProduto+cLote)   	
    	Help(2,"LTDUPLICADO",STR0016,STR0017)//"Lote duplicado", "Favor informar um lote nใo cadastrado!"
    	lRet := .F.    	    	
    EndIf
    //Varre o aCols verificando se existe lote duplicado
    nPos := Ascan(oGetDados:aCols,{ |x| x[nPosProd]+ x[nPosLote]==cProduto+cLote}) 
    If nPos <> 0 .And. nPos <> nCount
    	Help(2,"LTDUPLICADO",STR0016,STR0017)//"Lote duplicado", "Favor informar um lote nใo cadastrado!"
    	lRet := .F.
    EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM3M140TOK    บAutor  ณDavid Moraes     บ Data ณ  10/04/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Getdados                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GeraOp                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M3M140TOk()
Local nX 	      := 0  
Local lRet		  := .T.

For nX := 1 To Len(oGetDados:aCols)
	If !oGetDados:aCols[nX][Len(aHeader)+1]
		lRet := M3M140LOk(nX)
		If !lRet
			Exit
		EndIf
	EndIf
Next nX

Return lRet

/*/{Protheus.doc} Show
Apresenta as Op geradas

@param aOPs, Array, Numeros das OPs

@author bruno akyo kubagawa
@since 16/10/2013
@version 1.0
/*/
Static Function Show(aOPs)
Local i
Local oLog
Local aAuxArea	:= GetArea()
Default aOPs := {}

oLog := Logger():New()
For i := 1 To Len(aOPs)
	SC2->(DbSetOrder(1)) //C2_FILIAL+C2_NUM+C2_ITEM
	If SC2->(DbSeek(xFilial("SC2")+aOPs[i][1]+aOPs[i][2]))
		oLog:Put("Dados da OP","Numero da OP: " + AllTrim(aOPs[i][1]))
		
		Do While SC2->(!Eof()) .And. SC2->C2_FILIAL == xFilial("SC2") .And.;
			SC2->(C2_NUM + C2_ITEM) == (aOPs[i][1] + aOPs[i][2]) 
			oLog:Put("Dados da OP","Produto: " + AllTrim(SC2->C2_CODPROD) + " - Quantidade: " + AllTrim(Str(SC2->C2_QUANT)))
			SC2->(DbSkip())
		EndDo
	EndIf
Next
oLog:Show()
oLog:Finalize()
RestArea(aAuxArea)

Return
