#INCLUDE "plstose2.ch"
#include "PROTHEUS.CH"
#include "PLSMGER.CH" 
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё PlsToSe2 Ё Autor Ё Wagner Xavier         Ё Data Ё 25/05/04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Gera titulos a partir de um pagamento                 	  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
function PLStoSe2(aCampos,NoUtilizado,aImpostos,lVlrNeg,cCopCre,cOrigem,cCondPag,lUltCalc)
Local aMvPars	:= {}
LOCAL aArea 	:= GetArea()
LOCAL nx
LOCAL i 		:= 0
LOCAL cCodSA2
LOCAL cLojSA2
LOCAL cCodSED
LOCAL nRecTitOri
LOCAL nVlrSE2
LOCAL nPosSA2
LOCAL nPosSED
LOCAL cDiaVen
LOCAL nVlrIns	:= 0
LOCAL dVencto
LOCAL cChaSE2
local nRecSE2		:= 0
local cCodRda		:= ''
local cLote		:= ''
local cOpeLote 	:= ''
LOCAL nPar		:= 0
LOCAL nDecre  	:= 0
LOCAL aRetPtoEnt	:= {}
LOCAL aParcelas 	:= {}
LOCAL cParcSE2 	:= GetMv("MV_1DUP")
LOCAL nTamParc 	:= TAMSX3("E2_PARCELA")[1]
LOCAL nOldVal 	:= 0
LOCAL nOldIrf		:= 0
LOCAL nOldIns		:= 0
LOCAL nOldPis		:= 0
LOCAL nOldCof		:= 0
LOCAL nOldCsl		:= 0
LOCAL cStrTit1	:= ''
LOCAL cStrTit2	:= ''
LOCAL aParcTit 	:= {}
LOCAL nVez		:= 0
LOCAL lRetorno	:= .T.
LOCAL aRecTitOri	:= {}
LOCAL nRndPrec	:= GetNewPar( "MV_RNDPREC", 2 )
LOCAL lRndISS		:= GetNewPar( "MV_RNDISS", .T. )
LOCAL lRndINS		:= GetNewPar( "MV_RNDINS", .T. )
LOCAL lRndCSL		:= GetNewPar( "MV_RNDCSL", .T. )
LOCAL lRndPIS		:= GetNewPar( "MV_RNDPIS", .T. )
LOCAL lRndCOF		:= GetNewPar( "MV_RNDCOF", .T. )
LOCAL lRndIRF		:= ( GetNewPar( "MV_RNDIRF", .T. ) .AND. GetNewPar( "MV_RNDIRRF", .T. ) )
LOCAL lCalIr		:= .T.
LOCAL lCalIss		:= .T.
LOCAL lCalPis		:= .T.
LOCAL lCalCof		:= .T.
LOCAL lCalCsl		:= .T.

Default cCopCre    	:= ""
Default cOrigem    	:= "PLSMPAG"
Default cCondPag   	:= ""
Default lUltCalc		:= .F.

PRIVATE cModRetPIS 	:= GetNewPar( "MV_RT10925", "1" )
PRIVATE nIndexSE2  	:= ""
Private aDadosRef  	:= Array(7)
Private aDadosRet  	:= Array(7)
PRIVATE aDadosImp  	:= Array(3)
PRIVATE cIndexSE2  	:= ""
PRIVATE cChequeAdt 	:= " "
PRIVATE lIntegracao	:= IF(GetMV("MV_EASY")=="S",.T.,.F.)
PRIVATE lAltValor  	:= .F.
PRIVATE cHistDsd		:= CRIAVAR("E2_HIST",.F.)  // Historico p/ Desdobramento
PRIVATE nVlRetPis	:= 0
PRIVATE nVlRetCof  	:= 0
PRIVATE nVlRetCsl	:= 0
PRIVATE nMoeda     	:= 1
PRIVATE lF050Auto  	:= .F.
Private lMsHelpAuto	:= .F.
Private lMsErroAuto	:= .F.

aFill(aDadosRef,0)
aFill(aDadosRet,0)
aFill(aDadosImp,0) 

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Tipo 4 - Varios Pagamentos Mes com calculo Impostos - LA 20100619       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If GetNewPar("MV_PLPGUNI","1") == "4" .And. !lUltCalc 
	lUltCalc := .T.
Endif

If  valtype(aImpostos) == "A" .and. Len(aImpostos) >= 6
	nVlrIns := aImpostos[6]
Endif

aFill(aDadosRef,0)
aFill(aDadosRet,0)
//Carrega as variaveis de memoria
For nx := 1 TO Len( aCampos )
	Do Case
		Case aCampos[nx][1] == "E2_FORNECE" 
			cCodSA2 := aCampos[nx][2]
		Case aCampos[nx][1] == "E2_LOJA"
			cLojSA2 := aCampos[nx][2]
		Case aCampos[nx][1] == "E2_NATUREZ"
			cCodSED := aCampos[nx][2]
		Case aCampos[nx][1] == "E2_PREFIXO"
			cPrefixo := aCampos[nx][2]
		Case aCampos[nx][1] == "E2_NUM"
			cNumero := aCampos[nx][2]
		Case aCampos[nx][1] == "E2_PARCELA"
			cParcela := aCampos[nx][2]
		Case aCampos[nx][1] == "E2_TIPO"
			cTipo := aCampos[nx][2]
		Case aCampos[nx][1] == "E2_PLLOTE"
			cLote := aCampos[nx][2]
		Case aCampos[nx][1] == "E2_PLOPELT"
			cOpeLote := aCampos[nx][2]
		Case aCampos[nx][1] == "E2_CODRDA"
			cCodRda := aCampos[nx][2]
	EndCase
Next nx

DbSelectArea("SA2")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona tabelas                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SA2->(dbSetOrder(1))
SA2->(dbSeek(xFilial("SA2")+cCodSA2+cLojSA2))
nPosSA2 := SA2->(RecNo())
SED->(dbSetOrder(1))
SED->(dbSeek(xFilial("SED")+cCodSED))
nPosSED := SED->(RecNo())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama ponto de entrada para usuario poder atualizar campos no SE2          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  ExistBlock("PLSE2AGR")
	ExecBlock("PLSE2AGR",.F.,.F.)
	SA2->(dbGoTo(nPosSA2))
	SED->(dbGoTo(nPosSED))
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Calcula impostos                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aGets   := {}
lAltera := .F.
lInclui := .T.

If ExistBlock("PLSE2BVL")
	aRetPtoEnt	:= ExecBlock("PLSE2BVL",.F.,.F.,{aCampos,BAU->BAU_CODIGO,{},aImpostos,lVlrNeg})
	aCampos 	:= aRetPtoEnt[1]
	If Len(aRetPtoEnt) >= 3
		aImpostos:= aRetPtoEnt[3]
	EndIf
	SA2->(dbGoTo(nPosSA2))
	SED->(dbGoTo(nPosSED))
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza SE2 com impostos calculados                                       Ё
//Ё Grava SE2 - Contas a Pagar                                                 Ё
//Ё Inicializa variaveis de memoria                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(cCondPag)
	
	SE4->(DbSetOrder(1))
	
	If SE4->(MsSeek(xFilial('SE4')+cCondPag))
		
		If (nPos := ascan(acampos,{|x| x[1]="E2_VALOR"})) > 0
			nVlrSe2 := aCampos[nPos,2]
		EndIf
		
		If (nPos := ascan(acampos,{|x| x[1]="E2_VENCTO"})) > 0
			dVencto := aCampos[nPos,2]
		EndIf
		
		aParcelas := Condicao (nVlrSe2, cCondPag,,dVencto)
		
	Else
		
		MsgAlert(STR0001) //"NЦo Encontrada CondiГЦo de pagamento!!"
		Return
		
	EndIf
	
	If Len(aParcelas) > 0
		
		cParcSE2 := Right("000"+cParcSE2,nTamParc)
		
		For i := 1 to Len(aParcelas)
			
			If (nPos := ascan(acampos,{|x| x[1]="E2_VENCTO"})) > 0
				aCampos[nPos,2] := aParcelas[i,1]
			EndIf
			
			If (nPos := ascan(acampos,{|x| x[1]="E2_VALOR"})) > 0
				aCampos[nPos,2] := aParcelas[i,2]
			EndIf
			
			If (nPos := ascan(acampos,{|x| x[1]="E2_PARCELA"})) > 0
				aCampos[nPos,2] := cParcSE2
			EndIf
			
			If (nPos := ascan(acampos,{|x| x[1]="E2_DESDOBR"})) > 0
				aCampos[nPos,2] := "S"
			Else
				AADD(aCampos,{"E2_DESDOBR","S",NIL})
			EndIf
			
			If (nPos := ascan(acampos,{|x| x[1]="E2_VENCORI"})) > 0
				aCampos[nPos,2] := aParcelas[i,1]
			EndIf
			
			If (nPos := ascan(acampos,{|x| x[1]="E2_SALDO"})) > 0
				aCampos[nPos,2] := aParcelas[i,2]
			EndIF
			
			If (nPos := ascan(acampos,{|x| x[1]="E2_VENCREA"})) > 0
				aCampos[nPos,2] := DataValida(aParcelas[i,1],.T.)
			EndIF
			
			If (nPos := ascan(acampos,{|x| x[1]="E2_VLCRUZ"})) > 0
				aCampos[nPos,2] := aParcelas[i,2]
			EndIF
            
			MsExecAuto({ | a,b,c | Fina050(a,b,c) }, aCampos,3, 3)
			 			
			cParcSE2 := Soma1(cParcSE2,nTamParc,.T.)
		Next
	EndIf
Else//If !Empty(cCondPag)
   if (nPos := ascan(acampos,{|x| x[1]="E2_FLUXO"})) > 0
   	  if aCampos[nPos,2] == nil
   	     aCampos[nPos,2] := "S"
   	  endif   
   	  if aCampos[nPos,3] == nil
   	     aCampos[nPos,3] := "S"
   	  endif   
   endIf

   If (nPos := ascan(acampos,{|x| x[1]="E2_DESDOBR"})) > 0
   	  If aCampos[nPos,2] == nil
   	     aCampos[nPos,2] := "S"
   	  Endif   
   	  If aCampos[nPos,3] == nil
   	     aCampos[nPos,3] := "S"
   	  Endif   
   EndIf
    
  	MsExecAuto({ | a,b,c | Fina050(a,b,c) }, aCampos,3, 3)
	
	If lMsErroAuto
		DisarmTransaction()
		MostraErro()
		lRetorno := .F.
	Else
		cPrefixo	:= SE2->E2_PREFIXO
		cNumero	:= SE2->E2_NUM
		cParcela	:= SE2->E2_PARCELA
		cTipo		:= SE2->E2_TIPO
		lRetorno 	:= .T.	
	Endif
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva posicao SE2                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aRecTitOri	:= SE2->(GetArea())
	
If lRetorno
	nRecSE2 := SE2->(recno())
	while !SE2->(eof()) .and. SE2->(E2_PREFIXO+E2_NUM) == cPrefixo+cNumero
		SE2->(reclock("SE2",.F.))
			SE2->E2_PLLOTE	:= cLote
			SE2->E2_PLOPELT 	:= cOpeLote
			SE2->E2_CODRDA	:= cCodRda
		SE2->(msUnLock())	
	SE2->(dbSkip())
	endDo 
	SE2->(dbGoto(nRecSE2))
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Salva posicao SE2 - se criou novo titulo, regrava posicao                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aRecTitOri	:= SE2->(GetArea())
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Chama ponto de entrada para usuario poder atualizar campos no SE2          Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ExistBlock("PLSE2GRV")
		ExecBlock("PLSE2GRV",.F.,.F.)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Restaura posicao do SE2                                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	SE2->(RestArea(aRecTitOri))	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Recalcula vencimento do inss caso tenha recebido valor de inss ja          Ё
	//Ё calculado e tenha recebido o tipo de prestador                             Ё
	//Ё Cooperado PF - dia 15 do mes seguinte                                      Ё
	//Ё Demais PF    - dia 02 do mes seguinte                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !Empty(cCopCre) .and. nVlrIns > 0 .And. !GetNewPar("MV_MP447",.F.)
		If  cCopCre == "1" // Cooperado
			If  val(substr(dtos(SE2->E2_EMISSAO),7,2)) > 15
				dVencto := lastday(SE2->E2_EMISSAO) + 15
			Else
				dVencto := lastday(SE2->E2_EMISSAO - 16) + 15
			Endif
		Else
			dVencto := lastday(SE2->E2_EMISSAO) + 2
		Endif
		SE2->(dbSetOrder(1))
		
		cChaSE2 := cPrefixo+cNumero+cParcela+"INS"+GetMV("MV_FORINSS")
		
		If SE2->(dbSeek(xFilial("SE2")+cChaSE2,.F.))
		
			SE2->(RecLock("SE2",.F.))
				SE2->E2_VENCTO  := dVencto
				SE2->E2_VENCREA := DataValida(dVencto)
			SE2->(msUnLock())
				
		Endif
	Endif
	
    SE2->(RestArea(aRecTitOri))
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Restaura area                                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RestArea(aArea)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(lRetorno)
