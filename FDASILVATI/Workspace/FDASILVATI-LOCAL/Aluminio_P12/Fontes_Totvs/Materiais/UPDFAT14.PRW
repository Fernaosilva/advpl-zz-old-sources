#INCLUDE "Protheus.ch" 
#INCLUDE "UPDFAT14.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDFAT14  ºAutor  ³Cesar A. Bianchi    º Data ³  16/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Update (compatibilizador) responsavel por criar os novos camº±±
±±º          ³pos na SL1/SL2/SL4 em ambientes que utilizem emissao de DAV º±±
±±º          ³a partir do Pedido de Venda do Faturamento. (Somente Ambien-º±±
±±º          ³tes do tipo SIGAPAF										  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP10 - SIGAPAF                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDFAT14()
Local cMsg := ""         

Private oMainWnd
Private cPulaLin    := CHR(13)+CHR(10)

Set Dele On        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o texto de orientacao ao usuario exibido na interface grafica.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMsg := STR0001 //"Este programa tem como objetivo ajustar os dicionários e base de dados, "
cMsg += STR0002 //"para compatibilizacao com a melhoria de geração de DAV a partir do Ped. de Venda. "
cMsg += STR0003 //"Esta rotina deve ser processada em modo exclusivo! " 
cMsg += STR0004 //"Faça um backup dos dicionários e base de dados antes do processamento! "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a interface grafica com o usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMainWnd 		   := MSDIALOG():Create()
oMainWnd:cName     := "oMainWnd"
oMainWnd:cCaption  := STR0005 //"Atualizacao do Dicionario de Dados"
oMainWnd:nLeft     := 0
oMainWnd:nTop      := 0
oMainWnd:nWidth    := 540
oMainWnd:nHeight   := 250
oMainWnd:lShowHint := .F.
oMainWnd:lCentered := .T.
oMainWnd:bInit     := {|| if( Aviso( STR0006, cMsg, {STR0007, STR0008}, 3 ) == 2  , ( Processa({|lEnd| UpdFatProc(lEnd) } ,STR0006 ) , oMainWnd:End() ), ( MsgAlert( STR0009 ), oMainWnd:End() ) ) }
oMainWnd:Activate()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdFatProcºAutor  ³Cesar A. Bianchi    º Data ³  16/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicia o processamento do update, executando as funcoes de  º±±
±±º          ³criacao de campos, indices, etc, para cada empresa presente º±±
±±º          ³no SIGAMAT.EMP											  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP10 - SIGAPAF                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdFatProc(lEnd)
Local cFile     :="" 									//Nome do arquivo, caso o usuario deseje salvar o log das operacoes
Local cMask     := STR0010      						//Label das extensoes permitidas para salvar o arquivo de log gerado. ("Arquivos Texto (*.TXT) |*.txt|")
Local nRecno    := 0									//RegControl
Local nI        := 0                					//Contador para laco
Local nX        := 0	           						//Contador para laco
Local aRecnoSM0 := {}                                  	//Array com todos os codigos de empresas presentes no sigamat
Local lOpen     := .F. 									//Retorna se conseguiu acesso exclusivo a base de dados
Local nModulo	:= 05 									//SIGAFAT - FATURAMENTO
Private aArqUpd	:= {}									//Array com os "alias" das tabelas que sofrerao alteracao
Private cTexto   := '' 									//Exibira o log ao final do processo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia o processamento.				³
//³Abre o sigamat.emp em modo exclusivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(STR0011)										//"Verificando integridade dos dicionários...."
If ( lOpen := MyOpenSm0Ex() )
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona as empresas existentes no array aRecnoSM0³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SM0")
	SM0->(dbGotop())
	While SM0->(!Eof())
  		If ( nI := Ascan( aRecnoSM0, {|x| x[2] == M0_CODIGO} ) ) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			aAdd(aRecnoSM0,{Recno(),M0_CODIGO,{}})
			nI := Len(aRecnoSM0)
		EndIf		
		aAdd( aRecnoSM0[nI,3], SM0->M0_CODFIL )		
		SM0->(dbSkip())
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Para cada empresa, executa as funcoes de criacao de campos, dicionarios, indices, etc³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Seta a empresa corrente no array³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			lMsFinalAuto := .F.
            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exibe mensagens na interface/log³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0012 +SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) 	//"Empresa : "
			ProcRegua( nI)
			IncProc(STR0012 +SM0->M0_CODIGO+SM0->M0_NOME)						//"Empresa : "			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Define os alias que serao atualizado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd(aArqUpd,"SL2")
			aAdd(aArqUpd,"SLR")
			aAdd(aArqUpd,"SC9")
						            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cria os novos campos na SL2³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			NewFields(SM0->M0_CODIGO)
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cria os novos indices na SL2³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            NewIndexes()
								
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Sincroniza SX2/SX2 com o banco de dados³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0013 +aArqUpd[nx]) 			//"Inicio Atualizando Estruturas "
				cTexto += STR0014 + " ["+aArqUpd[nx]+"]"+CHR(13)+CHR(10)  				//"Atualizando estruturas. Aguarde... 
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					cTexto += STR0015 +aArqUpd[nx] +CHR(13)+CHR(10)				//"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
				IncProc( dtoc( Date() )+" "+Time()+" "+ STR0016 +aArqUpd[nx])		//"Fim Atualizando Estruturas "
			Next nX
            
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Incrementa regua e pula para proxima empresa³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0017 ) 						//"Fim - Abrindo Tabelas"
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf
		Next nI 
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exibe interface de log com opcao "Salvar"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If .T. //lOpen
			IncProc( dtoc( Date() )+" "+Time()+" " + STR0018 )						//"Atualização Concluída."			
			cTexto := STR0019 + CHR(13)+CHR(10)+cTexto								//"Log da Atualização "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0020 From 3,0 to 340,417 PIXEL 			//"Atualizacao Concluída."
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NewFields ºAutor  ³Cesar A. Bianchi    º Data ³  16/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os novos campos na SL2                                 º±±
±±º          ³L2_PEDSC5, L2_ITESC6, L2_SEQUEN                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP10 - SIGAPAF                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NewFields(cEmp)
Local nI		:= 0
Local nJ		:= 0
Local lExist	:= .F.
Local cOrd		:= 	""
Local cUsadoNao	:= 	""
Local cReservNao:=	""
Local aNewFields:=	{}
Local aEstrut	:= 	{"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" 	,;
					"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  	,;
					"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER"	,;
					"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" , "X3_PYME"   	}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coleta o codigo de campo nao-usado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(2))
If SX3->(dbSeek("A1_FILIAL") ) //Este campo nao eh usado
	cUsadoNao	:= SX3->X3_USADO
	cReservNao	:= SX3->X3_RESERV
EndIf
					
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                                      CAMPOS DA SL2                                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica qual eh a ultima ordem para incluir o registro na proxima ordem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SX3')
SX3->(dbSetOrder(1))
SX3->(dbSeek("SL2"))
While SX3->(!Eof() .and. Left(X3_ARQUIVO,3) == "SL2" )
	cOrd := SX3->X3_ORDEM
	SX3->(dbSkip())
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma 1 na Ordem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cOrd >= "99"
	if SubStr(cOrd,2,1) == "9"
		cOrd := soma1(SubStr(cOrd,1,1))+"0"
	else
		cOrd := soma1(cOrd)
	endif
else
	cOrd := soma1(cOrd)
	cOrd := StrZero(val(cOrd),2)
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campo L2_PEDSC5³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aNewFields := {}			
aAdd(aNewFields,{'SL2'			   		,cOrd      				,'L2_PEDSC5'          ,;               //Arquivo,  //Ordem,         //Campo,
				'C'     		   		,TamSx3('C9_PEDIDO')[1]	,0                     ,;               //Tipo,     //Tamanho,       //Decimal
				STR0021         		,STR0021				,STR0021		       ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
				STR0022					,STR0022				,STR0022			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
				'@!'			   		,''		  				,cUsadoNao             ,;				//Picture   //Valid          //USADO
				''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
				cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
				''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
				'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
				''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
				''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW 		
				''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma 1 na Ordem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cOrd >= "99"
	if SubStr(cOrd,2,1) == "9"
		cOrd := soma1(SubStr(cOrd,1,1))+"0"
	else
		cOrd := soma1(cOrd)
	endif
else
	cOrd := soma1(cOrd)
	cOrd := StrZero(val(cOrd),2)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campo L2_ITESC6³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aNewFields,{ 'SL2'			   		,cOrd      				,'L2_ITESC6'	       ,;               //Arquivo,  //Ordem,         //Campo,
				'C'     		   		,TamSx3('C9_ITEM')[1]	,0                     ,;               //Tipo,     //Tamanho,       //Decimal
				STR0023  				,STR0023				,STR0023			   ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
				STR0023					,STR0023				,STR0023			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
				'@!'			   		,''		  				,cUsadoNao             ,;				//Picture   //Valid          //USADO
				'' 						,''						,1					   ,;				//RELACAO	//F3   			 //NIVEL
				cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
				'R'				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
				''				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
				''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
				''				   		,''		  				,'' 				   ,;				//PICTVAR,  //WHEN,  		 //INIBRW 		
				''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma 1 na Ordem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cOrd >= "99"
	if SubStr(cOrd,2,1) == "9"
		cOrd := soma1(SubStr(cOrd,1,1))+"0"
	else
		cOrd := soma1(cOrd)
	endif
else
	cOrd := soma1(cOrd)
	cOrd := StrZero(val(cOrd),2)
endif

//ÚÄÄÄÄÄÄÄÄÄ¿
//³L2_SEQUEN³
//ÀÄÄÄÄÄÄÄÄÄÙ
aAdd(aNewFields,{ 'SL2'			   		,cOrd      				,'L2_SEQUEN'           ,;               //Arquivo,  //Ordem,         //Campo,
				'C'     		   		,TamSx3('C9_SEQUEN')[1]	,0                     ,;               //Tipo,     //Tamanho,       //Decimal
				STR0024		    		,STR0024			    ,STR0024		       ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
				STR0024			       	,STR0024				,STR0024		   	   ,;				//Descricao	//Descricao SPA  //Descricao ENG
				'@!'			   		,''		  				,cUsadoNao             ,;				//Picture   //Valid          //USADO
				''				   		,''		  				,1  				   ,;				//RELACAO	//F3   			 //NIVEL
				cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
				''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
				'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
				''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
				''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW 		
				''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                                      CAMPOS DA SLR                                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica qual eh a ultima ordem para incluir o registro na proxima ordem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SX3')
SX3->(dbSetOrder(1))
SX3->(dbSeek("SLR"))
While SX3->(!Eof() .and. Left(X3_ARQUIVO,3) == "SLR" )
	cOrd := SX3->X3_ORDEM
	SX3->(dbSkip())
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma 1 na Ordem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cOrd >= "99"
	if SubStr(cOrd,2,1) == "9"
		cOrd := soma1(SubStr(cOrd,1,1))+"0"
	else
		cOrd := soma1(cOrd)
	endif
else
	cOrd := soma1(cOrd)
	cOrd := StrZero(val(cOrd),2)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campo LR_PEDSC5³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//aNewFields := {}			
aAdd(aNewFields,{'SLR'			   		,cOrd      				,'LR_PEDSC5'          ,;               //Arquivo,  //Ordem,         //Campo,
				'C'     		   		,TamSx3('C9_PEDIDO')[1]	,0                     ,;               //Tipo,     //Tamanho,       //Decimal
				STR0021         		,STR0021				,STR0021		       ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
				STR0022					,STR0022				,STR0022			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
				'@!'			   		,''		  				,cUsadoNao             ,;				//Picture   //Valid          //USADO
				''				   		,''		  				,1					   ,;				//RELACAO	//F3   			 //NIVEL
				cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
				''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
				'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
				''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
				''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW 		
				''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma 1 na Ordem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cOrd >= "99"
	if SubStr(cOrd,2,1) == "9"
		cOrd := soma1(SubStr(cOrd,1,1))+"0"
	else
		cOrd := soma1(cOrd)
	endif
else
	cOrd := soma1(cOrd)
	cOrd := StrZero(val(cOrd),2)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campo LR_ITESC6³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aNewFields,{ 'SLR'			   		,cOrd      				,'LR_ITESC6'	       ,;               //Arquivo,  //Ordem,         //Campo,
				'C'     		   		,TamSx3('C9_ITEM')[1]	,0                     ,;               //Tipo,     //Tamanho,       //Decimal
				STR0023  				,STR0023				,STR0023			   ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
				STR0023					,STR0023				,STR0023			   ,;				//Descricao	//Descricao SPA  //Descricao ENG
				'@!'			   		,''		  				,cUsadoNao             ,;				//Picture   //Valid          //USADO
				'' 						,''						,1					   ,;				//RELACAO	//F3   			 //NIVEL
				cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
				'R'				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
				''				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
				''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
				''				   		,''		  				,'' 				   ,;				//PICTVAR,  //WHEN,  		 //INIBRW 		
				''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma 1 na Ordem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cOrd >= "99"
	if SubStr(cOrd,2,1) == "9"
		cOrd := soma1(SubStr(cOrd,1,1))+"0"
	else
		cOrd := soma1(cOrd)
	endif
else
	cOrd := soma1(cOrd)
	cOrd := StrZero(val(cOrd),2)
endif

//ÚÄÄÄÄÄÄÄÄÄ¿
//³LR_SEQUEN³
//ÀÄÄÄÄÄÄÄÄÄÙ
aAdd(aNewFields,{ 'SLR'			   		,cOrd      				,'LR_SEQUEN'           ,;               //Arquivo,  //Ordem,         //Campo,
				'C'     		   		,TamSx3('C9_SEQUEN')[1]	,0                     ,;               //Tipo,     //Tamanho,       //Decimal
				STR0024		    		,STR0024			    ,STR0024		       ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
				STR0024			       	,STR0024				,STR0024		   	   ,;				//Descricao	//Descricao SPA  //Descricao ENG
				'@!'			   		,''		  				,cUsadoNao             ,;				//Picture   //Valid          //USADO
				''				   		,''		  				,1  				   ,;				//RELACAO	//F3   			 //NIVEL
				cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
				''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
				'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
				''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
				''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW 		
				''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME
				
				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                                      CAMPOS DA SC9                                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica qual eh a ultima ordem para incluir o registro na proxima ordem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SX3')
SX3->(dbSetOrder(1))
SX3->(dbSeek("SC9"))
While SX3->(!Eof() .and. Left(X3_ARQUIVO,3) == "SC9" )
	cOrd := SX3->X3_ORDEM
	SX3->(dbSkip())
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma 1 na Ordem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cOrd >= "99"
	if SubStr(cOrd,2,1) == "9"
		cOrd := soma1(SubStr(cOrd,1,1))+"0"
	else
		cOrd := soma1(cOrd)
	endif
else
	cOrd := soma1(cOrd)
	cOrd := StrZero(val(cOrd),2)
endif

//ÚÄÄÄÄÄÄ¿
//³C9_DAV³
//ÀÄÄÄÄÄÄÙ
aAdd(aNewFields,{ 'SC9'			   		,cOrd      				,'C9_DAV'              ,;               //Arquivo,  //Ordem,         //Campo,
				'C'     		   		,1						,0                     ,;               //Tipo,     //Tamanho,       //Decimal
				STR0025		    		,STR0025		    	,STR0025		 	   ,;               //Titulo,   //Titulo SPA,    //Titulo ENG
				STR0025			       	,STR0025				,STR0025		   	   ,;				//Descricao	//Descricao SPA  //Descricao ENG
				'@!'			   		,''		  				,cUsadoNao             ,;				//Picture   //Valid          //USADO
				''				   		,''		  				,1  				   ,;				//RELACAO	//F3   			 //NIVEL
				cReservNao		   		,''		  				,''					   ,;				//RESERV    //CHECK,         //TRIGGER
				''				   		,'N'		  			,'A'				   ,;				//PROPRI,  	//BROWSE, 		 //VISUAL
				'R'				   		,''		  				,''					   ,;	            //CONTEXT,  //OBRIGAT,       //VLDUSER
				''				  		,''		  				,''					   ,;				//CBOX,     //CBOX SPA,      //CBOX ENG
				''				   		,''		  				,''					   ,;				//PICTVAR,  //WHEN, 		 //INIBRW 		
				''				   		,''		  				,''					   })				//SXG, 	   	//FOLDER, 		 //PYME
				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava  cada campo existende no aGravaSx no SX3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
For nI:= 1 to len(aNewFields)
	If !(lExist := SX3->(dbSeek(aNewFields[nI,3])))
		RecLock("SX3",!lExist)
		For nJ:=1 To Len(aNewFields[nI])
			If FieldPos(aEstrut[nJ])>0 .And. aNewFields[nI,nJ] != NIL
				FieldPut(FieldPos(aEstrut[nJ]),aNewFields[nI,nJ])
			EndIf
		Next nJ
		SX3->(msUnLock())
		cTexto += STR0026 + alltrim(SX3->X3_CAMPO) + cPulaLin 	//"Criado o campo: "
	EndIf
Next nI
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NewIndexesºAutor  ³Cesar A. Bianchi    º Data ³  27/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os novos indices para o update 14 (Faturamento)        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP10 - SIGAPAF                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NewIndexes()
Local aEstrut	:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
Local aSix		:= {}
Local i,j		
Local lDelInd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Indice para localizar via pedido de venda + item + seq³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSIX,{"SL2",;
			"6",;
			"L2_FILIAL+L2_PEDSC5+L2_ITESC6+L2_SEQUEN",;			//Chave
			STR0021 + " + " + STR0022 + " + " + STR0023,;		//Descicao Port.
			STR0021 + " + " + STR0022 + " + " + STR0023,;		//Descicao Esp.
			STR0021 + " + " + STR0022 + " + " + STR0023,;		//Descicao Eng.
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq   
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava os novos indices³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !DbSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			if aScan(aArqUpd, aSIX[i,1]) == 0
				aAdd(aArqUpd,aSIX[i,1])
			endif
			
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			MsUnLock()
					
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Incrementa mensagem de log³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTexto += "Atualizado o indice: 06 / SL2" + chr(13) + chr(10)
Next i
			
Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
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
	dbUseArea( .T.,, "sigamat.emp", "SM0", .F., .F. ) 	
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("sigamat.ind") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop

If !lOpen
	Aviso(STR0027,STR0028, {"Ok"}, 2 ) 	//"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	cTexto += STR0028 + cPulaLin
EndIf

Return(lOpen)
