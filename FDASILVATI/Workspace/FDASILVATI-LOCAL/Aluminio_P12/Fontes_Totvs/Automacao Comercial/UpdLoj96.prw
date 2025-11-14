#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLOJ96.CH"

#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdLoj96  ³ Autor ³Microsiga S/A		    ³ Data ³24/12/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao da Tabela de SLQ/SL1- Orcamento         		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja	                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdLoj96() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
                                    
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(OemToAnsi(STR0001), OemToAnsi(STR0002)) //"Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atencao"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0003) //"Atualizacao de Dicionario"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| ProcDic(@lEnd)},OemToAnsi(STR0004),OemToAnsi(STR0005),.F.) , Final(OemToAnsi(STR0006))),oMainWnd:End())//"Processando","Aguarde , processando preparacao dos arquivos","Atualizacao Concluida"
	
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
IncProc(OemToAnsi(STR0007))//"Verificando integridade dos dicionários...."
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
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
			cTexto += STR0008+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			ProcRegua(8)  
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX3) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0009)) //"Analisando Dicionario de Dados..."
			cTexto += AtuSX3() 
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi(STR0010)+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... "
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0011,STR0012 + aArqUpd[nx] + STR0013,{STR0014},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : ",". Verifique a integridade do dicionario e da tabela.","Continuar"
					cTexto += STR0015 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := STR0016 +CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0017 From 3,0 to 340,417 PIXEL //"Atualizacao concluida."
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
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
Local cUsadoNao		:= ""		//Valor para o X3_USADO de campos fora de uso
Local cReservNao	:= ""		//Valor para o X3_RESERV de campos fora de uso
  

aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA" 	,"X3_TITENG" 	,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  	,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	, "X3_PYME"	}

//Colar aqui os campos de todas as tabelas--------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo valores para USADO e RESERV           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( DbSetOrder(2) )
SX3->( DbSeek( "A1_FILIAL" ) )
cUsadoNao	:= SX3->X3_USADO
cReservNao	:= SX3->X3_RESERV  

// SLQ

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtendo a Proxima Ordem disponivel na tabela  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SLQ"+"Z",.T.))
	SX3->(DbSkip(-1))

	If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLQ"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf 
	
	SX3->(DbSetOrder(2))
	If !(SX3->(DbSeek(PadR("LQ_VEND1",Len(SX3->X3_CAMPO)))))	
		aAdd( aSX3,{"SLQ",;										//Arquivo
				cOrdem,;				  						//Ordem
				"LQ_VEND1",;		   							//Campo
				"C",;				   							//Tipo
				6,;	  				 							//Tamanho
				0,;					 							//Decimal
				STR0018,;										//Titulo SPA	- "Vendedor 1"
				STR0018,;	  									//Titulo ENG	- "Vendedor 1"
				STR0018,;	  									//Titulo    	- "Vendedor 1"
				STR0019,;										//Descricao		- "Codigo do Vendedor 1"     
				STR0019,;										//Descricao SPA	- "Codigo do Vendedor 1"
				STR0019,;										//Descricao ENG	- "Codigo do Vendedor 1"     
				"@!",;											//Picture
				"existcpo('SA3')",;								//VALID
				X3_USADO_EMUSO,;				   				//USADO
				"",;					  						//RELACAO - default
				"SA3",;			 								//F3
				1,;												//NIVEL
				Chr(144) + Chr(128)	,;							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"N",;											//VISUAL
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
				"S"})				
		cOrdem  := Soma1(cOrdem)
	EndIf
	
	SX3->(DbSetOrder(2))
	If !(SX3->(DbSeek(PadR("LQ_VEND4",Len(SX3->X3_CAMPO)))))	
		aAdd( aSX3,{"SLQ",;										//Arquivo
				cOrdem,;				  						//Ordem
				"LQ_VEND4",;		   							//Campo
				"C",;				   							//Tipo
				6,;	  				 							//Tamanho
				0,;					 							//Decimal
				STR0020,;	  									//Titulo    	- "Vendedor 4"
				STR0020,;										//Titulo SPA	- "Vendedor 4"
				STR0020,;	  									//Titulo ENG	- "Vendedor 4"
				STR0021,;										//Descricao		- "Codigo do Vendedor 4"
				STR0021,;										//Descricao SPA	- "Codigo do Vendedor 4"
				STR0021,;										//Descricao ENG	- "Codigo do Vendedor 4"
				"@!",;											//Picture
				"existcpo('SA3')",;								//VALID
				X3_USADO_EMUSO,;				   				//USADO
				"",;					  						//RELACAO - default
				"SA3",;			 								//F3
				1,;												//NIVEL
				Chr(144) + Chr(128)	,;							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"N",;											//VISUAL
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
				"S"})				
		cOrdem  := Soma1(cOrdem)
	EndIf
	
	SX3->(DbSetOrder(2))
	If !(SX3->(DbSeek(PadR("LQ_VEND5",Len(SX3->X3_CAMPO)))))	
		aAdd( aSX3,{"SLQ",;										//Arquivo
				cOrdem,;				  						//Ordem
				"LQ_VEND5",;		   							//Campo
				"C",;				   							//Tipo
				6,;	  				 							//Tamanho
				0,;					 							//Decimal
				STR0022,;	  									//Titulo    	- "Vendedor 5"
				STR0022,;										//Titulo SPA	- "Vendedor 5"
				STR0022,;	  									//Titulo ENG	- "Vendedor 5"
				STR0023,;										//Descricao		- "Codigo do Vendedor 5"
				STR0023,;										//Descricao SPA	- "Codigo do Vendedor 5"
				STR0023,;										//Descricao ENG	- "Codigo do Vendedor 5"
				"@!",;											//Picture
				"existcpo('SA3')",;								//VALID
				X3_USADO_EMUSO,;				   				//USADO
				"",;					  						//RELACAO - default
				"SA3",;			 								//F3
				1,;												//NIVEL
				Chr(144) + Chr(128)	,;							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"N",;											//VISUAL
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
				"S"})				
	EndIf

// SL1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtendo a Proxima Ordem disponivel na tabela  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SL1"+"Z",.T.))
	SX3->(DbSkip(-1))
	
	If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL1"
		cOrdem  := Soma1(SX3->X3_ORDEM)
	EndIf 
	
	SX3->(DbSetOrder(2))
	If !(SX3->(DbSeek(PadR("L1_VEND1",Len(SX3->X3_CAMPO)))))	
		aAdd( aSX3,{"SL1",;										//Arquivo
				cOrdem,;				  						//Ordem
				"L1_VEND1",;		   							//Campo
				"C",;				   							//Tipo
				6,;	  				 							//Tamanho
				0,;					 							//Decimal
				STR0018,;	  									//Titulo    	- "Vendedor 1"
				STR0018,;										//Titulo SPA	- "Vendedor 1"
				STR0018,;	  									//Titulo ENG	- "Vendedor 1"
				STR0019,;										//Descricao		- "Codigo do Vendedor 1"
				STR0019,;										//Descricao SPA	- "Codigo do Vendedor 1"
				STR0019,;										//Descricao ENG	- "Codigo do Vendedor 1"
				"@!",;											//Picture
				"existcpo('SA3')",;								//VALID
				X3_USADO_EMUSO,;				   				//USADO
				"",;					  						//RELACAO - default
				"SA3",;			 								//F3
				1,;												//NIVEL
				Chr(144) + Chr(128)	,;							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"N",;											//VISUAL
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
				"S"})				

		cOrdem  := Soma1(cOrdem)

	EndIf
	
	SX3->(DbSetOrder(2))
	If !(SX3->(DbSeek(PadR("L1_VEND4",Len(SX3->X3_CAMPO)))))	
		aAdd( aSX3,{"SL1",;										//Arquivo
				cOrdem,;				  						//Ordem
				"L1_VEND4",;		   							//Campo
				"C",;				   							//Tipo
				6,;	  				 							//Tamanho
				0,;					 							//Decimal
				STR0020,;	  									//Titulo    	- "Vendedor 4"
				STR0020,;										//Titulo SPA	- "Vendedor 4"
				STR0020,;	  									//Titulo ENG	- "Vendedor 4"
				STR0021,;										//Descricao		- "Codigo do Vendedor 4"
				STR0021,;										//Descricao SPA	- "Codigo do Vendedor 4"
				STR0021,;										//Descricao ENG	- "Codigo do Vendedor 4"
				"@!",;											//Picture
				"existcpo('SA3')",;								//VALID
				X3_USADO_EMUSO,;				   				//USADO
				"",;					  						//RELACAO - default
				"SA3",;			 								//F3
				1,;												//NIVEL
				Chr(144) + Chr(128)	,;							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"N",;											//VISUAL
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
				"S"})				
		cOrdem  := Soma1(cOrdem)
	EndIf
	
	SX3->(DbSetOrder(2))
	If !(SX3->(DbSeek(PadR("L1_VEND5",Len(SX3->X3_CAMPO)))))	
		aAdd( aSX3,{"SL1",;										//Arquivo
				cOrdem,;				  						//Ordem
				"L1_VEND5",;		   							//Campo
				"C",;				   							//Tipo
				6,;	  				 							//Tamanho
				0,;					 							//Decimal
				STR0022,;	  									//Titulo    	- "Vendedor 5"
				STR0022,;										//Titulo SPA	- "Vendedor 5"
				STR0022,;	  									//Titulo ENG	- "Vendedor 5"
				STR0023,;										//Descricao		- "Codigo do Vendedor 5"
				STR0023,;										//Descricao SPA	- "Codigo do Vendedor 5"
				STR0023,;										//Descricao ENG	- "Codigo do Vendedor 5"
				"@!",;											//Picture
				"existcpo('SA3')",;								//VALID
				X3_USADO_EMUSO,;				   				//USADO
				"",;					  						//RELACAO - default
				"SA3",;			 								//F3
				1,;												//NIVEL
				Chr(144) + Chr(128)	,;							//RESERV
				"",;					 						//CHECK
				"",;											//TRIGGER
				"",;					  						//PROPRI
				"N",;					 						//BROWSE
				"N",;											//VISUAL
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
				"S"})				
	EndIf

// -------------------  Fim dos Campos 
	 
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
			IncProc(STR0024) //"Atualizando Dicionario de Arquivos..."
		Endif
	EndIf
Next i

If lSX3
	cTexto := STR0025 +cAlias+CHR(13)+CHR(10)//"Foram alteradas as estruturas das seguintes tabelas : "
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
	Aviso( STR0026, STR0027, { "Ok" }, 2 ) //"Atencao !","Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen )

