#Include "FiveWin.ch"
#Include "Kexa470.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Kexa471	³ Autor ³ Ronaldo Ricardo	    ³ Data ³ 08/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Importacao de Envelopes de Terceiros (PA1 e PA2)           ³±±
±±³			 ³ Substitui os KEXA470 e KEXA760 na versao 7.10  		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja								 			   		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Kexa471()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Variaveis           				        			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local    aOpc := {STR0037,STR0038}   //"Sim" ### "Nao"
Private  _lImportou := .F. //variavel usada na funcao kx471Imp

Private  oDlg1, oFont, cParam
Private  cCliente	:=	CriaVar("PA1_CODCLI")
Private  cLojaCli	:=	CriaVar("PA1_LOJA")
//Private  cPrecifica := "S"
Private  oButton1, oButton2  
Private  cTrabPA2, cIndexPA2  //variaveis usadas na funcao Kx471Imp                


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria a Tela Inicial                                 			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFINE MSDIALOG oDlg1 FROM 39,85 TO 300,330 TITLE OemToAnsi(STR0001) PIXEL OF oMainWnd // "Importacao de Envelopes de Terceiros"

DEFINE FONT oFont NAME "Ms Sans Serif" BOLD
@ 7,4 		TO 57, 121	LABEL OemToAnsi(STR0002) OF oDlg1  PIXEL // "Objetivo do Programa"

@ 19,15 SAY OemToAnsi(STR0031) SIZE 100,060 OF oDlg1 PIXEL FONT oFont 
//"Este programa efetua a Importacao de Envelopes de Terceiros."
/*
@ 070,009  	SAY OemToAnsi(STR0030)	SIZE 070, 7 OF oDlg1 PIXEL // "Utiliza preco do Remetente ?"
@ 070-1,080  	COMBOBOX cPrecifica ITEMS aOpc SIZE 38, 7 OF oDlg1 PIXEL //"Sim/Nao"
*/
@ 110,30   	BUTTON  oButton1 Prompt OemToAnsi(STR0016)  Size 25,15 Pixel Action ImpExp(1,.F.)   of oDlg1 // Por Email
@ 110,60   	BUTTON  oButton2 Prompt OemToAnsi(STR0017)  Size 25,15 Pixel Action ImpExp(2,.F.)   of oDlg1 // Disquete  

DEFINE SBUTTON FROM 110,090 TYPE 2 	ENABLE OF oDlg1	ACTION (oDlg1:End())

ACTIVATE MSDIALOG oDlg1 CENTERED

oFont:End()

Return
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ImpExp   ³ Autor ³ Kelly Christine Lopes ³ Data ³ 05/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica o Caminho onde Sera Buscado o Arquivo de Importa- ³±±
±±³          ³                                                            ³±±
±±³          ³ Parametros: 1 - Por Email                                  ³±±
±±³          ³             2 - No Disquete (Drive A:)                     ³±±
±±³          ³                                                            ³±±
±±³          ³ O nome do Arquivo de Exportacao do PA1 e' KPA1ddmm.DBF     ³±±
±±³          ³ O nome do Arquivo de Exportacao do PA2 e' KPA2ddmm.DBF     ³±±
±±³          ³ onde, "dd" corresponde ao dia e "mm" corresponde ao mes da ³±±
±±³          ³ Data do Sistema.                                           ³±±
±±³          ³                                                            ³±±
±±³          ³ Se for escolhido o Botao "Email", os arquivos serao busca- ³±±
±±³          ³ dos na Pasta \AP5\RECEBER. Se for escolhido o Botao "Disque³±±
±±³          ³ te", os arquivos serao buscados no Drive A:                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³20.05.05³081999³Mudança no nome dos arquivos importados/  ³±±
±±³            ³        ³      ³exportados para evitar sobreposicao quando³±±
±±³            ³        ³      ³se usa job.                               ³±±
±±³            ³        |      |O nome do Arquivo de Exportacao do PA1 e' ³±±
±±³            ³        |      |Sequencial + PHOTOPA1.0 + no. Filial      ³±±
±±³            ³        |      |O nome do Arquivo de Exportacao do PA2 e' ³±±
±±³            ³        |      |Sequencial + PHOTOPA2.0 + no. Filial      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Danilo Calil³13.01.06³090166³Ao clicar no Botao Importacao, verifica se³±±
±±³            ³        ³      ³existem arquivos de Guia para importar.   ³±±
±±³            ³        ³      ³Tendo, grava na pasta \RECEBER.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Danilo Calil³13.01.06³092488³Apos realizar as importacoes dos arquivos ³±±
±±³            ³        ³      ³apaga os temporarios na pasta informada   ³±±
±±³            ³        ³      ³no STARTPATH.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Danilo Calil³17.07.06³098536³Retirado todo nome que tenha Kodak, e tro-³±±
±±³            ³        ³      ³cado por PHOTO.                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ImpExp(cParam,_lJob)

Local cDiret												//Armazena o diretorio para importacao
Local cArqPA1												//Arquivo PA1
Local cArqPA2												//Arquivo PA2
Local aDirect   := {}										//Array com os arquivos
Local lContinua := .T. 										//Valida se cotinua a importacao
Local cOrigPA1												//Verifica a origem do PA1
Local cOrigPA2												//Verifica a origem do PA2
Local nPosArqPA1:= 0 										//variavel com a posição do arquivo PA1 no array a Direct
Local nPosArqPA2:= 0 										//variavel com a posição do arquivo PA2 no array a Direct
Local cKDir556  := KAjustaDir(SuperGetMv("MV_KDIR556")) 	//Armazena o conteudo da variavel (diretorio)
Local cVerStPath:= GetSrvProfString("STARTPATH","")        	//Armazena o StartPath do INI do Servidor
Local aArq		:= {}										//Arquivos a serem renomeados

cArqPA1 	:= "??PHOTOPA1.0*"
cArqPA2 	:= "??PHOTOPA2.0*"

If cParam == 1 //Email                             

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se estiver o parametro MV_KDIR556 nao efetua importa³
	//³cao de arquivos por email                           ³
	//³                                                    ³
	//³02/12/2005 - Fabio Fongaro                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cKDir556)
		//MV_KDIR556: Buscando arquivos do diretorio 
		ConOut(STR0051+cKDir556)
		K556Dir()
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A Exportacao Sera Buscada na Pasta \AP5\RECEBER.    		 ³
	//³ Esta Pasta e utilizada para Recebimento de Emails.			 ³
	//³ Verifica a Existencia da Pasta \AP5\RECEBER.           		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cDiret 	:= OemToAnsi("\RECEBER\")	//Nao sera traduzida o nome da pasta    

	aDirect := DIRECTORY("\*.*","D")
	
	If ASCAN(aDirect,{|x| ALLTRIM(x[1]) == "RECEBER"}) == 0 
		If !_lJob 
			MsgInfo(OemToAnsi(STR0010),OemToAnsi(STR0009)) 
			// "A pasta \AP5\RECEBER nao foi encontrada. Nao e possivel efetuar a Importacao dos Envelopes. Verifique."
		Else
			KConOut(STR0041)		//"--> Nao existe a pasta \RECEBER"
		EndIf	
		lContinua := .F.
	EndIf	
Else //disquete
  
    cDiret  := ("A:\")
    MsgInfo(OemToAnsi(STR0012),OemToAnsi(STR0009))		// "Insira o Disquete no Drive A: "
  
Endif 
   
If lContinua                                             

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso o parametro MV_KDIR556 estiver em branco ,³
	//³busca os arquivos da Guia na conta de e-mail e ³
	//³baixa na pasta \RECEBER\.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If Empty(cKDir556)

			KBxEmail ("KDK-002",.F.)

	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso exista algum arquivo como ??KODAK*.*, renomeia³
	//³para ??PHOTO*.*, em seguida, executa a importacao  ³
	//³com este nome.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If File(cDiret + "??KODAK*.*")
	    aArq := Array(aDir(cDiret + "??KODAK*.*"))
	    aDir(cDiret + "??KODAK*.*",aArq)
	    aEval(aArq,{|cFile| FReName(cDiret + cFile,cDiret + SubStr(cFile,0,2) + "PHOTO" + SubStr(cFile,8,Len(cFile)))})
	EndIf
   
   //somente o conteudo da pasta Receber
   aDirect:= DIRECTORY(cDiret + "??PHOTOPA*.*","D")

   //Verifica a existencia dos arquivos PHOTOPA1.* e PHOTOPA2.*   
   If !File(cDiret + cArqPA1)
      If !_lJob 
         If cParam == 1
            MsgInfo(OemToAnsi(STR0019),OemToAnsi(STR0009)) 
	       		    // "O Arquivo PHOTOPA1.* nao foi encontrado na Pasta \AP5\RECEBER. Nao e possivel efetuar a Importacao. Verifique."
         Else 
    	    MsgInfo(OemToAnsi(STR0021),OemToAnsi(STR0009)) 
  		            // "O Arquivo PHOTOPA1.* nao foi encontrado no Drive A:. Nao e possivel efetuar a Importacao. Verifique."
         EndIf
      Else
         KConOut(STR0042)	 	//"--> Nao existe o arquivo PHOTOPA1.*"
      EndIf	
      lContinua := .F.

   Else                
      If !File(cDiret + cArqPA2)	
         If !_lJob 
            If cParam == 1
               MsgInfo(OemToAnsi(STR0020),OemToAnsi(STR0009)) 
		    		    // "O Arquivo PHOTOPA2.* nao foi encontrado na Pasta \AP5\RECEBER. Nao e possivel efetuar a Importacao. Verifique."
		    Else
    	       MsgInfo(OemToAnsi(STR0022),OemToAnsi(STR0009)) 
			           // "O Arquivo PHOTOPA2.* nao foi encontrado no Drive A:. Nao e possivel efetuar a Importacao. Verifique."  		    
		    EndIf		    
         Else
            KConOut(STR0043)		//"--> Nao existe o arquivo PHOTOPA2.*"
         EndIf 
         lContinua := .F.
      Endif 
   Endif 
EndIf   
   
If lContinua
   //Ordena o aDirect pois o mesmo pega os arquivos em ordem que nao nos interessa
   //Nos interessa pegar os pares de arquivos PA1 e PA2 ex: 01PHOTOPA1.010 e 01PHOTOPA2.010 na sequencia
   aDirect := aSort( aDirect,,, { |x, y| (SubStr( x[1],1,2) + SubStr( x[1],10,1) + SubStr( x[1],12,3)) ;
                                                                      <;
                                          (SubStr( y[1],1,2) + SubStr( y[1],10,1) + SubStr( y[1],12,3))})

   While Len(aDirect) > 0
      nPosArqPA1  := ASCAN(aDirect,{|x| Substr(x[1],3,8) == "PHOTOPA1"})
      nPosArqPA2  := ASCAN(aDirect,{|x| Substr(x[1],3,8) == "PHOTOPA2"})	        
      If nPosArqPA1 > 0 .AND. nPosArqPA2 > 0 	        
         cArqPA1     := aDirect[nPosArqPA1][1]
         cArqPA2     := aDirect[nPosArqPA2][1]	        
         cOrigPA1	   := cDiret+cArqPA1
         cOrigPA2	   := cDiret+cArqPA2			
         
         If	__COPYFILE(cOrigPA1,cArqPA1) == .F.
            MsgInfo(OemToAnsi(STR0024)) // "Nao foi possivel copiar o Arquivo do Drive A:. Verifique."
	        lContinua := .F.
	     Else
	        If	__COPYFILE(cOrigPA2,cArqPA2) == .F.
	           MsgInfo(OemToAnsi(STR0024)) // "Nao foi possivel copiar o Arquivo do Drive A:. Verifique."				
	           lContinua := .F.                             
	        EndIf
	     EndIf
	
      Else   
		 MsgInfo("Um dos arquivos *PHOTOPA1.* ou *PHOTOPA2.* nao foram encontrados no drive A:. Verifique.") 
		 lContinua := .F.
      EndIf   
  
      If lContinua
         Kx471Imp(cArqPA1, cArqPA2,_lJob, cDiret)      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Apos utilizar os temporarios, apaga do StartPath³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Ferase(cVerStPath+cArqPA1)
		Ferase(cVerStPath+cArqPA2)
      EndIf                      
     
      //apaga os arquivos da 1a. e 2a. posicao do aDirect
                 //posicao que deseja apagar
      aDel(aDirect,1)
      aDel(aDirect,1)
      aSize(aDirect, Len(aDirect)-2)			    
   End //while    
Else
   If _lJob
      KConOut(STR0045)		//"--> Nenhum envelope foi importado"
   EndIf			       
EndIf          

If !_lJob
	oDlg1:End()
EndIf

Return
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ImpEnv   ³ Autor ³ Kelly Christine Lopes ³ Data ³ 05/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetua a Importacao dos Arquivos PA1 e PA2.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Analista  ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³07/09/05³002135³Permitir ou Nao importar envelopes dupli- ³±±
±±³            ³        ³200500³cados de acordo com o parametro MV_KDUPENV³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Danilo Calil³13/03/06³091625³Reposiciona o TA1 (PA1) apos verificar o  ³±±
±±³			   ³		³	   ³arquivo se permite incluir envelopes      ³±±
±±³			   ³		³	   ³duplicados. Pois apos esta leitura, se    ³±±
±±³			   ³		³ 	   ³mantinha no final de arquivo, e caso o PA1³±±
±±³			   ³		³	   ³estivesse vazio, nao importava.			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpEnv(_lJob)
Local nCont	     :=	0		//Variavel para controle de For 
Local nPos   	 :=	0		//Verifica posicao de campo
Local cCampo				//Nome de campo do PA1
Local cValor				//Valor de campo do PA1
Local cChave 	 := ""		//Armazena chave para busca
Local _lImp      := .F.		//Verifica se importou
Local cPrecifica := "S"		//Se permite precificar
Local lEnvDupl   := .T.  	//verifica se e possivel incluir envelopes duplicados atraves do parametro MV_KDUPENV
Local lReenviaTerc := .F.  //Controla se eh reenvio a terceiros(apos reutilizacao) 

Private _aBxGuia := {}

DbSelectArea("TA1")   
ProcRegua(RecCount())
dbGoTop()
                 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varre o arquivo e verifica se exite pelo menos um envelope ³
//³com o mesmo numero na base e devolve falso se o parametro  ³
//³mv_kdupenv nao permitir envelopes duplicados.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !EOF() .AND. lEnvDupl    
	// Importacao de envelopes de terceiros
	IncProc()
	If TA1->PA1_TIPGUI <> "D"	 		
		//Nao grava o envelope se o parametro MV_KDUPENV nao permitir incluir envelope que ja existam no sistema
		If !KDupEnv(TA1->PA1_ENVELO)
			lEnvDupl:= .F.
		Endif 
   	Endif
   	DbSkip()
End                     
     
If lEnvDupl	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona novamente no arquivo TA1 para iniciar a ³
	//³importacao da Guia.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("TA1")   
	ProcRegua(RecCount())
	dbGoTop()                                        
	While !Eof() 
	
		IncProc()
	
		If TA1->PA1_TIPGUI == "D"
			cChave := TA1->PA1_CLIORG+TA1->PA1_LOJORG
		ElseIf TA1->PA1_TIPGUI == "R"
			cChave := TA1->PA1_CLIGUI+TA1->PA1_LOJGUI
		Else
			If !_lJob
				MsgInfo(OemToAnsi(STR0032),OemToAnsi(STR0035))
				//"O envelope "+TA1->PA1_ENVELO+" nao pode ser importado porque esta em uma guia MANUAL" ### "Envelope nao importado"
			Else
				KConOut("--> "+OemToAnsi(STR0032))
			EndIf
			TA1->(DbSkip())
			Loop
		Endif
		
		DbSelectArea("PA1")
		DbSetOrder(1)	// FILIAL+ENVELO+CODCLI+LOJA
		If	MsSeek(xFilial("PA1")+TA1->PA1_ENVELO+cChave)
			If	PA1->PA1_FLGSTA == "F" // O envelope ja foi faturado
				If !_lJob
					MsgInfo(OemToAnsi(STR0040),OemToAnsi(STR0035))	//"Envelope nao importado" //"O envelope "+TA1->PA1_ENVELO+" ja esta faturado!"
				Else
					KConOut("--> "+OemToAnsi(STR0040))	//"O envelope "+TA1->PA1_ENVELO+" ja esta faturado!"
				EndIf
				DbSelectArea("TA1")		
				DbSkip()
				Loop				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Status = "V"(Reenvio a Terceiros) - contempla a situacao em que³
			//³um envelope reutilizado e reenviado a terceiro. Neste caso,deve³
			//³permitir a importacao                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf TA1->PA1_TIPGUI == "R" .AND. TA1->PA1_FLGSTA <> "V"
				If !_lJob
					MsgInfo(OemToAnsi(STR0048),OemToAnsi(STR0035))	//"O envelope "+TA1->PA1_ENVELO+" ja foi importado!"	
				Else
					KConOut("--> "+OemToAnsi(STR0048))	//"O envelope "+TA1->PA1_ENVELO+" ja foi importado!"
				EndIf
				DbSelectArea("TA1")		
				DbSkip()
				Loop			
			ElseIf TA1->PA1_TIPGUI == "D" .AND. !(PA1->PA1_FLGSTA $ "E|V")
				If !_lJob
					MsgInfo(OemToAnsi(STR0048),OemToAnsi(STR0035))	//"O envelope "+TA1->PA1_ENVELO+" ja foi importado!"
				Else
					KConOut("--> "+OemToAnsi(STR0048))	//"O envelope "+TA1->PA1_ENVELO+" ja foi importado!"
				EndIf
				DbSelectArea("TA1")		
				DbSkip()
				Loop						
			Else
				RecLock("PA1",.F.)
			Endif
		Else
			If TA1->PA1_TIPGUI == "D" 	// Retorno de envelope de terceiros
				If !_lJob
					MsgInfo(OemToAnsi(STR0029)+TA1->PA1_ENVELO,OemToAnsi(STR0009)) // "Nao foi localizado o envelope " ### "Atencao"
				Else
					KConOut("--> "+OemToAnsi(STR0029)+TA1->PA1_ENVELO)
				EndIf
				DbSelectArea("TA1")
				DbSkip()
				Loop
			Endif
			RecLock("PA1",.T.)
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o envelope ja foi baixado na guia e nao permite importar novamente.³
		//³Nao valida para Status Reenvio a Terceiros("V") porque a guia do envelope      ³
		//³importada ja vai estar baixada. Deve criar uma nova guia. O status "V" ocorre  ³
		//³quando reutiliza o envelope e,em seguida,reenvia a terceiros para precificacao ³		
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lReenviaTerc  := (TA1->PA1_FLGSTA == "V" .OR. PA1->PA1_FLGSTA == "V")
		If !lReenviaTerc
			DbSelectArea("PA4")
			DbSetOrder(2)
			If MsSeek(xFilial("PA4")+TA1->PA1_ENVELO+cChave) .AND. !Empty(PA4->PA4_DTBAIX)
				If !_lJob
					MsgInfo(OemToAnsi(STR0036+PA4->PA4_GUIA),OemToAnsi(STR0035))	
					//"O envelope "+TA1->PA1_ENVELO+" ja esta baixado na guia "  ### "Envelope nao importado"
				Else
					KConOut("--> "+OemToAnsi(STR0036+PA4->PA4_GUIA))
				EndIf
				DbSelectArea("TA1")
				DbSkip()
				Loop
			EndIf
		Endif
		If TA1->PA1_TIPGUI <> "D"
			DbSelectArea("SA1")
			DbSetOrder(1)
			If !MsSeek(xFilial("SA1")+TA1->PA1_CLIGUI+TA1->PA1_LOJGUI)
				If !_lJob
					MsgInfo(OemToAnsi(STR0033),OemToAnsi(STR0035))	
					//"Cliente "+TA1->PA1_CLIGUI+"/"+TA1->PA1_LOJGUI+" nao existe!" ### "Envelope nao importado"
				Else
					KConOut("--> "+OemToAnsi(STR0033))	//"Cliente "+TA1->PA1_CLIGUI+"/"+TA1->PA1_LOJGUI+" nao existe!"
				EndIf
				DbSelectArea("PA1")			
				MsUnlock()
				DbSelectArea("TA1")
				TA1->(DbSkip())
				Loop			
			EndIf
		ElseIf TA1->PA1_TIPGUI == "D"
			//Verifica se ira utilizar o preco do Fornecedor da guia
			DbSelectArea("SA2")	
			DbOrderNickName("KEXSA22")
			If MsSeek(xFilial("SA2")+TA1->PA1_CODCLI+TA1->PA1_LOJA)
				cPrecifica := IIF(Empty(SA2->A2_KUSAPRE),"S",SA2->A2_KUSAPRE)			
			EndIf
		EndIf		
	
		//Marca que pelo menos um envelope foi importado
		_lImp := .T.	
	
		If _lJob
			KConOut(STR0046+TA1->PA1_ENVELO)		//"--> Inicio da importacao do envelope "
		EndIf
		
		DbSelectArea("TA1")		
		For nCont := 1 To Fcount() // Qtde de Campos Existentes
			DbSelectArea("TA1")
			cCampo	:= FieldName(nCont)
			
			If TA1->PA1_TIPGUI <> "D"		// Importacao de envelopes de terceiros 
				If	ALLTRIM(cCampo) == "PA1_FILIAL" // Filial
					cValor	:=	xFilial("PA1")
				ElseIf	ALLTRIM(cCampo) == "PA1_CODCLI" // Codigo do Cliente
					cValor	:=	TA1->PA1_CLIGUI 	//cCliente
				ElseIf	ALLTRIM(cCampo) == "PA1_LOJA" // Loja do Cliente
					cValor	:=	TA1->PA1_LOJGUI	//cLojaCli
				ElseIf	ALLTRIM(cCampo) == "PA1_NOMCLI" // Nome do Cliente
					cValor	:=	SA1->A1_NOME
				ElseIf	ALLTRIM(cCampo) == "PA1_FLGSTA" // Status do envelope
					cValor	:=	"R"     // Grava envelope como captado na importacao
					//Grava status do envelope
					GravaPA5(dDataBase,TA1->PA1_ENVELO,"R",Subst(cUsuario,7,13),TA1->PA1_CLIGUI,TA1->PA1_LOJGUI,xFilial("PA1"),Time())
				ElseIf	ALLTRIM(cCampo) == "PA1_CLIORG" // Cliente origem
					cValor	:=	TA1->PA1_CODCLI
				ElseIf	ALLTRIM(cCampo) == "PA1_LOJORG" // Loja do cliente origem
					cValor	:=	TA1->PA1_LOJA
				ElseIf	ALLTRIM(cCampo) == "PA1_TELCLI" 	// Telefone do Cliente
					If Empty(SA1->A1_TEL)
						cValor 	:= "0"
					Else
						cValor	:=	SA1->A1_TEL
					Endif
				Else
					cValor   := FieldGet(FieldPos(cCampo))
				Endif
				
				DbSelectArea("PA1")
				nPos    	:= FieldPos(cCampo)
				FieldPut(nPos,cValor)
			Else // Retorno de envelopes enviados a terceiros
				If	ALLTRIM(cCampo) == "PA1_FLGSTA"
					cValor 	:= 	"N"	//	Retorno de Terceiros
					//Grava status do envelope
					GravaPA5(dDataBase,TA1->PA1_ENVELO,"N",Subst(cUsuario,7,13),TA1->PA1_CLIORG,TA1->PA1_LOJORG,xFilial("PA1"),Time())
					DbSelectArea("PA1")
					nPos    	:= FieldPos(cCampo)
					FieldPut(nPos,cValor)
					If ASCAN(_aBxGuia,{|x| x = TA1->PA1_ENVELO+TA1->PA1_CLIORG+TA1->PA1_LOJORG }) == 0
						AADD(_aBxGuia,{TA1->PA1_ENVELO+TA1->PA1_CLIORG+TA1->PA1_LOJORG})
					EndIf
				Endif
			Endif
			DbSelectArea("TA1")
		Next nCont
		DbSelectArea("PA1")
		MsUnlock()
	
		//Apago todos os itens do PA2 quando for importar para nao gerar inconsistencias
		//quando a loja que fez o servico alterou a ordem de um dos produtos ou quando na
		//remessa para a loja os servicos nao forem incluidos nos envelopes
		DbSelectArea("PA2")
		DbSetOrder(1)
		MsSeek(xFilial("PA2")+TA1->PA1_ENVELO+cChave)
		While !PA2->(Eof()) .AND. PA2->PA2_FILIAL == xFilial("PA2") .AND. ;
			PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA == TA1->PA1_ENVELO+cChave
			RecLock("PA2",.F.)
			DbDelete()
			MsUnlock()
			PA2->(DbSkip())
		End
		
		DbSelectArea("TA2")
		If 	MsSeek(xFilial("TA2")+TA1->PA1_ENVELO+TA1->PA1_CODCLI+TA1->PA1_LOJA)
			While !Eof() .AND. xFilial("TA2") == TA1->PA1_FILIAL .AND. TA2->PA2_ENVELO == TA1->PA1_ENVELO .AND.;
				TA2->PA2_CLIENT == TA1->PA1_CODCLI .AND. TA2->PA2_LOJA == TA1->PA1_LOJA
	
				//Deste modo sempre crio um registro novo no PA2 apos ter apagados os dados anteriores			
				RecLock("PA2",.T.)
							
				For nCont := 1 To Fcount() // Qtde de Campos Existentes
					DbSelectArea("TA2")
					cCampo	:= FieldName(nCont)
	
					If	ALLTRIM(cCampo) == "PA2_FILIAL" // Filial
						cValor	:=	xFilial("PA2")
					ElseIf ALLTRIM(cCampo) == "PA2_CLIENT" .AND. TA1->PA1_TIPGUI <> "D"	// Codigo do Cliente
						cValor	:=	TA1->PA1_CLIGUI	
					ElseIf ALLTRIM(cCampo) == "PA2_LOJA" .AND. TA1->PA1_TIPGUI <> "D"	// Loja do Cliente
						cValor	:=	TA1->PA1_LOJGUI
					ElseIf ALLTRIM(cCampo) == "PA2_CLIENT" .AND. TA1->PA1_TIPGUI == "D"	// Codigo do Cliente
						cValor	:=	TA1->PA1_CLIORG
					ElseIf ALLTRIM(cCampo) == "PA2_LOJA" .AND. TA1->PA1_TIPGUI == "D"	// Loja do Cliente
						cValor	:=	TA1->PA1_LOJORG
					Elseif ALLTRIM(cCampo) == "PA2_VRUNIT" .AND. TA1->PA1_TIPGUI == "D" .AND. Substr(cPrecifica,1,1) == "N"
						DbSelectArea("SB0")
						DbSetOrder(1)
						MsSeek(xFilial("SB0")+TA2->PA2_PRODUT)
						cValor 	:= VerTab(2)		//Busca preco
					Else
						cValor   := FieldGet(FieldPos(cCampo))
					Endif
						
					DbSelectArea("PA2")
					nPos    	:= FieldPos(cCampo)
					FieldPut(nPos,cValor)
					
					DbSelectArea("TA2")
				Next nCont
				DbSelectArea("PA2")
				MsUnlock()
				
				DbSelectArea("TA2")
				DbSkip()
			End
		Endif
	
		If Len(_aBxGuia) > 0
			BxGuia()
			_aBxGuia := {}
		EndIf
	
		If _lJob
			KConOut(STR0047+TA1->PA1_ENVELO)		//"--> Fim da importacao do envelope "
		EndIf
				
		DbSelectArea("TA1")
		DbSkip()
	End
Endif    

Return(_lImp)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ BxGuia   ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 08/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca no PA4 que o envelope foi baixado e no PA3.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 										   		  		     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function BxGuia()

Local _nX
Local _cGuia := Space(6)
Local lBaixaTotal := .T.
Local lAtuPA4     := .F.    //Controla se encontrou registro no PA4

For _nX := 1 To Len(_aBxGuia)

	_cGuia := Space(6)
	lBaixaTotal := .T.	
	lAtuPA4     := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Marca que o envelope foi baixado na guia.                            ³
	//³Podem haver mais de uma guia com o mesmo numero de envelope nos casos³
	//³em que reenvia a terceiros apos reutilizacao do envelope             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("PA4")
	DbSetOrder(2)
	MsSeek(xFilial("PA4")+_aBxGuia[_nX,1])
	While !Eof() .AND. xFilial("PA4")+_aBxGuia[_nX,1] == PA4->PA4_FILIAL+PA4->PA4_ENVELO .AND. !lAtuPA4
	    If !Empty(PA4->PA4_DTBAIX)
	       DbSkip()
	       Loop
	    Endif
		_cGuia := PA4->PA4_GUIA
		RecLock("PA4",.F.)
		PA4->PA4_DTBAIX := dDataBase
		PA4->PA4_RESPBX := Subst(cUsuario,7,13)
		MsUnlock()
		lAtuPA4  := .T.
	End	
	If lAtuPA4
		//A mudanca no status do PA1 (PA1_FLGSTA) e a gravacao do historico
		//do envelope (PA5) ja e feita na gravacao do mesmo neste programa
		DbSelectArea("PA1")
		DbSetOrder(1)
		MsSeek(xFilial("PA1")+PA4->PA4_ENVELO+PA4->PA4_CODCLI+PA4->PA4_LOJA)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifico se tem que gerar pedido para o envelope de cliente com faturamento em batch ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		If ExistBlock("KEXA310")
			// Chamada para integracao entre LOJA e faturamento - M Farineli
			KEXA310(PA4->PA4_ENVELO,PA4->PA4_CODCLI,PA4->PA4_LOJA,"P")
		EndIf						
	EndIf

	//Verifica se todos os envelopes da guia foram baixados
	DbSelectArea("PA4")
	DbSetOrder(1)
	MsSeek(xFilial("PA4")+_cGuia)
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
		DbSelectArea("PA3") 
		DbSetOrder(1) 	// FILIAL+GUIA
		If MsSeek(xFilial("PA3")+_cGuia)
			RecLock("PA3",.F.)
			PA3->PA3_FLAGBX  	:= "S" // Houve Baixa Total
			MsUnlock()
		Endif	
	EndIf	
Next _nX

Return


/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Kx471Imp ³ Autor ³ Marileia A.F. de Moura³ Data ³ 18/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Importa mais de um arquivo                                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Kx471Imp(cArqPA1, cArqPA2, _lJob, cDiret)

dbUseArea(.T.,,cArqPA1,"TA1",.F.,.F.)
	
dbUseArea(.T.,,cArqPA2,"TA2",.F.,.F.)
cTrabPA2 := CriaTrab(nil,.f.)
DbSelectArea("TA2")
cIndexPA2 :="PA2_FILIAL+PA2_ENVELO+PA2_CLIENT+PA2_LOJA+PA2_ITEM"
	
If !_lJob
	IndRegua("TA2",cTrabPA2,cIndexPA2,,,OemToAnsi(STR0015))
Else
	IndRegua("TA2",cTrabPA2,cIndexPA2,,,,.F.)	
EndIf

dbgotop()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Permite Imprimir os Envelopes antes de Efetuar a Importacao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !_lJob
	If MsgYesNo(OemToAnsi(STR0023),OemToAnsi(STR0009))	// Deseja Imprimir o Envelopes Antes de Importar ?
  		KEXR470() // Impressao Envelopes
		If !MsgYesNo(OemToAnsi(STR0034),OemToAnsi(STR0009))	//"Confirma importacao ?"  		
			oDlg1:End()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Fecha Arquivos de Exportacao                     			 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("TA1")
			TA1->(dbCloseArea())
			DbSelectArea("TA2")
			TA2->(dbCloseArea())				
			Return			
		EndIf
  	EndIf	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia Importacao											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !_lJob	
	Processa({|| _lImportou := IMPENV(_lJob)},OemToAnsi(STR0013)) 	// "Importando Arquivos... Aguarde... "
Else
	_lImportou := IMPENV(_lJob)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha Arquivos de Exportacao                        			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TA1")
TA1->(dbCloseArea())
DbSelectArea("TA2")
TA2->(dbCloseArea())
                            

If _lImportou
	KMoveArq(cDiret + cArqPA1,"\RECEBIDOS\")			//move o arquivo que foi recebido - funcao do Hruschka
	KMoveArq(cDiret + cArqPA2,"\RECEBIDOS\")			//move o arquivo que foi recebido - funcao do Hruschka
	If !_lJob
		MsgInfo(OemToAnsi(STR0014)+cDiret+CHR(13)+;
		OemToAnsi(STR0049),OemToAnsi(STR0009))	
		// "Os arquivos importados foram movidos para a pasta \RECEBIDOS" ### 	"Arquivos Importados com Sucesso. "
	Else
		KConOut("--> "+STR0014+cDiret)
		KConOut("--> "+STR0049)		
		//"Os arquivos importados foram movidos para a pasta \RECEBIDOS"
	EndIf	
Else
	KMoveArq(cDiret + cArqPA1,"\NAORECEB\")			//include - move o arquivo que foi recebido - funcao do Hruschka
	KMoveArq(cDiret + cArqPA2,"\NAORECEB\")			//include - move o arquivo que foi recebido - funcao do Hruschka			
	If !_lJob
		MsgInfo(OemToAnsi(STR0039)+CHR(13)+;
		OemToAnsi(STR0050),OemToAnsi(STR0009))		
		//"Os arquivos nao importados foram movidos para a pasta \NAORECEB" ### "Arquivos nao importados!"	include
	Else
		KConOut("--> "+STR0039)		//"Arquivos nao importados!"
		KConOut("--> "+STR0050) 		//"Os arquivos nao importados foram movidos para a pasta \NAORECEB"
	EndIf
EndIf

Return
