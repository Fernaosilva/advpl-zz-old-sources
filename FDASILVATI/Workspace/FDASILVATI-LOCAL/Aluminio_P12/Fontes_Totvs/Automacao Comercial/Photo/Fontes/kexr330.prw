#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXR330.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXR330  º Autor ³ MARCIO DOMINGOS    º Data ³  21/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para Impressao de Envelope como Formulario Continuo º±±  
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaLoja - Especifico Kodak                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracao ³ Ronaldo - 07/05/02 - Inclusao da geracao de envelopes com  º±±
±±º          ³ o digito verificador conforme o campo A1_KUSADV.		     º±±
±±ºAlteracao ³ Ronaldo - 07/05/02 - Alterado a interpretacao do campo     º±±
±±º          ³ Mensagem do arquivo PC9 para utilizar "" (aspas) quando forº±±
±±º          ³ uma literal e tambem imprimir campos do SA1 (SA1->A1_COD). º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                      
Function KEXR330()

dbSelectarea("PC3") // Controle de Impressao de Envelopes
dbSetOrder(1)
dbgotop()                                            

Private aRotina	:=  {	{STR0001, 	"AxPesqui"  , 0 ,	1},;		// Pesquisar
								{STR0002,	"KEXR331"	, 0 ,	3}}		// Imprimir

Private cCadastro := OemToAnsi(STR0003)   //Controle de Impressao de Envelopes
                     
mBrowse( 6, 1,22,75,"PC3")

Return(.T.)       
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXR311  º Autor ³ MARCIO DOMINGOS    º Data ³  21/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para Impressao de Envelope como Formulario Continuo º±±                                                      
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Kexr330                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Function KEXR331()     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local aArea       := GetArea()
Local aAreaPC3    := PC3->(GetArea())
Local aAreaSA1    := SA1->(GetArea())
Local aAreaPC9    := PC9->(GetArea())
Local aAreaPC8    := PC8->(GetArea())
Local cDesc1      := OemToAnsi(STR0003) // "Impressao de Envelopes Padronizados"    
Local cDesc2      := ""
Local cDesc3      := "                                                      " 
Local cQuery      := "" 
Local aRegs       := {}  
Local	lContinua   := .T.
Local cCliente,cEnvel1,cEnvel2

Private M_PAG     := 1
Private cTamanho  := "P"
Private cString   := "PC3"
Private cTitulo   := OemToAnsi(STR0003) // "Impressao de Envelopes Padronizados"    
Private cTit_Desc := "" 
Private cPerg     := "KEX330"
Private cWnrel    := "KEXR330"
Private nLastKey  := 0
Private aReturn   := { , 1,"", 2, 2, 1, "",1 }  //Zebrado
Private cTit_Desc := "" 
Private aCampos   :={}
Private cArqTRB	:= "" 
Private cChave    := ""
Private cArqInd   := "" 
Private nContador := 0
Private lNumPar   := .T.
Private lUsaDV    := .F.

dbSelectArea("PC8")  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//         +-----+-----+-------+------+------+--------+----+----+---+---+---+-----------------------+----------+--------+-------+-------+-------------------+-------+-------+-------+-------+---+---+---+-------+-------+---+---+---+-------+-------+---+---+---+-------+-------+---+-------+------+
//         |GRUPO|ORDEM|PERGUNT|PERSPA|PERENG|VARIAVL |TIPO|TAMA|DEC|PRE|GSC|VALID 			 		|   VAR01  |DEF01   |DEFSPA1|DEFENG1|CNT01				|VAR02	|DEF02	|DEFSAP2|DEFENG2|CNT|VAR|DEF|DEFSPA3|DEFENG3|CNT|VAR|DEF|DEFSPA4|DEFENG4|CNT|VAR|DEF|DEFSPA5|DEFENG5|CNT| F3 	|GRPSXG|
//         |     |     |       |		  		      |    |NHO |   |SEL|   |       				|          |        |       |       |                   |       |       |       |       |02	|03 |03 |       |       |03 |04 |04 |       |       |04	|05 |05 |       |       |05 |		|
AADD(aRegs,{cPerg,"01",STR0008,STR0008,STR0008,"mv_ch1", "C",10	,0	,0	,"G",""	,"mv_par01",""   	,""		,""		,""				,""		,""		,""		,""		,"","","","",""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""})				//"Do envelope       :"
AADD(aRegs,{cPerg,"02",STR0009,STR0009,STR0009,"mv_ch2", "C",10	,0	,0	,"G","(Val(mv_par02)>=Val(mv_par01))" 	,"mv_par02",""   	,""		,""		,"ZZZZZZZZZZ"		,""		,""		,""		,""		,"","","","",""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""})			//"Ate o Envelope    :"
AADD(aRegs,{cPerg,"03",STR0023,STR0023,STR0023,"mv_ch3", "C",04	,0	,0	,"G",""	,"mv_par03",""   	,""		,""		,"0001"			,""		,""		,""		,""		,"","","","",""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,"PC8"	,""})			//"Modelo do Envelope:"
AADD(aRegs,{cPerg,"04",STR0010,STR0010,STR0010,"mv_ch4", "C",06	,0	,0	,"G","ExistCpo('SA1',mv_par04)","mv_par04",""   	,""		,""		,""				,""		,""		,""		,""		,"","","","",""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,"SA1"	,""})			//"Para o Cliente  	:"
AADD(aRegs,{cPerg,"05",STR0024,STR0024,STR0024,"mv_ch5", "C",02	,0	,0	,"G","ExistCpo('SA1',mv_par04+mv_par05)","mv_par05",""   	,""		,""		,"  "				,""		,""		,""		,""		,"","","","",""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""		,""})			//"Da Loja        	:"
AADD(aRegs,{cPerg,"06",STR0011,STR0011,STR0011,"mv_ch6", "N",01,0 ,0 ,"C","" ,"mv_par06",STR0012,STR0012,STR0012 ,"","",STR0025,STR0025,STR0025,"","",STR0038,STR0038,STR0038,"","","","","","","","","","","","",""}) // "Tipo   	:"	
   
ValidPerg(aRegs,cPerg)
		
Pergunte(cPerg,.F.)
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,)

If nLastKey == 27 .OR. Lastkey() == 27
  	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27 .OR. Lastkey() == 27
  	Return
Endif   

lUsaDv := UsaDV(mv_par04,mv_par05)

If lUsaDv
	cCliente := Right(mv_par04,4)
	cEnvel1  := KInverte(Right(StrZero(Val(SubStr(mv_par01,1,9)),9),5))
	cEnvel2  := KInverte(Right(StrZero(Val(SubStr(mv_par02,1,9)),9),5))
	mv_par01 := Alltrim(mv_par01) + KMod11(cCliente+cEnvel1,2,6)
	mv_par02 := Alltrim(mv_par02) + KMod11(cCliente+cEnvel2,2,6)
EndIf

If Empty(MV_PAR01) .OR. Empty(MV_PAR02) .OR. Val(MV_PAR01) == 0 .OR. Val(MV_PAR02) == 0
	lContinua := .F.
EndIf

If	!lContinua .AND. (MV_PAR06 == 1 .OR. MV_PAR06 == 2)
	MsgInfo(OemToAnsi(STR0028))	// "Ja existem Envelopes Impressos nesta Sequencia para Este Cliente. Verifique os Parametros"	
Else
	RptStatus({|lEnd| LJR330Imp()},cTitulo)  // Passando variaveis locais como parametro
   TRB->( dbCloseArea() )
   Ferase(cArqTRB+".DBF")
Endif

RestArea(aAreaPC3)
RestArea(aAreaSA1)
RestArea(aAreaPC9)
RestArea(aAreaPC8)
RestArea(aArea)

MS_FLUSH()

Return (.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LJR330IMP³ Autor ³ MARCIO                ³ Data ³ 04.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao de Envelopes Padronizados via Configurador KEXA390³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 										  						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJR330Imp() 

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

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GeraTRB()³ Autor ³                       ³ Data ³ 04.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao de Envelopes Padronizados via Configurador KEXA390³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 										  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraTRB()

Local cColuna    := ""
Local cLinha     := ""
Local cConteudo  := ""
Local nNivel     := 0
Local I          := 0
Local cNomeCli   := Space(30)
Local cTelCli	 := Space(15)
Local IU         := 0

Private	ckalias  := ""
Private cknivel  := ""
Private	nNumEnv	 := Val(MV_PAR01)
Private	cCodCli, cLoja
Private  IU
Private CtImp           //Esta variavel deve ser private para utilizar a funcao fa150Orig()
Private cEnv     := StrZero(nNumEnv,10)

dbSelectArea("SA1")
dbSetOrder(1)
If	dbSeek(xFilial("SA1")+MV_PAR04+MV_PAR05)
	cCodCli  :=	SA1->A1_COD
	cLoja		:=	SA1->A1_LOJA
	cNomecli	:=	SA1->A1_NOME
	cTelCli	:=	SA1->A1_TEL
End

dbSelectArea("PC8")	 // Cabecalho Modelos de Envelopes
dbSetOrder(1)
If	!dbSeek(xFilial("PC8")+mv_par03)
	MsgInfo(STR0026,STR0027)    //"Modelo de Envelope nao encontrado, verifique os parametros !"
	Return (.F.)
Endif    

PROCREGUA(val(MV_PAR02)-val(MV_PAR01))

For IU :=nNumEnv To Val(MV_PAR02)
	
	If	MV_PAR06 == 1	.OR. MV_PAR06 == 3  // Imprime e Grava
	
		DbSelectArea("PC3")
		DbSetOrder(1)
		If DbSeek(xFilial("PC3")+StrZero(nNumEnv,10)+mv_par04+mv_par05) .AND. MV_PAR06 == 1
			Loop
		EndIf
		
		dbSelectArea("PC9")
		dbGoTop()
		If	dbSeek(xFilial("PC9")+mv_par03)
			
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
			
			While PC9->PC9_COD == MV_PAR03 .AND. !Eof()
				
		       	If Val(PC9_LINHA) == 0 .AND. Val(PC9_COLUNA) == 0 .AND. Val(PC9_TAM) == 0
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
               If PC8->PC8_NENV>1 .AND. lNumPar
                  cColuna  := STRZERO(val(PC9->PC9_COL2),3)       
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
				
			End

			If MV_PAR06 == 1
				GravaEnvs()  // Grava Envelopes
			EndIf
			
			If lUsaDv
			   nNumEnv := MontaDig(nNumEnv,mv_par04,mv_par05)
			   IU := nNumEnv - 1
			Else
				nNumEnv++
			EndIf	
			
			cEnv := StrZero(nNumEnv,10)
			
		Endif
		
	ElseIf MV_PAR06 == 2	// Somente Grava
	
		DbSelectArea("PC3")
		DbSetOrder(1)
		If DbSeek(xFilial("PC3")+StrZero(nNumEnv,10)+mv_par04+mv_par05) .AND. MV_PAR06 == 1
			Loop
		EndIf
	
		GravaEnvs()  // Grava Envelopes
		
		If lUsaDv
		   nNumEnv := MontaDig(nNumEnv,mv_par04,mv_par05)
		   IU := nNumEnv - 1		
		Else
			nNumEnv++
		EndIf	

		cEnv := StrZero(nNumEnv,10)
		
	Endif
	
	// #DEFINE STR0034 "Aguarde...Selecionando os Registros para Impressao"
	IncProc(STR0034)
	
Next IU

If mv_par06 == 1
	If TRB->(Reccount())=0
	 	//#DEFINE STR0035 "Nao existe Envelopes a serem Impressos..."
	   MsgInfo(STR0035)
	   Return(.t.)
	Endif
EndIf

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

If	ALLTRIM(PC9_VAR) $ ALLTRIM("xEnv1") .OR. ALLTRIM(PC9_VAR) $ ALLTRIM("xEnv2")
        Retorno:= StrZero(nNumEnv,10)               //StrZero(IU,10)
Endif
//ElseIf ALLTRIM(PC9_VAR) $ 	ALLTRIM("xNome1")
//	Retorno:= cNomeCli
//ElseIf ALLTRIM(PC9->PC9_VAR) $ 	ALLTRIM("xTel1")
//	Retorno:= cTelCli
//Endif

Return(Retorno)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GravaEnvs ºAutor  ³ MARCIO DOMINGOS    º Data ³  21/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±  
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                      
Static Function GravaEnvs()  // Grava Dados

Local cNumEnv := StrZero(nNumEnv,10)
Local lFound

dbSelectarea("PC3")
dbSetOrder(1)
lFound := dbSeek(xfilial("PC3") + cNumEnv + cCodCli + cLoja)
RecLock("PC3", !lFound)  // se nao encontrar registro, grava novamente

PC3->PC3_FILIAL 	:= xFILIAL("PC3")
PC3->PC3_ENVELO 	:= cNumEnv
PC3->PC3_CODCLI 	:= cCodCli
PC3->PC3_LOJA	  	:= cLoja
dbCommit()
MsUnlock()                    

Return (.T.)