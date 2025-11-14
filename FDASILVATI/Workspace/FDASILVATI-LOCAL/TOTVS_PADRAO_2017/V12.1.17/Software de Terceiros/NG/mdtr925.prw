#INCLUDE "MDTR925.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 1 //Versao do fonte
//---------------------------------------------------------------------
/*/{Protheus.doc} MDTR925
Impressao de cedulas para votacao CIPA
 
@type function
 
@source MDTR925.prw
 
@author Denis Hyroshi de Souza
@since 09/10/2006
 
@param cCodMandato	, Caracter, Código do mandato
@param cCliente		, Caracter, Código do Cliente 
@param cLoja		, Caracter, Código da Loja
 
@sample MDTR925('01','01','01')
 
@return Vazio
/*/
//---------------------------------------------------------------------
Function MDTR925(cCodMandato,cCliente,cLoja)
//-------------------------------------------------------------
//| Armazena variaveis p/ devolucao (NGRIGHTCLICK) 			  |
//-------------------------------------------------------------
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)
                                                     
//-------------------------------------------------------------
//| Define Variaveis                                          |
//-------------------------------------------------------------
Local aArea := GetArea()
lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

PRIVATE nomeprog := "MDTR925"
PRIVATE titulo   := STR0001 //"Cedulas para Votacao CIPA"
PRIVATE cPerg    := If(!lSigaMdtPS,"MDT925    ","MDT925PS  ")

If ExistBlock("MDTA111R")
	//Verifica se a rotina de eventos foi chamada
	aParam := {}
	aAdd(aParam, {"7-2"})//Tipo do Evento
	If ValType(cCodMandato) == "C"
		aAdd(aParam, {cCodMandato})
	Else
		aAdd(aParam, {""})	
	Endif
	If lSigaMdtPS
		If ValType(cCliente) == "C" .AND. ValType(cLoja) == "C"
			aAdd(aParam, {cCliente})
			aAdd(aParam, {cLoja})
		Else
		aAdd(aParam, {""})
		aAdd(aParam, {""})
		Endif
	Endif
	lRet := ExecBlock("MDTA111R",.F.,.F.,aParam)
	If Type("lRet") <> "L"
		lRet := .F.
	Endif
	If lRet
		Return .T.
	Endif
Endif

/*------------------------------------
//PADRÃO									|
|  Mandato CIPA ?							|
|  Qtas cedulas deseja imprimir ?		|
|  Tipo de Impressao ?					|
|  Imprimir a matricula ?				|
|  											|
//PRESTADOR								|
|  Cliente ?								|
|  Loja									|
|  Mandato CIPA ?							|
|  Qtas cedulas deseja imprimir ?		|	
|  Tipo de Impressao ?					|
|  Imprimir a matricula ?				|
--------------------------------------*/

If Pergunte(cPerg,.t.)
	Processa({|lEND| MDTA925IMP()},STR0002) //"Imprimindo..."
Endif

RestArea(aArea)

//-------------------------------------------------------------
//| Devolve variaveis armazenadas (NGRIGHTCLICK)              |
//-------------------------------------------------------------
NGRETURNPRM(aNGBEGINPRM)

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} MDTA925IMP
Função de impressao
 
@type function
 
@source MDTR925.prw
 
@author Denis Hyroshi de Souza
@since 09/10/2006
 
@sample MDTR925('01','01','01')
 
@return Nil, Sempre nulo
/*/
//---------------------------------------------------------------------
Static Function MDTA925IMP()

Local nInd,nInd2
Local 	cNomeAux:= ""
Local 	aNomeEmp:= {}
Local 	nX		:= 0

PRIVATE oPrint  := TMSPrinter():New( OemToAnsi(STR0001)) //"Cedulas para Votacao CIPA"
PRIVATE oFont08 := TFont():New("VERDANA",08,08,,.F.,,,,.F.,.F.)
PRIVATE oFont09	:= TFont():New("VERDANA",09,09,,.F.,,,,.F.,.F.)
PRIVATE oFont10	:= TFont():New("VERDANA",10,10,,.F.,,,,.F.,.F.)
PRIVATE oFont12	:= TFont():New("VERDANA",12,12,,.F.,,,,.F.,.F.)
PRIVATE aCandid := {}


If lSigaMdtps
	
	dbSelectArea("TNN")
	dbSetOrder(3)  //TNN_FILIAL+TNN_CLIENT+TNN_LOJAC+TNN_MANDAT
	dbSeek(xFilial("TNN")+mv_par01+mv_par02+mv_par03)
	
	dbSelectArea("TNO")
	dbSetOrder(4)  //TNO_FILIAL+TNO_CLIENT+TNO_LOJA+TNO_MANDAT+TNO_MAT+DTOS(TNO_DTCAND)
	dbSeek(xFilial("TNO")+mv_par01+mv_par02+mv_par03)
	While !eof() .and. xFilial("TNO")+mv_par01+mv_par02+mv_par03 == TNO->TNO_FILIAL+TNO->TNO_CLIENT+TNO->TNO_LOJA+TNO->TNO_MANDAT

		cFil1Tmp := cFilAnt
		If !Empty(TNO->TNO_FILMAT)
			cFil1Tmp := TNO->TNO_FILMAT
		Endif

		dbSelectArea("SRA")
		dbSetOrder(1)
		If dbSeek(xFilial("SRA",cFil1Tmp)+TNO->TNO_MAT)
			aADD(aCandid,{Alltrim(SRA->RA_NOME),TNO->TNO_MAT})
		Endif
	
		dbSelectArea("TNO")
		dbSkip()
	End
	
	aSort(aCandid,,,{ |x, y| x < y }) //Ordena candidatos por nome
	nNumCand := Len(aCandid)
	lin := 4000
	
	oPrint:SetPortrait() //retrato
	oPrint:Setup()
	
	nCol := 150
	For nInd := 1 To Mv_par04
	
		If lin+300+(70*nNumCand) > 3100
			If nInd == 1
				oPrint:StartPage()
				lin := 150
			Else
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 150
			Endif
		Endif
	 	If mv_par06 == 1
	  		oPrint:Box(lin,nCol,lin+300+(100*nNumCand),nCol+730)       //tamanho da caixinha inferior
		Else
			oPrint:Box(lin,nCol,lin+300+(70*nNumCand),nCol+730)
		EndIf
		
		//------------------------------------------------------------------------------
	   // Localização do Logo da Empresa
		oPrint:SayBitMap(lin+15,nCol+05,NGLocLogo(),250,50)
	   //------------------------------------------------------------------------------
	
		oPrint:Say(lin+20,nCol+275,STR0003,oFont10) //"CÉDULA DE VOTAÇÃO"
		If Year(TNN->TNN_DTINIC) == Year(TNN->TNN_DTTERM)
			oPrint:Say(lin+85,nCol+275,STR0004+StrZero(Year(TNN->TNN_DTINIC),4),oFont10) //"CIPA - GESTÃO "
		Else
			oPrint:Say(lin+85,nCol+275,STR0004+StrZero(Year(TNN->TNN_DTINIC),4)+; //"CIPA - GESTÃO "
				"/"+Substr(StrZero(Year(TNN->TNN_DTTERM),4),3,2),oFont10)
		Endif
		
		dbSelectArea("SA1")
		dbSeek(xFilial("SA1")+mv_par01+mv_par02)
		
		cNomeEmp := Alltrim(Substr(SA1->A1_NOME,1,40))
		oPrint:Say(lin+150,nCol+365,cNomeEmp,oFont10,,,,2)
	
		If mv_par06 == 1  			
			For nInd2 := 1 To Len(aCandid)
				oPrint:Box(lin+170+(nInd2*100),nCol+50,lin+220+(nInd2*100),nCol+100)
				oPrint:Say(lin+150+(nInd2*100),nCol+150,STR0015 + ":",oFont08)//"Matrícula"
				oPrint:Say(lin+150+(nInd2*100),nCol+300,aCandid[nInd2][2],oFont08)
				If Len(aCandid[nInd2][1]) <= 25
					oPrint:Say(lin+190+(nInd2*100),nCol+150,aCandid[nInd2][1],oFont08)
				Else
					oPrint:Say(lin+190+(nInd2*100),nCol+150,Substr(aCandid[nInd2][1],1,25),oFont08)
				Endif			
				
			Next nInd2
		
			oPrint:Line(lin+240+(100*nNumCand),nCol,lin+240+(100*nNumCand),nCol+730)
			oPrint:Say(lin+250+(100*nNumCand),nCol+030,STR0005,oFont08) //"Marque 'X' no candidato de sua preferência." 
		
		
	   	nCol += 730
			If nCol > 1700
		  		nCol := 150
	  		Endif
	  		If nCol == 150
				lin := lin+300+(100*nNumCand)
	  		Endif	
   	Else	   
			For nInd2 := 1 To Len(aCandid)
				oPrint:Box(lin+170+(nInd2*70),nCol+50,lin+220+(nInd2*70),nCol+100)
				If Len(aCandid[nInd2][1]) < 26
					oPrint:Say(lin+180+(nInd2*70),nCol+150,aCandid[nInd2][1],oFont09)
				Else
					oPrint:Say(lin+180+(nInd2*70),nCol+150,Substr(aCandid[nInd2][1],1,25),oFont09)
				Endif
			Next nInd2
		
			oPrint:Line(lin+240+(70*nNumCand),nCol,lin+240+(70*nNumCand),nCol+730)
			oPrint:Say(lin+250+(70*nNumCand),nCol+030,STR0005,oFont08) //"Marque 'X' no candidato de sua preferência."

			nCol += 730
			If nCol > 1700
		  		nCol := 150
	  		Endif
	  		If nCol == 150
				lin := lin+300+(70*nNumCand)
	  		Endif	
		EndIf	 
	Next
	
	If Mv_par04 > 0
		oPrint:EndPage()
	Endif
	
	If mv_par05 == 1
		oPrint:Preview()
	Else
		oPrint:Print()
	EndIf		
	
Else

	dbSelectArea("TNN")
	dbSetOrder(1)
	dbSeek(xFilial("TNN")+mv_par01)
	
	dbSelectArea("TNO")
	dbSetOrder(1)
	dbSeek(xFilial("TNO")+mv_par01)
	While !eof() .and. xFilial("TNO")+mv_par01 == TNO->TNO_FILIAL+TNO->TNO_MANDAT

		cFil1Tmp := cFilAnt
		If !Empty(TNO->TNO_FILMAT)
			cFil1Tmp := TNO->TNO_FILMAT
		Endif

		dbSelectArea("SRA")
		dbSetOrder(1)
		If dbSeek(xFilial("SRA",cFil1Tmp)+TNO->TNO_MAT)
			aADD(aCandid,{Alltrim(SRA->RA_NOME),TNO->TNO_MAT})
		Endif
	
		dbSelectArea("TNO")
		dbSkip()
	End
	
	aSort(aCandid,,,{ |x, y| x[1] < y[1] }) //Ordena candidatos por Nome
	nNumCand := Len(aCandid)
	lin := 4000
	
	oPrint:SetPortrait() //retrato
	oPrint:Setup()
	
	nCol := 150
	For nInd := 1 To Mv_par02
	
		If lin+300+(70*nNumCand) > 3100
			If nInd == 1
				oPrint:StartPage()
				lin := 150
			Else
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 150
			Endif
		Endif
	   If mv_par04 == 1
	   	oPrint:Box(lin,nCol,lin+300+(100*nNumCand),nCol+730)
	   Else
	   	oPrint:Box(lin,nCol,lin+300+(70*nNumCand),nCol+730)
	   EndIf		           
		
		//------------------------------------------------------------------------------
	   // Localização do Logo da Empresa
		oPrint:SayBitMap(lin+15,nCol+05,NGLocLogo(),250,50)
	   //------------------------------------------------------------------------------
	
	    
		oPrint:Say(lin+20,nCol+250,STR0003,oFont10) //"CÉDULA DE VOTAÇÃO"
		If Year(TNN->TNN_DTINIC) == Year(TNN->TNN_DTTERM)
			oPrint:Say(lin+80,nCol+250,STR0004+StrZero(Year(TNN->TNN_DTINIC),4),oFont10) //"CIPA - GESTÃO "
		Else
			oPrint:Say(lin+80,nCol+250,STR0004+StrZero(Year(TNN->TNN_DTINIC),4)+; //"CIPA - GESTÃO "
				"/"+Substr(StrZero(Year(TNN->TNN_DTTERM),4),3,2),oFont10)
		Endif
		
		cNomeEmp := Alltrim(Substr(SM0->M0_NOMECOM,1,40))
		
		If Len(cNomeEmp) <= 30
			oPrint:Say(lin+150,nCol+150,PADC(cNomeEmp,30+30-Len(cNomeEmp)),oFont08)
		ElseIf Len(cNomeEmp) <= 35
			oPrint:Say(lin+150,nCol+150,PADC(cNomeEmp,35+35-Len(cNomeEmp)),oFont08)
		Else
			nX := 1
			aNomeEmp := StrToKArr(cNomeEmp, " ")
			While Len( cNomeAux ) <= 20 
				cNomeAux += " "+aNomeEmp[nX]
				nX++
			End
			oPrint:Say(lin+150,nCol+75,PADC(Substr(cNomeAux,1,40),40),oFont08)
			oPrint:Say(lin+200,nCol+75,PADC(Substr(cNomeEmp,Len( cNomeAux ),40),40),oFont08)
		Endif
	   If mv_par04 == 1
	   	For nInd2 := 1 To Len(aCandid)
				oPrint:Box(lin+170+(nInd2*100),nCol+50,lin+220+(nInd2*100),nCol+100)
				oPrint:Say(lin+150+(nInd2*100),nCol+150,STR0015 + ":",oFont08)//"Matrícula"
				oPrint:Say(lin+150+(nInd2*100),nCol+300,aCandid[nInd2][2],oFont08)
				If Len(aCandid[nInd2][1]) <= 25
					oPrint:Say(lin+190+(nInd2*100),nCol+150,aCandid[nInd2][1],oFont08)
				Else
					oPrint:Say(lin+190+(nInd2*100),nCol+150,Substr(aCandid[nInd2][1],1,25),oFont08)
				Endif
			Next nInd2
			oPrint:Line(lin+240+(100*nNumCand),nCol,lin+240+(100*nNumCand),nCol+730)
			oPrint:Say(lin+250+(100*nNumCand),nCol+030,STR0005,oFont08) //"Marque 'X' no candidato de sua preferência."
			nCol += 730
			If nCol > 1700
		  		nCol := 150
	  		Endif                                                                     
	  		If nCol == 150
				lin := lin+300+(100*nNumCand)
	  		Endif	
   	Else	   
			For nInd2 := 1 To Len(aCandid)
				oPrint:Box(lin+170+(nInd2*70),nCol+50,lin+220+(nInd2*70),nCol+100)
				If Len(aCandid[nInd2][1]) <= 25
					oPrint:Say(lin+180+(nInd2*70),nCol+150,aCandid[nInd2][1],oFont08)
				Else
					oPrint:Say(lin+180+(nInd2*70),nCol+150,Substr(aCandid[nInd2][1],1,25),oFont08)
				Endif
			Next nInd2
			oPrint:Line(lin+240+(70*nNumCand),nCol,lin+240+(70*nNumCand),nCol+730)
			oPrint:Say(lin+250+(70*nNumCand),nCol+030,STR0005,oFont08) //"Marque 'X' no candidato de sua preferência."
			nCol += 730
			If nCol > 1700
		  		nCol := 150
	  		Endif
	  		If nCol == 150
				lin := lin+300+(70*nNumCand)
	  		Endif	
		EndIf

	Next  
	
	If Mv_par02 > 0
		oPrint:EndPage()
	Endif
	
	If mv_par03 == 1
		oPrint:Preview()
	Else
		oPrint:Print()
	EndIf	
	
Endif	

Return NIL