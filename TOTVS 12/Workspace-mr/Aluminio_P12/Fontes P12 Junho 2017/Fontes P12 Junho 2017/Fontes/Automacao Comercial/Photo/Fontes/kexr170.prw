#include "RWMAKE.ch"    
#include "KEXR170.ch"    
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR170	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 06.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Envelopes para Terceiros			      	  ³±±
±±³          ³                                      			      	  ³±±
±±³Alteracao ³ Imprimir na listagem os envelopes que nao tenham itens no  ³±±
±±³          ³ PA2. Sergio Morilo, 05/07/01.        			      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KRMS            						      			      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR170()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿          
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local cDesc1      := STR0001   // "Este programa emite um relatorio de Envelopes Enviados p/ Terceiros"
Local cDesc2      := STR0002   // "conforme parametros"          
Local cDesc3      := "" 
Local cQuery      := "" 
Local aRegs       := {}  
Private cTamanho  := "G"
Private cString   := "PA3"
Private cTitulo   := STR0031  	//"Envelopes para Terceiros
Private cPerg     := "KER170"
Private cWnrel    := "KEXR170"
Private nLastKey  := 0      
Private aOrdem    := {STR0006} //"Guia"
Private aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1 }  // ("Zebrado", ,"Administracao", , , , "", )
Private nTipo     := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           *   1    2      3        4     5   6  7 8  9  10   11        12    13 14    15    16 17 18 19 20 21 22 23 24 25  26
           *ÚÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÂÄÄÂÄÂÄÂÄÄÄÂÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÄÄÄ¿
           *³G    ³ O  ³    PERGUNTA       ³V       ³T  ³T ³D³P³ G ³V ³V         ³ D    ³C ³V ³D       ³C ³V ³D ³C ³V ³D ³C ³V ³D ³C ³F    ³
           *³ R   ³ R  ³                   ³ A      ³ I ³A ³E³R³ S ³A ³ A        ³  E   ³N ³A ³ E      ³N ³A ³E ³N ³A ³E ³N ³A ³E ³N ³3    ³
           *³  U  ³ D  ³                   ³  R     ³  P³MA³C³E³ C ³ L³  R       ³   F  ³ T³ R³  F     ³ T³R ³F ³ T³R ³F ³ T³R ³F ³ T³     ³
           *³   P ³ E  ³                   ³   I    ³  O³NH³ ³S³   ³ I³   0      ³    0 ³ 0³ 0³   0    ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³     ³
           *³    O³ M  ³                   ³    AVEL³   ³ O³ ³E³   ³ D³    1     ³    1 ³ 1³ 2³    2   ³ 2³3 ³3 ³ 3³4 ³4 ³ 4³5 ³5 ³ 5³     ³

AADD(aRegs,{cPerg,"01",OemToAnsi(STR0016),OemToAnsi(STR0016),OemToAnsi(STR0016),"mv_ch1","D",8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",OemToAnsi(STR0017),OemToAnsi(STR0017),OemToAnsi(STR0017),"mv_ch2","D",8,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",OemToAnsi(STR0018),OemToAnsi(STR0018),OemToAnsi(STR0018),"mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","K17",""})
AADD(aRegs,{cPerg,"04",OemToAnsi(STR0019),OemToAnsi(STR0019),OemToAnsi(STR0019),"mv_ch4","C",6,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","K17",""})
AADD(aRegs,{cPerg,"05",OemToAnsi(STR0034),OemToAnsi(STR0034),OemToAnsi(STR0034),"mv_ch5","C",6,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06",OemToAnsi(STR0035),OemToAnsi(STR0035),OemToAnsi(STR0035),"mv_ch6","C",6,0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07",OemToAnsi(STR0024),OemToAnsi(STR0024),OemToAnsi(STR0024),"mv_ch7","N",1,0,0,"C","","mv_par07",OemToAnsi(STR0032),OemToAnsi(STR0032),OemToAnsi(STR0032),"","",OemToAnsi(STR0033),OemToAnsi(STR0033),OemToAnsi(STR0033),"","","","","","","","","","","","","","","","","",""})

ValidPerg(aRegs,"KER170")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("KER170",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros³
//³ mv_par01	  // Data de  			 	 ³
//³ mv_par02	  // Data Ate         	 ³
//³ mv_par03	  // Guia De        	 	 ³
//³ mv_par04	  // Guia Ate 			 	 ³
//³ mv_par05	  // Prestador de        ³
//³ mv_par06	  // Prestador Ate		 ³
//³ mv_par07	  // Reimpressao (S/N)   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,,cTamanho,,)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

nTipo := IF( aReturn[4]==1,15,18)

RptStatus({|lEnd| LJK170Imp(cTamanho)},cTitulo)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK170IMP³ Autor ³ Ronaldo Ricardo       ³ Data ³ 06.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao dos Envelopes para Terceiros			          	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK170Imp(cTamanho) 

Local cCabec1, cCabec2
Local cnomeprog   := "KEXR170"
Local aCampos     := {}
Local nRecPA3     := 0
Local cNomeArq    := ""
Local cConPA3     := ""
Local cIndex      := ""
Local cChavPA3    := ""
Local nIndPA3     := 0
Local cIndPA3     := ""
Local lObsEnv     := GetMV("MV_KOBSENV",,.F.)
Local cObs        := ""

Private nTotEnve  := 0
Private nTotGer   := 0
Private nTotVal   := 0
Private nTotCli   := 0
Private cGuia     := ""
Private dData          
Private cPresta	:= ""
Private cLjPres   := ""
Private cNomPres  := ""
Private cEnvelo 	:= ""
Private cCliente  := ""
Private cLjCli    := ""
Private cNomCli   := ""
Private cProdut   := ""
Private cDesc     := ""
Private nQuant    := 0
Private nVrUnit   := 0
Private li        := 80
Private m_pag     := 01
Private lPriVez   := .T.
Private lNovaGuia := .T.
Private lNovoEnv  := .T.
              
cCabec1 :=OemToAnsi(STR0010) //"                                                                                                                               DATA"
cCabec2 :=OemToAnsi(STR0036) //"  GUIA    COD.  TD    DESTINATARIO        COD.  TD     CLIENTE            SOBRE                                               ENTRADA    COD. SERVICIO             DESCRIPCION         QTD      VALOR"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para PA3 para criacao da Area TRB  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndPA3 := CriaTrab(NIL,.f.)
DbSelectArea("PA3")
DbSetorder(1)
cChavPA3:= IndexKey()  
IndRegua("PA3",cIndPA3,cChavPA3,,lr170chec(), STR0009)  //"Selecionando Registros...."
//nIndPA3 := RetIndex("PA3")
dbSelectArea("PA3")
#IFNDEF TOP
	dbSetIndex(cIndPA3+OrdBagExt())
#ENDIF
//dbSetOrder(nIndPA3+1)
//dbGoTop()             

If Bof() .And. EOF()
   Set Device To Screen
   Help(" ",1,"SEMDADOS")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os indices 							         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RetIndex("PA3")
	Set Filter To
	dbGoTop()
	Ferase(cIndPA3+OrdBagExt())
	MS_FLUSH()	
	Return
End

SetRegua(RecCount())

aTam:=TamSX3("PA3_DATA")
AADD(aCampos,{"DTA" ,"D",aTam[1],aTam[2]})
aTam:=TamSX3("PA3_GUIA")
AADD(aCampos,{"GUIA" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA3_PRESTA")
AADD(aCampos,{"PRESTA" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA3_LOJA")
AADD(aCampos,{"LJPRES" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("A2_NREDUZ")
AADD(aCampos,{"NOMPRES" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA4_ENVELO")
AADD(aCampos,{"ENVELO" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_CODCLI")
AADD(aCampos,{"CLIENTE" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_LOJA") 
AADD(aCampos,{"LJCLI" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_NOMCLI") 
AADD(aCampos,{"NOMCLI" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_PRODUT") 
AADD(aCampos,{"PRODUT" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("B1_DESC") 
AADD(aCampos,{"DESC" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_QUANT") 
AADD(aCampos,{"QUANT" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_VRUNIT") 
AADD(aCampos,{"VRUNIT" ,"N",aTam[1],aTam[2]})
If lObsEnv
	aTam:=TamSX3("PA1_OBSENV") 
	AADD(aCampos,{"OBSENV" ,"C",aTam[1],aTam[2]})
EndIf	

cNomeArq := CriaTrab(aCampos)           //CRIACAO DE AREA DE TRABALHO PARA TRATAMENTO DA QUEBRA POR GUIA
dbUseArea( .T.,, cNomeArq, "TRB", , , .F. ) 

//TRANSFERE OS DADOS NECESSARIOS PARA A AREA DE TRABALHO
While !PA3->(EOF())

    If mv_par07 == 2                 //"N"  //Se nao for Reimpressao Busca proximo registro do PA3
       If PA3->PA3_FLAGIM == "S"
          DbSelectArea("PA3")
          DbSkip()
          Loop
       EndIf
    EndIf
    
    IncRegua()
    
  	 DbSelectArea("PA4")         //Posiciona nos itens da Guia
    DbSetOrder(1)
    MsSeek(xFilial("PA4")+PA3->PA3_GUIA)
    
    Do While !PA4->(Eof()) .And. PA4->PA4_FILIAL == xFilial("PA4") .And. PA4->PA4_GUIA == PA3->PA3_GUIA
        
    	 DbSelectArea("PA1")      //Posiciona no arquivo de Envelopes
    	 DbSetOrder(1)
    	 If MsSeek(xFilial("PA1")+PA4->PA4_ENVELO+PA4->PA4_CODCLI+PA4->PA4_LOJA)

			 If PA3->PA3_TIPO == "D"
	       	 DbSelectArea("SA1")      //Posiciona no arquivo de Clientes
		    	 DbSetOrder(1)
		    	 MsSeek(xFilial("SA1")+PA3->PA3_PRESTA+PA3->PA3_LOJA)			 
			 Else	      
	       	 DbSelectArea("SA2")      //Posiciona no arquivo de Fornecedores
		    	 DbSetOrder(1)
		    	 MsSeek(xFilial("SA2")+PA3->PA3_PRESTA+PA3->PA3_LOJA)
          EndIf
          
       	 DbSelectArea("PA2")      //Posiciona nos itens do Envelope
       	 DbSetOrder(1)
       	 MsSeek(xFilial("PA2")+PA4->PA4_ENVELO+PA4->PA4_CODCLI+PA4->PA4_LOJA)         
			
       	 If !Found()
       	    //
       	    // se nao existir itens no pa2 grava o envelope no TRB para listar mesmo assim, sem os itens
       	    // sergio morilo (5/7/01)
       	    //
       	    dbSelectArea("TRB")
       	    RecLock("TRB", .T.)
		    	 FIELD->DTA     := PA3->PA3_DATA
	       	 FIELD->GUIA    := PA3->PA3_GUIA
	       	 FIELD->PRESTA  := PA3->PA3_PRESTA
	 	       FIELD->LJPRES  := PA3->PA3_LOJA
	 	       If PA3->PA3_TIPO == "D"	//Nome do cliente
		 	       FIELD->NOMPRES := SA1->A1_NREDUZ	 	       
	 	       Else		//Nome do fornecedor
		 	       FIELD->NOMPRES := SA2->A2_NREDUZ
		 	    EndIf
	  			 FIELD->ENVELO  := PA4->PA4_ENVELO
	 	 	 	 FIELD->CLIENTE := PA1->PA1_CODCLI
	    	 	 FIELD->LJCLI   := PA1->PA1_LOJA 
	 	 	    FIELD->NOMCLI  := PA1->PA1_NOMCLI
	 	 	    If lObsEnv 
			 	 	 FIELD->OBSENV  := PA1->PA1_OBSENV
			 	EndIf 	 
	  			 MSUnlock()
       	 Else
       	 	Do While !PA2->(Eof()) .And. PA2->PA2_ENVELO == PA4->PA4_ENVELO .And. PA2->PA2_CLIENT == PA4->PA4_CODCLI .And.;
       	 		PA2->PA2_LOJA == PA4->PA4_LOJA .And. PA2->PA2_FILIAL == xFilial("PA2")
       	 
		 	 	 	DbSelectArea("SB1")   //Posiciona no arquivo de Produtos
		 			DbSetOrder(1)
		 	 	 	MsSeek(xFilial("SB1")+PA2->PA2_PRODUT)
		 	 	 
             	If SB1->B1_PROD # "P"  //Verifica se o produto e servico
              	 	DbSelectArea("TRB")
	  	    	 	 	Reclock("TRB",.T.)
		    	 	 	FIELD->DTA     := PA3->PA3_DATA
	       	 	 	FIELD->GUIA    := PA3->PA3_GUIA
	       	 	 	FIELD->PRESTA  := PA3->PA3_PRESTA
	 	       	 	FIELD->LJPRES  := PA3->PA3_LOJA
		 	         If PA3->PA3_TIPO == "D"	//Nome do cliente
				 	      FIELD->NOMPRES := SA1->A1_NREDUZ	 	       
	 	 	         Else		//Nome do fornecedor	 	       	 	
	 	       	 		FIELD->NOMPRES := SA2->A2_NREDUZ
	 	       	   EndIf
    	   	 	 	FIELD->ENVELO  := PA4->PA4_ENVELO
	    	 	 	 	FIELD->CLIENTE := PA1->PA1_CODCLI
	 	  	    	 	FIELD->LJCLI   := PA1->PA1_LOJA 
	 			 	 	FIELD->NOMCLI  := PA1->PA1_NOMCLI
	 			 	 	FIELD->PRODUT  := PA2->PA2_PRODUT
	 			 	 	FIELD->DESC    := SB1->B1_DESC
	 			 	 	FIELD->QUANT   := PA2->PA2_QUANT
	 			 	 	FIELD->VRUNIT  := PA2->PA2_VRUNIT
                  // Grava a Observacao da captacao do envelope caso o parametro seja verdadeiro.
                  If lObsEnv
 			 	 	      FIELD->OBSENV  := PA1->PA1_OBSENV
                  Endif
	 	    	 	 	MSUnlock()     
	    	 	 	EndIf
	    	 	 
	       	 	DbSelectArea("PA2")
	       	 	DbSkip()
    	 	 	EndDo
    	 	EndIf
    	 EndIf   
    	 
    	 DbSelectArea("PA4")
    	 DbSkip()
    EndDo	 
    PA3->(dbskip())
End   	

cIndex	:= CriaTrab(NIL,.F.)

//SELECIONA INDICE PARA A ORDEM SELECIONADA
Do Case 
   Case aReturn[8]=1
   	  cConPA3  := "GUIA"
   	  cTitulo := cTitulo + " - " + STR0006
   Otherwise 
   Return(.T.)
Endcase

IndRegua("TRB",cIndex,cConPA3,,,STR0009)    //Selecionando Registros....
dbClearIndex()
dbSetIndex(cIndex+OrdBagExt())
dbSetOrder(1)
dbGoTop()
	  
dData    := TRB->DTA
cGuia    := TRB->GUIA
cPresta  := TRB->PRESTA
cLjPres  := TRB->LJPRES
cNomPres := TRB->NOMPRES
cEnvelo  := TRB->ENVELO
cCliente := TRB->CLIENTE 	  
cLjCli   := TRB->LJCLI
cNomCli  := TRB->NOMCLI
cProdut  := TRB->PRODUT
cDesc    := TRB->DESC
nQuant   := TRB->QUANT
nVrUnit  := TRB->VRUNIT
If lObsEnv
	cObs     := TRB->OBSENV
EndIf	

While !TRB->(Eof())  
   IncRegua()
   nLastKey := Inkey()
   IF lEnd
	  @PROW()+1,001 PSAY STR0012 // "Operacao Cancelada pelo Operador"
	  Exit
   EndIf 
   If li >= 50 
      cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,nTipo)
      li := PROW() + 1		//8
   End 
//   	   XXXXXX  XXXXXX XX xxxxxxxxxxxxxxxxxxxx  XXXXXX XX xxxxxxxxxxxxxxxxxxxx  XXXXXXXXXX  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  XX/XX/XX  XXXXXXXXXXXXXXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXX  999.999.999,99
//      012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//      0		   1		    2 	     3		   4         5		     6 		   7 		    8		     9		   0 		    1		     2		   3         4         5         6         7         8         9         0
//                                                                                                          1         1         1         1         1         1         1         1         1         1         2
   If lNovaGuia
	   @ li , 001 PSAY TRB->GUIA
	   @ li , 009 PSAY TRB->PRESTA
	   @ li , 016 PSAY TRB->LJPRES
	   @ li , 019 PSAY TRB->NOMPRES 	Picture "@S20"
	   lNovaGuia := .F.
   EndIf
   If lNovoEnv
	   @ li , 041 PSAY TRB->CLIENTE
	   @ li , 048 PSAY TRB->LJCLI
	   @ li , 051 PSAY TRB->NOMCLI 		Picture "@S20"
	   @ li , 073 PSAY TRB->ENVELO 		Picture "@S10"
	   @ li , 125 PSAY TRB->DTA       Picture "99/99/99"
      lNovoEnv := .F.
   EndIf
   
   If !Empty(TRB->PRODUT)
	   	@ li , 136 PSAY TRB->PRODUT 		Picture "@S15"
	   	@ li , 153 PSAY TRB->DESC   		Picture "@S30"
		@ li , 184 PSAY TRB->QUANT Picture "9999"
		@ li , 194 PSAY (TRB->QUANT * TRB->VRUNIT) Picture PesqPict("SD2","D2_TOTAL",12) //"@E 999,999,999.99"
	   
	   	nTotVal  := nTotVal + ( TRB->QUANT * TRB->VRUNIT )
	   	nTotCli  := nTotCli + ( TRB->QUANT * TRB->VRUNIT )

   EndIf
   
   If lPriVez .Or. cEnvelo <> TRB->ENVELO 
	   nTotEnve := nTotEnve + 1
	   nTotGer  := nTotGer + 1
	   cEnvelo  := TRB->ENVELO
	   lPriVez  := .F.
	   FlagImp(TRB->GUIA)
	EndIf   
	
   If lObsEnv   
      cObs := TRB->OBSENV
   Endif
   li := li + 1
        
   TRB->(DbSkip())      

   // Imprime a obs quando houver obervacao na captacao do envelope.
   // Imprimir a observacao do envelope na linha seguinte.
   If cEnvelo <> TRB->ENVELO
      If lObsEnv
         If !Empty(cObs)
 	         @ li , 108 PSAY OemToAnsi(STR0037) + cObs
            li+= 2
         Endif
      Endif
   Endif

   // Quebra por Cliente
	QuebraCli()       

   // Quebra por Guia
   QuebraGuia()
   
EndDo

DbCloseArea("TRB")

RetIndex("PA3")

If File(cIndex+OrdbagExt())
	Ferase(cIndex+OrdBagExt())
EndIf	
If File(cNomeArq)
	Ferase(cNomeArq)
EndIf
If File(cIndPa3+OrdBagExt())	
	Ferase(cIndPa3+OrdBagExt())
EndIf
	
If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	ourspool(cWnrel)
Endif

MS_FLUSH()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Lr170Chec³ Autor ³ Ronaldo Ricardo       ³ Data ³ 06/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra os registros							      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lr170Chec() 									  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 								  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function Lr170Chec()

Local cQuery

cQuery :=		  	'DTOS(PA3->PA3_DATA)   >= "' + DTOS(mv_par01) + '"  .And. '
cQuery := cQuery + 'DTOS(PA3->PA3_DATA)   <= "' + DTOS(mv_par02) + '"  .And. '
cQuery := cQuery + 'PA3->PA3_GUIA   >= "' + mv_par03 + '" .And. '
cQuery := cQuery + 'PA3->PA3_GUIA   <= "' + mv_par04 + '" .And. '
cQuery := cQuery + 'PA3->PA3_PRESTA >= "' + mv_par05 + '" .And. '
cQuery := cQuery + 'PA3->PA3_PRESTA <= "' + mv_par06 + '"'

Return (cQuery)                                              
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³QuebraCli ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 06/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ SubTotal por Cliente						      			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 			 								  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 								  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QuebraCli()

If aReturn[8]=1   //GUIA
	If cCliente <> TRB->CLIENTE .Or. cLjCli <> TRB->LJCLI .Or. cGuia <> TRB->GUIA
		li := li + 1
		@ li , 000 PSAY OemToAnsi(STR0007) + cCliente + "  " + cLjCli + "  " +cNomCli    //"Total do Cliente   "
		@ li , 073 PSAY nTotEnve Picture "@E 9999999999"
      @ li , 194 PSAY nTotCli  Picture PesqPict("SD2","D2_TOTAL",12) // "@E 999,999,999.99"
		li := li + 2
		nTotEnve := 0
		nTotCli  := 0
		cCliente := TRB->CLIENTE
		cLjCli   := TRB->LJCLI
		cNomCli  := TRB->NOMCLI
	EndIf
EndIf
   
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³QuebraGuia³ Autor ³ Ronaldo Ricardo       ³ Data ³ 06/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Quebra por Guias 						      			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 			 								  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 								  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QuebraGuia()

If aReturn[8]=1   //GUIA
	If cGuia <> TRB->GUIA
		li := li + 1
		@ li , 000 PSAY OemToAnsi(STR0008) + cGuia     //"Total da Guia      "
		@ li , 073 PSAY nTotGer Picture "@E 9999999999"
      @ li , 194 PSAY nTotVal Picture PesqPict("SD2","D2_TOTAL",12) //"@E 999,999,999.99"
		li := li + 2
		nTotGer  := 0
		nTotVal  := 0
		cGuia 	:= TRB->GUIA
		lNovaGuia := .T.
		li := 80
	EndIf
    If cEnvelo # TRB->ENVELO
    	lNovoEnv := .T.
	EndIf    	 
EndIf
   
Return(.T.)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³FlagImp   | Autor ³ Ronaldo Ricardo       | Data ³ 06/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava no campo PA3_FLAGIM "S" para as guias impressas.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 								  				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Static Function FlagImp(cGia)

//Local cGia
Local aArea := GetArea()

DbSelectArea("PA3")
DbSetOrder(1)
If MsSeek(xFilial("PA3")+cGia)
	RecLock("PA3",.F.)
   PA3->PA3_FLAGIM := "S"
	MsUnlock()
EndIf	

RestArea(aArea)

Return
