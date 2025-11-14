#INCLUDE "MDTR925.ch"
#Include "Protheus.ch" 

#DEFINE _nVERSAO 12 //Versao do fonte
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
PRIVATE cPerg    := "MDT925    "
Private lCpoFilFun := If( NGCADICBASE("TNO_FILMAT","A","TNO",.F.) , .t. , .f. )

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

/* Perguntas:
MDT925    ¦01      ¦Mandato CIPA ?
MDT925    ¦02      ¦Qtas cedulas deseja imprimir ?
MDT925    ¦03      ¦Tipo de Impressao ?
*/

If lSigaMdtps

	/* Perguntas
			   01      ¦Cliente ?
			   02      ¦Loja     
	MDT925    ¦03      ¦Mandato CIPA ?
	MDT925    ¦04      ¦Qtas cedulas deseja imprimir ?
	MDT925    ¦05      ¦Tipo de Impressao ?         	
	*/

	cPerg    :=  "MDT925PS  "
	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg)
		MdtCopyX1("MDT925","MDT925PS")
	Endif

    cCliMdtps := ""
   
	dbSelectArea("SX1")
	dbSetOrder(01)	         

	Dbseek(cPerg+"03")
	If AllTrim(SX1->X1_PERGUNT)	== STR0008 //"Tipo de Impressao ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "05"
		SX1->X1_VARIAVL := "mv_ch5"
		SX1->X1_VAR01   := "mv_par05"	
		MsUnLock("SX1")
	Endif             	
	
	Dbseek(cPerg+"02")
	If AllTrim(SX1->X1_PERGUNT)	== STR0009 //"Qtas cedulas deseja imprimir ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "04"
		SX1->X1_VARIAVL := "mv_ch4"
		SX1->X1_VAR01   := "mv_par04"
		SX1->X1_VALID   := "Positivo(mv_par04)"
		MsUnLock("SX1")
	Endif             
	
	Dbseek(cPerg+"01")
	If AllTrim(SX1->X1_PERGUNT)	== STR0010 //"Mandato CIPA ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "03"
		SX1->X1_VARIAVL := "mv_ch3"
		SX1->X1_VAR01   := "mv_par03"
		SX1->X1_VALID   := "MDT921MAND()"
		SX1->X1_F3      := "MDTTNN"										
		MsUnLock("SX1")
	Endif             		
		
	If !Dbseek(cPerg+"01")
	   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPerg
	   SX1->X1_ORDEM   := "01"
	   SX1->X1_PERGUNT := STR0006  //"Cliente ?"
	   SX1->X1_PERSPA  := STR0006  
	   SX1->X1_PERENG  := STR0006  	   
	   SX1->X1_VARIAVL := "mv_ch1"
	   SX1->X1_TIPO    := "C"
	   SX1->X1_TAMANHO := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))
	   SX1->X1_GSC     := "G"
	   SX1->X1_VALID   := "MDT005VL01(1)  .AND. MDT930CLI()"
	   SX1->X1_VAR01   := "mv_par01"
	   SX1->X1_F3      := "SA1"
	   MsUnLock("SX1")
	Endif     	
	If !Dbseek(cPerg+"02")
	   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPerg
	   SX1->X1_ORDEM   := "02"
	   SX1->X1_PERGUNT := STR0007  //"Loja"
	   SX1->X1_PERSPA  := STR0007  
	   SX1->X1_PERENG  := STR0007  	   
	   SX1->X1_VARIAVL := "mv_ch2"
	   SX1->X1_TIPO    := "C"
	   SX1->X1_TAMANHO := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))	
	   SX1->X1_GSC     := "G"
	   SX1->X1_VALID   := "MDT005VL01(2) .AND. MDT930CLI()"
	   SX1->X1_VAR01   := "mv_par02"
	   MsUnLock("SX1")
	Endif
	If dbSeek(cPerg+"03")
		If AllTrim(SX1->X1_VALID) != "MDT921MAND()" .or. Len(AllTrim(SX1->X1_VALID)) != 12
			RecLock("SX1",.F.)
			SX1->X1_VALID := "MDT921MAND()"
			MsUnLock("SX1")
		Endif
	Endif

	If ValType(cCodMandato) == "C"
		dbSelectArea("SX1")
		dbSetOrder(01)
		If dbSeek(cPerg+"03")
			Reclock('SX1',.f.)
			SX1->X1_CNT01 := cCodMandato
			MsUnLock("SX1")
		Endif
	Endif	
	
	If ValType(cCliente) == "C" .AND. ValType(cLoja) == "C"
		dbSelectArea("SX1")
		dbSetOrder(01)
		If dbSeek(cPerg+"01")
			Reclock('SX1',.f.)
			SX1->X1_CNT01 := cCliente
			MsUnLock("SX1")
		Endif
		If dbSeek(cPerg+"02")
			Reclock('SX1',.f.)
			SX1->X1_CNT01 := cLoja
			MsUnLock("SX1")
		Endif
	Endif

 	If !dbSeek(cPerg+"06")
	   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPerg
	   SX1->X1_ORDEM   := "06"         
	   SX1->X1_PERGUNT := STR0011  //"Imprimir e matrícula ?" 
	   SX1->X1_PERSPA  := STR0011  
	   SX1->X1_PERENG  := STR0011  	   
	   SX1->X1_VARIAVL := "mv_ch6"
	   SX1->X1_TIPO    := "N"
	   SX1->X1_TAMANHO := 01
	   SX1->X1_PRESEL  := 02
	   SX1->X1_VALID   := "naovazio()"
	   SX1->X1_VAR01   := "mv_par06"
	   SX1->X1_DEF01   := STR0013  //"Sim"
	   SX1->X1_DEFSPA1 := STR0013  //"Si"
	   SX1->X1_DEFENG1 := STR0013  //"Yes"
	   SX1->X1_DEF02   := STR0014  //"Não"
	   SX1->X1_DEFSPA2 := STR0014  //"No"
	   SX1->X1_DEFENG2 := STR0014  //"No"
	   SX1->X1_HELP := "MNTR925_06"
	   MsUnLock("SX1")
	   NgHelp("MNTR925_06",STR0012) //"Define se deve imprimir a matrícula do candidato.
	EndIf                
Else

	If ValType(cCodMandato) == "C"
		dbSelectArea("SX1")
		dbSetOrder(01)
		If dbSeek(cPerg+"01")
			Reclock('SX1',.f.)
			SX1->X1_CNT01 := cCodMandato
			MsUnLock("SX1")
		Endif
	Endif

	dbSelectArea("SX1")
	dbSetOrder(01)
	If	!dbSeek(cPerg+"04")
	   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPerg                  
	   SX1->X1_ORDEM   := "04"         
	   SX1->X1_PERGUNT := STR0011  //"Imprimir e matrícula ?" 
	   SX1->X1_PERSPA  := STR0011  
	   SX1->X1_PERENG  := STR0011  	   
	   SX1->X1_VARIAVL := "mv_ch4"
	   SX1->X1_TIPO    := "N"
	   SX1->X1_TAMANHO := 01
	   SX1->X1_PRESEL  := 02
	   SX1->X1_VALID   := "naovazio()"
	   SX1->X1_VAR01   := "mv_par04"
	   SX1->X1_DEF01   := STR0013  //"Sim"
	   SX1->X1_DEFSPA1 := STR0013  //"Si"
	   SX1->X1_DEFENG1 := STR0013  //"Yes"
	   SX1->X1_DEF02   := STR0014  //"Não"
	   SX1->X1_DEFSPA2 := STR0014  //"No"
	   SX1->X1_DEFENG2 := STR0014  //"No"
	   SX1->X1_HELP := "MDTR925_04"
		MsUnLock("SX1")
		NgHelp("MDTR925_04",STR0012) //"Define se deve imprimir a matrícula do candidato.
	EndIf
	
	//Realiza alterações no SX1
		If dbSeek(cPerg+"02") .And. Alltrim(SX1->X1_PERGUNT) <> Alltrim(STR0009)//"Quant. Cédulas deseja imprimir ?" 
			Reclock('SX1',.f.)
			SX1->X1_PERGUNT := STR0009   
			MsUnLock("SX1")   
		Endif
		If dbSeek(cPerg+"03") .And. Alltrim(SX1->X1_PERGUNT) <> Alltrim(STR0008) //"Tipo de Impressão ?"
			Reclock('SX1',.f.)
			SX1->X1_PERGUNT := STR0008
			MsUnLock("SX1")
		Endif
Endif  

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
		If lCpoFilFun
			If !Empty(TNO->TNO_FILMAT)
				cFil1Tmp := TNO->TNO_FILMAT
			Endif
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
	   If FindFunction("NGLocLogo")
			oPrint:SayBitMap(lin+15,nCol+05,NGLocLogo(),250,50)
	   EndIf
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
		If lCpoFilFun
			If !Empty(TNO->TNO_FILMAT)
				cFil1Tmp := TNO->TNO_FILMAT
			Endif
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
	   If FindFunction("NGLocLogo")
			oPrint:SayBitMap(lin+15,nCol+05,NGLocLogo(),250,50)
	   EndIf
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
			oPrint:Say(lin+150,nCol+75,PADC(cNomeEmp,30+30-Len(cNomeEmp)),oFont08)
		ElseIf Len(cNomeEmp) <= 35
			oPrint:Say(lin+150,nCol+75,PADC(cNomeEmp,35+35-Len(cNomeEmp)),oFont08)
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