#include "PROTHEUS.CH"
#include "SDIC.CH"
#include "SMXCEL.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SldBco    ³ Autor ³ Eduardo Riera         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Saldo Bancario em uma data                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SldBco(cBanco,cAgencia,cConta,dData,nMoeda)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cBanco  : Codigo do Banco - Se Branco Todos                ³±±
±±³          ³ cAgencia: Agencia Bancaria                                 ³±±
±±³          ³ cConta  : Conta Bancaria                                   ³±±
±±³          ³ dData   : Data do Saldo - Se Branco Data Base              ³±±
±±³          ³ nMoeda  : Moeda do Saldo Bancario.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                         
Function SldBco(cBanco,cAgencia,cConta,dData,nMoeda)
Local aArea     := { Alias() , IndexOrd() , Recno() }
Local aAreaSA6  := { SA6->(IndexOrd()), SA6->(Recno()) }
Local aBcoSA6   := {}
Local nSaldo    := 0
Local bCondSA6
Local nCntFor   := 0
Local nMaxFor   := 0
Local nMoedaBco := 1

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Testa os parametros vindos do Excel                  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cBanco   := If(Empty(cBanco),"",cBanco)
cAgencia := If(Empty(cAgencia),"",cAgencia)
cConta   := If(Empty(cConta),"",cConta)
cConta   := If(Empty(cConta),"",cConta)
dData    := If(Empty(dData),dDataBase(),dData)
nMoeda      := If(Empty(nMoeda),1,nMoeda)

If ( ValType(cBanco)=="N" )
	cBanco := PadR(cBanco,FieldDic("A6_BANCO",SD_FSIZE,"SA6"))
EndIf
If ( ValType(cAgencia)=="N" )
	cAgencia := PadR(cAgencia,FieldDic("A6_AGENCIA",SD_FSIZE,"SA6"))
EndIf
If ( ValType(cConta)=="N" )
	cConta := PadR(cConta,FieldDic("A6_CONTA",SD_FSIZE,"SA6"))
EndIf

If ( ValType(nMoeda)=="C" )
	nMoeda := Val(nMoeda)
EndIf
dData := DataWindow(dData)
If ( Upper(cBanco) $ "TODOS#ALL")
	cBanco := ""
EndIf
If ( Upper(cAgencia) $ "TODOS#ALL")
	cAgencia := ""
EndIf
If ( Upper(cConta) $ "TODOS#ALL")
	cConta := ""
EndIf

dbSelectArea("SA6")
dbSetOrder(1)
SMSeek(xFilial("SA6")+cBanco+cAgencia+cConta,.T.)
If cPaisLoc != "BRA"
	nMoedaBco := Max(Val(SA6->A6_MOEDA),1)
EndIf
bCondSA6 := {|| !Eof() .And.;
(Empty(cBanco).Or.cBanco==SA6->A6_BANCO) .And.;
(Empty(cAgencia).Or.cAgencia==SA6->A6_AGENCIA).And.;
(Empty(cConta).Or.cConta==SA6->A6_CONTA) }
While ( Eval(bCondSA6) .And. SA6->A6_FILIAL == xFilial("SA6"))
	aadd(aBcoSA6,{ SA6->A6_BANCO, SA6->A6_AGENCIA , SA6->A6_CONTA })
	dbSelectArea("SA6")
	dbSkip()
EndDo
nMaxFor := Len(aBcoSA6)
For nCntFor := 1 To nMaxFor
	nSaldo += RecSalBco(aBcoSa6[nCntFor,1],aBcoSa6[nCntFor,2],aBcoSa6[nCntFor,3],dData)
Next

dbSelectArea("SA6")
dbSetOrder(aAreaSA6[1])
dbGoto(aAreaSA6[2])

dbSelectArea(aArea[1])
dbSetOrder(aArea[2])
dbGoto(aArea[3])

Return(xMoeda(nSaldo,nMoedaBco,nMoeda,dData))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RetBcos  ³ Autor ³ Wanderley Goncalves    ³ Data ³ 06/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna array de bancos com saldos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RetBcos()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dData   : Data do Saldo - Se Branco Data Base              ³±±
±±³          ³ nMoeda  : Moeda do Saldo Bancario.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RetBcos(dData,nMoeda)

Local aBancos := {}

dData    := If(Empty(dData),dDataBase(),dData)
nMoeda      := If(Empty(nMoeda),1,nMoeda)

DbSelectArea("SA6")
DbGoTop()
Do While !SA6->(Eof() .And. SA6->A6_FILIAL == xFilial("SA6"))
	If SA6->A6_FLUXO <> "2"
		AAdd(aBancos, { SA6->A6_NOME, SldBco(SA6->A6_BANCO,SA6->A6_AGENCIA,SA6->A6_CONTA,dData,nMoeda)})
	EndIf
	SA6->(DbSkip())
EndDo

Return(aBancos)

/*/{Protheus.doc} Fluxo
	Retorna array do Fluxo de Caixa.
@author thiago.santos
@since 15/10/2013
@version 1.0
		
@param cParam, character, String no formato dd/MM/aaaaXC
@param dDataDe, data, Data inicial

@return array, Array com fluxo de caixa

@description

O parâmetro cParam deve ser montado da seguinte forma:
	dd - Dia
	MM - Mês
	aaaa - Ano
	X - Se "S", inclui transações programadas. Se "N", não inclui.
	C - Moeda

/*/
Function Fluxo(cParam,dDataDe)
Local aFluxo    := {}                
Local aVenc     := {}                   
Local aTotDatas := {} 
Local aTitulos  := {}

// aFluxo[n,1] = Ano (AAAA).
// aFluxo[n,2] = Mes (MM).
// aFluxo[n,3] = Quinzena: 1a. ou 2a.
// aFluxo[n,4] = Data
// aFluxo[n,5] = Carteira: "Bancos", "Entradas", "Saidas", "Saldo"
// aFluxo[n,6] = Categoria (descricao)
// aFluxo[n,7] = Valor (saldo de bancos, saldo CP, saldo CR, saldo de cada dia)

Local aFluxoSld := {}   // Com saldos por dia.
Local dDataAte
Local nMoedaOrig := 1, nMoedaDest , nConvert
Local cAno, cMes, cQuinzena, dData, cCodCat, cDescri
Local cArq, cChave, cFor, nIndex
Local xAnt, nValor, cQuinzAnt, cMesAnt, cAnoAnt, lSaldo
Local i, nSaldo
Local dProxDat, nNumPag      
Local dDataRef  := CToD( "" ) 
Local dRefCabec := CToD( "" ) 
Local cConsOrc
Local dDataOrc
Local cStatus
Local nDias
Local nx
Local dx     
Local cStatusMV	:= Substr(cParam, 11, 1) //Status ?
Local nInd

Local cConsPed   := ""
Local nLoop      := 0  
Local nPrcCompra := 0        
Local nValTot    := 0 

Local lProcessa  := .T. 
Local nValAux		:= 0 // Variavel de valor auxiliar. Rafael Almeida 09/03/10

DEFAULT dDataDe  := dDataBase()  

dDataAte   := CtoD(Left(cParam, 10))
dDataAte   := If(Empty(dDataAte),dDataDe + 30,dDataAte)
nMoedaDest := Val(Substr(cParam, 12, 1))
nConvert   := Val(Substr(cParam, 13, 1))
nConsOrc   := Val(Substr(cParam, 14, 1))
If nConsOrc == 1
	dDataOrc   := CtoD(Substr(cParam, 15,10))
EndIf                               

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Verifica os pedidos de compras / vendas                                                                      ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len( cParam ) > 24
	cConsPed := Substr(cParam, 25, 1)
EndIf 

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Obtem o saldo dos bancos.                                                                                    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA6")
SMSeek(xFilial("SA6"))
Do While !SA6->(Eof()) .And. SA6->A6_FILIAL == xFilial("SA6")
	If SA6->A6_Fluxo <> "2"
		cAno      := Str(Year(dDataDe),4)
		cMes      := StrZero(Month(dDataDe),2)
		cQuinzena := If(Day(dDataDe)<=15,"1ª","2ª")
		AAdd(aFluxo, {cAno, cMes, cQuinzena, dDataDe, STR0013, STR0009+SA6->A6_Nome, SldBco(SA6->A6_Banco, SA6->A6_Agencia, SA6->A6_Conta, dDataDe, nMoedaDest),1, "BANCO", 0})  //"  Saldo " //"Bancos"
	EndIf
	SA6->(dbSkip())
EndDo

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Obtem as Contas a Receber (inclusive vencidos), ate a Data Limite.                                           ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

dbSelectArea("SE1")
cArq   := CriaTrab(NIL,.F.)
cChave := "e1_filial + Dtos(e1_VencRea) + e1_CodCat"
cFor   := "e1_filial == '"+xFilial("SE1")+"' .And. e1_Saldo > 0 .And. Dtos(e1_VencRea) <= '" + Dtos(dDataAte) + "' .And. e1_Fluxo <> '2'"
IndRegua("SE1", cArq, cChave, , cFor, , .F.)
dbSelectArea("SE1")
nIndex := RetIndex("SE1")
#IFNDEF TOP
	dbSetIndex(cArq + OrdBagExt())
#ENDIF
dbSetOrder(nIndex + 1)
dbGoTop()

Do While se1->(!Eof() )

	xAnt   := Dtos(se1->e1_VencRea) + se1->e1_CodCat
	nValor := 0           
	
	If E1_FLUXO == "2"
		dbSkip()
		Loop
	EndIf
			
	If E1_SALDO == 0
		dbSkip()
		Loop
	EndIf
 
   While se1->(!Eof()) .And. Dtos(se1->e1_VencRea) + se1->e1_CodCat == xAnt
 
 		If SE1->E1_VENCREA < dDataDe
 			dData := dDataDe
 		Else
 			dData := SE1->E1_VENCREA
 		EndIf
 		cStatus   := IIF(SE1->E1_VENCREA < dDataBase(), "Vencido", "Previsto")
		
 		nDias     := Abs(SE1->E1_VENCREA - dDataBase())
		cAno      := Str(Year(dData),4) 		
		cMes      := StrZero(Month(dData),2) 		
		cQuinzena := If(Day(dData)<=15,"1ª","2ª") 		
		cCodCat   := se1->e1_CodCat		
	
		nMoedaOrig := Max(Val(SE1->E1_Moeda), 1) 		

		If nConvert == 1
			nValAux	:= xMoeda(SE1->E1_Saldo, nMoedaOrig, nMoedaDest, dDataBase() ) 			
		Else
			nValAux	:= xMoeda(SE1->E1_Saldo, nMoedaOrig, nMoedaDest, se1->e1_VencRea)			
		EndIf     

		If AllTrim(SE1->E1_TIPO) $ "A|B|C|M|N|O|P"
			nValAux := nValAux * (-1)
		EndIf	   
		
		nValor += nValAux 		
	
		se1->(dbSkip())
		
	End

	dbSelectArea("SED")
	dbSetOrder(1)
	SMSeek(xFilial("SED")+cCodCat)
	cDescri := If(!Found(), STR0010, sed->ed_Descri)  //"DIVERSOS"
		
	AAdd(aFluxo, {cAno, cMes, cQuinzena, dData, STR0014, " "+cDescri, nValor , 2, cStatus, nDias}) //"Entradas"
		
	
	dData := If(se1->e1_VencRea < dDataDe, dDataDe, se1->e1_VencRea)    // Vencidos, joga na Data Base.
EndDo

dbSelectArea("SE1")
RetIndex("SE1")
FErase(cArq + OrdBagExt())

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Obtem as Contas a Pagar (inclusive vencidos), ate a Data Limite.                                             ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE2")
cArq   := CriaTrab(NIL,.F.)
cChave := "e2_filial + Dtos(e2_VencRea) + e2_CodCat"
cFor   := "e2_filial == '"+xFilial("SE2")+"' .And. e2_saldo > 0 .And. Dtos(e2_VencRea) <= '" + Dtos(dDataAte) + "' .And. e2_Fluxo <> '2'"
IndRegua("SE2", cArq, cChave, , cFor, , .F.)
dbSelectArea("SE2")
nIndex := RetIndex("SE2")
#IFNDEF TOP
	dbSetIndex(cArq + OrdBagExt())
#ENDIF
dbSetOrder(nIndex + 1)
dbGoTop()
Do While se2->(! Eof())


	xAnt   := Dtos(se2->e2_VencRea) + se2->e2_CodCat
	nValor := 0
   
	While se2->(! Eof()) .And. Dtos(se2->e2_VencRea) + se2->e2_CodCat == xAnt

		If SE2->E2_VENCREA < dDataDe
 			dData := dDataDe
 		Else
 			dData := SE2->E2_VENCREA
 		EndIf
 		cStatus   := IIF(SE2->E2_VENCREA < dDataBase(), "Vencido", "Previsto")
 		nDias     := Abs(SE2->E2_VENCREA - dDataBase())
		cAno      := Str(Year(dData),4)
		cMes      := StrZero(Month(dData),2)
		cQuinzena := If(Day(dData)<=15,"1ª","2ª")
		cCodCat   := se2->e2_CodCat
	
		nMoedaOrig := Max(Val(SE2->E2_Moeda), 1)
	
		If nConvert == 1
			nValAux	:= xMoeda(SE2->E2_Saldo, nMoedaOrig, nMoedaDest, dDataBase() )
		Else
			nValAux	:= xMoeda(SE2->E2_Saldo, nMoedaOrig, nMoedaDest, se2->e2_VencRea)
		EndIf             

		If AllTrim(SE2->E2_TIPO) $ "A|B|C|M|N|O|P"
			nValAux := nValAux * (-1)
		EndIf	
		
		nValor += nValAux 
		
		se2->(dbSkip())
	
	End


	dbSelectArea("SED")
	dbSetOrder(1)
	SMSeek(xFilial("SED")+cCodCat)
	cDescri := If(!Found(), STR0010, sed->ed_Descri)  //"DIVERSOS"
		
	AAdd(aFluxo, {cAno, cMes, cQuinzena, dData, STR0015, " "+cDescri, nValor, 3, cStatus, nDias}) //"Saidas"
		
EndDo

dbSelectArea("SE2")
RetIndex("SE2")
FErase(cArq + OrdBagExt())

If cStatusMV $ "145"
// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Inlcui as Transacoes Programadas.                                                                            ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SEP")
SMSeek(xFilial("SEP"))
	Do While !SEP->(EOF()) .And. SEP->EP_FILIAL == xFilial("SEP")
	
	dProxDat := SEP->EP_ProxDat
	nNumPag  := SEP->EP_NumPag
	
	// Gera as parcelas.
	Do While dProxDat <= dDataAte .And. nNumPag > 0  .And. SEP->EP_FILIAL == xFilial("SEP")
		
			cStatus   := IIF(dProxDat < dDataBase(), "Vencido", "Programado")
		nDias     := Abs(dProxDat - dDataBase())
		cAno      := Str(Year(dProxDat),4)
		cMes      := StrZero(Month(dProxDat),2)
		cQuinzena := If(Day(dProxDat)<=15,"1ª","2ª")
		
		dbSelectArea("SED")
		dbSetOrder(1)
		SMSeek(xFilial("SED")+SEP->EP_CodCat)
		cDescri := If(!Found(), STR0010, SED->ED_Descri)  //"DIVERSOS"
		
		nMoedaOrig := Max(Val(SEP->EP_Moeda), 1)
	
		If nConvert == 1
			nValor := xMoeda(SEP->EP_Valor, nMoedaOrig, nMoedaDest, dDataBase())
		Else
			nValor := xMoeda(SEP->EP_Valor, nMoedaOrig, nMoedaDest, dProxDat)
		EndIf
		
		AAdd(aFluxo, {cAno, cMes, cQuinzena, If(dProxDat < dDataDe, dDataDe, dProxDat) , If(SEP->EP_TpCart=="1",STR0014,STR0015), " " + Trim(cDescri) + STR0011, nValor,If(SEP->EP_TpCart=="1",2,3), cStatus, nDias})  //" (prev.)" //"Entradas"###"Saidas"
		
		// Calcula a proxima data.
		Do Case
			Case SEP->EP_Frequen == "1"        // Semanal.
				dProxDat += 7
				
			Case SEP->EP_Frequen == "2"        // Quinzenal.
				dProxDat += 15
				
			Case SEP->EP_Frequen == "3"        // Mensal.
				dProxDat := SEPProxData(dProxDat,SEP->EP_FREQUEN,SEP->EP_PROXDAT)
				
			Case SEP->EP_Frequen == "4"        // Anual.
				dProxDat := CtoD( Left(DtoC(dProxDat),6) + Str(Year(dProxDat)+1,4) )
				
		EndCase
		
		nNumPag -= 1
		
	EndDo
	
	dbSelectArea("SEP")
	dbSkip()
	
EndDo
EndIf

If nConsOrc == 1
	For dx := dDataOrc to dDataAte
		// Processa os orçamentos
		SEC->(dbGoTop())
		aSEC := {}
		aRecSEC := {}
		While ! SEC->(eof())  .And. SEC->EC_FILIAL == xFilial("SEC")
			If SEC->EC_INICIO == dx 
	
				aAdd(aSEC,SEC->EC_CODIGO+SEC->EC_ITEM)
					
			EndIf
			SEC->(dbSkip())
		End
	
		For nx := 1 to Len(aSEC)
			dbSelectArea("SEF")
			If SEF->( SMSeek(xFilial("SEF")+aSec[nx]+Str(nMoedaDest,1,0)) )
				While !Eof() .And. aSec[nx]+Str(nMoedaDest,1,0) == SEF->EF_CODIGO+SEF->EF_ITEM+SEF->EF_MOEDA;
							 .And. SEF->EF_FILIAL == xFilial("SEC")
					SED->(dbSetOrder(1))				
					SED->(SMSeek(xFilial("SED")+SEF->EF_CODCAT))
					
					
					dData := dx
					cStatus   := IIF(dData < dDataBase(), "Vencido", "Previsto")
					nDias     := Abs(dx - dDataBase())
					cAno      := Str(Year(dData),4)
					cMes      := StrZero(Month(dData),2)
					cQuinzena := If(Day(dData)<=15,"1ª","2ª")
					cCodCat   := SEF->EF_CODCAT
				
			
					If (SED->ED_TPCART $ "1/7")
						AAdd(aFluxo, {cAno, cMes, cQuinzena, dData, STR0014, " "+SED->ED_DESCRI, SEF->EF_VALOR , 2, cStatus, nDias}) 
						
					Else
						AAdd(aFluxo, {cAno, cMes, cQuinzena, dData, STR0015, " "+SED->ED_DESCRI, SEF->EF_VALOR,3, cStatus, nDias}) //"Saidas"

					EndIf
		
					
					dbSkip()
				End			
			EndIf
		Next
	Next
EndIf

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Apura os pedidos de compras                                                                                  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cConsPed $ "1|2"       

	aTotDatas := {}

	dbSelectArea("SC7")                               
	dbSetOrder(1)
	SMSeek(xFilial("SC7"))

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Varre a tabela de pedidos                                                                                    ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !SC7->( Eof() ) .And. SC7->C7_FILIAL == xFilial("SC7") 

		nValTot := 0
		aVenc	  := {}
		
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ Varre os itens do pedido                                                                                     ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SC8")	   
		dbSetOrder(1)
		SMSeek(xFilial("SC8")+ SC7->C7_NUMPED )
	
		While !SC8->( Eof() ) .And. SC8->C8_NUMPED==SC7->C7_NUMPED  .And. SC8->C8_FILIAL == xFilial("SC8")
			
			// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			// ³ Considera apenas os pedidos com quantidade a entregar                                                        ³
			// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SC8->C8_QUJE < SC8->C8_QUANT 
			
				lProcessa := .T. 

				// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				// ³ Verifica o item quanto a tes ( duplicata )                                                                   ³
				// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SB1->( SMSeek(xFilial("SB1")+ SC8->C8_CODPROD )) // Posiciona Produto
					If !Empty( SB1->B1_TE ) .And. SF4->( SMSeek(xFilial("SF4")+ SB1->B1_TE ) )  // Posiciona TES
						lProcessa := ( SF4->F4_DUPLIC == "1" ) 
					EndIf 
				Else
					lProcessa := .F. 					
				EndIf 								
					
				If lProcessa 	                    
				
					// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					// ³ Data de referencia                                                                                           ³
					// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dDataRef   := If( SC8->C8_DATPRF < dDataBase(), dDataBase(), DataValida(SC8->C8_DATPRF, "1"))
					
					nPrcCompra := SC8->C8_PRCUNI 
					nValTot	  := ((SC8->C8_QUANT-SC8->C8_QUJE) * nPrcCompra ) 
					                   
					// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					// ³ Processa a condicao de pagamento                                                                             ³
					// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aVenc := Condicao(nValTot, SC7->C7_COND,,dDataRef)

					If !Empty( aVenc )
					
						// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						// ³ Varre as parcelas                                                                                            ³
						// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nLoop := 1 To Len(aVenc)        
						
							dDataParc := DataValida( aVenc[ nLoop, 1 ], "1" ) 
						
							If dDataParc <= dDataAte 
							
								// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								// ³ Cria os acumulados por data                                                                                  ³
								// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							
								If Empty( nScanDatas := AScan( aTotDatas, { |x| x[1] == dDataParc } ) )
									AAdd( aTotDatas, { dDataParc, aVenc[ nLoop, 2 ] } )
								Else 										
									aTotDatas[ nScanDatas, 2 ] += aVenc[ nLoop, 2 ]
								EndIf								
							
							EndIf 										
						
						Next nLoop  
						
					Endif
					
				EndIf 					
					
			EndIf 				

			dbSelectArea("SC8")				
			dbSkip()
			
		Enddo
		
		dbSelectArea("SC7")
		dbSkip()
		
	EndDo 		

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Descarrega os acumulados no fluxo                                                                            ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( aTotDatas ) 	
	
		For nLoop := 1 to Len( aTotDatas ) 
		
			dDataParc := aTotDatas[ nLoop, 1 ] 
			cStatus   := IIF(dDataParc < dDataBase(), "Vencido", "Previsto")
			nDias     := Abs(dDataParc - dDataBase())
			cAno      := Str(Year( dDataParc),4)
			cMes      := StrZero(Month(dDataParc),2)
			cQuinzena := If(Day(dDataParc)<=15,"1ª","2ª") 
							
			AAdd(aFluxo, {cAno, cMes, cQuinzena, dDataParc,STR0015, "PEDIDOS DE COMPRAS (PREV.)", aTotDatas[ nLoop, 2 ], 3, cStatus, nDias}) 

		Next nLoop 	

	EndIf 	
 
EndIf

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Apura os pedidos de vendas                                                                                   ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cConsPed $ "1|3" 

	aTotDatas := {}

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Ordena por numero de NF                                                                                      ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SC5")
	dbSetOrder(2)
	SMSeek(xFilial("SC5"))

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Varre a tabela de pedidos                                                                                    ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !SC5->( Eof() ) .And. Empty( SC5->C5_NUMNF )  .And. SC5->C5_FILIAL == xFilial("SC5")
	
		If SC5->C5_STATUS == "2"
			// Não considera pedido encerrado pela função Eliminar Residuo.
			dbSelectArea("SC5")
			dbSkip()
			Loop
		EndIf

		If SC5->C5_STATUS == "3"
			// Não considera pedido faturado
			dbSelectArea("SC5")
			dbSkip()
			Loop
		EndIf
		
		If C5_STATUS $ "7|8"
                // Nao considerar Orçamentos
			dbSkip() 
			Loop
		Endif

		nValTot := 0
		aVenc	:= {}
		
		If SC5->C5_REVENC == "1"
			// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			// ³ Varre os itens do pedido                                                                                     ³
			// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SC6")
			dbSetOrder(1)
			SMSeek(xFilial("SC6")+ SC5->C5_NUM )
			
			dRefCabec := If( SC5->C5_EMISSAO < dDataBase(), dDataBase(), DataValida(SC5->C5_EMISSAO, "1"))
		
			While !SC6->( Eof() ) .And. SC6->C6_NUM==SC5->C5_NUM .And. SC6->C6_FILIAL == xFilial("SC6")
				
				nValTot := 0 	                    
	
				// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				// ³ Considera apenas os pedidos nao totalmente faturados³
				// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SC6->C6_QTDFAT < SC6->C6_QUANT 
						
					// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					// ³ Data de referencia                                                                                           ³
					// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dDataRef   := If( SC6->C6_ENTREG < dRefCabec, dRefCabec, DataValida(SC6->C6_ENTREG, "1"))
					
					// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					// ³ Verifica se ja possuia os campos de controle do valor bruto e base de duplicata                              ³
					// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Empty( SC6->C6_BASEDUP ) .And. Empty( SC6->C6_VALBRUT )
			
						// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						// ³ Verifica o item quanto a tes ( duplicata )                                                                   ³
						// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If SF4->( SMSeek(xFilial("SF4")+ SC6->C6_TES ) )  // Posiciona TES
							If SF4->F4_DUPLIC == "1"
								If SC6->C6_QTDFAT == 0
									nValTot := SC6->C6_BASEDUP
								Else
									// Calcula a proporção se tiver faturamento parcial.
									nValTot := SC6->C6_BASEDUP * (1 - (SC6->C6_QTDFAT / SC6->C6_QUANT))
								EndIf
							EndIf 							
						Else
							nValTot := 0 
						EndIf 								
		
					Else 	
						// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						// ³ Obtem diretamente o valor da duplicata                                                                       ³
						// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If SC6->C6_QTDFAT == 0
							nValTot := SC6->C6_BASEDUP
						Else
							// Calcula a proporção se tiver faturamento parcial.
							nValTot := SC6->C6_BASEDUP * (1 - (SC6->C6_QTDFAT / SC6->C6_QUANT))
						EndIf
					EndIf 					                
					
					If !Empty( nValTot )
					                   
						// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						// ³ Processa a condicao de pagamento                                                                             ³
						// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aVenc := Condicao(nValTot, SC5->C5_COND,,dDataRef)
			
						If !Empty( aVenc )
						
							// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							// ³ Varre as parcelas                                                                                            ³
							// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							For nLoop := 1 To Len(aVenc)        
							
								dDataParc := DataValida( aVenc[ nLoop, 1 ], "1" ) 
							
								If dDataParc <= dDataAte 
								
									// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									// ³ Cria os acumulados por data                                                                                  ³
									// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								
									If Empty( nScanDatas := AScan( aTotDatas, { |x| x[1] == dDataParc } ) )
										AAdd( aTotDatas, { dDataParc, aVenc[ nLoop, 2 ] } )
									Else 										
										aTotDatas[ nScanDatas, 2 ] += aVenc[ nLoop, 2 ]
									EndIf								
								
								EndIf 										
							
							Next nLoop  
							
						EndIf 					
						
					EndIf 					
			
				EndIf
	
				dbSelectArea("SC6")				
				dbSkip()
				
			Enddo
		Else
			// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			// ³ Pesquisar na tabela SAE os vencimentos e valores das parcelas informadas do pedido de venda                  ³
			// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SEA")
			dbSetOrder(1)
			SMSeek(xFilial("SEA")+ SC5->C5_NUM)
	
			While ( !Eof() .And. SEA->EA_FILIAL == xFilial("SEA") .And. SEA->EA_NUM == SC5->C5_NUM )
				AAdd( aTotDatas, { SEA->EA_VENCREA, SEA->EA_VALOR } )
				dbSkip()
			Enddo
		EndIf
	
		dbSelectArea("SC5")
		dbSkip()
		
	EndDo 		

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Descarrega os acumulados no fluxo                                                                            ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( aTotDatas ) 	
	
		For nLoop := 1 to Len( aTotDatas ) 
		
			dDataParc := aTotDatas[ nLoop, 1 ] 
			cStatus   := IIF(dDataParc < dDataBase(), "Vencido", "Previsto")
			nDias     := Abs(dDataParc - dDataBase())
			cAno      := Str(Year( dDataParc),4)
			cMes      := StrZero(Month(dDataParc),2)
			cQuinzena := If(Day(dDataParc)<=15,"1ª","2ª") 
							
			AAdd(aFluxo, {cAno, cMes, cQuinzena, dDataParc,STR0014, "PEDIDOS DE VENDAS (PREV.)", aTotDatas[ nLoop, 2 ], 2, cStatus, nDias}) 

		Next nLoop 	

	EndIf 	
 
EndIf

If cStatusMV == "1"
	cStatusMV := "TODOS"
ElseIf cStatusMV == "2"
	cStatusMV := "VENCIDO"
ElseIf cStatusMV == "3"
	cStatusMV := "PREVISTO"
ElseIf cStatusMV == "4"
	cStatusMV := "PROGRAMADO"
Else
	cStatusMV := "PREVISTO|PROGRAMADO"
EndIf

If cStatusMV != "TODOS"
	For nInd := 1 to Len(aFluxo)
		If Upper(aFluxo[nInd][9]) $ cStatusMV
			Aadd(aTitulos, aFluxo[nInd])
		EndIf
	Next
	aFluxo := aClone(aTitulos)
EndIf
// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Ordena por Data + Carteira, para apurar o saldo de cada dia.                                                 ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ASort( aFluxo,,, {|x,y| Dtos(x[4] - IIF(x[9] = "Vencido", x[10], 0)) + x[5] < Dtos(y[4] - IIF(y[9] = "Vencido", y[10], 0)) + y[5] } )

// O codigo abaixo evita que cause erro na planilha,
// caso a base esteja vazia e o array aFluxo nao seja
// preenchido

If Len(aFluxo) < 1
	AAdd(aFluxo, {Str(Year(dDataDe),4), StrZero(Month(dDataDe),2), If(Day(dDataDe)<=15,"1ª","2ª"), dDataDe, "", "", 0, 1, "", 0})
	Return aFluxo
EndIf

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Calcula o saldo de cada dia.                                                                                 ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dDataAtu  := aFluxo[1,4]     // Data.
xAnt      := dDataAtu
nSaldo    := 0
i         := 1
cQuinzena := If(Day(dDataAtu)<=15,"1ª","2ª")
cQuinzAnt := cQuinzena
cMes      := StrZero(Month(dDataAtu),2)
cMesAnt   := cMes
cAno      := Str(Year(dDataAtu),4)
cAnoAnt   := cAno
lSaldo    := .F.

Do While .T.	
        
	If i <= Len(aFluxo)
		dDataAtu  := aFluxo[i,4]	
		cQuinzena := If(Day(dDataAtu)<=15,"1ª","2ª")	
		cMes      := StrZero(Month(dDataAtu),2)			
		cAno      := Str(Year(dDataAtu),4)			
	EndIf
	
	//                  Ano,           Mes,            Quinzena,      Data,  Cat,  Descri,  Valor		
	While i <= Len(aFluxo).And.( cQuinzena<>cQuinzAnt .Or. cMesAnt<>cMes .Or. cAnoAnt<>cAno) 
		cAno      := Str(Year(xAnt),4)
		cMes      := StrZero(Month(xAnt),2)
		cQuinzena := If(Day(xAnt)<=15,"1ª","2ª")
		AAdd( aFluxoSld, { cAno, cMes, cQuinzena, xAnt, STR0012, STR0012, nSaldo,4, "Saldo", 0 } )  //"Saldo" //"Saldo"
		lSaldo := .T.
	EndDo      
        
	If i > Len(aFluxo)
		cAno      := Str(Year(xAnt),4)
		cMes      := StrZero(Month(xAnt),2)
		cQuinzena := If(Day(xAnt)<=15,"1ª","2ª")
		AAdd( aFluxoSld, { cAno, cMes, cQuinzena, xAnt, STR0012, STR0012, nSaldo,4, "Saldo", 0 } )  //"Saldo" //"Saldo"
	EndIf
	
	If lSaldo
		cQuinzAnt := If(Day(dDataAtu)<=15,"1ª","2ª")
		cMesAnt   := StrZero(Month(dDataAtu),2)
		cAnoAnt   := Str(Year(dDataAtu),4)
		lSaldo    := .F.		
	EndIf
	xAnt := dDataAtu
	
	If i > Len(aFluxo)
		Exit
	EndIf
	
	If aFluxo[i,5] $ STR0016 //"Bancos/Entradas"
		nSaldo += aFluxo[i,7]
	ElseIf aFluxo[i,5] == STR0015 //"Saidas"
		nSaldo -= aFluxo[i,7]
	EndIf			
	
	AAdd( aFluxoSld, aFluxo[i] )
	
	i++
	
EndDo                                          
If Empty(aFluxoSld)
	AAdd( aFluxoSld, { "0", "0", "0", dDataBase(), STR0012, STR0012, 0,0, "", 0 } )
EndIf

Return(aFluxoSld)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VendasReg ³ Autor ³ Luis Akira Tamura     ³ Data ³ 10/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna array de Vendas por Regiao.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VendasReg(cParam)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cParam: string, no formato "DD/MM/AAAA a DD/MM/AAAAM"      ³±±
±±³          ³         onde: "DD/MM/AAAA a DD/MM/AAAA" = Periodo.         ³±±
±±³          ³               "M" = Moeda.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function VendasReg(cParam)

Local aVendas := {}
// aVendas[n,1] = Ano (AAAA)
// aVendas[n,2] = Mes (MM)
// aVendas[n,3] = Estado
// aVendas[n,4] = Municipio
// aVendas[n,5] = Nome do Vendedor
// aVendas[n,6] = Valor

Local cEst, cMun, cVend, cAno, cMes
Local dDataDe, dDataAte
Local nMoedaOrig := 1, nMoedaDest, nTxMoeda := 0
Local nValBrut := 0

dDataDe    := CTOD(Left(cParam, 10))
dDataAte   := CTOD(Substr(cParam, 14, 10))
nMoedaDest := Val(Substr(cParam, 24, 1))

dDataDe  := If(Empty(dDataDe),  dDataBase(),    dDataDe)
dDataAte := If(Empty(dDataAte), dDataDe + 30, dDataAte)

dbSelectArea("SD2")
dbGoTop()
dbSetOrder(1)

dbSelectArea("SF4")
dbSetOrder(1)

dbSelectArea("SF2")
dbSetOrder(5)           // Dtos(F2_Emissao) + ...
SMSeek(xFilial("SF2")+Dtos(dDataDe), .T.)
Do While SF2->F2_Emissao <= dDataAte .And. !SF2->(Eof()) .And. SF2->F2_FILIAL == xFilial("SF2")
	                                                                 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se mostra cancelados       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If SF2->F2_STATUS !="1"
	    SF2->(DbSkip())
    	Loop
	EndIf   

	If SF2->F2_TIPO != "1" .And. SF2->F2_TIPO != "3" //Considera somente NF e Complemento
		SF2->(DbSkip())
		Loop                   
	EndIf                      
	If SF2->F2_BASEDUP <= 0// Somente as vendas com financeiro.
		SF2->(DbSkip())
		Loop               
	EndIf	
	// Busca Estado, Municipio e Nome do Vendedor.
	dbSelectArea("SA1")
	dbSetOrder(1)
	SMSeek(xFilial("SA1")+SF2->F2_Pessoa)
	cEst := If(Found(), SA1->A1_Est, "XX")
	cMun := If(Found(), SA1->A1_Mun, "XX")
	SMSeek(xFilial("SA1")+SF2->F2_Vend1)
	cVend := If(Found(), SA1->A1_Nome, "XX")
	
	cAno := Str(Year(SF2->F2_Emissao),4)
	cMes := StrZero(Month(SF2->F2_Emissao),2)
	
	If cPaisLoc <> "BRA"
		nMoedaOrig := Max(Val(SF2->F2_Moeda), 1)
		nTxMoeda   := SF2->F2_TxMoeda
	EndIf                                                                                           
	
	nValBrut := SF2->F2_BASEDUP//SF2->F2_VALMERC//SF2->F2_ValBrut		
		
	AAdd(aVendas, {cAno, cMes, cEst, cMun, cVend, xMoeda(nValBrut, nMoedaOrig, nMoedaDest, SF2->F2_Emissao, , nTxMoeda)})
			
SF2->(dbSkip())
	
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega o array com informações vazias para   ³
//³ não apresentar erros no excel. Rafael Almeida.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If Empty(aVendas)
	AAdd(aVendas, {"0", "0", "0", "0", "0", 0})
EndIf

Return(aVendas)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VendasGrp ³ Autor ³ Luis Akira Tamura     ³ Data ³ 10/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna array de Vendas por Grupo de Produtos.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VendasGrp(cParam)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cParam: string, no formato "DD/MM/AAAA a DD/MM/AAAAM"      ³±±
±±³          ³         onde: "DD/MM/AAAA a DD/MM/AAAA" = Periodo.         ³±±
±±³          ³               "M" = Moeda.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function VendasGrp(cParam)

Local aVendas := {}
// aVendas[n,1] = Ano (AAAA)
// aVendas[n,2] = Mes (MM)
// aVendas[n,3] = Grupo
// aVendas[n,4] = Nome do Produto
// aVendas[n,5] = Tipo ("Qtde", "Valor")
// aVendas[n,6] = Conteudo

Local cProd, cGrupo, cAno, cMes
Local dDataDe, dDataAte
Local nMoedaOrig := 1, nMoedaDest, nTxMoeda := 0

dDataDe    := CTOD(Left(cParam, 10))
dDataAte   := CTOD(Substr(cParam, 14, 10))
nMoedaDest := Val(Substr(cParam, 24, 1))

dDataDe  := If(Empty(dDataDe),  dDataBase(),    dDataDe)
dDataAte := If(Empty(dDataAte), dDataDe + 30, dDataAte)

dbSelectArea("SF2")
dbSetOrder(1)

dbSelectArea("SF4")
dbSetOrder(1)

dbSelectArea("SD2")
dbSetOrder(8)
SMSeek(xFilial("SD2")+DtoS(dDataDe),.T.)

Do While !SD2->(Eof())  .And. SD2->D2_FILIAL == xFilial("SD2") .And. SD2->D2_Emissao <= dDataAte
		     
	SF2->(SMSeek(xFilial("SF2")+SD2->D2_Doc + SD2->D2_Serie + SD2->D2_Pessoa + SD2->D2_Tipo))
	
	SF4->(SMSeek(XFilial("SF4")+SD2->D2_TES))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a TES Gera Duplicata    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	
	If SF4->F4_DUPLIC !="1"
		SD2->(DbSkip())
	   	Loop		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se mostra cancelados       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	If SF2->F2_STATUS !="1"
	    SD2->(DbSkip())
	   	Loop
	EndIf	
	
	If SD2->D2_TIPO != "1" .And. SD2->D2_TIPO != "3" //Considera somente NF e Complemento
		SD2->(DbSkip())
		Loop
	EndIf
	
	cAno := Str(Year(SD2->D2_Emissao),4)
	cMes := StrZero(Month(SD2->D2_Emissao),2)
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	SMSeek(xFilial("SB1")+SD2->D2_CodProd)
	cProd  := If(Found(), SB1->B1_Descri, SD2->D2_CodProd)
	cGrupo := If(!Empty(SB1->B1_CodGrp), SB1->B1_CodGrp, STR0001)  //"OUTROS"
	
	If cPaisLoc <> "BRA"
		dbSelectArea("SF2")
		dbSetOrder(1)
		SMSeek(xFilial("SF2")+SD2->D2_Doc + SD2->D2_Serie + SD2->D2_Pessoa + SD2->D2_Tipo)
		nMoedaOrig := Max(Val(SF2->F2_Moeda), 1)
		nTxMoeda   := SF2->F2_TxMoeda
	EndIf
	
	AAdd(aVendas, {cAno, cMes, cGrupo, cProd, STR0005, SD2->D2_Quant})  //"Qtde"
	AAdd(aVendas, {cAno, cMes, cGrupo, cProd, STR0004, xMoeda(SD2->D2_BASEDUP, nMoedaOrig, nMoedaDest, SD2->D2_Emissao, , nTxMoeda)})  //"Valor"
	
	SD2->(dbSkip())
	
EndDo    


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega o array com informações vazias para   ³
//³ não apresentar erros no excel. Rafael Almeida.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If Empty(aVendas)
	AAdd(aVendas, {"0", "0", "0", "0", STR0005, 0})  //"Qtde"
	AAdd(aVendas, {"0", "0", "0", "0", STR0004, 0})  //"Valor"
EndIf

Return(aVendas)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³EstMov    ³ Autor ³ Luis Akira Tamura     ³ Data ³ 15/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna array de Estoque e Movimentacao de Produtos.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ EstMov(cParam)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cParam: mes inicial e final, no formato "MM/AAAA a MM/AAAA"³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function EstMov(cParam)

Local aEstMovAux := {}
// aEstMovAux[n,1] = Grupo
// aEstMovAux[n,2] = Nome do Produto
// aEstMovAux[n,3] = Armazem
// aEstMovAux[n,4] = Ano (AAAA)
// aEstMovAux[n,5] = Mes (MM)
// aEstMovAux[n,6] = Tipo ("Est. Inicial","+Compras","+Prod.","+Transf.","-Vendas","-Requis.","-Transf.","Est. Final")
// aEstMovAux[n,7] = "+" ou "-"
// aEstMovAux[n,8] = Qtde.

Local aEstMov := {}
Local dDtIniMes, dDtFimMes
Local cArqSD1, cArqSD2, cChave, cFor, nIndex
Local cAno, cMes, cAnoAnt, cMesAnt
Local cProd, cGrupo, cArmazem, cTipo, nQtde
Local cProdAnt, cGrupoAnt, cArmazAnt
Local nSaldoIni, dDataSdIni
Local nEntCom, nEntPro, nEntTrf, nSaiVen, nSaiReq, nSaiTrf, nSaldoFin
Local i

dDtIniMes := CTOD("01/" + Left(cParam,7))
dDtFimMes := UDiaMes(Substr(cParam,11,7))

dbSelectArea("SD1")
cArqSD1 := CriaTrab(NIL,.F.)
cChave  := "D1_Filial + D1_CodProd + D1_Local + DtoS(D1_Emissao)"
cFor    := "DtoS(D1_Emissao) <= '" + DtoS(dDtFimMes) + "'"
IndRegua("SD1", cArqSD1, cChave, , cFor, , .F.)
dbSelectArea("SD1")
nIndex := RetIndex("SD1")
#IFNDEF TOP
	dbSetIndex(cArqSD1 + OrdBagExt())
#ENDIF
dbSetOrder(nIndex + 1)

dbSelectArea("SD2")
cArqSD2 := CriaTrab(NIL,.F.)
cChave  := "D2_Filial + D2_CodProd + D2_Local + DtoS(D2_Emissao)"
cFor    := "DtoS(D2_Emissao) <= '" + DtoS(dDtFimMes) + "'"
IndRegua("SD2", cArqSD2, cChave, , cFor, , .F.)
dbSelectArea("SD2")
nIndex := RetIndex("SD2")
#IFNDEF TOP
	dbSetIndex(cArqSD2 + OrdBagExt())
#ENDIF
dbSetOrder(nIndex + 1)

dbSelectArea("SB2")
dbGoTop()
Do While !SB2->(EOF())  .And. SB2->B2_FILIAL == xFilial("SB2")
	
	// Obtem o saldo imediatamente anterior ao primeiro dia do mes escolhido.
	// Este saldo pode nao ser exatamente do dia anterior ao mes escolhido. Neste caso, e' trazido ate' esta data,
	// considerando as entradas e saidas do periodo entre a data do saldo e o dia anterior ao mes escolhido.
	dbSelectArea("SB9")
	dbSetOrder(1)        // B9_CodProd + B9_Local + DtoS(B9_Data)
	SMSeek(xFilial("SB9")+SB2->B2_CodProd + SB2->B2_Local + DtoS(dDtIniMes), .T.)    // Posiciona no saldo inicial do produto
	dbSkip(-1)                                                         // e vai para o registro anterior.
	
	If SB9->B9_CodProd + SB9->B9_Local != SB2->B2_CodProd + SB2->B2_Local .Or. SB9->(BOF()) .Or. SB9->(EOF())
		// Nao encontrou o saldo anterior 'a data inicial.
		nSaldoIni  := 0
		dDataSdIni := CtoD("  /  /    ")
	Else
		nSaldoIni  := SB9->B9_QIni
		dDataSdIni := SB9->B9_Data
	EndIf
	

	// Obtem as compras referentes ao periodo entre a data do fechamento e o inicio do mes escolhido para trazer o
	// saldo ate o dia anterior ao primeiro dia do mes escolhido.
	dbSelectArea("SD1")
	SMSeek(xFilial("SD1")+SB2->B2_CodProd + SB2->B2_Local + DtoS(dDataSdIni+1), .T.)
	
	Do While SD1->D1_CodProd + SD1->D1_Local == SB2->B2_CodProd + SB2->B2_Local .And. SD1->D1_Emissao < dDtIniMes .And. !SD1->(EOF()) ;
				 .And. SD1->D1_FILIAL == xFilial("SB2")
		
		If !(SD1->D1_TIPO $ "1|2|4")   //Considerar apenas NF Normal Dev. ou Remito
			SD1->(DbSkip())
			Loop
		EndIf
		
		If cPaisLoc != "BRA"
			If !Empty(SD1->D1_REMITO)   //NF gerada a partir de remito
				SD1->(DbSkip())
				Loop
			EndIf
		EndIf
		
		If F4Estoque(SD1->D1_TES)
			nSaldoIni += SD1->D1_Quant
		EndIf
		
		dbSelectArea("SD1")
		dbSkip()
		
	EndDo
			
	// Obtem as compras do periodo escolhido, totalizadas por Produto/Armazem/Mes.
	dbSelectArea("SD1")
	//SET FILTER TO SD1->D1_CodProd + SD1->D1_Local == SB2->B2_CodProd + SB2->B2_Local
	
	dbGoTop()
	SMSeek(xFilial("SD1")+SB2->B2_CodProd + SB2->B2_Local + DtoS(dDtIniMes), .T.)
		
	cAnoAnt := Str(Year(SD1->D1_Emissao),4)
	cMesAnt := StrZero(Month(SD1->D1_Emissao),2)
	nEntCom := 0

	Do While .T.  .And. SD1->D1_FILIAL == xFilial("SD1") ;
	              .And. SD1->D1_CodProd + SD1->D1_Local == SB2->B2_CodProd + SB2->B2_Local
				
		cAno := Str(Year(SD1->D1_Emissao),4)
		cMes := StrZero(Month(SD1->D1_Emissao),2)

		If cAno + cMes == cAnoAnt + cMesAnt .Or. SD1->(EOF())
			
			If F4Estoque(SD1->D1_TES) .And. SD1->D1_TIPO $ "1|2|4"      //NF Normal ou Remito
			   If IIf(cPaisLoc != "BRA",Empty(SD1->D1_REMITO),.T.)   //Ignorar para os casos		
				  nEntCom += SD1->D1_Quant                            //de NF geradas a partir de remito
			   EndIf	  
			EndIf
			
			If nEntCom <> 0
				dbSelectArea("SB1")
				dbSetOrder(1)
				SMSeek(xFilial("SB1")+SB2->B2_CodProd)
				cGrupo := If(!Empty(SB1->B1_CodGrp), SB1->B1_CodGrp, STR0001)  //"OUTROS"
				cProd  := If(Found(), SB1->B1_Descri, SB2->B2_CodProd)
				
				AAdd(aEstMovAux, {cGrupo, cProd, SB2->B2_Local, cAnoAnt, cMesAnt, STR0017, "+", nEntCom}) //"+Compras"
		
			EndIf
			
			If SD1->(EOF())
				Exit
			Else
				cAnoAnt := Str(Year(SD1->D1_Emissao),4)
				cMesAnt := StrZero(Month(SD1->D1_Emissao),2)
				nEntCom := 0
			EndIf

			dbSelectArea("SD1")
			dbSkip()			
			
		Else
			cAnoAnt := cAno
			cMesAnt := cMes
			nEntCom := 0							
		EndIf
		
	EndDo
		
	dbSelectArea("SD1")
	//SET FILTER TO
	
	// Obtem as vendas referentes ao periodo entre a data do fechamento e o inicio do mes escolhido para trazer o
	// saldo ate o dia anterior ao primeiro dia do mes escolhido.
	dbSelectArea("SD2")
	SMSeek(xFilial("SD2")+SB2->B2_CodProd + SB2->B2_Local + DtoS(dDataSdIni+1), .T.)
	
	Do While SD2->D2_CodProd + SD2->D2_Local == SB2->B2_CodProd + SB2->B2_Local .And. SD2->D2_Emissao < dDtIniMes .And. !SD2->(EOF());
				 .And. SD2->D2_FILIAL == xFilial("SB2")
		
		If !(SD2->D2_TIPO $ "1|2|4")    //Considerar apenas NF Normal, Dev. ou Remito
			SD2->(DbSkip())
			Loop
		EndIf
		
		If cPaisLoc != "BRA"
			If !Empty(SD2->D2_REMITO) //NF gerada a partir de remito
				SD2->(DbSkip())
				Loop
			EndIf
		EndIf
		
		If F4Estoque(SD2->D2_TES)
			nSaldoIni -= SD2->D2_Quant
		EndIf
		
		dbSelectArea("SD2")
		dbSkip()
		
	EndDo
	
	// Obtem as vendas do periodo escolhido, totalizadas por Produto/Armazem/Mes.
	dbSelectArea("SD2")
	//SET FILTER TO SD2->D2_CodProd + SD2->D2_Local == SB2->B2_CodProd + SB2->B2_Local
	dbGoTop()
	SMSeek(xFilial("SD2")+SB2->B2_CodProd + SB2->B2_Local + DtoS(dDtIniMes), .T.)
	
	cAnoAnt := Str(Year(SD2->D2_Emissao),4)
	cMesAnt := StrZero(Month(SD2->D2_Emissao),2)
	nSaiVen := 0
	
	Do While .T.  .And. SD2->D2_FILIAL == xFilial("SD2") ;
				  .And.	SD2->D2_CodProd + SD2->D2_Local == SB2->B2_CodProd + SB2->B2_Local
								    			
		cAno := Str(Year(SD2->D2_Emissao),4)
		cMes := StrZero(Month(SD2->D2_Emissao),2)
				
		If cAno + cMes == cAnoAnt + cMesAnt .Or. SD2->(EOF())
			
			If F4Estoque(SD2->D2_TES) .And. SD2->D2_TIPO $ "1|2|4"      //NF Normal ou Remito
			   If IIf(cPaisLoc != "BRA",Empty(SD2->D2_REMITO),.T.)   //Ignorar para os casos
				  nSaiVen += SD2->D2_Quant                            //de NF geradas a partir de remito
			   EndIf	 
			EndIf		
				
			If nSaiVen <> 0
				dbSelectArea("SB1")
				dbSetOrder(1)
				SMSeek(xFilial("SB1")+SB2->B2_CodProd)
				cGrupo := If(!Empty(SB1->B1_CodGrp), SB1->B1_CodGrp, STR0001)  //"OUTROS"
				cProd  := If(Found(), SB1->B1_Descri, SB2->B2_CodProd)
				
				AAdd(aEstMovAux, {cGrupo, cProd, SB2->B2_Local, cAnoAnt, cMesAnt, STR0018, "-", nSaiVen}) //"-Vendas"

			EndIf
			
			If SD2->(EOF())
				Exit
			Else
				cAnoAnt := Str(Year(SD2->D2_Emissao),4)
				cMesAnt := StrZero(Month(SD2->D2_Emissao),2)
				nSaiVen := 0
			EndIf
			
			dbSelectArea("SD2")
			dbSkip()
			
		Else
			cAnoAnt := cAno
			cMesAnt := cMes
			nSaiVen := 0					
		EndIf
		
	EndDo
	
	dbSelectArea("SD2")
	//SET FILTER TO
	
	// Obtem as movimentacoes referentes ao periodo entre a data do fechamento e o inicio do mes escolhido para trazer o
	// saldo ate o dia anterior ao primeiro dia do mes escolhido.
	dbSelectArea("SD3")
	dbSetOrder(1)        // D3_CodProd + D3_Local + DtoS(D3_Emissao)
	SMSeek(xFilial("SD3")+SB2->B2_CodProd + SB2->B2_Local + DtoS(dDataSdIni+1), .T.)
	
	Do While SD3->D3_CodProd + SD3->D3_Local == SB2->B2_CodProd + SB2->B2_Local .And. SD3->D3_Emissao < dDtIniMes .And. !SD3->(EOF());
			 .And. SD3->D3_FILIAL == xFilial("SB2")
		
		If SD3->D3_Estorno <> "1"
			If SD3->D3_CODTM <= "500"
				nSaldoIni += SD3->D3_QUANT
			Else
				nSaldoIni -= SD3->D3_QUANT
			EndIf
		EndIf
		
		dbSelectArea("SD3")
		dbSkip()
		
	EndDo
	
	// Obtem as movimentacoes do periodo escolhido, totalizadas por Produto/Armazem/Mes.
	dbSelectArea("SD3")
	dbSetOrder(1)        // D3_CodProd + D3_Local + DtoS(D3_Emissao)
	SET FILTER TO SD3->D3_CodProd + SD3->D3_Local == SB2->B2_CodProd + SB2->B2_Local .And. SD3->D3_Emissao <= dDtFimMes
	dbGoTop()
	SMSeek(xFilial("SD3")+SB2->B2_CodProd + SB2->B2_Local + DtoS(dDtIniMes), .T.)
	
	cAnoAnt := Str(Year(SD3->D3_Emissao),4)
	cMesAnt := StrZero(Month(SD3->D3_Emissao),2)
	nEntPro := 0
	nEntTrf := 0
	nSaiReq := 0
	nSaiTrf := 0
	
	Do While .T.  .And. SD3->D3_FILIAL == xFilial("SD3")
		
		cAno := Str(Year(SD3->D3_Emissao),4)
		cMes := StrZero(Month(SD3->D3_Emissao),2)
		
		If cAno + cMes == cAnoAnt + cMesAnt .Or. SD3->(EOF())
		
			If SD3->D3_Estorno <> "1"
				
				If SD3->D3_CF $ "PR0/DE0/DE4/DE6"          // Entrada por Producao, Devolucao ou Transf.
					
					nEntPro += If(SD3->D3_CF == "PR0", SD3->D3_Quant, 0)
					nEntTrf += If(SD3->D3_CF $  "DE0/DE4/DE6", SD3->D3_Quant, 0)
					
				ElseIf SD3->D3_CF $ "RE1/RE0/RE4/RE6"          // Saida por Requisicao ou Transf.
					
					nSaiReq += If(SD3->D3_CF $ "RE0/RE1/RE6", SD3->D3_Quant, 0)
					nSaiTrf += If(SD3->D3_CF == "RE4", SD3->D3_Quant, 0)
					
				EndIf
				
			EndIf		
			
			dbSelectArea("SB1")
			dbSetOrder(1)
			SMSeek(xFilial("SB1")+SB2->B2_CodProd)
			cGrupo := If(!Empty(SB1->B1_CodGrp), SB1->B1_CodGrp, STR0001)  //"OUTROS"
			cProd  := If(Found(), SB1->B1_Descri, SB2->B2_CodProd)
			
			If nEntPro <> 0
				AAdd(aEstMovAux, {cGrupo, cProd, SB2->B2_Local, cAnoAnt, cMesAnt, STR0019  , "+", nEntPro}) //"+Prod."
			EndIf
			If nEntTrf <> 0
				AAdd(aEstMovAux, {cGrupo, cProd, SB2->B2_Local, cAnoAnt, cMesAnt, STR0020, "+", nEntTrf}) //"+Transf."
			EndIf
			If nSaiReq <> 0
				AAdd(aEstMovAux, {cGrupo, cProd, SB2->B2_Local, cAnoAnt, cMesAnt, STR0021, "-", nSaiReq}) //"-Requis."
			EndIf
			If nSaiTrf <> 0
				AAdd(aEstMovAux, {cGrupo, cProd, SB2->B2_Local, cAnoAnt, cMesAnt, STR0022, "-", nSaiTrf}) //"-Transf."
			EndIf
			
			If SD3->(EOF())
				Exit
			Else
				cAnoAnt := Str(Year(SD3->D3_Emissao),4)
				cMesAnt := StrZero(Month(SD3->D3_Emissao),2)
				nEntPro := 0
				nEntTrf := 0
				nSaiReq := 0
				nSaiTrf := 0
			EndIf
			dbSelectArea("SD3")
			dbSkip()			
		Else
			cAnoAnt := cAno
			cMesAnt := cMes
			nEntPro := 0
			nEntTrf := 0
			nSaiReq := 0
			nSaiTrf := 0								
		EndIf
		
	EndDo
	
	dbSelectArea("SD3")
	SET FILTER TO
	
	// Grava o Estoque Inicial, ja' trazido para o primeiro dia do periodo escolhido.
	dbSelectArea("SB1")
	dbSetOrder(1)
	SMSeek(xFilial("SB1")+SB2->B2_CodProd)
	cGrupo := If(!Empty(SB1->B1_CodGrp), SB1->B1_CodGrp, STR0001)  //"OUTROS"
	cProd  := If(Found(), SB1->B1_Descri, SB2->B2_CodProd)
	
	cAno := Str(Year(dDtIniMes),4)
	cMes := StrZero(Month(dDtIniMes),2)
	
	If Abs(nSaldoIni) <> 0
		AAdd(aEstMovAux, {cGrupo, cProd, SB2->B2_Local, cAno, cMes, STR0002, "+", nSaldoIni})  //"Est. Inicial"
	EndIf
	
	dbSelectArea("SB2")
	dbSkip()
	
EndDo

dbSelectArea("SD1")
RetIndex("SD1")
FErase(cArqSD1 + OrdBagExt())

dbSelectArea("SD2")
RetIndex("SD2")
FErase(cArqSD2 + OrdBagExt())

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Ordena por Grupo+Produto+Armazem+Ano+Mes para calcular o estoque final de cada mes.                          ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ASort( aEstMovAux,,, {|x,y| x[1] + x[2] + x[3] + x[4] + x[5] < y[1] + y[2] + y[3] + y[4] + y[5]} )

// O codigo abaixo evita que cause erro na planilha,
// caso a base esteja vazia e o array aEstMovAux nao seja
// preenchido

If Len(aEstMovAux) < 1
	aAdd(aEstMovAux, {"(em branco)", "", "", "", "", "", 0})
	//AAdd( aEstMov, {cGrupo, cProd, cArmazem, cAno, cMes, STR0002, nSaldoFin})  //"Est. Inicial"
	Return aEstMovAux
EndIf

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Calcula o estoque final de cada mes para cada Produto/Armazem.                                               ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
i         := 1
cGrupoAnt := aEstMovAux[i, 1]
cProdAnt  := aEstMovAux[i, 2]
cArmazAnt := aEstMovAux[i, 3]
cAnoAnt   := aEstMovAux[i, 4]
cMesAnt   := aEstMovAux[i, 5]
nSaldoFin := 0

Do While .T.
	
	cGrupo   := Iif(i <= Len(aEstMovAux), aEstMovAux[i, 1], "")
	cProd    := Iif(i <= Len(aEstMovAux), aEstMovAux[i, 2], "")
	cArmazem := Iif(i <= Len(aEstMovAux), aEstMovAux[i, 3], "")
	cAno     := Iif(i <= Len(aEstMovAux), aEstMovAux[i, 4], "")
	cMes     := Iif(i <= Len(aEstMovAux), aEstMovAux[i, 5], "")
	cTipo    := Iif(i <= Len(aEstMovAux), aEstMovAux[i, 6], "")
	nQtde    := Iif(i <= Len(aEstMovAux), aEstMovAux[i, 8], 0 )
	
	If i > Len(aEstMovAux) .Or. cGrupo+cProd+cArmazem+cAno+cMes != cGrupoAnt+cProdAnt+cArmazAnt+cAnoAnt+cMesAnt
		// Fim do array ou mudou o produto, local ou mes.
		// Grava o Estoque Final.
		AAdd( aEstMov, {cGrupoAnt, cProdAnt, cArmazAnt, cAnoAnt, cMesAnt, STR0003, nSaldoFin})  //"Est. Final"
		
		If i > Len(aEstMovAux)      // Fim do array.
			Exit
		Else
			
			If cGrupo + cProd + cArmazem == cGrupoAnt + cProdAnt + cArmazAnt
				// E' o mesmo produto e local, so' mudou o mes. Grava como estoque inicial do novo mes.
				AAdd( aEstMov, {cGrupo, cProd, cArmazem, cAno, cMes, STR0002, nSaldoFin})  //"Est. Inicial"
			Else
				// E' outro produto ou local. Inicializa o estoque.
				nSaldoFin := 0
			EndIf
			
			cGrupoAnt := aEstMovAux[i, 1]
			cProdAnt  := aEstMovAux[i, 2]
			cArmazAnt := aEstMovAux[i, 3]
			cAnoAnt   := aEstMovAux[i, 4]
			cMesAnt   := aEstMovAux[i, 5]
		EndIf
		
	EndIf
	
	AAdd(aEstMov, {cGrupo, cProd, cArmazem, cAno, cMes, cTipo, nQtde})
	
	If aEstMovAux[i, 7] == "+"
		nSaldoFin += nQtde
	Else
		nSaldoFin -= nQtde
	EndIf
	
	i++
	
EndDo

If Empty(aEstMov)
	AAdd(aEstMov, {"0", "0", "0", "0", "0", "0", 0})
EndIf

Return(aEstMov)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CompraGrp ³ Autor ³ Luis Akira Tamura     ³ Data ³ 17/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna array de Compras por Grupo, Produto, Qt., Valor,   ³±±
±±³          ³ Maior e Menor Pre‡o.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CompraGrp(cParam)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cParam: string, no formato "DD/MM/AAAA a DD/MM/AAAAM"      ³±±
±±³          ³         onde: "DD/MM/AAAA a DD/MM/AAAA" = Periodo.         ³±±
±±³          ³               "M" = Moeda.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CompraGrp(cParam)

Local aCompra := {}   
  
// aCompra[n,1] = Grupo
// aCompra[n,2] = Nome do Produto
// aCompra[n,3] = Ano (AAAA)
// aCompra[n,4] = Mes (MM)
// aCompra[n,5] = Tipo ("Valor", "Qtde", "Menor Preço", "Maior Preço", "Preço Médio")
// aCompra[n,6] = Conteudo

Local cArq, cChave, cFor, nIndex
Local dDataDe, dDataAte
Local nMoedaOrig := 1, nMoedaDest, nTxMoeda := 0
Local cProdAnt, cMesAnt
Local nPrcUni
Local cGrupo, cProd, nVr, nQt, nMaiorPreco, nMenorPreco         
Local nTotNota := 0                  
Local cProduto	:= ""
Local cMes		:= ""

//--------------------------------------------------------
//Variáveis utilizadas para calcular corretamente
//Menor Preço, Maior preço e Preço Médio
//Leno - 10/07/2012
//--------------------------------------------------------
Local cLastChav  	:= "" 
Local cChav		:= ""
Local nSomaVal	:= 0
Local nSomaQtd	:= 0
Local cLastGrupo	:= ""
Local cLastProd	:= ""
Local cLastMes	:= ""

dDataDe    := CTOD(Left(cParam, 10))
dDataAte   := CTOD(Substr(cParam, 14, 10))
nMoedaDest := Val(Substr(cParam, 24, 1))

dDataDe  := If(Empty(dDataDe),  dDataBase(),    dDataDe)
dDataAte := If(Empty(dDataAte), dDataDe + 30, dDataAte)

dbSelectArea("SF4")
dbSetOrder(1)

dbSelectArea("SD1")
cArq   := CriaTrab(NIL,.F.)
cChave := "D1_Filial + D1_CodProd + DtoS(D1_Emissao)"
cFor   := "DtoS(D1_Emissao) >= '" + DtoS(dDataDe) + "' .And. DtoS(D1_Emissao) <= '" + DtoS(dDataAte) + "' .And. D1_TIPO $ '1|3'"
IndRegua("SD1", cArq, cChave, , cFor, , .F.)
dbSelectArea("SD1")
nIndex := RetIndex("SD1")
#IFNDEF TOP
	dbSetIndex(cArq + OrdBagExt())
#ENDIF
dbSetOrder(nIndex + 1)
dbGoTop()

cProdAnt    := ""
cMesAnt     := ""
nVr         := 0
nQt         := 0
nMaiorPreco := 0
nMenorPreco := 0                             
                
While SD1->(!Eof())

	If SD1->D1_FILIAL <> xFilial("SD1")  
		SD1->(DbSkip())
		Loop
	EndIf   
	
	cProduto    := SD1->D1_CodProd
	cMes	    := Str(Year(SD1->D1_Emissao),4) + "/" + StrZero(Month(SD1->D1_Emissao),2)
	
	
 	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se mostra cancelados       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                    
	dbSelectArea("SF1")
	dbSetOrder(1)
	SMSeek(xFilial("SF1")+SD1->D1_Doc + SD1->D1_Serie + SD1->D1_Pessoa + SD1->D1_Tipo)

	If !Empty(SF1->F1_STATUS) .And. SF1->F1_TIPO =="1" .And. SF1->F1_STATUS == "2" // Normal
		SD1->(DbSkip())
		Loop
	EndIf   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a nota gerou financeiro.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                    
	SF4->(SMSeek(xFilial("SF4")+SD1->D1_TES))  
	If SF4->(!Eof()) .And. SF4->F4_DUPLIC == "2" 
		SD1->(DbSkip())
		Loop        
	EndIf
	
	
	If cPaisLoc <> "BRA"
		dbSelectArea("SF1")
		dbSetOrder(1)
		SMSeek(xFilial("SF1")+SD1->D1_Doc + SD1->D1_Serie + SD1->D1_Pessoa + SD1->D1_Tipo)
		nMoedaOrig := Max(Val(SF1->F1_Moeda), 1)
		nTxMoeda   := SF1->F1_TxMoeda
	EndIf

	nTotNota := SD1->D1_TOTAL-SD1->D1_VALDESC+SD1->D1_ICMSRET+SD1->D1_VALIPI+SD1->D1_FRETE+SD1->D1_DESPESA
	
	nVr += xMoeda(nTotNota, nMoedaOrig, nMoedaDest, SD1->D1_Emissao, , nTxMoeda)
	nQt += SD1->D1_Quant
	
	nPrcUni := xMoeda(SD1->D1_PrcUni, nMoedaOrig, nMoedaDest, SD1->D1_Emissao, , nTxMoeda)
	
			               
	cProdAnt	    := cProduto//Iif(Empty(cProdAnt),cProduto,cProdAnt)
	cMesAnt		:= cMes//Iif(Empty(cMesAnt),cMes,cMesAnt)
	dbSelectArea("SB1")
	dbSetOrder(1)
	SMSeek(xFilial("SB1")+cProdAnt)
	cGrupo := If(!Empty(SB1->B1_CodGrp), SB1->B1_CodGrp, STR0001)  //"OUTROS"
	cProd  := If(Found(), SB1->B1_Descri, cProdAnt)
	

	
	AAdd(aCompra, {cGrupo, cProd, Left(cMesAnt,4), Substr(cMesAnt,6,2), STR0004      , nVr        })  //"Valor"
	AAdd(aCompra, {cGrupo, cProd, Left(cMesAnt,4), Substr(cMesAnt,6,2), STR0005      , nQt        })  //"Qtde"

	//Atualiza a chave corrente
	cChav:=cGrupo+cProd+Left(cMesAnt,4)+Substr(cMesAnt,6,2)
	//Caso seja o primeiro item a ser processado, inicia a variável de chave
	If(Empty(cLastChav))
		cLastChav:=cChav
	EndIf
	//Atualiza Preço médio/menor e maior
	If(cChav==cLastChav)
		nSomaVal+=nVr
		nSomaQtd+=nQt
		nMaiorPreco:=Iif(nPrcUni > nMaiorPreco,nPrcUni,nMaiorPreco)
		nMenorPreco:=Iif(nMenorPreco == 0 .Or. nPrcUni < nMenorPreco,nPrcUni,nMenorPreco)
	EndIf


	//Zera as variáveis e adiciona itens no array se tiver mudado o item.
	If(cChav<>cLastChav)
		//------------------------------------------------------------------------
		//Cria no Array os items de Menor Preço, Maior Preço e Preço médio
		//------------------------------------------------------------------------
		AAdd(aCompra, {cLastGrupo, cLastProd, cLastAno,cLastMes, STR0006      , nMenorPreco})  //"Menor Preço"
		AAdd(aCompra, {cLastGrupo, cLastProd, cLastAno,cLastMes, STR0007      , nMaiorPreco})  //"Maior Preço"
		AAdd(aCompra, {cLastGrupo, cLastProd, cLastAno,cLastMes, STR0008, nSomaVal/nSomaQtd})  //"Preço Médio"
		//Zera as variáveis
		nMaiorPreco 	:= 0
		nMenorPreco 	:= 0
		nSomaVal		:= 0
		nSomaQtd		:= 0
		
		cLastChav:= cChav
		nMenorPreco := nPrcUni
		nMaiorPreco := nPrcUni
		nSomaVal:=nVr
		nSomaQtd:=nQt
		
	EndIf
	
	cProdAnt    := cProduto
	cMesAnt     := cMes
	nVr         := 0
	nQt         := 0
	cLastGrupo:=cGrupo
	cLastProd:= cProd
	cLastAno:=Left(cMesAnt,4)
	cLastMes:=Substr(cMesAnt,6,2)
	
		
	dbSelectArea("SD1")
	dbSkip()

	

	
EndDo  


If Empty(aCompra)
	AAdd(aCompra, {"0", "0", "0", "0", STR0004      , 0})  //"Valor"
	AAdd(aCompra, {"0", "0", "0", "0", STR0005      , 0})  //"Qtde"
	AAdd(aCompra, {"0", "0", "0", "0", STR0006      , 0})  //"Menor Preço"
	AAdd(aCompra, {"0", "0", "0", "0", STR0007      , 0})  //"Maior Preço"
	AAdd(aCompra, {"0", "0", "0", "0", STR0008      , 0})  //"Preço Médio"
Else
	//Caso exista algum item remanescente, adiciona ao array.
	AAdd(aCompra, {cLastGrupo, cLastProd, cLastAno,cLastMes, STR0006      , nMenorPreco})  //"Menor Preço"
	AAdd(aCompra, {cLastGrupo, cLastProd, cLastAno,cLastMes, STR0007      , nMaiorPreco})  //"Maior Preço"
	AAdd(aCompra, {cLastGrupo, cLastProd, cLastAno,cLastMes, STR0008, nSomaVal/nSomaQtd})  //"Preço Médio"
EndIf

dbSelectArea("SD1")
RetIndex("SD1")           
FErase(cArq + OrdBagExt())

Return(aCompra)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RecSalBco³ Autor ³ Wagner Xavier         ³ Data ³ 25/07/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Recupera o saldo banc rio em uma determinada data          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RecSalBco(ExpC1,ExpC2,ExpC3,ExpD1)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RecSalBco( cBanco, cAgencia, cConta, dData )
LOCAL cAlias := ALIAS()
dbSelectArea("SE8")
dbSetOrder(1)
SMSeek(xFilial("SE8")+cBanco+cAgencia+cConta+DtoS(dData),.T.)
If SE8->E8_DATA==dData.and.E8_BANCO+E8_AGENCIA+E8_CONTA==cBanco+cAgencia+cConta
	nSaldo := SE8->E8_VALOR
Else
	dbSkip(-1)
	If E8_BANCO+E8_AGENCIA+E8_CONTA == cBanco+cAgencia+cConta
		nSaldo := SE8->E8_VALOR
	Else
		nSaldo := 0
	Endif
Endif
dbSelectArea( cAlias )
Return nSaldo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SldReceber³ Autor ³ Eduardo Riera         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Saldo a Receber em uma determinada data.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SldReceber(dData,nMoeda,lDtAnterior)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dData   : Data do Movimento a Receber - Default dDataBase  ³±±
±±³          ³ nMoeda  : Moeda do Saldo Bancario - Defa 1                 ³±±
±±³          ³ lDtAnterior: Se .T. Ate a Data,.F. Somente Data - Defa .T. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SldReceber(dData,nMoeda,lDtAnterior)

Local aArea     := { Alias() , IndexOrd() , Recno() }
Local aAreaSE1  := { SE1->(IndexOrd()), SE1->(Recno()) }
Local bCondSE1
Local nSaldo    := 0
Local cFiltro   := ""

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Testa os parametros vindos do Excel                  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nMoeda      := If(Empty(nMoeda),1,nMoeda)
dData       := If(Empty(dData),dDataBase(),dData)
lDtAnterior := BoolWindow(lDtAnterior)
If ( ValType(nMoeda) == "C" )
	nMoeda      := Val(nMoeda)
EndIf
dData       := DataWindow(dData)

dbSelectArea("SE1")
dbSetOrder(4)
/*#IFDEF TOP
	cFiltro += "Dtos(E1_VENCREA)>='"+Dtos(dData)+"'.And."
	cFiltro += "Dtos(E1_VENCREA)<='"+Dtos(dData)+"'.And."
	cFiltro += "xFilial('SE1')"'"
	IndRegua("SE1",,Indexkey(),,cFiltro)
#ENDIF*/
bCondSE1  := {|| !Eof() .And. SE1->E1_VENCREA <= dData }
If ( lDtAnterior )
	//	SMSeek(xFilial(),.T.)  // VER
	DbGotop()
Else
	SMSeek(xFilial("SE1")+Dtos(dData))
EndIf
While ( Eval(bCondSe1)  .And. SE1->E1_FILIAL == xFilial("SE1"))
	nSaldo += xMoeda(SE1->E1_SALDO,Val(SE1->E1_MOEDA),1,dData )
	dbSelectArea("SE1")
	dbSkip()
EndDo

dbSelectArea("SE1")
RetIndex("SE1")
dbClearFilter()
dbSetOrder(aAreaSE1[1])
dbGoto(aAreaSE1[2])

dbSelectArea(aArea[1])
dbSetOrder(aArea[2])
dbGoto(aArea[3])

Return(nSaldo)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SldPagar  ³ Autor ³ Eduardo Riera         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Saldo a Pagar  em uma determinada data.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SldPagar(dData,nMoeda,lDtAnterior)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dData   : Data do Movimento a Receber - Default dDataBase  ³±±
±±³          ³ nMoeda  : Moeda do Saldo Bancario - Defa 1                 ³±±
±±³          ³ lDtAnterior: Se .T. Ate a Data,.F. Somente Data - Defa .T. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function SldPagar(dData,nMoeda,lDtAnterior)

Local aArea     := { Alias() , IndexOrd() , Recno() }
Local aAreaSE2  := { SE2->(IndexOrd()), SE2->(Recno()) }
Local bCondSE2
Local nSaldo    := 0
Local cFiltro   := ""

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Testa os parametros vindos do Excel                  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nMoeda      := If(Empty(nMoeda),1,nMoeda)
dData       := If(Empty(dData),dDataBase(),dData)
lDtAnterior := BoolWindow(lDtAnterior)
If ( ValType(nMoeda) == "C" )
	nMoeda      := Val(nMoeda)
EndIf
dData       := DataWindow(dData)

dbSelectArea("SE2")
dbSetOrder(5)
/*#IFDEF TOP
	cFiltro += "Dtos(E2_VENCREA)>='"+Dtos(dData)+"'.And."
	cFiltro += "Dtos(E2_VENCREA)<='"+Dtos(dData)+"'"
	cFiltro += "xFilial('SE2')"'"
	IndRegua("SE2",,Indexkey(),,cFiltro)
#ENDIF*/
bCondSE2  := {|| !Eof() .And. SE2->E2_VENCREA <= dData }
If ( lDtAnterior )
	//	SMSeek(xFilial(),.T.)
	DbGoTop()
Else
	SMSeek(xFilial("SE2")+Dtos(dData))
EndIf
While ( Eval(bCondSe2)  .And. SE2->E2_FILIAL == xFilial("SE2"))
	nSaldo += xMoeda(SE2->E2_SALDO,Val(SE2->E2_MOEDA),1,dData)
	dbSelectArea("SE2")
	dbSkip()
EndDo
dbSelectArea("SE2")
RetIndex("SE2")
dbClearFilter()
dbSetOrder(aAreaSE2[1])
dbGoto(aAreaSE2[2])
dbSelectArea(aArea[1])
dbSetOrder(aArea[2])
dbGoto(aArea[3])
Return(nSaldo)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SldCliente³ Autor ³ Eduardo Riera         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Saldo a Receber do Cliente em uma determinada Dt.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SldCliente(cCliLoja,dData,nMoeda)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCliLoja: Cliente + Loja                                   ³±±
±±³          ³ dData   : Data do Movimento a Receber - Default dDataBase  ³±±
±±³          ³ nMoeda  : Moeda do Saldo Bancario - Defa 1                 ³±±
±±³          ³ lDtAnterior: Se .T. Ate a Data,.F. Somente Data - Defa .T. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function SldCliente(cCliente,dData,nMoeda,lDtAnterior)

Local aArea     := { Alias() , IndexOrd() , Recno() }
Local aAreaSE1  := { SE1->(IndexOrd()), SE1->(Recno()) }
Local bCondSE1
Local bFiltro
Local nSaldo    := 0
Local nTamCli   := len(Criavar("SA1","A1_PESSOA"))

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Testa os parametros vindos do Excel                  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nMoeda      := If(Empty(nMoeda),1,nMoeda)
dData       := If(Empty(dData),dDataBase(),dData)
lDtAnterior := BoolWindow(lDtAnterior)
If ( ValType(nMoeda) == "C" )
	nMoeda      := Val(nMoeda)
EndIf
dData       := DataWindow(dData)

dbSelectArea("SE1")
dbSetOrder(2)
SMSeek(xFilial("SE1")+cCliente)

bCondSE1  := {|| !Eof() .And. Alltrim(cCliente) == Alltrim(SE1->E1_PESSOA) }
If ( lDtAnterior )
	bFiltro   := {|| SE1->E1_VENCREA <= dData }
Else
	bFiltro   := {|| SE1->E1_VENCREA == dData }
EndIf

While ( Eval(bCondSe1)  .And. SE1->E1_FILIAL == xFilial("SE1"))
	If ( Eval(bFiltro) )
		nSaldo += xMoeda(SE1->E1_SALDO,Val(SE1->E1_MOEDA),1,dData)
	EndIf
	dbSelectArea("SE1")
	dbSkip()
EndDo
dbSelectArea("SE1")
dbSetOrder(aAreaSE1[1])
dbGoto(aAreaSE1[2])
dbSelectArea(aArea[1])
dbSetOrder(aArea[2])
dbGoto(aArea[3])
Return(nSaldo)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SldFornece³ Autor ³ Eduardo Riera         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Saldo a Pagar do Fornecedor em uma data          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SldFornece(dData,nMoeda,lDtAnterior)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cForLoja: Fornecedor + Loja                                ³±±
±±³          ³ dData   : Data do Movimento a Receber - Default dDataBase  ³±±
±±³          ³ nMoeda  : Moeda do Saldo Bancario - Defa 1                 ³±±
±±³          ³ lDtAnterior: Se .T. Ate a Data,.F. Somente Data - Defa .T. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function SldFornece(cFornece,dData,nMoeda,lDtAnterior)

Local aArea     := { Alias() , IndexOrd() , Recno() }
Local aAreaSE2  := { SE2->(IndexOrd()), SE2->(Recno()) }
Local bCondSE2
Local bFiltro
Local nSaldo    := 0
Local nTamFor   := len(Criavar("SA1","A1_PESSOA"))


// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Testa os parametros vindos do Excel                  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nMoeda      := If(Empty(nMoeda),1,nMoeda)
dData       := If(Empty(dData),dDataBase(),dData)
dData       := DataWindow(dData)
lDtAnterior := BoolWindow(lDtAnterior)
If ( ValType(nMoeda) == "C" )
	nMoeda      := Val(nMoeda)
EndIf

dbSelectArea("SE2")
dbSetOrder(2)
SMSeek(xFilial("SE2")+cFornece)

bCondSE2  := {|| !Eof() .And. cFornece == SE2->E2_PESSOA }
If ( lDtAnterior )
	bFiltro   := {|| SE2->E2_VENCREA <= dData }
Else
	bFiltro   := {|| SE2->E2_VENCREA == dData }
EndIf


While ( Eval(bCondSE2)  .And. SE2->E2_FILIAL == xFilial("SE2"))
	If ( Eval(bFiltro) )
		nSaldo += xMoeda(SE2->E2_SALDO,Val(SE2->E2_MOEDA),1,dData)
	EndIf
	dbSelectArea("SE2")
	dbSkip()
EndDo
dbSelectArea("SE2")
dbSetOrder(aAreaSE2[1])
dbGoto(aAreaSE2[2])
dbSelectArea(aArea[1])
dbSetOrder(aArea[2])
dbGoto(aArea[3])
Return(nSaldo)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³FinNatPrv ³ Autor ³ Eduardo Riera 		  ³ Data ³ 13/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Valor Previsto de cada Natureza 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FinNatPrv(cNatureza,dDataIni,dDataFim,nMoeda,nTipoData     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNatureza : Natureza a ser Pesquisada					  ³±±
±±³			 ³ dDataIni  : Data Inicial para calculo					  ³±±
±±³			 ³ dDataFim  : Data Final de calculo						  ³±±
±±³			 ³ nMoeda	 : Moeda de Saida 								  ³±±
±±³			 ³ nTipoData : Data utilizada, 1=Emissao, 2=Vencto Real       ³±±
±±³			 ³             Default = 1     								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGAFIN																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function FinNatPrv(cNatureza,dDataIni,dDataFim,nMoeda,nTipoData)

Local aArea 	:= { Alias() , IndexOrd() , Recno() }
Local aAreaSE1 := { SE1->(IndexOrd()) , SE1->(Recno()) }
Local aAreaSE2 := { SE2->(IndexOrd()) , SE2->(Recno()) }
Local nRetorno := 0
Local cCampoData

DEFAULT nTipoData := 1

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Testa os parametros vindos do Excel						 ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNatureza := AllTrim(cNatureza)
cNatureza := StrTran(cNatureza,".","")
cNatureza := PadR(cNatureza,FieldDic("E1_CODCAT",SD_FSIZE,"SE1"))
dDataIni  := DataWindow(dDataIni)
dDataFim  := DataWindow(dDataFim)
dDataIni  := If(Empty(dDataIni),FirstDay(dDataBase()),dDataIni)
dDataFim  := If(Empty(dDataFim),LastDay(dDataBase()),dDataFim)
If ( ValType(nMoeda) == "C" )
	nMoeda		:= Val(nMoeda)
EndIf

cCampoData := If(nTipoData == 1, "E1_EMISSAO", "E1_VENCREA")

dbSelectArea("SE1")
dbSetOrder(If(nTipoData==1,5,4))
SMSeek(xFilial("SE1")+Dtos(dDataIni),.T.)
While ( !Eof() .And.  SE1->&(cCampoData) <= dDataFim .And. SE1->E1_FILIAL == xFilial("SE1"))
	If SE1->E1_CODCAT == cNatureza
		nRetorno += xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),nMoeda)
	EndIf
	dbSelectArea("SE1")
	dbSkip()
EndDo
dbSelectArea("SE2")
cCampoData := If(nTipoData == 1, "E2_EMISSAO", "E2_VENCREA")
dbSetOrder(If(nTipoData==1,6,5))
SMSeek(xFilial("SE2")+Dtos(dDataIni)+If(nTipoData==1,cNatureza,""),.T.)
While !Eof() .And. SE2->&(cCampoData)	 <= dDataFim  .And. SE2->E2_FILIAL == xFilial("SE2")
	
	If SE2->E2_CODCAT == cNatureza
		nRetorno += xMoeda(SE2->E2_VALOR,val(SE2->E2_MOEDA),nMoeda)
	EndIf
	dbSelectArea("SE2")
	dbSkip()
EndDo
dbSelectArea("SE1")
RetIndex("SE1")
dbClearFilter()
dbSetOrder(aAreaSE1[1])
dbGoto(aAreaSE1[2])
dbSelectArea("SE2")
RetIndex("SE2")
dbClearFilter()
dbSetOrder(aAreaSE2[1])
dbGoto(aAreaSE2[2])
dbSelectArea(aArea[1])
dbSetOrder(aArea[2])
dbGoto(aArea[3])
Return(nRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FinNatRea ³ Autor ³ Eduardo Riera         ³ Data ³ 13/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Valor da Realizado da Natureza                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FinNatRea(cNatureza,dDataIni,dDataFim,nMoeda)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNatureza : Natureza a ser Pesquisada                      ³±±
±±³          ³ dDataIni  : Data Inicial para calculo                      ³±±
±±³          ³ dDataFim  : Data Final de calculo                          ³±±
±±³          ³ nMoeda    : Moeda de Saida                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FinNatRea(cNatureza,dDataIni,dDataFim,nMoeda)

Local aArea    := { Alias() , IndexOrd() , Recno() }
Local aAreaSE5 := { SE5->(IndexOrd()) , SE5->(Recno()) }
Local nRetorno := 0

PRIVATE dDtFim
PRIVATE dDtIni
// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Testa os parametros vindos do Excel                  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNatureza := AllTrim(cNatureza)
cNatureza := StrTran(cNatureza,".","")
cNatureza := PadR(cNatureza,FieldDic("E1_CODCAT",SD_FSIZE,"SE1"))
dDtIni  	 := DataWindow(dDataIni)
dDtFim    := DataWindow(dDataFim)
dDataIni  := If(Empty(dDataIni),dDataBase(),dDataIni)
dDataFim  := If(Empty(dDataFim),dDataBase(),dDataFim)
If ( ValType(nMoeda) == "C" )
	nMoeda      := Val(nMoeda)
EndIf

dbselectArea("SE5")
dbSetOrder(1)
cCond := "E5_DATA <= dDtFim .And. E5_FLUXO <> '2'"
SMSeek(xFilial("SE5")+Dtos(dDtIni),.T.)

While !Eof() .And. &cCond  .And. SE5->E5_FILIAL == xFilial("SE5")
	
	If SE5->E5_CODCAT != cNatureza
		dbSkip()
		Loop
	Endif
	
	If 	SE5->E5_SITUACA != "C"
		If ( SE5->E5_RECPAG == "R" )
			nRetorno += SE5->E5_VALPAG
		Else
			nRetorno -= SE5->E5_VALPAG
		EndIf
	EndIf
	dbSelectArea("SE5")
	dbSkip()
EndDo

dbSelectArea("SE5")
RetIndex("SE5")
dbClearFilter()
dbSetOrder(aAreaSE5[1])
dbGoto(aAreaSE5[2])
dbSelectArea(aArea[1])
dbSetOrder(aArea[2])
dbGoto(aArea[3])
Return(xMoeda(nRetorno,1,nMoeda))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FinNatOrc ³ Autor ³ Eduardo Riera         ³ Data ³ 13/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Valor Or‡ado da Natureza                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FinNatOrc(cNatureza,dDataIni,dDataFim)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNatureza : Natureza a ser Pesquisada                      ³±±
±±³          ³ cMes      : Mes para calculo                               ³±±
±±³          ³ nMoeda    : Moeda de Saida                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function FinNatOrc(cNatureza,cMes,nMoeda)

Local aArea    := { Alias() , IndexOrd() , Recno() }
Local aAreaSE9 := { SE9->(IndexOrd()) , SE9->(Recno()) }
Local nRetorno := 0

cNatureza := AllTrim(cNatureza)
cNatureza := StrTran(cNatureza,".","")
cNatureza := PadR(cNatureza,FieldDic("E1_CODCAT",SD_FSIZE,"SE1"))
If ( ValType(cMes) == "N" )
	cMes := StrZero(cMes,2)
EndIf
cMes := Upper(cMes)
Do Case
	Case cMes $ "01#JAN#JANEIRO"
		cMes := "JAN1"
	Case cMes $ "02#FEV#FEVEREIRO"
		cMes := "FEV1"
	Case cMes $ "03#MAR#MARCO"
		cMes := "MAR1"
	Case cMes $ "04#ABR#ABRIL"
		cMes := "ABR1"
	Case cMes $ "05#MAI#MAIO"
		cMes := "MAI1"
	Case cMes $ "06#JUN#JUNHO"
		cMes := "JUN1"
	Case cMes $ "07#JUL#JULHO"
		cMes := "JUL1"
	Case cMes $ "08#AGO#AGOSTO"
		cMes := "AGO1"
	Case cMes $ "09#SET#SETEMBRO"
		cMes := "SET1"
	Case cMes $ "10#OUT#OUTUBRO"
		cMes := "OUT1"
	Case cMes $ "11#NOV#NOVEMBRO"
		cMes := "NOV1"
	Case cMes $ "12#DEZ#DEZEMBRO"
		cMes := "DEZ1"
EndCase
If ( ValType(nMoeda) == "C" )
	nMoeda := Val(nMoeda)
EndIf
dbSelectArea("SE9")
dbSetOrder(1)
SMSeek(xFilial("SE9")+cNatureza)
While ( !Eof() .And. SE9->E9_CODCAT >= cNatureza .And.;
	SE9->E9_CODCAT <= cNatureza .And. ;
    SE9->E9_FILIAL == xFilial("SE9") )
	nRetorno += xMoeda(SE9->E9_VALOR,1,nMoeda)
	dbSkip()
EndDo
dbSelectArea(aAreaSE9[1])
dbGoto(aAreaSE9[2])
dbSelectArea(aArea[1])
dbSetOrder(aArea[2])
dbGoto(aArea[3])
Return(nRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FinNatDesc³ Autor ³ Eduardo Riera         ³ Data ³ 13/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao da Natureza                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FinNatDesc(cNatureza)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNatureza : Natureza a ser Pesquisada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FinNatDesc(cNatureza)
cNatureza := AllTrim(cNatureza)
cNatureza := StrTran(cNatureza,".","")
cNatureza := PadR(cNatureza,FieldDic("E1_CODCAT",SD_FSIZE,"SE1"))
dbSelectArea("SED")
dbSetOrder(1)
SMSeek(xFilial("SED")+cNatureza)
Return(SED->ED_DESCRI)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DataWindow³ Autor ³ Eduardo Riera         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte a data em formato Windows para Clipper            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DataWindow(Data)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Data    : Pode ser uma data Clipper ou um valor numerico   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function DataWindow(_Data)

Local dRetorno := Ctod("01/01/1980")

If ( ValType(_Data)=="N" )
	_Data := _Data - 29221 // Corresponde a 01/01/80
	dRetorno := dRetorno + _Data
Else
	If ( ValType(_Data)=="C" )
		dRetorno := Ctod(_Data)
	Else
		dRetorno := _Data
	EndIf
EndIf
Return(dRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³BoolWindow³ Autor ³ Eduardo Riera         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte um valor logico do Window p/ um valor do Clipper  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ BoolWindow(Logic)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Logic   : Numerico ou Logico Clipper                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function BoolWindow(Logic)

Local lRetorno

If ( ValType(Logic)=="N" )
	If ( Logic <= 0 )
		lRetorno := .F.
	Else
		lRetorno := .T.
	EndIf
Else
	If ( ValType(Logic)=="L" )
		lRetorno := Logic
	Else
		If ( ValType(Logic)=="C" )
			If ( LOGIC $ "VERDADEIRO#TRUE#.T.#0#SIM" )
				lRetorno := .T.
			Else
				lRetorno := .F.
			EndIf
		Else
			lRetorno := .T.
		EndIf
	EndIf
EndIf
Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UDiaMes   ³ Autor ³ Luis Akira Tamura     ³ Data ³ 15/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o ultimo dia de um determinado mes.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UDiaMes(xParam)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ xParam: mes, no formato "MM/AAAA" ou                       ³±±
±±³          ³         data, no formato DD/MM/AAAA.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function UDiaMes(xParam)
Local cDia, cMes

If ValType(xParam) == "C"
	cMes := xParam
ElseIf ValType(xParam) == "D"
	If Len(DtoC(xParam)) == 8                // Data no formato: DD/MM/AA.
		cMes := Right( DtoC(xParam), 5 )
	Else
		cMes := Right( DtoC(xParam), 7 )      // Data no formato: DD/MM/AAAA.
	EndIf
EndIf

If      Left(cMes, 2) $ "01/03/05/07/08/10/12"
	cDia := "31"
ElseIf Left(cMes, 2) $ "04/06/09/11"
	cDia := "30"
ElseIf Left(cMes, 2) == "02"
	If Val(Right(cMes, 4))/4 == Int(Val(Right(cMes, 4))/4)      // Ano bissexto.
		cDia := "29"
	Else
		cDia := "28"
	EndIf
EndIf

Return(CtoD(cDia + "/" + cMes))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³F4Estoque ³ Autor ³ Luis Akira Tamura     ³ Data ³ 15/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Informa se o TES atualiza ou nao o estoque.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ F4Estoque(cTES)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTES: TES a ser avaliado.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F4Estoque(cTES)

DbSelectArea("SF4")
DbSetOrder(1)
SMSeek(xFilial("SF4")+cTES)
If SF4->F4_Estoque == "1"
	Return(.T.)
EndIf
Return(.F.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³X6Moeda   ³ Autor ³ Luis Akira Tamura     ³ Data ³ 04/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna array com a descricao das moedas.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ X6Moeda()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function X6Moeda()
Local aMoedas := {}, i

For i:=1 To 5
	
	dbSelectArea("SX6")
	SMSeek(xFilial("SX6")+ "MV_MOEDA" + Str(i, 1))
	
	If Found()
		#IFDEF SPANISH
			AAdd(aMoedas, Trim(SX6->X6_ContSPA))
		#ELSE
			#IFDEF ENGLISH
				AAdd(aMoedas, Trim(SX6->X6_ContENG))
			#ELSE
				AAdd(aMoedas, Trim(SX6->X6_Conteud))
			#ENDIF
		#ENDIF
	EndIf
	
Next

Return(aMoedas)   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Idioma    ³ Autor ³ Luis Akira Tamura     ³ Data ³ 25/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna array com o idioma utilizado.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Idioma()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Idioma()
Local aIdioma := {}

AAdd(aIdioma, __Language)


Return(aIdioma)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SmExcQry  ³ Autor ³ Edson Maricate        ³ Data ³ 23/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna array com os Recno da selecao.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SmExcQry                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SmExcQry(cAlias,nOrdem,cSeek,cCondic,cFilter,nMinRet)
Local aRet			:= {}
Local aArea			:= GetArea()
Local aAreaAlias	:= (cAlias)->(GetArea())
Local nx
DEFAULT nMinRet		:= 100
DEFAULT cSeek		:= ""
DEFAULT cCondic		:= ".T."
DEFAULT cFilter		:= ".T."
//Preparar para TOP
If cAlias <> Nil .And. !Empty(cAlias) 
	dbSelectArea(cAlias)
	dbSetOrder(nOrdem)
	If !Empty(xFilial(cAlias)+cSeek)
		SMSeek(xFilial(cAlias)+cSeek)
	Else
		dbGotop()
	EndIf       
	While !Eof() .And. &cCondic .And. &(cAlias+"->"+right(cAlias,2)+"_FILIAL") == xFilial(cAlias)
	    If &(cFilter)
			aAdd(aRet,{cAlias,(cAlias)->(RecNo())})
		EndIf
		dbSkip()
	End
EndIf
	
If Empty(aRet)
	aRet := ARRay(nMinRet,2)
EndIf

If Len(aRet) <= nMinRet
	For nx :=  Len(aRet) to nMinRet
		aAdd(aRet,{"",""})
	Next 
EndIf

RestArea(aAreaAlias)
RestArea(aArea)
Return aRet


Function SmExcSeek(cAlias,nOrdem,cSeek,cCpo)

If cAlias <> Nil.And. !Empty(cAlias) .And. nOrdem<> Nil .And. !Empty(nOrdem) .And. cSeek <> Nil .And. !Empty(cSeek)
	dbSelectArea(cAlias)
	dbSetOrder(nOrdem)
	MsSeek(xFilial(cAlias)+cSeek)
    If (cAlias)->(FieldPos(cCpo)) > 0
		Return (cAlias)->(&(cCpo))
	Else
		Return ""
	EndIf
Else
	Return ""
EndIf

Return ""

Function SmExcGet(cAlias,nRecNo,cCpo)

If cAlias <> Nil.And. !Empty(cAlias) .And. nRecno<> Nil .And. !Empty(nRecNo)
	dbSelectArea(cAlias)
	dbGoto(nRecNo)
    If (cAlias)->(FieldPos(cCpo)) > 0
		Return (cAlias)->(&(cCpo))
	Else
		Return ""
	EndIf
Else
	Return ""
EndIf
