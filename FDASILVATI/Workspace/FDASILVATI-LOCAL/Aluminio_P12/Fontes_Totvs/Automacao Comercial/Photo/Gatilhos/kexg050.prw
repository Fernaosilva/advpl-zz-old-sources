#include "Rwmake.ch"
#include "KEXG050.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXG050   ºAutor  ³Cleber L. Souza     º Data ³  09/04/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gatilho que verifica se o produto esta em Promocao.        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracao ³ Fabio-20/04/2001                                           º±±
±±º          ³ Utilizacao da funcao MSDecimais para arredondamento        º±±
±±º          ³ dos valores para L2_VlrItem (nDesc)                        º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXG050 ()

Local aArea        := GetArea()
Local nNAtual      := n
Local _nI := 0 , _cProcName := "", _aAreaSL2
Local _nX
Local _n
Local nInd
Local _nMoedaPrv  := 1
Local _nDecimais  := 2
//Local lLOJA020    := Alltrim(FunName()) == "LOJA020" rafael
//Local lLoja021    := Alltrim(FunName()) == "LOJA021" rafael
Local _lSemPreco  := .F.
Local lExisteBrinde := .F.
Local aAreaSX7 := SX7->(GetArea())

/* rafael
If lLOJA020
	Private nDesc      := MSDecimais(1)	// atender localizacoes Chile
	Private nMoedaCor  := 1		
Else
   If lLoja021
      nMoedaCor  := nMoedaTr
   EndIf   
   Private nDesc      := MSDecimais( nMoedaCor ) // atender localizacoes Chile
EndIf	
*/
Private nDesc       := 0 
If cPaisLoc == "CHI"
	nDesc      := MSDecimais(1)	// atender localizacoes Chile
	nMoedaCor  := 1	
Else		
	nDesc      := MSDecimais(nMoedaCor)	
EndIf    
//rafael

Private nPosProd   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_PRODUTO"})
Private nPosDesc   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_DESCRI"})
Private nPosQuant  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_QUANT"})
Private nposPunit  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VRUNIT"})
Private nPosPTot   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VLRITEM"})
Private nPosTes    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_TES"})
Private nPosCF     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_CF"})
Private nPosUM     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_UM"})
Private nPosLoc    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_LOCAL"})
Private nPosIPI    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VALIPI"})
Private nPosICM    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VALICM"})
Private nPosISS    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VALISS"})
Private nPosVDESC  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VALDESC"})
Private nPosPDESC  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_DESC"})
Private nPosBASE   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_BASEICM"})
Private nPosVEND   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VEND"})
Private nPosTAB    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_TABELA"})
Private nPosGRA    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_GRADE"})
Private nPosPTAB   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_PRCTAB"}) 
Private nPosBrin   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_BRINDE"}) 
Private nPosEnvelo := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_ENVELO"}) 
Private nPosCliEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_CLIENV"}) 
Private nPosLojEnv := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_LOJENV"}) 
Private nPosLoteCtl:= Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_LOTECTL"}) 
Private nPosNLote  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_NLOTE"}) 
Private nPosLocaliz:= Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_LOCALIZ"}) 
Private nPosNSerie := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_NSERIE"}) 
// V6.09 Private nPosSitua  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_SITUA"}) 
Private nPosKit    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_KIT"}) 
Private nPosPA2Item := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_PA2ITEM"})
Private nPosReserva  	:= aScan(aHeader,{|x| Alltrim(Upper(x[2]))=="LR_RESERVA"})
Private nPosLojaRes  	:= aScan(aHeader,{|x| Alltrim(Upper(x[2]))=="LR_LOJARES"})
Private nPosValFre	:= aScan( aHeader, { |x| Alltrim(Upper(x[2]))=="LR_VALFRE" } )
Private nPosSeguro	:= aScan( aHeader, { |x| Alltrim(Upper(x[2]))=="LR_SEGURO" } )
Private nPosDespesa	:= aScan( aHeader, { |x| Alltrim(Upper(x[2]))=="LR_DESPESA" } )
Private nDescProp   := aScan( aHeader, { |x| Alltrim(Upper(x[2]))=="LR_DESCPRO" } )
Private nPosItem    := aScan( aHeader, { |x| Alltrim(Upper(x[2]))=="LR_ITEM" } )
Private _cItem 		:= Space(TamSx3("L2_ITEM")[1])

If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
	Private nBasImp1 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_BASIMP1"})
	Private nValImp1 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VALIMP1"})
	Private nBasImp2 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_BASIMP2"})
	Private nValImp2 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VALIMP2"})
	Private nBasImp3 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_BASIMP3"})
	Private nValImp3 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VALIMP3"})
	Private nBasImp4 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_BASIMP4"})
	Private nValImp4 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VALIMP4"})
	Private nBasImp5 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_BASIMP5"})
	Private nValImp5 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VALIMP5"})
	Private nBasImp6 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_BASIMP6"})	
	Private nValImp6 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VALIMP6"})		
	Private aMoeda   := {}  //usado na funcao LjGetPreco(LOJA220B)
	For _nX	:=	1 To MoedFin()  //A funcao MoedFin verifica que campos do arq. SM2(Moedas) 
	                            //estao habilitados para uso para determinar quantas 
	                            //moedas estao ativas no sistema
		If(!(Empty(GetMv("MV_MOEDA"+Ltrim(STR(_nX))))))
			LjCriaSimb(_nX)  //Cria o registro da moeda na tabela 24 do SX5, caso nao exista
			AAdd(aMoeda,GetMv("MV_MOEDA"+Ltrim(Str(_nX))))
		Else
			Exit
		Endif
	Next _nX	
EndIf
Private cCodProd    := aCols[N,nPosProd]
Private nQuant      := M->LR_QUANT
Private nValUni     := 0
Private nPrecTab    := 0
Private nNinicial   := Len(Acols)
Private nNAnt       := 0

Public  lVerProm   := .T.  //.T.  habilita gatilhos do sistema - .F. Desabilita gatilhos do sistema

// O trecho abaixo e para que as promocoes so sejam aplicadas
// na tela de venda, pois antes estavam tambem sendo aplicadas na tela de troca.
While !Empty(ProcName(_nI))
	If Upper(Alltrim(ProcName(_nI))) == "LJ010ATE"
		_cProcName := Upper(Alltrim(ProcName(_nI)))
	EndIf
	_nI++
End
If (lLOJA020 .Or. lLoja021) .And. _cProcName <> "LJ010ATE"
  _aAreaSL2 := SL2->(GetArea())
  If lLOJA020 .And. lExistNota
	DbSelectArea("SL2")
	DbSetOrder(1)
	If DbSeek(xFilial("SL2")+SL1->L1_NUM+StrZero(N,2))
		lVerPro := .F.
		aCols[N,nPosCF]     := SL2->L2_TES
		aCols[N,nPosPUnit]  := SL2->L2_VRUNIT
		If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
			aCols[N,nPosPTot]   := Round(aCols[N,nPosPunit] * M->LR_QUANT,nDesc)
			aCols[N,nBasImp1] := 0
			aCols[N,nValImp1] := 0
			aCols[N,nBasImp2] := 0
			aCols[N,nValImp2] := 0
			aCols[N,nBasImp3] := 0
			aCols[N,nValImp3] := 0
			aCols[N,nBasImp4] := 0
			aCols[N,nValImp4] := 0
			aCols[N,nBasImp5] := 0
			aCols[N,nValImp5] := 0
			aCols[N,nBasImp6] := 0
			aCols[N,nValImp6] := 0
		Else
			aCols[N,nPosPTot]   := (aCols[N,nPosPunit] * M->LR_QUANT)
//			aCols[N,nPosBASE]   := aCols[N,nPosPTot]
			aCols[N,nPosIPI]    := LJ010IPI(,,,,"ACOLS")
			aCols[N,nPosICM]    := LJ010ICMS()
			aCols[N,nPosISS]    := LJ010ISS()
		EndIf
		aCols[N,nPosVEND] := SL2->L2_VEND
		aCols[N,nPosPTAB] := SL2->L2_PRCTAB		//aCols[N,nPosPUnit]
		aCols[N,nPostab]  := LJ010DisTb()
		aCols[N][nPosReserva] := Space(TamSx3("L2_RESERVA")[1])
		aCols[N][nPosLojaRes] := Space(TamSx3("L2_LOJARES")[1])
		
	EndIf
  Endif
  RestArea(_aAreaSL2)
  Return(nQuant)
EndIf




// Observacao: Nesta rotina somente entra Produtos (KIT e ENVOLOPES e BRINDE nao entra)
//             esta validacao e feita pelo KEXA680.PRW   
//             O KEXA680 funciona no when do L2_QUANT E L2_VRUNIT
//             Quando um Kit ou um envelope nao e Acessada esta Funcao.


dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1") +  cCodProd)
nValUni := 0
nPrecTab := 0

dbSelectArea("SB0")
dbSetOrder(1)
If DbSeek(xFilial("SB0") + cCodProd)  //Verifica se possui preco cadastrado

	nValUni := VERTAB(2)	// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
							// 1 - Retorna o numero da Tabela que esta sendo utilizada
							// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
	
Endif		

// Verifica se o Produto tem preco
// Caso nao tenha Permite o usuario informar o preco.
If nValUni = 0
	If !LjGetPreco(STR001,STR002 + cCodProd , @nValUni, "SALARIOS",,@_nMoedaPrv)   //include
					//"Digite o Preco de Tabela do Produto","Produto : " + PB5->PB5_CODPRO  + PB5->PB5_CODPRO , @nValUni, "SALARIOS",	
	  RestArea(aAreaSX7)				
      Return(0)
    Endif
    _lSemPreco  := .T.  
	lVerProm	:=	.F. // No LjGetPreco acima, o usuario digitou o preco de venda do produto.
	                // Sendo assim, devemos desabilitar os proximos gatilhos do SX7. - Kelly Christine.					
Endif
_nDecimais  := MsDecimais(nMoedaCor)
nValUni := Round(xMoeda(nValUni,_nMoedaPrv,nMoedaCor,dDataBase,_nDecimais+1),_nDecimais)

//Acerto o preco de tabela
nPrecTab := nValUni		

//Aplica Promocao - Sobre Produto
lBrinde:=.F.
aRet := KEXA640(cCodProd,nQuant,SA1->A1_COD,SA1->A1_LOJA,nValUni,.F.)
If  aRet[1,1] == "D" .Or. aRet[1,1] == "V"      //Se a promocao for de desconto ou preco
     nValUni   := aRet[1,2]
     lVerProm  := .F.
ElseIf  aRet[1,1] == "B"		//Se a promocao for de brinde
  	 // aRet[1,3]  Produto aRet[1,4]  Quantidade aRet[1,2]  Preco 
    lBrinde	   :=.T.
    lVerProm   := .F.
EndIf

lVerPro := .F.			

// Somente verifica qual TES sera incluido na Venda Balcao, caso a posicao referente ao TES estiver
// vazia. - Kelly Christine.
// Segundo ajuste do TES para o Chile no B1_TS tera o TES com IVC
If	Empty(aCols[N,nPosTES])
	//Verifica se e troca de outra Loja localizada para buscar o TES de entrada
	If FunName() == "LOJA021" .And. nVlrTran == 0 .And. lTrocaOut			
		//Posiciona no TES de saida para verificar qual e o TES de devolucao correspondente					
		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek(xFilial("SF4")+IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS))
		//Verifica se existe o TES de devolucao, caso contrario pega do parametro MV_TESTROC				
		aCols[N,nPosTES]:= IIF(!Empty(SF4->F4_TESDV),SF4->F4_TESDV,GetMv("MV_TESTROC"))				
	Else
		aCols[N,nPosTES]:= IIF(!lGradProd,IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS),SB4->B4_TS)
	EndIf	
EndIf	

dbSelectArea("SF4")
dbSetOrder(1)
dbSeek(xFilial("SF4")+aCols[N,nPosTES])

aCols[N,nPosCF]     := SF4->F4_CF
aCols[N,nPosPUnit]  := nValUni
If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
	aCols[N,nPosPTot]   := Round(aCols[N,nPosPunit] * M->LR_QUANT,nDesc)
	aCols[N,nBasImp1] := 0
	aCols[N,nValImp1] := 0	
	aCols[N,nBasImp2] := 0
	aCols[N,nValImp2] := 0	
	aCols[N,nBasImp3] := 0
	aCols[N,nValImp3] := 0	
	aCols[N,nBasImp4] := 0
	aCols[N,nValImp4] := 0	
	aCols[N,nBasImp5] := 0
	aCols[N,nValImp5] := 0
	aCols[N,nBasImp6] := 0		
	aCols[N,nValImp6] := 0		
	If _lSemPreco  //Caso o item nao tenha preco cadastrado executar o calculo dos impostos variaveis
	   Lj010Imps()    
	EndIf   
Else
	aCols[N,nPosPTot]   := (aCols[N,nPosPunit] * M->LR_QUANT)
//	aCols[N,nPosBASE]   := aCols[N,nPosPTot]
	aCols[N,nPosIPI]    := LJ010IPI(,,,,"ACOLS")
	aCols[N,nPosICM]    := LJ010ICMS()
	aCols[N,nPosISS]    := LJ010ISS()
EndIf	
aCols[N,nPosVDESC]  := 0
aCols[N,nPosPDESC]  := 0
aCols[N,nPosVEND]   := IIF(Empty(aCols[N,nPosVEND]),IIF(!GetMv("MV_LJMOD3",,.F.) .Or. Type("M->L1_VEND")=="U",SA3->A3_COD,M->L1_VEND),aCols[N,nPosVEND])
//aCols[N,nPosGRA]    := "N"
nPrecTab  := VERTAB(2)     // 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1. 
                              // 1 - Retorna o numero da Tabela que esta sendo utilizada
	                           // 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
aCols[N,nPosPTAB]	   := nValUni		//IIF(nPrecTab>0,nPrecTab,nValUni)
aCols[N,nPostab]    := LJ010DisTb()
aCols[N][nPosReserva] := Space(TamSx3("L2_RESERVA")[1])
aCols[N][nPosLojaRes] := Space(TamSx3("L2_LOJARES")[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe brinde relacionado ao produto no aCols ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd:=1 To Len(aCols)

	If Left(aCols[nInd,nPosBrin],Len(aCols[nInd,nPosBrin])-1) == aCols[n,nPosProd]+StrZero(n,3)
		
		lExisteBrinde := .t.
		           _N := nInd
		
		Exit
		
	EndIf	
Next

If lBrinde 
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+aRet[1,3])

	dbSelectArea("SB0")
	dbSetOrder(1)
	dbSeek(xFilial("SB0")+aRet[1,3])

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso o brinde ja exista no aCols somente atualiza as informacoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lExisteBrinde
		
		AADD(aCols,Array(Len(aHeader)+1))

		_N := Len(aCols)
		
	EndIf
		
	If !aCols[n,Len(aHeader)+1]
		aCols[_N,Len(aHeader)+1] := .F.
	EndIf	
	
	// Segundo ajuste do TES para o Chile no B1_TS tera o TES com IVC	
	If	Empty(aCols[_N,nPosTES])
		//Verifica se e troca de outra Loja localizada para buscar o TES de entrada
		If FunName() == "LOJA021" .And. nVlrTran == 0 .And. lTrocaOut			
			//Posiciona no TES de saida para verificar qual e o TES de devolucao correspondente					
			dbSelectArea("SF4")
			dbSetOrder(1)
			dbSeek(xFilial("SF4")+IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS))
			//Verifica se existe o TES de devolucao, caso contrario pega do parametro MV_TESTROC				
			aCols[_N,nPosTES]:= IIF(!Empty(SF4->F4_TESDV),SF4->F4_TESDV,GetMv("MV_TESTROC"))				
		Else
			aCols[_N,nPosTES]:= IIF(!lGradProd,IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS),SB4->B4_TS)
		EndIf			
	EndIf	
	
	dbSelectArea("SF4")
	dbSetOrder(1)
	dbSeek(xFilial("SF4")+aCols[_N,nPosTES])
	
	// aRet[1,3]  Produto aRet[1,4]  Quantidade aRet[1,2]  Preco
	
	aCols[_N,nPosCF]     := SF4->F4_CF
	aCols[_N,nPosProd]   := aRet[1,3]       // Produto
	aCols[_N,nPosDesc]   := SUBS(SB1->B1_DESC,1,15)
	aCols[_N,nPosQuant]  := aRet[1,4]       // Quantidade
	aCols[_N,nPosPUnit]  := aRet[1,2]       // Valor Unitario
	aCols[_N,nPosUM]     := SB1->B1_UM
	aCols[_N,nPosLoc]    := SB1->B1_LOCPAD
	If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
	   aCols[_N,nPosPTot]   := Round(aRet[1,2] * aCols[_N,nPosQuant], nDesc) // Atender localizacoes chile
		aCols[_N,nBasImp1] := 0
		aCols[_N,nValImp1] := 0	
		aCols[_N,nBasImp2] := 0
		aCols[_N,nValImp2] := 0	
		aCols[_N,nBasImp3] := 0
		aCols[_N,nValImp3] := 0	
		aCols[_N,nBasImp4] := 0
		aCols[_N,nValImp4] := 0	
		aCols[_N,nBasImp5] := 0
		aCols[_N,nValImp5] := 0	
		aCols[_N,nBasImp6] := 0				
		aCols[_N,nValImp6] := 0				
	Else
		nNAnt := N
		N := _N	
	   aCols[_N,nPosPTot]   := Round(aRet[1,2] * aCols[_N,nPosQuant], 2) // Manter o padrao Brasil
//		aCols[N,nPosBASE]   := aCols[N,nPosPTot]	
		aCols[_N,nPosIPI]    := LJ010IPI(,,,,"ACOLS")
		aCols[_N,nPosICM]    := LJ010ICMS()
		aCols[_N,nPosISS]    := LJ010ISS()		
		N := nNAnt
	EndIf
	aCols[_N,nPosVDESC]  := 0
	aCols[_N,nPosPDESC]  := 0
	aCols[_N,nPosVEND]   := IIF(Empty(aCols[_N,nPosVEND]), aCols[N,nPosVEND], aCols[_N,nPosVEND]) // pega o vendedor do produto principal
//	aCols[N,nPosGRA]    := "N"
	aCols[_N,nPosLoteCtl]:= ""
	aCols[_N,nPosNLote]  := ""
	aCols[_N,nPosLocaliz]:= ""
	aCols[_N,nPosNSerie] := ""
// V6.09 	aCols[N,nPosSitua]  := ""
	nPrecTab		:= VERTAB(2)     // 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1. 
                                   // 1 - Retorna o numero da Tabela que esta sendo utilizada
	                                // 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
	aCols[_N,nPosPTAB]	 := aRet[1,2]		//IIF(nPrecTab>0,nPrecTab,nValUni)                                
	aCols[_N,nPostab]    := LJ010DisTb()
	aCols[_N,nPosEnvelo] := ""
	aCols[_N,nPosPA2Item]:= ""			   // Item do PA2				
	aCols[_N,nPosCliEnv] := ""
	aCols[_N,nPosLojEnv] := ""
	aCols[_N,nPosKit]    := ""              // Grava "S" se for Kit.
	aCols[_N,nPosBrin]   := cCodProd+STRZERO(N,3)+"S"	// 3 Grava o Produto que originou com Brinde
	aCols[_N][nPosReserva] := Space(TamSx3("L2_RESERVA")[1])
	aCols[_N][nPosLojaRes] := Space(TamSx3("L2_LOJARES")[1])
	aCols[_N][nPosValFre]  := 0
	aCols[_N][nPosSeguro]  := 0
	aCols[_N][nPosDespesa] := 0
	aCols[_N][nDescProp]   := 0

	//Se estiver na tela de troca localizada e for troca de outra loja
	//atualiza o campo L2_ITEM
	If FunName() == "LOJA021" .And. nVlrTran == 0 .And. lTrocaOut
		aCols[_N][nPosItem]:= Soma1(IIF(_N-1 > 0,aCols[_N-1][nPosItem],_cItem))
	EndIf	
ElseIf lExisteBrinde
	aCols[nInd,nPosBrin]   := cCodProd+STRZERO(N,3)+"N"	// 3 Grava o Produto que originou com Brinde
	aCols[nInd,Len(aHeader)+1] := .T.
Endif

AjustaoGet(@nNinicial) // Atualizar oGet da Tela Chamada do KEXG040                	

// Realiza o recalculo dos impostos variaveis.
If cPaisLoc <> "BRA" 
	Lj010Imps()
EndIf

RestArea(aArea)
n := nNAtual  // volta o N para o mesmo da entrada no P.E. O N está sendo alterado  
              // e replicando a quantidade do ultimo N para todo aCols.                 

Return(nQuant)
