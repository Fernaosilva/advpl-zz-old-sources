#include "rwmake.ch"      
#include "KEXR380.ch"    
/*/           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXR380	³ Autor ³ MARCIO                ³ Data ³ 04.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao de Envelopes Padronizados via Configurador KEXA390³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ KEXR380       											  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nao tem	                 									        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Ronaldo - 07/05/02 - Alterado a interpretacao do campo     ³±±
±±³          ³ Mensagem do arquivo PC9 para utilizar "" (aspas) quando for³±±
±±³          ³ uma literal e tambem imprimir campos do SA1 (SA1->A1_COD). ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function kexr380(cEnvelope,cModelo,cCliente,cLoja)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local aRegs     := {} 
Local aAreaPA1 := PA1->(GetArea())
Local aAreaSA1 := SA1->(GetArea())
Local aAreaPC9 := PC9->(GetArea())
Local aAreaPC8 := PC8->(GetArea())

 
Local cDesc1    := STR0001 //"Impressao de Envelopes Padronizados Baseado "
Local cDesc2    := STR0002 //"nos parametros do configurador de envelopes "
Local cDesc3    := ""
Local cQuery    := "" 
Local cTamanho  := "P"
Local cString   := "PA1"
Local cWnrel    := "KEXR380"
Local cTitulo   := STR0003 //"Impressao de Envelopes Padronizados"    
Local lAuto     := .F.
Local cEnv      := cEnvelope
Local cMod      := cModelo
Local nTipo	 	 := 0

Private nLastKey  := 0
Private M_PAG     := 1
Private aReturn   := { , 1,"", 2, 2, 1, "",1 }  //Zebrado
Private cPerg     := "KER380"
Private aCampos   :={}
Private cArqTRB	:= "" 
Private cChave    := ""
Private cArqInd   := "" 
Private nContador := 0
Private lNumPar   := .T.
dbSelectArea("PC8")  

//If !lAuto
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		//         +-----+-----+-------+------+------+--------+----+----+---+---+---+-----------------------+----------+--------+-------+-------+-------------------+-------+-------+-------+-------+---+---+---+-------+-------+---+---+---+-------+-------+---+---+---+-------+-------+---+-------+------+
		//         |GRUPO|ORDEM|PERGUNT|PERSPA|PERENG|VARIAVL |TIPO|TAMA|DEC|PRE|GSC|VALID 			 		|   VAR01  |DEF01   |DEFSPA1|DEFENG1|CNT01				|VAR02	|DEF02	|DEFSAP2|DEFENG2|CNT|VAR|DEF|DEFSPA3|DEFENG3|CNT|VAR|DEF|DEFSPA4|DEFENG4|CNT|VAR|DEF|DEFSPA5|DEFENG5|CNT| F3 	|GRPSXG|
		//         |     |     |       |		  		      |    |NHO |   |SEL|   |       				|          |        |       |       |                   |       |       |       |       |02	|03 |03 |       |       |03 |04 |04 |       |       |04	|05 |05 |       |       |05 |		|
		//  (aPerg,{cPerg,"01" ,STR013	,STR023,STR033,"MV_CH1","C" ,02	,0	,0  ,"G",""						,"mv_par01",""		,""		,""		,""					,""		,""   	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""   	,""		,""		,""}) 	// Modelo 508
		AADD(aRegs,{cPerg,"01",STR0005,STR0005,STR0005,"mv_ch1", "C",10	,0	,0	,"G",""						,"mv_par01",""   	,""		,""		,""				,""		,""		,""		,""		,"","","","",""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,"PA1"	,""})				//"Do envelope            :"
		AADD(aRegs,{cPerg,"02",STR0006,STR0006,STR0006,"mv_ch2", "C",10	,0	,0	,"G","(mv_par02>=mv_par01)"	,"mv_par02",""   	,""		,""		,"ZZZZZZZZZZ"		,""		,""		,""		,""		,"","","","",""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,"PA1"	,""})	//"Ate o Envelope         :"
		AADD(aRegs,{cPerg,"03",STR0007,STR0007,STR0007,"mv_ch3", "C",04	,0	,0	,"G",""						,"mv_par03",""   	,""		,""		,"0001"			,""		,""		,""		,""		,"","","","",""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,"PC8"	,""})				//"Modelo do Envelope     :"
		AADD(aRegs,{cPerg,"04",STR0010,STR0010,STR0010,"mv_ch4", "C",06	,0	,0	,"G",""						,"mv_par04",""   	,""		,""		,""				,""		,""		,""		,""		,"","","","",""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,"SA1"	,""})				//"Do Cliente  :"
		AADD(aRegs,{cPerg,"05",STR0008,STR0008,STR0008,"mv_ch5", "C",02	,0	,0	,"G",""						,"mv_par05",""   	,""		,""		,"  "				,""		,""		,""		,""		,"","","","",""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""		,""})				//"Da Loja       
		AADD(aRegs,{cPerg,"06",STR0011,STR0011,STR0011,"mv_ch6", "C",06	,0	,0	,"G",""						,"mv_par06",""   	,""		,""		,"ZZZZZZ"		,""		,""		,""		,""		,"","","","",""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,"SA1"	,""})				//"Ate o Cliente  :"	
		AADD(aRegs,{cPerg,"07",STR0009,STR0009,STR0009,"mv_ch7", "C",02	,0	,0	,"G",""						,"mv_par07",""   	,""		,""		,"ZZ"				,""		,""		,""		,""		,"","","","",""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""		,""})				//"Ate a Loja             :"	
    
		ValidPerg(aRegs,"KER380")
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte(cPerg,.T.)
//Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cWnrel := SetPrint(cString,cWnrel,if(!lAuto,cPerg,''),cTitulo,cDesc1,cDesc2,cDesc3,.F.,)
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,)

If nLastKey == 27 .or. Lastkey() == 27
  Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27 .or. Lastkey() == 27
  Return
Endif   

nTipo := IF( aReturn[4]==1,15,18)

RptStatus({|lEnd| LJR380Imp(cTamanho,cTitulo,cWnrel,nLastkey,nTipo)},cTitulo)  // Passando variaveis locais como parametro

TRB->( dbCloseArea() )
Ferase(cArqTRB+".DBF")

RestArea(aAreaSA1)
RestArea(aAreaPC9)
RestArea(aAreaPC8)
RestArea(aAreaPA1)

Return        
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GeraTRB()³ Autor ³                       ³ Data ³ 04.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao de Envelopes Padronizados via Configurador KEXA390³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 										  						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraTRB()

Local cColuna   := ""
Local cLinha    := "" 
Local cConteudo := "" 
Local nNivel    := 0
Local ckalias
Private cknivel    := ""
Private nNumEnv    := 0
Private cEnv       := StrZero(nNumEnv,10)

dbSelectArea("PC8")	 // Cabecalho Modelos de Envelopes
dbSetOrder(1)
dbSeek(xFilial("PC8")+mv_par03)

IF !Found()
  MsgBox(STR0032,STR0033)    //"Modelo de Envelope nao encontrado, verifique os parametros !"
  Return (.F.)
Endif  

dbSelectArea("PC9")	 // Configuracao de Envelopes
dbSetOrder(2)   //Codigo + linha + coluna

dbSelectArea("PA1")  // Envelopes
dbSetOrder(1)                  
PROCREGUA(PA1->(RECCOUNT())) 

Set Softseek On
dbSeek(xFilial("PA1")+mv_par01+mv_par04+mv_par05)
Set Softseek Off

Do While 	PA1_FILIAL 	== xFilial("PA1") 	.And.; 
				PA1_ENVELO 	>= mv_par01	 			.And.;
				PA1_ENVELO 	<= mv_par02 			.And.;
				(PA1_CODCLI >= MV_PAR04				.And.;
				PA1_LOJA		>= MV_PAR05				.AND.;
				PA1_CODCLI	<= MV_PAR06				.AND.;
				PA1_LOJA		<=	MV_PAR07)			.AND.;
				!PA1->(Eof())

				nNumEnv := Val(PA1_ENVELO)
				cEnv    := StrZero(nNumEnv,10)				           
				
		   	nContador:=nContador+1
            If PC8->PC8_NENV>1
			      if Int(nContador/2)*2 = nContador   // Par
				      lNumPar := .T.                   // Indica 2 Coluna
			      Else
				      lNumPar := .F.                   // Indica 1 Coluna
				      nNivel  := nNivel+1
               Endif
			   Else
				   nNivel  := nNivel+1
				   lNumPar := .F.                             
			   Endif
            
            // pontera arquivos
         	DbSelectArea("SA1")
         	DbSetOrder(1)
	         DbSeek(xFilial("SA1")+PA1->PA1_CODCLI+PA1->PA1_LOJA)
	
	         dbSelectArea("PA1")
	         If PA1_FLGSTA = "C" 
	            PA1->(DBSKIP())
	            LOOP
	         ENDIF
	              
	       
	       	dbSelectArea("PC9")
  		      Set Softseek On
  		      dbSeek(xFilial("PC9")+mv_par03)
  		      Set Softseek Off
		      Do while mv_par03 == PC9_Cod .and. !PC9->(Eof())
		       	If Val(PC9_LINHA) == 0 .and. Val(PC9_COLUNA) == 0 .and. Val(PC9_TAM) == 0
		             Skip
		             Loop
		         Endif                     
		    
               Setprvt(PC9_Var)                 
		         // Identifica o Alias do Arquivo 
		         If SUBS(PC9_CAMPO,4,1) = "_"
		            ckalias := Subs(PC9_CAMPO,1,3)+"->"
		         ElseIf SUBS(PC9_CAMPO,3,1) = "_"
		            ckalias := "S"+Subs(PC9_CAMPO,1,2)+"->"
		         Else
		            ckalias := ""
		         Endif      
    
		         If !Empty(ckalias)
                  If "XMENS"  $  Upper(PC9_VAR)
                     If !fa150Orig( &(ckalias+(PC9_CAMPO)) )           // Verifica se conteudo esta correto
                        dbSelectArea("PC9")
                        PC9->(dbSkip())
                        Loop
                     Endif            
                     &(PC9_VAR)  := &(&(ckalias+(PC9_CAMPO)))  // Retorna o conteudo do campo
                  Else
                     &(PC9_VAR)  := &(ckalias+(PC9_CAMPO))  // Retorna o conteudo do campo
                  EndIf
		         Else
		            &PC9_VAR 	:= &PC9_CAMPO 				// Retorna o conteudo de uma funcao
		         Endif    

		         //cConteudo:= IIF(Valtype(&(PC9->PC9_VAR))#"C",&(PC9->PC9_VAR),SubStr(&(PC9->PC9_VAR),1,Val(PC9->PC9_TAM)))
		         cConteudo:= ValConteudo()
               
               If "XULTPOS" $ Upper(PC9_VAR)
               	cConteudo := "XULTPOS"
               EndIf                                                                                  
               
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Define a Coluna de Impressao          ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               If PC8->PC8_NENV>1 .And. lNumPar
                  cColuna  := STRZERO(val(PC9->PC9_COL2),3)       ø
               Else 
                  cColuna  := STRZERO(val(PC9->PC9_COLUNA),3)
               Endif      

               cLinha   := STRZERO(val(PC9->PC9_LINHA),3)
               
            	RecLock("TRB",.T.)
               TRB->TRB_NIVEL  	:=	strzero(nNivel,3)
               TRB->TRB_LINHA  	:=	cLinha
               TRB->TRB_COLUNA	:=	cColuna
               TRB->TRB_DESCRI 	:= cConteudo
      	      MsUnlock()
	            
	            dbSelectArea("PC9")
		         PC9->(dbSkip())

		      Enddo                                                                 
  	
	         dbSelectArea("PA1")  
  	         PA1->(dbskip())   
  	
	        	// #DEFINE STR0034 "Aguarde...Selecionando os Registros para Impressao"
  	         IncProc(STR0034)
  	         
Enddo     

If TRB->(Reccount())=0
 	//#DEFINE STR0035 "Nao existe Envelopes a serem Impressos..."
   MsgInfo(STR0035)
   Return(.t.)
Endif

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ValConteudo³Autor ³                       ³ Data ³ 04.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao de Envelopes Padronizados via Configurador KEXA390³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 										  						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValConteudo() 
Local Retorno
If Valtype(&(PC9->PC9_VAR))#"C" 
    If Valtype(&(PC9->PC9_VAR)) = "N"
       Retorno:=str(&(PC9->PC9_VAR))
    ElseIF Valtype(&(PC9->PC9_VAR)) = "D"
       Retorno:=DTOC(&(PC9->PC9_VAR))
    Else
       Retorno:=""
    endif   
Else  
   Retorno:=SubStr(&(PC9->PC9_VAR),1,Val(PC9->PC9_TAM))
Endif

Return(Retorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LJR380IMP³ Autor ³ MARCIO                ³ Data ³ 04.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao de Envelopes Padronizados via Configurador KEXA390³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 										  						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJR380Imp(cTamanho,cTitulo,cWnrel,nLastkey,nTipo) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo Temporario                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aCampos,{"TRB_NIVEL" ,"C",3,0}) 
AADD(aCampos,{"TRB_LINHA" ,"C",3,0}) 
AADD(aCampos,{"TRB_COLUNA","C",3,0}) 
AADD(aCampos,{"TRB_DESCRI","C",60,0}) 

cArqTRB	:= CriaTrab(aCampos)  
dbUseArea(.T.,,cArqTrb,"TRB", If(.F. .OR. .F., !.F., NIL),.F.)

dbSelectArea("TRB")
cChave  := "TRB_NIVEL+TRB_LINHA+TRB_COLUNA"
cArqInd := CriaTrab(Nil,.F.)

//	#DEFINE STR0036 "Selecionando Registros..."
IndRegua("TRB",cArqInd,cChave,,,STR0036)

//	#DEFINE STR0037 "Processando... Aguarde....."
Processa({|lEnd| GeraTrb()},STR0037)

If TRB->(Reccount())=0
   Return(.t.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa a Impressao do Arquivo Temporario                           ³
//³ O arquivo Temporario esta indexado por linha e Coluna               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbselectArea("TRB") 
dbgotop() 
SetRegua(Reccount())
cknivel:=TRB->TRB_NIVEL
SetPrc(0,0)
@ Prow(),Pcol()  psay chr(15)
While !TRB->(EOF())

      cLinha :=Val(TRB->TRB_LINHA)
      cColuna:=Val(TRB->TRB_COLUNA)
      cDescri:=ALLTRIM(TRB->TRB_DESCRI)

      If Alltrim(cDesCri) == "XULTPOS"
	      @ cLInha,cColuna 	Psay " "
      Else
	      @ cLInha,cColuna 	Psay cDescri
      EndIf 

      TRB->(DBSKIP())    
      
      If cknivel # TRB->TRB_NIVEL
			SetPrc(0,0)
         cknivel:=TRB->TRB_NIVEL
      Endif 

Enddo
@ Prow(),Pcol()  psay chr(18)
If aReturn[5] = 1
   Set Printer TO
   dbCommitAll()
   ourspool(cWnrel)
Endif

MS_FLUSH()



