#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCPA006   ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gravacao do historico das Licitacoes                         º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCPA006(aGrvCO7, aGrvCO1, cFornec)
Local cSeqCO7 := ""
Local nY := 0     
Local cAcao := ""
Local dDtAber:= CtoD("")
Local cHrAber:= ""    
Local cEtapa := ""
Local cDescEtapa := ""
Local lPrjCni := FindFunction("ValidaCNI") .And. ValidaCNI()
Private cMotAtu := ""
Private cDesAtu := ""
Private cPasAtu := ""
Default cFornec := ""
Default aGrvCO1 := {}

//Grava Edital
dbSelectArea("CO1")
RecLock("CO1",.F.)

dDtAber:= CO1->CO1_DTABER
cHrAber:= CO1->CO1_HRABER
cEtapaAnt := CO1->CO1_ETAPA

For nY:=1 To Len(aGrvCO1)
	If Alltrim(Upper(aGrvCO1[nY,1])) == "CO1_DESETA" //Campo Virtual
		cDescEtapa := aGrvCO1[nY,2]
	ElseIf Alltrim(Upper(aGrvCO1[nY,1])) == "CO1_ETAPA" //Campo Virtual
		cEtapa := aGrvCO1[nY,2]
		FieldPut(FieldPos(aGrvCO1[nY,1]),aGrvCO1[nY,2])
	ElseIf FieldPos(aGrvCO1[nY,1]) > 0
		FieldPut(FieldPos(aGrvCO1[nY,1]),aGrvCO1[nY,2])
	Endif
Next nY		

MsUnlock()

//Grava Historico
cSeqCO7 := GCPA06SEQ(aGrvCO7) // Busca o numero sequencial

DbSelectArea("CO7")
RecLock("CO7", .T.)

For nY:=1 To Len(aGrvCO7)	   

	if lPrjCni

		If Alltrim(Upper(aGrvCO7[nY,1])) == "CO7_ACAO"
			cAcao := aGrvCO7[nY,2]
		Else	
			If FieldPos(aGrvCO7[nY,1]) > 0
				FieldPut(FieldPos(aGrvCO7[nY,1]),aGrvCO7[nY,2])
			Endif
		Endif	
	Else        
		If FieldPos(aGrvCO7[nY,1]) > 0
			FieldPut(FieldPos(aGrvCO7[nY,1]),aGrvCO7[nY,2])
		Endif
	EndIf
	
Next nY		

If Empty(cDescEtapa)
	SX5->(MsSeek(xFilial("SX5") + "LE"+ cEtapa ))
	cDescEtapa := Alltrim( SX5->(X5Descri()) )
EndIf 

CO7->CO7_FILIAL := xFilial("CO7")
CO7->CO7_SEQ    := cSeqCO7
CO7->CO7_MOVANT := cMotAtu
CO7->CO7_DESANT := cDesAtu
CO7->CO7_PASANT := cPasAtu
              
if lPrjCni
	if !Empty(cFornec)
		CO7->CO7_DESATU := "Redefinição de Contrato:" + cFornec 
	Else
		CO7->CO7_DESATU := cDescEtapa
	EndIf
else
	If	!Empty(aGrvCO1)
		CO7->CO7_DESATU := cDescEtapa
	EndIf
EndIf

CO7->CO7_DTABER := dDtAber
CO7->CO7_HRABER := cHrAber 

MsUnlock()   

if lPrjCni
	If ! Empty(cAcao)
		MSMM(,80,,cAcao,1,,,"CO7","CO7_CODAC")
	Endif
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCPA06SEQ   ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca o sequencial do CO7, Motivo e Descrcao Anterior        º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCPA06SEQ(aGrvCO7)

Local cQuery := ""
Local cSeqCO7 := "000001"
Local nCodEdt := Ascan(aGrvCO7,{|x| x[1] == "CO7_CODEDT"})
Local nCodPro := Ascan(aGrvCO7,{|x| x[1] == "CO7_NUMPRO"})

DbSelectArea("CO7")
DbSetOrder(1)

cQuery := "SELECT CO7.CO7_SEQ SEQ, "
cQuery += " CO7.CO7_CODEDT CODEDT, "
cQuery += " CO7.CO7_NUMPRO NUMPRO, "
cQuery += " CO7.CO7_MOVATU MOVATU, "
cQuery += " CO7.CO7_DESATU DESATU, "
cQuery += " CO7.CO7_PASATU PASATU  "
cQuery += "FROM "+RetSqlName("CO7")+" CO7 "
cQuery += "WHERE CO7.CO7_CODEDT = '" +aGrvCO7[nCodEdt,2]+ "' "
cQuery += " AND CO7.CO7_NUMPRO = '" +aGrvCO7[nCodPro,2]+ "' "
cQuery += " AND CO7.D_E_L_E_T_ = ' '"
cQuery += "ORDER BY "+SqlOrder(CO7->(IndexKey()))
cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYCO7")


While QRYCO7->(!Eof())
	cSeqCO7 := Soma1(cSeqCO7,6)
	cMotAtu := QRYCO7->MOVATU
	cDesAtu := QRYCO7->DESATU
	cPasAtu := QRYCO7->PASATU
	dbSkip()
End
QRYCO7->(DbCloseArea())

Return(cSeqCO7)

