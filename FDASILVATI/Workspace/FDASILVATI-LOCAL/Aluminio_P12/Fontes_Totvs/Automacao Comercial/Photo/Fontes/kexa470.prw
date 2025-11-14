#Include "FiveWin.ch"
#Include "Kexa470.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Kexa470	³ Autor ³ Kelly Christine Lopes ³ Data ³ 05/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Importacao de Envelopes de Terceiros (PA1 e PA2)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja								 			   		           ³±±
±±³ Alteracao| Mauricio Canalle - 28/05/2001                              ³±±  
±±³          | - Gravacao dos campos PA1_CLIORG/PA1_LOJORG e gravacao do  ³±±  
±±³          | campo PA1_FLGSTA com "R" para importar como envelopes como ³±±  
±±³          | captados                                                   ³±±  
±±³          | - Trata FunName() = KEXA760 para importacao de envelopes   ³±±  
±±³          | enviados a terceiros                                       ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Kexa470()

//Substitui o KEXA470 com as novas funcionalidades da versao 7.10
KEXA471()

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Variaveis           				        			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local    aOpc := {"Sim","Nao"}
Private  oDlg1, oFont, cParam
Private  cCliente	:=	CriaVar("PA1_CODCLI")
Private  cLojaCli	:=	CriaVar("PA1_LOJA")
Private  cPrecifica := "S"
Private  oButton1, oButton2  
Private  cTrabPA2, cIndexPA2                  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria a Tela Inicial                                 			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFINE MSDIALOG oDlg1 FROM 39,85 TO 390,330 TITLE OemToAnsi(STR0001) PIXEL OF oMainWnd // "Importacao de Envelopes de Terceiros"
DEFINE FONT oFont NAME "Ms Sans Serif" BOLD
@ 7,4 		TO 57, 121	LABEL OemToAnsi(STR0002) OF oDlg1  PIXEL // "Objetivo do Programa"

If Alltrim(FunName()) # "KEXA760"
	@ 108,7  	SAY OemToAnsi(STR0003)	SIZE 48, 7 OF oDlg1 PIXEL // "Cod. Cliente: "
	@ 121,7  	SAY OemToAnsi(STR0004)	SIZE 48, 7 OF oDlg1 PIXEL // "Loj. Cliente: "
	@ 109,47 	MSGET cCliente				SIZE 36, 9 OF oDlg1 PIXEL	F3 "SA1"	VALID	ExistCpo("SA1") 
	@ 122,47 	MSGET cLojaCli				SIZE 36, 9 OF oDlg1 PIXEL 	Valid(BuscaCli())
Else
	@ 108,09  	SAY OemToAnsi(STR0028)	SIZE 60, 7 OF oDlg1 PIXEL // "Precifica Envelope?"
	@ 108,70  	COMBOBOX cPrecifica ITEMS aOpc SIZE 38, 7 OF oDlg1 PIXEL //"Sim/Nao"
Endif	                          

@ 158,30   	BUTTON  oButton1 Prompt OemToAnsi(STR0016)  Size 25,15 Pixel Action ImpExp(1)   of oDlg1 // Por Email
@ 158,60   	BUTTON  oButton2 Prompt OemToAnsi(STR0017)  Size 25,15 Pixel Action ImpExp(2)   of oDlg1 // Disquete  

// Este programa efetua a  Impor 
// tacao de Envelopes de  Tercei 
// ros. Informe o Codigo e  Loja
// do seu Cliente.               

If Alltrim(FunName()) # "KEXA760"
	@ 19,15 		SAY OemToAnsi(STR0005 + STR0006 + STR0007 + STR0008) SIZE 100, 60 OF oDlg1 PIXEL FONT oFont
Else
	@ 19,15 		SAY OemToAnsi(STR0025 + STR0026 + STR0027) SIZE 100, 60 OF oDlg1 PIXEL FONT oFont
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpExp(cParam)

Local	cDiret, cArqPA1, cArqPA2, cArq
Local aDirect	 := {}
Local	lContinua := .T.
Local	cOrigPA1, cOrigPA2
Local   cKDir556  := KAjustaDir(SuperGetMv("MV_KDIR556")) //Armazena o conteudo do parametro (diretorio)

cArqPA1 	:= "KODAKPA1.DBF"
cArqPA2 	:= "KODAKPA2.DBF"

If cParam == 1 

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
	aDirect := DIRECTORY("\*.*","D")
	If ASCAN(aDirect,{|x| ALLTRIM(x[1]) == "RECEBER"}) == 0
		MsgInfo(OemToAnsi(STR0010),OemToAnsi(STR0009)) 
		// "A pasta \AP5\RECEBER nao foi encontrada. Nao e possivel efetuar a Importacao dos Envelopes. Verifique."
		lContinua := .F.
	Else
		If	!File("\RECEBER\KODAKPA1.DBF")
			MsgInfo(OemToAnsi(STR0019),OemToAnsi(STR0009)) 
    		// "O Arquivo KODAKPA1.DBF nao foi encontrado na Pasta \AP5\RECEBER. Nao e possivel efetuar a Importacao. Verifique."
			lContinua := .F.
		Else                
			If	!File("\RECEBER\KODAKPA2.DBF")
				MsgInfo(OemToAnsi(STR0020),OemToAnsi(STR0009)) 
	    		// "O Arquivo KODAKPA2.DBF nao foi encontrado na Pasta \AP5\RECEBER. Nao e possivel efetuar a Importacao. Verifique."
				lContinua := .F.
		   Endif
		Endif
	Endif

	cDiret 	:= OemToAnsi(STR0011)	// \RECEBER\

	cArqPA1 	:= cDiret+cArqPA1
	cArqPA2 	:= cDiret+cArqPA2
	
Else

   MsgInfo(OemToAnsi(STR0012),OemToAnsi(STR0009))		// "Insira o Disquete no Drive A: "
   
	If	!File("A:\KODAKPA1.DBF")
		MsgInfo(OemToAnsi(STR0021),OemToAnsi(STR0009)) 
		// "O Arquivo KODAKPA1.DBF nao foi encontrado no Drive A:. Nao e possivel efetuar a Importacao. Verifique."
		lContinua := .F.
	Else                
		If	!File("A:\KODAKPA2.DBF")
			MsgInfo(OemToAnsi(STR0022),OemToAnsi(STR0009)) 
			// "O Arquivo KODAKPA2.DBF nao foi encontrado no Drive A:. Nao e possivel efetuar a Importacao. Verifique."
			lContinua := .F.
	   Else
			cOrigPA1	:= "A:\"+cArqPA1
			cOrigPA2	:= "A:\"+cArqPA2
		
			If	__COPYFILE(cOrigPA1,cArqPA1) == .F.
				MsgInfo(OemToAnsi(STR0024)) // "Nao foi possivel copiar o Arquivo do Drive A:. Verifique."
				lContinua := .F.
			Else
				If	__COPYFILE(cOrigPA2,cArqPA2) == .F.
					MsgInfo(OemToAnsi(STR0024)) // "Nao foi possivel copiar o Arquivo do Drive A:. Verifique."				
					lContinua := .F.
				Endif
			Endif
			cDiret := "A:"       	   
	   Endif
	Endif

Endif

If	lContinua
	dbUseArea(.T.,,cArqPA1,"TA1",.F.,.F.)
	
	dbUseArea(.T.,,cArqPA2,"TA2",.F.,.F.)
	cTrabPA2 := CriaTrab(nil,.f.)
	DbSelectArea("TA2")
	cIndexPA2 :="PA2_FILIAL+PA2_ENVELO+PA2_CLIENT+PA2_LOJA+PA2_ITEM"
	IndRegua("TA2",cTrabPA2,cIndexPA2,,,OemToAnsi(STR0015))
	dbgotop()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Permite Imprimir os Envelopes antes de Efetuar a Importacao  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If MsgYesNo(OemToAnsi(STR0023),OemToAnsi(STR0009))	// Deseja Imprimir o Envelopes Antes de Importar ?
  		KEXR470() // Impressao Envelopes
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicia Importacao											 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Processa({|| IMPENV()},OemToAnsi(STR0013)) 	// "Importando Arquivos... Aguarde... "
	
		MsgInfo(OemToAnsi(STR0014)+cDiret,OemToAnsi(STR0009))	// "Arquivos Importados com Sucesso. "
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha Arquivos de Exportacao                        			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TA1")
	dbCloseArea()
	dbSelectArea("TA2")
	dbCloseArea()		

	FErase(cArqPa1+".DBF")
	FErase(cArqPa2+".DBF")	
	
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpEnv()

Local	nCont	:=	0 
Local	nPos	:=	0
Local	cCampo, cValor
Local   cChave 	:= ""

dbSelectArea("TA1")   
ProcRegua(RecCount())
dbGoTop()
                                        
While !Eof()    
   	IncProc()
   
   	If 	Alltrim(FunName()) == "KEXA760"
      	cChave := TA1->PA1_CLIORG+TA1->PA1_LOJORG
   	Else         
      	cChave := ALLTRIM(cCliente)+ALLTRIM(cLojaCli)   
	Endif
	
   	dbSelectArea("PA1")      
   	dbSetOrder(1)	// FILIAL+ENVELO+CODCLI+LOJA
   	If	dbSeek(xFilial("PA1")+TA1->PA1_ENVELO+cChave)
   	 	If	PA1->PA1_FLGSTA == "F" // O envelope ja foi faturado
   			dbSkip()
   			Loop
	 	Else
       		RecLock("PA1",.F.)
     	Endif
   	Else                    
       	If 	Alltrim(FunName()) == "KEXA760"  // Retorno de envelope de terceiros
          	Alert(STR0029+TA1->PA1_ENVELO) // "Nao foi localizado o envelope "
		  	dbSelectArea("TA1")                                 		  
		  	dbSkip()       
       	Endif    
        RecLock("PA1",.T.)
   	Endif
	
	For nCont := 1 To Fcount() // Qtde de Campos Existentes
		dbSelectArea("TA1")
		cCampo	:= FieldName(nCont)
		                               
		If Alltrim(FunName()) # "KEXA760"   // Importacao de envelopes de terceiros
			If	ALLTRIM(cCampo) == "PA1_FILIAL" // Filial
				cValor	:=	xFilial("PA1")
			ElseIf	ALLTRIM(cCampo) == "PA1_CODCLI" // Codigo do Cliente
				cValor	:=	cCliente
			ElseIf	ALLTRIM(cCampo) == "PA1_LOJA" // Loja do Cliente
				cValor	:=	cLojaCli
			ElseIf	ALLTRIM(cCampo) == "PA1_NOMCLI" // Nome do Cliente
				cValor	:=	SA1->A1_NOME
			ElseIf	ALLTRIM(cCampo) == "PA1_FLGSTA" // Status do envelope
    			cValor	:=	"R"     // Grava envelope como captado na importacao
//				AtualPA5(TA1->PA1_ENVELO,"R",Subst(cUsuario,7,13),cCliente,cLojaCli)
				GravaPA5(dDataBase,TA1->PA1_ENVELO,"R",Subst(cUsuario,7,13),cCliente,cLojaCli,xFilial("PA1"),Time())				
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

			dbSelectArea("PA1")
			nPos    	:= FieldPos(cCampo)
			FieldPut(nPos,cValor)
		Else // Retorno de envelopes enviados a terceiros	
			If	ALLTRIM(cCampo) == "PA1_FLGSTA" 
   				cValor 	:= 	"N"	//	Retorno de Terceiros
//				AtualPA5(TA1->PA1_ENVELO,"N",Subst(cUsuario,7,13),TA1->PA1_CLIORG,TA1->PA1_LOJORG)	   				
				GravaPA5(dDataBase,TA1->PA1_ENVELO,"N",Subst(cUsuario,7,13),TA1->PA1_CLIORG,TA1->PA1_LOJORG,xFilial("PA1"),Time())				
				dbSelectArea("PA1")
 				nPos    	:= FieldPos(cCampo)
				FieldPut(nPos,cValor)
	        Endif
        Endif
		dbSelectArea("TA1")	
    Next nCont
    MsUnlock()
    
	dbSelectArea("TA2")
	If 	dbSeek(xFilial("TA2")+TA1->PA1_ENVELO+TA1->PA1_CODCLI+TA1->PA1_LOJA)
		While !Eof() .AND. xFilial("TA2") == TA1->PA1_FILIAL .AND. TA2->PA2_ENVELO == TA1->PA1_ENVELO .AND.;
		    TA2->PA2_CLIENT == TA1->PA1_CODCLI .AND. TA2->PA2_LOJA == TA1->PA1_LOJA
            
			dbSelectArea("PA2")
			dbSetOrder(1)	// FILIAL+ENVELO+CLIENT+LOJA+ITEM
			If	dbSeek(xFilial()+TA2->PA2_ENVELO+cChave+TA2->PA2_ITEM)	
				RecLock("PA2",.F.)
			Else                
                RecLock("PA2",.T.)
			Endif

			For nCont := 1 To Fcount() // Qtde de Campos Existentes
				dbSelectArea("TA2")
				cCampo	:= FieldName(nCont)
                If 	Alltrim(FunName()) # "KEXA760" // Importacao de envelopes de terceiros
					If	ALLTRIM(cCampo) == "PA2_FILIAL" // Filial
						cValor	:=	xFilial("PA2")
					ElseIf	ALLTRIM(cCampo) == "PA2_CLIENT" // Codigo do Cliente
						cValor	:=	cCliente
					Else                                                
						If	ALLTRIM(cCampo) == "PA2_LOJA" // Loja do Cliente
							cValor	:=	cLojaCli
						Else
							cValor   := FieldGet(FieldPos(cCampo))
						Endif
					Endif
	
					dbSelectArea("PA2")
					nPos    	:= FieldPos(cCampo)
					FieldPut(nPos,cValor)
                Else // Retorno de envelopes enviados a terceiros 
	                cValor := ""
					If ALLTRIM(cCampo) == "PA2_QUANT" 
					   cValor := PA2_QUANT            
					Elseif ALLTRIM(cCampo) == "PA2_QTDANT" 
					   cValor := PA2_QTDANT                
					Elseif ALLTRIM(cCampo) == "PA2_VRUNIT" .and. Substr(cPrecifica,1,1) == "S"    						   
					   cValor := PA2_VRUNIT
   					Endif
   					
   					If !Empty(cValor)
						dbSelectArea("PA2")
						nPos := FieldPos(cCampo)
						FieldPut(nPos,cValor)
					Endif	                
                Endif
	                	
				dbSelectArea("TA2")	
			Next nCont
    		MsUnlock()          
		
			dbSelectArea("TA2")	
			dbSkip()
		End
	Endif
	   
	dbSelectArea("TA1")
	dbSkip()
End

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ BuscaCli ³ Autor ³ Kelly Christine Lopes ³ Data ³ 05/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o campo Loja do Cliente                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 										   		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function BuscaCli()

dbSelectArea("SA1")
If	!dbSeek(xFilial("SA1")+cCliente+cLojaCli)
	MsgInfo(OemToAnsi(STR0018),OemToAnsi(STR0009))		//	"Cliente Nao Cadastrado. Verifique."
	Return .F.
Endif

Return .T.
