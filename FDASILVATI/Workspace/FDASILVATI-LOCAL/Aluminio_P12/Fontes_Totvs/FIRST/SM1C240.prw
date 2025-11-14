#Include 'Protheus.ch'
#Include "Sdic.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1C240  	ºAutor  ³Guilherme Spadaccia º Data ³  29/09/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a impressao das Etiquetas de Expedicao utilizando      º±±
±±º          ³ o layout configurado pelo cliente.                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1C240()
Local aLayout 	:= {}
Local aPrint 	:= {{},{},{}}
Local cFilter 	:= ""
Local nVolume	:= 0
Local nI		:= 0
Local aPerg := {;
		{"M1C240","01","Documento de       ?","¨De Factura        ?","From Document      ?","mv_ch1","C",Len(SF1->F1_DOC),0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
		{"M1C240","02","Ate o Documento    ?","¨A  Factura        ?","To Document        ?","mv_ch2","C",Len(SF1->F1_DOC),0,0,"G","","mv_par02","","","",Replicate("Z",Len(SF1->F1_DOC)),"","","","","","","","","","","","","","","","","","","","",""},;
		{"M1C240","03","Serie              ?","¨Serie             ?","Series             ?","mv_ch3","C",Len(SF1->F1_SERIE),0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""},;
		{"M1C240","04","Modelo Impressão   ?","Modelo Impressão   ?","Modelo Impressão   ?","mv_ch4","C",Len(SAD->AD_COD),0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SAD"}}
		
Private nPag	:= 0
Private nVol	:= 0
Private aValTotServ := {}
Private aValTotProd := {}

CreateSX1(aPerg)

If Pergunte("M1C240",.T.)

	SetPrint("M1C240","Etiqueta Expedição","M1C240",220,.F.,.T.) //Etiqueta Expedicao
	
	SetDefault()
	
	aLayout = Car_Layout(mv_par04)
	If SAD->(dbSeek(xFilial("SAD")+mv_par04))
	
		DbSelectArea("SF2")
		DbSetOrder(1)
		cFilter := "SF2->F2_DOC >= mv_par01 .And. SF2->F2_DOC <= mv_par02 .And. SF2->F2_SERIE == mv_par03"
		dbSetFilter({|| &cFilter },cFilter)
		DbGoTop()
		
		While !EOF()
			nVolume := SF2->F2_QTDVOL
			If nVolume == 0
				nVolume := 1
				nVol	:= 1
			Else
				nVol	:= SF2->F2_QTDVOL
			EndIf
			For nI := 1 To nVolume
				nPag := nI
				ImprCabItem(aPrint, SF2->F2_DOC+mv_par03, "SF2",,,,,aLayout) //Chama a funcao do fonte SM_RELAT para montar o array aPrint 
				nLinPag := SAD->AD_NROLIN
				Imp_Rel_Pag(aPrint, nLinPag) //Chama a funcao do fonte SM_RELAT para fazer a impressao do relatorio utilizando o layout configurado pelo cliente
				aPrint 	:= {{},{},{}} 
			Next
			DbSkip()
		EndDo
		
		EndPrint()
		
	Else
		Help(2,"IMPETQ","Não foi localizado o layout de impressão","Selecione um layout válido")
	EndIf
EndIf
Return