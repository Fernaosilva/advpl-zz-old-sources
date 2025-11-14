#INCLUDE "MDTR921.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 08 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³MDTR921   ³ Autor ³ Denis Hyroshi de Souza ³ Data ³17/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Carta de Designacao da Comissao Eleitoral CIPA               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTR921(cCodMandato,cCliente,cLoja)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea := GetArea()                   
lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

PRIVATE nomeprog := "MDTR921"
PRIVATE titulo   := STR0001 //"Designação da Comissão Eleitoral CIPA"
PRIVATE cPerg    := "MDT921    "
PRIVATE cMandato := Space(6)
Private lCpoFilFun
PRIVATE lUpdExec

dbSelectArea("SX3")
dbSetOrder(1)
If DbSeek("TK8")
	lUpdExec := .T.
Else
	lUpdExec := .F.
EndIf

If !lUpdExec
	lCpoFilFun := If( NGCADICBASE("TNN_FILRE1","A","TNN",.F.) .and. NGCADICBASE("TNN_FILRE2","A","TNN",.F.) , .t. , .f. )
Endif

If ExistBlock("MDTA111R")
	//Verifica se a rotina de eventos foi chamada
	aParam := {}
	aAdd(aParam, {"3"})//Tipo do Evento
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

/* Perguntas
01      ¦Mandato CIPA Anterior ?
02      ¦Quantas copias ?
03      ¦Tipo de Impressao ?
*/

If lSigaMdtps

	/* Perguntas
	01      ¦Cliente ?     
	02      ¦Loja          
	03      ¦Mandato CIPA Anterior ?
	04      ¦Quantas copias ?
	05      ¦Tipo de Impressao ?             			
	*/

	cPerg    :=  "MDT921PS  "
	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg)
		MdtCopyX1("MDT921","MDT921PS")
	Endif
    cCliMdtps := ""
   
	dbSelectArea("SX1")
	dbSetOrder(01)	         

	Dbseek(cPerg+"03")
	If AllTrim(SX1->X1_PERGUNT)	== STR0012 //"Tipo de Impressao ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "05"
		SX1->X1_VARIAVL := "mv_ch5"
		SX1->X1_VAR01   := "mv_par05"
		MsUnLock("SX1")
	Endif             	
	
	Dbseek(cPerg+"02")
	If AllTrim(SX1->X1_PERGUNT)	== STR0013 //"Quantas copias ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "04"
		SX1->X1_VARIAVL := "mv_ch4"
		SX1->X1_VAR01   := "mv_par04"
		SX1->X1_VALID   := "Positivo(mv_par04)"
		MsUnLock("SX1")
	Endif             
	
	Dbseek(cPerg+"01")
	If AllTrim(SX1->X1_PERGUNT)	== STR0014 //"Mandato CIPA Anterior ?"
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
	   SX1->X1_PERGUNT := STR0010  //"Cliente ?"
	   SX1->X1_PERSPA  := STR0010  
	   SX1->X1_PERENG  := STR0010  	   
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
	   SX1->X1_PERGUNT := STR0011  //"Loja"
	   SX1->X1_PERSPA  := STR0011  
	   SX1->X1_PERENG  := STR0011  	   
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
Endif

If Pergunte(cPerg,.t.)
	Processa({|lEND| MDTA921IMP()},STR0002) //"Imprimindo..."
Endif

RestArea(aArea)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³MDTA921IMP³ Autor ³ Denis Hyroshi de Souza ³ Data ³09/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Funcao de impressao                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MDTA921IMP()

Local nInd//,LinhaCor
Local LinhaCorrente, i
Local cTexto := Space(10)
Local aResp  := {}

PRIVATE oPrint    := TMSPrinter():New( OemToAnsi(titulo))
PRIVATE oFont12n  := TFont():New("VERDANA",12,12,,.T.,,,,.F.,.F.)
PRIVATE oFont12   := TFont():New("VERDANA",12,12,,.F.,,,,.F.,.F.)
PRIVATE oFont10   := TFont():New("VERDANA",10,10,,.F.,,,,.F.,.F.)
PRIVATE oFontCNEW := TFont():New("COURIER NEW",10,10,,.F.,,,,.F.,.F.)
PRIVATE l1st_page := .t. // Controla impressao da primeira pagina ou nao
PRIVATE lTk8Tippar

lTk8Tippar := NGCADICBASE("TK8_TIPPAR","D","TK8",.F.) //Verifica se existe o campo "TK8_TIPPAR" na base.

Lin := 300
oPrint:SetPortrait() //retrato
oPrint:Setup()

If lSigaMdtps

	dbSelectArea("TNN")
	dbSetOrder(3)  //TNN_FILIAL+TNN_CLIENT+TNN_LOJAC+TNN_MANDAT
	dbSeek(xFilial("TNN")+mv_par01+mv_par02+mv_par03)
		
   If lUpdExec
		DbSelectArea("TK8")
		DbSetOrder(3)
		If DbSeek(XFILIAL("TK8")+mv_par01+mv_par02+mv_par03)
			While !Eof() .AND. MV_PAR03 == TK8->TK8_MANDAT
				If lTk8Tippar
					If TK8->TK8_TIPPAR == '1'
						cResp := Alltrim(Posicione("SRA",1,xFilial("SRA",TK8->TK8_FILRE)+TK8->TK8_MATRE,"RA_NOME"))
					ElseIf TK8->TK8_TIPPAR == '2'
						cResp :=	AllTrim(TK8->TK8_NOMPAR)
					EndIf
				Else	
					cResp := Alltrim(Posicione("SRA",1,xFilial("SRA",TK8->TK8_FILRE)+TK8->TK8_MATRE,"RA_NOME"))
				EndIf				
				If !Empty(cResp)
					AADD(aResp,cResp) 
				Endif
				DbSkip()
			End
		Endif
		
		If !Empty(aResp)
	  		For i := 1 to Len(aResp)
				If Len(aResp) == 1
					cTexto := aResp[i]
				Else
					If i == 1
						cTexto := aResp[i]
					ElseIf i == Len(aResp)
						cTexto += " e " + aResp[i]
					Else
						cTexto += ", " + aResp[i]                               	
					Endif
				Endif
			Next i
		Endif
	
	Else
	
		cFil1Tmp := cFilAnt
		cFil2Tmp := cFilAnt
		If lCpoFilFun
			If !Empty(TNN->TNN_FILRE1)
				cFil1Tmp := TNN->TNN_FILRE1
			Endif
			If !Empty(TNN->TNN_FILRE2)
				cFil2Tmp := TNN->TNN_FILRE2
			Endif
	
		Endif
		cResp01 := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNN->TNN_MATRE1,"RA_NOME"))+" "
		cResp02 := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil2Tmp)+TNN->TNN_MATRE2,"RA_NOME"))+" "
	
	Endif
	
	For nInd := 1 To Mv_par04
	
		oPrint:StartPage()                          
		//------------------------------------------------------------------------------
	   // Localização do Logo da Empresa
	   If FindFunction("NGLocLogo")
			oPrint:SayBitMap(50,50,NGLocLogo(),250,50)
	   EndIf
	   //------------------------------------------------------------------------------
		oPrint:Say(150,300,NGSeek('SA1',TNN->(TNN_CLIENT+TNN_LOJAC),1,'SA1->A1_NOME'),oFont12n) //Nome do cliente
		oPrint:Say(300,700,STR0003,oFont12n) //"DESIGNAÇÃO DA COMISSÃO ELEITORAL"
		                                                        
	
		cTxtData := StrZero(Year(TNN->TNN_DTINIC),4)
		If Year(TNN->TNN_DTINIC) <> Year(TNN->TNN_DTTERM)
			cTxtData += " / "+StrZero(Year(TNN->TNN_DTTERM),4)
		Endif            
		
		If lUpdExec
			If Len(aResp) == 1
				cTxt01 := STR0017+cTexto //"Fica designado o senhor "
				cTxt01 += " " + STR0018 //"para compor a Comissão Eleitoral da CIPA, em conformidade com a Norma"	
			Else
				cTxt01 := STR0004+cTexto //"Ficam designados os senhores "
				cTxt01 += " " + STR0005 //"para comporem a Comissão Eleitoral da CIPA, em conformidade com a Norma"	
			Endif
	
			cTxt01 += " " + STR0006 //"Regulamentadora NR 5, da Portaria 3.214/78 do Ministério do Trabalho e Emprego,"
			cTxt01 += " " + STR0007 //"alterada pela Portaria nº 08, de 23 de fevereiro de 1999."
			
			Lin := 870
			
			LinhasMemo := MLCOUNT(cTxt01,75)
			For LinhaCorrente := 1 to LinhasMemo
				If !Empty((MemoLine(cTxt01,75,LinhaCorrente)))
				oPrint:Say(Lin,400,MemoLine(cTxt01,75,LinhaCorrente),oFont12)
				Lin += 70
	        Endif
			Next LinhaCorrente
		
		Else
		
			If Len(cResp01+cResp02) <= 47
				cTxt01 := STR0004+cResp01+STR0015+cResp02 //"Ficam designados os senhores " //"e "
				cTxt02 := STR0005 //"para comporem a Comissão Eleitoral da CIPA, em conformidade com a Norma"
				cTxt03 := STR0006 //"Regulamentadora NR 5, da Portaria 3.214/78 do Ministério do Trabalho e Emprego,"
				cTxt04 := STR0007 //"alterada pela Portaria nº 08, de 23 de fevereiro de 1999."
				oPrint:Say(870,400,cTxt01,oFont12)
				oPrint:Say(940,300,cTxt02,oFont12)
				oPrint:Say(1010,300,cTxt03,oFont12)
				oPrint:Say(1080,300,cTxt04,oFont12)
			Else
				cTxt01 := STR0008 //"Ficam designados os senhores"
				cTxt02 := STR0005 //"para comporem a Comissão Eleitoral da CIPA, em conformidade com a Norma"
				cTxt03 := STR0006 //"Regulamentadora NR 5, da Portaria 3.214/78 do Ministério do Trabalho e Emprego,"
				cTxt04 := STR0007 //"alterada pela Portaria nº 08, de 23 de fevereiro de 1999."
				
				If Len(cResp01+cResp02) <= 55
					oPrint:Say(870,400,cTxt01,oFont12)
					oPrint:Say(870,1100,cResp01+STR0015+cResp02,oFont10) //"e "
				Else
					oPrint:Say(870,300,cTxt01,oFont12)
					oPrint:Say(870,1000,cResp01+STR0015+cResp02,oFont10) //"e "
				Endif
				oPrint:Say(940,300,cTxt02,oFont12)
				oPrint:Say(1010,300,cTxt03,oFont12)
				oPrint:Say(1080,300,cTxt04,oFont12)
			Endif
		
		Endif  
		
		cCidade  := Alltrim(SM0->M0_CIDCOB)
		cCidade  += ", "+Strzero(Day(dDataBase),2)+STR0016 //" de "
		cCidade  += UPPER(MesExtenso(dDataBase))+STR0016 //" de "
		cCidade  += Strzero(Year(dDataBase),4)	
		
		If Len(cCidade) > 40
			oPrint:Say(1700,1300,cCidade,oFont10)
		Else
			oPrint:Say(1700,1300,cCidade,oFont12)
		Endif
		oPrint:Say(2400,850,STR0009,oFont12) //"Presidente ou Vice Presidente da CIPA"
	
		oPrint:EndPage()
	
	Next nInd
	
	If mv_par05 == 1
		oPrint:Preview()
	Else
		oPrint:Print()
	EndIf		

Else

	dbSelectArea("TNN")
	dbSetOrder(1)
	dbSeek(xFilial("TNN")+mv_par01)
	
	If lUpdExec
		DbSelectArea("TK8")
		DbSetOrder(1)
		If DbSeek(XFILIAL("TK8")+mv_par01)
			While !Eof() .AND. MV_PAR01 == TK8->TK8_MANDAT
				If lTk8Tippar
					If TK8->TK8_TIPPAR == '1'
						cResp := Alltrim(Posicione("SRA",1,xFilial("SRA",TK8->TK8_FILRE)+TK8->TK8_MATRE,"RA_NOME"))
					ElseIf TK8->TK8_TIPPAR == '2'
						cResp :=	AllTrim(TK8->TK8_NOMPAR)
					EndIf
				Else	
					cResp := Alltrim(Posicione("SRA",1,xFilial("SRA",TK8->TK8_FILRE)+TK8->TK8_MATRE,"RA_NOME"))
				EndIf				
							
				If !Empty(cResp)
					AADD(aResp,cResp) 
				Endif
				DbSkip()
			End
		Endif
		
		If !Empty(aResp)
	  		For i := 1 to Len(aResp)
				If Len(aResp) == 1
					cTexto := aResp[i]
				Else
					If i == 1
						cTexto := aResp[i]
					ElseIf i == Len(aResp)
						cTexto += " e " + aResp[i]
					Else
						cTexto += ", " + aResp[i]                               	
					Endif
				Endif
			Next i                                                            	
		Endif
	Else
	
		cFil1Tmp := cFilAnt
		cFil2Tmp := cFilAnt
		If lCpoFilFun
			If !Empty(TNN->TNN_FILRE1)
				cFil1Tmp := TNN->TNN_FILRE1
			Endif
			If !Empty(TNN->TNN_FILRE2)
				cFil2Tmp := TNN->TNN_FILRE2
			Endif
		Endif
		cResp01 := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNN->TNN_MATRE1,"RA_NOME"))+" "
		cResp02 := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil2Tmp)+TNN->TNN_MATRE2,"RA_NOME"))+" "
	
	Endif
	
	For nInd := 1 To Mv_par02
	
		oPrint:StartPage()
		//------------------------------------------------------------------------------
	   // Localização do Logo da Empresa
	   If FindFunction("NGLocLogo")
			oPrint:SayBitMap(50,50,NGLocLogo(),250,50)
	   EndIf
	   //------------------------------------------------------------------------------
		oPrint:Say(300,700,STR0003,oFont12n) //"DESIGNAÇÃO DA COMISSÃO ELEITORAL"
		                                                        
	
		cTxtData := StrZero(Year(TNN->TNN_DTINIC),4)
		If Year(TNN->TNN_DTINIC) <> Year(TNN->TNN_DTTERM)
			cTxtData += " / "+StrZero(Year(TNN->TNN_DTTERM),4)
		Endif
		
		if lUpdExec
			If Len(aResp) == 1
				cTxt01 := STR0017+cTexto //"Fica designado o senhor "
				cTxt01 += " " + STR0018 //"para compor a Comissão Eleitoral da CIPA, em conformidade com a Norma"	
			Else
				cTxt01 := STR0004+cTexto //"Ficam designados os senhores "
				cTxt01 += " " + STR0005 //"para comporem a Comissão Eleitoral da CIPA, em conformidade com a Norma"	
			Endif
	
			cTxt01 += " " + STR0006 //"Regulamentadora NR 5, da Portaria 3.214/78 do Ministério do Trabalho e Emprego,"
			cTxt01 += " " + STR0007 //"alterada pela Portaria nº 08, de 23 de fevereiro de 1999."
			
			Lin := 870
			
			LinhasMemo := MLCOUNT(cTxt01,75)
			For LinhaCorrente := 1 to LinhasMemo
				If !Empty((MemoLine(cTxt01,75,LinhaCorrente)))
				oPrint:Say(Lin,400,MemoLine(cTxt01,75,LinhaCorrente),oFont12)
				Lin += 70
	        Endif
			Next LinhaCorrente
			
		Else
		
			If Len(cResp01+cResp02) <= 47
				cTxt01 := STR0004+cResp01+STR0015+cResp02 //"Ficam designados os senhores " //"e "
				cTxt02 := STR0005 //"para comporem a Comissão Eleitoral da CIPA, em conformidade com a Norma"
				cTxt03 := STR0006 //"Regulamentadora NR 5, da Portaria 3.214/78 do Ministério do Trabalho e Emprego,"
				cTxt04 := STR0007 //"alterada pela Portaria nº 08, de 23 de fevereiro de 1999."				
				oPrint:Say(870,400,cTxt01,oFont12)
				oPrint:Say(940,300,cTxt02,oFont12)
				oPrint:Say(1010,300,cTxt03,oFont12)
				oPrint:Say(1080,300,cTxt04,oFont12)
			Else
				cTxt01 := STR0008 //"Ficam designados os senhores"
				cTxt02 := STR0005 //"para comporem a Comissão Eleitoral da CIPA, em conformidade com a Norma"
				cTxt03 := STR0006 //"Regulamentadora NR 5, da Portaria 3.214/78 do Ministério do Trabalho e Emprego,"
				cTxt04 := STR0007 //"alterada pela Portaria nº 08, de 23 de fevereiro de 1999."
				
				If Len(cResp01+cResp02) <= 55
					oPrint:Say(870,400,cTxt01,oFont12)
					oPrint:Say(870,1100,cResp01+STR0015+cResp02,oFont10) //"e "
				Else
					oPrint:Say(870,300,cTxt01,oFont12)
					oPrint:Say(870,1000,cResp01+STR0015+cResp02,oFont10) //"e "
				Endif
				oPrint:Say(940,300,cTxt02,oFont12)
				oPrint:Say(1010,300,cTxt03,oFont12)
				oPrint:Say(1080,300,cTxt04,oFont12)
			Endif
		Endif

		cCidade  := Alltrim(SM0->M0_CIDCOB)
		cCidade  += ", "+Strzero(Day(dDataBase),2)+STR0016 //" de "
		cCidade  += UPPER(MesExtenso(dDataBase))+STR0016 //" de "
		cCidade  += Strzero(Year(dDataBase),4)	
		
		If Len(cCidade) > 40
			oPrint:Say(1700,1300,cCidade,oFont10)
		Else
			oPrint:Say(1700,1300,cCidade,oFont12)
		Endif
		oPrint:Say(2400,850,STR0009,oFont12) //"Presidente ou Vice Presidente da CIPA"
	
		oPrint:EndPage()
	
	Next nInd
	
	If mv_par03 == 1
		oPrint:Preview()
	Else
		oPrint:Print()
	EndIf	
	
Endif	

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³MDTA921IMP³ Autor ³ Denis Hyroshi de Souza ³ Data ³09/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Altera o filtro da tabela de componentes                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT921MAND()  
Local lUpdMdt70 := AliasInDic("TK8")  

If lUpdMdt70
	If lSigaMdtps
		If !ExistCpo('TNN',mv_par01+mv_par02+mv_par03,3)
			Return .f.
		Else
			cMandato := Mv_par03
		Endif
	Else
		If !ExistCpo('TNN',Mv_par01)
			Return .f.
		Else
			cMandato := Mv_par01
		Endif
	Endif
Else
	If lSigaMdtps
		cMandato := Mv_par03
	Else
		cMandato := Mv_par01
	Endif	
Endif	
Return .t.
