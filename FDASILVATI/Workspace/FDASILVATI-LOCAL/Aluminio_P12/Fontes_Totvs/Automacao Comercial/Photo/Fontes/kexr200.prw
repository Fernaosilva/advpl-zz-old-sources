#include "rwmake.ch"      
#include "KEXR200.ch"    
/*/           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR200	³ Autor ³ MARCIO                ³ Data ³ 14.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Promocoes 						          	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ KEXR200(void)											              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nao tem												                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±³    		 ³          												              ³±±
±±³Alteracao ³ Marcelo Almeida - 27/10/00							              ³±±
±±³    		 ³ Implementacao de Novos Conceitos.					           ³±±
±±³    		 ³          												              ³±±
±±³Alteracao ³ Kelly Christine Lopes - 31/10/00					              ³±±
±±³    		 ³ Implementacao de Novos Conceitos.				              ³±±
±±³Alteracao ³ Ronaldo Ricardo - 03/01/01							              ³±±
±±³    		 ³ Inclusao do parametro resumo(S/N), qdo este parametro for  ³±±
±±³    		 ³ = "S" sera impresso um resumo do codigo dos : clientes,	  ³±±
±±³    		 ³ produtos ou grupo de produtos, se for cliente,atividade,   ³±±
±±³    		 ³ produto ou grupo de produtos especificos, os mesmos serao  ³±±
±±³    		 ³ impressos por completo.												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function kexr200()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local cDesc1		:= OemToAnsi(STR0011) // Imprime Relatório de Promoções e Grupos de Desconto com base:
Local cDesc2		:= OemToAnsi(STR0012) // Nos Parametros: Cliente, Classe de Cliente, Nome, Grupo de  
Local cDesc3		:= OemToAnsi(STR0013) // Desconto e Código da Promoção
Local cQuery     	:= "" 
Local aRegs      	:= {}  
Local cString 		:= "PA9"
Local cWnrel		:= "KEXR200"
Local cAtivIni      := IIf(cPaisLoc == "SAL",OemToAnsi(STR0046),OemToAnsi(STR0040))  //"Da Atividade         "
Local cAtivFim      := IIf(cPaisLoc == "SAL",OemToAnsi(STR0047),OemToAnsi(STR0041))  //"Ate a Atividade      "        
Private cTitulo	:= STR0014   //Relatorio de Promocoes 
Private cTamanho	:= "G"
Private cPerg		:= "KER200"
Private nLastKey	:= 0
Private nTipo 		:= 0
Private M_PAG		:= 1                                           
Private aReturn   := {"ZEBRADO", 1,"Administracao", 2, 2, 1, "",1 } 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//         +-----+-----+-------+------+------+--------+----+----+---+---+---+-------+----------+--------+-------+-------+-------------------+-------+-------+-------+-------+---+---+---+-------+-------+---+---+---+-------+-------+---+---+---+-------+-------+---+-------+------+
//         |GRUPO|ORDEM|PERGUNT|PERSPA|PERENG|VARIAVL |TIPO|TAMA|DEC|PRE|GSC|VALID  |   VAR01  |DEF01   |DEFSPA1|DEFENG1|CNT01				|VAR02	|DEF02	|DEFSAP2|DEFENG2|CNT|VAR|DEF|DEFSPA3|DEFENG3|CNT|VAR|DEF|DEFSPA4|DEFENG4|CNT|VAR|DEF|DEFSPA5|DEFENG5|CNT| F3 	|GRPSXG|
//         |     |     |       |		  		      |    |NHO |   |SEL|   |       |          |        |       |       |                   |       |       |       |       |02	|03 |03 |       |       |03 |04 |04 |       |       |04	|05 |05 |       |       |05 |		|
//  (aPerg,{cPerg,"01" ,STR013	,STR023,STR033,"MV_CH1","C" ,02	,0	,0  ,"G",""		,"mv_par01",""		,""		,""		,""					,""		,""   	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""   	,""		,""	,""		,""}) // Modelo 508
AADD(aRegs,{cPerg,"01",OemToAnsi(STR0026),OemToAnsi(STR0026),OemToAnsi(STR0026),"mv_ch1","C",02	,0	,0	,"G",""		,"mv_par01",""		,""		,""		,""					,""		,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aRegs,{cPerg,"02",OemToAnsi(STR0027),OemToAnsi(STR0027),OemToAnsi(STR0027),"mv_ch2","C",02	,0	,0	,"G",""		,"mv_par02",""		,""		,""		,"ZZ"				,""		,"" 	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aRegs,{cPerg,"03",OemToAnsi(STR0028),OemToAnsi(STR0028),OemToAnsi(STR0028),"mv_ch3","C",06	,0	,0	,"G",""		,"mv_par03",""		,""		,""		,""					,""		,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"PA9"	,""})
AADD(aRegs,{cPerg,"04",OemToAnsi(STR0029),OemToAnsi(STR0029),OemToAnsi(STR0029),"mv_ch4","C",06	,0	,0	,"G",""		,"mv_par04",""		,""		,""		,"ZZZZZZ"			,""		,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"PA9"	,""})
AADD(aRegs,{cPerg,"05",OemToAnsi(STR0030),OemToAnsi(STR0030),OemToAnsi(STR0030),"mv_ch5","C",06	,0	,0	,"G",""		,"mv_par05",""		,""		,""		,""					,""		,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"CLI"	,""})
AADD(aRegs,{cPerg,"06",OemToAnsi(STR0031),OemToAnsi(STR0031),OemToAnsi(STR0031),"mv_ch6","C",06	,0	,0	,"G",""		,"mv_par06",""		,""		,""		,"ZZZZZZ"			,""		,""     ,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"CLI"	,""})
AADD(aRegs,{cPerg,"07",OemToAnsi(STR0032),OemToAnsi(STR0032),OemToAnsi(STR0032),"mv_ch7","C",15	,0	,0	,"G",""		,"mv_par07",""		,""		,""		,""					,""		,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SB1"	,""})
AADD(aRegs,{cPerg,"08",OemToAnsi(STR0033),OemToAnsi(STR0033),OemToAnsi(STR0033),"mv_ch8","C",15	,0	,0	,"G",""		,"mv_par08",""		,""		,""		,"ZZZZZZZZZZZZZZZ"	,""		,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SB1"	,""})
AADD(aRegs,{cPerg,"09",OemToAnsi(STR0034),OemToAnsi(STR0034),OemToAnsi(STR0034),"mv_ch9","C",04	,0	,0	,"G",""		,"mv_par09",""		,""		,""		,""					,""		,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SBM"	,""})
AADD(aRegs,{cPerg,"10",OemToAnsi(STR0035),OemToAnsi(STR0035),OemToAnsi(STR0035),"mv_chA","C",04	,0	,0	,"G",""		,"mv_par10",""		,""		,""		,"ZZZZ"				,""		,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SBM"	,""})
AADD(aRegs,{cPerg,"11",OemToAnsi(STR0036),OemToAnsi(STR0036),OemToAnsi(STR0036),"mv_chB","C",06	,0	,0	,"G",""		,"mv_par11",""		,""		,""		,""					,""		,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA3"	,""})
AADD(aRegs,{cPerg,"12",OemToAnsi(STR0037),OemToAnsi(STR0037),OemToAnsi(STR0037),"mv_chC","C",06	,0	,0	,"G",""		,"mv_par12",""		,""		,""		,"ZZZZZZ"			,""		,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA3"	,""})
AADD(aRegs,{cPerg,"13",cAtivIni,cAtivIni,cAtivIni,"mv_chD","C",05	,0	,0	,"G",""		,"mv_par13",""		,""		,""		,""					,""		,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"PD3"	,""})
AADD(aRegs,{cPerg,"14",cAtivFim,cAtivFim,cAtivFim,"mv_chE","C",05	,0	,0	,"G",""		,"mv_par14",""		,""		,""		,"ZZZZZ"			,""		,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"PD3"	,""})
AADD(aRegs,{cPerg,"15",OemToAnsi(STR0042),OemToAnsi(STR0042),OemToAnsi(STR0042),"mv_chF","N",01   ,0,0 ,"C",""     ,"mv_par15",STR0043,STR0043,STR0043,""            ,"",STR0044,STR0044,STR0044,"","","","","","","","","","","","","","","","","",""})
ValidPerg(aRegs,"KER200")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWnrel := SetPrint(cString,cWnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"")

If nLastKey == 27 .or. Lastkey() == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27 .or. Lastkey() == 27
	Return
Endif   

nTipo := IF( aReturn[4]==1,15,18)

RptStatus({|lEnd| LJR200Imp(cTamanho,cTitulo,cWnrel,nLastkey,nTipo)},cTitulo)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LJR200IMP³ Autor ³ MARCIO                ³ Data ³ 14.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Promocoes 					   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 							            					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJR200Imp(cTamanho,cTitulo,cWnrel,nLastkey,nTipo) 

Local nValorTot     	:= 0
Local nValorCli     	:= 0
Local aCampos       	:= {} 
Local aTam          	:= {}
Local cIndD2        	:= ""       
Local cChavD2       	:= "" 
Local cAtivIni          := IIf(cPaisLoc == "SAL",OemToAnsi(STR0046),OemToAnsi(STR0040))  //"Da Atividade         "
Local cAtivFim          := IIf(cPaisLoc == "SAL",OemToAnsi(STR0047),OemToAnsi(STR0041))  //"Ate a Atividade      "        
Local	lAtividade		:=	.F.
Local	lCliente			:=	.F.
Local	lAtivInter		:=	.F.
Local	lCliInter		:=	.F.
Private cNomeProg   	:= "KEXR200"
Private cCabec1     	:= IIf(cPaisLoc == "SAL",STR0045,STR0017)  //"Fl Codigo  Descricao da        Codigo Codigo     Nome do Cliente      Atividade  Codigo          Descricao do         Grupo Custo     Quant.  (%)       Valor  Produto         Descricao do       Quant.     Valor     Valor"		
Private cCabec2     	:= STR0018
Private nlin        	:= 60
Private lPriCli      := .T.
Private lPriAtiv     := .T.
Private lResumo      := .F.
  
dbSelectArea("PA9")
dbSetorder(1) // FILIAL+PROMOCAO
dbSeek(xFilial("PA9")+MV_PAR03,.T.) // Promocao Inicial

If Bof() .And. EOF()
   Set Device To Screen
   Help(" ",1,"RECNO")
	Return
End

SetRegua(RecCount())

While !PA9->(Eof()) .and. xFilial("PA9") <= mv_par02 .and. PA9->PA9_PROMO <= mv_par04

   // Verifica quebra de Pagina
  	If nLin >= 58     
     	nLin := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
     	nLin := PROW() + 1	//+= 1
   End	 


	lAtividade	:=	.F.
	lCliente		:=	.F.
	lAtivInter	:=	.F.
	lCliInter	:=	.F.

	If	PA9->PA9_VEND < mv_par11 .OR. PA9->PA9_VEND > mv_par12 
		dbSkip()
		Loop
	Endif
	
 	
	@ nLin,00 PSAY PA9->PA9_FILIAL
	@ nLin,03 PSAY PA9->PA9_PROMO
	@ nLin,10 PSAY Substr(PA9->PA9_DESCRI,1,20)
  	@ nLin,31 PSAY PA9->PA9_VEND                     
   	
  	IF	Empty(PA9->PA9_CLI1)  .AND. Empty(PA9->PA9_CLI2)	.AND.;
      Empty(PA9->PA9_ATIV1) .AND. Empty(PA9->PA9_ATIV2)
      
		dbSelectArea("PB1")
   	dbSetOrder(1)	// FILIAL+PROMOCAO+CLIENTE+LOJA
   	dbSeek(xFilial("PB1")+PA9->PA9_PROMO)      
      
      If	Empty(PB1->PB1_ATIVID)
      	lCliInter  := .T.
      Else
      	lAtivInter := .T.
      Endif
      
   Endif
   
   If (Empty(PA9->PA9_CLI1) 	.AND.  Empty(PA9->PA9_CLI2)	.AND.;
     	!Empty(PA9->PA9_ATIV1)	.AND. !Empty(PA9->PA9_ATIV2)) .OR.;
		(Empty(PA9->PA9_CLI1) 	.AND.  Empty(PA9->PA9_CLI2)	.AND.;
     	 Empty(PA9->PA9_ATIV1)	.AND. !Empty(PA9->PA9_ATIV2))
  	   	lAtividade	:= .T.
  	Endif

	If (!Empty(PA9->PA9_CLI1)	.AND. !Empty(PA9->PA9_CLI2)	.AND.;
	   Empty(PA9->PA9_ATIV1) 	.AND. Empty(PA9->PA9_ATIV2)) .OR.;
		(Empty(PA9->PA9_CLI1)	.AND. !Empty(PA9->PA9_CLI2) .AND.;
	   Empty(PA9->PA9_ATIV1) 	.AND. Empty(PA9->PA9_ATIV2))
	  		lCliente 	:= .T.
	Endif

	If	lCliente	// Por Intervalo de Clientes
  	 	
  	 	dbSelectArea("SA1")
  	 	dbSetOrder(1)
		Set SoftSeek On
  	 	dbSeek(xFilial("SA1")+PA9->PA9_CLI1+PA9->PA9_LOJA1)
  	 	Set SoftSeek Off
  	 		
     	While	!Eof() .and. xFilial("SA1") == PA9->PA9_FILIAL .AND.;
     		SA1->A1_COD+SA1->A1_LOJA <= PA9->PA9_CLI2+PA9->PA9_LOJA2
     		     	
         // Verifica quebra de Pagina
      	If nLin >= 58     
         	nLin := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
     	      nLin := PROW() + 1	//+= 1
         End	 


     		If	SA1->A1_COD < MV_PAR05 .OR. SA1->A1_COD > MV_PAR06
     			dbSkip()
     			Loop
     		Endif
     		If mv_par15 == 2
	     	   @ nLin,38 PSAY SA1->A1_COD     
			   @ nLin,45 PSAY SA1->A1_LOJA
               @ nLin,48 PSAY SA1->A1_NREDUZ
               @ nLin,70 PSAY SA1->A1_ATIVIDA
			   nLin+=1
	     	ElseIf mv_par15 == 1 .and. lPriCli
		     	lPriCli := .F.
                @ nLin,38 PSAY Rtrim(STR0030)+" "+Alltrim(PA9->PA9_CLI1)+"/"+PA9->PA9_LOJA1+" "+Rtrim(STR0031)+" "+Alltrim(PA9->PA9_CLI2)+"/"+PA9->PA9_LOJA2
		     						//"Do cliente "                                " ate o cliente "
		     	nLin+=1
	     	EndIf
	     	
	    	dbSelectArea("SA1")
  		 	dbSkip()	

	   Enddo	
   	lPriCli := .T.	
   	
	ElseIf	lCliInter  // Clientes Especificos 
           
     	While	!Eof() .and. xFilial("PB1") == PA9->PA9_FILIAL .AND. PB1->PB1_PROMO == PA9->PA9_PROMO


         // Verifica quebra de Pagina
      	If nLin >= 58     
         	nLin := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
     	      nLin := PROW() + 1	//+= 1
         End	 

				
			dbSelectArea("SA1") // Clientes
			dbSetOrder(1)            
			If	dbSeek(xFilial("SA1")+PB1->PB1_CLI+PB1->PB1_LOJA)
			
			   @ nLin,38 PSAY SA1->A1_COD      
			   @ nLin,45 PSAY SA1->A1_LOJA
			   @ nLin,48 PSAY SA1->A1_NREDUZ   
	        	@ nLin,70 PSAY SA1->A1_ATIVIDA  
		      nLin+=1
	     	
	     	Endif

  		 	dbSelectArea("PB1")
  		 	dbSkip()	

	   Enddo	

   ElseIf	lAtividade 	// Por Intervalo de Atividade

  	 	dbSelectArea("SA1")
//  	 	dbSetOrder(6)	// FILIAL+ATIVIDA+COD+LOJA
		dbOrderNickName("KEXSA11")
		dbGoTop()
		
		Set SoftSeek On
		dbSeek(xFilial("SA1")+PA9->PA9_ATIV1)
		Set SoftSeek Off
  	 		
     	While	!Eof() .and. xFilial("SA1") == PA9->PA9_FILIAL .AND.;
     						SA1->A1_ATIVIDA <= PA9->PA9_ATIV2
     	
         // Verifica quebra de Pagina
      	If nLin >= 58     
         	nLin := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
     	      nLin := PROW() + 1	//+= 1
         End	 
     	
     		If	SA1->A1_COD < MV_PAR05 .OR. SA1->A1_COD > MV_PAR06
     			dbSkip()
     			Loop
			ElseIf	SA1->A1_ATIVIDA < MV_PAR13 .OR. SA1->A1_ATIVIDA > MV_PAR14
				dbSkip()
     			Loop			     		
     		Endif
     		
     		If mv_par15 == 2
	     		@ nLin,38 PSAY SA1->A1_COD     
			   @ nLin,45 PSAY SA1->A1_LOJA
		      @ nLin,48 PSAY SA1->A1_NREDUZ 
		     	@ nLin,70 PSAY SA1->A1_ATIVIDA
			   nLin+=1
	     	ElseIf mv_par15 == 1 .and. lPriAtiv
		     	lPriAtiv := .F.
		     	@ nLin,38 PSAY Rtrim(cAtivIni)+" "+PA9->PA9_ATIV1+" "+Rtrim(cAtivFim)+" "+PA9->PA9_ATIV2
		     						//"Da atividade "                 " ate a atividade "
		     	nLin+=1
	     	EndIf
	     	
	    	dbSelectArea("SA1")
  		 	dbSkip()	

	   Enddo	
      lPriAtiv := .T.
      
   ElseIf	lAtivInter	//	Por Atividades Especificas
   
		dbSelectArea("PB1")
		dbSetOrder(2) // FILIAL+PROMOCAO+ATIVID
		dbGotop()                
      dbSeek(xFilial("PB1")+PA9->PA9_PROMO)

		While	!Eof() .and. 	xFilial("PB1") == PA9->PA9_FILIAL .AND.;
									PB1->PB1_PROMO == PA9->PA9_PROMO
									

         // Verifica quebra de Pagina
      	If nLin >= 58     
         	nLin := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
     	      nLin := PROW() + 1	//+= 1
         End	 

			dbSelectArea("SA1") // Clientes
//			dbSetOrder(6) // FILIAL+ATIVIDA+COD+LOJA
			dbOrderNickName("KEXSA11")
			dbGotop()                

         Set SoftSeek On
         dbSeek(xFilial("SA1")+PB1->PB1_ATIVID)
         Set SoftSeek Off
         
         While	!Eof() .AND. 	xFilial("SA1") == PB1->PB1_FILIAL .AND.;
         							SA1->A1_ATIVIDA == PB1->PB1_ATIVID


           // Verifica quebra de Pagina
         	If nLin >= 58     
            	nLin := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
     	         nLin := PROW() + 1	//+= 1
            End	 

	     		If	SA1->A1_COD < MV_PAR05 .OR. SA1->A1_COD > MV_PAR06
	     			dbSkip()
   	  			Loop
				ElseIf	SA1->A1_ATIVIDA < MV_PAR13 .OR. SA1->A1_ATIVIDA > MV_PAR14
					dbSkip()
	     			Loop			     		
	     		Endif

	 	      @ nLin,38 PSAY SA1->A1_COD   
	 	      @ nLin,45 PSAY SA1->A1_LOJA
  			   @ nLin,48 PSAY SA1->A1_NREDUZ     
     	   	@ nLin,70 PSAY SA1->A1_ATIVIDA    
     		 
            nLin+=1

    		 	dbSelectArea("SA1")
			 	dbSkip()	
         End
      
			dbSelectArea("PB1")
			dbSKip()
			
	   Enddo	
   
   Endif
    
 	dbSelectArea("PA9")
 	
	If mv_par15 == 1
		lResumo := MontaRes()
	EndIf
	
   If !lResumo
  		RodaProd()
	EndIf
	
	lResumo := .F.  		
	
   nLin = nLin+2

   IncRegua()
		
	PA9->(dbSkip())
	
Enddo		

Roda(0,"",cTamanho)

If aReturn[5] = 1
   Set Printer TO
   dbCommitAll()
   ourspool(cWnrel)
Endif

MS_FLUSH()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ RodaProd ³ Autor ³ Almeida               ³ Data ³ 19/11/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                     							                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RodaProd()
                     
Local cDesc	   := ""
Local cGrupo	:= ""
Local nCusto	:= 0                       
Local nVlProm	:= 0                          
Local nVlDesc	:= 0
Local nPreco 	:= 0

dbSelectArea("PB3") // Quantidade e Brindes da Promocao
dbSetOrder(1) // FILIAL+PROMO+PRDPR
dbGotop()        
dbSeek(xFilial("PB3")+PA9->PA9_PROMO)

While !Eof() .and. xFilial("PB3") == PB3->PB3_FILIAL .AND. PB3_PROMO == PA9->PA9_PROMO 

	If	PB3->PB3_PRODPR >= MV_PAR07 .AND. PB3->PB3_PRODPR <= MV_PAR08
		
		dbSelectArea("SB1") // Produtos
		dbSetOrder(1)
		dbGotop()					   
	
		If	dbSeek(xfilial("SB1")+PB3->PB3_PRODPR)
			If	SB1->B1_GRUPO >= MV_PAR09 .AND. SB1->B1_GRUPO <= MV_PAR10
	
	  			cDesc		:= Subs(SB1->B1_DESC,1,20)
	 			cGrupo	:= SB1->B1_GRUPO
				nCusto 	:= SB1->B1_CUSTD
	
			   dbSelectArea("SB0") 
			   dbSetOrder(1)
			   dbGotop()					   

			   If	dbSeek(xfilial("SB0")+PB3->PB3_PRODPR)
		         nPreco 	:=  VERTAB(0)    // Retorna o Preco da Tabela Padrao de Acordo
                                            // com parametro MV_TABPAD que define tabela Padrao.

		      Else
		        nPreco	:= 0
	   	   Endif    
	      
			   dbSelectArea("PB3")
		
			   If PB3->PB3_VLUNIT > 0
			      nVlProm 	:= PB3->PB3_QTDEPR * PB3->PB3_VLUNIT
		    	Else 
			     nVlDesc	:= (PB3->PB3_QTDEPR * nPreco * PB3->PB3_DESCON) / 100
			     nVlProm	:= (PB3->PB3_QTDEPR * nPreco) - nVlDesc
		   	Endif
		  
		   	@ nLin,81     	PSAY PB3->PB3_PRODPR  
   			@ nLin,120-23 	PSAY cDesc
   			@ nLin,142-23 	PSAY cGrupo
            @ nLin,147-23   PSAY nCusto                         Picture PesqPict("SB1","B1_CUSTD",7) // "@E 9,999.99"
   			@ nLin,157-23 	PSAY PB3->PB3_QTDEPR				Picture "@E 99,999"
   			@ nLin,164-23 	PSAY PB3->PB3_DESCON				Picture "99.99"
            If cPaisLoc == "BRA"
               @ nLin,147   PSAY If(PB3->PB3_VLUNIT>0,PB3->PB3_VLUNIT,nPreco)  Picture PesqPict("PB3","PB3_VLUNIT",11) // "@E 9999,999.99"
            Else
               @ nLin,147   PSAY If(PB3->PB3_VLUNIT>0,PB3->PB3_VLUNIT,nPreco)  Picture PesqPict("SD2","D2_QUANT",11)   // "@E 99999999.99"
            EndIf
   			@ nLin,159    	PSAY PB3->PB3_PRODBR        
   			@ nLin,175    	PSAY substr(PB3->PB3_DESCBR,1,18)
   			@ nLin,194    	PSAY PB3->PB3_QTDEBR				Picture "@E 99,999"

            If cPaisLoc == "BRA"
               @ nLin,201      PSAY PB3->PB3_QTDEPR*nPreco Picture PesqPict("PB3","PB3_VLUNIT",9) // "@E 99,999.99"
            Else
               @ nLin,201      PSAY PB3->PB3_QTDEPR*nPreco Picture PesqPict("SD2","D2_QUANT",9) // "@E 999999.99"
            Endif

            If cPaisLoc == "BRA"
               @ nLin,211      PSAY nVlProm                Picture PesqPict("PB3","PB3_VLUNIT",9) // "@E 99,999.99"
            Else
               @ nLin,211      PSAY nVlProm                Picture PesqPict("SD2","D2_QUANT",9) // "@E 999999.99"
            EndIf

            nLin+=1
   			If nLin >= 58     
				   nLin := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
				   nLin := PROW() + 1	//+= 1
			   End
	      
	      Endif

	  	Else
	    	cDesc		:= STR0022 // "Produto Nao Cadastrado"  
	      cGrupo 	:= "9999"  
	      nCusto	:= 0
	   Endif                          
	Endif	   

   dbSelectArea("PB3")
   dbSkip()	

End

Return (.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³MontaRes  ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 03/01/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta resumo dos produtos e grupos		                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MontaRes()

Local lProduto := .F.
Local lGrupo   := .F.
Local lRet     := .F.

If (Empty(PA9->PA9_GRUPO1) 	.AND.  Empty(PA9->PA9_GRUPO2)	.AND.;
  	!Empty(PA9->PA9_PROD1)	.AND. !Empty(PA9->PA9_PROD2)) .OR.;
	(Empty(PA9->PA9_GRUPO1) 	.AND.  Empty(PA9->PA9_GRUPO2)	.AND.;
  	 Empty(PA9->PA9_PROD1)	.AND. !Empty(PA9->PA9_PROD2))
  	lProduto	:= .T.
  	lRet     := .T.
Endif

If (!Empty(PA9->PA9_GRUPO1)	.AND. !Empty(PA9->PA9_GRUPO2)	.AND.;
   Empty(PA9->PA9_PROD1) 	.AND. Empty(PA9->PA9_PROD2)) .OR.;
	(Empty(PA9->PA9_GRUPO1)	.AND. !Empty(PA9->PA9_GRUPO2) .AND.;
   Empty(PA9->PA9_PROD1) 	.AND. Empty(PA9->PA9_PROD2))
	lGrupo 	:= .T.
  	lRet     := .T.	
Endif

If lProduto
    @ nLin,81 PSAY Rtrim(STR0032)+" "+PA9->PA9_PROD1+" "+Rtrim(STR0033)+" "+PA9->PA9_PROD2
  						//"Do produto "					" ate o produto "
   nLin+=1
	If nLin >= 58     
	   nLin := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
	   nLin := PROW() + 1	//+= 1
	End
ElseIf lGrupo
  	@ nLin,81 PSAY Rtrim(STR0034)+" "+PA9->PA9_GRUPO1+" "+Rtrim(STR0034)+" "+PA9->PA9_GRUPO2
  						//"Do grupo   "					" ate o grupo "
   nLin+=1
	If nLin >= 58     
	   nLin := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
	   nLin := PROW() + 1	//+= 1
   End
EndIf   	

Return(lRet)
