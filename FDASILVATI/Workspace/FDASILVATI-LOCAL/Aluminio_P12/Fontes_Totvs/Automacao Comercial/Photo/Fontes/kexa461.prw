#INCLUDE "FIVEWIN.CH"
#INCLUDE "KEXA460.CH"
#include "tbiconn.ch"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Kexa461	³ Autor ³ Ronaldo Ricardo	    ³ Data ³ 08/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transferencia de Envelopes para Terceiros (PA1 e PA2)      ³±±
±±³			 ³ Substitui os KEXA460 e KEXA750 na versao 7.10  		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 		 ³ Sigaloja 										 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracoes³ 07/10/03 - Marcelo Luis Hruschka					 		  ³±±
±±³    		 ³ Envia guia por e-mail, caso este esteja no cadastro:       ³±±
±±³     	 ³ CLIENTES - A1_EMAIL		                                  ³±±
±±³     	 ³ FORNECEDOR - A2_EMAIL	                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXA461()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Variaveis   	 		        			     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private	oDlg1, oFont, cParam, cDestPA1, cDestPA2, cTipo
Private	cGuiaDe   	:= SPACE(6)
Private	cGuiaAte  	:= SPACE(6)
Private oButton1, oButton2
Private	cDiret, cText, cArqPA1, cArqPA2, cArq
Private cTrabPA2, cIndexPA2
Private	lVazio 		:= .F.
Private _cReenvio := STR0032		//"Nao"
Private _aReenvio := {STR0032,STR0033}	//"Nao" ### "Sim"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria a Tela Inicial                                 			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFINE MSDIALOG oDlg1 FROM 39,85 TO 390,330 TITLE OemToAnsi(STR0001) PIXEL OF oMainWnd // "Transferencia de Envelopes"
DEFINE FONT oFont NAME "Ms Sans Serif" BOLD
@ 7,4 		TO 57, 121	LABEL OemToAnsi(STR0002) OF oDlg1  PIXEL // "Objetivo do Programa"

@ 080,7  	SAY OemToAnsi(STR0026) 	SIZE 48, 7 OF oDlg1 PIXEL // "Guia De: "
@ 095,7  	SAY OemToAnsi(STR0027) 	SIZE 48, 7 OF oDlg1 PIXEL // "Guia Ate: "
@ 080,47 	MSGET cGuiaDe   			F3 "PA3" VALID(Vazio() .OR. ExistCpo("PA3")) SIZE 36, 9 OF oDlg1 PIXEL
@ 095,47 	MSGET cGuiaAte 			F3 "PA3" VALID(NaoVazio() .AND. cGuiaAte>=cGuiaDe) SIZE 36, 9 OF oDlg1 PIXEL

@ 110,7		SAY OemToAnsi(STR0034)	SIZE 48, 7 OF oDlg1 PIXEL	//"Reenvio ?"
@ 109,47   MSCOMBOBOX _cReenvio ITEMS _aReenvio Size 25,9 OF oDlg1 PIXEL

@ 158,30   	BUTTON  oButton1 Prompt OemToAnsi(STR0011)  Size 25,15 Pixel Action CriaExp(1,.F.) of oDlg1 // Por Email
@ 158,60   	BUTTON  oButton2 Prompt OemToAnsi(STR0012)  Size 25,15 Pixel Action CriaExp(2,.F.) of oDlg1 // Disquete

// Este programa efetua a Trans-
// ferencia de  Envelopes  entre
// Lojas,  de  acordo   com   os
// Parametros informados abaixo.

@ 19,15 		SAY OemToAnsi(STR0007 + STR0008 + STR0009 + STR0010) SIZE 100, 60 OF oDlg1 PIXEL FONT oFont

DEFINE SBUTTON FROM 160,090 TYPE 2 	ENABLE OF oDlg1	ACTION (oDlg1:End())

ACTIVATE MSDIALOG oDlg1 CENTERED

oFont:End()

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
±±³          ³ O nome do Arquivo de Exportacao do PA1 e' PHOTOPA1.DBF     ³±±
±±³          ³ O nome do Arquivo de Exportacao do PA2 e' PHOTOPA2.DBF     ³±±
±±³          ³                                                            ³±±
±±³          ³ Se for escolhido o Botao "Email", os arquivos serao grava- ³±±
±±³          ³ dos na Pasta \AP5\ENVIAR. Se for escolhido o Botao "Disque-³±±
±±³          ³ te", os arquivos serao gravados no Drive A:                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista    ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³20.05.05³081999³Mudança no nome dos arquivos importados/  ³±±
±±³            ³        ³      ³exportados para evitar sobreposicao quando³±±
±±³            ³        ³      ³se usa job.                               ³±±
±±³            ³        |      |O nome do Arquivo de Exportacao do PA1 e' ³±±
±±³            ³        |      |Sequencial + PHOTOPA1.0 + no. Filial      ³±±
±±³            ³        |      |O nome do Arquivo de Exportacao do PA2 e' ³±±
±±³            ³        |      |Sequencial + PHOTOPA2.0 + no. Filial      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Danilo Calil³17.02.06|090278|Alterado o conteudo da variavel aDirect ao³±±
±±³			   ³		|	   |chamar o Directory. Para Linux, busca	  ³±±
±±³			   ³		|	   |todos os arquivos de um determinado lugar ³±±
±±³			   ³		|	   |como "*.*" (isto funciona tambem para Win ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Danilo Calil³26.06.06³098536³Retirado nomes de arquivos referente a    ³±±
±±³            ³        ³      ³"KODAK" e substituido por "PHOTO".        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function CriaExp(cParam,_lJob)

Local aDirect	 := {}
Local lContinua := .T.
Local nAte		 := 0
Local _aAreaPA3

Local cNumSeq  //numero sequencial que fara parte do nome do arquivo

Private	cAntAutoEx := ""
    

If !_lJob
	If cGuiaAte < cGuiaDe .OR. Empty(cGuiaAte)
		MsgInfo(OemToAnsi(STR0025),OemToAnsi(STR0020))
		//"Nenhum Envelope foi Exportado. Verifique os Parametros Escolhidos." ### Atencao
		Return(.F.)
	EndIf
EndIf
                       
cNumSeq     := StrZero(K461NomeArq(),2)
cArqPA1 	:= cNumSeq + "PHOTOPA1.0" + SM0->M0_CODFIL
cArqPA2 	:= cNumSeq + "PHOTOPA2.0" + SM0->M0_CODFIL

If cParam == 1 //Email
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A Exportacao Sera Gravada na Pasta \AP5\ENVIAR.     	     ³
	//³ Esta Pasta e utilizada para Envio de Emails.      			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDirect := Directory("\*.*","D")
	If AsCan(aDirect,{ |x| Upper(x[1]) == "ENVIAR"} ) == 0		//Nome do diretorio nao sera traduzido
		MONTADIR(OemToAnsi("\ENVIAR")) 	//Nome do diretorio nao sera traduzido
	Endif
	cDiret 	:= OemToAnsi("\ENVIAR\")	//Nome do diretorio nao sera traduzido
	cArqPA1	:= cDiret+cArqPA1
	cArqPA2	:= cDiret+cArqPA2
Else
	MsgInfo(OemToAnsi(STR0021),OemToAnsi(STR0020))		// "Insira o Disquete no Drive A: "
Endif

// Alterado por Marcelo Luis Hruschka em 07/10/03
// Exportacao de uma guia de cada vez, e envio de e-mail, caso estiver configurado
If	lContinua
	If !_lJob
		Processa({|| CriaExpB(cParam,_lJob)},OemToAnsi(STR0018)) 	// "Exportando Arquivos... Aguarde... "
	Else
		CriaExpB(cParam,_lJob)
	Endif
Endif

Return

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CriaExpB  ³ Autor ³ Marcelo Luis Hruschka ³ Data ³ 07/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cria arquivos separados para exportacao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Especifico KODAK                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³27.06.05³2134/2³Apos Exportação por Disquete ou Email o   ³±±
±±³            ³        ³005-00³Browse exibe apenas as guias exportadas.  ³±±
±±³            ³        ³      ³                                          ³±±
±±³            ³09/09/05³086366³Incluido comando #IFNDEF TOP devido a     ³±±
±±³            ³        ³      ³error log de Indice no Top                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CriaExpB(cParam,_lJob)

Local _lPergunta  := .F.  //Verifica se jah perguntou se imprime os envelopes enviados
Local cMsgerror   := ""
Local cNumSeq  //numero sequencial que fara parte do nome do arquivo
Local _lExport    := .F.   
Local cFiltro     := ""
Local cIndexPA3   := ""
Local cTrabPA3    := ""
Local nIndPA3     := 0
Local nRecnoPA3                 //Recno do registro do PA3
Local _lMail      := .F.
Local _lMudaNome  := .F.
Local cMV_Kdir554 := SuperGetMV("MV_KDIR554") //Conteudo do parametro

DbSelectArea("PA3")   
DbSetOrder(1)               
nRecnoPA3 := Recno()

If !_lJob //Filtra as Guias de Ate
   cFiltro  := "PA3_FILIAL == '" + xFilial("PA3") + "' .AND. PA3_GUIA >= '" + cGuiaDe +;
               "' .AND. PA3_GUIA <= '" + cGuiaAte + "'"
   cIndexPA3:= "PA3_FILIAL+PA3_GUIA"
   cTrabPA3 := CriaTrab(nil,.f.)
   
   IndRegua("PA3",cTrabPA3,cIndexPA3,,cFiltro,STR0018)
   nIndPA3:= RetIndex("PA3")+1
   #IFNDEF TOP
	   dbSetIndex(cTrabPA3+OrdBagExt())
   #ENDIF		   		   	   
   DbSetOrder(nIndPA3)
   dbgotop()    
Else //cria filtro temporario para obter apenas as guias nao exportadas
   cFiltro  := "PA3_FILIAL == '" + xFilial("PA3") + "' .AND. (PA3_FLAGEX == ' ' .OR. PA3_FLAGEX == 'N')"
   cIndexPA3:= "PA3_FILIAL+PA3_GUIA"
   cTrabPA3 := CriaTrab(nil,.f.)
   
   IndRegua("PA3",cTrabPA3,cIndexPA3,,cFiltro,,.F.)
   nIndPA3:= RetIndex("PA3")+1
   #IFNDEF TOP   
	   dbSetIndex(cTrabPA3+OrdBagExt())
   #ENDIF	   
   DbSetOrder(nIndPA3)
   dbgotop()
EndIf


If !_lJob
	ProcRegua(PA3->(RecCount()))
Endif

While !PA3->(EOF()) .AND. (PA3->PA3_FILIAL == xFilial("PA3")) //Magh

                      
  	If cParam == 1 //Magh
	   If _lMudaNome
	      cNumSeq   := StrZero(K461NomeArq(),2)
          cArqPA1 	:= cDiret + cNumSeq + "PHOTOPA1.0" + SM0->M0_CODFIL
          cArqPA2 	:= cDiret + cNumSeq + "PHOTOPA2.0" + SM0->M0_CODFIL       
       EndIf
    EndIf
                  
                   
	If !_lJob
		IncProc()
	Endif
	
	If !_lJob
		If PA3->PA3_GUIA < cGuiaDe .OR. PA3->PA3_GUIA > cGuiaAte
			PA3->(DbSkip())
			Loop
		Endif
	Endif
	
	If cParam == 2
		While DiskSpace(1) <= 1440000
		    //"Nao ha disquete no Drive A: ou o Disquete Nao Esta Vazio."###"Deseja tentar novamente ?"				
			If !MsgYesNo(STR0046 + Chr(13) + STR0047)
				Exit
			Endif
		End
		If DiskSpace(1) <= 1440000 
			Return
		Endif
	Endif


	If Select("TA1") > 0
		TA1->(DbCloseArea())
	Endif
	
	If Select("TA2") > 0
		TA2->(DbCloseArea())
	Endif
	                                               

	If File(cArqPA1)
		KMoveArq(cArqPA1,"\naoenviados\")		//substituido o delete pela funcao que move arquivos do Hruschka
	Endif
	If File(cArqPA2)
		KMoveArq(cArqPA2,"\NAOENVIADOS\")		//substituido o delete pela funcao que move arquivos do Hruschka
	Endif
	
    If cParam == 2 .AND. _lMudaNome
       cNumSeq  := StrZero(K461NomeArq(),2)
       cArqPA1 	:= cNumSeq + "PHOTOPA1.0" + SM0->M0_CODFIL
       cArqPA2 	:= cNumSeq + "PHOTOPA2.0" + SM0->M0_CODFIL
    EndIf   
	 

	// Cria Arquivos de Exportacao
 	CriaTRB(1,_lJob)
    	
	// Inicia Exportacao
	If _lJob
		cGuiaDe  := PA3->PA3_GUIA
		cGuiaAte := PA3->PA3_GUIA
		cReenvio := "Nao"
	Endif
	                                                            
	_lExport := EXPENV(_lJob)             
	
    
	If _lExport       
		//Apos geracao de cada guia executa chamada para rotina de envio de email
		_lEnvMail := .F.
		If _lJob
			//KConOut(STR0038+cDiret)		//"--> Arquivos exportados como sucesso.Pasta : "
//			KConOut("--> Enviando e-mail...")
			_lEnvMail := .T.
			DbSelectArea("TA1")
			dbCloseArea()
			DbSelectArea("TA2")
			dbCloseArea()
		Else
			If cParam == 2   // disquete
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Fecha Arquivos de Exportacao                        	     ³
				//³ "Somente e' Possivel copiar os arquivos para Disquete se os  ³
				//³ mesmos Nao Estiverem em Uso.                        		 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("TA1")
				dbGoTop()
				If	Eof()
					lVazio := .T.
				Endif
				dbCloseArea()
				DbSelectArea("TA2")
				dbCloseArea()
				If	lVazio
					MsgInfo(OemToAnsi(STR0025)) // Nenhum Envelope foi Exportado. Verifique os Parametros Escolhidos.
				Else
	               cDestPA1	:= "A:\" + cArqPA1
  			       cDestPA2	:= "A:\" + cArqPA2                       
               
					If	__COPYFILE(cArqPA1,cDestPA1) == .F.
						MSGINFO(OemToAnsi(STR0024)) //  "Os Arquivos Nao Foram Gravados no Drive A:. Verifique se o Disquete esta Protegido Contra Gravacao")
						_lMudaNome:= .F.
					Else
						If __COPYFILE(cArqPA2,cDestPA2) == .F.
							MSGINFO(OemToAnsi(STR0024)) //  "Os Arquivos Nao Foram Gravados no Drive A:. Verifique se o Disquete esta Protegido Contra Gravacao")
							_lMudaNome:= .F.
						Else
							MsgInfo(OemToAnsi(STR0019)+"A:\",OemToAnsi(STR0020))	// "Arquivos Exportados com Sucesso. Caminho: "
							_lPergunta  := .T.
							_lMudaNome  := .T.
							If MsgYesNo(OemToAnsi(STR0022),OemToAnsi(STR0020))	// Deseja Imprimir o Envelopes Transferidos ?
								CriaTRB(2,_lJob)
								KEXR470() // Impressao Envelopes
								DbSelectArea("TA1")
								dbCloseArea()
								DbSelectArea("TA2")
								dbCloseArea()
							EndIf
						Endif
					Endif
				Endif
				lVazio := .F.
			Else
				_lEnvMail := .T.
			Endif
			If !_lPergunta .AND. MsgYesNo(OemToAnsi(STR0022),OemToAnsi(STR0020))	// Deseja Imprimir o Envelopes Transferidos ?
				KEXR470() // Impressao Envelopes
			EndIf           
			If Select("TA1") > 0
			   DbSelectArea("TA1")
			   dbCloseArea()
			EndIf
			If Select("TA2") > 0   
			   DbSelectArea("TA2")
			   dbCloseArea()
			EndIf   
		Endif
		If Select("TA1") > 0
			TA1->(DbCloseArea())
		Endif
		If Select("TA2") > 0
			TA2->(DbCloseArea())
		Endif
		If _lEnvMail
   			_aArquivos := {}
			AADD(_aArquivos,cArqPA1)
			AADD(_aArquivos,cArqPA2)
			_lMail := k552Mail(PA3->PA3_GUIA,_aArquivos,_lJob)
                         
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se MV_KDIR554 preenchido, nao precisa enviar e-mail³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If PA3->PA3_TIPO == "D" .AND. EMPTY(cMV_KDir554) 
				
		        DbSelectArea("SA1")
		        DbSetOrder(1)
		        DbSeek(xFilial("SA1")+PA3->PA3_PRESTA+PA3->PA3_LOJA)

				cMsgError := If(Empty(SA1->A1_EMAIL),STR0053,cMsgError)
				         
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se MV_KDIR554 preenchido, nao precisa enviar e-mail³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf PA3->PA3_TIPO == "R" .AND. EMPTY(cMV_KDir554)

		        DbSelectArea("SA2") 
		        DbSetOrder(1)
		        DbSeek(xFilial("SA2")+PA3->PA3_PRESTA+PA3->PA3_LOJA)
				        
				cMsgError := If(Empty(SA2->A2_EMAIL),STR0054,cMsgError)

			EndIf
            
			If !Empty(cMsgError)
			    Alert(cMsgError)
			EndIf
			 
			If _lMail

	            _lMudaNome:= .T.
				KMoveArq(cArqPA1,"\ENVIADOS\")
				KMoveArq(cArqPA2,"\ENVIADOS\")
			
				If _lJob
					KConOut("--> "+STR0050)	// "Email enviado com sucesso."
				Else
					AVISO("",STR0050,{"OK"})	// "Email enviado com sucesso."
				Endif
			Else        
				_lMudaNome:= .F.

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso nao conseguiu enviar email retorna a guia para o status de a exportar³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("PA3",.f.)
				    
				PA3->PA3_FLAGEX := "N"
				PA3->PA3_AUTOEX := cAntAutoEx 
				PA3->PA3_FLAGBX := " "
				
				MsUnLock()
				
				If PA3->PA3_TIPO == "D"
			
					DbSelectArea("PA4")
					DbSetOrder(1)
					
					DbSeek(xFilial("PA4")+PA3->PA3_GUIA)
					
					While !PA4->(Eof()) .AND. PA4->PA4_FILIAL == PA3->PA3_FILIAL .AND. PA4->PA4_GUIA == PA3->PA3_GUIA
		
						RecLock("PA4",.F.)
		
						PA4->PA4_DTBAIX := CtoD("")
						PA4->PA4_RESPBX := ""
						
						MsUnLock()

						DbSelectArea("PA1")
						DbSetOrder(1)
						If DbSeek(xFilial("PA1")+PA4->PA4_ENVELO+PA4->PA4_CODCLI+PA4->PA4_LOJA)
							RecLock("PA1",.F.)
							PA1->PA1_FLGSTA := "E"
							MsUnlock()
							GravaPA5(dDataBase,PA1->PA1_ENVELO,"E",Subst(cUsuario,7,13),PA1->PA1_CODCLI,PA1->PA1_LOJA,xFilial("PA1"),Time())
						EndIf
			
						PA4->(DbSkip())

					Enddo
										
				EndIf
				
				KMoveArq(cArqPA1,"\NAOENVIADOS\")
				KMoveArq(cArqPA2,"\NAOENVIADOS\")
				If _lJob
					KConOut("--> "+STR0048)	// "Email NAO foi enviado corretamente. Verifique!"
				ElseIf Empty(cMsgError)
					AVISO(STR0049,STR0052,{"OK"})	// "ERRO"##"Email NAO foi enviado corretamente. Verifique!"
				Endif
			Endif
		Else
			KMoveArq(cArqPA1,"\NAOENVIADOS\")
			KMoveArq(cArqPA2,"\NAOENVIADOS\")
		Endif
	Else

		If Select("TA1") > 0
		    If TA1->(RecCount()) <= 0
			   TA1->(DbCloseArea())
			   Ferase(cArqPA1)
			Endif   
		Endif
		If Select("TA2") > 0
		    If TA2->(RecCount()) <= 0
			   TA2->(DbCloseArea())
			   Ferase(cArqPA2)
			Endif   
		Endif
	Endif
	
	// Proximo registro
	DbSelectArea("PA3")
	PA3->(DbSkip())	
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa o filtro e apaga os indices da memoria³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("PA3")
dbClearFilter()
RetIndex("PA3")
Ferase(cTrabPA3+OrdBagExt())

DbSetOrder(1)               
DbGoto(nRecnoPA3)

If Select("TA1") > 0
	TA1->(DbCloseArea())
Endif

If Select("TA2") > 0
	TA2->(DbCloseArea())
Endif

If !_lJob
	oDlg1:End()
EndIf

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
Static Function ExpEnv(_lJob)

Local	nCont := 0
Local nPos	:= 0
Local	cCampo, cValor
Local _lExp := .F.

cAntAutoEx := PA3->PA3_AUTOEX                           

If Type("_cReenvio") == "U"
	_cReenvio := STR0032
Endif


//Se a guia ja foi exportada abondana a rotina
If (PA3->PA3_TIPO # "M") .AND. (PA3->PA3_FLAGEX == "S") .AND. (_cReenvio == STR0032) 	//"Nao"
	If !_lJob
		MsgInfo(OemToAnsi(STR0035)+CHR(13)+Iif((PA3->PA3_FLAGBX #"S" ),OemToAnsi(STR0036),""),OemToAnsi(STR0020))
		//"A guia "+PA3->PA3_GUIA+" ja foi enviada! " ### "Utilize a opcao de Reenvio." ### "Atencao"
	Else
		//KConOut("--> "+OemToAnsi(STR0035))
		RecLock("PA3",.F.)
		PA3->PA3_AUTOEX := "N"
		MsUnLock()
	EndIf    

	Return(.F.)
ElseIf PA3->PA3_TIPO == "M"
	If !_lJob
		MsgInfo(OemToAnsi(STR0042),OemToAnsi(STR0020))
		//"A guia "+PA3->PA3_GUIA+" nao pode ser enviada porque e uma guia Manual." ### "Atencao"
	Else
		//KConOut("--> "+OemToAnsi(STR0042))
		//"A guia "+PA3->PA3_GUIA+" nao pode ser enviada porque e uma guia Manual."
	Endif
	
	DbSelectArea("PA3")
	RecLock("PA3",.F.)
	PA3->PA3_AUTOEX := "N"
	PA3->PA3_FLAGEX := "S"
	MsUnlock()

	                         
	Return(.F.)
EndIf

DbSelectArea("PA4")
DbSetOrder(1)            

If !DbSeek(xFilial("PA4")+PA3->PA3_GUIA) .OR. ( PA3->PA3_FLAGBX =="S" )
	
	If (PA3->PA3_FLAGBX =="S" )
		AVISO(STR0020,STR0051,{"OK"})	// "Esta guia já foi baixada não pode ser reenviada."
	EndIf
    

	Return(.F.)
	
EndIf

If _lJob
	KConOut(STR0039+PA3->PA3_GUIA)	//"--> Inicio da exportacao da guia "
EndIf

While !PA4->(Eof()) .AND. PA4->PA4_FILIAL == PA3->PA3_FILIAL .AND. PA4->PA4_GUIA == PA3->PA3_GUIA
	_lExp := .F.
	DbSelectArea("PA1")
	DbSetOrder(1)	// FILIAL + ENVELO + CODCLI + LOJA
	If dbSeek(xFilial("PA1")+PA4->PA4_ENVELO+PA4->PA4_CODCLI+PA4->PA4_LOJA)	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Permite realizar a exportacao da guia se o envelope tem os status ³
		//³E(Enviado a Terceiros) ou V(Reenvio a Terceiros). Este segundo    ³
		//³caso ocorre quando reutiliza um envelope.                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !(PA1->PA1_FLGSTA $ "E|V") .AND. _cReenvio == STR0032		//"Nao"
			DbSelectArea("PA4")
			dbSkip()
			Loop
		Else
			_lExp := .T.
			
			If _lJob
//				KConOut(STR0040+PA3->PA3_GUIA)	//"--> Exportando o envelope "+PA1->PA1_ENVELO+" da guia "
			EndIf
			
			RecLock("TA1",.T.)
			For nCont := 1 To Fcount() // Qtde de Campos Existentes
				cCampo	:= FieldName(nCont)
				cValor   := FieldGet(FieldPos(cCampo))
				
				DbSelectArea("TA1")
				nPos    	:= FieldPos(cCampo)
				FieldPut(nPos,cValor)
				
				DbSelectArea("PA1")
			Next nCont
			MsUnlock()
		Endif
	Endif
	
	DbSelectArea("PA2")
	DbSetOrder(1)	// FILIAL+ENVELO+CLIENT+LOJA+ITEM
	dbSeek(xFilial("PA2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
	
	While	!Eof() .AND. xFilial("PA2") == PA1->PA1_FILIAL .AND. PA2->PA2_ENVELO == PA1->PA1_ENVELO .AND.;
		PA2->PA2_CLIENT == PA1->PA1_CODCLI .AND. PA2->PA2_LOJA == PA1->PA1_LOJA
		
		RecLock("TA2",.T.)
		For nCont := 1 To Fcount() // Qtde de Campos Existentes
			cCampo	:= FieldName(nCont)
			cValor   := FieldGet(FieldPos(cCampo))
			
			DbSelectArea("TA2")
			nPos    	:= FieldPos(cCampo)
			FieldPut(nPos,cValor)
			
			DbSelectArea("PA2")
		Next nCont
		MsUnlock()
		
		DbSelectArea("PA2")
		dbSkip()
	End
	
	//Grava flag que o envelope foi exportado
	If _lExp .AND. (_cReenvio == STR0032)		//"Nao"
		DbSelectArea("PA3")
		RecLock("PA3",.F.)
		PA3->PA3_FLAGEX := "S"
		MsUnlock()
		   

		
		//Se for guia tipo Devolucao baixo o envelope na mesma
		If PA3->PA3_TIPO == "D"
			DbSelectArea("PA4")
			RecLock("PA4",.F.)
			PA4->PA4_DTBAIX := dDataBase
			PA4->PA4_RESPBX := Subst(cUsuario,7,13)
			MsUnlock()
			DbSelectArea("PA1")
			DbSetOrder(1)
			If DbSeek(xFilial("PA1")+PA4->PA4_ENVELO+PA4->PA4_CODCLI+PA4->PA4_LOJA)
				RecLock("PA1",.F.)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Alterado o conteudo do PA1->PA1_FLGSTA       ³
				//³Para "E", pois se foi devolvido, saiu da loja³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				PA1->PA1_FLGSTA := "E"
				MsUnlock()
				GravaPA5(dDataBase,PA1->PA1_ENVELO,"N",Subst(cUsuario,7,13),PA1->PA1_CODCLI,PA1->PA1_LOJA,xFilial("PA1"),Time())
			EndIf
		EndIf
	EndIf
	
	DbSelectArea("PA4")
	dbSkip()
	
End

//Se for guia tipo Devolucao verifico se todos os envelopes da guia foram baixados e gravo no PA3
If PA3->PA3_TIPO == "D" .AND. (_cReenvio == STR0032)		//"Nao"
	//Verifica se todos os itens da guia foram baixados e gravo no PA3
	BxGuia(PA3->PA3_GUIA)
EndIf

If _lJob
	RecLock("PA3",.F.)
	PA3->PA3_AUTOEX := "N"
	MsUnlock()
EndIf

Return(_lExp)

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
±±³ Uso		 ³ Sigaloja 										   		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaTRB(cTipo,_lJob)

If	cTipo == 1
	
	DbSelectArea("PA1")
	Copy Structure To &cArqPA1
	dbUseArea(.T.,,cArqPA1,"TA1",.F.,.F.)
	
	DbSelectArea("PA2")
	Copy Structure To &cArqPA2
	dbUseArea(.T.,,cArqPA2,"TA2",.F.,.F.)
	
Else
	
	dbUseArea(.T.,,cArqPA1,"TA1",.F.,.F.)
	dbUseArea(.T.,,cArqPA2,"TA2",.F.,.F.)
	
Endif

cTrabPA2 := CriaTrab(nil,.f.)
DbSelectArea("TA2")
cIndexPA2 :="PA2_FILIAL+PA2_ENVELO+PA2_CLIENT+PA2_LOJA+PA2_ITEM"
If !_lJob
	IndRegua("TA2",cTrabPA2,cIndexPA2,,,OemToAnsi(STR0015))
Else
	IndRegua("TA2",cTrabPA2,cIndexPA2,,,,.F.)
EndIf

dbgotop()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ BxGuia   ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 08/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca no PA3 que a guia inteira esta baixada.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 										   		  		     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function BxGuia(_cGuia)

Local lBaixaTotal := .T.

//Verifica se todos os envelopes da guia foram baixados
DbSelectArea("PA4")
DbSetOrder(1)
DbSeek(xFilial("PA4")+_cGuia)
While !PA4->(Eof()) .AND. PA4->PA4_FILIAL == xFilial("PA4") .AND. PA4->PA4_GUIA == _cGuia
	
	If Empty(PA4->PA4_DTBAIX) // Houve Baixa Parcial
		lBaixaTotal := .F.
		Exit
	Endif
	
	DbSelectArea("PA4")
	DbSkip()
End

//Se todos os envelopes estiverem baixados grava no flag do cabecalho
If	lBaixaTotal
	RecLock("PA3",.F.)
	PA3->PA3_FLAGBX  	:= "S" // Houve Baixa Total
	MsUnlock()
EndIf

Return

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ K461NomeArq  ³ Autor ³ Magh Moura        ³ Data ³ 03/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Nomeia o Arquivo de Exportacao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Function K461NomeArq

Local nSeq  //numero sequencial


//numero sequencial do parametro MV_SeqImEx sera ate 99 se parametro existir
nSeq:= GetMv("MV_SEQIMEX",,0)

If nSeq < 99 
   nSeq:= nSeq + 1
Else
   nSeq:= 1
EndIf


//grava o valor da sequencia no parametro                           
If GetMv("MV_SEQIMEX",.T.)
   PutMv("MV_SEQIMEX",nSeq) 
EndIf   


Return (nSeq)
