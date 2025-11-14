#INCLUDE "MDTR920.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 2 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³MDTR920   ³ Autor ³ Denis Hyroshi de Souza³ Data ³16/10/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Edital de convocacao para inscrição do mandato CIPA          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTR920(cCodMandato,cCliente,cLoja)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea := GetArea()
lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

PRIVATE nomeprog := "MDTR920"
PRIVATE titulo   := STR0001 //"Edital de Convocação para Inscrição nas Eleições CIPA"
PRIVATE cPerg    := If(!lSigaMdtPS,"MDT920    ","MDT920PS  ")

If ExistBlock("MDTA111R")
	//Verifica se a rotina de eventos foi chamada
	aParam := {}
	aAdd(aParam, {"2"})//Tipo do Evento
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

If lSigaMdtps
    cCliMdtps := ""
Endif

/*----------------------------------
/PADRÃO								|
|  Mandato CIPA ?						|
|  Local Inscricao ?					|
|  Data Inicio das Inscricoes ?		|
|  Data Termino das Inscrições ?	|
|  Quantas copias ?					|
|  Tipo de Impressao ? 				|
|  										|
//PRESTADOR							|
|  Cliente ?							|
|  Loja								|
|  Mandato CIPA ?						|
|  Local Inscricao ?					|
|  Data Inicio das Inscricoes ?		|
|  Data Termino das Inscrições ?	|
|  Quantas copias ?					|
|  Tipo de Impressao ? 				|
-----------------------------------*/

If Pergunte(cPerg,.t.)
	Processa({|lEND| MDTA920IMP()},STR0002) //"Imprimindo..."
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
±±³Fun‡Æo    ³MDTA920IMP³ Autor ³ Denis Hyroshi de Souza ³ Data ³09/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Funcao de impressao                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MDTA920IMP()

Local nInd//,LinhaCor

PRIVATE oPrint    := TMSPrinter():New( OemToAnsi(titulo))
PRIVATE oFont12n  := TFont():New("VERDANA",12,12,,.T.,,,,.F.,.F.)
PRIVATE oFont12   := TFont():New("VERDANA",12,12,,.F.,,,,.F.,.F.)
PRIVATE oFont10   := TFont():New("VERDANA",10,10,,.F.,,,,.F.,.F.)
PRIVATE oFontCNEW := TFont():New("COURIER NEW",10,10,,.F.,,,,.F.,.F.)
PRIVATE l1st_page := .t. // Controla impressao da primeira pagina ou nao

Lin := 300
oPrint:SetPortrait() //retrato
oPrint:Setup()

nContFun := 0
nPagina_ := 0

If lSigaMdtps

	dbSelectArea("TNN")
	dbSetOrder(3)  //TNN_FILIAL+TNN_CLIENT+TNN_LOJAC+TNN_MANDAT
	dbSeek(xFilial("TNN")+mv_par01+mv_par02+mv_par03)
		
	For nInd := 1 To Mv_par07
	
		oPrint:StartPage()
		//------------------------------------------------------------------------------
	   // Localização do Logo da Empresa
		oPrint:SayBitMap(50,50,NGLocLogo(),250,50)
   	//------------------------------------------------------------------------------
		oPrint:Say(lin,200,NGSeek('SA1',TNN->(TNN_CLIENT+TNN_LOJAC),1,'SA1->A1_NOME'),oFont12n) //Nome do cliente
		oPrint:Say(lin+200,300,STR0003,oFont12n) //"CONVOCAÇÃO PARA AS INSCRIÇÕES DOS CANDIDATOS A REPRESENTANTES"
		oPrint:Say(lin+300,900,STR0004,oFont12n) //"DOS EMPREGADOS NA CIPA"
	
		cTxtData := StrZero(Year(TNN->TNN_DTINIC),4)
		If Year(TNN->TNN_DTINIC) <> Year(TNN->TNN_DTTERM)
			cTxtData += " / "+StrZero(Year(TNN->TNN_DTTERM),4)
		Endif
		
		cTxt01 := STR0005 //"Convocamos a todos os colaboradores interessados em candidatar-se aos cargos de"
		cTxt02 := STR0006 //"representantes, titulares e suplentes, da Comissão Interna de Prevenção de Acidentes - "
		cTxt03 := STR0007+cTxtData+STR0008 //"CIPA, gestão "###", a efetivarem suas inscrições junto aos membros da Comissão "
		cTxt04 := STR0009+Alltrim(Mv_par04)+STR0010 //"Eleitoral que se encontra instalada no local "###", no período"
		cTxt05 := STR0020+DTOC(Mv_par05)+STR0021+DTOC(Mv_par06)+"." //"de "###" à "
		
		oPrint:Say(970,400,cTxt01,oFont12)
		oPrint:Say(1040,300,cTxt02,oFont12)
		oPrint:Say(1110,300,cTxt03,oFont12)
		oPrint:Say(1180,300,cTxt04,oFont12)
		oPrint:Say(1250,300,cTxt05,oFont12)
		
		cCidade  := Alltrim(SM0->M0_CIDCOB)
		cCidade  += ", "+Strzero(Day(dDataBase),2)+STR0022 //" de "
		cCidade  += UPPER(MesExtenso(dDataBase))+STR0022 //" de "
		cCidade  += Strzero(Year(dDataBase),4)	
		
		If Len(cCidade) > 40
			oPrint:Say(1800,1300,cCidade,oFont10)
		Else
			oPrint:Say(1800,1300,cCidade,oFont12)
		Endif
		oPrint:Say(2400,1000,STR0011,oFont12) //"Comissão Eleitoral"
	
		oPrint:EndPage()
	
	Next nInd 
	
	If mv_par08 == 1
		oPrint:Preview()
	Else
		oPrint:Print()
	EndIf		
	
Else

	dbSelectArea("TNN")
	dbSetOrder(1)
	dbSeek(xFilial("TNN")+mv_par01)
	
	For nInd := 1 To Mv_par05
	
		oPrint:StartPage()
		//------------------------------------------------------------------------------
	   // Localização do Logo da Empresa
		oPrint:SayBitMap(50,50,NGLocLogo(),250,50)
   	//------------------------------------------------------------------------------
		oPrint:Say(lin,300,STR0003,oFont12n) //"CONVOCAÇÃO PARA AS INSCRIÇÕES DOS CANDIDATOS A REPRESENTANTES"
		oPrint:Say(lin+100,900,STR0004,oFont12n) //"DOS EMPREGADOS NA CIPA"
	
		cTxtData := StrZero(Year(TNN->TNN_DTINIC),4)
		If Year(TNN->TNN_DTINIC) <> Year(TNN->TNN_DTTERM)
			cTxtData += " / "+StrZero(Year(TNN->TNN_DTTERM),4)
		Endif
		
		cTxt01 := STR0005 //"Convocamos a todos os colaboradores interessados em candidatar-se aos cargos de"
		cTxt02 := STR0006 //"representantes, titulares e suplentes, da Comissão Interna de Prevenção de Acidentes - "
		cTxt03 := STR0007+cTxtData+STR0008 //"CIPA, gestão "###", a efetivarem suas inscrições junto aos membros da Comissão "
		cTxt04 := STR0009+Alltrim(Mv_par02)+STR0010 //"Eleitoral que se encontra instalada no local "###", no período"
		cTxt05 := STR0020+DTOC(Mv_par03)+STR0021+DTOC(Mv_par04)+"." //"de "###" à "
		
		oPrint:Say(870,400,cTxt01,oFont12)
		oPrint:Say(940,300,cTxt02,oFont12)
		oPrint:Say(1010,300,cTxt03,oFont12)
		oPrint:Say(1080,300,cTxt04,oFont12)
		oPrint:Say(1150,300,cTxt05,oFont12)
		
		cCidade  := Alltrim(SM0->M0_CIDCOB)
		cCidade  += ", "+Strzero(Day(dDataBase),2)+STR0022 //" de "
		cCidade  += UPPER(MesExtenso(dDataBase))+STR0022 //" de "
		cCidade  += Strzero(Year(dDataBase),4)	
		
		If Len(cCidade) > 40
			oPrint:Say(1700,1300,cCidade,oFont10)
		Else
			oPrint:Say(1700,1300,cCidade,oFont12)
		Endif
		oPrint:Say(2400,1000,STR0011,oFont12) //"Comissão Eleitoral"
	
		oPrint:EndPage()
	
	Next nInd
	
	If mv_par06 == 1
		oPrint:Preview()
	Else
		oPrint:Print()
	EndIf	

Endif

Return NIL