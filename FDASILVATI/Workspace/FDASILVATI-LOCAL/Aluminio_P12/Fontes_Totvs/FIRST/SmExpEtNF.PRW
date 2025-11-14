#INCLUDE 'PROTHEUS.CH' 
#INCLUDE "SmExpEtNF.ch"
#INCLUDE "RPTDEF.CH" 
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "SHELL.CH"
#Include "ISAMQRY.CH"

/*/{Protheus.doc} SmExpEtNF
Exporta a Etiqueta Com os itens da NF
@author Rafael Machado
@since 30/05/2014
@version 1.0 
/*/

Function SmExpEtNF()
Local cPerg      := "IMPENF"
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent()) // Alessandro em 21/09/2015
Local lRestCall := !Empty(oDados)
Local lRet		 := .T.

//Cria os perguntes da rotina na XX1.
SMPergunte(cPerg)

Begin Sequence
	If !lRestCall
		Pergunte(cPerg,.T.)
	Else
		If oDados[#"iniInvoice"] == Nil .Or. ;
		   oDados[#"endInvoice"] == Nil .Or. ;
		   oDados[#"serie"] == Nil .Or.;
		   oDados[#"iniCustomer"] == Nil .Or.;
		   oDados[#"endCustomer"] == Nil .Or. ;
		   oDados[#"type"] == Nil
		   lRet := .F.
		   Help(2,"", "Erro na estrutura do JSON de parâmetros de entrada" , "")
		   Break 
		Else   
			MV_PAR01 := cValToChar(oDados[#"iniInvoice"])
			MV_PAR02 := cValToChar(oDados[#"endInvoice"])
			MV_PAR03 := cValToChar(oDados[#"serie"])
			MV_PAR04 := cValToChar(oDados[#"iniCustomer"])
			MV_PAR05 := cValToChar(oDados[#"endCustomer"])
			MV_PAR06 := cValToChar(oDados[#"file"]) 
			MV_PAR07 := Val(cValToChar(oDados[#"type"])) // 1=Qtde. de Volumes, 2=Itens, 3=Etiquetas
			MV_PAR08 := 2 // Força a geração do arquivo quando for chamaado via Rest
		Endif		
	Endif	
	
	//Cria os arquivos padrões de layout da SD2 e SF2
	CriaArqSD2()
	CriaArqSF2()
	CriaArqCBR()
	
	//Função de exportação da etiqueta.
	If (MV_PAR07 == 1)
		lRet := SmExpEtSF2(lRestCall)
	ElseIf (MV_PAR07 == 2)
		lRet := SmExpEtSD2(lRestCall)
	Else
		lRet := SmExpEtCBR(lRestCall)
	EndIf
End Sequence	

Return lRet

/*/{Protheus.doc} SmExpEtCBR
Exporção da etiqueta em formato .txt considerando os itens - SD2 - Código de barras
@author Rafael Machado 
@since 30/05/2014
@version 1.0 
/*/
Function SmExpEtCBR(lRestCall)
Local nI         := 0
Local nTam       := 0
Local cDoc       := ""
Local aDado      := {}
Local aEtiq      := {}

DbSelectArea("SD2")
DBSetOrder(1)
DbSeek(xFilial("SD2")+MV_PAR01+MV_PAR03,.T.)

While 	SD2->(!Eof()) .And. SD2->D2_FILIAL == xFilial("SD2") .And. ;
			SD2->D2_DOC >= MV_PAR01 .And. SD2->D2_DOC <= MV_PAR02 .And. SD2->D2_SERIE == MV_PAR03
       
       //Verifica Cliente 
		If SD2->D2_PESSOA < MV_PAR04 .Or. SD2->D2_PESSOA > MV_PAR05
			SD2->(DbSkip())
			Loop
		EndIf

		cDoc       := SD2->(D2_DOC+D2_SERIE)
		
		//Imprime mais de uma etiqueta por nota, dependendo da quantidade de itens.
		For nI := 1 to SD2->D2_QUANT 
			aAdd(aDado, {"SD2", SD2->( Recno())})
		Next nI
				
		SD2->(DbSkip())

		If SD2->( Eof()) .Or. cDoc <> SD2->(D2_DOC+D2_SERIE)
			nTam := Len(aDado)
			
			For nI := 1 to nTam
				aAdd(aEtiq,{aDado[nI][1],aDado[nI][2], AllTrim(Str(nI)) + "/" + AllTrim(Str(nTam))}) 
			Next nI
			
			aDado := {}
		
		EndIf

EndDo

Return ExpEtiq(aEtiq, "impetqCBR.lay",lRestCall)

/*/{Protheus.doc} SmExpEtSD2
Exporção da etiqueta em formato .txt considerando os itens - SD2
@author Rafael Machado 
@since 30/05/2014
@version 1.0 
/*/
Function SmExpEtSD2(lRestCall)
Local nI         := 0
Local nTam       := 0
Local cDoc       := ""
Local aDado      := {}
Local aEtiq      := {}

DbSelectArea("SD2")
DBSetOrder(1)
DbSeek(xFilial("SD2")+MV_PAR01+MV_PAR03,.T.)

While 	SD2->(!Eof()) .And. SD2->D2_FILIAL == xFilial("SD2") .And. ;
			SD2->D2_DOC >= MV_PAR01 .And. SD2->D2_DOC <= MV_PAR02 .And. SD2->D2_SERIE == MV_PAR03
       
       //Verifica Cliente 
		If SD2->D2_PESSOA < MV_PAR04 .Or. SD2->D2_PESSOA > MV_PAR05
			SD2->(DbSkip())
			Loop
		EndIf

		cDoc       := SD2->(D2_DOC+D2_SERIE)
		
		//Imprime mais de uma etiqueta por nota, dependendo da quantidade de itens.
		For nI := 1 to SD2->D2_QUANT 
			aAdd(aDado, {"SD2", SD2->( Recno())})
		Next nI
				
		SD2->(DbSkip())

		If SD2->( Eof()) .Or. cDoc <> SD2->(D2_DOC+D2_SERIE)
			nTam := Len(aDado)
			
			For nI := 1 to nTam
				aAdd(aEtiq,{aDado[nI][1],aDado[nI][2], AllTrim(Str(nI)) + "/" + AllTrim(Str(nTam))}) 
			Next nI
			
			aDado := {}
		
		EndIf

EndDo

Return ExpEtiq(aEtiq, "impetqSD2.lay",lRestCall)

/*/{Protheus.doc} SmExpEtSF2
Exporção da etiqueta em formato .txt considerando a Qte. Volume - SF2
@author Rafael Machado 
@since 02/06/2014
@version 1.0 
/*/
Function SmExpEtSF2(lRestCall)
Local nI         := 0
Local nTam       := 0
Local cDoc       := ""
Local aDado      := {}
Local aEtiq      := {}

DbSelectArea("SF2")
DBSetOrder(1)
DbSeek(xFilial("SF2")+MV_PAR01+MV_PAR03,.T.)
While 	SF2->(!Eof()) .And. SF2->F2_FILIAL == xFilial("SF2") .And. ;
			SF2->F2_DOC >= MV_PAR01 .And. SF2->F2_DOC <= MV_PAR02 .And. SF2->F2_SERIE == MV_PAR03
       
       //Verifica o cliente e se possui quantidade informada
		If SF2->F2_PESSOA < MV_PAR04 .Or. SF2->F2_PESSOA > MV_PAR05 .Or. Empty(SF2->F2_QTDVOL)
			SF2->(DbSkip())
			Loop
		EndIf

		cDoc       := SF2->(F2_DOC+F2_SERIE)
		
		For nI := 1 to SF2->F2_QTDVOL 
			aAdd(aDado, {"SF2", SF2->( Recno())})
		Next nI
				
		SF2->(DbSkip())

		If SF2->( Eof()) .Or. cDoc <> SF2->(F2_DOC+F2_SERIE)
			nTam := Len(aDado)
			
			For nI := 1 to nTam
				aAdd(aEtiq,{aDado[nI][1],aDado[nI][2], AllTrim(Str(nI)) + "/" + AllTrim(Str(nTam))}) 
			Next nI
			
			aDado := {}
		
		EndIf

EndDo

Return ExpEtiq(aEtiq, "impetqSF2.lay",lRestCall)

/*/{Protheus.doc} SmExpEtiq
Exporção da etiqueta em formato .txt
@author Rafael Machado
@since 30/05/2014
@version 1.0 
/*/
Static Function ExpEtiq(aEtiqueta, cLay, lRestCall)
Local oWriter
Local cDado
Local nI         := 0
Local nTam       := Len(aEtiqueta)
Local lRet       := .T.
Local aDado      := {}
Local cBase64Arq := ""

Private cVolume    := ""  

If Len(aEtiqueta) > 0
	If MV_PAR08 == 2
		If !lRestCall
			oWriter := BufferedWriter():New(FileWriter():New(mv_par06))
		Endif	
	EndIf
	For nI := 1 to nTam
		DbSelectArea(aEtiqueta[nI][1])
		DbGoTo(aEtiqueta[nI][2])
		cVolume := aEtiqueta[nI][3]
		cDado := GetEtiq(cLay)
		aAdd(aDado,cDado)
		If MV_PAR08 == 2
			cBase64Arq += cDado
			cBase64Arq += CRLF
			If !lRestCall
				oWriter:Write(cDado + CRLF )
			Endif	
		EndIf
	Next nI		
	If MV_PAR08 == 2
		If !lRestCall
			oWriter:Close()
		Endif	
	EndIf
	
	If MV_PAR08 == 1
		SMImpetq(aDado, cLay)
	Else
		If lRestCall
			cJson := '{ "file": "' + Alltrim(mv_par06) + '",' + ;
			           '"content": "' + Encode64(cBase64Arq) + '"}'
			/*
			cJson := '{ "content": "' + Encode64(cBase64Arq) + '"}'
			*/
			SmRESTResponse(cJson)
			ConOut(cJson)
		Else
			MsgInfo(STR0001 + Alltrim(mv_par06) + STR0002) //"Arquivo "###" gerado."
		Endif	
	EndIf
Else
	Help(2,"", STR0005 , STR0006)
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetEtiq
Seleciona a etiqueta e monta o dado a ser impresso conforme informações do array obtido.
@author Rafael Machado
@since 30/05/2014
/*/
//-------------------------------------------------------------------

Static Function GetEtiq(cLay)
Local aLayout    := GetLay(cLay)
Local nI         := 0
Local cRet       := ""
Local cDado      := ""
For nI := 1 to Len(aLayout)
	cDado := Eval(aLayout[nI][3])
	cRet += PADR(cDado, 1 + aLayout[nI][2] - aLayout[nI][1])
Next nI

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetLay
Efetua a leitura do arquivo impetqSD2.lay e retorna um array com  os campos a serem impressos.
@author Rafael Machado
@since 30/05/2014
/*/
//-------------------------------------------------------------------
Static Function GetLay(cLay)
Local cBuffer    := ""
Local cArqLay    := cLay
Local aRet       := {}
Local oReader

If !File( cArqLay )
	cMsg := STR0003 + cArqLay +  STR0004
	MsgStop(cMsg)
Else
	oReader := BufferedReader():New(cArqLay)
	
	While !KillApp() .AND. !oReader:EndOfStream()
		cBuffer := oReader:ReadLine()
		
		If !Empty( cBuffer )
			If !Empty(SubStr( cBuffer, 1, 6 ))
				aAdd( aRet, {;
							Val( SubStr( cBuffer, 1, 3 )),;
							Val( SubStr( cBuffer, 4, 3 )),;
							&( '{|x| ' + AllTrim( SubStr( cBuffer, 7) ) + '} ' );
							} )
			EndIf
			
		EndIf
		
	End
	oReader:Close()
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaArqCBR()
Caso o arquivo impetqCBR.lay não exista o sistema cria um padrão baseado na SD2.
Personalização de etiqueta para código de barras.
@author Helena Ayumi Amano
@since 27/11/2014
/*/
//-------------------------------------------------------------------
Static Function CriaArqCBR()
Local nHandle    := 0 

If !File("impetqCBR.lay")
	nHandle := FCreate("impetqCBR.lay")
	FWrite(nHandle,"001040FWFilManut( cFilAnt )[3][1][1]" + CRLF )
	FWrite(nHandle,"041108'CLIENTE: ' + Alltrim(Posicione('SA1', 1, SD2->D2_PESSOA,'A1_NOME'))" + CRLF )
	FWrite(nHandle,"109185'TRANSPORTADOR: ' + Alltrim(Posicione('SA1', 1, Posicione('SF2', 1, SD2->D2_DOC + SD2->D2_SERIE, 'F2_TRANSP'),'A1_NOME'))" + CRLF )
	FWrite(nHandle,"186209'CÓDIGO: ' + SD2->D2_CODPROD" + CRLF )
	FWrite(nHandle,"210322'DESCRIÇÃO: ' + SD2->D2_DESCRI" + CRLF )	
	FWrite(nHandle,"323341'Pedido: ' + SD2->D2_NUMPED" + CRLF )
	FWrite(nHandle,"342362'Item Pedido Nº: ' + SD2->D2_ITEMPV" + CRLF )
	FWrite(nHandle,"363381'N.F Nº: ' + SD2->D2_DOC" + CRLF )
	FWrite(nHandle,"382394'Vol: ' + cVolume" + CRLF )
	FWrite(nHandle,"395409Alltrim(Posicione('SB1', 1, SD2->D2_CODPROD, 'B1_CODBAR'))" + CRLF )	
	FClose(nHandle)
EndIf	

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaArqSD2()
Caso o arquivo impetqSD2.lay não exista o sistema cria um padrão baseado na SD2.
@author Rafael Machado 
@since 30/05/2013
/*/
//-------------------------------------------------------------------
Static Function CriaArqSD2()
Local nHandle    := 0 

If !File("impetqSD2.lay")
	nHandle := FCreate("impetqSD2.lay")
	FWrite(nHandle,"001040FWFilManut( cFilAnt )[3][1][1]" + CRLF )
	FWrite(nHandle,"041108'CLIENTE: ' + Alltrim(Posicione('SA1', 1, SD2->D2_PESSOA,'A1_NOME'))" + CRLF )
	FWrite(nHandle,"109185'TRANSPORTADOR: ' + Alltrim(Posicione('SA1', 1, Posicione('SF2', 1, SD2->D2_DOC + SD2->D2_SERIE, 'F2_TRANSP'),'A1_NOME'))" + CRLF )
	FWrite(nHandle,"186209'CÓDIGO: ' + SD2->D2_CODPROD" + CRLF )
	FWrite(nHandle,"210280'DESCRIÇÃO: ' + Alltrim(SD2->D2_DESCRI)" + CRLF )
	FWrite(nHandle,"281299'N.F Nº: ' + SD2->D2_DOC" + CRLF )
	FWrite(nHandle,"300312'Vol: ' + cVolume" + CRLF )
	
	FClose(nHandle)
EndIf	

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaArqSF2()
Caso o arquivo impetqSF2.lay não exista o sistema cria um padrão baseado na SF2.
@author Rafael Machado 
@since 02/06/2013
/*/
//-------------------------------------------------------------------

Static Function CriaArqSF2()
Local nHandle    := 0 

If !File("impetqSF2.lay")
	nHandle := FCreate("impetqSF2.lay")
	FWrite(nHandle,"001040FWFilManut( cFilAnt )[3][1][1]" + CRLF )
	FWrite(nHandle,"041108'CLIENTE: ' + Alltrim(Posicione('SA1', 1, SF2->F2_PESSOA,'A1_NOME'))" + CRLF )
	FWrite(nHandle,"109185'TRANSPORTADOR: ' + Alltrim(Posicione('SA1', 1, SF2->F2_TRANSP, 'A1_NOME'))" + CRLF )
	FWrite(nHandle,"186246'ENDEREÇO: ' + Alltrim(Posicione('SA1', 1, SF2->F2_PESSOA,'A1_END'))" + CRLF )
	FWrite(nHandle,"247277Alltrim(Posicione('SA1', 1, SF2->F2_PESSOA,'A1_BAIRRO'))" + CRLF )
	FWrite(nHandle,"278313Alltrim(Posicione('SA1', 1, SF2->F2_PESSOA,'A1_MUN'))" + CRLF )
	FWrite(nHandle,"314316Posicione('SA1', 1, SF2->F2_PESSOA,'A1_EST')" + CRLF )
	FWrite(nHandle,"317325Posicione('SA1', 1, SF2->F2_PESSOA,'A1_CEP')" + CRLF )
	FWrite(nHandle,"326344'N.F Nº: ' + SF2->F2_DOC" + CRLF )
	FWrite(nHandle,"345357'Vol: ' + cVolume" + CRLF )
	
	FClose(nHandle)
EndIf	

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SMImpetq()
Efetua a impressao da etiqueta no layout selecionado, com as medidas de impressora Argox. 
Etq: 50mm X 100mm
@param aEtiqueta, array, contém os dados para ser impressa a etiqueta
@param cLay, caracter, define o layout de impressao(SF2|SD2)
@author Janaina de Jesus
@since 18/07/2014
/*/
//-------------------------------------------------------------------
Function SMImpetq(aEtiqueta, cLay)
Local oEtiqueta
Local cReport    := "Etiqueta"
Local nX         := 0
Local cLinha     := ""
Local cLocServ   := "\spool\"
Local cLocal     := GetMV("MV_LOCETQ")

If Len(aEtiqueta) <= 1000 

	If Empty(cLocal)
		cLocal := "c:\Etiqueta\"
	EndIf
		
	xMakeDir(addbs(cLocal))
	
	oFont06    := TFont():New("Courier New",14,14,,.T.,,,,.T.,.F.)
	oEtiqueta  := FWMsPrinter():New(cReport, IMP_PDF,, cLocServ,.T.,,,,,,.F.,)
	
	oEtiqueta:cPathPDF:= cLocServ
	oEtiqueta:SetResolution()
	oEtiqueta:SetLandscape() 
	oEtiqueta:SetPaperSize(0, 50, 100) //Definição do tamanho da etiqueta.
	  
	If cLay == "impetqSF2.lay"
		For nX:= 1 To Len(aEtiqueta)
			oEtiqueta:StartPage()
			cLinha := aEtiqueta[nX]
			cLinha := Alltrim(cLinha)
			
			cEmpresa := Alltrim(SubStr(cLinha, 1, 40))
			cCliente := Alltrim(SubStr(cLinha, 41, 67))
			cTransp  := Alltrim(SubStr(cLinha, 109, 76))
			cEnd     := Alltrim(SubStr(cLinha, 186, 60))
			cBairro  := Alltrim(SubStr(cLinha, 247, 30))
			cMunic   := Alltrim(SubStr(cLinha, 278, 35))
			cEstado  := Alltrim(SubStr(cLinha, 314, 2))
			cCep     := Alltrim(SubStr(cLinha, 317, 8))
			cNF      := Alltrim(SubStr(cLinha, 326, 18))
			cVol     := Alltrim(SubStr(cLinha, 345, 12))
				
			oEtiqueta:Say(35, 10, cEmpresa, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(47, 10, cCliente, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(59, 10, cTransp, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(71, 10, cEnd, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(83, 10, cBairro, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(95, 10, cMunic, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(107, 10, cEstado, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(119, 10, cCep, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(131, 10, cNF, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(143, 10, cVol, oFont06, 1400, CLR_BLACK)
			oEtiqueta:EndPage()
		Next nX      
	ElseIf cLay == "impetqSD2.lay"
		 For nX:= 1 To Len(aEtiqueta)
			oEtiqueta:StartPage()
			cLinha := aEtiqueta[nX]
			cLinha := Alltrim(cLinha)
			
			cEmpresa := Alltrim(SubStr(cLinha, 1, 40))
			cCliente := Alltrim(SubStr(cLinha, 41, 67))
			cTransp  := Alltrim(SubStr(cLinha, 109, 76))
			cProd    := Alltrim(SubStr(cLinha, 186, 23))
			cDescPro := Alltrim(SubStr(cLinha, 210, 70))
			cNF      := Alltrim(SubStr(cLinha, 281, 18))
			cVol     := Alltrim(SubStr(cLinha, 300, 12))
				
			oEtiqueta:Say(35, 10, cEmpresa, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(50, 10, cCliente, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(65, 10, cTransp, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(80, 10, cProd, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(95, 10, cDescPro, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(110, 10, cNF, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(125, 10, cVol, oFont06, 1400, CLR_BLACK)
			oEtiqueta:EndPage()
		Next nX   
	ElseIf cLay == "impetqCBR.lay"	
	 	oFont06    := TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)
		
		For nX:= 1 To Len(aEtiqueta)
			oEtiqueta:StartPage()
			cLinha := aEtiqueta[nX]
			cLinha := Alltrim(cLinha)
			
			cEmpresa := Alltrim(SubStr(cLinha, 1, 40))
			cCliente := Alltrim(SubStr(cLinha, 41, 67))
			cTransp  := Alltrim(SubStr(cLinha, 109, 76))
			cProd    := Alltrim(SubStr(cLinha, 186, 23))
			cDescPro := SubStr(cLinha, 210, 11)
			aDescPro := QuebraTexto(SubStr(cLinha, 221, 100), 50, " ")		
			cPedido  := Alltrim(Substr(cLinha, 323, 18))		
			cPedidoN := Alltrim(SubStr(cLinha, 342, 20))
			cNF      := Alltrim(SubStr(cLinha, 363, 18))
			cVol     := Alltrim(SubStr(cLinha, 382, 12))
			cCodBar  := Alltrim(SubStr(cLinha, 395, 14))
				
			oEtiqueta:Say(35, 10, cEmpresa, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(45, 10, cCliente, oFont06, 1400, CLR_BLACK)		
			oEtiqueta:Say(55, 10, cTransp, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(65, 10, cProd, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(75, 10, cDescPro + aDescPro[1], oFont06, 1400, CLR_BLACK)
			If Len(aDescPro) > 1
				If Len(aDescPro) > 2
					aDescPro[2] += " " + aDescPro[3]
				EndIf
			
				oEtiqueta:Say(85, 10, aDescPro[2], oFont06, 1400, CLR_BLACK)
			EndIf
			oEtiqueta:Say(105, 10, cPedido, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(105, 115, cPedidoN, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(115, 10, cNF, oFont06, 1400, CLR_BLACK)
			oEtiqueta:Say(115, 115, cVol, oFont06, 1400, CLR_BLACK)
			If (!Empty(cCodBar))
				oEtiqueta:FWMSBar("EAN13", 8.55, 15, cCodBar, oEtiqueta, .F., /*Color*/, /*lHorz*/, .0250, .800, /*lBanner*/ , "Courier New", "C", .F.)			
			EndIf
			oEtiqueta:EndPage()
		Next nX 
	EndIf
	
	FClose(oEtiqueta:nHandle)
	SmProtExec("File2Printer", {cLocServ + cReport + ".rel", "PDF"})
	WaitFGen(cLocServ + cReport + ".PDF", 60, 2)
	CpyS2T  (cLocServ + cReport + ".pdf", cLocal)
	If !SmIsHtml()
		ShellExecute("open", cLocal + cReport + ".pdf", "", "", SW_SHOWNORMAL)
	EndIf
	FErase( cLocServ + cReport + ".pdf" )
Else
	SmHelp(2,"INTNOTA","Há muitas etiquetas para impressão, selecione um intervalo menor de notas", "Selecione um intervalo menor de notas para impressão das etiquetas")
EndIf

Return