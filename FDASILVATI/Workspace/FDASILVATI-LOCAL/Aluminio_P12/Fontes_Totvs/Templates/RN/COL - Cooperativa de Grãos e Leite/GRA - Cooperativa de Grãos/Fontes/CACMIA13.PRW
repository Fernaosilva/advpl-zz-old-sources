#Include "RwMake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CACMIA13  º Autor ³ Julio Cesar        º Data ³  28/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Dispara as funcoes fiscais quando campo D1_QUANT eh        º±±
±±º          ³ editado.                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template COL                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CACMIA13()

Local nVlrTot  := 0                
Local nDec     := MsDecimais(1)
Local aAreaAtu := GetArea()
Local nPosVTot := aScan(aHeader,{|x| Trim(x[2]) == "D1_TOTAL" })
Local nPosVUni := aScan(aHeader,{|x| Trim(x[2]) == "D1_VUNIT" })
Local nPosQtde := aScan(aHeader,{|x| Trim(x[2]) == "D1_QUANT" })
Local cBkpRVar := __ReadVar

If HasTemplate("COL")

	If AllTrim(ReadVar()) == "M->D1_VUNIT"
		nVlrTot := Round(aCols[n][nPosQtde] * &(ReadVar()), nDec)
	Else
		nVlrTot := Round(aCols[n][nPosVUni] * &(ReadVar()), nDec)
	EndIf
	
	SX3->( dbSetOrder(2) )
	SX3->( MsSeek("D1_TOTAL") )
	cValid := RTrim(SX3->X3_VALID)+Iif(!Empty(SX3->X3_VALID) .And. !Empty(SX3->X3_VLDUSER)," .And. "+RTrim(SX3->X3_VLDUSER),Iif(!Empty(SX3->X3_VLDUSER),RTrim(SX3->X3_VLDUSER),"")) 
	aCols[n][nPosVTot] := nVlrTot
	M->D1_TOTAL := nVlrTot
	__ReadVar := M->D1_TOTAL
			
	lRet := &(cValid)
	
	If lRet .And. ExistTrigger("D1_TOTAL")
	   RunTrigger(2,n,,"D1_TOTAL")
	EndIf
	                    
	// Retorna para o ReadVar() original            
	__ReadVar :=cBkpRVar
	
	// Restaura area original da entrada da rotina
	RestArea(aAreaAtu)
	
EndIf

Return(.T.)