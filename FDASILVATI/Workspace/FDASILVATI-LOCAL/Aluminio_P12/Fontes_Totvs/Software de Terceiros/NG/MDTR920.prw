#INCLUDE "MDTR920.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 5 //Versao do fonte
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
PRIVATE cPerg    := "MDT920    "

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

/* Perguntas:
01      ¦Mandato CIPA ?
02      ¦Local InscrişÒo ?
03      ¦Data Inicio das Inscriş§es ?
04      ¦Data Termino das Inscriş§es ?
05      ¦Quantas copias ?
06      ¦Tipo de Impressao ?

*/

If lSigaMdtps

	/* Perguntas
    01      ¦Cliente      
    02      ¦Loja     
	03      ¦Mandato CIPA ?
	04      ¦Local InscrişÒo ?
	05      ¦Data Inicio das Inscriş§es ?
	06      ¦Data Termino das Inscriş§es ?
	07      ¦Quantas copias ?
	08      ¦Tipo de Impressao ?	
	*/

	cPerg    :=  "MDT920PS  "
	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg)
		MdtCopyX1("MDT920","MDT920PS")
	Endif

    cCliMdtps := ""
   
	dbSelectArea("SX1")
	dbSetOrder(01)	

	Dbseek(cPerg+"06")
	If AllTrim(SX1->X1_PERGUNT)	== STR0014 //"Tipo de Impressao ?"
		RecLock("SX1",.F.)	
		SX1->X1_ORDEM   := "08"
		SX1->X1_VARIAVL := "mv_ch8"
		SX1->X1_VAR01   := "mv_par08"
		MsUnLock("SX1")
	Endif			
	Dbseek(cPerg+"05")
	If AllTrim(SX1->X1_PERGUNT)	== STR0015 //"Quantas copias ?"
		RecLock("SX1",.F.)	
		SX1->X1_ORDEM   := "07"
		SX1->X1_VARIAVL := "mv_ch7"
		SX1->X1_VAR01   := "mv_par07"
		SX1->X1_VALID   := "Positivo(mv_par07)"
		MsUnLock("SX1")
	Endif			
	
	Dbseek(cPerg+"04")
	If AllTrim(SX1->X1_PERGUNT)	== STR0016 //"Data Termino das Inscrições ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "06"
		SX1->X1_VARIAVL := "mv_ch6"
		SX1->X1_VAR01   := "mv_par06"
		SX1->X1_VALID   := "(Mv_par06 >= Mv_par05)"
		MsUnLock("SX1")
	Endif             

	Dbseek(cPerg+"03")
	If AllTrim(SX1->X1_PERGUNT)	== STR0017 //"Data Inicio das Inscrições ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "05"
		SX1->X1_VARIAVL := "mv_ch5"
		SX1->X1_VAR01   := "mv_par05"
		MsUnLock("SX1")
	Endif             	
	
	Dbseek(cPerg+"02")
	If AllTrim(SX1->X1_PERGUNT)	== STR0018 //"Local Inscrição ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "04"
		SX1->X1_VARIAVL := "mv_ch4"
		SX1->X1_VAR01   := "mv_par04"
		MsUnLock("SX1")
	Endif             
	
	Dbseek(cPerg+"01")
	If AllTrim(SX1->X1_PERGUNT)	== STR0019 //"Mandato CIPA ?"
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
	   SX1->X1_PERGUNT := STR0012  //"Cliente ?"
	   SX1->X1_PERSPA  := STR0012  
	   SX1->X1_PERENG  := STR0012  	   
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
	   SX1->X1_PERGUNT := STR0013  //"Loja"
	   SX1->X1_PERSPA  := STR0013  
	   SX1->X1_PERENG  := STR0013  	   
	   SX1->X1_VARIAVL := "mv_ch2"
	   SX1->X1_TIPO    := "C"
	   SX1->X1_TAMANHO := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))	
	   SX1->X1_GSC     := "G"
	   SX1->X1_VALID   := "MDT005VL01(2) .AND. MDT930CLI()"
	   SX1->X1_VAR01   := "mv_par02"
	   MsUnLock("SX1")
	Endif

	If dbSeek(cPerg+"03") .and. Alltrim(SX1->X1_VALID) <> "MDT921MAND()"
		RecLock("SX1",.F.)
		SX1->X1_VALID := "MDT921MAND()"
		MsUnLock("SX1")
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
		If FindFunction("NGLocLogo")
			oPrint:SayBitMap(50,50,NGLocLogo(),250,50)
		EndIf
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
		If FindFunction("NGLocLogo")
			oPrint:SayBitMap(50,50,NGLocLogo(),250,50)
		EndIf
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
