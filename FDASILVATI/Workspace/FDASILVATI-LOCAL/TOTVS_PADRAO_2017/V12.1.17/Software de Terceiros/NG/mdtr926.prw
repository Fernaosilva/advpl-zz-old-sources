#INCLUDE "MDTR926.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 2 //Versao do fonte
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
PRIVATE cPerg    := If(!lSigaMdtPS,"MDT926    ","MDT926PS  ")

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

/*-------------------------------
//PADRÃO							|
Mandato CIPA ?					|
Listar formulario ?				|
Qtas linhas para assinatura ?	|
Tipo de Impressao ?				|
|									|
//PRESTADOR						|
Cliente ?							|
Loja								|
Mandato CIPA ?					|
Listar formulario ?				|
Qtas linhas para assinatura ?	|
Tipo de Impressao ?				|	
---------------------------------*/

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
   oPrint:SayBitMap(50,50,NGLocLogo(),250,50)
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