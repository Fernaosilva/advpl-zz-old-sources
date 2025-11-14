#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLOJ90.CH"

#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"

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
	
			// Atualiza o dicionario de dados (SX3)   
			IncProc(OemToAnsi(STR0147)) //"Analisando Dicionario de Dados..."
			cTexto += AtuSX3() 
			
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
	Conout("Atualizando campos SB1")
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
If !(SX3->(DbSeek(PadR("BI_IMPORT",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SBI",;							//Arquivo
			cOrdem,;									//Ordem
			"BI_IMPORT",;	   						//Campo
			"C",;				   						//Tipo
			 1,;	  									//Tamanho
			 0,;										//Decimal
			"Prod. Import",;						//Titulo SPA	- "Aliq. de Imp."
			"Prod. Import",; 						//Titulo ENG	- "Aliq. de Imp."
			"Import. Prod",;  						//Titulo    	- "Aliq. de Imp."
			"Produto Importado",;				//Descricao		- "Aliq. de Impostos"
			"Producto Importado",;				//Descricao SPA	- "Aliq. de Impostos"
			"Import Product",;					//Descricao ENG	- "Aliq. de Impostos"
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
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Produto Importado") //"Produto Importado"
PutSX1Help("PBI_IMPORT",aHelpPor,aHelpEng,aHelpSpa)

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
