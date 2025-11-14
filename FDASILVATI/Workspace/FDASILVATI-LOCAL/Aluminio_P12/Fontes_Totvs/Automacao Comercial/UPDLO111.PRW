#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLOJ90.CH"

#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
r±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±            
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdLoJ111 ³ Autor ³Microsiga S/A		    ³ Data ³04/10/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao da Tabela SE5 - Movimentação financeira    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±                                                                 
±±³ Uso      ³ SigaLoja	                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
// Para maiores detalhes sobre a utlizacao deste fonte leia o boletim tecnico

User Function UpdLo111() 	

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
                                    
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 


#IFDEF TOP
    TCInternal( 5, "*OFF" ) // Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

lHistorico 	:= MsgYesNo(OemToAnsi(STR0141), OemToAnsi(STR0003)) 	//"Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atencao"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0142) 	//"Atualizacao de Dicionario"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| ProcDic(@lEnd)},OemToAnsi(STR0173),OemToAnsi(STR0144),.F.) , MsgInfo(OemToAnsi(STR0145)), oMainWnd:End()),oMainWnd:End())//"Criação de campos para NFC-e" ,"Aguarde , processando preparacao dos arquivos","Atualizacao Concluida"
	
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
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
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
			
			cTexto += AtuSX6()
			
			//cria a tabela F0G, que é atabela que possui os CEST
			If FindFunction("FisAtuF0G")
				FisAtuF0G()
			EndIf
			
			//cria a consulta F0G para configuração do CEST (função replicada do UPDFISA)
			AtuSXB()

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
Local nTmX3Campo	:= Len(SX3->X3_CAMPO)
Local lCria			:= .F.
Local aHelpPor 		:= {}
Local aHelpEng 		:= {}
Local aHelpSpa		:= {}


aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA" 	,"X3_TITENG" 	,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  	,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	, "X3_PYME"		,;
			"X3_POSLGT"		}


/*
	T A B E L A  S B 1
*/
// Obtendo a Proxima Ordem disponivel na tabela  
SX3->( DbSetOrder(1) )
SX3->(DbSeek("SB1"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SB1"
	cOrdem  := SX3->X3_ORDEM
EndIf  

aAdd( aSX3,{"SB1",;										//Arquivo
		cOrdem,;				  						//Ordem
		"B1_CEST",;		   								//Campo
		"C",;				   							//Tipo
		 9 ,;	  				 						//Tamanho
		 0 ,;					 						//Decimal
		"CEST",;										//Titulo SPA
		"CEST",; 										//Titulo ENG
		"CEST",;  										//Titulo
		"Cod. Especificador ST",;						//Descricao
		"Cod. Especificador ST",;						//Descricao SPA
		"Cod. Especificador ST",;						//Descricao ENG
		"@R 99.999.99",;								//Picture
		"Vazio() .Or. ExistCpo('F0G')",;				//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"F0G",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"S",;					 						//BROWSE
		"A",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"2"	,;				  							//FOLDER
		"S"	,;												
		'1'	})
			
SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("B1_CEST",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Código Especificador da Substituição Tributária - CEST')
PutSX1Help("PB1_CEST",aHelpPor,aHelpEng,aHelpSpa)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ T A B E L A  S L G ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Obtendo a Proxima Ordem disponivel na tabela  
SX3->( DbSetOrder(1) )
SX3->(DbSeek("SLG"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLG"
	cOrdem  := SX3->X3_ORDEM
EndIf

aAdd( aSX3,{"SLG",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LG_NFCE",;		   		  						//Campo
		"L",;				   							//Tipo
		 1,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0175,;										//Titulo SPA	- "Habilita NFCe"
		STR0175,; 										//Titulo ENG	- "Habilita NFCe"
		STR0175,;  										//Titulo    	- "Habilita NFCe"
		STR0175,;										//Descricao		- "Habilita NFCe"
		STR0175,;										//Descricao SPA	- "Habilita NFCe"
		STR0175,;										//Descricao ENG	- "Habilita NFCe"
		"",;											//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 

SX3->( DbSetOrder(2) )	//X3_CAMPO
If SX3->( DbSeek(PadR("LG_NFCE",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Define se estação esta habilitada para emitir NFC-e.") //Define se estação esta habilitada para emitir NFC-e.
PutSX1Help("PLG_NFCE",aHelpPor,aHelpEng,aHelpSpa)

//
// LG_SERNFIS
//
// Campos Tabela SLG
//
aAdd( aSX3, { ;
	'SLG'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'LG_SERNFIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ser. Nao Fis'															, ; //X3_TITULO
	'Ser. Nao Fis'															, ; //X3_TITSPA
	'Ser. Nao Fis'															, ; //X3_TITENG
	'Serie Doc. Nao Fiscal'													, ; //X3_DESCRIC
	'Serie Doc. Nao Fiscal'													, ; //X3_DESCSPA
	'Serie Doc. Nao Fiscal'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	"S"																		, ; //PYME
	'1'  })

SX3->( DbSetOrder(2) )	//X3_CAMPO
If SX3->( DbSeek(PadR("LG_SERNFIS",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campo
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Série para Documento Não Fiscal. Após cadastrar esse campo, deve-se configurar o controle de numeração(SX5, SXE ou SD9). Esse campo é exclusivo para impressoras não-fiscal, pois para ECF, utilizaremos como Série e Número, a própria Série da Estação e o COO retornado do ECF respectivamente.")
PutSX1Help("PLG_SERNFIS", aHelpPor, aHelpEng, aHelpSpa, .T.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ T A B E L A  S L 1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Obtendo a Proxima Ordem disponivel na tabela  
SX3->( DbSetOrder(1) )
SX3->(DbSeek("SL1"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL1"
	cOrdem  := SX3->X3_ORDEM
EndIf  

aAdd( aSX3,{"SL1",;										//Arquivo
		cOrdem,;				  						//Ordem
		"L1_KEYNFCE",;		   							//Campo
		"C",;				   							//Tipo
		 44,;	  				 						//Tamanho
		 0,;					 						//Decimal
		"Chave NFCe",;									//Titulo SPA	- "Cod Barras"
		"Chave NFCe",; 									//Titulo ENG	- "Cod Barras"
		"Chave NFCe",;  								//Titulo    	- "Cod Barras"
		"Chave NFCe",;									//Descricao		- "Codigo de Barras"
		"Chave NFCe",;									//Descricao SPA	- "Codigo de Barras"
		"Chave NFCe",;									//Descricao ENG	- "Codigo de Barras"
		"",;											//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  })
			
SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("L1_KEYNFCE",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Armazena Chave de Identificação da NFC-e.") //Armazena Chave de Identificação da NFC-e.
PutSX1Help("PL1_KEYNFCE",aHelpPor,aHelpEng,aHelpSpa)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ T A B E L A  S L Q ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Obtendo a Proxima Ordem disponivel na tabela  
SX3->( DbSetOrder(1) )
SX3->(DbSeek("SLQ"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLQ"
	cOrdem  := SX3->X3_ORDEM
EndIf	

aAdd( aSX3,{"SLQ",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LQ_KEYNFCE",;		   							//Campo
		"C",;				   							//Tipo
		 44,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0174,;								   		//Titulo SPA	- "Chave NFCe"
		STR0174,; 								   		//Titulo ENG	- "Chave NFCe"
		STR0174,;  							   			//Titulo    	- "Chave NFCe"
		STR0174,;								  		//Descricao		- "Chave NFCe"
		STR0174,;								  		//Descricao SPA	- "Chave NFCe"
		STR0174,;								  		//Descricao ENG	- "Chave NFCe"
		"",;											//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO			
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  })

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("LQ_KEYNFCE",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Armazena Chave de Identificação da NFC-e.") //Armazena Chave de Identificação da NFC-e.
PutSX1Help("PLQ_KEYNFCE",aHelpPor,aHelpEng,aHelpSpa)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ T A B E L A  S L 2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Obtendo a Proxima Ordem disponivel na tabela  
SX3->( DbSetOrder(1) )
SX3->(DbSeek("SL2"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL2"
	cOrdem  := SX3->X3_ORDEM
EndIf  

aAdd( aSX3,{"SL2",;										//Arquivo
		cOrdem,;				  						//Ordem
		"L2_CODBAR",;		   							//Campo
		"C",;				   							//Tipo
		 15,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0163,;										//Titulo SPA	- "Cod Barras"
		STR0163,;	  									//Titulo ENG	- "Cod Barras"
		STR0163,;		  								//Titulo    	- "Cod Barras"
		STR0164,;										//Descricao		- "Codigo de Barras"
		STR0164,;										//Descricao SPA	- "Codigo de Barras"
		STR0164,;										//Descricao ENG	- "Codigo de Barras"
		"",;											//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("L2_CODBAR", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf			

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Campo para armazenar o código de barras do cadastro do item") //Armazena Chave de Identificação da NFC-e.
PutSX1Help("PL2_CODBAR",aHelpPor,aHelpEng,aHelpSpa)

aAdd( aSX3,{"SL2",;										//Arquivo
		cOrdem,;				  						//Ordem
		"L2_ORIGEM",;		   							//Campo
		"C",;				   							//Tipo
		 1,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0165,;										//Titulo SPA	- "Origem"
		STR0165,;	  									//Titulo ENG	- "Origem"
		STR0165,;	  									//Titulo    	- "Origem"
		STR0166,;										//Descricao		- "Codigo de origem"
		STR0166,;										//Descricao SPA	- "Codigo de origem"
		STR0166,;										//Descricao ENG	- "Codigo de origem"
		"",;											//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("L2_ORIGEM", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Origem do lancamento") //"Origem do lancamento"
PutSX1Help("PL2_ORIGEM",aHelpPor,aHelpEng,aHelpSpa)

aAdd( aSX3,{"SL2",;										//Arquivo
		cOrdem,;				  						//Ordem
		"L2_MODBC",;		   							//Campo
		"C",;				   							//Tipo
		 1,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0167,;										//Titulo SPA	- "Mod.BC"
		STR0167,;	  									//Titulo ENG	- "Mod.BC"
		STR0167,;	  									//Titulo    	- "Mod.BC"
		STR0168,;										//Descricao		- "Modalidade da Base Calc."
		STR0168,;										//Descricao SPA	- "Modalidade da Base Calc."
		STR0168,;										//Descricao ENG	- "Modalidade da Base Calc."
		"",;											//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("L2_MODBC", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Modalidade da base de cálculo do item, para NFC-e") //
PutSX1Help("PL2_MODBC",aHelpPor,aHelpEng,aHelpSpa)

aAdd( aSX3,{"SL2",;										//Arquivo
		cOrdem,;				  						//Ordem
		"L2_CODISS",;		   							//Campo
		"C",;				   							//Tipo
		 9,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0169,;										//Titulo SPA	- "Cod.Serv.ISS"
		STR0169,;										//Titulo ENG	- "Cod.Serv.ISS"
		STR0169,;										//Titulo    	- "Cod.Serv.ISS"
		STR0170,;										//Descricao		- "Codigo de Servico do ISS"
		STR0170,;										//Descricao SPA	- "Codigo de Servico do ISS"
		STR0170,;										//Descricao ENG	- "Codigo de Servico do ISS"	
		"@9",;											//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("L2_CODISS", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Código do serviço do item para utilização na NFC-e.") //Código do serviço do item para utilização na NFC-e.
PutSX1Help("PL2_CODISS",aHelpPor,aHelpEng,aHelpSpa)


aAdd( aSX3,{"SL2",;										//Arquivo
		cOrdem,;				  						//Ordem
		"L2_POSIPI",;		   							//Campo
		"C",;				   							//Tipo
		 10,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0171,;										//Titulo SPA	- "Pos.IPI/NCM"
		STR0171,;										//Titulo ENG	- "Pos.IPI/NCM"
		STR0171,;										//Titulo    	- "Pos.IPI/NCM"
		STR0172,;										//Descricao		- "Nomenclatura Ext.Mercosul"
		STR0172,;										//Descricao SPA	- "Nomenclatura Ext.Mercosul"
		STR0172,;										//Descricao ENG	- "Nomenclatura Ext.Mercosul"
		"@R 9999.99.99",;								//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("L2_POSIPI", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf						

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Nomenclatura Ext.Mercosul") //Nomenclatura Ext.Mercosul
PutSX1Help("PL2_POSIPI",aHelpPor,aHelpEng,aHelpSpa)


aAdd( aSX3,{"SL2",;										//Arquivo
		cOrdem,;				  						//Ordem
		"L2_DESCICM",;		   							//Campo
		"N",;				   							//Tipo
		 14,;	  				 						//Tamanho
		 2,;					 						//Decimal
		STR0215,;										//Titulo SPA	- "Desc.Icms"
		STR0215,;										//Titulo ENG	- "Desc.Icms"
		STR0215,;										//Titulo    	- "Desc.Icms"
		STR0216,;										//Descricao		- "Desconto do ICMS"
		STR0216,;										//Descricao SPA	- "Desconto do ICMS"
		STR0216,;										//Descricao ENG	- "Desconto do ICMS"
		"@E 99,999,999,999.99",;								//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		0,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"A",;											//VISUAL
		"R",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("L2_DESCICM", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0216) //Modalidade da Base Calculo.
PutSX1Help("PL2_DESCICM",aHelpPor,aHelpEng,aHelpSpa)

aAdd( aSX3,{"SL2",;										//Arquivo
		cOrdem,;				  						//Ordem
		"L2_MOTDICM",;		   							//Campo
		"C",;				   							//Tipo
		 1,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0217,;										//Titulo SPA	- "Mot.Desone"
		STR0217,;										//Titulo ENG	- "Mot.Desone"
		STR0217,;										//Titulo    	- "Mot.Desone"
		STR0218,;										//Descricao		- "Mot.Desone. ICMS"
		STR0218,;										//Descricao SPA	- "Mot.Desone. ICMS"
		STR0218,;										//Descricao ENG	- "Mot.Desone. ICMS"
		"@!",;											//Picture
		'Pertence(" 123456789")',;						//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"A",;											//VISUAL
		"R",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("L2_MOTDICM", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0218) //Modalidade da Base Calculo.
PutSX1Help("PL2_MOTDICM",aHelpPor,aHelpEng,aHelpSpa)


//CEST
aAdd( aSX3,{"SL2",;										//Arquivo
		cOrdem,;				  						//Ordem
		"L2_CEST",;		   								//Campo
		"C"	,;				   							//Tipo
		 9	,;	  				 						//Tamanho
		 0	,;					 						//Decimal
		'CEST',;										//Titulo SPA	- "Mot.Desone"
		'CEST',;										//Titulo ENG	- "Mot.Desone"
		'CEST',;										//Titulo    	- "Mot.Desone"
		'Cod. Especificador ST',;						//Descricao		- "Mot.Desone. ICMS"
		'Cod. Especificador ST',;						//Descricao SPA	- "Mot.Desone. ICMS"
		'Cod. Especificador ST',;						//Descricao ENG	- "Mot.Desone. ICMS"
		"@R 99.999.99",;								//Picture
		'',;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"A",;											//VISUAL
		"R",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;		   									//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  })		

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("L2_CEST", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Código Especificador da Substituição Tributária - CEST') //Modalidade da Base Calculo.
PutSX1Help("PL2_CEST",aHelpPor,aHelpEng,aHelpSpa)

aAdd( aSX3, { 'SL2'															, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'L2_PREDIC'															   , ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0222																	, ; //X3_TITULO //"Prot NFCe"
	STR0222																	, ; //X3_TITSPA
	STR0222																	, ; //X3_TITENG
	STR0223																	, ; //X3_DESCRIC //"Protocolo NFC-e"
	STR0223																	, ; //X3_DESCSPA
	STR0223																	, ; //X3_DESCENG
	'@E 99.99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(144) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'1'																		} ) //X3_PYME

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("L2_PREDIC", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf	
	
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('%Redução da Base do ICMS ') //%Redução da Base do ICMS 
PutSX1Help("PL2_PREDIC",aHelpPor,aHelpEng,aHelpSpa)	

/*
	Campos do FECP
*/
aAdd( aSX3,{"SL2",;										//Arquivo
		cOrdem,;				  						//Ordem
		"L2_VALFECP",;		   							//Campo
		"N",;				   							//Tipo
		 14,;	  				 						//Tamanho
		 2,;					 						//Decimal
		"Valor FECP",;									//Titulo SPA
		"Valor FECP",; 									//Titulo ENG
		"Valor FECP",; 									//Titulo
		"Valor do FECP",;								//Descricao
		"Valor do FECP",;								//Descricao SPA
		"Valor do FECP",;								//Descricao ENG
		"@E 99,999,999,999.99",;						//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"A",;											//VISUAL
		"R",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 
					
SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("L2_VALFECP", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Campo com o Valor do FECP.") //Modalidade da Base Calculo.
PutSX1Help("PL2_VALFECP",aHelpPor,aHelpEng,aHelpSpa)

aAdd( aSX3,{"SL2",;										//Arquivo
		cOrdem,;				  						//Ordem
		"L2_ALQFECP",;		   							//Campo
		"N",;				   							//Tipo
		 5,;	  				 						//Tamanho
		 2,;					 						//Decimal
		"Aliq FECP",;									//Titulo SPA
		"Aliq FECP",;	  								//Titulo ENG
		"Aliq FECP",;	  								//Titulo
		"Aliquota FECP",;								//Descricao
		"Aliquota FECP",;								//Descricao SPA
		"Aliquota FECP",;								//Descricao ENG
		"@E 99.99",;									//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 
					
SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("L2_ALQFECP", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Valor da Aliquota FECP.")
PutSX1Help("PL2_ALQFECP",aHelpPor,aHelpEng,aHelpSpa)
		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ T A B E L A  S L R ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Obtendo a Proxima Ordem disponivel na tabela  
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLR"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLR"
	cOrdem  := SX3->X3_ORDEM	//Soma1(SX3->X3_ORDEM)
EndIf  

aAdd( aSX3,{"SLR",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LR_CODBAR",;		   							//Campo
		"C",;				   							//Tipo
		 15,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0163,;										//Titulo SPA	- "Cod Barras"
		STR0163,;	  									//Titulo ENG	- "Cod Barras"
		STR0163,;		  								//Titulo    	- "Cod Barras"
		STR0164,;										//Descricao		- "Codigo de Barras"
		STR0164,;										//Descricao SPA	- "Codigo de Barras"
		STR0164,;										//Descricao ENG	- "Codigo de Barras"
		"",;											//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("LR_CODBAR", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Código de Barras") //Código de Barras
PutSX1Help("PLR_CODBAR",aHelpPor,aHelpEng,aHelpSpa)

aAdd( aSX3,{"SLR",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LR_ORIGEM",;		   							//Campo
		"C",;				   							//Tipo
		 1,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0165,;										//Titulo SPA	- "Origem"
		STR0165,;	  									//Titulo ENG	- "Origem"
		STR0165,;	  									//Titulo    	- "Origem"
		STR0166,;										//Descricao		- "Codigo de origem"
		STR0166,;										//Descricao SPA	- "Codigo de origem"
		STR0166,;										//Descricao ENG	- "Codigo de origem"
		"",;											//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 
						
SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("LR_ORIGEM", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Codigo de origem") //Codigo de origem
PutSX1Help("PLR_ORIGEM",aHelpPor,aHelpEng,aHelpSpa)

aAdd( aSX3,{"SLR",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LR_MODBC",;		   							//Campo
		"C",;				   							//Tipo
		 1,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0167,;										//Titulo SPA	- "Mod.BC"
		STR0167,;	  									//Titulo ENG	- "Mod.BC"
		STR0167,;	  									//Titulo    	- "Mod.BC"
		STR0168,;										//Descricao		- "Modalidade da Base Calc."
		STR0168,;										//Descricao SPA	- "Modalidade da Base Calc."
		STR0168,;										//Descricao ENG	- "Modalidade da Base Calc."
		"",;											//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 
					
SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("LR_MODBC", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Modalidade da Base Calculo.") //Modalidade da Base Calculo.
PutSX1Help("PLR_MODBC",aHelpPor,aHelpEng,aHelpSpa)

aAdd( aSX3,{"SLR",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LR_CODISS",;		   							//Campo
		"C",;				   							//Tipo
		 9,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0169,;										//Titulo SPA	- "Cod.Serv.ISS"
		STR0169,;										//Titulo ENG	- "Cod.Serv.ISS"
		STR0169,;										//Titulo    	- "Cod.Serv.ISS"
		STR0170,;										//Descricao		- "Codigo de Servico do ISS"
		STR0170,;										//Descricao SPA	- "Codigo de Servico do ISS"
		STR0170,;										//Descricao ENG	- "Codigo de Servico do ISS"	
		"@9",;											//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("LR_CODISS", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf						

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Codigo de Servico do ISS") //Modalidade da Base Calculo.
PutSX1Help("PLR_CODISS",aHelpPor,aHelpEng,aHelpSpa)

aAdd( aSX3,{"SLR",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LR_POSIPI",;		   							//Campo
		"C",;				   							//Tipo
		 11,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0171,;										//Titulo SPA	- "Pos.IPI/NCM"
		STR0171,;										//Titulo ENG	- "Pos.IPI/NCM"
		STR0171,;										//Titulo    	- "Pos.IPI/NCM"
		STR0172,;										//Descricao		- "Nomenclatura Ext.Mercosul"
		STR0172,;										//Descricao SPA	- "Nomenclatura Ext.Mercosul"
		STR0172,;										//Descricao ENG	- "Nomenclatura Ext.Mercosul"
		"@R 9999.99.99",;								//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("LR_POSIPI", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Nomenclatura Ext.Mercosul") //Modalidade da Base Calculo.
PutSX1Help("PLR_POSIPI",aHelpPor,aHelpEng,aHelpSpa)


aAdd( aSX3,{"SLR",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LR_DESCICM",;		   							//Campo
		"N",;				   							//Tipo
		 14,;	  				 						//Tamanho
		 2,;					 						//Decimal
		STR0215,;										//Titulo SPA	- "Desc.Icms"
		STR0215,;										//Titulo ENG	- "Desc.Icms"
		STR0215,;										//Titulo    	- "Desc.Icms"
		STR0216,;										//Descricao		- "Desconto do ICMS"
		STR0216,;										//Descricao SPA	- "Desconto do ICMS"
		STR0216,;										//Descricao ENG	- "Desconto do ICMS"
		"@E 99,999,999,999.99",;								//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		0,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"A",;											//VISUAL
		"R",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("LR_DESCICM", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0216) //Modalidade da Base Calculo.
PutSX1Help("PLR_DESCICM",aHelpPor,aHelpEng,aHelpSpa)

aAdd( aSX3,{"SLR",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LR_MOTDICM",;		   							//Campo
		"C",;				   							//Tipo
		 1,;	  				 						//Tamanho
		 0,;					 						//Decimal
		STR0217,;										//Titulo SPA	- "Mot.Desone"
		STR0217,;										//Titulo ENG	- "Mot.Desone"
		STR0217,;										//Titulo    	- "Mot.Desone"
		STR0218,;										//Descricao		- "Mot.Desone. ICMS"
		STR0218,;										//Descricao SPA	- "Mot.Desone. ICMS"
		STR0218,;										//Descricao ENG	- "Mot.Desone. ICMS"
		"@!",;											//Picture
		'Pertence(" 123456789")',;						//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"A",;											//VISUAL
		"R",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("LR_MOTDICM", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0218) //Modalidade da Base Calculo.
PutSX1Help("PLR_MOTDICM",aHelpPor,aHelpEng,aHelpSpa)

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0216) //Modalidade da Base Calculo.
PutSX1Help("PLR_DESCICM",aHelpPor,aHelpEng,aHelpSpa)

//CEST
aAdd( aSX3,{"SLR",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LR_CEST",;		   								//Campo
		"C"	,;				   							//Tipo
		 9	,;	  				 						//Tamanho
		 0	,;					 						//Decimal
		'CEST',;										//Titulo SPA	- "Mot.Desone"
		'CEST',;										//Titulo ENG	- "Mot.Desone"
		'CEST',;										//Titulo    	- "Mot.Desone"
		'Cod. Especificador ST',;						//Descricao		- "Mot.Desone. ICMS"
		'Cod. Especificador ST',;						//Descricao SPA	- "Mot.Desone. ICMS"
		'Cod. Especificador ST',;						//Descricao ENG	- "Mot.Desone. ICMS"
		"@R 99.999.99",;								//Picture
		'',;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"A",;											//VISUAL
		"R",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;		   									//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  })

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("LR_CEST", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Código Especificador da Substituição Tributária - CEST') //Modalidade da Base Calculo.
PutSX1Help("PLR_CEST",aHelpPor,aHelpEng,aHelpSpa)

aAdd( aSX3, { 'SLR'															, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'LR_PREDIC'															   , ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0222																	, ; //X3_TITULO //"Prot NFCe"
	STR0222																	, ; //X3_TITSPA
	STR0222																	, ; //X3_TITENG
	STR0223																	, ; //X3_DESCRIC //"Protocolo NFC-e"
	STR0223																	, ; //X3_DESCSPA
	STR0223																	, ; //X3_DESCENG
	'@E 99.99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(144) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'1'																		} ) //X3_PYME

SX3->( DbSetOrder(2) )
If SX3->( DbSeek(PadR("LR_PREDIC", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf	
	
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('%Redução da Base do ICMS ') //%Redução da Base do ICMS 
PutSX1Help("PLR_PREDIC",aHelpPor,aHelpEng,aHelpSpa)	

/**/

aAdd( aSX3,{"SLR",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LR_VALFECP",;		   							//Campo
		"N",;				   							//Tipo
		 14,;	  				 						//Tamanho
		 2,;					 						//Decimal
		"Valor FECP",;									//Titulo SPA
		"Valor FECP",; 									//Titulo ENG
		"Valor FECP",; 									//Titulo
		"Valor do FECP",;								//Descricao
		"Valor do FECP",;								//Descricao SPA
		"Valor do FECP",;								//Descricao ENG
		"@E 99,999,999,999.99",;						//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"N",;					 						//BROWSE
		"A",;											//VISUAL
		"R",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 
					
SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("LR_VALFECP", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Campo com o Valor do FECP.") //Modalidade da Base Calculo.
PutSX1Help("PLR_VALFECP",aHelpPor,aHelpEng,aHelpSpa)


aAdd( aSX3,{"SLR",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LR_ALQFECP",;		   							//Campo
		"N",;				   							//Tipo
		 5,;	  				 						//Tamanho
		 2,;					 						//Decimal
		"Aliq FECP",;									//Titulo SPA
		"Aliq FECP",;	  								//Titulo ENG
		"Aliq FECP",;	  								//Titulo
		"Aliquota FECP",;								//Descricao
		"Aliquota FECP",;								//Descricao SPA
		"Aliquota FECP",;								//Descricao ENG
		"@E 99.99",;									//Picture
		"",;											//VALID
		X3_USADO_EMUSO,;				   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		Chr(144) + Chr(128)	,;							//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"S",;					  						//PROPRI
		"",;					 						//BROWSE
		"",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S",;											//PYME
		'1'  }) 
					
SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("LR_ALQFECP", nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp("Valor da Aliquota FECP.")
PutSX1Help("PLR_ALQFECP",aHelpPor,aHelpEng,aHelpSpa)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ T A B E L A  S B I ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Obtendo a Proxima Ordem disponivel na tabela 
SX3->(DbSetOrder(1))
SX3->(DbSeek("SBI"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SBI"
	cOrdem  := SX3->X3_ORDEM
EndIf  

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("BI_ORIGEM",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SBI",;												//Arquivo
				cOrdem,;												//Ordem
				"BI_ORIGEM",;	   					  					//Campo
				"C",;				   					  				//Tipo
				 1,;	  								 				//Tamanho
				 0,;									  				//Decimal
				STR0195,;					 							//Titulo SPA	- "Origem"
				STR0195,; 				   								//Titulo ENG	- "Origem"
				STR0195,;	  					  						//Titulo    	- "Origem"
				STR0196,;				   								//Descricao		- "Origem do produto"
				STR0196,;	   											//Descricao SPA	- "Origem do produto"
				STR0196,;				   								//Descricao ENG	- "Origem do produto"
				"@!",;					  								//Picture
				"Vazio() .or. ExistCpo('SX5','S0'+M->BI_ORIGEM)",;		//VALID
				X3_USADO_EMUSO,;		   			   					//USADO
				"",;									  				//RELACAO
				"S0",;			 						  				//F3
				1,;									 					//NIVEL
				Chr(144) + Chr(128),;					 				//RESERV
				"",;					 								//CHECK
				"",;									 				//TRIGGER
				"S",;					  				 				//PROPRI
				"N",;					 				 				//BROWSE
				"",;									 				//VISUAL
				"",;				   					   				//CONTEXT
				"",;													//OBRIGAT
				"",;													//VLDUSER
				"",;					   								//CBOX
				"",;													//CBOX SPA
				"",;													//CBOX ENG
				"",;													//PICTVAR
				"",;													//WHEN
				"",;					  								//INIBRW
				"",;													//SXG
				"",;				  									//FOLDER
				"S",;													//PYME
				'1'  }) 
EndIf

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("BI_ORIGEM",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0196) //"Origem do produto"
PutSX1Help("PBI_ORIGEM",aHelpPor,aHelpEng,aHelpSpa)

SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("BI_CEST",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SBI",;													//Arquivo
				cOrdem,;												//Ordem
				"BI_CEST",;	   					  						//Campo
				"C",;				   					  				//Tipo
				 9,;	  								 				//Tamanho
				 0,;									  				//Decimal
				'CEST',;					 							//Titulo SPA	- "Origem"
				'CEST',; 				   								//Titulo ENG	- "Origem"
				'CEST',;	  					  						//Titulo    	- "Origem"
				'Cod. Especificador ST',; 								//Descricao		- "Origem do produto"
				'Cod. Especificador ST',;	   							//Descricao SPA	- "Origem do produto"
				'Cod. Especificador ST',;								//Descricao ENG	- "Origem do produto"
				"@R 99.999.99",;										//Picture
				""	,;													//VALID
				X3_USADO_EMUSO,;		   			   					//USADO
				"",;									  				//RELACAO
				"",;			 						  				//F3
				1,;									 					//NIVEL
				Chr(144) + Chr(128),;					 				//RESERV
				"",;					 								//CHECK
				"",;									 				//TRIGGER
				"S",;					  				 				//PROPRI
				"N",;					 				 				//BROWSE
				"",;									 				//VISUAL
				"",;				   					   				//CONTEXT
				"",;													//OBRIGAT
				"",;													//VLDUSER
				"",;					   								//CBOX
				"",;													//CBOX SPA
				"",;													//CBOX ENG
				"",;													//PICTVAR
				"",;													//WHEN
				"",;					  								//INIBRW
				"",;													//SXG
				"",;				  									//FOLDER
				"S",;													//PYME
				'1'  })
EndIf

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("BI_CEST",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Código Especificador da Substituição Tributária - CEST') //"Origem do produto"
PutSX1Help("PBI_CEST",aHelpPor,aHelpEng,aHelpSpa)

// novo campo
SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("LR_BASEISS",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SLR",;													//Arquivo
				cOrdem,;												//Ordem
				"LR_BASEISS",;	   				  						//Campo
				"N",;				   					  				//Tipo
				 14,;	  								 				//Tamanho
				 2,;									  				//Decimal
				'Base ISS',;				 							//Titulo SPA	- "Origem"
				'Base ISS',; 			   								//Titulo ENG	- "Origem"
				'Base ISS',;	  				  						//Titulo    	- "Origem"
				'Base de calculo do ISS',; 								//Descricao		- "Origem do produto"
				'Base de calculo do ISS',;	   							//Descricao SPA	- "Origem do produto"
				'Base de calculo do ISS',;								//Descricao ENG	- "Origem do produto"
				"@E 999,999,999.99",;									//Picture
				""	,;													//VALID
				X3_USADO_EMUSO,;		   			   					//USADO
				"",;									  				//RELACAO
				"",;			 						  				//F3
				1,;									 					//NIVEL
				Chr(144) + Chr(128),;					 				//RESERV
				"",;					 								//CHECK
				"",;									 				//TRIGGER
				"S",;					  				 				//PROPRI
				"N",;					 				 				//BROWSE
				"V",;									 				//VISUAL
				"R",;				   					   				//CONTEXT
				"",;													//OBRIGAT
				"",;													//VLDUSER
				"",;					   								//CBOX
				"",;													//CBOX SPA
				"",;													//CBOX ENG
				"",;													//PICTVAR
				"",;													//WHEN
				"",;					  								//INIBRW
				"",;													//SXG
				"",;				  									//FOLDER
				"S",;													//PYME
				'1'  })
EndIf

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("LR_BASEISS",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Base de cálculo do ISS.') //"Origem do produto"
PutSX1Help("PLR_BASEISS",aHelpPor,aHelpEng,aHelpSpa)

// novo campo
SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("L2_BASEISS",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SL2",;													//Arquivo
				cOrdem,;												//Ordem
				"L2_BASEISS",; 					  						//Campo
				"N",;				   					  				//Tipo
				 14,;	  								 				//Tamanho
				 2,;									  				//Decimal
				'Base ISS',;				 							//Titulo SPA	- "Origem"
				'Base ISS',; 				   							//Titulo ENG	- "Origem"
				'Base ISS',;	  										//Titulo    	- "Origem"
				'Base de calculo do ISS',; 								//Descricao		- "Origem do produto"
				'Base de calculo do ISS',;	   							//Descricao SPA	- "Origem do produto"
				'Base de calculo do ISS',;								//Descricao ENG	- "Origem do produto"
				"@E 999,999,999.99",;									//Picture
				""	,;													//VALID
				X3_USADO_EMUSO,;		   			   					//USADO
				"",;									  				//RELACAO
				"",;			 						  				//F3
				1,;									 					//NIVEL
				Chr(144) + Chr(128),;					 				//RESERV
				"",;					 								//CHECK
				"",;									 				//TRIGGER
				"S",;					  				 				//PROPRI
				"N",;					 				 				//BROWSE
				"V",;									 				//VISUAL
				"R",;				   					   				//CONTEXT
				"",;													//OBRIGAT
				"",;													//VLDUSER
				"",;					   								//CBOX
				"",;													//CBOX SPA
				"",;													//CBOX ENG
				"",;													//PICTVAR
				"",;													//WHEN
				"",;					  								//INIBRW
				"",;													//SXG
				"",;				  									//FOLDER
				"S",;													//PYME
				'1'  })
EndIf

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("L2_BASEISS",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Base de cálculo do ISS.') //"Origem do produto"
PutSX1Help("PL2_BASEISS",aHelpPor,aHelpEng,aHelpSpa)


// - ALIQISS
SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("LR_ALIQISS",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SLR",;													//Arquivo
				cOrdem,;												//Ordem
				"LR_ALIQISS",; 					  						//Campo
				"N",;				   					  				//Tipo
				 5,;	  								 				//Tamanho
				 2,;									  				//Decimal
				'Aliq. ISS',;				 							//Titulo SPA	- "Origem"
				'Aliq. ISS',; 				   							//Titulo ENG	- "Origem"
				'Aliq. ISS',;	  										//Titulo    	- "Origem"
				'Aliquota de ISS',; 									//Descricao		- "Origem do produto"
				'Aliquota de ISS',;	   									//Descricao SPA	- "Origem do produto"
				'Aliquota de ISS',;										//Descricao ENG	- "Origem do produto"
				"@E 99.99",;											//Picture
				""	,;													//VALID
				X3_USADO_EMUSO,;		   			   					//USADO
				"",;									  				//RELACAO
				"",;			 						  				//F3
				1,;									 					//NIVEL
				Chr(144) + Chr(128),;					 				//RESERV
				"",;					 								//CHECK
				"",;									 				//TRIGGER
				"S",;					  				 				//PROPRI
				"N",;					 				 				//BROWSE
				"V",;									 				//VISUAL
				"R",;				   					   				//CONTEXT
				"",;													//OBRIGAT
				"",;													//VLDUSER
				"",;					   								//CBOX
				"",;													//CBOX SPA
				"",;													//CBOX ENG
				"",;													//PICTVAR
				"",;													//WHEN
				"",;					  								//INIBRW
				"",;													//SXG
				"",;				  									//FOLDER
				"S",;													//PYME
				'1'  })
EndIf

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("LR_ALIQISS",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Alíquota de ISS.') //"Origem do produto"
PutSX1Help("PLR_ALIQISS",aHelpPor,aHelpEng,aHelpSpa)

// - ALIQISS
SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("L2_ALIQISS",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SL2",;													//Arquivo
				cOrdem,;												//Ordem
				"L2_ALIQISS",; 					  						//Campo
				"N",;				   					  				//Tipo
				 5,;	  								 				//Tamanho
				 2,;									  				//Decimal
				'Aliq. ISS',;				 							//Titulo SPA	- "Origem"
				'Aliq. ISS',; 				   							//Titulo ENG	- "Origem"
				'Aliq. ISS',;	  										//Titulo    	- "Origem"
				'Aliquota de ISS',; 									//Descricao		- "Origem do produto"
				'Aliquota de ISS',;	   									//Descricao SPA	- "Origem do produto"
				'Aliquota de ISS',;										//Descricao ENG	- "Origem do produto"
				"@E 99.99",;											//Picture
				""	,;													//VALID
				X3_USADO_EMUSO,;		   			   					//USADO
				"",;									  				//RELACAO
				"",;			 						  				//F3
				1,;									 					//NIVEL
				Chr(144) + Chr(128),;					 				//RESERV
				"",;					 								//CHECK
				"",;									 				//TRIGGER
				"S",;					  				 				//PROPRI
				"N",;					 				 				//BROWSE
				"V",;									 				//VISUAL
				"R",;				   					   				//CONTEXT
				"",;													//OBRIGAT
				"",;													//VLDUSER
				"",;					   								//CBOX
				"",;													//CBOX SPA
				"",;													//CBOX ENG
				"",;													//PICTVAR
				"",;													//WHEN
				"",;					  								//INIBRW
				"",;													//SXG
				"",;				  									//FOLDER
				"S",;													//PYME
				'1'  })
EndIf

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("L2_ALIQISS",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Alíquota de ISS.')
PutSX1Help("PL2_ALIQISS",aHelpPor,aHelpEng,aHelpSpa)

// - VALISS
SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("LR_VALISS",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SLR",;													//Arquivo
				cOrdem,;												//Ordem
				"LR_VALISS",; 					  						//Campo
				"N",;				   					  				//Tipo
				 14,;	  								 				//Tamanho
				 2,;									  				//Decimal
				'Valor do ISS',;			 							//Titulo SPA	- "Origem"
				'Valor do ISS',;			   							//Titulo ENG	- "Origem"
				'Valor do ISS',;  										//Titulo    	- "Origem"
				'Valor do ISS',;	 									//Descricao		- "Origem do produto"
				'Valor do ISS',;	   									//Descricao SPA	- "Origem do produto"
				'Valor do ISS',;										//Descricao ENG	- "Origem do produto"
				"@E 999,999,999.99",;									//Picture
				""	,;													//VALID
				X3_USADO_EMUSO,;		   			   					//USADO
				"",;									  				//RELACAO
				"",;			 						  				//F3
				1,;									 					//NIVEL
				Chr(144) + Chr(128),;					 				//RESERV
				"",;					 								//CHECK
				"",;									 				//TRIGGER
				"S",;					  				 				//PROPRI
				"N",;					 				 				//BROWSE
				"V",;									 				//VISUAL
				"R",;				   					   				//CONTEXT
				"",;													//OBRIGAT
				"",;													//VLDUSER
				"",;					   								//CBOX
				"",;													//CBOX SPA
				"",;													//CBOX ENG
				"",;													//PICTVAR
				"",;													//WHEN
				"",;					  								//INIBRW
				"",;													//SXG
				"",;				  									//FOLDER
				"S",;													//PYME
				'1'  })
EndIf

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("LR_VALISS",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Valor total de ISS.')
PutSX1Help("PLR_VALISS",aHelpPor,aHelpEng,aHelpSpa)

// - VALISS
SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("L2_VALISS",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SL2",;													//Arquivo
				cOrdem,;												//Ordem
				"L2_VALISS",; 					  						//Campo
				"N",;				   					  				//Tipo
				 14,;	  								 				//Tamanho
				 2,;									  				//Decimal
				'Valor do ISS',;			 							//Titulo SPA	- "Origem"
				'Valor do ISS',;			   							//Titulo ENG	- "Origem"
				'Valor do ISS',;  										//Titulo    	- "Origem"
				'Valor do ISS',;	 									//Descricao		- "Origem do produto"
				'Valor do ISS',;	   									//Descricao SPA	- "Origem do produto"
				'Valor do ISS',;										//Descricao ENG	- "Origem do produto"
				"@E 999,999,999.99",;									//Picture
				""	,;													//VALID
				X3_USADO_EMUSO,;		   			   					//USADO
				"",;									  				//RELACAO
				"",;			 						  				//F3
				1,;									 					//NIVEL
				Chr(144) + Chr(128),;					 				//RESERV
				"",;					 								//CHECK
				"",;									 				//TRIGGER
				"S",;					  				 				//PROPRI
				"N",;					 				 				//BROWSE
				"V",;									 				//VISUAL
				"R",;				   					   				//CONTEXT
				"",;													//OBRIGAT
				"",;													//VLDUSER
				"",;					   								//CBOX
				"",;													//CBOX SPA
				"",;													//CBOX ENG
				"",;													//PICTVAR
				"",;													//WHEN
				"",;					  								//INIBRW
				"",;													//SXG
				"",;				  									//FOLDER
				"S",;													//PYME
				'1'  })
EndIf

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("L2_VALISS",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Valor Total de ISS.')
PutSX1Help("PL2_VALISS",aHelpPor,aHelpEng,aHelpSpa)

// - RETSFZ
SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("LQ_RETSFZ",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SLQ",;													//Arquivo
				cOrdem,;												//Ordem
				"LQ_RETSFZ",; 					  						//Campo
				"C",;				   					  				//Tipo
				 128,;	  								 				//Tamanho
				 0,;									  				//Decimal
				'Ret. SEFAZ',;			 								//Titulo SPA	- "Origem"
				'Ret. SEFAZ',;			   								//Titulo ENG	- "Origem"
				'Ret. SEFAZ',;  										//Titulo    	- "Origem"
				'Retorno da SEFAZ',;	 								//Descricao		- "Origem do produto"
				'Retorno da SEFAZ',;	   								//Descricao SPA	- "Origem do produto"
				'Retorno da SEFAZ',;									//Descricao ENG	- "Origem do produto"
				"",;													//Picture
				""	,;													//VALID
				X3_USADO_EMUSO,;		   			   					//USADO
				"",;									  				//RELACAO
				"",;			 						  				//F3
				1,;									 					//NIVEL
				Chr(144) + Chr(128),;					 				//RESERV
				"",;					 								//CHECK
				"",;									 				//TRIGGER
				"S",;					  				 				//PROPRI
				"N",;					 				 				//BROWSE
				"V",;									 				//VISUAL
				"R",;				   					   				//CONTEXT
				"",;													//OBRIGAT
				"",;													//VLDUSER
				"",;					   								//CBOX
				"",;													//CBOX SPA
				"",;													//CBOX ENG
				"",;													//PICTVAR
				"",;													//WHEN
				"",;					  								//INIBRW
				"",;													//SXG
				"",;				  									//FOLDER
				"S",;													//PYME
				'1'  })
EndIf

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("LQ_RETSFZ",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Armazena algumas informações retornadas do SEFAZ. As informações são separadas por |')
PutSX1Help("PLQ_RETSFZ",aHelpPor,aHelpEng,aHelpSpa)

// - RETSFZ
SX3->(DbSetOrder(2))
If !(SX3->(DbSeek(PadR("L1_RETSFZ",Len(SX3->X3_CAMPO)))))	
	cOrdem  := Soma1(cOrdem)
	aAdd( aSX3,{"SL1",;													//Arquivo
				cOrdem,;												//Ordem
				"L1_RETSFZ",; 					  						//Campo
				"C",;				   					  				//Tipo
				 128,;	  								 				//Tamanho
				 0,;									  				//Decimal
				'Ret. SEFAZ',;			 								//Titulo SPA	- "Origem"
				'Ret. SEFAZ',;			   								//Titulo ENG	- "Origem"
				'Ret. SEFAZ',;  										//Titulo    	- "Origem"
				'Retorno da SEFAZ',;	 								//Descricao		- "Origem do produto"
				'Retorno da SEFAZ',;	   								//Descricao SPA	- "Origem do produto"
				'Retorno da SEFAZ',;									//Descricao ENG	- "Origem do produto"
				"",;													//Picture
				""	,;													//VALID
				X3_USADO_EMUSO,;		   			   					//USADO
				"",;									  				//RELACAO
				"",;			 						  				//F3
				1,;									 					//NIVEL
				Chr(144) + Chr(128),;					 				//RESERV
				"",;					 								//CHECK
				"",;									 				//TRIGGER
				"S",;					  				 				//PROPRI
				"N",;					 				 				//BROWSE
				"V",;									 				//VISUAL
				"R",;				   					   				//CONTEXT
				"",;													//OBRIGAT
				"",;													//VLDUSER
				"",;					   								//CBOX
				"",;													//CBOX SPA
				"",;													//CBOX ENG
				"",;													//PICTVAR
				"",;													//WHEN
				"",;					  								//INIBRW
				"",;													//SXG
				"",;				  									//FOLDER
				"S",;													//PYME
				'1'  })
EndIf

SX3->(DbSetOrder(2))
If SX3->( DbSeek(PadR("L1_RETSFZ",nTmX3Campo)) )
	aTail(aSX3)[2] := SX3->X3_ORDEM
Else
	cOrdem := Soma1(cOrdem)
	aTail(aSX3)[2] := cOrdem
EndIf

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp('Armazena algumas informações retornadas do SEFAZ. As informações são separadas por |')
PutSX1Help("PL1_RETSFZ",aHelpPor,aHelpEng,aHelpSpa)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³AJUSTA OS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->(DbSeek(PadR("L1_HORA",nTmX3Campo)))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_TAMANHO	WITH 8
	REPLACE SX3->X3_PICTURE	WITH "99:99:99"
	MsUnLock()
EndIf


If SX3->(DbSeek(PadR("LQ_HORA",nTmX3Campo)))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_TAMANHO	WITH 8
	REPLACE SX3->X3_PICTURE	WITH "99:99:99"
	MsUnLock()
EndIf


ProcRegua(Len(aSX3))

SX3->( DbSetOrder(2) )

For i := 1 To Len(aSX3)
	If !Empty(aSX3[i][1])

		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,aSX3[i,1])
		EndIf

		If !SX3->(DbSeek(PadR(aSX3[i,3],nTmX3Campo)))
			lCria := .T.
		Else
			lCria := .F.			
		EndIf
		
		RecLock("SX3", lCria)
		For j := 1 To Len(aSX3[i])
			If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] <> NIL
				FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			EndIf
		Next j			
		dbCommit()
		MsUnLock()

		IncProc(STR0149) //"Atualizando Dicionario de Arquivos..."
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
	Aviso( STR0003, STR0040, { "Ok" }, 2 ) //"Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen )



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AtuSX6    ³Autor  ³ Vendas Cliente       ³ Data ³ 10/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza Parametros SX6                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= { "X6_FIL"	,"X6_VAR"		,"X6_TIPO"		,"X6_DESCRIC","X6_DSCSPA"	,"X6_DSCENG"	,"X6_DESC1"		,"X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2"	,"X6_DSCSPA2"	,"X6_DSCENG2"	,"X6_CONTEUD","X6_CONTSPA"	,"X6_CONTENG"	,"X6_PROPRI"	,"X6_PYME"}

AADD(aSx6,{'  ','MV_NFCEURL','C','URL de comunicação com TSS','','','','','','','','','','','','S','S'})
AADD(aSx6,{'  ','MV_AMBNFCE','C','Define Ambiente: 1-Producao, 2-Homologacao','','','','','','','','','2','2','2','S','S'})								  
AADD(aSx6,{'  ','MV_NFCETOK','C','Token fornecido pelo Sefaz (32 posicoes)','','','Obrigatório para Ambiente de Produção','','','','','','','','','S','S'})
AADD(aSx6,{'  ','MV_MODNFCE','C','Tipo de Emissão: 1-Normal, 2-Contingencia','','','Consultar Tipos na Nota Técnica da NFC-e','','','','','','1','1','1','S','S'})
AADD(aSx6,{'  ','MV_NFCEEND','L','Define endereço do Emissor da NFC-e','','','F - Endereço de Cobrança, T - Endereço de Entrega','','','Verifique o endereço cadastrado no certificado.','','','F','F','F','S','S'})
AADD(aSx6,{'  ','MV_VERNFCE','C','Versão de leiaute da NFC-e','','','','','','','','','3.00','3.00','3.00','S','S'})
AADD(aSx6,{'  ','MV_NFCEUTC','C','Fuso horário no padrão UTC.','','','Exemplo de conteúdo para Brasília: "-03:00"','','','','','','-03:00','-03:00','-03:00','S','S'})
AADD(aSx6,{'  ','MV_NFCEIDT','C','ID do token (CSC) fornecido ao '  ,'','','cliente pelo Sefaz.','','','','','','000001','000001','000001','S','S'})
AADD(aSx6,{'  ','MV_LJSTPRT','N','Criado parametro para definir qual a impressora','','','a ser utilizada na impressao do NFC-e, sendo 1 = Imp','','','ressora Não Fiscal e 2 = Impressora a Laser.','','',"1","1","1",'S','S'})
AADD(aSx6,{'  ','MV_NFCEGC' ,'L','Indica se o Grupo de Cartões<card> será '  ,'','','adicionada ao grupo YA.Formas de Pagamento','','',' no arquivo eletrônico da NFC-e.','','','.F.','.F.','.F.','S','S'})											 
AADD(aSx6,{'  ','MV_LJCEST' ,'N','Indica se o CEST será usado independente do CST do ','','','item. 0-Desabilitado 1-Habilitado','','','','','','0','0','0','S','S'})
AADD(aSx6,{'  ','MV_NFCECNJ','L','Habilita o envio das tags de ISSQN no arquivo ','eletrônico da NFC-e, configurando-a como uma ','Nota Conjugada (Produto ICMS + Serviço ISSQN).','','','','','','','.F.','.F.','.F.','S','S'})
AADD(aSx6,{'  ','MV_LJRECNR','N','Reenvia notas canceladas ja rejeitadas ao SEFAZ','','','1 = Sim Sempre reenvia','','','2 = Não Após rejeição não reenvia','','','1','1','1','S','S'})
AADD(aSx6,{'  ','MV_NFCEDES','N','Permite a impressão do desconto por item na DANFE para NFC-e.','','','0 = Desabilitado;','','','1 = Habilitado','','','0','0','0','S','S'})
AADD(aSx6,{'  ','MV_NFCEIMP','N','Impressão do comprovante da venda: ','','','1=Opcional; ','','','2=Obrigatório','','','1','1','1','S','S'})
AADD(aSx6,{'  ','MV_LJCONDE','L','Define a utilização de modo condensado ','','','na impressão do cupom ','','','NFC-e ou SAT.','','','.F.','.F.','.F.','S','S'})
AADD(aSx6,{'  ','MV_LJGRVON','L','Quando o parâmetro estiver configurado como .T.,a ','','','gravação continuará sendo síncrona; Quando ','','','estiver como .F., a gravação será assíncrona.','','','.T.','.T.','.T.','S','S'})
								 	
ProcRegua( Len(aSX6) )

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc(STR0018) //#STR0018 -> "Atualizando Parametros..."
		EndIf
	EndIf
Next i

If lSX6
	cTexto := STR0019 +cAlias+CHR(13)+CHR(10)//#STR0019 -> "Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : "
EndIf

Return cTexto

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
			lUltVog	:= Upper(Right (aRet[nPos],1)) $ cVogais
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
				lPalDuas := Upper( Substr(cTexto,ni - 2,1) ) $ cEspaco .AND. Upper(Substr(cTexto,ni,1)) $ (cConsoa + cVogais) .AND. ;
							Upper( Substr(cTexto,ni + 2,1) ) $ ( cEspaco + cPontua )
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
		aRet[ni] := LTrim( aRet[ni] )
	Next ni
Else
	aRet[nPos] := cTexto
Endif

Return aRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSXB    ³ Autor ³Microsiga S/A          ³ Data ³09/03/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB - F3			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA / SIGAFRT										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSXB()

Local aEstrut	:= {}
Local aSXB		:= {}
Local nX		:= 0
Local nY		:= 0

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

Aadd(aSXB,{"F0G","1","01","DB","CEST","CEST","CEST","F0G"})
Aadd(aSXB,{"F0G","2","01","01","Código","Código","Código",""})
Aadd(aSXB,{"F0G","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"F0G","4","01","01","CEST","CEST","CEST","F0G_CEST"})
Aadd(aSXB,{"F0G","4","01","02","Descricao","Descricao","Descricao","MSMM(F0G_DESCR2)"})
Aadd(aSXB,{"F0G","5","01","","","","","F0G->F0G_CEST"})

DbSelectArea("SXB")
SXB->( dbSetOrder(1) )

For nX := 1 To Len(aSXB)
	If !Empty(aSXB[nX][1])
		If !dbSeek(PADR(aSXB[nX,1],Len(SXB->XB_ALIAS))+aSXB[nX,2]+aSXB[nX,3]+aSXB[nX,4])
			RecLock("SXB",.T.)
			For nY :=1 To Len(aSXB[nX])
				If !Empty(FieldName(FieldPos(aEstrut[nY])))
					FieldPut(FieldPos(aEstrut[nY]),aSXB[nX,nY])
				EndIf
			Next nY
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next nX

Return Nil
