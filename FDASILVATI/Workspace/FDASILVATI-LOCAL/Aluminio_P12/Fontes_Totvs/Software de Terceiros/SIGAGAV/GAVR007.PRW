#INCLUDE "GAVR007.ch"
#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVR300   º Autor ³ José Lucas º Data ³  05/05/06   		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatório de Retificações Aplicadas  					  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GAVR007

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1	:= STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2	:= STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3	:= STR0003 //"Relatório de Retificações Aplicadas"
Local cPict		:= ""
Local titulo	:= STR0004 //"Relatório de Retificações Aplicadas"
Local nLin		:= 80

Local Cabec1	:= ""
Local Cabec2	:= ""
Local Imprime	:= .T.
Local aOrd	 := {STR0005,; 		//	"Por TimekeeperCodigo de Retificação"
                        STR0006,;   	// "Codigo de Cliente"
                        STR0007,;   	// "Codigo do Contrato"
						STR0008} 		// "Codigo do Assunto"

Local cPerg		:= "GVR007    "

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "GAVR007" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 15
Private aReturn      := { STR0009, 1, STR0010, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "GAVR007" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "FS8"

AjustaSX1(cPerg)

// Criação das variáveis de parametrização
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RunReport º Autor ³ José Lucas         º Data ³  23/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVR007                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cQuery	:= ""
Local nCont		:= 0   
Local nCount	:= 0
Local aArea		:= GetArea()

Local cLinha    := ""       
Local cLinha2 	:= ""
Local aLinha	:= Array(11)   
Local aLinha2	:= Array(11)
Local aTotal    := Array(2)
Local cPictVUni := "@E 9,999.99"
Local cPictQtde := "@E 999,999,999.99"
Local cPictVTot := "@E 999,999,999.99"

Local aCabExcel := {}	//Cabecalho par aPlanilha Excel
Local aDetExcel := {}	//Detalhe para Planilha Excel

Local cDespAnt	:= ""  
Local cCliente	:= ""
Local cAssunt 	:= ""  
Local cContra	:= ""

Local bCabec	:= { ||	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo), ;
      						nLin := 8 }
Local nValAux	:= 0.00
Local nOrdem    := aReturn[8] 
Local lFirstTK  := .T.
Local nTotalRec := 0

Local aResumo01 := {}
Local aResumo02 := {}
Local nPosResumo := 0


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criação da área temporaria (query) com os registros selecionados    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("RPTREL") > 0
	RPTREL->(DbCloseArea())
EndIf

cQuery := "Select FSL.FSL_TIMEK, "
cQuery += "FSA.FSA_APELID, "
cQuery += "FSK.FSK_CODIGO, "
cQuery += "FSK.FSK_DESCRI, "
cQuery += "FSL.FSL_DIGITA, "
cQuery += "FSL.FSL_HRCENT, "
cQuery += "FS8.FS8_VLROP, "
cQuery += "FS8.FS8_VLROP * FSL.FSL_VLRUNI VLRTOTAL, "
cQuery += "FSC.FSC_CODCLI, "
cQuery += "FSL.FSL_CONTRA, "
cQuery += "FSL.FSL_ASSUNT, "   
cQuery += "FSB.FSB_DESCRI, "    
cQuery += "SA1.A1_NOME "    
cQuery += "  From " + RetSqlName("FSK") + " FSK, "
cQuery += RetSqlName("FS8") + " FS8, "
cQuery += RetSqlName("FSL") + " FSL, "
cQuery += RetSqlName("FSA") + " FSA, "
cQuery += RetSqlName("FSC") + " FSC, "    
cQuery += RetSqlName("FSB") + " FSB, "      
cQuery += RetSqlName("SA1") + " SA1 "
cQuery += " Where FSK.FSK_FILIAL = '" + xFilial("FSK") + "' "
cQuery += "   And FSK.FSK_CODIGO Between '" + mv_par01 + "' And '" + mv_par02 + "' "
cQuery += "   And FSK.D_E_L_E_T_ = ' ' "
cQuery += "   And FS8.FS8_FILIAL = '" + xFilial("FS8") + "' "   
cQuery += "   And FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "     
cQuery += "   And SA1.A1_FILIAL = '" + xFilial("SA1") + "' "
cQuery += "   And FS8.FS8_CODCRI = FSK.FSK_CODIGO "
cQuery += "   And FSL.FSL_DIGITA Between '" + Dtos(mv_par11) + "' And '" + Dtos(mv_par12) + "' "
cQuery += "   And FS8.D_E_L_E_T_ = ' ' "
cQuery += "   And FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   And FSL.FSL_MSIDEN  = FS8.FS8_IDPAI "
cQuery += "   And FSL.FSL_CONTRA Between '" + mv_par07 + "' And '" + mv_par08 + "' "
cQuery += "   And FSL.FSL_ASSUNT Between '" + mv_par09 + "' And '" + mv_par10 + "' "
cQuery += "   And FSL.D_E_L_E_T_ = ' ' "
cQuery += "   And FSA.FSA_FILIAL = '" + xFilial("FSA") + "' " 
cQuery += "   And FSA.FSA_CODIGO = FSL.FSL_TIMEK"
cQuery += "   And FSA.D_E_L_E_T_ = ' ' "
cQuery += "   And FSC.FSC_FILIAL = '" + xFilial("FSC") + "' "
cQuery += "   And FSC.FSC_CODIGO = FSL.FSL_CONTRA "          
cQuery += "   And FSB.FSB_CODIGO = FSL.FSL_ASSUNT " 
cQuery += "   And SA1.A1_COD = FSC.FSC_CODCLI " 
cQuery += "   And FSC.FSC_CODCLI Between '" + mv_par03 + "' And '" + mv_par04 + "' "
cQuery += "   And FSC.FSC_LOJA Between '" + mv_par05 + "' And '" + mv_par06 + "' "
cQuery += "   And FSC.D_E_L_E_T_ = ' ' "    
cQuery += "   And FSB.D_E_L_E_T_ = ' ' "    
cQuery += "   And SA1.D_E_L_E_T_ = ' ' "

If nOrdem == 1
	cQuery += " Order By FSL.FSL_TIMEK"		//Código de Timekeeper
ElseIf nOrdem == 2
	cQuery += " Order By FSC.FSC_CODCLI"	//Código do Cliente
ElseIf nOrdem == 3
	cQuery += " Order By FSL.FSL_CONTRA"	//Código do Contrato
ElseIf nOrdem == 4
	cQuery += " Order By FSL.FSL_ASSUNT"	//Código do Assunto
ElseIf nOrdem == 5
	cQuery += " Order By FSA.FSA_CODIGO + FSK.FSK_CODIGO + FSL.FSL_DIGITA + FSC.FSC_CODCLI + FSL.FSL_CONTRA + FSL.FSL_ASSUNT" //Código do TimeKeeper
EndIf	
	
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTREL', .F., .T.)

TcSetField("RPTREL","FSL_DIGITA","D",8,0)
TcSetField("RPTREL","FSL_HRCENT","N",TamSX3("FSL_HRCENT")[1],TamSX3("FSL_HRCENT")[2])
TcSetField("RPTREL","FS8_VLROP","N",TamSX3("FS8_VLROP")[1],TamSX3("FS8_VLROP")[2])
TcSetField("RPTREL","VLRTOTAL","N",TamSX3("FSL_VLRUNI")[1],TamSX3("FSL_VLRUNI")[2])
                       
Count to nTotalRec
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(nTotalRec)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento e impressão                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RPTREL->(DbGoTop())

Do Case
	Case   nOrdem == 1 
					//COD.TMK     NOME TIMEKEEPER                COD.RET   DATA              HORAS    VLR.UNITARIO     VALOR TOTAL     CLIENTE  CONTRATO    ASSUNTO   
		cLinha    := "######## #  ##############################   ###     ######## ##############        ########  ##############     ######   ##########  ###########" 		          
		Cabec1	:= STR0012 //COD.TMK     NOME TIMEKEEPER                  COD.RET          DATA      HORAS     VLR.UNITARIO       VALOR TOTAL     CLIENTE  CONTRATO     ASSUNTO     		
	 
		While !RPTREL->(EOF())
		  
			cTimeKeper := RPTREL->FSL_TIMEK
			lFirstTk := .T.
		
			While !RPTREL->(EOF());
				 .AND. RPTREL->FSL_TIMEK == cTimeKeper
		
				aTotal[1] := 0
				aTotal[2] := 0
				
				cCodeRetif := RPTREL->FSK_CODIGO
		
				While !RPTREL->(EOF());
					 .AND. RPTREL->FSL_TIMEK == cTimeKeper .AND. RPTREL->FSK_CODIGO == cCodeRetif
		
					IncRegua()
		  
				   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   			//³ Verifica o cancelamento pelo usuario...                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lAbortPrint .AND. mv_par14 == 2    
		    			@nLin,00 PSAY STR0011 //"*** CANCELADO PELO OPERADOR ***"
		    		  	Exit    
					Endif
		
					//	If nLin == 9
					//		lFirstTk := .T.
					//	EndIf
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Prepara Array para aLinha para descarregar impressão...             ³ 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
					If lFirstTK                          	
						aLinha[01] := RPTREL->FSL_TIMEK
				   		aLinha[02] := "-"
					   	aLinha[03] := RPTREL->FSA_APELID
					   	aLinha[04] := RPTREL->FSK_CODIGO
					   	aLinha[05] := RPTREL->FSL_DIGITA
				   		aLinha[06] := Transform(RPTREL->FSL_HRCENT,cPictQtde)
					   	aLinha[07] := Transform(RPTREL->FS8_VLROP,cPictVUni)		   	
					   	aLinha[08] := Transform(RPTREL->VLRTOTAL,cPictVTot)
					   	aLinha[09] := RPTREL->FSC_CODCLI
				   		aLinha[10] := RPTREL->FSL_CONTRA
					   	aLinha[11] := RPTREL->FSL_ASSUNT		   	
					  							
					   	lFirstTK := .F.
				   	
					Else
						aLinha[01] := " "
					   	aLinha[02] := " "
					   	aLinha[03] := " "
					   	aLinha[04] := RPTREL->FSK_CODIGO
				   		aLinha[05] := RPTREL->FSL_DIGITA
					   	aLinha[06] := Transform(RPTREL->FSL_HRCENT,cPictQtde)
					   	aLinha[07] := Transform(RPTREL->FS8_VLROP,cPictVUni)		   	
					   	aLinha[08] := Transform(RPTREL->VLRTOTAL,cPictVTot)
				   		aLinha[09] := RPTREL->FSC_CODCLI
					   	aLinha[10] := RPTREL->FSL_CONTRA
					   	aLinha[11] := RPTREL->FSL_ASSUNT		
					EndIf
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Prepara Arrays para impressao dos Resumos...                        ³ 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   	If mv_par13 == 1
				   		nPosResumo := AScan(aResumo01, {|x| AllTrim(x[1])== AllTrim(RPTREL->FSL_TIMEK) } )
		                If nPosResumo == 0
					   		AADD(aResumo01,{RPTREL->FSL_TIMEK,RPTREL->FSA_APELID,RPTREL->FS8_VLROP,RPTREL->VLRTOTAL})
					   	Else
					   		aResumo01[nPosResumo][3] := aResumo01[nPosResumo][3] + RPTREL->FS8_VLROP
					   		aResumo01[nPosResumo][4] := aResumo01[nPosResumo][4] + RPTREL->VLRTOTAL
					   	EndIf
					   	
				   		nPosResumo := AScan(aResumo02, {|x| AllTrim(x[1])== AllTrim(RPTREL->FSK_CODIGO) } )
		                If nPosResumo == 0
					   		AADD(aResumo02,{RPTREL->FSK_CODIGO,RPTREL->FSK_DESCRI,RPTREL->FS8_VLROP,RPTREL->VLRTOTAL})
					   	Else
					   		aResumo02[nPosResumo][3] := aResumo02[nPosResumo][3] + RPTREL->FS8_VLROP
					   		aResumo02[nPosResumo][4] := aResumo02[nPosResumo][4] + RPTREL->VLRTOTAL
					   	EndIf			   			
				   	EndIf	
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Prepara Array para exportar para Excel...                           ³ 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   	If mv_par14 == 1
				   		AADD(aDetExcel,{aLinha[01],;
			   							aLinha[03],;
			   							aLinha[04],;			
								   		aLinha[05],;
			   							aLinha[06],;
			   							aLinha[07],;			
								   		aLinha[08],;
			   							aLinha[09],;
			   							aLinha[10],;
			   							aLinha[11]})			
					EndIf
				   		   
				   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
		                    
		            aTotal[1] := aTotal[1] + RPTREL->FSL_HRCENT
		            aTotal[2] := aTotal[2] + RPTREL->VLRTOTAL  			
				
		    	    RPTREL->(DbSkip())
		    	End   
		
				//If mv_par14 == 2        
			        @ nLin,045 PSAY "---------------------------------------------------------------"
			    //EndIf    
		        
		        nLin ++
		        
				aLinha[01] := " "
			   	aLinha[02] := " "
			   	aLinha[03] := " "
			   	aLinha[04] := " "
		   		aLinha[05] := "TOTAL:"
			   	aLinha[06] := Transform(aTotal[1],cPictQtde)
			   	aLinha[07] := " "		   	
			   	aLinha[08] := Transform(aTotal[2],cPictVTot)
		   		aLinha[09] := " "                 
			   	aLinha[10] := " "
			   	aLinha[11] := " "              	
		
			   	If mv_par14 == 1
			   		AADD(aDetExcel,{aLinha[01],;
		  							aLinha[03],;
		   							aLinha[04],;			
							   		aLinha[05],;
		   							aLinha[06],;
		   							aLinha[07],;			
							   		aLinha[08],;
		   							aLinha[09],;
		   							aLinha[10],;
		   							aLinha[11]})			
				EndIf
		
			   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
			   	
		        nLin ++
		       
		   	End
		
		End                   
		
		
	Case nOrdem ==2 	     
	                //COD.ClI   NOME CLIENTE                                                 COD.RET  DATA              HORAS  VLR.UNITARIO      VALOR TOTAL     TIMEKEEPER  CONTRATO    ASSUNTO        		
		cLinha    := "###### #  ############################################################   ###    ######## ##############      ########   ##############     ########    ##########  ###########" 		          
		Cabec1	:= STR0013 //COD.ClI   NOME CLIENTE                                                 COD.RET  DATA              HORAS   VLR.UNITARIO      VALOR TOTAL     TIMEKEEPER  CONTRATO    ASSUNTO        		
		While !RPTREL->(EOF())
		  
			cCliente := RPTREL->FSC_CODCLI
			lFirstTk := .T.
		
			While !RPTREL->(EOF());
				 .AND. RPTREL->FSC_CODCLI == cCliente
		
				aTotal[1] := 0
				aTotal[2] := 0
				
				cCodeRetif := RPTREL->FSK_CODIGO
		
				While !RPTREL->(EOF());
					 .AND. RPTREL->FSC_CODCLI == cCliente .AND. RPTREL->FSK_CODIGO == cCodeRetif
		
					IncRegua()
		  
				   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   			//³ Verifica o cancelamento pelo usuario...                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lAbortPrint .AND. mv_par14 == 2    
		    			@nLin,00 PSAY STR0011 //"*** CANCELADO PELO OPERADOR ***"
		    		  	Exit    
					Endif
		
		//	If nLin == 9
		//		lFirstTk := .T.
		//	EndIf
		                                                                                             
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Prepara Array para aLinha para descarregar impressão...             ³ 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
					If lFirstTK                          	
						aLinha[01] := RPTREL->FSC_CODCLI
				   		aLinha[02] := "-"
					   	aLinha[03] := RPTREL->A1_NOME
					   	aLinha[04] := RPTREL->FSK_CODIGO
					   	aLinha[05] := RPTREL->FSL_DIGITA
				   		aLinha[06] := Transform(RPTREL->FSL_HRCENT,cPictQtde)
					   	aLinha[07] := Transform(RPTREL->FS8_VLROP,cPictVUni)		   	
					   	aLinha[08] := Transform(RPTREL->VLRTOTAL,cPictVTot)
					   	aLinha[09] := RPTREL->FSL_TIMEK
				   		aLinha[10] := RPTREL->FSL_CONTRA
					   	aLinha[11] := RPTREL->FSL_ASSUNT		   	
					  							
					   	lFirstTK := .F.
				   	
					Else
						aLinha[01] := ""
					   	aLinha[02] := ""
					   	aLinha[03] := ""
					   	aLinha[04] := RPTREL->FSK_CODIGO
				   		aLinha[05] := RPTREL->FSL_DIGITA
					   	aLinha[06] := Transform(RPTREL->FSL_HRCENT,cPictQtde)
					   	aLinha[07] := Transform(RPTREL->FS8_VLROP,cPictVUni)		   	
					   	aLinha[08] := Transform(RPTREL->VLRTOTAL,cPictVTot)
				   		aLinha[09] := RPTREL->FSL_TIMEK
					   	aLinha[10] := RPTREL->FSL_CONTRA
					   	aLinha[11] := RPTREL->FSL_ASSUNT		
					EndIf
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Prepara Arrays para impressao dos Resumos...                        ³ 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   	If mv_par13 == 1
				   		nPosResumo := AScan(aResumo01, {|x| AllTrim(x[1])== AllTrim(RPTREL->FSC_CODCLI) } )
		                If nPosResumo == 0
					   		AADD(aResumo01,{RPTREL->FSC_CODCLI,RPTREL->A1_NOME,RPTREL->FS8_VLROP,RPTREL->VLRTOTAL})
					   	Else
					   		aResumo01[nPosResumo][3] := aResumo01[nPosResumo][3] + RPTREL->FS8_VLROP
					   		aResumo01[nPosResumo][4] := aResumo01[nPosResumo][4] + RPTREL->VLRTOTAL
					   	EndIf
					   	
				   		nPosResumo := AScan(aResumo02, {|x| AllTrim(x[1])== AllTrim(RPTREL->FSK_CODIGO) } )
		                If nPosResumo == 0
					   		AADD(aResumo02,{RPTREL->FSK_CODIGO,RPTREL->FSK_DESCRI,RPTREL->FS8_VLROP,RPTREL->VLRTOTAL})
					   	Else
					   		aResumo02[nPosResumo][3] := aResumo02[nPosResumo][3] + RPTREL->FS8_VLROP
					   		aResumo02[nPosResumo][4] := aResumo02[nPosResumo][4] + RPTREL->VLRTOTAL
					   	EndIf			   			
				   	EndIf	
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Prepara Array para exportar para Excel...                           ³ 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   	If mv_par14 == 1
				   		AADD(aDetExcel,{aLinha[01],;
			   							aLinha[03],;
			   							aLinha[04],;			
								   		aLinha[05],;
			   							aLinha[06],;
			   							aLinha[07],;			
								   		aLinha[08],;
			   							aLinha[09],;
			   							aLinha[10],;
			   							aLinha[11]})			
					EndIf
				   		   
				   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
		                    
		            aTotal[1] := aTotal[1] + RPTREL->FSL_HRCENT
		            aTotal[2] := aTotal[2] + RPTREL->VLRTOTAL  			
				
		    	    RPTREL->(DbSkip())
		    	End   
		
				//If mv_par14 == 2        
			        @ nLin,073 PSAY "-------------------------------------------------------------"
			    //EndIf    
		        
		        nLin ++
		        
				aLinha[01] := " "
			   	aLinha[02] := " "
			   	aLinha[03] := " "
			   	aLinha[04] := " "
		   		aLinha[05] := "TOTAL:"
			   	aLinha[06] := Transform(aTotal[1],cPictQtde)
			   	aLinha[07] := " "		   	
			   	aLinha[08] := Transform(aTotal[2],cPictVTot)
		   		aLinha[09] := " "                 
			   	aLinha[10] := " "
			   	aLinha[11] := " "              	
		
			   	If mv_par14 == 1
			   		AADD(aDetExcel,{aLinha[01],;
		  							aLinha[03],;
		   							aLinha[04],;			
							   		aLinha[05],;
		   							aLinha[06],;
		   							aLinha[07],;			
							   		aLinha[08],;
		   							aLinha[09],;
		   							aLinha[10],;
		   							aLinha[11]})			
				EndIf
		
			   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
			   	
		        nLin ++
		       
			End
		
		End
		
	Case nOrdem == 3 	          
	
 	   			  //COD. CONTRATO  COD.RET  DATA              HORAS  VLR.UNITARIO     VALOR TOTAL    CLIENTE   TIMEKEEPER  ASSUNTO     		
		cLinha  := "##########       ###    ######## ##############      ########  ##############    ######    ########    ###########" 		          
		Cabec1	:= STR0014 //COD. CONTRATO  COD   DATA      HORAS       VLR.UNITARIO       VALOR TOTAL    CLIENTE   TIMEKEEPER  ASSUNTO    		
	
		While !RPTREL->(EOF())
		  
			cContrato := RPTREL->FSL_CONTRA
			lFirstTk := .T.
		
			While !RPTREL->(EOF());
				 .AND. RPTREL->FSL_CONTRA== cContrato
		
				aTotal[1] := 0
				aTotal[2] := 0
				
				cCodeRetif := RPTREL->FSK_CODIGO
		
				While !RPTREL->(EOF());
					 .AND. RPTREL->FSL_CONTRA == cContrato .AND. RPTREL->FSK_CODIGO == cCodeRetif
		
					IncRegua()
		  
				   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   			//³ Verifica o cancelamento pelo usuario...                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lAbortPrint .AND. mv_par14 == 2    
		    			@nLin,00 PSAY STR0011 //"*** CANCELADO PELO OPERADOR ***"
		    		  	Exit    
					Endif
		
				//	If nLin == 9
				//		lFirstTk := .T.
				//	EndIf
   		
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Prepara Array para aLinha para descarregar impressão...             ³ 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
					If lFirstTK                          	
						aLinha[01] := RPTREL->FSL_CONTRA
				   		aLinha[02] := RPTREL->FSK_CODIGO
					   	aLinha[03] := RPTREL->FSL_DIGITA					
				   		aLinha[04] := Transform(RPTREL->FSL_HRCENT,cPictQtde)
					   	aLinha[05] := Transform(RPTREL->FS8_VLROP,cPictVUni)		   	
					   	aLinha[06] := Transform(RPTREL->VLRTOTAL,cPictVTot)
					   	aLinha[07] := RPTREL->FSC_CODCLI
				   		aLinha[08] := RPTREL->FSL_TIMEK
					   	aLinha[09] := RPTREL->FSL_ASSUNT   	
					   	aLinha[10] := ""
					   	aLinha[11] := ""		   	
					  							
					   	lFirstTK := .F.
				   	
					Else
						aLinha[01] := " "
					   	aLinha[02] := RPTREL->FSK_CODIGO
				   		aLinha[03] := RPTREL->FSL_DIGITA
					   	aLinha[04] := Transform(RPTREL->FSL_HRCENT,cPictQtde)
					   	aLinha[05] := Transform(RPTREL->FS8_VLROP,cPictVUni)		   	
					   	aLinha[06] := Transform(RPTREL->VLRTOTAL,cPictVTot)
				   		aLinha[07] := RPTREL->FSC_CODCLI
					   	aLinha[08] := RPTREL->FSL_TIMEK
					   	aLinha[09] := RPTREL->FSL_ASSUNT 
					   	aLinha[10] := " "
					   	aLinha[11] := " "		
					EndIf
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Prepara Arrays para impressao dos Resumos...                        ³ 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   	If mv_par13 == 1
				   		nPosResumo := AScan(aResumo01, {|x| AllTrim(x[1])== AllTrim(RPTREL->FSL_CONTRA) } )
		                If nPosResumo == 0
					   		AADD(aResumo01,{RPTREL->FSL_CONTRA,RPTREL->FS8_VLROP,RPTREL->VLRTOTAL})
					   	Else
					   		aResumo01[nPosResumo][2] := aResumo01[nPosResumo][2] + RPTREL->FS8_VLROP
					   		aResumo01[nPosResumo][3] := aResumo01[nPosResumo][3] + RPTREL->VLRTOTAL
					   	EndIf
					   	
				   		nPosResumo := AScan(aResumo02, {|x| AllTrim(x[1])== AllTrim(RPTREL->FSK_CODIGO) } )
		                If nPosResumo == 0
					   		AADD(aResumo02,{RPTREL->FSK_CODIGO,RPTREL->FSK_DESCRI,RPTREL->FS8_VLROP,RPTREL->VLRTOTAL})
					   	Else
					   		aResumo02[nPosResumo][3] := aResumo02[nPosResumo][3] + RPTREL->FS8_VLROP
					   		aResumo02[nPosResumo][4] := aResumo02[nPosResumo][4] + RPTREL->VLRTOTAL
					   	EndIf			   			
				   	EndIf	
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Prepara Array para exportar para Excel...                           ³ 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   	If mv_par14 == 1
				   		AADD(aDetExcel,{aLinha[01],;
			   							aLinha[03],;
			   							aLinha[04],;			
								   		aLinha[05],;
			   							aLinha[06],;
			   							aLinha[07],;			
								   		aLinha[08],;
			   							aLinha[09],;
			   							aLinha[10],;
			   							aLinha[11]})			
					EndIf
				   		   
				   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
		                    
		            aTotal[1] := aTotal[1] + RPTREL->FSL_HRCENT
		            aTotal[2] := aTotal[2] + RPTREL->VLRTOTAL  			
				
		    	    RPTREL->(DbSkip())
		    	End   
		
				//If mv_par14 == 2        
			        @ nLin,043 PSAY "----------------------------------"
			    //EndIf    
		        
		        nLin ++
		        
				aLinha[01] := ""
			   	aLinha[02] := ""
			   	aLinha[03] := "TOTAL:"
			   	aLinha[04] := Transform(aTotal[1],cPictQtde)
		   		aLinha[05] := ""
			   	aLinha[06] := Transform(aTotal[2],cPictVTot)
			   	aLinha[07] := ""		   	
			   	aLinha[08] := ""
		   		aLinha[09] := ""                 
			   	aLinha[10] := ""
			   	aLinha[11] := ""              	
		
			   	If mv_par14 == 1
			   		AADD(aDetExcel,{aLinha[01],;
		  							aLinha[03],;
		   							aLinha[04],;			
							   		aLinha[05],;
		   							aLinha[06],;
		   							aLinha[07],;			
							   		aLinha[08],;
		   							aLinha[09],;
		   							aLinha[10],;
		   							aLinha[11]})			
				EndIf
		
			   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
			   	
		        nLin ++                                      
		        
		       
		   	End
		
		End                  
		
		
	Case nOrdem == 4	 
   				  //COD. ASSUNTO   DESCR. ASSUNTO                                                                   COD.RET  DATA              HORAS  VLR.UNITARIO     VALOR TOTAL    TIMEKEEPER  CLIENTE  CONTRATO     			     
		cLinha  := "########### #  ################################################################################   ###    ######## ##############      ########  ##############    ########    ######   ##########" 		          
	    cLinha2 := "########### #  ################################################################                   ###    ######## ##############      ########  ##############    ########    ######   ##########" 		          

		Cabec1	:= STR0015 //COD. ASSUNTO  DESCR. ASSUNTO                     COD   DATA      HORAS     VLR.UNITARIO       VALOR TOTAL     TIMEKEEPER  CLIENTE     CONTRATO     		

		While !RPTREL->(EOF())
		  
			cAssunt := RPTREL->FSL_ASSUNT
			lFirstTk := .T.
		
			While !RPTREL->(EOF());
				 .AND. RPTREL->FSL_ASSUNT == cAssunt
		
				aTotal[1] := 0
				aTotal[2] := 0
				
				cCodeRetif := RPTREL->FSK_CODIGO
		
				While !RPTREL->(EOF());
					 .AND. RPTREL->FSL_ASSUNT == cAssunt .AND. RPTREL->FSK_CODIGO == cCodeRetif
		
					IncRegua()
		  
				   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   			//³ Verifica o cancelamento pelo usuario...                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lAbortPrint .AND. mv_par14 == 2    
		    			@nLin,00 PSAY STR0011 //"*** CANCELADO PELO OPERADOR ***"
		    		  	Exit    
					Endif
		
					//	If nLin == 9
					//		lFirstTk := .T.
					//	EndIf
					             
	    			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Prepara Array para aLinha para descarregar impressão...             ³ 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
					If lFirstTK  
      	
						aLinha[01] := RPTREL->FSL_ASSUNT
				   		aLinha[02] := "-"
					   	aLinha[03] := LEFT(RPTREL->FSB_DESCRI,80)
					   	aLinha[04] := RPTREL->FSK_CODIGO
					   	aLinha[05] := RPTREL->FSL_DIGITA
				   		aLinha[06] := Transform(RPTREL->FSL_HRCENT,cPictQtde)
					   	aLinha[07] := Transform(RPTREL->FS8_VLROP,cPictVUni)		   	
					   	aLinha[08] := Transform(RPTREL->VLRTOTAL,cPictVTot)
					   	aLinha[09] := RPTREL->FSL_TIMEK
				   		aLinha[10] := RPTREL->FSC_CODCLI
					   	aLinha[11] := RPTREL->FSL_CONTRA   					  			   	
					    aLinha2[01] := ""
				   		aLinha2[02] := ""
					   	aLinha2[03] := Substr(RPTREL->FSB_DESCRI,81,64)
					   	aLinha2[04] := ""
					   	aLinha2[05] := ""
				   		aLinha2[06] := ""
					   	aLinha2[07] := ""		   	
					   	aLinha2[08] := ""
					   	aLinha2[09] := ""
				   		aLinha2[10] := ""
					   	aLinha2[11] := ""
					   	 
					   	If mv_par14 == 1
				   	 		AADD(aDetExcel,{aLinha[01],;
			   						  	aLinha[03]+ aLinha2[03],;
			   							aLinha[04],;			
								   		aLinha[05],;
			   							aLinha[06],;
			   							aLinha[07],;			
								   		aLinha[08],;
			   							aLinha[09],;
			   							aLinha[10],;
			   							aLinha[11]})			
						EndIf	
					   	
					   	For nCount :=1 	to  2  
					   		
					   		If nCount == 1

								FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec) 
							Else
							   	If !Empty (aLinha2[3])
					   				FmtLin(aLinha2,cLinha2,,,@nLin,.T.,bCabec)  	
					   			End-If	
                            EndIf
					   	Next nCount			   	
					  							
					   	lFirstTK := .F.
				   	
					Else      
				  	
						aLinha[01] := ""
					   	aLinha[02] := ""
					   	aLinha[03] := ""
					   	aLinha[04] := RPTREL->FSK_CODIGO
				   		aLinha[05] := RPTREL->FSL_DIGITA
					   	aLinha[06] := Transform(RPTREL->FSL_HRCENT,cPictQtde)
					   	aLinha[07] := Transform(RPTREL->FS8_VLROP,cPictVUni)		   	
					   	aLinha[08] := Transform(RPTREL->VLRTOTAL,cPictVTot)
					   	aLinha[09] := RPTREL->FSL_TIMEK
				   		aLinha[10] := RPTREL->FSC_CODCLI
					   	aLinha[11] := RPTREL->FSL_CONTRA	 
					   	                                   
					   	
					   	If mv_par14 == 1
				   	 		AADD(aDetExcel,{aLinha[01],;
			   						  	aLinha[03],;
			   							aLinha[04],;			
								   		aLinha[05],;
			   							aLinha[06],;
			   							aLinha[07],;			
								   		aLinha[08],;
			   							aLinha[09],;
			   							aLinha[10],;
			   							aLinha[11]})			
						EndIf	
					   	
					   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
					EndIf
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Prepara Arrays para impressao dos Resumos...                        ³ 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   	If mv_par13 == 1
				   		nPosResumo := AScan(aResumo01, {|x| AllTrim(x[1])== AllTrim(RPTREL->FSL_ASSUNT) } )
		                If nPosResumo == 0
					   		AADD(aResumo01,{RPTREL->FSL_ASSUNT,RPTREL->FSB_DESCRI,RPTREL->FS8_VLROP,RPTREL->VLRTOTAL})
					   	Else
					   		aResumo01[nPosResumo][3] := aResumo01[nPosResumo][3] + RPTREL->FS8_VLROP
					   		aResumo01[nPosResumo][4] := aResumo01[nPosResumo][4] + RPTREL->VLRTOTAL
					   	EndIf
					   	
				   		nPosResumo := AScan(aResumo02, {|x| AllTrim(x[1])== AllTrim(RPTREL->FSK_CODIGO) } )
		                If nPosResumo == 0
					   		AADD(aResumo02,{RPTREL->FSK_CODIGO,RPTREL->FSK_DESCRI,RPTREL->FS8_VLROP,RPTREL->VLRTOTAL})
					   	Else
					   		aResumo02[nPosResumo][3] := aResumo02[nPosResumo][3] + RPTREL->FS8_VLROP
					   		aResumo02[nPosResumo][4] := aResumo02[nPosResumo][4] + RPTREL->VLRTOTAL
					   	EndIf			   			
				   	EndIf	
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Prepara Array para exportar para Excel...                           ³ 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   		    
		            aTotal[1] := aTotal[1] + RPTREL->FSL_HRCENT
		            aTotal[2] := aTotal[2] + RPTREL->VLRTOTAL  			
				
		    	    RPTREL->(DbSkip())
		    	End   
		
				//If mv_par14 == 2        
			        @ nLin,0124 PSAY "----------------------------------"
			    //EndIf    
		        
		        nLin ++
		        
				aLinha[01] := " "
			   	aLinha[02] := " "
			   	aLinha[03] := " "
			   	aLinha[04] := " "
		   		aLinha[05] := "TOTAL:"
			   	aLinha[06] := Transform(aTotal[1],cPictQtde)
			   	aLinha[07] := " "		   	
			   	aLinha[08] := Transform(aTotal[2],cPictVTot)
		   		aLinha[09] := " "                 
			   	aLinha[10] := " "
			   	aLinha[11] := " "              	
		
			   	If mv_par14 == 1
			   		AADD(aDetExcel,{aLinha[01],;
		  							aLinha[03],;
		   							aLinha[04],;			
							   		aLinha[05],;
		   							aLinha[06],;
		   							aLinha[07],;			
							   		aLinha[08],;
		   							aLinha[09],;
		   							aLinha[10],;
		   							aLinha[11]})			
				EndIf
		
			   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
			   	
		        nLin ++
		       
		   	End
		
		End    
		      
EndCase
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprimir Resumo...                                                  ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par13 == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Titulo :=  "Resumo das Retificacoes"
	RptStatus({|| RunResumo(Cabec1,Cabec2,Titulo,nLin,aResumo01,aResumo02,nOrdem) },Titulo)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RPTREL->(DbCloseArea())
RestArea(aArea)

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1

   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)

Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exportar para Excel.                                                ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par14 == 1

	cTitExcel := STR0031 // "RELATORIO DE RETIFICACOES APLICADAS"
	                 
	Do Case
		Case nOrdem == 1   
		  	DlgToExcel({{"ARRAY",cTitExcel,{"COD.TMK","NOME TIMEKEEPER","COD.RET","DATA","HORAS","VLR.UNITARIO","VALOR TOTAL","CLIENTE","CONTRATO","ASSUNTO"},aDetExcel}})      
		Case nOrdem == 2    
		  	DlgToExcel({{"ARRAY",cTitExcel,{"COD.CLI","NOME CLIENTE","COD.RET","DATA","HORAS","VLR.UNITARIO","VALOR TOTAL","TIMEKEEPER","CONTRATO","ASSUNTO"},aDetExcel}})      		
		Case nOrdem == 3    
		  	DlgToExcel({{"ARRAY",cTitExcel,{"COD.CONTRATO","COD.RET","DATA","HORAS","VLR.UNITARIO","VALOR TOTAL","CLIENTE","ASSUNTO","TIMEKEEPER"},aDetExcel}})
		Case nOrdem == 4    
		  	DlgToExcel({{"ARRAY",cTitExcel,{"COD.ASSUNTO","DESCR. ASSUNTO","COD.RET","DATA","HORAS","VLR.UNITARIO","VALOR TOTAL","TIMEKEEPER","CLIENTE","CONTRATO"},aDetExcel}})      		
	EndCase		
	
	If mv_par13 == 1
		                
        Do Case
   			Case   nOrdem == 1 
   			     cTitExcel := STR0016     
                 DlgToExcel({{"ARRAY",cTitExcel,{STR0032,STR0033,STR0034,STR0035},aResumo01}})//"COD.TMK"##"NOME TIMEKEEPER"##"HORAS"##"VALOR TOTAL"
   			Case   nOrdem == 2  
   			     cTitExcel := STR0028  
                 DlgToExcel({{"ARRAY",cTitExcel,{STR0036,STR0037,STR0034,STR0035},aResumo01}}) //"COD.CLI"##"NOME CLIENTE"##"HORAS"##"VALOR TOTAL"
   			Case   nOrdem == 3  
   				 cTitExcel := STR0029  
                 DlgToExcel({{"ARRAY",cTitExcel,{STR0038,STR0034,STR0035},aResumo01}}) //"CONTRATO"##"HORAS"##"VALOR TOTAL"
   			Case   nOrdem == 4 
   			     cTitExcel := STR0030  
                 DlgToExcel({{"ARRAY",cTitExcel,{STR0039,STR0040,STR0034,STR0035},aResumo01}}) //"COD.ASSUNT"##"DESCR. ASSUNTO"##"HORAS"##"VALOR TOTAL"
        EndCase
		DlgToExcel({{"ARRAY",cTitExcel,{STR0041,STR0042,STR0034,STR0035},aResumo02}}) //"COD.RET"##"DESCRICAO DA RETIFICACAO"##"HORAS"##"VALOR TOTAL"
	EndIf
EndIf    	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RunResumo º Autor ³ José Lucas         º Data ³  23/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Imprimir o Resumo do relatorio de Retificacoes.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVR007                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunResumo(Cabec1,Cabec2,Titulo,nLin,aResumo01,aResumo02)

Local aArea		:= GetArea()

Local cLinha    := ""
Local aLinha	:= Array(4) 
Local aLinha2 	:= Array(4) 
Local aTotal    := Array(2)
Local cPictQtde := "@E 9,999.99"
Local cPictVTot := "@E 999,999,999.99"

Local bCabec	:= { ||	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo), ;
      						nLin := 8 }
Local nValAux	:= 0.00
Local nOrdem    := aReturn[8] 
Local lFirstTK  := .T.
Local nTotalRec := 0
Local nCount    := 0      
Local nCount2	:= 0

nLin		:= 80

Cabec1	:= ""
Cabec2	:= ""
Imprime	:= .T.

aTotal[1] := 0
aTotal[2] := 0


Do Case
	Case   nOrdem == 1 
   	 //	Cabec1 := STR0017
		cLinha    := "                                              #########   ##############################      ##############    ##############"
    
	Case   nOrdem == 2  
	 //	Cabec1 := STR0018 
		cLinha    := "                                              ######   ############################################################         ##############    ##############"
	
	Case   nOrdem == 3   
	//	Cabec1 := STR0019
		cLinha    := "                                              ###########   ########      ############"
		aLinha	:= Array(3)
	Case   nOrdem == 4     
 	//	Cabec1 := STR0020
		cLinha    := "                    ##########   ################################################################################         ########      ############"
        cLinha2   := "                                 ################################################################                                                   "
EndCase								


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(Len(aResumo01)+Len(aResumo02))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento e impressão do 1o. Resumo.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFirstRec := .T.

For nCount := 1 To Len(aResumo01)

	IncRegua()
                   
                  
    Do Case
 		Case   nOrdem == 4
                  	  
		   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o cancelamento pelo usuario...                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lAbortPrint .AND. mv_par14 == 2    
				@nLin,00 PSAY STR0012 //"*** CANCELADO PELO OPERADOR ***"
			  	Exit    
			Endif  
			Cabec1	:= STR0030
		
			If lFirstRec
		       	lFirstRec := .F.
				aLinha[01] := STR0017
				aLinha[02] := STR0018
				aLinha[03] := STR0024   
				aLinha[04] := STR0025
		
			   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
		
				@ nLin,020 PSAY "----------------------------------------------------------------------------------------------------------------------------------"
				nLin ++                                                                     
			EndIf	
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Prepara Array para aLinha para descarregar impressão...             ³ 
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		   
		   	aLinha[01] := aResumo01[nCount][1]
			aLinha[02] := Left(aResumo01[nCount][2],80)
			aLinha[03] := aResumo01[nCount][3]   
			aLinha[04] := aResumo01[nCount][4]
						
			aLinha2[01] := ""
			aLinha2[02] := Substr(aResumo01[nCount][2],81,64)
			aLinha2[03] := ""   
			aLinha2[04] := ""
		   
			For nCount2 :=1 	to  2  			   		
				If nCount2 == 1
						FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec) 
				Else
					If !Empty (aResumo01[2])
						FmtLin(aLinha2,cLinha2,,,@nLin,.T.,bCabec)  	
					End-If	
				EndIf		
			Next nCount2		
		                    
		    aTotal[1] := aTotal[1] + aResumo01[nCount][3]
			aTotal[2] := aTotal[2] + aResumo01[nCount][4]  	  
		
		Case 	nOrdem == 3                            
		 
		   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o cancelamento pelo usuario...                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lAbortPrint .AND. mv_par14 == 2    
				@nLin,00 PSAY STR0012 //"*** CANCELADO PELO OPERADOR ***"
			  	Exit    
			Endif
		          
			Cabec1	:= STR0029
			
			If lFirstRec
		       	lFirstRec := .F.
				aLinha[01] := STR0019   // Contrato
				aLinha[02] := STR0024   // Horas
				aLinha[03] := STR0025   // Valor
		
			   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
		
				@ nLin,046 PSAY "-----------------------------------------"
				nLin ++                                                                     
			EndIf	
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Prepara Array para aLinha para descarregar impressão...             ³ 
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	  
						
			aLinha[01] := aResumo01[nCount][1]
			aLinha[02] := aResumo01[nCount][2]
			aLinha[03] := aResumo01[nCount][3]
		   		   
		   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
		                    
		    aTotal[1] := aTotal[1] + aResumo01[nCount][2]
			aTotal[2] := aTotal[2] + aResumo01[nCount][3]   
			
		OtherWise  
			
		   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o cancelamento pelo usuario...                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lAbortPrint .AND. mv_par14 == 2    
				@nLin,00 PSAY STR0012 //"*** CANCELADO PELO OPERADOR ***"
			  	Exit    
			Endif
			If lFirstRec		     
		 
				If nOrdem == 2		
					Cabec1	:= STR0028
			       	lFirstRec := .F.
					aLinha[01] := STR0020
					aLinha[02] := STR0021
					aLinha[03] := STR0025
					aLinha[04] := STR0024 
					
			   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
		
			 	@ nLin,046 PSAY "--------------------------------------------------------------------------------------------------------------"
				Else	                  
					Cabec1	:= STR0016
				   	lFirstRec := .F.
					aLinha[01] := STR0022
					aLinha[02] := STR0023
					aLinha[03] := STR0024
					aLinha[04] := STR0025  
 
 			   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
		
				@ nLin,046 PSAY "--------------------------------------------------------------------------------"	
	
		        EndIf
		        
				nLin ++                                                                     
			EndIf	
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Prepara Array para aLinha para descarregar impressão...             ³ 
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			aLinha[01] := aResumo01[nCount][1]
			aLinha[02] := aResumo01[nCount][2]
			aLinha[03] := aResumo01[nCount][3]
			aLinha[04] := aResumo01[nCount][4]
		   		   
		   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
		                    
		    aTotal[1] := aTotal[1] + aResumo01[nCount][3]
			aTotal[2] := aTotal[2] + aResumo01[nCount][4]   
			
	EndCase		 
		
Next nCount          
      
If nOrdem == 3 

	AADD(aResumo01,{"TOTAL",aTotal[1],aTotal[2]}) 
	      
	nLin ++
	       
	aLinha[01] := "TOTAL"
	aLinha[02] := aTotal[1]            
	aLinha[03] := aTotal[2]
	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)  
	
Else
	
	AADD(aResumo01,{" ","TOTAL",aTotal[1],aTotal[2]}) 
	      
	nLin ++
	       
	aLinha[01] := " "
	aLinha[02] := "TOTAL"
	aLinha[03] := aTotal[1]            
	aLinha[04] := aTotal[2]
	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)  

EndIf	


//           "                                              COD  DESCRICAO DA RETIFICACAO                        HORAS         VALOR TOTAL"
cLinha    := "                                              ###  ####################################         ########        ############"

nLin	:= 80
Imprime	:= .T.

aTotal[1] := 0
aTotal[2] := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento e impressão do 2o. Resumo.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFirstRec := .T.   
aLinha	:= Array(4)

For nCount := 1 To Len(aResumo02)

	IncRegua()
             
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAbortPrint .AND. mv_par14 == 2    
		@nLin,00 PSAY STR0013 //"*** CANCELADO PELO OPERADOR ***"
	  	Exit    
	Endif         
                   
 //   Do Case
 //		Case   nOrdem == 4
		
			If lFirstRec
		       	lFirstRec := .F.
				aLinha[01] := STR0026
				aLinha[02] := STR0027
				aLinha[03] := STR0024
				aLinha[04] := STR0025
		
			   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
		
				@ nLin,046 PSAY "--------------------------------------------------------------------------------"
				nLin ++                                                                     
			EndIf	
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Prepara Array para aLinha para descarregar impressão...             ³ 
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			aLinha[01] := aResumo02[nCount][1]
			aLinha[02] := aResumo02[nCount][2]
			aLinha[03] := aResumo02[nCount][3]
			aLinha[04] := aResumo02[nCount][4]
		   		   
		   	FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)
		                    
		    aTotal[1] := aTotal[1] + aResumo02[nCount][3]
			aTotal[2] := aTotal[2] + aResumo02[nCount][4] 		 		 			

Next nCount
AADD(aResumo02,{" ","TOTAL",aTotal[1],aTotal[2]}) 

nLin ++
       
aLinha[01] := " "
aLinha[02] := "TOTAL"
aLinha[03] := aTotal[1]            
aLinha[04] := aTotal[2]
FmtLin(aLinha,cLinha,,,@nLin,.T.,bCabec)

RestArea(aArea)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX1    ³Autor ³  Lucas  			  ³Data³ 05/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta perguntas do SX1                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1(cPerg)

Local aArea := GetArea()

PutSx1( cPerg, "01","Cod.Ret.Ini        ?","¨Cod.Ret.Ini        ?","Ret. Code from    ?","mv_ch1","C",TamSx3("FSK_CODIGO")[1],0,0,"G","","FSK","","","mv_par01"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "02","Cod.Ret.Fim        ?","¨Cod.Ret.Final      ?","Ret. Code to      ?","mv_ch2","C",TamSx3("FSK_CODIGO")[1],0,0,"G","","FSK","","","mv_par02"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "03","Do Cliente         ?","¨Del Cliente        ?","Cliente from      ?","mv_ch3","C",TamSx3("A1_COD")[1]    ,0,0,"G","","SA1","","","mv_par03"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "04","Ate Cliente        ?","¨Ate Cliente        ?","Cliente to        ?","mv_ch4","C",TamSx3("A1_COD")[1]    ,0,0,"G","","SA1","","","mv_par04"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "05","Da Loja            ?","¨De la Sucursal     ?","Branch from       ?","mv_ch5","C",TamSx3("A1_LOJA")[1]   ,0,0,"G","","","","","mv_par05"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "06","Ate Loja           ?","¨Ate Sucursal       ?","Branch to         ?","mv_ch6","C",TamSx3("A1_LOJA")[1]   ,0,0,"G","","","","","mv_par06"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "07","Do Contrato        ?","¨Del Contrato       ?","Contract from     ?","mv_ch7","C",TamSx3("FSC_CODIGO")[1],0,0,"G","","FSC","","","mv_par07"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "08","Ate Contrato       ?","¨Ate Contrato       ?","Contract to       ?","mv_ch8","C",TamSx3("FSC_CODIGO")[1],0,0,"G","","FSC","","","mv_par08"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "09","Do Assunto         ?","¨Del Assunto        ?","Matter from       ?","mv_ch9","C",TamSx3("FSB_CODIGO")[1],0,0,"G","","FSB","","","mv_par09"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "10","Ate Assunto        ?","¨Ate Assunto        ?","Matter to         ?","mv_chA","C",TamSx3("FSB_CODIGO")[1],0,0,"G","","FSB","","","mv_par10"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "11","Data Inicial       ?","¨Fecha Inicial      ?","Date from         ?","mv_chB","D",08,0,0,"G","","","","","mv_par11"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "12","Data Final         ?","¨Fecha Final        ?","Date to           ?","mv_chC","D",08,0,0,"G","","","","","mv_par12"," "," "," ",""," "," "," "," "," "," "," "," "," ","","","")
PutSx1( cPerg, "13","Imprime Resumo     ?","¨Imprimi Resume     ?","Print Resume      ?","mv_chD","N",1                      ,0,0,"C","",""   ,"","","mv_par13","Sim","Si","Yes","","Nao","No","No"," "," "," "," "," "," ","","","")
PutSx1( cPerg, "14","Exporta para Excel ?","¨Exporta a Excel    ?","Export to Excel   ?","mv_chE","N",1                      ,0,0,"C","",""   ,"","","mv_par14","Sim","Si","Yes","","Nao","No","No"," "," "," "," "," "," ","","","")

RestArea(aArea)
Return  
 