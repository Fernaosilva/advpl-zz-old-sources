#INCLUDE "MDTR927.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 11 //Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} MDTR927
Ata de Eleição CIPA.

@param cCodMandato - Código do mandato.
@param lImp - Controle de impressão.
@param cCliente - Código do clinte. 
@param cLoja - Código da loja.
@param lUsaPt - Variavel de controle.

@author Denis Hyroshi de Souza
@since 18/10/2006
@return
/*/
//---------------------------------------------------------------------
Function MDTR927( cCodMandato , lImp , cCliente , cLoja , lUsaPt )
//----------------------------------------------------------
// Armazena variaveis p/ devolucao (NGRIGHTCLICK) 			
//----------------------------------------------------------
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

//----------------------------------------------------------
// Define Variaveis                               
//----------------------------------------------------------
Local aArea := GetArea()
Default lImp := .f.
Default lUsaPt := .T.
Private lImpEmail := lImp

PRIVATE nomeprog := "MDTR927"
PRIVATE titulo   := STR0001 //"Ata de Eleição"
PRIVATE cPerg    := "MDT927    "
Private nIndTNQ  := 0
PRIVATE lUpdExec
Private lCpoFilFun
Private lUPDMDT35 := .F.

Private lFilMatCpo := If( 	NGCADICBASE("TNO_FILMAT","A","TNO",.F.) .and. ;
							NGCADICBASE("TNQ_FILMAT","A","TNQ",.F.) , .t. , .f. )

dbSelectArea("SX3")
dbSetOrder(1)
If DbSeek("TK8")
	lUpdExec := .T.
Else
	lUpdExec := .F.
EndIf

If lUpdExec
	lCpoFilFun := If( 	NGCADICBASE("TNN_FILSEC","A","TNN",.F.) , .t. , .f. )
Else
	lCpoFilFun := If( 	NGCADICBASE("TNN_FILRE1","A","TNN",.F.) .and. ;
							NGCADICBASE("TNN_FILRE2","A","TNN",.F.) .and. ;
							NGCADICBASE("TNN_FILSEC","A","TNN",.F.) , .t. , .f. )	
Endif

lUPDMDT35 := NGCADICBASE("TNN_VTBRAN","D","TNN",.F.) 

If lFilMatCpo
	nIndTNQ := NGRETORDEM("TNQ","TNQ_FILIAL+TNQ_MANDAT+TNQ_FILMAT+TNQ_MAT+DTOS(TNQ_DTSAID)",.t.)
Endif

lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

If ExistBlock("MDTA111R") .and. lUsaPt
	//Verifica se a rotina de eventos foi chamada
	aParam := {}
	aAdd(aParam, {"D"})//Tipo do Evento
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

/* perguntas:
MDT927    ¦01      ¦Mandato CIPA ?
MDT927    ¦02      ¦Tipo de Impressao ?  
MDT927    ¦03      ¦Imprimir votos ?
*/

If lSigaMdtps
	
	/* Perguntas
	01      ¦Cliente
	02      ¦Loja
	MDT927    ¦03      ¦Mandato CIPA ?
	MDT927    ¦04      ¦Tipo de Impressao ?
                      Imprimir Brancos/Nulos? 
							 Listar não votados?
	*/
	
	cPerg    :=  "MDT927PS  "
	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg)
		MdtCopyX1("MDT927","MDT927PS")
	Endif
	cCliMdtps := ""
	
	dbSelectArea("SX1")
	dbSetOrder(01)
	
	Dbseek(cPerg+"02")
	If AllTrim(SX1->X1_PERGUNT)	== STR0038 //"Tipo de Impressao ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "04"
		SX1->X1_VARIAVL := "mv_ch4"
		SX1->X1_VAR01   := "mv_par04"
		MsUnLock("SX1")
	Endif
	
	Dbseek(cPerg+"01")
	If AllTrim(SX1->X1_PERGUNT)	== STR0039 //"Mandato CIPA ?"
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
		SX1->X1_PERGUNT := STR0035  //"Cliente ?"
		SX1->X1_PERSPA  := STR0035
		SX1->X1_PERENG  := STR0035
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
		SX1->X1_PERGUNT := STR0036  //"Loja"
		SX1->X1_PERSPA  := STR0036
		SX1->X1_PERENG  := STR0036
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
	If lUPDMDT35
		dbSelectArea("SX1")
		dbSetOrder(1)
		If !dbSeek(cPerg+"05") 
			RecLock("SX1",.T.)
			SX1->X1_GRUPO   := cPerg
			SX1->X1_ORDEM   := "05"
			SX1->X1_PERGUNT := STR0044 //"Imprimir Brancos/Nulos?"
			SX1->X1_TAMANHO := 1
			SX1->X1_GSC     := "C"
			SX1->X1_VALID   := "NAOVAZIO()"
			SX1->X1_VAR01   := "mv_par05"
			SX1->X1_VARIAVL := "mv_ch5"
			SX1->X1_HELP    := "MDTR927_05"
			SX1->X1_TIPO    := "N"
			SX1->X1_DEF01   := STR0045 //"Sim"
			SX1->X1_DEF02   := STR0046 //"Nao"
			SX1->X1_PRESEL  := 2
			SX1->(MsUnLock()) 
			NgHelp("MDTR927_05",STR0047) //"Indica se os votos brancos e nulos serão impressos no relatório(Ata de Eleição CIPA)."
		ENDIF      
	Endif
	If !dbSeek(cPerg+"06") 
		RecLock("SX1",.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "06"
		SX1->X1_PERGUNT := STR0050 //"Listar não votados?"
		SX1->X1_TAMANHO := 1
		SX1->X1_GSC     := "C"
		SX1->X1_VALID   := "NAOVAZIO()"
		SX1->X1_VAR01   := "mv_par06"
		SX1->X1_VARIAVL := "mv_ch6"
		SX1->X1_HELP    := "MDT927_06"
		SX1->X1_TIPO    := "N"
		SX1->X1_DEF01   := STR0045 //"Sim"
		SX1->X1_DEF02   := STR0046 //"Nao"
		SX1->X1_PRESEL  := 2
		SX1->(MsUnLock()) 
		NgHelp("MDT927_06",STR0051) //"Indica se os votos brancos e nulos serão impressos no relatório(Ata de Eleição CIPA)."
	ENDIF      
Else
	dbSelectArea("SX1")
	dbSetOrder(01)
	If ValType(cCodMandato) == "C"
		If dbSeek(cPerg+"01")
			Reclock('SX1',.f.)
			SX1->X1_CNT01 := cCodMandato
			MsUnLock("SX1")
		Endif
	Endif
	If lUPDMDT35
		dbSelectArea("SX1")
		dbSetOrder(1)
		If !dbSeek(cPerg+"03") 
			RecLock("SX1",.T.)
			SX1->X1_GRUPO   := cPerg
			SX1->X1_ORDEM   := "03"
			SX1->X1_PERGUNT := STR0044 //"Imprimir votos Brancos/Nulos ?"
			SX1->X1_TAMANHO := 1
			SX1->X1_GSC     := "C"
			SX1->X1_VALID   := "NAOVAZIO()"
			SX1->X1_VAR01   := "mv_par03"
			SX1->X1_VARIAVL := "mv_ch3"
			SX1->X1_HELP    := "MDTR927_03"
			SX1->X1_TIPO    := "N"
			SX1->X1_DEF01   := STR0045 //"Sim"
			SX1->X1_DEF02   := STR0046 //"Nao"
			SX1->X1_PRESEL  := 2
			SX1->(MsUnLock()) 
			NgHelp("MDTR927_03",STR0047) //"Indica se os votos serão impressos no relatório(Ata de Eleição CIPA)."
		ENDIF      
	Endif
	If !dbSeek(cPerg+"04") 
		RecLock("SX1",.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "04"
		SX1->X1_PERGUNT := STR0050 //"Listar não votados?"
		SX1->X1_TAMANHO := 1
		SX1->X1_GSC     := "C"
		SX1->X1_VALID   := "NAOVAZIO()"
		SX1->X1_VAR01   := "mv_par04"
		SX1->X1_VARIAVL := "mv_ch4"
		SX1->X1_HELP    := "MDT927_04"
		SX1->X1_TIPO    := "N"
		SX1->X1_DEF01   := STR0045 //"Sim"
		SX1->X1_DEF02   := STR0046 //"Nao"
		SX1->X1_PRESEL  := 2
		SX1->(MsUnLock()) 
		NgHelp("MDT927_04",STR0051) //"Indica se os votos brancos e nulos serão impressos no relatório(Ata de Eleição CIPA)."
	EndIf      
Endif

If lImpEmail
	Pergunte(cPerg,.f.,titulo)
	Processa({|lEND| MDTA927IMP()},titulo+STR0037)  //" - Processando..."
Else
	If Pergunte(AllTrim(cPerg),.t.,titulo)
		Processa({|lEND| MDTA927IMP()},STR0002) //"Imprimindo..."
	Endif
Endif

RestArea(aArea)

//----------------------------------------------------------
// Devolve variaveis armazenadas (NGRIGHTCLICK)      
//----------------------------------------------------------
NGRETURNPRM(aNGBEGINPRM)

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MDTA927IMP
Funcao de impressao 

@author Denis Hyroshi de Souza
@since 09/10/2006
@return nil
/*/
//---------------------------------------------------------------------
Static Function MDTA927IMP()

Local nFor,nInd,nI, i
Local cTexto := Space(10)
Local aResp  := {}, nX := 0
Local aCandVt := {}

If !lImpEmail
	PRIVATE oPrint01    := TMSPrinter():New( OemToAnsi(titulo))
Endif
PRIVATE oFont12n  := TFont():New("VERDANA",12,12,,.T.,,,,.F.,.F.)
PRIVATE oFont11n  := TFont():New("VERDANA",11,11,,.T.,,,,.F.,.F.)
PRIVATE oFont12   := TFont():New("VERDANA",12,12,,.F.,,,,.F.,.F.)
PRIVATE oFont10   := TFont():New("VERDANA",10,10,,.F.,,,,.F.,.F.)
PRIVATE oFontCNEW := TFont():New("COURIER NEW",10,10,,.F.,,,,.F.,.F.)
PRIVATE l1st_page := .t. // Controla impressao da primeira pagina ou nao
Private nVtbranco, nVtnulo, nListar, lTk8Tippar
PRIVATE lUpdMdt48 := NGCADICBASE("TNN_CODORI","A","TNN",.F.)      
PRIVATE nIndice   := 0 
PRIVATE nIndPS    := NGRETORDEM("TNQ","TNQ_FILIAL+TNQ_CLIENT+TNQ_LOJA+TNQ_MANEXT+TNQ_MAT+DTOS(TNQ_DTSAID)",.T.)			
 
lTk8Tippar := NGCADICBASE("TK8_TIPPAR","D","TK8",.F.) //Verifica se existe o campo "TK8_TIPPAR" na base.

Lin := 200
oPrint01:SetPortrait() //retrato
oPrint01:Setup()

nContFun := 0
nPagina_ := 0

If lSigaMdtps

	dbSelectArea("TNN")
	dbSetOrder(3)  //TNN_FILIAL+TNN_CLIENT+TNN_LOJAC+TNN_MANDAT
	dbSeek(xFilial("TNN")+mv_par01+mv_par02+mv_par03)

	If lUpdExec
		DbSelectArea("TK8")
		DbSetOrder(3)
		If DbSeek(XFILIAL("TK8")+mv_par01+mv_par02+mv_par03)
			While !Eof() .And. xFilial("TK8") == TK8->TK8_FILIAL .And. MV_PAR03 == TK8->TK8_MANDAT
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
	
	oPrint01:StartPage()
	
	//------------------------------------------------------------------------------
   // Localização do Logo da Empresa
   If FindFunction("NGLocLogo")
	   oPrint01:SayBitMap(50,50,NGLocLogo(),250,50)
   EndIf
   //------------------------------------------------------------------------------
	
	oPrint01:Say(lin,400,STR0003,oFont12n) //"ATA DE ELEIÇÃO DOS REPRESENTANTES DOS EMPREGADOS CIPA"
	
	cMsgDiaEl := ""
	If !Empty(TNN->TNN_ELEICR)
		cMsgDiaEl += Strzero(Day(TNN->TNN_ELEICR),2)
	Endif
	cMsgDiaEl += STR0004 //" dias do mês "
	If !Empty(TNN->TNN_ELEICR)
		cMsgDiaEl += UPPER(MesExtenso(TNN->TNN_ELEICR))
	Endif
	cMsgDiaEl += STR0005 //" de "
	If !Empty(TNN->TNN_ELEICR)
		cMsgDiaEl += Strzero(Year(TNN->TNN_ELEICR),4)
	Endif
	
	lin += 200
	cTxt01 := STR0006+cMsgDiaEl+STR0007 //"Aos "###" no local designado no Edital de Convocação "

	If lUpdExec
		If Len(aResp) == 1
			cTxt01 += Alltrim(TNN->TNN_LOCAL)+STR0043+cTexto //" , com a presença do Senhor "
		Else
			cTxt01 += Alltrim(TNN->TNN_LOCAL)+STR0008+cTexto //" , com a presença dos Senhores "
		Endif
		cTxt01 += " " + STR0010+TNN->TNN_HORAIN //" instalou-se a mesa receptora e apuradora dos votos às "
	Else
		cTxt01 += Alltrim(TNN->TNN_LOCAL)+STR0008+cResp01+STR0009 //" , com a presença dos Senhores "###" e "
		cTxt01 += cResp02+STR0010+TNN->TNN_HORAIN //" instalou-se a mesa receptora e apuradora dos votos às "
	Endif
	
	cTxt01 += STR0011 //" horas, o(a) Sr.(a) Presidente da mesa declarou iniciados os trabalhos. Durante a votação, "
	cTxt01 += STR0012 //"verificaram-se as seguintes ocorrências: "
	
	cMensagem := cTxt01+TNN->TNN_OCORRE
	If Right(trim(cMensagem),1) <> "."
		cMensagem := trim(cMensagem)+"."
	Endif
	nLinhasMemo := MLCOUNT(cMensagem,80)
	For nInd := 1 To nLinhasMemo
		If nInd == 1
			oPrint01:Say(lin,400,MemoLine(cMensagem,80,nInd),oFont12)
		Else
			oPrint01:Say(lin,300,MemoLine(cMensagem,80,nInd),oFont12)
		Endif
		Somalinha()
	Next
	cTxtMsg := STR0040+TNN->TNN_HORAFI+STR0013 //" horas, o(a) Sr.(a) Presidente declarou encerrados os trabalhos de eleição, verificando-se" //"Às "
	oPrint01:Say(lin,300,cTxtMsg,oFont12)
	Somalinha()
	cTxtMsg := STR0014+Alltrim(Str(TNN->TNN_VOTOS,6))+; //"que compareceram "
												STR0015 //" empregados e passando-se à apuração, na presença de quantos"
	oPrint01:Say(lin,300,cTxtMsg,oFont12)
	Somalinha()
	cTxtMsg := STR0016 //"desejassem."
	oPrint01:Say(lin,300,cTxtMsg,oFont12)
	Somalinha(110)
	
	oPrint01:Say(lin,310,STR0017,oFont12) //"Após a apuração chegou-se ao seguinte resultado:"
	Somalinha(090)
	
	oPrint01:Box(lin,300,lin+140,2200)
	oPrint01:line(lin+70,300,lin+70,2200)
	oPrint01:Line(lin,1250,lin+140,1250)
	oPrint01:Line(lin+70,1000,lin+140,1000)
	oPrint01:Line(lin+70,1950,lin+140,1950)
	oPrint01:Say(lin+10,650,STR0018,oFont11n) //"Titulare(s)"
	oPrint01:Say(lin+10,1600,STR0019,oFont11n) //"Suplente(s)"
	oPrint01:Say(lin+80,600,STR0020,oFont11n) //"Nome"
	oPrint01:Say(lin+80,1050,STR0021,oFont11n) //"Votos"
	oPrint01:Say(lin+80,1550,STR0020,oFont11n) //"Nome"
	oPrint01:Say(lin+80,2000,STR0021,oFont11n) //"Votos"
	
	Somalinha(140)
	
	aSuplentes := {}
	aTitulares := {}
	aOutrosCan := {}
	
	dbSelectArea("TNO")
	dbSetOrder(4)  //TNO_FILIAL+TNO_CLIENT+TNO_LOJA+TNO_MANDAT+TNO_MAT+DTOS(TNO_DTCAND)
	dbSeek(xFilial("TNO")+Mv_par01+Mv_par02+Mv_par03)
	While !eof() .and. xFilial("TNO")+Mv_par01+Mv_par02+Mv_par03 == TNO_FILIAL+TNO_CLIENT+TNO_LOJA+TNO_MANDAT

		cFil1Tmp := cFilAnt
		If lFilMatCpo
			If !Empty(TNO->TNO_FILMAT)
				cFil1Tmp := TNO->TNO_FILMAT
			Endif
		Endif

		dbSelectArea("SRA")
		dbSetOrder(1)
		If !dbSeek(xFilial("SRA",cFil1Tmp)+TNO->TNO_MAT) .or. TNO->TNO_VOTOS <= 0
			dbSelectArea("TNO")
			dbSkip()
			Loop
		Endif
	
   	If lUpdMdt48
			cMandato :=	NgSeek("TNQ",Mv_par01,nIndPS,"TNQ_MANDAT")  
			If !Empty(cMandato)
				nIndice  := nIndPS
			EndIf     
		EndIf   
		dbSelectArea("TNQ")
		dbSetOrder(If(nIndice > 0,nIndice,8))  //TNQ_FILIAL+TNQ_CLIENT+TNQ_LOJA+TNQ_MANDAT+TNQ_MAT+DTOS(TNQ_DTSAID)
		If dbSeek(xFilial("TNQ")+Mv_par01+Mv_par02+Mv_par03+TNO->TNO_MAT)
			If TNQ->TNQ_TIPCOM == "1"
				aADD(aTitulares,{TNO->TNO_MAT,SRA->RA_NOME,TNO->TNO_VOTOS,dDataBase-SRA->RA_ADMISSA})
			Else
				aADD(aSuplentes,{TNO->TNO_MAT,SRA->RA_NOME,TNO->TNO_VOTOS,dDataBase-SRA->RA_ADMISSA})
			Endif
		Else
			aADD(aOutrosCan,{TNO->TNO_MAT,SRA->RA_NOME,TNO->TNO_VOTOS,dDataBase-SRA->RA_ADMISSA})
		Endif
	
		dbSelectArea("TNO")
		dbSkip()
	End
	
	//Ordenando pela quantidade de votos em ordem descrescente
	ASORT(aTitulares,,, { |x, y| Str(x[3],6)+Str(x[4],6) > Str(y[3],6)+Str(y[4],6) })
	ASORT(aSuplentes,,, { |x, y| Str(x[3],6)+Str(x[4],6) > Str(y[3],6)+Str(y[4],6) })
	ASORT(aOutrosCan,,, { |x, y| Str(x[3],6)+Str(x[4],6) > Str(y[3],6)+Str(y[4],6) })
	
	nAteFor := If( Len(aTitulares) > Len(aSuplentes) , Len(aTitulares) , Len(aSuplentes) )
	
	For nFor := 1 to nAteFor
		oPrint01:line(lin, 300,lin+60, 300)
		oPrint01:Line(lin,1000,lin+60,1000)
		oPrint01:Line(lin,1250,lin+60,1250)
		oPrint01:Line(lin,1950,lin+60,1950)
		oPrint01:line(lin,2200,lin+60,2200)
		oPrint01:line(lin+60,300,lin+60,2200)
		If Len(aTitulares) >= nFor
			oPrint01:Say(lin+08, 310,aTitulares[nFor,2],oFont10)
			oPrint01:Say(lin+08,1010,Str(aTitulares[nFor,3],6),oFontCNEW)
		Endif
		If Len(aSuplentes) >= nFor
			oPrint01:Say(lin+08,1260,aSuplentes[nFor,2],oFont10)
			oPrint01:Say(lin+08,1960,Str(aSuplentes[nFor,3],6),oFontCNEW)
		Endif
		Somalinha(60,.t.)
	Next nFor
	
	cVicePres := " "
	dbSelectArea("TNQ")
	dbSetOrder(8)  //TNQ_FILIAL+TNQ_CLIENT+TNQ_LOJA+TNQ_MANDAT+TNQ_MAT+DTOS(TNQ_DTSAID)
	dbSeek(xFilial("TNQ")+Mv_par01+Mv_par02+Mv_par03)
	While !eof() .and. xFilial("TNQ")+Mv_par01+Mv_par02+Mv_par03 == TNQ_FILIAL+TNQ_CLIENT+TNQ_LOJA+TNQ_MANDAT
		cFil1Tmp := cFilAnt
		If lFilMatCpo
			If !Empty(TNQ->TNQ_FILMAT)
				cFil1Tmp := TNQ->TNQ_FILMAT
			Endif
		Endif
		If TNQ->TNQ_INDFUN == "2"
			cVicePres := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNQ->TNQ_MAT,"RA_NOME"))+" "
			Exit
		Endif
		dbSelectArea("TNQ")
		dbSkip()
	End
	
	Somalinha(50)
	oPrint01:Say(lin,310,STR0022,oFont12) //"Após a classificação dos representantes dos empregados por ordem de votação, dos"
	Somalinha(70)
	oPrint01:Say(lin,310,STR0023+cVicePres,oFont12) //"titulares e suplentes, esses representantes elegeram o "
	Somalinha(70)
	oPrint01:Say(lin,310,STR0024,oFont12) //"para Vice-Presidente."
	Somalinha(110)
	oPrint01:Say(lin,310,STR0025,oFont12) //"Demais votados em ordem decrescente de votos:"
	Somalinha(090)
	
	oPrint01:Box(lin,300,lin+70,2200)
	oPrint01:Line(lin,1250,lin+70,1250)
	oPrint01:Line(lin,1000,lin+70,1000)
	oPrint01:Line(lin,1950,lin+70,1950)
	oPrint01:Say(lin+10,600,STR0020,oFont11n) //"Nome"
	oPrint01:Say(lin+10,1050,STR0021,oFont11n) //"Votos"
	oPrint01:Say(lin+10,1550,STR0020,oFont11n) //"Nome"
	oPrint01:Say(lin+10,2000,STR0021,oFont11n) //"Votos"
	
	Somalinha(70)
	
	nAteFor := Int(Len(aOutrosCan)/2)
	If (Len(aOutrosCan) % 2) == 1
		nAteFor++
	Endif
	
	For nFor := 1 to nAteFor
		nInd1 := (nFor*2)-1 //Coluna1
		nInd2 := (nFor*2)   //Coluna2
		oPrint01:line(lin, 300,lin+60, 300)
		oPrint01:Line(lin,1000,lin+60,1000)
		oPrint01:Line(lin,1250,lin+60,1250)
		oPrint01:Line(lin,1950,lin+60,1950)
		oPrint01:line(lin,2200,lin+60,2200)
		oPrint01:line(lin+60,300,lin+60,2200)
		If Len(aOutrosCan) >= nInd1
			oPrint01:Say(lin+08, 310,aOutrosCan[nInd1,2],oFont10)
			oPrint01:Say(lin+08,1010,Str(aOutrosCan[nInd1,3],6),oFontCNEW)
		Endif
		If Len(aOutrosCan) >= nInd2
			oPrint01:Say(lin+08,1260,aOutrosCan[nInd2,2],oFont10)
			oPrint01:Say(lin+08,1960,Str(aOutrosCan[nInd2,3],6),oFontCNEW)
		Endif
		Somalinha(60,.t.)
	Next nFor
	
 	nListar := mv_par06
 		 		
	If nListar == 1  
		Somalinha() 
		oPrint01:Say(lin,310,STR0052,oFont12) //"Candidatos sem voto:"
		Somalinha(090)
		
		oPrint01:Box(lin,300,lin+70,1250)
		oPrint01:Say(lin+10,600,STR0020,oFont11n) //"Nome"
		Somalinha(70)  
		
		dbSelectArea("TNO")
		dbSetOrder(4)  
		dbSeek(xFilial("TNO")+Mv_par01+Mv_par02+Mv_par03)
		While !eof() .and. xFilial("TNO")+Mv_par01+Mv_par02+Mv_par03 == TNO_FILIAL+TNO_CLIENT+TNO_LOJA+TNO_MANDAT
			If TNO->TNO_VOTOS <= 0
				dbSelectArea("SRA")
				dbSetOrder(1)
				If dbSeek(xFilial("SRA",cFil1Tmp)+TNO->TNO_MAT) 
	  				oPrint01:line(lin, 300,lin+60, 300)
					oPrint01:line(lin,1250,lin+60,1250)
					oPrint01:line(lin+60,300,lin+60,1250)
					oPrint01:Say(lin+08, 310,SRA->RA_NOME,oFont10)
					Somalinha(60,.t.)                    					
				Endif
			EndIf	
			dbSelectArea("TNO")	
			dbSkip()
		End
	EndIf	 

	cFilTmp := cFilAnt
	If lCpoFilFun
		If !Empty(TNN->TNN_FILSEC)
			cFilTmp := TNN->TNN_FILSEC
		Endif
	Endif
	cNomeSecr := Alltrim(Posicione("SRA",1,xFilial("SRA",cFilTmp)+TNN->TNN_SECRET,"RA_NOME"))+" "
	
	Somalinha(50)
	oPrint01:Say(lin,310,STR0026,oFont12) //"E, para constar, mandou o(a) Sr.(a) Presidente da mesa que fosse lavrada a presente Ata,"
	Somalinha(70)
	oPrint01:Say(lin,310,STR0027+cNomeSecr+STR0028,oFont12) //"por mim assinada, "###", pelos Membros da mesa e"
	Somalinha(70)
	oPrint01:Say(lin,310,STR0029,oFont12) //"pelos eleitos."
	Somalinha(70)
	
	nAddLi1 := 0
	nAddLi2 := 0
	If lin+560 > 3050
		Somalinha(9999)
	Else
		If lin+560 <= 2950
			nAddLi1 := 50
			nAddLi2 := 100
		Endif
	Endif
	
	oPrint01:Line(lin+140+nAddLi1,300,lin+140+nAddLi1,800)
	oPrint01:Say(lin+150+nAddLi1,370,STR0030,oFont10) //"Presidente da mesa"
	oPrint01:Line(lin+140+nAddLi1,1100,lin+140+nAddLi1,1600)
	oPrint01:Say(lin+150+nAddLi1,1180,STR0031,oFont10) //"Secretário da mesa"
	
	oPrint01:Say(lin+250+nAddLi1,300,STR0032,oFont10) //"Representantes dos Empregados:"
	
	oPrint01:Line(lin+550+nAddLi2,300,lin+550+nAddLi2,800)
	oPrint01:Say(lin+560+nAddLi2,490,STR0033,oFont10) //"Titular"
	oPrint01:Line(lin+550+nAddLi2,1100,lin+550+nAddLi2,1600)
	oPrint01:Say(lin+560+nAddLi2,1265,STR0034,oFont10) //"Suplente"
	
	oPrint01:EndPage()  
	
	If lImpEmail
		cDiretorio := AllTrim(GetMV("MV_RELT",," "))
		If EMPTY(cDiretorio)
			cDiretorio := "\"
		EndIf
		If Substr(cDiretorio,Len(cDiretorio),1) != "\"
			cDiretorio += "\"
		Endif
	
		cPrefixo := cDiretorio+"AtaEleicao"+Alltrim(Mv_par03)+"_"+DTOS(dDatabase)+"_"+STRZERO(HTOM(time()),4)
	
		If !oPrint01:SaveAllAsJPEG(cPrefixo,931,1330,150)
			MsgStop(STR0041,STR0042) //"Não foi possível gravar o relatório"###"AVISO"
			cAnexo01 := .f.
		EndIf
	
		// Varre o diretório e procura pelas páginas gravadas.
		aFiles := Directory( cPrefixo+"*.jpg" )
	
		// Monta um Vetor com o path e nome do arquivo em cada linha para passar via email
		cAnexo01 := ""
		For nI:= 1 to Len(aFiles)
			cAnexo01 += cDiretorio+aFiles[nI,1] + "; "
		Next nI
	Else
		If mv_par04 == 1
			oPrint01:Preview()
		Else
			oPrint01:Print()
		EndIf
	Endif		
		
Else

	dbSelectArea("TNN")
	dbSetOrder(1)
	dbSeek(xFilial("TNN")+mv_par01)
  
	If lUpdExec
		DbSelectArea("TK8")
		DbSetOrder(1)
		If DbSeek(XFILIAL("TK8")+mv_par01)
			While !Eof() .And. xFilial("TK8") == TK8->TK8_FILIAL .And. MV_PAR01 == TK8->TK8_MANDAT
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
	
	oPrint01:StartPage()
	
	//------------------------------------------------------------------------------
   // Localização do Logo da Empresa
   If FindFunction("NGLocLogo")
	   oPrint01:SayBitMap(50,50,NGLocLogo(),250,50)
   EndIf
   //------------------------------------------------------------------------------
	
	oPrint01:Say(lin,400,STR0003,oFont12n) //"ATA DE ELEIÇÃO DOS REPRESENTANTES DOS EMPREGADOS CIPA"
	
	cMsgDiaEl := ""
	If !Empty(TNN->TNN_ELEICR)
		cMsgDiaEl += Strzero(Day(TNN->TNN_ELEICR),2)
	Endif
	cMsgDiaEl += STR0004 //" dias do mês "
	If !Empty(TNN->TNN_ELEICR)
		cMsgDiaEl += UPPER(MesExtenso(TNN->TNN_ELEICR))
	Endif
	cMsgDiaEl += STR0005 //" de "
	If !Empty(TNN->TNN_ELEICR)
		cMsgDiaEl += Strzero(Year(TNN->TNN_ELEICR),4)
	Endif
	
	lin += 200
	cTxt01 := STR0006+cMsgDiaEl+STR0007 //"Aos "###" no local designado no Edital de Convocação "
	If lUpdExec
		If Len(aResp) == 1
			cTxt01 += Alltrim(TNN->TNN_LOCAL)+STR0043+cTexto //" , com a presença do Senhor "
		Else
			cTxt01 += Alltrim(TNN->TNN_LOCAL)+STR0008+cTexto //" , com a presença dos Senhores "
		Endif
		cTxt01 += " " + STR0010+TNN->TNN_HORAIN //" instalou-se a mesa receptora e apuradora dos votos às "
	Else
		cTxt01 += Alltrim(TNN->TNN_LOCAL)+STR0008+cResp01+STR0009 //" , com a presença dos Senhores "###" e "
		cTxt01 += cResp02+STR0010+TNN->TNN_HORAIN //" instalou-se a mesa receptora e apuradora dos votos às "
	Endif
	cTxt01 += STR0011 //" horas, o(a) Sr.(a) Presidente da mesa declarou iniciados os trabalhos. Durante a votação, "
	cTxt01 += STR0012 //"verificaram-se as seguintes ocorrências: "
	
	cMensagem := cTxt01+TNN->TNN_OCORRE
	If Right(trim(cMensagem),1) <> "."
		cMensagem := trim(cMensagem)+"."
	Endif
	nLinhasMemo := MLCOUNT(cMensagem,80)
	For nInd := 1 To nLinhasMemo
		If nInd == 1
			oPrint01:Say(lin,400,MemoLine(cMensagem,80,nInd),oFont12)
		Else
			oPrint01:Say(lin,300,MemoLine(cMensagem,80,nInd),oFont12)
		Endif
		Somalinha()
	Next
	cTxtMsg := STR0040+TNN->TNN_HORAFI+STR0013 //" horas, o(a) Sr.(a) Presidente declarou encerrados os trabalhos de eleição, verificando-se" //"Às "
	oPrint01:Say(lin,300,cTxtMsg,oFont12)
	Somalinha()
	cTxtMsg := STR0014+Alltrim(Str(TNN->TNN_VOTOS,6))+; //"que compareceram "
												STR0015 //" empregados e passando-se à apuração, na presença de quantos"
	oPrint01:Say(lin,300,cTxtMsg,oFont12)
	Somalinha()
	cTxtMsg := STR0016 //"desejassem."
	oPrint01:Say(lin,300,cTxtMsg,oFont12)
	Somalinha(110)
	
	oPrint01:Say(lin,310,STR0017,oFont12) //"Após a apuração chegou-se ao seguinte resultado:"
	Somalinha(090)
	
	oPrint01:Box(lin,300,lin+140,2200)
	oPrint01:line(lin+70,300,lin+70,2200)
	oPrint01:Line(lin,1250,lin+140,1250)
	oPrint01:Line(lin+70,1000,lin+140,1000)
	oPrint01:Line(lin+70,1950,lin+140,1950)
	oPrint01:Say(lin+10,650,STR0018,oFont11n) //"Titulare(s)"
	oPrint01:Say(lin+10,1600,STR0019,oFont11n) //"Suplente(s)"
	oPrint01:Say(lin+80,600,STR0020,oFont11n) //"Nome"
	oPrint01:Say(lin+80,1050,STR0021,oFont11n) //"Votos"
	oPrint01:Say(lin+80,1550,STR0020,oFont11n) //"Nome"
	oPrint01:Say(lin+80,2000,STR0021,oFont11n) //"Votos"
	
	Somalinha(140)
	
	aSuplentes := {}
	aTitulares := {}
	aOutrosCan := {}
	
	dbSelectArea("TNO")
	dbSetOrder(1)
	dbSeek(xFilial("TNO")+Mv_par01)
	While !eof() .and. xFilial("TNO")+Mv_par01 == TNO->(TNO_FILIAL+TNO_MANDAT)

		cFil1Tmp := cFilAnt
		If lFilMatCpo
			If !Empty(TNO->TNO_FILMAT)
				cFil1Tmp := TNO->TNO_FILMAT
			Endif
		Endif
	
		dbSelectArea("SRA")
		dbSetOrder(1)
		If !dbSeek(xFilial("SRA",cFil1Tmp)+TNO->TNO_MAT) .or. TNO->TNO_VOTOS <= 0
			dbSelectArea("TNO")
			dbSkip()
			Loop
		Endif
		If lUpdMdt48
			cMandato :=	NgSeek("TNQ",Mv_par01,4,"TNQ_MANDAT")  
			If !Empty(cMandato)
				nIndice  := 4
			EndIf     
		EndIf
		dbSelectArea("TNQ")
		cSeekTNQ := xFilial("TNQ")+Mv_par01+TNO->TNO_MAT
		If nIndTNQ > 0
			cSeekTNQ := xFilial("TNQ")+Mv_par01+cFil1Tmp+TNO->TNO_MAT
		Endif
		dbSetOrder(If(nIndice > 0,nIndice,If(nIndTNQ>0,nIndTNQ,1)))
		If dbSeek(cSeekTNQ)
			If TNQ->TNQ_TIPCOM == "1"
				aADD(aTitulares,{TNO->TNO_MAT,SRA->RA_NOME,TNO->TNO_VOTOS,dDataBase-SRA->RA_ADMISSA})
			Else
				aADD(aSuplentes,{TNO->TNO_MAT,SRA->RA_NOME,TNO->TNO_VOTOS,dDataBase-SRA->RA_ADMISSA})
			Endif
		Else
			aADD(aOutrosCan,{TNO->TNO_MAT,SRA->RA_NOME,TNO->TNO_VOTOS,dDataBase-SRA->RA_ADMISSA})
		Endif
	
		dbSelectArea("TNO")
		dbSkip()
	End
	
	//Ordenando pela quantidade de votos em ordem descrescente
	ASORT(aTitulares,,, { |x, y| Str(x[3],6)+Str(x[4],6) > Str(y[3],6)+Str(y[4],6) })
	ASORT(aSuplentes,,, { |x, y| Str(x[3],6)+Str(x[4],6) > Str(y[3],6)+Str(y[4],6) })
	ASORT(aOutrosCan,,, { |x, y| Str(x[3],6)+Str(x[4],6) > Str(y[3],6)+Str(y[4],6) })
	
	nAteFor := If( Len(aTitulares) > Len(aSuplentes) , Len(aTitulares) , Len(aSuplentes) )
	
	For nFor := 1 to nAteFor
		oPrint01:line(lin, 300,lin+60, 300)
		oPrint01:Line(lin,1000,lin+60,1000)
		oPrint01:Line(lin,1250,lin+60,1250)
		oPrint01:Line(lin,1950,lin+60,1950)
		oPrint01:line(lin,2200,lin+60,2200)
		oPrint01:line(lin+60,300,lin+60,2200)
		If Len(aTitulares) >= nFor
			oPrint01:Say(lin+08, 310,aTitulares[nFor,2],oFont10)
			oPrint01:Say(lin+08,1010,Str(aTitulares[nFor,3],6),oFontCNEW)
		Endif
		If Len(aSuplentes) >= nFor
			oPrint01:Say(lin+08,1260,aSuplentes[nFor,2],oFont10)
			oPrint01:Say(lin+08,1960,Str(aSuplentes[nFor,3],6),oFontCNEW)
		Endif
		Somalinha(60,.t.)
	Next nFor
	
	cVicePres := " "
	dbSelectArea("TNQ")
	dbSetOrder(1)
	dbSeek(xFilial("TNQ")+Mv_par01)
	While !eof() .and. xFilial("TNQ")+Mv_par01 == TNQ_FILIAL+TNQ_MANDAT
		cFil1Tmp := cFilAnt
		If lFilMatCpo
			If !Empty(TNQ->TNQ_FILMAT)
				cFil1Tmp := TNQ->TNQ_FILMAT
			Endif
		Endif
		If TNQ->TNQ_INDFUN == "2"
			cVicePres := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNQ->TNQ_MAT,"RA_NOME"))+" "
			Exit
		Endif
		dbSelectArea("TNQ")
		dbSkip()
	End
	
	Somalinha(50)
	oPrint01:Say(lin,310,STR0022,oFont12) //"Após a classificação dos representantes dos empregados por ordem de votação, dos"
	Somalinha(70)
	oPrint01:Say(lin,310,STR0023+cVicePres,oFont12) //"titulares e suplentes, esses representantes elegeram o "
	Somalinha(70)
	oPrint01:Say(lin,310,STR0024,oFont12) //"para Vice-Presidente."
	Somalinha(110)
	oPrint01:Say(lin,310,STR0025,oFont12) //"Demais votados em ordem decrescente de votos:"
	Somalinha(090)
	
	oPrint01:Box(lin,300,lin+70,2200)
	oPrint01:Line(lin,1250,lin+70,1250)
	oPrint01:Line(lin,1000,lin+70,1000)
	oPrint01:Line(lin,1950,lin+70,1950)
	oPrint01:Say(lin+10,600,STR0020,oFont11n) //"Nome"
	oPrint01:Say(lin+10,1050,STR0021,oFont11n) //"Votos"
	oPrint01:Say(lin+10,1550,STR0020,oFont11n) //"Nome"
	oPrint01:Say(lin+10,2000,STR0021,oFont11n) //"Votos"
	
	Somalinha(70)
	
	nAteFor := Int(Len(aOutrosCan)/2)
	If (Len(aOutrosCan) % 2) == 1
		nAteFor++
	Endif
	
	For nFor := 1 to nAteFor
		nInd1 := (nFor*2)-1 //Coluna1
		nInd2 := (nFor*2)   //Coluna2
		oPrint01:line(lin, 300,lin+60, 300)
		oPrint01:Line(lin,1000,lin+60,1000)
		oPrint01:Line(lin,1250,lin+60,1250)
		oPrint01:Line(lin,1950,lin+60,1950)
		oPrint01:line(lin,2200,lin+60,2200)
		oPrint01:line(lin+60,300,lin+60,2200)
		If Len(aOutrosCan) >= nInd1
			oPrint01:Say(lin+08, 310,aOutrosCan[nInd1,2],oFont10)
			oPrint01:Say(lin+08,1010,Str(aOutrosCan[nInd1,3],6),oFontCNEW)
		Endif
		If Len(aOutrosCan) >= nInd2
			oPrint01:Say(lin+08,1260,aOutrosCan[nInd2,2],oFont10)
			oPrint01:Say(lin+08,1960,Str(aOutrosCan[nInd2,3],6),oFontCNEW)
		Endif
		Somalinha(60,.t.)
	Next nFor
	
	nListar := mv_par04
 		
	If nListar == 1  
		Somalinha() 
		oPrint01:Say(lin,310,STR0052,oFont12) //"Candidatos sem voto:"
		Somalinha(090)
		
		oPrint01:Box(lin,300,lin+70,1250)
		oPrint01:Say(lin+10,600,STR0020,oFont11n) //"Nome"
		Somalinha(70)  
		dbSelectArea("TNO")
		dbSetOrder(1)
		dbSeek(xFilial("TNO")+Mv_par01)
		While !eof() .and. xFilial("TNO")+Mv_par01 == TNO_FILIAL+TNO_MANDAT	 
			If TNO->TNO_VOTOS <= 0
				dbSelectArea("SRA")
				dbSetOrder(1)
				If dbSeek(xFilial("SRA",cFil1Tmp)+TNO->TNO_MAT) 
	  				aAdd(aCandVt,SRA->RA_NOME)	                   					
				Endif
			EndIf	
			dbSelectArea("TNO")	
			dbSkip()
		End
	EndIf	 
 
   aSort(aCandVt,,,{|x,y| x < y })
   For nX := 1 To Len(aCandVt)
		oPrint01:line(lin, 300,lin+60, 300)
		oPrint01:line(lin,1250,lin+60,1250)
		oPrint01:line(lin+60,300,lin+60,1250)
		oPrint01:Say(lin+08, 310,aCandVt[nX],oFont10)
		Somalinha(60,.t.)
	Next nX 
	cFilTmp := cFilAnt
	If lCpoFilFun
		If !Empty(TNN->TNN_FILSEC)
			cFilTmp := TNN->TNN_FILSEC
		Endif
	Endif
	cNomeSecr := Alltrim(Posicione("SRA",1,xFilial("SRA",cFilTmp)+TNN->TNN_SECRET,"RA_NOME"))+" "
   
   If lUPDMDT35  
		dbSelectArea("TNN")
  		dbSetOrder(1)
 		dbSeek(xFilial("TNN")+mv_par01) 
 		If lSigaMdtPs
 			nTeste := mv_par05
 		Else
	 		nTeste := mv_par03
		Endif
		If nTeste == 1
      	If !Empty(TNN->TNN_VTBRAN)
				nVtbranco := TNN->TNN_VTBRAN
			ElseIf Empty(nVtbranco)
				nVtbranco := 0
			Endif
			If !Empty(TNN->TNN_VTNULO)
				nVtnulo := TNN->TNN_VTNULO
			ElseIf Empty(nVtnulo)
				nVtnulo := 0 	
			Endif 
			
		  	Somalinha(090)
			oPrint01:Box(lin,300,lin+70,1000)
		  	oPrint01:Line(lin,650,lin+70,650)
			oPrint01:Say(lin+10,320,STR0048,oFont11n) //"Votos Brancos"
			oPrint01:Say(lin+10,700,STR0049,oFont11n) //"Votos Nulos"
			Somalinha(70) 
		  	oPrint01:line(lin, 300,lin+60, 300)
			oPrint01:Line(lin,1000,lin+60,1000)
			oPrint01:Line(lin,650,lin+60,650)
			oPrint01:line(lin+60,300,lin+60,1000)    
					
			oPrint01:Say(lin+08,350,Str(nVtbranco,6),oFontCNEW)
			oPrint01:Say(lin+08,730,Str(nVtnulo,6),oFontCNEW)
		  //oPrint01:Say(lin+08,310,Str(aOutrosCan[nInd1,3],6),oFontCNEW)
			
		Somalinha(60,.t.)
						
		Endif
	Endif		
	
	Somalinha(090)
	//Somalinha(50)
	oPrint01:Say(lin,310,STR0026,oFont12) //"E, para constar, mandou o(a) Sr.(a) Presidente da mesa que fosse lavrada a presente Ata,"
	Somalinha(70)
	oPrint01:Say(lin,310,STR0027+cNomeSecr+STR0028,oFont12) //"por mim assinada, "###", pelos Membros da mesa e"
	Somalinha(70)
	oPrint01:Say(lin,310,STR0029,oFont12) //"pelos eleitos."
	Somalinha(70)
	
	nAddLi1 := 0
	nAddLi2 := 0
	If lin+560 > 3050
		Somalinha(9999)
	Else
		If lin+560 <= 2950
			nAddLi1 := 50
			nAddLi2 := 100
		Endif
	Endif
	
	oPrint01:Line(lin+140+nAddLi1,300,lin+140+nAddLi1,800)
	oPrint01:Say(lin+150+nAddLi1,370,STR0030,oFont10) //"Presidente da mesa"
	oPrint01:Line(lin+140+nAddLi1,1100,lin+140+nAddLi1,1600)
	oPrint01:Say(lin+150+nAddLi1,1180,STR0031,oFont10) //"Secretário da mesa"
	
	oPrint01:Say(lin+250+nAddLi1,300,STR0032,oFont10) //"Representantes dos Empregados:"
	
	oPrint01:Line(lin+550+nAddLi2,300,lin+550+nAddLi2,800)
	oPrint01:Say(lin+560+nAddLi2,490,STR0033,oFont10) //"Titular"
	oPrint01:Line(lin+550+nAddLi2,1100,lin+550+nAddLi2,1600)
	oPrint01:Say(lin+560+nAddLi2,1265,STR0034,oFont10) //"Suplente"
	
	oPrint01:EndPage()
	
	If lImpEmail
		cDiretorio := AllTrim(GetMV("MV_RELT",," "))
		If EMPTY(cDiretorio)
			cDiretorio := "\"
		EndIf
		If Substr(cDiretorio,Len(cDiretorio),1) != "\"
			cDiretorio += "\"
		Endif
	
		cPrefixo := cDiretorio+"AtaEleicao"+Alltrim(Mv_par01)+"_"+DTOS(dDatabase)+"_"+STRZERO(HTOM(time()),4)
	
		If !oPrint01:SaveAllAsJPEG(cPrefixo,931,1330,150)
			MsgStop(STR0041,STR0042) //"Não foi possível gravar o relatório"###"AVISO"
			cAnexo01 := .f.
		EndIf
	
		// Varre o diretório e procura pelas páginas gravadas.
		aFiles := Directory( cPrefixo+"*.jpg" )
	
		// Monta um Vetor com o path e nome do arquivo em cada linha para passar via email
		cAnexo01 := ""
		For nI:= 1 to Len(aFiles)
			cAnexo01 += cDiretorio+aFiles[nI,1] + "; "
		Next nI
	Else
		If mv_par02 == 1
			oPrint01:Preview()
		Else
			oPrint01:Print()
		EndIf
	Endif	
	
Endif	     

Return NIL

//---------------------------------------------------------------------
/*/{Protheus.doc} Somalinha
Funcao de somar linha   

@param _li - Linha posicionada. 
@param _Tabela - Verifica quebra de linha.

@author Denis Hyroshi de Souza
@since 09/10/2006
@return 
/*/
//---------------------------------------------------------------------
Static Function Somalinha(_li,_Tabela)

If _li != nil
	lin += _li
Else         
	lin += 70
Endif

If lin > 3100
	oPrint01:EndPage()

	oPrint01:StartPage()
	
	lin := 200
	oPrint01:Say(lin,500,STR0003,oFont12n) //"ATA DE ELEIÇÃO DOS REPRESENTANTES DOS EMPREGADOS CIPA"
	lin := 400
	If _Tabela
		oPrint01:line(lin,300,lin,2200)
		Somalinha(70)
	Endif
Endif

Return
