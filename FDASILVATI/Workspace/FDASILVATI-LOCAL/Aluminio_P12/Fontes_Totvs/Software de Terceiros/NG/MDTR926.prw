#INCLUDE "MDTR926.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 6 //Versao do fonte  
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³MDTR926   ³ Autor ³ Denis Hyroshi de Souza ³ Data ³09/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Impressao da folha de comprovante de votacao CIPA            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTR926(cCodMandato,cCliente,cLoja)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea := GetArea()
lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

PRIVATE nomeprog := "MDTR926"
PRIVATE titulo   := STR0001 //"Comprovante de Votacao CIPA"
PRIVATE cPerg    := "MDT926    "

If ExistBlock("MDTA111R")
	//Verifica se a rotina de eventos foi chamada
	aParam := {}
	aAdd(aParam, {"7-3"})//Tipo do Evento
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
MDT926    ¦01      ¦Mandato CIPA ?
MDT926    ¦02      ¦Listar formulßrio ?
MDT926    ¦03      ¦Qtas linhas para assinatura ?
MDT926    ¦04      ¦Tipo de Impressao ?
*/

If lSigaMdtps

	/*
	           01       Cliente ?
	           02       Loja
	MDT926    ¦03      ¦Mandato CIPA ?
	MDT926    ¦04      ¦Listar formulßrio ?
	MDT926    ¦05      ¦Qtas linhas para assinatura ?
	MDT926    ¦06      ¦Tipo de Impressao ?
	*/

	cPerg    :=  "MDT926PS  "
	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg)
		MdtCopyX1("MDT926","MDT926PS")
	Endif

    cCliMdtps := ""
   
	dbSelectArea("SX1")
	dbSetOrder(01)	         

	Dbseek(cPerg+"04")
	If AllTrim(SX1->X1_PERGUNT)	== STR0008 //"Tipo de Impressao ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "06"
		SX1->X1_VARIAVL := "mv_ch6"
		SX1->X1_VAR01   := "mv_par06"
		MsUnLock("SX1")
	Endif             	
	
	Dbseek(cPerg+"03")
	If AllTrim(SX1->X1_PERGUNT)	== STR0009 //"Qtas linhas para assinatura ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "05"
		SX1->X1_VARIAVL := "mv_ch5"
		SX1->X1_VAR01   := "mv_par05"
		SX1->X1_VALID   := "Positivo(mv_par05)"
		MsUnLock("SX1")
	Endif             	
	
	Dbseek(cPerg+"02")
	If AllTrim(SX1->X1_PERGUNT)	== STR0010 //"Listar formulário ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "04"
		SX1->X1_VARIAVL := "mv_ch4"
		SX1->X1_VAR01   := "mv_par04"
		MsUnLock("SX1")
	Endif             
	
	Dbseek(cPerg+"01")
	If AllTrim(SX1->X1_PERGUNT)	== STR0011 //"Mandato CIPA ?"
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
	//Altera o titulo da pergunta 
	If dbSeek(cPerg+"03") .And. Alltrim(SX1->X1_PERGUNT) <> Alltrim(STR0009)
		Reclock('SX1',.f.)   
		SX1->X1_PERGUNT := STR0009
		MsUnLock("SX1")
	Endif  
	If Dbseek(cPerg+"04") .AND. AllTrim(SX1->X1_PERGUNT) <> STR0008//"Tipo de Impressão ?"
		Reclock('SX1',.F.)
		X1_PERGUNT := STR0008
		SX1->(MsUnLock())  
	Endif

Endif   

If Pergunte(cPerg,.t.)
	Processa({|lEND| MDTA926IMP()},STR0002) //"Imprimindo..."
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
±±³Fun‡Æo    ³MDTA926IMP³ Autor ³ Denis Hyroshi de Souza ³ Data ³09/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Funcao de impressao                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MDTA926IMP()

Local nInd
Local nSizeCli := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))
Local nSizeLoj := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))

PRIVATE oPrint  := TMSPrinter():New( OemToAnsi(titulo))
PRIVATE oFont12n := TFont():New("VERDANA",12,12,,.T.,,,,.F.,.F.)
PRIVATE oFont12	:= TFont():New("VERDANA",12,12,,.F.,,,,.F.,.F.)
PRIVATE oFontCNEW := TFont():New("COURIER NEW",10,10,,.F.,,,,.F.,.F.)
PRIVATE l1st_page := .t. // Controla impressao da primeira pagina ou nao

Lin := 4000
oPrint:SetPortrait() //retrato
oPrint:Setup()

nContFun := 0
nPagina_ := 0

If lSigaMdtps

	dbSelectArea("TNN")
	dbSetOrder(3)  //TNN_FILIAL+TNN_CLIENT+TNN_LOJAC+TNN_MANDAT
	dbSeek(xFilial("TNN")+mv_par01+mv_par02+mv_par03)
	
	If Mv_par04 == 1 //Se imprimir formulario com o nome dos funcionarios
	
		dbSelectArea("SRA")
		dbSetOrder(3)
		Set Filter To xFilial("SRA") == SRA->RA_FILIAL .AND. SubStr(SRA->RA_CC,1,nSizeCli+nSizeLoj) == MV_PAR01+MV_PAR02 .AND.; 
					  !(SRA->RA_SITFOLH == "D" .or. !Empty(SRA->RA_DEMISSA)) .And.;
					  !(SRA->RA_CATFUNC == 'A' .Or. SRA->RA_CATFUNC == 'E' .Or. SRA->RA_CATFUNC == 'G')  // Verifica se o funcionario nao eh autonomo ou estagiario.
		dbGoTop()
		While !eof()
			
			nContFun++
			Somalinha()
	
			// Linhas Verticais
			oPrint:Line(lin,200,lin+70,200) 
			oPrint:Line(lin,350,lin+70,350)
			oPrint:Line(lin,1550,lin+70,1550)
			oPrint:Line(lin,2300,lin+70,2300)
	
			// Linhas Horizontais
			oPrint:Line(lin+70,200,lin+70,2300)
	
			oPrint:Say(lin+10,210,Str(nContFun,6),oFontCNEW)
			oPrint:Say(lin+10,380,SRA->RA_NOME,oFont12)
	
			dbSelectArea("SRA")
			dbSkip()
		End 
		
		dbSelectArea("SRA")
		Set Filter To
		
	Else // Se imprimir formulario em branco
		For nInd := 1 To Mv_par05
			Somalinha()
			
			// Linhas Verticais
			oPrint:Line(lin,200,lin+70,200) 
			oPrint:Line(lin,350,lin+70,350)
			oPrint:Line(lin,1550,lin+70,1550)
			oPrint:Line(lin,2300,lin+70,2300)
			
			// Linhas Horizontais
			oPrint:Line(lin+70,200,lin+70,2300)
			
			oPrint:Say(lin+10,210,Str(nInd,6),oFontCNEW)
		Next nInd
	Endif
	
	If !l1st_page
		oPrint:EndPage()
	Endif   
	
	If mv_par06 == 1
		oPrint:Preview()
	Else
		oPrint:Print()
	EndIf		
		
Else

	dbSelectArea("TNN")
	dbSetOrder(1)
	dbSeek(xFilial("TNN")+mv_par01)
	
	If Mv_par02 == 1 //Se imprimir formulario com o nome dos funcionarios
	
		dbSelectArea("SRA")
		dbSetOrder(3)
		dbSeek(xFilial("SRA"))
		While !eof() .and. xFilial("SRA") == SRA->RA_FILIAL
		
			If SRA->RA_SITFOLH == "D" .or. !Empty(SRA->RA_DEMISSA)
				dbSkip()
				Loop
			EndIf
			
			// Verifica se o funcionario nao eh autonomo ou estagiario. Isto e feito atraves 
			// do campo RA_CATFUNC que utiliza consulta generica 28 (Tipo de Reminuracao)			
			If	SRA->RA_CATFUNC == 'A' .Or.;			// Autonomo
				SRA->RA_CATFUNC == 'E' .Or.;			// Estagiario Mensalista
				SRA->RA_CATFUNC == 'G'					// Estagiario Horista
				dbSkip()
				Loop
			EndIf
	
		   nContFun++
			Somalinha()
	
			// Linhas Verticais
			oPrint:Line(lin,200,lin+70,200) 
			oPrint:Line(lin,350,lin+70,350)
			oPrint:Line(lin,1550,lin+70,1550)
			oPrint:Line(lin,2300,lin+70,2300)
	
			// Linhas Horizontais
			oPrint:Line(lin+70,200,lin+70,2300)
	
			oPrint:Say(lin+10,210,Str(nContFun,6),oFontCNEW)
			oPrint:Say(lin+10,380,SRA->RA_NOME,oFont12)
	
			dbSelectArea("SRA")
			dbSkip()
		End
	Else // Se imprimir formulario em branco
		For nInd := 1 To Mv_par03
			Somalinha()
			
			// Linhas Verticais
			oPrint:Line(lin,200,lin+70,200) 
			oPrint:Line(lin,350,lin+70,350)
			oPrint:Line(lin,1550,lin+70,1550)
			oPrint:Line(lin,2300,lin+70,2300)
			
			// Linhas Horizontais
			oPrint:Line(lin+70,200,lin+70,2300)
			
			oPrint:Say(lin+10,210,Str(nInd,6),oFontCNEW)
		Next nInd
	Endif
	
	If !l1st_page
		oPrint:EndPage()
	Endif
	
	If mv_par04 == 1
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
±±³Fun‡Æo    ³Somalinha ³ Autor ³ Denis Hyroshi de Souza ³ Data ³09/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Funcao de somar linha                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Somalinha()
lin += 70

If lin > 3100
	If !l1st_page
		oPrint:EndPage()
	Endif
	l1st_page := .f.
	
	oPrint:StartPage()
	
	//------------------------------------------------------------------------------
   // Localização do Logo da Empresa
   If FindFunction("NGLocLogo")
	   oPrint:SayBitMap(50,50,NGLocLogo(),250,50)
   EndIf
   //------------------------------------------------------------------------------
	
	lin := 150
	nPagina_ ++

	cTitTxt := STR0003+StrZero(Year(TNN->TNN_DTINIC),4) //"FOLHA DE VOTAÇÃO - CIPA GESTÃO "
	If Year(TNN->TNN_DTINIC) <> Year(TNN->TNN_DTTERM)
		cTitTxt += "/"+Substr(StrZero(Year(TNN->TNN_DTTERM),4),3,2)
	Else
		cTitTxt += Space(5)
	Endif
	cTitTxt := PadR(cTitTxt,42)
	oPrint:Say(lin,750,cTitTxt,oFont12n)
	
	lin += 120
	
	oPrint:Box(lin,200,lin+70,2300)
	oPrint:Line(lin,350,lin+70,350)
	oPrint:Line(lin,1550,lin+70,1550)
	
	oPrint:Say(lin+10,800,STR0004,oFont12n) //"Funcionário"
	oPrint:Say(lin+10,1750,STR0005,oFont12n) //"Assinatura"
	
	lin += 70
Endif

Return
