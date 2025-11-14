#Include "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVA02  ºAutor  ³Mauricio Canalle    º Data ³  28/01/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Desmembramento de area bruta entre filiais                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CIA CITY                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CYINVA02()
Local aArea := GetArea(), cPerg := "INVA02"
                  
ValidPerg(cPerg)
Pergunte(cPerg,.T.)
               
If MsgBox("Inicia desmembramento do imovel "+Alltrim(LE8->LE8_COD)+" ?","Confirmacao","YESNO")
   Desdobra()   
Endif

RestArea(aArea)
Return NIL

                             
Static Function ValidPerg(_cPerg)
Local aArea := GetArea(), aRegs := {}
Local j := 0, i := 0

DbSelectArea("SX1")
DbSetOrder(1)

AAdd(aRegs,{_cPerg,"01","Novo Imovel","Novo Imovel","Novo Imovel","mv_ch1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})                    
AAdd(aRegs,{_cPerg,"02","Metragem","Metragem","Metragem","mv_ch2","N",13,5,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})                    
AAdd(aRegs,{_cPerg,"03","Empreend. Destino","Empreend. Destino","Empreend. Destino","mv_ch3","C",2,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SM0","","","",""})                    

For i:=1 to Len(aRegs)
	If !dbSeek(_cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			FieldPut(j,aRegs[i,j])
		Next
		SX1->(MsUnlock())
		dbCommit()
	Endif
Next

RestArea(aArea)
Return Nil

Static Function Desdobra()
Local lRet := .T., aArea := GetArea(), nReg := Recno()

If LE8->LE8_CUSTO <= 0
   MsgBox("Custo do Imovel inconsistente. Verifique.","ATENCAO","ALERT")
   lRet := .F.
Endif

If LE8->LE8_AREA <= 0
   MsgBox("Metragem do Imovel inconsistente. Verifique.","ATENCAO","ALERT")
   lRet := .F.
Endif

If (LE8->LE8_AREA - MV_PAR02) <= 0
   MsgBox("Metragem para desmembramento incorreta. Verifique.","ATENCAO","ALERT")
   lRet := .F.
Endif

If LE8->LE8_STATUS <> "LV"
   MsgBox("Status do imovel e´ diferente de Livre. Verifique.","ATENCAO","ALERT")
   lRet := .F.
Endif

If LE8->LE8_TIPO <> "AB"
   MsgBox("O Imovel NAO e´uma area bruta (Tipo = AB). Verifique.","ATENCAO","ALERT")
   lRet := .F.
Endif

// Calcula o valor do M2 para aplicacao proporcional nas novas metragens
nFator := (LE8->LE8_CUSTO/LE8->LE8_AREA)

If LE8->(DbSeek(xFilial("LE8")+MV_PAR01)) 
   MsgBox("O Imovel destino ja existe no cadastro. Verifique.","ATENCAO","ALERT")
   lRet := .F.
Endif                                                                          
	
RestArea(aArea)                                       
DbGoTo(nReg)
	
If lRet 
   // Diminuicao da metragem do imovel origem 
   DbSelectArea("LE8")
   RecLock("LE8",.F.)
   LE8->LE8_AREA    -= MV_PAR02
   LE8->LE8_ARVEND -= MV_PAR02                        
   LE8->LE8_CUSTO   := (LE8->LE8_AREA * nFator)
   LE8->(MsUnlock())
			
	// Gravacao do novo IMOVEL
	RecLock("LE8",.T.)		       
	LE8->LE8_FILIAL  := MV_PAR03
	LE8->LE8_COD     := MV_PAR01
	LE8->LE8_AREA    := MV_PAR02
	LE8->LE8_ARVEND := MV_PAR02             
	LE8->LE8_CUSTO   := (MV_PAR02 * nFator)
	LE8->LE8_UM      := "M2"
	LE8->LE8_STATUS  := "LV"		
	LE8->(MsUnLock())

	MsgBox("O Imovel "+MV_PAR01+" foi criado corretamente. Complete o cadastro com os dados necessários.","ATENCAO","INFO")
Endif
           
RestArea(aArea)
Return lRet