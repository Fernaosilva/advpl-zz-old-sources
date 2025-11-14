#Include 'Protheus.ch'

Function SmSZLTemplate()
Local aTemplate

If SmCanTemplate("SZL")
	aTemplate := template()
	If !Empty(aTemplate)
		SmArrTemplate("SZL", aTemplate)
	Endif
EndIf

Return

Static Function template()
Local aRet  := {}

aAdd(aRet,{'ZL_ENTIDAD','ZL_UTAG','ZL_ORDEM','ZL_STATUS','ZL_OPMANUT','ZL_TIPO','ZL_CONDIC','ZL_MENSAG','ZL_MSAPPI','ZL_MSAPPA','ZL_MSUSRI','ZL_MSUSRA'})
aAdd(aRet,{"002","ACCOUNTABLE.ID","090","1","34","1","acond01 := GetAreas({"+'"'+"SA1"+'"'+"}), lretcont := Empty(SA1->A1_VENDE1) .Or. !Empty(Posicione("+'"'+"SA1"+'"'+", 1, SA1->A1_VENDE1, "+'"'+"A1_UMOVID"+'"'+")) .And. SA1->A1_UMOVATV == "+'"'+"1"+'"'+", RestAreas(acond01), lRetCont","Vendedor 1 associado a este cliente precisa estar integrado para que o mesmo possa ser enviado. Integre o vendedor ou deixa o cliente sem vendedor padrao.","","","",""})
aAdd(aRet,{"002","ACCOUNTABLE.ID","090","1","34","2","!EMPTY(SA1->A1_VENDE1)","","","","",""})
aAdd(aRet,{"003","CUSTOMIZADO","070","1","34","1","!Empty(SB1->B1_PRV1)","O produto nao possui preco padrao para ser enviado a mobilidade","","","",""})
aAdd(aRet,{"003","CUSTOMIZADO2","080","1","34","2","!Empty(SB1->B1_OBSCOM)","","","","",""})

Return aRet
