#Include "FiveWin.ch"
#Include "Kexa460.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Kexa460	³ Autor ³ Kelly Christine Lopes ³ Data ³ 04/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transferencia de Envelopes para Terceiros (PA1 e PA2)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 										 		  ³±±
±±³    		 ³          										 		  ³±±
±±³Alteracao ³ Kelly Christine Lopes - 23/11/00							  ³±±
±±³    		 ³ Somente vai Exportar as Guias que nao estiverem Baixadas e ³±±
±±³    		 ³ os Envelopes que estiverem com Status igual a "E" - Envia- ³±±
±±³    		 ³ do a Terceiros.								 			  ³±±
±±³Alteracao ³ Mauricio Canalle      - 30/05/2001    					  ³±±
±±³    		 ³ Possibilita retornar envelopes com status diferente de "E" ³±±
±±³    		 ³ caso FunName() = KEXA750, retorno de envelopes importados  ³±±
±±³    		 ³ de   Terceiros.								 			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Kexa460()

//Substitui o KEXA460 com as novas funcionalidades da versao 7.10
KEXA461()

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Variaveis           				        			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private 	oDlg1, oFont, cParam, cDestPA1, cDestPA2, cTipo
Private 	cGuiaDe   	:= SPACE(6)
Private 	cGuiaAte  	:= SPACE(6)
Private  oButton1, oButton2
Private	cDiret, cText, cArqPA1, cArqPA2, cArq
Private  cTrabPA2, cIndexPA2
Private	lVazio 		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria a Tela Inicial                                 			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFINE MSDIALOG oDlg1 FROM 39,85 TO 390,330 TITLE OemToAnsi(STR0001) PIXEL OF oMainWnd // "Transferencia de Envelopes"
DEFINE FONT oFont NAME "Ms Sans Serif" BOLD
@ 7,4 		TO 57, 121	LABEL OemToAnsi(STR0002) OF oDlg1  PIXEL // "Objetivo do Programa"

@ 080,7  	SAY OemToAnsi(STR0026) 	SIZE 48, 7 OF oDlg1 PIXEL // "Guia De: "
@ 095,7  	SAY OemToAnsi(STR0027) 	SIZE 48, 7 OF oDlg1 PIXEL // "Guia Ate: "
@ 080,47 	MSGET cGuiaDe   			SIZE 36, 9 OF oDlg1 PIXEL
@ 095,47 	MSGET cGuiaAte 			SIZE 36, 9 OF oDlg1 PIXEL

@ 158,30   	BUTTON  oButton1 Prompt OemToAnsi(STR0011)  Size 25,15 Pixel Action CriaExp(1) of oDlg1 // Por Email
@ 158,60   	BUTTON  oButton2 Prompt OemToAnsi(STR0012)  Size 25,15 Pixel Action CriaExp(2) of oDlg1 // Disquete  

// Este programa efetua a Trans-
// ferencia de  Envelopes  entre
// Lojas,  de  acordo   com   os
// Parametros informados abaixo.

If Alltrim(FunName()) # "KEXA750"
	@ 19,15 		SAY OemToAnsi(STR0007 + STR0008 + STR0009 + STR0010) SIZE 100, 60 OF oDlg1 PIXEL FONT oFont
Else	
	@ 19,15 		SAY OemToAnsi(STR0028 + STR0029 + STR0030 + STR0031) SIZE 100, 60 OF oDlg1 PIXEL FONT oFont
Endif	

DEFINE SBUTTON FROM 160,090 TYPE 2 	ENABLE OF oDlg1	ACTION (oDlg1:End())

ACTIVATE MSDIALOG oDlg1 CENTERED

oFont:End()
*/

Return

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CriaExp  ³ Autor ³ Kelly Christine Lopes ³ Data ³ 10/04/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica o Caminho onde Sera Gerado o Arquivo de Exportacao³±±
±±³          ³ Parametros: 1 - Por Email                                  ³±±
±±³          ³             2 - No Disquete (Drive A:)                     ³±±
±±³          ³                                                            ³±±
±±³          ³ O nome do Arquivo de Exportacao do PA1 e' KODAKPA1.DBF     ³±±
±±³          ³ O nome do Arquivo de Exportacao do PA2 e' KODAKPA2.DBF     ³±±
±±³          ³                                                            ³±±
±±³          ³ Se for escolhido o Botao "Email", os arquivos serao grava- ³±±
±±³          ³ dos na Pasta \AP5\ENVIAR. Se for escolhido o Botao "Disque-³±±
±±³          ³ te", os arquivos serao gravados no Drive A:                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaExp(cParam)

Local aDirect	 := {}
Local	lContinua := .T.
Local	nAte		 := 0

cArqPA1 	:= "KODAKPA1.DBF"
cArqPA2 	:= "KODAKPA2.DBF"

If cParam == 1 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A Exportacao Sera Gravada na Pasta \AP5\ENVIAR.     			  ³
	//³ Esta Pasta e utilizada para Envio de Emails.      			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aDirect := Directory("\*.","D")
	If AsCan(aDirect,OemToAnsi(STR0013)) == 0 	// Enviar
		MONTADIR(OemToAnsi(STR0014)) 	// "\ENVIAR"
	Endif                
	cDiret 	:= OemToAnsi(STR0016)	// \ENVIAR\

	cArqPA1 	:= cDiret+cArqPA1
	cArqPA2 	:= cDiret+cArqPA2
	
Else

   MsgInfo(OemToAnsi(STR0021),OemToAnsi(STR0020))		// "Insira o Disquete no Drive A: "
	If DiskSpace(1) <= 1400000
		MsgInfo(OemToAnsi(STR0023)) // "Nao ha disquete no Drive A: ou o Disquete Nao Esta Vazio. Verifique")
		lContinua := .F.	
	Else
		lContinua := .T.
	Endif
	
Endif

If	lContinua
	If File(cArqPA1)
		Delete File(cArqPA1)
	Endif
	If File(cArqPA2)
		Delete File(cArqPA2)
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Arquivos de Exportacao                         			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CriaTRB(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia Exportacao                                   			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({|| EXPENV()},OemToAnsi(STR0018)) 	// "Exportando Arquivos... Aguarde... "

	If	cParam == 2 // Disquete

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fecha Arquivos de Exportacao                        			  ³
		//³ "Somente e' Possivel copiar os arquivos para Disquete se os  ³
		//³ mesmos Nao Estiverem em Uso.                        			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("TA1")
		dbGoTop()
		If	Eof()
			lVazio := .T.
		Endif
		dbCloseArea()
		dbSelectArea("TA2")
		dbCloseArea()
	   
	   If	lVazio
	   	MsgInfo(OemToAnsi(STR0025)) // Nenhum Envelope foi Exportado. Verifique os Parametros Escolhidos.
	   Else
	   	   
			cDestPA1	:= "A:\"+cArqPA1
			cDestPA2	:= "A:\"+cArqPA2
		
			If	__COPYFILE(cArqPA1,cDestPA1) == .F.
				MSGINFO(OemToAnsi(STR0024)) //  "Os Arquivos Nao Foram Gravados no Drive A:. Verifique se o Disquete esta Protegido Contra Gravacao")
			Else
				If __COPYFILE(cArqPA2,cDestPA2) == .F.
					MSGINFO(OemToAnsi(STR0024)) //  "Os Arquivos Nao Foram Gravados no Drive A:. Verifique se o Disquete esta Protegido Contra Gravacao")
				Else
					MsgInfo(OemToAnsi(STR0019)+"A:\",OemToAnsi(STR0020))	// "Arquivos Exportados com Sucesso. Caminho: "		
					If MsgYesNo(OemToAnsi(STR0022),OemToAnsi(STR0020))	// Deseja Imprimir o Envelopes Transferidos ?
						CriaTRB(2)	
					   KEXR470() // Impressao Envelopes
						dbSelectArea("TA1")
						dbCloseArea()
						dbSelectArea("TA2")
						dbCloseArea()
					EndIf
				Endif
			Endif
      Endif
      lVazio := .F.

	Else
		dbSelectArea("TA1")
		dbGoTop()
		If	Eof()
	   	MsgInfo(OemToAnsi(STR0025)) // Nenhum Envelope foi Exportado. Verifique os Parametros Escolhidos.
		Else
			MsgInfo(OemToAnsi(STR0019)+cDiret,OemToAnsi(STR0020))	// "Arquivos Exportados com Sucesso. Caminho: "			
			If MsgYesNo(OemToAnsi(STR0022),OemToAnsi(STR0020))	// Deseja Imprimir o Envelopes Transferidos ?
			   KEXR470() // Impressao Envelopes
			EndIf
		Endif
		dbSelectArea("TA1")
		dbCloseArea()
		dbSelectArea("TA2")
		dbCloseArea()
	Endif
Endif

Return
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ExpEnv   ³ Autor ³ Kelly Christine Lopes ³ Data ³ 10/04/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetua a Exportacao dos Arquivos PA1 e PA2.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExpEnv()

Local	nCont := 0   
Local nPos	:= 0
Local	cCampo, cValor

dbSelectArea("PA4")
dbSetOrder(1)	// FILIAL+GUIA+ENVELO+CODCLI+LOJA
Set SoftSeek On
dbSeek(xFilial("PA4")+cGuiaDe)
Set SoftSeek Off

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Regua de Processamento                              			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(RecCount()-Recno())
                                        
While	!Eof() .AND. xFilial("PA4") == PA4_FILIAL .AND. PA4_GUIA <= cGuiaAte
         
	IncProc()
    /*
	dbSelectArea("PA3")
	dbSetOrder(1)	// FILIAL + GUIA
	If	dbSeek(xFilial("PA3")+PA4->PA4_GUIA)
		If	PA3->PA3_FLAGBX == "S" // Esta Guia ja Esta Baixada
			dbSelectArea("PA4")
			dbSkip()
			Loop
		Endif
	Endif
    */
	dbSelectArea("PA1")
	dbSetOrder(1)	// FILIAL + ENVELO + CODCLI + LOJA
	If	dbSeek(xFilial("PA1")+PA4->PA4_ENVELO+PA4->PA4_CODCLI+PA4->PA4_LOJA)
		If	PA1->PA1_FLGSTA <> "E" .and. Alltrim(FunName()) # "KEXA750" // O Status esta diferente de "Enviado a Terceiros"
			dbSelectArea("PA4")
			dbSkip()
			Loop
		Else	
			RecLock("TA1",.T.)
			For nCont := 1 To Fcount() // Qtde de Campos Existentes
				cCampo	:= FieldName(nCont)
				cValor   := FieldGet(FieldPos(cCampo))

				dbSelectArea("TA1")
				nPos    	:= FieldPos(cCampo)
				FieldPut(nPos,cValor)
		
				dbSelectArea("PA1")
			Next nCont
		   MsUnlock()
		Endif   
   Endif
   
	dbSelectArea("PA2")
	dbSetOrder(1)	// FILIAL+ENVELO+CLIENT+LOJA+ITEM
	dbSeek(xFilial("PA2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
	
	While	!Eof() .AND. xFilial("PA2") == PA1->PA1_FILIAL .AND. PA2->PA2_ENVELO == PA1->PA1_ENVELO .AND.;
			PA2->PA2_CLIENT == PA1->PA1_CODCLI .AND. PA2->PA2_LOJA == PA1->PA1_LOJA
			
		RecLock("TA2",.T.)
		For nCont := 1 To Fcount() // Qtde de Campos Existentes
			cCampo	:= FieldName(nCont)
			cValor   := FieldGet(FieldPos(cCampo))

			dbSelectArea("TA2")
			nPos    	:= FieldPos(cCampo)
			FieldPut(nPos,cValor)
		
			dbSelectArea("PA2")
		Next nCont
	   	MsUnlock()            
   	
	   	dbSelectArea("PA2")
   		dbSkip()
  	End

	dbSelectArea("PA4")
	dbSkip()			
End
		
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CriaTRB  ³ Autor ³ Kelly Christine Lopes ³ Data ³ 06/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria os Arquivos de Exportacao.                            ³±±
±±³          ³ Parametros: 1 - Cria os Arquivos de Exportacao.            ³±±
±±³          ³             2 - Somente Abre os Arquivos para Impressao do ³±±
±±³          ³                 Relatorio.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 										 			   		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaTRB(cTipo)

If	cTipo == 1

	dbSelectArea("PA1")
	Copy Structure To &cArqPA1
	dbUseArea(.T.,,cArqPA1,"TA1",.F.,.F.)
	
	dbSelectArea("PA2")
	Copy Structure To &cArqPA2
	dbUseArea(.T.,,cArqPA2,"TA2",.F.,.F.)

Else

	dbUseArea(.T.,,cArqPA1,"TA1",.F.,.F.)
	dbUseArea(.T.,,cArqPA2,"TA2",.F.,.F.)

Endif

cTrabPA2 := CriaTrab(nil,.f.)
DbSelectArea("TA2")
cIndexPA2 :="PA2_FILIAL+PA2_ENVELO+PA2_CLIENT+PA2_LOJA+PA2_ITEM"
IndRegua("TA2",cTrabPA2,cIndexPA2,,,OemToAnsi(STR0015))
dbgotop() 

Return