#INCLUDE "MDTR928.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 7 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³MDTR928   ³ Autor ³ Denis Hyroshi de Souza ³ Data ³01/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Ata de Instalacao e Posse da CIPA                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTR928(cCodMandato,lImp,cCliente,cLoja,lUsaPt)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea := GetArea()
Default lImp := .f.
Default lUsaPt := .T.
Private lImpEmail := lImp  

lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

PRIVATE nomeprog := "MDTR928"
PRIVATE titulo   := STR0001 //"Ata de Instalacao e Posse da CIPA"
PRIVATE cPerg    := "MDT928    "
Private lCpoFilFun := If(	NGCADICBASE("TNN_FILPSE","A","TNN",.F.) .and. ;
							NGCADICBASE("TNN_FILSSE","A","TNN",.F.) , .t. , .f. )

Private lFilMatCpo := If( NGCADICBASE("TNQ_FILMAT","A","TNQ",.F.) , .t. , .f. )

If ExistBlock("MDTA111R") .and. lUsaPt
	//Verifica se a rotina de eventos foi chamada
	aParam := {}
	aAdd(aParam, {"C"})//Tipo do Evento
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

/*
MDT928    ¦01      ¦Mandato CIPA ?
MDT928    ¦02      ¦Tipo de Impressao ?
*/

If lSigaMdtps

	/* Perguntas
			   01      ¦Cliente ?
			   02      ¦Loja     
	MDT928    ¦03      ¦Mandato CIPA ?
	MDT928    ¦04      ¦Tipo de Impressao ?        	
	*/

	cPerg    :=  "MDT928PS  "
	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg)
		MdtCopyX1("MDT928","MDT928PS")
	Endif

    cCliMdtps := ""
   
	dbSelectArea("SX1")
	dbSetOrder(01)	

	Dbseek(cPerg+"02")
	If AllTrim(SX1->X1_PERGUNT)	== STR0041 //"Tipo de Impressao ?"
		RecLock("SX1",.F.)	
		SX1->X1_ORDEM   := "04"
		SX1->X1_VARIAVL := "mv_ch4"
		SX1->X1_VAR01   := "mv_par04"				
		MsUnLock("SX1")
	Endif			
	
	Dbseek(cPerg+"01")
	If AllTrim(SX1->X1_PERGUNT)	== STR0042 //"Mandato CIPA ?"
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
	   SX1->X1_PERGUNT := STR0038  //"Cliente ?"
	   SX1->X1_PERSPA  := STR0038  
	   SX1->X1_PERENG  := STR0038  	   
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
	   SX1->X1_PERGUNT := STR0039  //"Loja"
	   SX1->X1_PERSPA  := STR0039  
	   SX1->X1_PERENG  := STR0039  	   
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

If lImpEmail
	Pergunte(cPerg,.f.,titulo)
	Processa({|lEND| MDTA928IMP()},titulo+STR0040)  //" - Processando..."
Else
	If Pergunte(cPerg,.t.,titulo)
		Processa({|lEND| MDTA928IMP()},STR0002) //"Imprimindo..."
	Endif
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
±±³Fun‡Æo    ³MDTA928IMP³ Autor ³ Denis Hyroshi de Souza ³ Data ³09/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Funcao de impressao                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MDTA928IMP()

Local nFor,nInd,nI
Local nCon := 0
Local aCipTit := {} 
Local aCipSup := {} 
Local aCipVer := {} 

If !lImpEmail
	PRIVATE oPrint02  := TMSPrinter():New( OemToAnsi(titulo))
Endif
PRIVATE oFont12n  := TFont():New("VERDANA",12,12,,.T.,,,,.F.,.F.)
PRIVATE oFont11n  := TFont():New("VERDANA",11,11,,.T.,,,,.F.,.F.)
PRIVATE oFont12   := TFont():New("VERDANA",12,12,,.F.,,,,.F.,.F.)
PRIVATE oFont10   := TFont():New("VERDANA",10,10,,.F.,,,,.F.,.F.)
PRIVATE oFontCNEW := TFont():New("COURIER NEW",10,10,,.F.,,,,.F.,.F.)
PRIVATE l1st_page := .t. // Controla impressao da primeira pagina ou nao

Lin := 200
oPrint02:SetPortrait() //retrato
If !lImpEmail
	oPrint02:Setup()
Endif

nContFun := 0
nPagina_ := 0

If lSigaMdtps

	dbSelectArea("TNN")
	dbSetOrder(3)  //TNN_FILIAL+TNN_CLIENT+TNN_LOJAC+TNN_MANDAT
	dbSeek(xFilial("TNN")+mv_par01+mv_par02+mv_par03)
		
	//cResp01 := Alltrim(Posicione("SRA",1,xFilial("SRA")+TNN->TNN_MATRE1,"RA_NOME"))+" "
	//cResp02 := Alltrim(Posicione("SRA",1,xFilial("SRA")+TNN->TNN_MATRE2,"RA_NOME"))+" "
	
	oPrint02:StartPage()
	
	//------------------------------------------------------------------------------
   // Localização do Logo da Empresa
   If FindFunction("NGLocLogo")
	   oPrint02:SayBitMap(50,50,NGLocLogo(),250,50)
   EndIf
   //------------------------------------------------------------------------------
	
	oPrint02:Say(lin,700,STR0003,oFont12n) //"ATA DE INSTALAÇÃO E POSSE DA CIPA"
	
	cMsgDiaEl := ""
	If !Empty(TNN->TNN_POSSE)
		cMsgDiaEl += Strzero(Day(TNN->TNN_POSSE),2)
	Endif
	cMsgDiaEl += STR0004 //" dias do mês "
	If !Empty(TNN->TNN_POSSE)
		cMsgDiaEl += UPPER(MesExtenso(TNN->TNN_POSSE))
	Endif
	cMsgDiaEl += STR0005 //" de "
	If !Empty(TNN->TNN_POSSE)
		cMsgDiaEl += Strzero(Year(TNN->TNN_POSSE),4)
	Endif
	
	//Presidente Sessao de Posse CIPA
	cFil1Tmp := cFilAnt
	cFil2Tmp := cFilAnt
	If lCpoFilFun
		If !Empty(TNN->TNN_FILPSE)
			cFil1Tmp := TNN->TNN_FILPSE
		Endif
		If !Empty(TNN->TNN_FILSSE)
			cFil2Tmp := TNN->TNN_FILSSE
		Endif
	Endif
	cPreSessao := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNN->TNN_PRESES,"RA_NOME"))
	//Secretario Sessao de Posse CIPA
	cSecSessao := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil2Tmp)+TNN->TNN_SECSES,"RA_NOME"))
	
	lin += 200
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+mv_par01+mv_par02)
	
	cTxt01 := STR0006+cMsgDiaEl+STR0007+Alltrim(SA1->A1_NOME)+STR0008 //"Aos "###" na Empresa "###" nesta cidade, "
	cTxt01 += STR0009 //"presente(s) o/a(s) Senhor/Senhora(es/s) Diretor/Diretora(es/s) da Empresa, bem como os demais presentes, conforme Livro "
	cTxt01 += STR0010 //"de Presença, reuniram-se para Instalação e Posse da Cipa desta Empresa, conforme o estabelecido "
	cTxt01 += STR0011+cPreSessao+STR0012 //"pela portaria n° 3214/78. O(A) Senhor(a) "###" representante da Empresa e Presidente da Sessão, "
	cTxt01 += STR0013+cSecSessao+STR0014 //"tendo convidado a mim, "###" para Secretário da mesma, declarou "
	cTxt01 += STR0015 //"abertos os trabalhos, lembrando a todos os objetivos da Reunião, quais sejam: Instalação e "
	cTxt01 += STR0016 //"Posse dos componentes da CIPA. Continuando, declarou instalada a Comissão e empossados os "
	cTxt01 += STR0017 //"Representantes do Empregador:"
	
	cMensagem   := cTxt01
	nLinhasMemo := MLCOUNT(cMensagem,80)
	For nInd := 1 To nLinhasMemo
		If nInd == 1
			oPrint02:Say(lin,400,MemoLine(cMensagem,80,nInd),oFont12)
		Else
			oPrint02:Say(lin,300,MemoLine(cMensagem,80,nInd),oFont12)
		Endif
		Somalinha()
	Next
	Somalinha(40)
	
	oPrint02:Box(lin,300,lin+70,2200)
	oPrint02:Line(lin,1250,lin+70,1250)
	oPrint02:Say(lin+10,650,STR0018,oFont11n) //"Titulares"
	oPrint02:Say(lin+10,1600,STR0019,oFont11n) //"Suplentes"
	
	Somalinha(70)
	
	aTitEmpresa := {}
	aTitFuncion := {}
	aSupEmpresa := {}
	aSupFuncion := {}
	
	dbSelectArea("TNQ")
	dbSetOrder(4)  //TNQ_FILIAL+TNQ_CLIENT+TNQ_LOJA+TNQ_MANDAT+TNQ_MAT+DTOS(TNQ_DTSAID)
	dbSeek(xFilial("TNQ")+Mv_par01+MV_PAR02+MV_PAR03)
	While !eof() .and. xFilial("TNQ")+Mv_par01+MV_PAR02+MV_PAR03 == TNQ_FILIAL+TNQ_CLIENT+TNQ_LOJA+TNQ_MANDAT

		cFil1Tmp := cFilAnt
		If lFilMatCpo
			If !Empty(TNQ->TNQ_FILMAT)
				cFil1Tmp := TNQ->TNQ_FILMAT
			Endif
		Endif

		dbSelectArea("SRA")
		dbSetOrder(1)
		If dbSeek(xFilial("SRA",cFil1Tmp)+TNQ->TNQ_MAT)
	
			If TNQ->TNQ_TIPCOM == "1"
				If TNQ->TNQ_INDICA == "1"
					aADD(aTitEmpresa,SRA->RA_NOME)
				Else
					aADD(aTitFuncion,SRA->RA_NOME)
				Endif
			Else
				If TNQ->TNQ_INDICA == "1"
					aADD(aSupEmpresa,SRA->RA_NOME)
				Else
					aADD(aSupFuncion,SRA->RA_NOME)
				Endif
			Endif
	
		Endif
	
		dbSelectArea("TNQ")
		dbSkip()
	End
	
	//Ordenando pelo nome
	ASORT(aTitEmpresa,,, { |x, y| x > y })
	ASORT(aSupEmpresa,,, { |x, y| x > y })
	
	nAteFor := If( Len(aTitEmpresa) > Len(aSupEmpresa) , Len(aTitEmpresa) , Len(aSupEmpresa) )
	
	For nFor := 1 to nAteFor
		oPrint02:line(lin, 300,lin+60, 300)
		oPrint02:Line(lin,1250,lin+60,1250)
		oPrint02:line(lin,2200,lin+60,2200)
		oPrint02:line(lin+60,300,lin+60,2200)
		If Len(aTitEmpresa) >= nFor
			oPrint02:Say(lin+08, 310,aTitEmpresa[nFor],oFont10)
		Endif
		If Len(aSupEmpresa) >= nFor
			oPrint02:Say(lin+08,1260,aSupEmpresa[nFor],oFont10)
		Endif
		Somalinha(60,.t.)
	Next nFor
	
	Somalinha(50)
	oPrint02:Say(lin,310,STR0020,oFont12) //"Da mesma forma declarou empossados os Representantes eleitos pelos Empregados:"
	Somalinha(090)
	
	oPrint02:Box(lin,300,lin+70,2200)
	oPrint02:Line(lin,1250,lin+70,1250)
	oPrint02:Say(lin+10,650,STR0018,oFont11n) //"Titulares"
	oPrint02:Say(lin+10,1600,STR0019,oFont11n) //"Suplentes"
	
	Somalinha(70)
	//Ordenando pelo nome
	ASORT(aTitFuncion,,, { |x, y| x > y })
	ASORT(aSupFuncion,,, { |x, y| x > y })
	
	nAteFor := If( Len(aTitFuncion) > Len(aSupFuncion) , Len(aTitFuncion) , Len(aSupFuncion) )
	
	For nFor := 1 to nAteFor
		oPrint02:line(lin, 300,lin+60, 300)
		oPrint02:Line(lin,1250,lin+60,1250)
		oPrint02:line(lin,2200,lin+60,2200)
		oPrint02:line(lin+60,300,lin+60,2200)
		If Len(aTitFuncion) >= nFor
			oPrint02:Say(lin+08, 310,aTitFuncion[nFor],oFont10)
		Endif
		If Len(aSupFuncion) >= nFor
			oPrint02:Say(lin+08,1260,aSupFuncion[nFor],oFont10)
		Endif
		Somalinha(60,.t.)
	Next nFor
	
	Somalinha(50)
	
	cViceCIPA := "" //Vice-Presidente CIPA
	cPresCIPA := "" //Presidente CIPA
	cSecrCIPA := "" //Secretario CIPA
	cSubsCIPA := "" //Substituto Secretario CIPA
	
	dbSelectArea("TNQ")
	dbSetOrder(4)  //TNQ_FILIAL+TNQ_CLIENT+TNQ_LOJA+TNQ_MANDAT+TNQ_MAT+DTOS(TNQ_DTSAID)	
	dbSeek(xFilial("TNQ")+Mv_par01+MV_PAR02+MV_PAR03)
	While !eof() .and. xFilial("TNQ")+Mv_par01+MV_PAR02+MV_PAR03 == TNQ_FILIAL+TNQ_CLIENT+TNQ_LOJA+TNQ_MANDAT	

		cFil1Tmp := cFilAnt
		If lFilMatCpo
			If !Empty(TNQ->TNQ_FILMAT)
				cFil1Tmp := TNQ->TNQ_FILMAT
			Endif
		Endif

		If TNQ->TNQ_INDFUN == "1" .and. Empty(cPresCIPA)
			cPresCIPA := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNQ->TNQ_MAT,"RA_NOME"))
		Endif
		If TNQ->TNQ_INDFUN == "2" .and. Empty(cViceCIPA)
			cViceCIPA := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNQ->TNQ_MAT,"RA_NOME"))
		Endif
		If TNQ->TNQ_INDFUN == "3" .and. Empty(cSecrCIPA)
			cSecrCIPA := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNQ->TNQ_MAT,"RA_NOME"))
		Endif
		If TNQ->TNQ_INDFUN == "4" .and. Empty(cSubsCIPA)
			cSubsCIPA := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNQ->TNQ_MAT,"RA_NOME"))
		Endif
		dbSelectArea("TNQ")
		dbSkip()
	End
	
	cTxt01 := STR0021+cPresCIPA+STR0022 //"A seguir, foi designado para Presidente da CIPA o(a) Senhor(a) "###", tendo sido escolhido "
	cTxt01 += STR0023+cViceCIPA+STR0024 //"entre os Representantes eleitos dos Empregados o(a) Senhor(a) "###" para Vice-Presidente. "
	cTxt01 += STR0025 //"Os Representantes do Empregador e dos Empregados, em comum acordo, escolheram "
	cTxt01 += STR0026+cSecrCIPA+STR0027 //"também o(a) Senhor(a) "###" para Secretário da CIPA, sendo seu substituto o(a) Senhor(a) "
	cTxt01 += cSubsCIPA+STR0028 //". Nada mais havendo para tratar, o Presidente da Sessão deu por encerrada a reunião, "
	cTxt01 += STR0029 //"lembrando a todos que o período da gestão da CIPA ora instalada será de 01 (um) ano, "
	cTxt01 += STR0030 //"a contar da presente data. E, para constar, lavrou-se a presente Ata que, lida e "
	cTxt01 += STR0031 //"aprovada, vai assinada por mim, Secretário, pelo Presidente da Sessão e por todos os "
	cTxt01 += STR0032 //"Representantes eleitos e/ou designados, inclusive os Suplentes."
	
	cMensagem   := cTxt01
	nLinhasMemo := MLCOUNT(cMensagem,80)
	For nInd := 1 To nLinhasMemo
		If nInd == 1
			oPrint02:Say(lin,400,MemoLine(cMensagem,80,nInd),oFont12)
		Else
			oPrint02:Say(lin,300,MemoLine(cMensagem,80,nInd),oFont12)
		Endif
		Somalinha()
	Next
	
	Somalinha(200)
	
	oPrint02:Line(lin,300,lin,1000)
	oPrint02:Say(lin+10,450,STR0033,oFont10) //"Presidente da Sessão"
	oPrint02:Line(lin,1500,lin,2200)
	oPrint02:Say(lin+10,1650,STR0034,oFont10) //"Secretário da Sessão"
	
	Somalinha(100)
	
	nAteFor := If( Len(aTitFuncion)+Len(aTitEmpresa) > Len(aSupFuncion)+Len(aSupEmpresa) , ;
				   Len(aTitFuncion)+Len(aTitEmpresa) , Len(aSupFuncion)+Len(aSupEmpresa) )
	
	oPrint02:Say(lin,550,STR0018,oFont12) //"Titulares"
	oPrint02:Say(lin,1750,STR0019,oFont12) //"Suplentes"
	Somalinha(60)
	
	For nInd := 1 to nAteFor
		Somalinha(80)
		oPrint02:Line(lin,300,lin,1000)
		oPrint02:Line(lin,1500,lin,2200)
	Next nInd
	
	Somalinha(150)
	oPrint02:Line(lin,300,lin,1000)
	oPrint02:Line(lin,1500,lin,2200)
	oPrint02:Say(lin+10,550,STR0035,oFont10) //"Secretário"
	oPrint02:Say(lin+10,1650,STR0036,oFont10) //"Secretário Substituto"
	
	oPrint02:EndPage()
	
	If lImpEmail
		cDiretorio := AllTrim(GetNewPar("MV_RELT"," "))
		If EMPTY(cDiretorio)
			cDiretorio := "\"
		EndIf
		If Substr(cDiretorio,Len(cDiretorio),1) != "\"
			cDiretorio += "\"
		Endif
	
		cPrefixo := cDiretorio+"AtaPosse"+Alltrim(Mv_par03)+"_"+DTOS(dDatabase)+"_"+STRZERO(HTOM(time()),4)
	
		If !oPrint02:SaveAllAsJPEG(cPrefixo,931,1330,150)
			MsgStop(STR0043,STR0044) //"Não foi possível gravar o relatório"###"AVISO"
			cAnexo02 := .t.
		EndIf
	
		// Varre o diretório e procura pelas páginas gravadas.
		aFiles := Directory( cPrefixo+"*.jpg" )
	
		// Monta um Vetor com o path e nome do arquivo em cada linha para passar via email
		cAnexo02 := ""
		For nI:= 1 to Len(aFiles)
			cAnexo02 += cDiretorio+aFiles[nI,1] + "; "
		Next nI
	Else
		If mv_par04 == 1
			oPrint02:Preview()
		Else
			oPrint02:Print()
		EndIf
	Endif		

Else

	dbSelectArea("TNN")
	dbSetOrder(1)
	dbSeek(xFilial("TNN")+mv_par01)
	//cResp01 := Alltrim(Posicione("SRA",1,xFilial("SRA")+TNN->TNN_MATRE1,"RA_NOME"))+" "
	//cResp02 := Alltrim(Posicione("SRA",1,xFilial("SRA")+TNN->TNN_MATRE2,"RA_NOME"))+" "
	
	oPrint02:StartPage()
	
	//------------------------------------------------------------------------------
   // Localização do Logo da Empresa
   If FindFunction("NGLocLogo")
	   oPrint02:SayBitMap(50,50,NGLocLogo(),250,50)
   EndIf
   //------------------------------------------------------------------------------
	
	oPrint02:Say(lin,700,STR0003,oFont12n) //"ATA DE INSTALAÇÃO E POSSE DA CIPA"
	
	cMsgDiaEl := ""
	If !Empty(TNN->TNN_POSSE)
		cMsgDiaEl += Strzero(Day(TNN->TNN_POSSE),2)
	Endif
	cMsgDiaEl += STR0004 //" dias do mês "
	If !Empty(TNN->TNN_POSSE)
		cMsgDiaEl += UPPER(MesExtenso(TNN->TNN_POSSE))
	Endif
	cMsgDiaEl += STR0005 //" de "
	If !Empty(TNN->TNN_POSSE)
		cMsgDiaEl += Strzero(Year(TNN->TNN_POSSE),4)
	Endif
	
	//Presidente Sessao de Posse CIPA
	cFil1Tmp := cFilAnt
	cFil2Tmp := cFilAnt
	If lCpoFilFun
		If !Empty(TNN->TNN_FILPSE)
			cFil1Tmp := TNN->TNN_FILPSE
		Endif
		If !Empty(TNN->TNN_FILSSE)
			cFil2Tmp := TNN->TNN_FILSSE
		Endif
	Endif
	cPreSessao := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNN->TNN_PRESES,"RA_NOME"))
	//Secretario Sessao de Posse CIPA
	cSecSessao := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil2Tmp)+TNN->TNN_SECSES,"RA_NOME"))
	
	lin += 200
	cTxt01 := STR0006+cMsgDiaEl+STR0007+Alltrim(SM0->M0_NOMECOM)+STR0008 //"Aos "###" na Empresa "###" nesta cidade, "
	cTxt01 += STR0009 //"presente(s) o/a(s) Senhor/Senhora(es/s) Diretor/Diretora(es/s) da Empresa, bem como os demais presentes, conforme Livro "
	cTxt01 += STR0010 //"de Presença, reuniram-se para Instalação e Posse da Cipa desta Empresa, conforme o estabelecido "
	cTxt01 += STR0011+cPreSessao+STR0012 //"pela portaria n° 3214/78. O(A) Senhor(a) "###" representante da Empresa e Presidente da Sessão, "
	cTxt01 += STR0013+cSecSessao+STR0014 //"tendo convidado a mim, "###" para Secretário da mesma, declarou "
	cTxt01 += STR0015 //"abertos os trabalhos, lembrando a todos os objetivos da Reunião, quais sejam: Instalação e "
	cTxt01 += STR0016 //"Posse dos componentes da CIPA. Continuando, declarou instalada a Comissão e empossados os "
	cTxt01 += STR0017 //"Representantes do Empregador:"
	
	cMensagem   := cTxt01
	nLinhasMemo := MLCOUNT(cMensagem,80)
	For nInd := 1 To nLinhasMemo
		If nInd == 1
			oPrint02:Say(lin,400,MemoLine(cMensagem,80,nInd),oFont12)
		Else
			oPrint02:Say(lin,300,MemoLine(cMensagem,80,nInd),oFont12)
		Endif
		Somalinha()
	Next
	Somalinha(40)
	
	oPrint02:Box(lin,300,lin+70,2200)
	oPrint02:Line(lin,1250,lin+70,1250)
	oPrint02:Say(lin+10,650,STR0018,oFont11n) //"Titulares"
	oPrint02:Say(lin+10,1600,STR0019,oFont11n) //"Suplentes"
	
	Somalinha(70)
	
	aTitEmpresa := {}
	aTitFuncion := {}
	aSupEmpresa := {}
	aSupFuncion := {}
	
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

		dbSelectArea("SRA")
		dbSetOrder(1)
		If dbSeek(xFilial("SRA",cFil1Tmp)+TNQ->TNQ_MAT)
	
			If TNQ->TNQ_TIPCOM == "1"
				If TNQ->TNQ_INDICA == "1"
					aADD(aTitEmpresa,SRA->RA_NOME)
				Else
					aADD(aTitFuncion,SRA->RA_NOME)
				Endif
				aADD(aCipTit,SRA->RA_NOME) //Componentes Titulares da CIPA
			Else
				If TNQ->TNQ_INDICA == "1"
					aADD(aSupEmpresa,SRA->RA_NOME)
				Else
					aADD(aSupFuncion,SRA->RA_NOME)
				Endif
				aADD(aCipSup,SRA->RA_NOME) //Componentes Substitutos da CIPA
			Endif
		Endif
	
		dbSelectArea("TNQ")
		dbSkip()
	End
	
	//Ordenando pelo nome
	ASORT(aTitEmpresa,,, { |x, y| x > y })
	ASORT(aSupEmpresa,,, { |x, y| x > y })
	
	nAteFor := If( Len(aTitEmpresa) > Len(aSupEmpresa) , Len(aTitEmpresa) , Len(aSupEmpresa) )
	
	For nFor := 1 to nAteFor
		oPrint02:line(lin, 300,lin+60, 300)
		oPrint02:Line(lin,1250,lin+60,1250)
		oPrint02:line(lin,2200,lin+60,2200)
		oPrint02:line(lin+60,300,lin+60,2200)
		If Len(aTitEmpresa) >= nFor
			oPrint02:Say(lin+08, 310,aTitEmpresa[nFor],oFont10)
		Endif
		If Len(aSupEmpresa) >= nFor
			oPrint02:Say(lin+08,1260,aSupEmpresa[nFor],oFont10)
		Endif
		Somalinha(60,.t.)
	Next nFor
	
	Somalinha(50)
	oPrint02:Say(lin,310,STR0020,oFont12) //"Da mesma forma declarou empossados os Representantes eleitos pelos Empregados:"
	Somalinha(090)
	
	oPrint02:Box(lin,300,lin+70,2200)
	oPrint02:Line(lin,1250,lin+70,1250)
	oPrint02:Say(lin+10,650,STR0018,oFont11n) //"Titulares"
	oPrint02:Say(lin+10,1600,STR0019,oFont11n) //"Suplentes"
	
	Somalinha(70)
	//Ordenando pelo nome
	ASORT(aTitFuncion,,, { |x, y| x > y })
	ASORT(aSupFuncion,,, { |x, y| x > y })
	
	nAteFor := If( Len(aTitFuncion) > Len(aSupFuncion) , Len(aTitFuncion) , Len(aSupFuncion) )
	
	For nFor := 1 to nAteFor
		oPrint02:line(lin, 300,lin+60, 300)
		oPrint02:Line(lin,1250,lin+60,1250)
		oPrint02:line(lin,2200,lin+60,2200)
		oPrint02:line(lin+60,300,lin+60,2200)
		If Len(aTitFuncion) >= nFor
			oPrint02:Say(lin+08, 310,aTitFuncion[nFor],oFont10)
		Endif
		If Len(aSupFuncion) >= nFor
			oPrint02:Say(lin+08,1260,aSupFuncion[nFor],oFont10)
		Endif
		Somalinha(60,.t.)
	Next nFor
	
	Somalinha(50)
	
	cViceCIPA := "" //Vice-Presidente CIPA
	cPresCIPA := "" //Presidente CIPA
	cSecrCIPA := "" //Secretario CIPA
	cSubsCIPA := "" //Substituto Secretario CIPA
	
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
		If TNQ->TNQ_INDFUN == "1" .and. Empty(cPresCIPA)
			cPresCIPA := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNQ->TNQ_MAT,"RA_NOME"))
		Endif
		If TNQ->TNQ_INDFUN == "2" .and. Empty(cViceCIPA)
			cViceCIPA := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNQ->TNQ_MAT,"RA_NOME"))
		Endif
		If TNQ->TNQ_INDFUN == "3" .and. Empty(cSecrCIPA)
			cSecrCIPA := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNQ->TNQ_MAT,"RA_NOME"))
		Endif
		If TNQ->TNQ_INDFUN == "4" .and. Empty(cSubsCIPA)
			cSubsCIPA := Alltrim(Posicione("SRA",1,xFilial("SRA",cFil1Tmp)+TNQ->TNQ_MAT,"RA_NOME"))
		Endif
		dbSelectArea("TNQ")
		dbSkip()
	End
	
	cTxt01 := STR0021+cPresCIPA+STR0022 //"A seguir, foi designado para Presidente da CIPA o(a) Senhor(a) "###", tendo sido escolhido "
	cTxt01 += STR0023+cViceCIPA+STR0024 //"entre os Representantes eleitos dos Empregados o(a) Senhor(a) "###" para Vice-Presidente. "
	cTxt01 += STR0025 //"Os Representantes do Empregador e dos Empregados, em comum acordo, escolheram "
	cTxt01 += STR0026+cSecrCIPA+STR0027 //"também o(a) Senhor(a) "###" para Secretário da CIPA, sendo seu substituto o(a) Senhor(a) "
	cTxt01 += cSubsCIPA+STR0028 //". Nada mais havendo para tratar, o Presidente da Sessão deu por encerrada a reunião, "
	cTxt01 += STR0029 //"lembrando a todos que o período da gestão da CIPA ora instalada será de 01 (um) ano, "
	cTxt01 += STR0030 //"a contar da presente data. E, para constar, lavrou-se a presente Ata que, lida e "
	cTxt01 += STR0031 //"aprovada, vai assinada por mim, Secretário, pelo Presidente da Sessão e por todos os "
	cTxt01 += STR0032 //"Representantes eleitos e/ou designados, inclusive os Suplentes."
	
	cMensagem   := cTxt01
	nLinhasMemo := MLCOUNT(cMensagem,80)
	For nInd := 1 To nLinhasMemo
		If nInd == 1
			oPrint02:Say(lin,400,MemoLine(cMensagem,80,nInd),oFont12)
		Else
			oPrint02:Say(lin,300,MemoLine(cMensagem,80,nInd),oFont12)
		Endif
		Somalinha()
	Next
	
	Somalinha(200)
	
	oPrint02:Line(lin,300,lin,1000)
	oPrint02:Say(lin+10,300,STR0033,oFont10) //"Presidente da Sessão"
	oPrint02:Line(lin,1500,lin,2200)
	oPrint02:Say(lin+10,1500,STR0034,oFont10) //"Secretário da Sessão"
	Somalinha(50)
	oPrint02:Say(lin+10,300,cPreSessao,oFont10) //Nome Presidente da Sessão
	oPrint02:Say(lin+10,1500,cSecSessao,oFont10) //Nome Secretário da Sessão
	
	Somalinha(10)
	
	nAteFor := If( Len(aTitFuncion)+Len(aTitEmpresa) > Len(aSupFuncion)+Len(aSupEmpresa) , ;
				   Len(aTitFuncion)+Len(aTitEmpresa) , Len(aSupFuncion)+Len(aSupEmpresa) )
	
	//Ordenando pelo nome
	ASORT(aCipTit,,, { |x, y| x > y })
	ASORT(aCipSup,,, { |x, y| x > y })
	
	If !Empty(cSecrCIPA)
		aADD(aCipVer,{aCipTit,cSecrCIPA})
		aADD(aCipVer,{aCipSup,cSecrCIPA})
	EndIf
	If !Empty(cSubsCIPA)
		aADD(aCipVer,{aCipTit,cSubsCIPA})
		aADD(aCipVer,{aCipSup,cSubsCIPA})
	EndIf
	
	For nCon := 1 To Len(aCipVer)
		nCip := aSCAN(aCipVer[nCon,1],{|x| Alltrim(x) == Alltrim(aCipVer[nCon,2]) })
		If nCip > 0
			aDel( aCipVer[nCon,1],nCip)
			aSize( aCipVer[nCon,1], Len( aCipVer[nCon,1] )-1)
		EndIf
	Next nCon

	For nInd := 1 to nAteFor
		If ( lin + 250 )  > 3100 //Caso seja quebra de página
			Somalinha(250)
		Else
			Somalinha(200)
		EndIf
		oPrint02:Line(lin,300,lin,1000)
		oPrint02:Line(lin,1500,lin,2200)
		Somalinha(10)
		If Len(aCipTit) >= nInd
			oPrint02:Say(lin+10,300,STR0045,oFont10) //'Titular'
			oPrint02:Say(lin+50,300,aCipTit[ nInd ],oFont10)
		EndIf
		If Len(aCipSup) >= nInd 
			oPrint02:Say(lin+10,1500,STR0046,oFont10)//'Suplente'
			oPrint02:Say(lin+50,1500,aCipSup[ nInd ],oFont10)
		EndIf
		If Len(aCipTit) <= nInd .And. Len(aCipSup) <= nInd 
			Exit
		EndIf
	Next nInd
	
	If ( lin + 210 )  > 3100 //Caso seja quebra de página
		Somalinha(210)
	Else
		Somalinha(200)
	EndIf
	oPrint02:Line(lin,300,lin,1000)
	oPrint02:Line(lin,1500,lin,2200)
	oPrint02:Say(lin+10,300,STR0035,oFont10) //"Secretário"
	oPrint02:Say(lin+10,1500,STR0036,oFont10) //"Secretário Substituto"
	Somalinha(50)
	oPrint02:Say(lin+10,300,cSecrCIPA,oFont10) //"Nome Secretário"
	oPrint02:Say(lin+10,1500,cSubsCIPA,oFont10) //"Nome Secretário Substituto"
	
	oPrint02:EndPage()
	
	If lImpEmail
		cDiretorio := AllTrim(GetNewPar("MV_RELT"," "))
		If EMPTY(cDiretorio)
			cDiretorio := "\"
		EndIf
		If Substr(cDiretorio,Len(cDiretorio),1) != "\"
			cDiretorio += "\"
		Endif
	
		cPrefixo := cDiretorio+"AtaPosse"+Alltrim(Mv_par01)+"_"+DTOS(dDatabase)+"_"+STRZERO(HTOM(time()),4)
	
		If !oPrint02:SaveAllAsJPEG(cPrefixo,931,1330,150)
			MsgStop(STR0043,STR0044) //"Não foi possível gravar o relatório"###"AVISO"
			cAnexo02 := .t.
		EndIf
	
		// Varre o diretório e procura pelas páginas gravadas.
		aFiles := Directory( cPrefixo+"*.jpg" )
	
		// Monta um Vetor com o path e nome do arquivo em cada linha para passar via email
		cAnexo02 := ""
		For nI:= 1 to Len(aFiles)
			cAnexo02 += cDiretorio+aFiles[nI,1] + "; "
		Next nI
	Else
		If mv_par02 == 1
			oPrint02:Preview()
		Else
			oPrint02:Print()
		EndIf
	Endif	

Endif

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³Somalinha ³ Autor ³ Denis Hyroshi de Souza ³ Data ³09/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Funcao de somar linha                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Somalinha(_li,_Tabela)

If _li != nil
	lin += _li
Else         
	lin += 70
Endif

If lin > 3100
	oPrint02:EndPage()

	oPrint02:StartPage()
	
	lin := 200
	oPrint02:Say(lin,500,STR0037,oFont12n) //"ATA DE ELEIÇÃO DOS REPRESENTANTES DOS EMPREGADOS CIPA"
	lin := 400
	If _Tabela
		oPrint02:line(lin,300,lin,2200)
		Somalinha(70)
	Endif
Endif

Return
