#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLOJ90.CH"

#DEFINE X3_USADO_EMUSO      	"€€€€€€€€€€€€€€ "   //TORNA USADO POR TODOS OS MODULOS
#DEFINE X3_USADO_NAOUSADO   	"€€€€€€€€€€€€€€€"   //TORNA NAO USADO PELOS MODULOS
#DEFINE X3_USADO_USADOKEY       "€€€€€€€€€€€€€€°"   //PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_RES                  "€€"                //PERMITE ALTERAR OBRIGATORIO, BROWSE E FORMATO
#DEFINE X3_RESER                "þÀ"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS
#DEFINE X3_RESER_ALTERA_TAM     "–À"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO
#DEFINE X3_RESER_ALT_TAM_DEC    "Ü+"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESER_NUMERICO       "øÇ"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESERKEY             "ƒ€"                //PERMITE ALTERAR SOMENTE O BROWSE DO USO
#DEFINE X3_RESNAO               "›€"                //PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_OBRIGATORIO          "Á€"                //TORNA OBRIGATORIO
#DEFINE X3_NAOOBRIGAT           "šÀ"                //TORNA NAO OBRIGATORIO

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±            
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdLo108 ³ Autor ³Microsiga S/A		    ³ Data ³04/10/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao da Tabela Sl2,SYD e El0                    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±                                                                 
±±³ Uso      ³ SigaLoja	- Chamado THFDIG                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


// Para maiores detalhes sobre a utlizacao deste fonte leia o boletim tecnico
 
User Function UpdLo112() 	

cArqEmp := "SigaMat.Emp" 
__cInterNet := Nil
                                    
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(OemToAnsi(STR0141), OemToAnsi(STR0003)) 	//"Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atencao"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0142) 	//"Atualizacao de Dicionario"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| ProcDic(@lEnd)},OemToAnsi("Criação de campos para atender lei 12.741/2012 "),OemToAnsi(STR0144),.F.) , Final(OemToAnsi(STR0145))),oMainWnd:End())//"Criação de campos para NFC-e" ,"Aguarde , processando preparacao dos arquivos","Atualizacao Concluida"
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcDic   ³ Autor ³Microsiga S/A          ³ Data ³16/04/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ProcDic(lEnd)

Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc(OemToAnsi(STR0146))								 //"Verificando integridade dos dicionarios...."
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //Somente adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(3) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,'FRT')
			nModulo := 04 //SIGACOM
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0136+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			ProcRegua(8)  
	

			//³Atualiza o dicionário SX2         ³
			IncProc(OemToAnsi("Analisando Dicionario de Dados - SX2 ")) 
			FSAtuSX2( @cTexto )

			// Atualiza o dicionario de dados (SX3)   
			IncProc(OemToAnsi(STR0147)) //"Analisando Dicionario de Dados - SX3 "
			cTexto += AtuSX3() 

			// Atualiza os indices de dados (SX3)   
			IncProc(OemToAnsi("Analisando Dicionario de Dados - SIX ")) 
			FSAtuSIX(@cTexto)
						
			// Atualiza os indices de dados (SX6)   
			IncProc(OemToAnsi("Analisando Dicionario de Dados - SX6 ")) 
			FSAtuSX6(@cTexto)
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi(STR0148)+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... "
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0003,STR0020 + aArqUpd[nx] + STR0021,{STR0022},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : ",". Verifique a integridade do dicionario e da tabela.","Continuar"
					cTexto += STR0020 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
	EndIf
		
EndIf 	

Return(.T.)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX3    ³ Autor ³Microsiga S/A          ³ Data ³06/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AtuSX3()

Local aSX3			:= {}
Local aEstrut		:= {}
Local i				:= 0
Local j				:= 0
Local lSX3			:= .F.
Local cTexto		:= ''
Local cAlias		:= ''   
Local cOrdem		:= '01'
Local aHelpPor 		:= {}
Local aHelpEng 		:= {}
Local aHelpSpa		:= {}

aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA" 	,"X3_TITENG" 	,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  	,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	, "X3_PYME"	}


// Ajustando validacao SB1
SX3->(DbSetOrder(2))
If (SX3->(DbSeek(PadR("B1_POSIPI",Len(SX3->X3_CAMPO)))))
	Reclock("SX3",.F.)
	Replace SX3->X3_VALID With "Vazio() .Or. If(cModulo$'EEC/EDC/EIC/LOJA',ExistCpo('SYD',M->B1_POSIPI),.T.)"
	MsUnlock()

	X31UpdTable("SB1")
	If __GetX31Error()
		Alert(__GetX31Trace())
	Aviso(STR0017, STR0021 + "SB1" + STR0012, {STR0020},2)  	//"Atencao!",	"Ocorreu um erro desconhecido durante a atualizacao da tabela : ",	". Verifique a integridade do dicionario e da tabela.",	"Continuar"
	Conout(STR0017 +' ' + STR0021 + " SB1 " + STR0012)					 	   	//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
	EndIf
			
EndIf

// Ajustando validacao SB5
SX3->(DbSetOrder(2))
If (SX3->(DbSeek(PadR("B5_NBS",Len(SX3->X3_CAMPO)))))
    Reclock("SX3",.F.)
    Replace SX3->X3_VALID With "Iif(!Empty(M->B5_NBS),EXISTCPO('EL0',M->B5_NBS) .AND. If(FindFunction('LjValidNBS'),LjValidNBS(Alltrim(M->B5_COD)),.T.) ,.T.)"    
    MsUnlock()

    X31UpdTable("SB5")
    Conout("Atualizando campos SB5")

    If __GetX31Error()
        Alert(__GetX31Trace())
        Aviso(STR0017, STR0021 + "SB5" + STR0012, {STR0020},2)      //"Atencao!",   "Ocorreu um erro desconhecido durante a atualizacao da tabela : ",  ". Verifique a integridade do dicionario e da tabela.", "Continuar"
        Conout(STR0017 +' ' + STR0021 + " SB5 " + STR0012)                          //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
    EndIf
EndIf



// Obtendo a Proxima Ordem disponivel na tabela  
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL2"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL2"
	cOrdem  := SX3->X3_ORDEM
EndIf  

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("L2_TOTIMP",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SL2",;							//Arquivo
			cOrdem,;									//Ordem
			"L2_TOTIMP",;	   						//Campo
			"N",;				   						//Tipo
			 14,;	  									//Tamanho
			 2,;										//Decimal
			STR0185,;						//Titulo SPA	- "Tot. de Imp."
			STR0185,; 						//Titulo ENG	- "Tot. de Imp."
			STR0185,;  						//Titulo    	- "Tot. de Imp."
			STR0186,;				//Descricao		- "Total de Impostos"
			STR0186,;				//Descricao SPA	- "Total de Impostos"
			STR0186,;						//Descricao ENG	- "Total de Impostos"
			"@E 99,999,999,999.99",;			//Picture
			"",;										//VALID
			X3_USADO_EMUSO,;		   				//USADO
			"",;										//RELACAO - default
			"",;			 							//F3
			1,;										//NIVEL
			Chr(144) + Chr(128)	,;					//RESERV
			"",;					 					//CHECK
			"",;										//TRIGGER
			"",;					  					//PROPRI
			"N",;					 					//BROWSE
			"",;										//VISUAL
			"",;				   						//CONTEXT
			"",;										//OBRIGAT
			"",;										//VLDUSER
			"",;					   					//CBOX
			"",;										//CBOX SPA
			"",;										//CBOX ENG
			"",;										//PICTVAR
			"",;										//WHEN
			"",;					  					//INIBRW
			"",;										//SXG
			"",;				  						//FOLDER
			"S"})				                            			//PYME 
						
EndIf
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0187) //"Total de Impostos Lei 12.741"
PutSX1Help("PL2_TOTIMP",aHelpPor,aHelpEng,aHelpSpa)


/**************************************************************************************************
 Implementacao da nova lei dos impostos, que passara a gravar por Federacao, Uf e Mun. 13/03/2015
**************************************************************************************************/

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("L2_TOTFED",Len(SX3->X3_CAMPO)))))	
	cOrdem := Soma1(cOrdem)
 
	AADD(aSX3,{"SL2",;								  //Arquivo
		cOrdem,;                              		  //Ordem
		"L2_TOTFED",;                               //Campo
		"N",;                                       //Tipo
		14,;                                        //Tamanho
		2,;                                         //Decimal
		STR0197,;                            		  //Titulo SPA	- "Crg.Trb.Fed."
		STR0197,;			                          //Titulo ENG	- "Crg.Trb.Fed."
		STR0197,;                                   //Titulo    	- "Crg.Trb.Fed."
		STR0198,;						                //Descricao		- "Carga Tributária Federal"
		STR0198,;               						  //Descricao SPA	- "Carga Tributária Federal"
		STR0198,;	               					  //Descricao ENG	- "Carga Tributária Federal"
		"@E 99,999,999,999.99",;                    //Picture
		"",;                                        //VALID
		X3_USADO_EMUSO,; 	                 	         //USADO
		"",;                                        //RELACAO - default
		"",;                                        //F3
		1,;                                         //NIVEL
		X3_RESER,;                                  //RESERV
		"",;                                        //CHECK
		"",;                                        //TRIGGER
		"S",;                                       //PROPRI
		"N",;                                       //BROWSE
		"A",;                                       //VISUAL
		"R",;                                       //CONTEXT
		"",;                                        //OBRIGAT
		"",;                                        //VLDUSER
		"",;                                        //CBOX
		"",;                                        //CBOX SPA
		"",;                                        //CBOX ENG
		"",;                                        //PICTVAR
		"",;                                        //WHEN
		"",;                                        //INIBRW
		"",;                                        //SXG
		"",;                                        //FOLDER
		"S"})                                       //PYME 


	//Help de campos
	aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0203) //"Total do percentual da carga Tributária por competência Federal."
	PutSx1Help("PL2_TOTFED",aHelpPor,aHelpEng,aHelpSpa)

EndIf

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("L2_TOTEST",Len(SX3->X3_CAMPO)))))	
	cOrdem := Soma1(cOrdem)

	AADD(aSX3,{"SL2",;								  //Arquivo
		cOrdem,;                                    //Ordem
		"L2_TOTEST",;                               //Campo
		"N",;                                       //Tipo
		14,;                                        //Tamanho
		2,;                                         //Decimal
		STR0199,; 			       	                //Titulo SPA	- "Crg.Trb.Est."
		STR0199,;         		                   //Titulo ENG	- "Crg.Trb.Est."
		STR0199,;                   		         //Titulo    	- "Crg.Trb.Est."
		STR0200,;  						             //Descricao		- "Carga Tributária Estadual"
		STR0200,;               						  //Descricao SPA	- "Carga Tributária Estadual"
		STR0200,;               						  //Descricao ENG	- "Carga Tributária Estadual"
		"@E 99,999,999,999.99",;                    //Picture
		"",;                                        //VALID
		X3_USADO_EMUSO,;                            //USADO
		"",;                                        //RELACAO - default
		"",;                                        //F3
		1 ,;                                        //NIVEL
		X3_RESER,;                                  //RESERV
		"",;                                        //CHECK
		"",;                                        //TRIGGER
		"S",;                                       //PROPRI
		"N",;                                       //BROWSE
		"A",;                                       //VISUAL
		"R",;                                       //CONTEXT
		"",;                                        //OBRIGAT
		"",;                                        //VLDUSER
		"",;                                        //CBOX
		"",;                                        //CBOX SPA
		"",;                                        //CBOX ENG
		"",;                                        //PICTVAR
		"",;                                        //WHEN
		"",;                                        //INIBRW
		"",;                                        //SXG
		"",;                                        //FOLDER
		"S"})                                       //PYME 

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0204) //"Total do percentual da carga Tributária por competência Estadual."
	PutSx1Help("PL2_TOTEST",aHelpPor,aHelpEng,aHelpSpa)

EndIf

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("L2_TOTMUN",Len(SX3->X3_CAMPO)))))	
	cOrdem := Soma1(cOrdem)

	AADD(aSX3,{"SL2",;								  //Arquivo
		cOrdem,;                                    //Ordem
		"L2_TOTMUN",;                               //Campo
		"N",;                                       //Tipo
		14,;                                        //Tamanho
		2,;                                         //Decimal
		STR0201,;                		            //Titulo SPA	- "Crg.Trb.Mun"
		STR0201,;         		                   //Titulo ENG	- "Crg.Trb.Mun"
		STR0201,; 			                          //Titulo    	- "Crg.Trb.Mun"
		STR0202,; 						                //Descricao		- "Carga Tributária Municipal"
		STR0202,;         						     //Descricao SPA	- "Carga Tributária Municipal"
		STR0202,;              						  //Descricao ENG	- "Carga Tributária Municipal"
		"@E 99,999,999,999.99",;                    //Picture
		"",;                                        //VALID
		X3_USADO_EMUSO,;                            //USADO
		"",;                                        //RELACAO - default
		"",;                                        //F3
		1,;                                         //NIVEL
		X3_RESER,;                                  //RESERV
		"",;                                        //CHECK
		"",;                                        //TRIGGER
		"S",;                                       //PROPRI
		"N",;                                       //BROWSE
		"A",;                                       //VISUAL
		"R",;                                       //CONTEXT
		"",;	                                     //OBRIGAT
		"",;                                        //VLDUSER
		"",;                                        //CBOX
		"",;                                        //CBOX SPA
		"",;                                        //CBOX ENG
		"",;                                        //PICTVAR
		"",;                                        //WHEN
		"",;                                        //INIBRW
		"",;                                        //SXG
		"",;                                        //FOLDER
		"S"})                                       //PYME 

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0205)//"Total do percentual da carga","Tributária por competência Municipal.")
	PutSx1Help("PL2_TOTMUN",aHelpPor,aHelpEng,aHelpSpa)

EndIf



// Obtendo a Proxima Ordem disponivel na tabela  
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLR"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLR"
	cOrdem  := SX3->X3_ORDEM
EndIf  

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("LR_TOTIMP",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SLR",;							//Arquivo
			cOrdem,;									//Ordem
			"LR_TOTIMP",;	   						//Campo
			"N",;				   						//Tipo
			 14,;	  									//Tamanho
			 2,;										//Decimal
			STR0185,;						//Titulo SPA	- "Tot. de Imp."
			STR0185,; 						//Titulo ENG	- "Tot. de Imp."
			STR0185,;  						//Titulo    	- "Tot. de Imp."
			STR0186,;				//Descricao		- "Total de Impostos"
			STR0186,;				//Descricao SPA	- "Total de Impostos"
			STR0186,;						//Descricao ENG	- "Total de Impostos"
			"@E 99,999,999,999.99",;			//Picture
			"",;										//VALID
			X3_USADO_EMUSO,;		   				//USADO
			"",;										//RELACAO - default
			"",;			 							//F3
			1,;										//NIVEL
			Chr(144) + Chr(128)	,;					//RESERV
			"",;					 					//CHECK
			"",;										//TRIGGER
			"",;					  					//PROPRI
			"N",;					 					//BROWSE
			"",;										//VISUAL
			"",;				   						//CONTEXT
			"",;										//OBRIGAT
			"",;										//VLDUSER
			"",;					   					//CBOX
			"",;										//CBOX SPA
			"",;										//CBOX ENG
			"",;										//PICTVAR
			"",;										//WHEN
			"",;					  					//INIBRW
			"",;										//SXG
			"",;				  						//FOLDER
			"S"})				                            			//PYME 
						
EndIf
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0187) //"Total de Impostos Lei 12.741"
PutSX1Help("PLR_TOTIMP",aHelpPor,aHelpEng,aHelpSpa)

/**************************************************************************************************
 Implementacao da nova lei dos impostos, que passara a gravar por Federacao, Uf e Mun. 13/03/2015
**************************************************************************************************/

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("LR_TOTFED",Len(SX3->X3_CAMPO)))))	
	cOrdem := Soma1(cOrdem)
 
	AADD(aSX3,{"SLR",;								  //Arquivo
		cOrdem,;                              		  //Ordem
		"LR_TOTFED",;                               //Campo
		"N",;                                       //Tipo
		14,;                                        //Tamanho
		2,;                                         //Decimal
		STR0197,;                           		  //Titulo SPA	- "Crg.Trb.Fed."
		STR0197,;                          		  //Titulo ENG	- "Crg.Trb.Fed."
		STR0197,;                       	   		  //Titulo    	- "Crg.Trb.Fed."
		STR0198,; 						                //Descricao		- "Carga Tributária Federal"
		STR0198,;              						  //Descricao SPA	- "Carga Tributária Federal"
		STR0198,;    						            //Descricao ENG	- "Carga Tributária Federal"
		"@E 99,999,999,999.99",;                    //Picture
		"",;                                        //VALID
		X3_USADO_NAOUSADO,;                         //USADO
		"",;                                        //RELACAO - default
		"",;                                        //F3
		1,;                                         //NIVEL
		X3_RESER,;                                  //RESERV
		"",;                                        //CHECK
		"",;                                        //TRIGGER
		"S",;                                       //PROPRI
		"N",;                                       //BROWSE
		"A",;                                       //VISUAL
		"R",;                                       //CONTEXT
		"",;                                        //OBRIGAT
		"",;                                        //VLDUSER
		"",;                                        //CBOX
		"",;                                        //CBOX SPA
		"",;                                        //CBOX ENG
		"",;                                        //PICTVAR
		"",;                                        //WHEN
		"",;                                        //INIBRW
		"",;                                        //SXG
		"",;                                        //FOLDER
		"S"})                                       //PYME 


	//Help de campos
	aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0203) //"Total do percentual da carga Tributária por competência Federal."
	PutSx1Help("PLR_TOTFED",aHelpPor,aHelpEng,aHelpSpa)

EndIf

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("LR_TOTEST",Len(SX3->X3_CAMPO)))))	
	cOrdem := Soma1(cOrdem)

	AADD(aSX3,{"SLR",;								  //Arquivo
		cOrdem,;                                    //Ordem
		"LR_TOTEST",;                               //Campo
		"N",;                                       //Tipo
		14,;                                        //Tamanho
		2,;                                         //Decimal
		STR0199,;                             		  //Titulo SPA	- "Crg.Trb.Est."
		STR0199,;                             		  //Titulo ENG	- "Crg.Trb.Est."
		STR0199,;                             		  //Titulo    	- "Crg.Trb.Est."
		STR0200,; 					              	  //Descricao		- "Carga Tributária Estadual"
		STR0200,;         				      		  //Descricao SPA	- "Carga Tributária Estadual"
		STR0200,;               						  //Descricao ENG	- "Carga Tributária Estadual"
		"@E 99,999,999,999.99",;                    //Picture
		"",;                                        //VALID
		X3_USADO_NAOUSADO,;                         //USADO
		"",;                                        //RELACAO - default
		"",;                                        //F3
		1 ,;                                        //NIVEL
		X3_RESER,;                                  //RESERV
		"",;                                        //CHECK
		"",;                                        //TRIGGER
		"S",;                                       //PROPRI
		"N",;                                       //BROWSE
		"A",;                                       //VISUAL
		"R",;                                       //CONTEXT
		"",;                                        //OBRIGAT
		"",;                                        //VLDUSER
		"",;                                        //CBOX
		"",;                                        //CBOX SPA
		"",;                                        //CBOX ENG
		"",;                                        //PICTVAR
		"",;                                        //WHEN
		"",;                                        //INIBRW
		"",;                                        //SXG
		"",;                                        //FOLDER
		"S"})                                       //PYME 

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0204) //"Total do percentual da carga Tributária por competência Estadual."
	PutSx1Help("PLR_TOTEST",aHelpPor,aHelpEng,aHelpSpa)

EndIf

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("LR_TOTMUN",Len(SX3->X3_CAMPO)))))	
	cOrdem := Soma1(cOrdem)

	AADD(aSX3,{"SLR",;								  //Arquivo
		cOrdem,;                                    //Ordem
		"LR_TOTMUN",;                               //Campo
		"N",;                                       //Tipo
		14,;                                        //Tamanho
		2,;                                         //Decimal
		STR0201,;                                   //Titulo SPA	- "Crg.Trb.Mun"
		STR0201,;                                   //Titulo ENG	- "Crg.Trb.Mun"
		STR0201,;                             		  //Titulo    	- "Crg.Trb.Mun"
		STR0202,;  	       		     			  //Descricao		- "Carga Tributária Municipal"
		STR0202,;     	         				 	  //Descricao SPA	- "Carga Tributária Municipal"
		STR0202,;         	     				 	  //Descricao ENG	- "Carga Tributária Municipal"
		"@E 99,999,999,999.99",;                    //Picture
		"",;                                        //VALID
		X3_USADO_NAOUSADO,;                         //USADO
		"",;                                        //RELACAO - default
		"",;                                        //F3
		1,;                                         //NIVEL
		X3_RESER,;                                  //RESERV
		"",;                                        //CHECK
		"",;                                        //TRIGGER
		"S",;                                       //PROPRI
		"N",;                                       //BROWSE
		"A",;                                       //VISUAL
		"R",;                                       //CONTEXT
		"",;	                                     //OBRIGAT
		"",;                                        //VLDUSER
		"",;                                        //CBOX
		"",;                                        //CBOX SPA
		"",;                                        //CBOX ENG
		"",;                                        //PICTVAR
		"",;                                        //WHEN
		"",;                                        //INIBRW
		"",;                                        //SXG
		"",;                                        //FOLDER
		"S"})                                       //PYME 

	aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0205)//"Total do percentual da carga Tributária por competência Municipal.")
	PutSx1Help("PLR_TOTMUN",aHelpPor,aHelpEng,aHelpSpa)

EndIf


// Obtendo a Proxima Ordem disponivel na tabela  
SX3->(DbSetOrder(1))
SX3->(DbSeek("SBI"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SBI"
	cOrdem  := SX3->X3_ORDEM
EndIf  

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("BI_POSIPI",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SBI",;							//Arquivo
			cOrdem,;									//Ordem
			"BI_POSIPI",;	   						//Campo
			"C",;				   						//Tipo
			 10,;	  									//Tamanho
			 0,;										//Decimal
			STR0183,;						//Titulo SPA	- "Pos.IPI/NCM"
			STR0183,; 						//Titulo ENG	- "Pos.IPI/NCM"
			STR0183,;  						//Titulo    	- "Pos.IPI/NCM"
			STR0184,;		//Descricao		- "Nomenclatura Ext.Mercosul"
			STR0184,;		//Descricao SPA	- "Nomenclatura Ext.Mercosul"
			STR0184,;		//Descricao ENG	- "Nomenclatura Ext.Mercosul"
			"@R 9999.99.99",;						//Picture
			"",;										//VALID
			X3_USADO_EMUSO,;		   				//USADO
			"",;										//RELACAO - default
			"",;			 							//F3
			1,;										//NIVEL
			Chr(144) + Chr(128),;						//RESERV
			"",;					 					//CHECK
			"",;										//TRIGGER
			"",;					  					//PROPRI
			"N",;					 					//BROWSE
			"",;										//VISUAL
			"",;				   						//CONTEXT
			"",;										//OBRIGAT
			"",;										//VLDUSER
			"",;					   					//CBOX
			"",;										//CBOX SPA
			"",;										//CBOX ENG
			"",;										//PICTVAR
			"",;										//WHEN
			"",;					  					//INIBRW
			"",;										//SXG
			"",;				  						//FOLDER
			"S"})				                            			//PYME 
						
EndIf
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0188) //"Nomenclatura Ext.Mercosul"
PutSX1Help("PBI_POSIPI",aHelpPor,aHelpEng,aHelpSpa)

// Obtendo a Proxima Ordem disponivel na tabela  
SX3->(DbSetOrder(1))
SX3->(DbSeek("SBI"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SBI"
	cOrdem  := SX3->X3_ORDEM
EndIf  

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("BI_IMPNCM",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SBI",;							//Arquivo
			cOrdem,;									//Ordem
			"BI_IMPNCM",;	   						//Campo
			"N",;				   						//Tipo
			 14,;	  									//Tamanho
			 2,;										//Decimal
			STR0179,;								//Titulo SPA	- "Aliq. de Imp."
			STR0179,; 								//Titulo ENG	- "Aliq. de Imp."
			STR0179,;  								//Titulo    	- "Aliq. de Imp."
			STR0180,;								//Descricao		- "Aliq. de Impostos"
			STR0180,;								//Descricao SPA	- "Aliq. de Impostos"
			STR0180,;								//Descricao ENG	- "Aliq. de Impostos"
			"@E 99,999,999,999.99",;			//Picture
			"",;										//VALID
			X3_USADO_EMUSO,;		   				//USADO
			"",;										//RELACAO - default
			"",;			 							//F3
			1,;										//NIVEL
			Chr(144) + Chr(128),;						//RESERV
			"",;					 					//CHECK
			"",;										//TRIGGER
			"",;					  					//PROPRI
			"N",;					 					//BROWSE
			"",;										//VISUAL
			"",;				   						//CONTEXT
			"",;										//OBRIGAT
			"",;										//VLDUSER
			"",;					   					//CBOX
			"",;										//CBOX SPA
			"",;										//CBOX ENG
			"",;										//PICTVAR
			"",;										//WHEN
			"",;					  					//INIBRW
			"",;										//SXG
			"",;				  						//FOLDER
			"S"})				                            			//PYME 
						
EndIf
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0189) //"Aliquota de Imposto - Lei 12.741"
PutSX1Help("PBI_IMPNCM",aHelpPor,aHelpEng,aHelpSpa)

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("BI_EX_NCM",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SBI",;							//Arquivo
			cOrdem,;								//Ordem
			"BI_EX_NCM",;	   						//Campo
			"C",;				   					//Tipo
			 3,;	  								//Tamanho
			 0,;									//Decimal
			STR0206,;								//Titulo SPA	- "Ex-NCM      "
			STR0206,; 								//Titulo ENG	- "Ex-NCM      "
			STR0206,;  							//Titulo    	- "Ex-NCM      "
			STR0207,;								//Descricao		- "Ex-NCM - determina % I.I."
			STR0207,;								//Descricao SPA	- "Ex-NCM - determina % I.I."
			STR0207,;								//Descricao ENG	- "Ex-NCM - determina % I.I."
			"@!",;									//Picture
			"",;									//VALID
			X3_USADO_EMUSO,;		   				//USADO
			"",;									//RELACAO - default
			"",;			 						//F3
			1,;										//NIVEL
			Chr(144) + Chr(128),;				//RESERV
			"",;					 				//CHECK
			"",;									//TRIGGER
			"",;					  				//PROPRI
			"N",;					 				//BROWSE
			"A",;									//VISUAL
			"R",;				   					//CONTEXT
			"",;									//OBRIGAT
			"",;									//VLDUSER
			"",;					   				//CBOX
			"",;									//CBOX SPA
			"",;									//CBOX ENG
			"",;									//PICTVAR
			"",;									//WHEN
			"",;					  				//INIBRW
			"",;									//SXG
			"",;				  					//FOLDER
			"S"})	                        		//PYME 
						
EndIf
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0208) //"Extencao do codigo NCM"
PutSX1Help("PBI_EX_NCM",aHelpPor,aHelpEng,aHelpSpa)

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("BI_IMPORT",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SBI",;							//Arquivo
			cOrdem,;									//Ordem
			"BI_IMPORT",;	   						//Campo
			"C",;				   						//Tipo
			 1,;	  									//Tamanho
			 0,;										//Decimal
			STR0209,;								//Titulo SPA	- "Prod. Import"
			STR0209,; 								//Titulo ENG	- "Prod. Import"
			STR0209,;  							//Titulo    	- "Prod. Import"
			STR0210,;								//Descricao		- "Produto Importado"
			STR0210,;								//Descricao SPA	- "Produto Importado"
			STR0210,;								//Descricao ENG	- "Produto Importado"
			"!",;										//Picture
			"Pertence('SN ')",;					//VALID
			X3_USADO_EMUSO,;		   				//USADO
			"N",;										//RELACAO - default
			"",;			 							//F3
			1,;										//NIVEL
			Chr(144) + Chr(128),;					//RESERV
			"",;					 					//CHECK
			"",;										//TRIGGER
			"",;					  					//PROPRI
			"N",;					 					//BROWSE
			"",;										//VISUAL
			"",;				   						//CONTEXT
			"",;										//OBRIGAT
			"",;										//VLDUSER
			"",;					   					//CBOX
			"",;										//CBOX SPA
			"",;										//CBOX ENG
			"",;										//PICTVAR
			"",;										//WHEN
			"",;					  					//INIBRW
			"",;										//SXG
			"",;				  						//FOLDER
			"S"})				                            			//PYME 
EndIf
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0211) //"Se o produto importado"
PutSX1Help("PBI_IMPORT",aHelpPor,aHelpEng,aHelpSpa)


SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("BI_ORIGEM",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SBI",;								//Arquivo
			cOrdem,;									//Ordem
			"BI_ORIGEM",;	   							//Campo
			"C",;				   						//Tipo
			 1,;	  									//Tamanho
			 0,;										//Decimal
			STR0212,;								//Titulo SPA	- "Origem"
			STR0212,; 								//Titulo ENG	- "Origem"
			STR0212,;  							//Titulo    	- "Origem"
			STR0213,;								//Descricao		- "Origem do Produto"
			STR0213,;								//Descricao SPA	- "Origem do Produto"
			STR0213,;								//Descricao ENG	- "Origem do Produto"
			"@!",;										//Picture
			"",;										//VALID
			X3_USADO_EMUSO,;		   					//USADO
			"",;										//RELACAO - default
			"",;			 							//F3
			1,;											//NIVEL
			Chr(144) + Chr(128),;					//RESERV
			"",;					 					//CHECK
			"",;										//TRIGGER
			"",;					  					//PROPRI
			"N",;					 					//BROWSE
			"",;										//VISUAL
			"",;				   						//CONTEXT
			"",;										//OBRIGAT
			"",;										//VLDUSER
			"",;					   					//CBOX
			"",;										//CBOX SPA
			"",;										//CBOX ENG
			"",;										//PICTVAR
			"",;										//WHEN
			"",;					  					//INIBRW
			"",;										//SXG
			"",;				  						//FOLDER
			"S"})				                            			//PYME 
EndIf
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0214) //"Informar o código de origem da mercadoria conforme a tabela A da situaçao Tributaria. Tabela A "
PutSX1Help("PBI_ORIGEM",aHelpPor,aHelpEng,aHelpSpa)



// Obtendo a Proxima Ordem disponivel na tabela  
SX3->(DbSetOrder(1))
SX3->(DbSeek("SB1"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SB1"
	cOrdem  := SX3->X3_ORDEM
EndIf  

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("B1_IMPNCM",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SB1",;							//Arquivo
			cOrdem,;									//Ordem
			"B1_IMPNCM",;	   						//Campo
			"N",;				   						//Tipo
			 14,;	  									//Tamanho
			 2,;										//Decimal
			STR0179,;								//Titulo SPA	- "Aliq. de Imp."
			STR0179,; 								//Titulo ENG	- "Aliq. de Imp."
			STR0179,;  								//Titulo    	- "Aliq. de Imp."
			STR0180,;								//Descricao		- "Aliq. de Impostos"
			STR0180,;								//Descricao SPA	- "Aliq. de Impostos"
			STR0180,;								//Descricao ENG	- "Aliq. de Impostos"
			"@E 99,999,999,999.99",;			//Picture
			"",;										//VALID
			X3_USADO_EMUSO,;		   				//USADO
			"",;										//RELACAO - default
			"",;			 							//F3
			1,;										//NIVEL
			Chr(144) + Chr(128),;						//RESERV
			"",;					 					//CHECK
			"",;										//TRIGGER
			"",;					  					//PROPRI
			"N",;					 					//BROWSE
			"",;										//VISUAL
			"",;				   						//CONTEXT
			"",;										//OBRIGAT
			"",;										//VLDUSER
			"",;					   					//CBOX
			"",;										//CBOX SPA
			"",;										//CBOX ENG
			"",;										//PICTVAR
			"",;										//WHEN
			"",;					  					//INIBRW
			"",;										//SXG
			"",;				  						//FOLDER
			"S"})				                            			//PYME 
						
EndIf
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0189) //"Aliquota de Imposto - Lei 12.741"
PutSX1Help("PB1_IMPNCM",aHelpPor,aHelpEng,aHelpSpa)

// Obtendo a Proxima Ordem disponivel na tabela  
SX3->(DbSetOrder(1))
SX3->(DbSeek("SBZ"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SBZ"
	cOrdem  := SX3->X3_ORDEM
EndIf  

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("BZ_IMPNCM",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SBZ",;							//Arquivo
			cOrdem,;									//Ordem
			"BZ_IMPNCM",;	   						//Campo
			"N",;				   						//Tipo
			 14,;	  									//Tamanho
			 2,;										//Decimal
			STR0179,;						//Titulo SPA	- "Aliq. de Imp."
			STR0179,; 						//Titulo ENG	- "Aliq. de Imp."
			STR0179,;  						//Titulo    	- "Aliq. de Imp."
			STR0180,;				//Descricao		- "Aliq. de Impostos"
			STR0180,;				//Descricao SPA	- "Aliq. de Impostos"
			STR0180,;				//Descricao ENG	- "Aliq. de Impostos"
			"@E 99,999,999,999.99",;			//Picture
			"",;										//VALID
			X3_USADO_EMUSO,;		   				//USADO
			"",;										//RELACAO - default
			"",;			 							//F3
			1,;										//NIVEL
			Chr(144) + Chr(128),;					//RESERV
			"",;					 					//CHECK
			"",;										//TRIGGER
			"",;					  					//PROPRI
			"N",;					 					//BROWSE
			"A",;										//VISUAL
			"R",;				   						//CONTEXT
			"",;										//OBRIGAT
			"",;										//VLDUSER
			"",;					   					//CBOX
			"",;										//CBOX SPA
			"",;										//CBOX ENG
			"",;										//PICTVAR
			"",;										//WHEN
			"",;					  					//INIBRW
			"",;										//SXG
			"",;				  						//FOLDER
			"S"})				                            			//PYME 
EndIf
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0189) //"Aliquota de Imposto - Lei 12.741"
PutSX1Help("PBZ_IMPNCM",aHelpPor,aHelpEng,aHelpSpa)

//  Tabela de complemento de produto

// Obtendo a Proxima Ordem disponivel na tabela  
SX3->(DbSetOrder(1))
SX3->(DbSeek("SB0"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SB0"
    cOrdem  := SX3->X3_ORDEM
EndIf  

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("B0_IMPNCM",Len(SX3->X3_CAMPO)))))   
    cOrdem  := Soma1(cOrdem)
    aAdd( aSX3,{"SB0",;                         //Arquivo
            cOrdem,;                                    //Ordem
            "B0_IMPNCM",;                           //Campo
            "N",;                                       //Tipo
             14,;                                       //Tamanho
             2,;                                        //Decimal
            STR0179,;                               //Titulo SPA    - "Aliq. de Imp."
            STR0179,;                               //Titulo ENG    - "Aliq. de Imp."
            STR0179,;                               //Titulo        - "Aliq. de Imp."
            STR0180,;                               //Descricao     - "Aliq. de Impostos"
            STR0180,;                             //Descricao SPA - "Aliq. de Impostos"
            STR0180,;                               //Descricao ENG - "Aliq. de Impostos"
            "@E 99,999,999,999.99",;            //Picture
            "",;                                        //VALID
            X3_USADO_EMUSO,;                        //USADO
            "",;                                        //RELACAO - default
            "",;                                        //F3
            1,;                                     //NIVEL
            Chr(144) + Chr(128),;                       //RESERV
            "",;                                        //CHECK
            "",;                                        //TRIGGER
            "",;                                        //PROPRI
            "N",;                                       //BROWSE
            "A",;                                        //VISUAL
            "R",;                                        //CONTEXT
            "",;                                        //OBRIGAT
            "",;                                        //VLDUSER
            "",;                                        //CBOX
            "",;                                        //CBOX SPA
            "",;                                        //CBOX ENG
            "",;                                        //PICTVAR
            "",;                                        //WHEN
            "",;                                        //INIBRW
            "",;                                        //SXG
            "",;                                        //FOLDER
            "S"})                                                       //PYME 
                        
EndIf
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0194) //"Aliquota de Imposto - Lei 12.741. Guardará o valor de aliquota para produtos com codigo NCM e NBS. "
PutSX1Help("PB0_IMPNCM",aHelpPor,aHelpEng,aHelpSpa)


If AliasInDic("SYD")
	
	dbSelectArea("SYD")
	
	// Obtendo a Proxima Ordem disponivel na tabela  
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SYD"+"Z",.T.))
	SX3->(DbSkip(-1))
	
	If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SYD"
		cOrdem  := SX3->X3_ORDEM
	EndIf  
		  
	SX3->(DbSetOrder(2))
	If !(SX3->(DbSeek(PadR("YD_ALIQIMP",Len(SX3->X3_CAMPO)))))	
		cOrdem  := Soma1(cOrdem)
		aAdd( aSX3,{"SYD",;							//Arquivo
				cOrdem,;									//Ordem
				"YD_ALIQIMP",;	   						//Campo
				"N",;				   						//Tipo
				 14,;	  									//Tamanho
				 2,;										//Decimal
				STR0179,;								//Titulo SPA	- "Aliq. de Imp."
				STR0179,; 								//Titulo ENG	- "Aliq. de Imp."
				STR0179,;  								//Titulo    	- "Aliq. de Imp."
				STR0180,;								//Descricao		- "Aliq. de Impostos"
				STR0180,;								//Descricao SPA	- "Aliq. de Impostos"
				STR0180,;								//Descricao ENG	- "Aliq. de Impostos"
				"@E 99,999,999,999.99",;			//Picture
				"",;										//VALID
				X3_USADO_EMUSO,;		   				//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;										//NIVEL
				Chr(144) + Chr(128),;						//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"",;					  					//PROPRI
				"N",;					 					//BROWSE
				"",;										//VISUAL
				"",;				   						//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"",;					   					//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"",;				  						//FOLDER
				"S"})				                            			//PYME 
							
	EndIf
	//Help de campos
	aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0189) //"Aliquota de Imposto - Lei 12.741"
	PutSX1Help("PYD_ALIQIMP",aHelpPor,aHelpEng,aHelpSpa)

	// Obtendo a Proxima Ordem disponivel na tabela  
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SYD"+"Z",.T.))
	SX3->(DbSkip(-1))
	
	If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SYD"
		cOrdem  := SX3->X3_ORDEM
	EndIf  
		  
	SX3->(DbSetOrder(2))
	If !(SX3->(DbSeek(PadR("YD_ALIQIM2",Len(SX3->X3_CAMPO)))))	
		cOrdem  := Soma1(cOrdem)
		aAdd( aSX3,{"SYD",;							//Arquivo
				cOrdem,;									//Ordem
				"YD_ALIQIM2",;	   						//Campo
				"N",;				   						//Tipo
				 14,;	  									//Tamanho
				 2,;										//Decimal
				STR0191,;						//Titulo SPA	- "Aliq. de Imp."
				STR0191,; 						//Titulo ENG	- "Aliq. de Imp."
				STR0191,;  						//Titulo    	- "Aliq. de Imp."
				STR0192,;				//Descricao		- "Aliq. de Impostos"
				STR0192,;			//Descricao SPA	- "Aliq. de Impostos"
				STR0192,;					//Descricao ENG	- "Aliq. de Impostos"
				"@E 99,999,999,999.99",;			//Picture
				"",;										//VALID
				X3_USADO_EMUSO,;		   				//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;										//NIVEL
				Chr(144) + Chr(128),;					//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"",;					  					//PROPRI
				"N",;					 					//BROWSE
				"",;										//VISUAL
				"",;				   						//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"",;					   					//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"",;				  						//FOLDER
				"S"})				                            			//PYME 
						
	EndIf
	//Help de campos
	aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0189) //"Aliquota de Importacao - Lei 12.741"
	PutSX1Help("PYD_ALIQIM2",aHelpPor,aHelpEng,aHelpSpa)

EndIf
	
If AliasInDic("EL0")
	
	dbSelectArea("EL0")
	
	// Obtendo a Proxima Ordem disponivel na tabela  
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("EL0"+"Z",.T.))
	SX3->(DbSkip(-1))
	
	If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "EL0"
		cOrdem  := SX3->X3_ORDEM
	EndIf  
		
	SX3->(DbSetOrder(2))
	If !(SX3->(DbSeek(PadR("EL0_ALIQIM",Len(SX3->X3_CAMPO)))))	
		cOrdem  := Soma1(cOrdem)
		aAdd( aSX3,{"EL0",;							//Arquivo
				cOrdem,;									//Ordem
				"EL0_ALIQIM",;	   						//Campo
				"N",;				   						//Tipo
				 14,;	  									//Tamanho
				 2,;										//Decimal
				STR0179,;								//Titulo SPA	- "Aliq. de Imp."
				STR0179,; 								//Titulo ENG	- "Aliq. de Imp."
				STR0179,;  								//Titulo    	- "Aliq. de Imp."
				STR0180,;								//Descricao		- "Aliq. de Impostos"
				STR0180,;								//Descricao SPA	- "Aliq. de Impostos"
				STR0180,;				//Descricao ENG	- "Aliq. de Impostos"
				"@E 99,999,999,999.99",;			//Picture
				"",;										//VALID
				X3_USADO_EMUSO,;		   				//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;										//NIVEL
				Chr(144) + Chr(128)	,;					//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"",;					  					//PROPRI
				"N",;					 					//BROWSE
				"",;										//VISUAL
				"",;				   						//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"",;					   					//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"",;				  						//FOLDER
				"S"})				                            			//PYME 
							
	EndIf
	//Help de campos
	aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0189) //"Aliquota de Imposto - Lei 12.741"
	PutSX1Help("PEL0_ALIQIM",aHelpPor,aHelpEng,aHelpSpa)
	
	// Obtendo a Proxima Ordem disponivel na tabela  
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("EL0"+"Z",.T.))
	SX3->(DbSkip(-1))
	
	If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "EL0"
		cOrdem  := SX3->X3_ORDEM
	EndIf  
		
	SX3->(DbSetOrder(2))         
	If !(SX3->(DbSeek(PadR("EL0_ALIQI2",Len(SX3->X3_CAMPO)))))	
		cOrdem  := Soma1(cOrdem)
		aAdd( aSX3,{"EL0",;							//Arquivo
				cOrdem,;									//Ordem
				"EL0_ALIQI2",;	   						//Campo
				"N",;				   						//Tipo
				 14,;	  									//Tamanho
				 2,;										//Decimal
				STR0191,;						//Titulo SPA	- "Aliq. Import"
				STR0191,; 						//Titulo ENG	- "Aliq. Import"
				STR0191,;  						//Titulo    	- "Aliq. Import"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
				STR0192,;				//Descricao		- "Aliq. de Importacao" 
				STR0192,;			//Descricao SPA	- "Aliq. de Importacao" 
				STR0192,;					//Descricao ENG	- "Aliq. de Importacao" 
				"@E 99,999,999,999.99",;			//Picture
				"",;										//VALID
				X3_USADO_EMUSO,;		   				//USADO
				"",;										//RELACAO - default
				"",;			 							//F3
				1,;										//NIVEL
				Chr(144) + Chr(128)	,;					//RESERV
				"",;					 					//CHECK
				"",;										//TRIGGER
				"",;					  					//PROPRI
				"N",;					 					//BROWSE
				"",;										//VISUAL
				"",;				   						//CONTEXT
				"",;										//OBRIGAT
				"",;										//VLDUSER
				"",;					   					//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;					  					//INIBRW
				"",;										//SXG
				"",;				  						//FOLDER
				"S"})				                            			//PYME 
	EndIf
	//Help de campos
	aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0193) //"Aliquota de Importacao - Lei 12.741"
	PutSX1Help("PEL0_ALIQI2",aHelpPor,aHelpEng,aHelpSpa)

EndIf

// Lei da transparencia por ente tributario

AADD(aSX3,{"CLK","01","CLK_FILIAL","C",2,0,"Filial","Filial","Filial",;
			"Filial do sistema","Filial do sistema","Filial do sistema","@!","",X3_USADO_NAOUSADO,"","",1,;
			X3_RESER,"","","S","N","A","R","","","","","","","","","033","","S"})
	//Help de campos
	aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Filial do Sistema")
	PutSX1Help("PCLK_FILIAL",aHelpPor,aHelpEng,aHelpSpa)
            
AADD(aSX3,{"CLK","02","CLK_CODNCM","C",9,0,"Cod. NCM","Cod. NCM","Cod. NCM","Código NCM","Código NCM","Código NCM",;
            "@!","",X3_USADO_EMUSO,"","",1,X3_USADO_USADOKEY,"","","S","S","A","R","",;
            "","","","","","","","","","S"})
			aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Informar o código NCM")
			PutSX1Help("PCLK_CODNCM",aHelpPor,aHelpEng,aHelpSpa)
            
AADD(aSX3,{"CLK","03","CLK_CODNBS","C",9,0,"Cod. NBS","Cod. NBS","Cod. NBS","Código NBS","Código NBS","Código NBS",;
            "@!","",X3_USADO_EMUSO,"","",1,X3_USADO_USADOKEY,"","","S","S","A","R","",;
            "","","","","","","","","","S"})
			aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Informar o código NBS")
			PutSX1Help("PCLK_CODNBS",aHelpPor,aHelpEng,aHelpSpa)

            
AADD(aSX3,{"CLK","04","CLK_EX","C",2,0,"Ex. Fiscal","Ex. Fiscal","Ex. Fiscal","Exceção fiscal da NCM ou NBS","Exceção fiscal da NCM ou NBS","Exceção fiscal da NCM ou NBS",;
            "@!","",X3_USADO_EMUSO,"","",1,X3_USADO_USADOKEY,"","","S","S","A","R","","","","","","","","","","","S"})
			aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Informar o código da Exceção fiscal NCM ou NBS")
			PutSX1Help("PCLK_EX",aHelpPor,aHelpEng,aHelpSpa)
     
aAdd(aSX3,{"CLK","05","CLK_DESCR","C",100,0,"Descrição","Descrição","Descrição","Descrição Produto/Serviço","Descrição Produto/Serviço","Descrição Produto/Serviço",;
            "@!","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","A",  "R",X3_OBRIGATORIO,"","","","","","","","","","S"})
			aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Contém a descrição Produto/Serviço.")
			PutSX1Help("PCLK_DESCR",aHelpPor,aHelpEng,aHelpSpa)

AADD(aSX3,{"CLK","06","CLK_ALQNAC","N",5,2,"Aliq.Nac.Fed.","Aliq.Nac.Fed.","Aliq.Nac.Fed.","Aliquota Nacional Federal","Alíquota Nacional Federal","Alíquota Nacional Federal",;
            "@E 99.99","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","A","R","","","","","","","","","","","S"})
			aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Informe a alíquota referente aos tributos Nacionais Federais")
			PutSX1Help("PCLK_ALQNAC",aHelpPor,aHelpEng,aHelpSpa)

AADD(aSX3,{"CLK","07","CLK_ALQIMP","N",5,2,"Aliq.Imp.Fed.","Aliq.Imp.Fed.","Aliq.Imp.Fed.","Aliquota Importado Federal","Aliquota Importado Federal","Aliquota Importado Federal",;
            "@E 99.99","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","A","R","","","","","","","","","","","S"})
			aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Informe a alíquota referente aos tributos Importados Federais")
			PutSX1Help("PCLK_ALQIMP",aHelpPor,aHelpEng,aHelpSpa)
            
AADD(aSX3,{"CLK","08","CLK_ALQEST","N",5,2,"Aliq.Est.","Aliq.Est.","Aliq.Est.","Aliquota Estadual","Aliquota Estadual","Aliquota Estadual",;
            "@E 99.99","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","A","R","","","","","","","","","","","S"})
			aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Informe a alíquota referente aos tributos Estaduais")
			PutSX1Help("PCLK_ALQEST",aHelpPor,aHelpEng,aHelpSpa)
            
AADD(aSX3,{"CLK","09","CLK_ALQMUN","N",5,2,"Alíq. Mun.","Alíq. Mun.","Alíq. Mun.","Alíquota Municipal","Alíquota Municipal","Alíquota Municipal",;
            "@E 99.99","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","A","R","","","","","","","","","","","S"})
			aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Informe a alíquota referente aos tributos Municipais")
			PutSX1Help("PCLK_ALQMUN",aHelpPor,aHelpEng,aHelpSpa)
            
aAdd(aSX3,{"CLK","10","CLK_UF","C",2,0,"UF Orig.","UF Orig.","UF Orig.","UF Origem Tributo","UF Origem Tributo","UF Origem Tributo",;
			"@!",'ExistCpo("SX5","12"+M->CLK_UF) .OR. M->CLK_UF == "**"',X3_USADO_EMUSO,"","12",1,X3_RESER,"","","S","S","A","R",X3_OBRIGATORIO,"","","","","","","","","","S"})
			aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Informe a Unidade Federativa Origem da tributação.")
			PutSX1Help("PCLK_UF",aHelpPor,aHelpEng,aHelpSpa)

aAdd(aSX3,{"CLK","11","CLK_VERSAO","C",6,0,"Versão","Versão","Versão","Versão","Versão","Versão",;
            "@!","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","V","R","","","","","","","","","","","S"})
			aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Identificação da versão disponibilizada")
			PutSX1Help("PCLK_VERSAO",aHelpPor,aHelpEng,aHelpSpa)
            
aAdd(aSX3,{"CLK","12","CLK_FONTE","C",20,0,"Fonte","Fonte","Fonte","Fonte","Fonte","Fonte",;
            "@!","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","A","R","","","","","","","","","","","S"})
			aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Identificação da fonte disponibilizada")
			PutSX1Help("PCLK_FONTE",aHelpPor,aHelpEng,aHelpSpa)
            
AADD(aSX3,{"CLK","13","CLK_DTINIV","D",8,0,"Dt.Início","Dt.Início","Dt.Início","Data Início da vigência","Data Início da vigência","Data Início da vigência",;
			"","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","A","R",X3_OBRIGATORIO,"","","","","","","","","",""})    
			aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Informe a data de início da vigência do percentual do tributo.")
			PutSX1Help("PCLK_DTINIV",aHelpPor,aHelpEng,aHelpSpa)

AADD(aSX3,{"CLK","14","CLK_DTFIMV","D",8,0,"Dt.Final","Dt.Final","Dt.Final","Data Final da vigência","Data Final da vigência","Data Final da vigência",;
			"","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","A","R",X3_OBRIGATORIO,"","","","","","","","","",""})    
			aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Informe a data Final da vigência do percentual do tributo.")
			PutSX1Help("PCLK_DTFIMV",aHelpPor,aHelpEng,aHelpSpa)

// Fim lei da transparencia por ente tributario 


ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !SX3->(DbSeek(PadR(aSX3[i,3],Len(SX3->X3_CAMPO))))
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0149) //"Atualizando Dicionario de Arquivos..."
		Endif
	EndIf
Next i

If lSX3
	cTexto := STR0046 +cAlias+CHR(13)+CHR(10)//"Foram alteradas as estruturas das seguintes tabelas : "
EndIf

Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Microsiga S/A         ³ Data ³06/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso( STR0003, STR0040, { "Ok" }, 2 ) //"Atencao !","Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FormataHelpºAutor  ³Vendas Clientes       º Data ³  22/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para formatar uma string em uma array respeitando       º±±
±±º          ³um tamanho maximo para visualizacao de help de campo           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FormataHelp(cTexto,nLimite)

Local aRet			:= {}
Local ni			:= 0
Local nTam			:= 0
Local nCont			:= 1
Local nPos			:= 0
Local cVogais		:= "AEIOUÁÉÍÓÚÂÊÎÔÛÀÈÌÒÙÃÕÄËÏÖÜ"
Local cConsoa		:= "BCDFGHJKLMNPQRSTVXWYZÇÑ"
Local cPontua		:= "(){}[]:.,;"
Local cNum			:= "0123456789"
Local cEspaco		:= " " + Chr(13) + Chr(10)
Local lPontua 		:= .F.
Local lUltVog		:= .F.
Local lEncVoc		:= .F.
Local lEncCon		:= .F.
Local lTritongo 	:= .F.
Local lEspaco		:= .F.
Local lConEsp		:= .F.
Local lPalDuas		:= .F.
Local lPalTres		:= .F.

Default cTexto 	:= ""
Default nLimite	:= 35

If Empty(cTexto)
	Return aRet
Endif
cTexto	:= AllTrim(cTexto)
nTam 	:= Len(cTexto)
aRet	:= Array(1)
nPos	:= Len(aRet)
If nTam > nLimite
	aRet[nPos] := ""
	For ni := 1 to nTam 
		If ni > 1
			lPontua := Upper(Substr(cTexto,ni,1)) $ (cPontua + cNum)
			lUltVog	:= Upper(Right(aRet[nPos],1)) $ cVogais
			lEncVoc	:= Upper(Substr(cTexto,ni,1)) $ cVogais .AND. lUltVog
			lEncCon	:= Upper(Substr(cTexto,ni,1)) $ cConsoa .AND. Upper(Substr(cTexto,ni + 1,1)) $ cConsoa
			If lEncCon
				If Upper(Substr(cTexto,ni + 2,1)) $ "LR"
					lTritongo := .T.
				Else
					lTritongo := .F.
				Endif
			Else
				lTritongo := .F.
			Endif
			lEspaco	:= Upper(Substr(cTexto,ni,1)) $ cEspaco
			lConEsp	:= Upper(Substr(cTexto,ni,1)) $ cConsoa .AND. Upper(Substr(cTexto,ni + 1,1)) $ cEspaco 
			//Palavra duas letras, que nao deve ser quebrada
			If ni > 2
				lPalDuas := Upper(Substr(cTexto,ni - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,ni,1)) $ (cConsoa + cVogais) .AND. ;
					Upper(Substr(cTexto,ni + 2,1)) $ (cEspaco + cPontua)
			Else
				lPalDuas := .F.
			Endif			
			//Palavra tres letras, que nao deve ser quebrada
			If !lPalDuas .AND. ni > 2
				lPalTres := Upper(Substr(cTexto,ni - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,ni,1)) $ (cConsoa + cVogais) .AND. ;
					Upper(Substr(cTexto,ni + 1,1)) $ (cConsoa + cVogais) .AND. Upper(Substr(cTexto,ni + 2,1)) $ (cEspaco + cPontua)
			Else
				lPalTres := .F.
			Endif
			If nCont > nLimite .AND. ((!lPontua .AND. lUltVog .AND. !lEncVoc .AND. (!lEncCon .OR. lTritongo) .AND. !lConEsp .AND. !lPalDuas .AND. !lPalTres) .OR. (lEspaco))
				nCont := 0
				//Se nao for o ultimo caracter
				If ni < nTam
					//Se o caracter processado for uma consoante ou vogal e nao for um tritongo inserir o separador
					If Upper(Substr(cTexto,ni,1)) $ (cVogais + cConsoa)
						If lTritongo
							aRet[nPos] += Substr(cTexto,ni,1) + "-"
						Else
							aRet[nPos] += "-"
						Endif
					Endif
				Endif
				aAdd(aRet,"")
				nPos := Len(aRet)
			Else
				//Negar o tritongo, pois nao havera necessidade de quebra e a letra precisa ser adicionada
				lTritongo := .F.
			Endif
		Endif
		If !lTritongo
			aRet[nPos] += Substr(cTexto,ni,1)
		Endif
		nCont++
	Next ni
	For ni := 1 to Len(aRet)
		aRet[ni] := LTrim(aRet[ni])
	Next ni	
Else
	aRet[nPos] := cTexto
Endif

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSIX º Autor ³ TOTVS Protheus     º Data ³  30/07/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}   // Estrutura
Local aSIX      := {}   // Estrutura
Local lAlt      := .F.  // Verificacao
Local lDelInd   := .F.  // Verificacao
Local nI        := 0    // Contador
Local nJ        := 0    // Contador

cTexto  += STR0049 + " SIX" + CRLF + CRLF  //"Inicio da Atualizacao"

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

Aadd(aSIX,{"CLK","1","CLK_FILIAL+CLK_CODNBS+CLK_EX+CLK_UF+DTOS(CLK_DTINIV)+DTOS(CLK_DTFIMV)","Código NBS+Exceçao+UF Origem+Data Inicio Vigência+Data Fim Vigência","Código NBS+Exceçao+UF Origem+Data Inicio Vigência+Data Fim Vigência","Código NBS+Exceçao+UF Origem+Data Inicio Vigência+Data Fim Vigência","S","","","S"})
Aadd(aSIX,{"CLK","2","CLK_FILIAL+CLK_CODNCM+CLK_EX+CLK_UF+DTOS(CLK_DTINIV)+DTOS(CLK_DTFIMV)","Código NCM+Exceçao+UF Origem+Data Inicio Vigência+Data Fim Vigência","Código NCM+Exceçao+UF Origem+Data Inicio Vigência+Data Fim Vigência","Código NCM+Exceçao+UF Origem+Data Inicio Vigência+Data Fim Vigência","S","","","S"})

//oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += STR0076 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF  //"Índice criado "
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += STR0077 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF  //"Chave do índice alterado "
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
		Else
			cTexto += STR0078 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF  //"Indice alterado "
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()
	DbCommit()
	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
	EndIf
	//oProcess:IncRegua2( STR0079 )  //"Atualizando índices..."
Next nI
cTexto += CRLF + STR0053 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF  //"Final da Atualizacao"
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX2 º Autor ³ TOTVS Protheus     º Data ³  30/07/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX2   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX2( cTexto )
Local aEstrut   := {} // Vetor com a estrututa de dados
Local aSX2      := {} // Vetor com a Estrutura do SX2
Local cAlias    := "" // Alias 
Local cEmpr     := "" // Empresa
Local cPath     := "" // Caminho do SX2
Local nI        := 0  // Contador
Local nJ        := 0  // Contador

cTexto  += STR0049 + " SX2" + CRLF + CRLF  //"Inicio da Atualizacao"

aEstrut:={"X2_CHAVE" , "X2_NOME" , "X2_NOMESPA" , "X2_NOMEENG" , "X2_MODO" ,;
	      "X2_ROTINA" , "X2_UNICO" , "X2_MODOUN" , "X2_MODOEMP","X2_DISPLAY",;
	      "X2_PATH"   , "X2_ARQUIVO"}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )


AADD( aSX2,{"CLK","Tabela IBPT","Tabela IBPT","Tabela IBPT","C","","CLK_FILIAL+CLK_CODNCM+CLK_EX+CLK_CODNBS+CLK_UF+DTOS(CLK_DTINIV)+DTOS(CLK_DTFIMV)","C","C","",cPath,"CLK"+cEmpr})
AADD( aSX2,{"CLY","Vigencia Classe de Selos","Vigencia Classe de Selos","Vigencia Classe de Selos","C","","CLY_FILIAL+CLY_TIPO+CLY_CLASSE+CLY_COD+CLY_GRUPO","C","C","C",cPath,"CLK"+cEmpr})

//oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	//oProcess:IncRegua2( STR0050 )  //"Atualizando Arquivos (SX2)..."

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += STR0051 + aSX2[nI][1] + CRLF  //"Foi incluída a tabela "
		EndIf

		RecLock( "SX2", .T. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
				Else
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		MsUnLock()

	Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][7]  ) ), " ", "" ) )
			RecLock( "SX2", .F. )
			SX2->X2_UNICO := aSX2[nI][7]
			MsUnlock()

			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
			EndIf

			cTexto += STR0052 + aSX2[nI][1] + CRLF  //"Foi alterada chave unica da tabela "
		EndIf

	EndIf

Next nI

cTexto += CRLF + STR0053 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF  //"Final da Atualizacao"

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX6 º Autor ³ TOTVS Protheus     º Data ³  03/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parâmetros    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX6( cTexto )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lContinua := .T.
Local lReclock  := .T.
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto  += STR0055 + " SX6" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }


AADD(aSx6,{"",;
	"MV_ENTETRB",;
	"L",;
	"Indica se os percentuais da Lei 12.741 serão  ",;
	"Indica se os percentuais da Lei 12.741 serão ",;
	"Indica se os percentuais da Lei 12.741 serão ",;
	"apresentados por ente de tributação (Federal / ",;
	"apresentados por ente de tributação (Federal / ",;
	"apresentados por ente de tributação (Federal / ",;
	"Estadual ou Municipal). T= Sim; F= Não",;
	"Estadual ou Municipal). T= Sim; F= Não",;
	"Estadual ou Municipal). T= Sim; F= Não",;
	".F.",;
	".F.",;
	".F.",;
	"S",;
	"S"})

//
// Atualizando dicionário
//

dbSelectArea( "SX6" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX6 )
	lContinua := .F.
	lReclock  := .F.

	If !SX6->( dbSeek( PadR( aSX6[nI][1], nTamFil ) + PadR( aSX6[nI][2], nTamVar ) ) )
		lContinua := .T.
		lReclock  := .T.
		cTexto += STR0099 + aSX6[nI][1] + aSX6[nI][2] + STR0100 + AllTrim( aSX6[nI][13] ) + "]"+ CRLF //"Foi incluído o parâmetro "###" Conteúdo ["
	EndIf

	If lContinua
		If !( aSX6[nI][1] $ cAlias )
			cAlias += aSX6[nI][1] + "/"
		EndIf

		RecLock( "SX6", lReclock )
		For nJ := 1 To Len( aSX6[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	EndIf

Next nI

cTexto += CRLF + STR0060 + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return NIL
