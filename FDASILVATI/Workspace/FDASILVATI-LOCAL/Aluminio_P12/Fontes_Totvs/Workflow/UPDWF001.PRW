#INCLUDE "Protheus.ch" 
#INCLUDE "UPDWF001.CH"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} UPDWF001
Update responsavel por criar novos campos de tabelas e gatilhos, alem de atualizar campos 
e gatilhos ja existentes no workflow

@author    3174 - Valdiney V GOMES
@version   P11
@since     04/01/2010
/*/
//------------------------------------------------------------------------------------- 
User Function UPDWF001()
	Local cMsg 			:= ""           
	Local aEmpresas		:= {}
	Local oNo 			:= LoadBitmap( GetResources(), "LBNO" )
	Local oOk 			:= LoadBitmap( GetResources(), "LBTIK" )    
	Local lChkTCH 		:=.F.
	
	Private oMainWnd
	Private cPulaLin    := CHR(13) + CHR(10)
	
	Set Dele On
	
	//Carrega a lista de empresas para execução do compatibilizador.
	aEmpresas := getEmp()        
	
	//Monta o texto de orientacao ao usuario exibido na interface grafica.
	cMsg := STR0001 + cPulaLin //"Este programa tem como objetivo ajustar os dicionários e base de dados do Workflow. "  	
	cMsg += STR0003 + cPulaLin //"Deve ser processado em modo exclusivo! " 
	cMsg += STR0004 + cPulaLin + cPulaLin //"Faça um backup dos dicionários e base de dados antes do processamento! "
	cMsg += STR0023 // "Selecione as empresas:"
	
	//Cria a interface grafica com o usuario
	oMainWnd 		   := MSDIALOG():Create()
	oMainWnd:cName     := "oMainWnd"
	oMainWnd:cCaption  := STR0005 //"Atualizacao do Dicionário de Dados"
	oMainWnd:nLeft     := 0
	oMainWnd:nTop      := 0                                   
	oMainWnd:nWidth    := 500
	oMainWnd:nHeight   := 400
	oMainWnd:lShowHint := .F.
	oMainWnd:lCentered := .T.     
    
    //Montando os componentes da tela
    oSay := TSay():New( 01, 02, {|| cMsg }, oMainWnd )	

    @ 005, 002 LISTBOX oLbxCH FIELDS HEADER "", STR0024  SIZE 215, 88 ON DBLCLICK; //"Empresas"
			( aEmpresas[oLbxCH:nAt, 1] := !aEmpresas[oLbxCH:nAt, 1], If(!aEmpresas[oLbxCH:nAt, 1], lChkTCH := .F., ), oLbxCH:Refresh(.f.) ) OF oMainWnd 
    oLbxCH:SetArray(aEmpresas)
    oLbxCH:bLine := {|| {If(aEmpresas[oLbxCH:nAt,1], oOK, oNO), aEmpresas[oLbxCH:nAt, 3] } }
 
    @ 060, 015 CHECKBOX oChkTCH VAR lChkTCH PROMPT STR0025 SIZE 62, 10 OF oMainWnd PIXEL //"Marcar Todos"  
    oChkTCH:blClicked := {|| ApSxSeleciona(@lChkTCH, @aEmpresas, @oLbxCH) }    

    oBtnCancel := TButton():New( 175, 155, STR0006, oMainWnd,{|| MsgAlert( STR0008 ), oMainWnd:End()},;
			40, 10, , , .F., .T., .F., , .F., , , .F. )                            
                                 
    oBtnNext := TButton():New( 175, 200, STR0007, oMainWnd,{|| (Processa( {|lEnd| UpdWfProc(lEnd, aEmpresas), oMainWnd:End() } ) ) },;
			40, 10, , , .F., .T., .F., , .F., , , .F. )            

    oMainWnd:Activate()
Return   
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ApSxSeleciona
Marca todos os checkbox de uma TListBox.

@author    4828 - Pedro Imai Gomes
@version   P11
@since     26/09/2011
/*/
//------------------------------------------------------------------------------------- 
Static Function ApSxSeleciona(lChkTudo,aAlias,oLbx)
	Local nI          
	Local nSize
	
	nSize := len(aAlias)
	For nI := 1 to nSize
	    aAlias[nI][1] := lChkTudo 
	Next                                             
	
	oLbx:Refresh()
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} UpdWfProc
Inicia o processamento do update.

@author    3174 - Valdiney V GOMES
@version   P11
@since     04/01/2010
/*/
//------------------------------------------------------------------------------------- 
Static Function UpdWfProc(lEnd,aRecnoSM0)
	Local cFile     := "" 									//Nome do arquivo, caso o usuario deseje salvar o log das operacoes
	Local cMask     := STR0009     							//Label das extensoes permitidas para salvar o arquivo de log gerado. ("Arquivos Texto (*.TXT) |*.txt|")
	Local nI        := 0                					//Contador para laco
	Local nX        := 0	           						//Contador para laco
	Local lOpen     := .F. 									//Retorna se conseguiu acesso exclusivo a base de dados

	Private aArqUpd	:= {}									//Array com os "alias" das tabelas que sofrerao alteracao
	Private cTexto	:= '' 									//Exibira o log ao final do processo
	
	//Inicia o processamento.Abre o sigamat.emp em modo exclusivo. 
	IncProc( STR0010 )//"Verificando integridade dos dicionários...."
		
	//Para cada empresa, executa as funcoes de criacao de campos, dicionarios, indices, etc
	If ( lOpen := MyOpenSm0Ex() )	
		For nI := 1 To Len(aRecnoSM0)
		    if (aRecnoSM0[nI][1])  //se a empresa tiver sido selecionada no TListBox
				RpcSetType(2) 
				RpcSetEnv( aRecnoSM0[nI][2], aRecnoSM0[nI][4] )
				lMsFinalAuto := .F.
				//Exibe mensagens na interface/log
				cTexto += Replicate( "-", 128 ) + CHR(13) + CHR(10)
				cTexto += STR0011 + aRecnoSM0[nI][2] + aRecnoSM0[nI][3] + CHR(13) + CHR(10) 	//"Empresa : "
				ProcRegua( nI )
				IncProc( STR0011 + aRecnoSM0[nI][2] + aRecnoSM0[nI][3] )						//"Empresa : "			

				NewFields( aRecnoSM0[nI][2], @aArqUpd )  
				NewTriggers( aRecnoSM0[nI][2] )
				//Sincroniza SX2/SX2 com o banco de dados
				__SetX31Mode(.F.)
				
				For nX := 1 To Len(aArqUpd)
					IncProc( dtoc( Date() ) + " " + Time() + " " + STR0012 + aArqUpd[nx] ) //"Atualizando Estruturas"
					cTexto += STR0012 + " [" + aArqUpd[nx] + "]" + CHR(13) + CHR(10) //"Atualizando estruturas."
					
					If Select( aArqUpd[nx] ) > 0
						dbSelecTArea( aArqUpd[nx] )
						dbCloseArea()
					EndIf  
					
					X31UpdTable( aArqUpd[nx] ) 
					
					If __GetX31Error()
						Alert(__GetX31Trace())
						cTexto += STR0013 + aArqUpd[nx] + CHR(13) + CHR(10)	 //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
					EndIf
					
					IncProc( dtoc( Date() ) + " " + Time() + " " + STR0014 + aArqUpd[nx] )	//"Atualização de Estrutura Concluída "
				Next nX
	
				//Incrementa regua e pula para proxima empresa
				IncProc( dtoc( Date() ) + " " + Time() + " " + STR0015 ) //"Fim - Abrindo Tabelas"
	
				RpcClearEnv() 
			EndIf
		Next nI 
	         
		cTexto += STR0016 //"Atualização concluída." 
	
		//Exibe interface de log com opcao "Salvar"
		IncProc( dtoc( Date() ) + " " + Time() + " " + STR0016 ) //"Atualização Concluída."
									
		cTexto := STR0017 + CHR(13) + CHR(10) + cTexto //"Log da Atualização "
		__cFileLog := MemoWrite(Criatrab( , .F.) + ".LOG", cTexto)   
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5, 12  
		DEFINE MSDIALOG oDlg TITLE STR0018 From 3, 0 to 340, 417 PIXEL //"Atualizacao Concluída."
		
			@ 5, 5 GET oMemo  VAR cTexto MEMO SIZE 200, 145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont := oFont
			DEFINE SBUTTON  FROM 153, 175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL 
			DEFINE SBUTTON  FROM 153, 145 TYPE 13 ACTION (cFile := cGetFile(cMask, ""), If(cFile="", .t., MemoWrite(cFile, cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		
		ACTIVATE MSDIALOG oDlg CENTER
	EndIf
Return(.T.)
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} NewFields
Cria o campo WF7_SSL na tabela WF7 ,responsavel por permitir a utilização de SSL para 
envio e recebimento de email do workflow. 


@author    3174 - Valdiney V GOMES
@version   P11
@since     04/01/2010
/*/
//------------------------------------------------------------------------------------- 
Static Function NewFields( cEmp, aArqUpd )
	Local nI			:= 0
	Local nJ			:= 0
	Local lExist		:= .F.
	Local aNewFields	:=	{}	//Campo L2_PEDSC5  
	Local nUltLenArray  :=  0
	Local aEstrut		:= 	{"X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO", "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO", "X3_TITSPA", "X3_TITENG",;
			"X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", "X3_PICTURE", "X3_VALID", "X3_USADO", "X3_RELACAO", "X3_F3", "X3_NIVEL",;
			"X3_RESERV", "X3_CHECK", "X3_TRIGGER", "X3_PROPRI", "X3_BROWSE", "X3_VISUAL", "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER",;
			"X3_CBOX", "X3_CBOXSPA", "X3_CBOXENG", "X3_PICTVAR", "X3_WHEN", "X3_INIBRW", "X3_GRPSXG", "X3_FOLDER", "X3_PYME",;
			"X3_IDXSRV", "X3_IDXFLD" }
        
    //Adiciona campos da WF4
  	addFldWF4(@aNewFields)   	
	If( Len(aNewFields) > nUltLenArray )     
  		aAdd(aArqUpd, "WF4")  
  	  	nUltLenArray:= Len(aNewFields) 
  	EndIf    
  	
 	//Adiciona campos da WF7
 	addFldWF7(@aNewFields)    
 	If( Len(aNewFields) > nUltLenArray )
  	   	aAdd(aArqUpd, "WF7")  
  	   	nUltLenArray:= Len(aNewFields) 
  	EndIf   	  
	                                    
	//Grava  cada campo existende no aGravaSx no SX3
	dbSelectArea('SX3')
	SX3->(dbSetOrder(2))
	
	For nI := 1 to len(aNewFields)  
		lExist := SX3->(dbSeek(aNewFields[nI, 3]))	
		RecLock("SX3", !lExist)  
		
		For nJ := 1 To Len(aNewFields[nI])
			If FieldPos( aEstrut[nJ] ) > 0 .And. aNewFields[nI, nJ] != NIL
				FieldPut( FieldPos( aEstrut[nJ] ), aNewFields[nI, nJ] )
			EndIf
		Next nJ   
		
		SX3->(msUnLock())	
		cTexto += STR0019 + alltrim(SX3->X3_CAMPO) + cPulaLin 	//"Criado o campo: "
	Next nI
	
	AtuOrdem() 		//Altera a ordem dos campos
	AtuTrigger() 	//Marca o uso de gatilhos no campo
	AtuOthField()	//Atualiza o conteúdo de outros campos do SX3		                       
Return            

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} NewTriggers
Cria um novo gatilho

@author    3174 - Valdiney V GOMES
@version   P11
@since     04/01/2010
/*/
//------------------------------------------------------------------------------------- 
Static Function NewTriggers()
	Local nI			:= 0
	Local nJ			:= 0
	Local lExist		:= .F.
	Local aNewFields	:=	{}	//Campo L2_PEDSC5  
	Local aEstrut		:= 	{"X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK",;
			"X7_ALIAS", "X7_ORDEM", "X7_CHAVE", "X7_CONDIC", "X7_PROPRI"}    

	Local nLenX7Campo	:= 10 //Tamanho do campo X7_CAMPO da tabela SX7.   
	Local nCampo		:= 1
	Local nSequencia	:= 2                   
	 
	aAdd(aNewFields, {'WF4_DTINI', '001',; 										//X7_CAMPO 		//X7_SEQUENC
			'IF(!EMPTY(M->WF4_DTFIM), M->WF4_DTFIM - M->WF4_DTINI + 1, 0)',; 	//X7_REGRA
			'WF4_NDIAS', 'P', 'N',; 											//X7_CDOMIN 	//X7_TIPO		//X7_SEEK
			'', 0, '',; 														//X7_ALIAS		//X7_ORDEM   	//X7_CHAVE
			'', 'S'}) 															//X7_CONDIC		//X7_PROPRI

	dbSelectArea('SX7')
	For nI:= 1 to len(aNewFields)  
		lExist := SX7->( dbSeek( PadR( aNewFields[nI][nCampo], nLenX7Campo, " " ) + aNewFields[nI][nSequencia] ) )
		RecLock("SX7", !lExist)  
		
		For nJ:=1 To Len(aNewFields[nI])
			If FieldPos( aEstrut[nJ] ) > 0 .And. aNewFields[nI][nJ] != NIL
				FieldPut( FieldPos( aEstrut[nJ] ), aNewFields[nI][nJ] )
			EndIf
		Next nJ   
		
		SX7->(msUnLock())	
		cTexto += STR0022 + alltrim(SX7->X7_CAMPO) + cPulaLin 	//"Criado o gatilho: "
	Next nI
    
   	AtuGatilho()
Return      
                                                                        
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addFldWF7
Cria o campo WF7_SSL na tabela WF7 ,responsavel por permitir a utilização de SSL para 
envio e recebimento de email do workflow.     
Cria o campo WF7_TLS na tabela WF7 ,responsavel por permitir a utilização de TLS para 
envio de email do workflow. 


@author    4828 - Pedro Imai Gomes
@version   P11
@since     15/09/2011
/*/
//-------------------------------------------------------------------------------------              
Static Function	addFldWF7(aNewFields)  
	Local cOrd			:= 	""
	Local cUsado		:= 	""
	Local cReservado	:=	""
	
	SX3->(dbSetOrder(2))
	If SX3->(dbSeek("WF7_ATIVO") ) 
		cUsado		:= SX3->X3_USADO
		cReservado	:= SX3->X3_RESERV
	EndIf
	
	//Verifica qual eh a ultima ordem para incluir o registro na proxima ordem
	dbSelectArea('SX3')
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("WF7"))
	While SX3->(!Eof() .and. Left(X3_ARQUIVO,3) == "WF7" )
		cOrd := SX3->X3_ORDEM
		SX3->(dbSkip())
	Enddo
	
	//Soma 1 na Ordem
	if cOrd >= "99"
		if SubStr(cOrd, 2, 1) == "9"
			cOrd := soma1(SubStr(cOrd, 1, 1))+"0"
		else
			cOrd := soma1(cOrd)
		endif
	else
		cOrd := soma1(cOrd)
		cOrd := StrZero(val(cOrd), 2)
	endif
	
	aAdd(aNewFields,{'WF7', cOrd, 'WF7_SSL',; 									//Arquivo,  	//Ordem,         	//Campo,
			'L', 1, 0,; 														//Tipo,     	//Tamanho,       	//Decimal
			'SSL', 'SSL', 'SSL',; 												//Titulo,   	//Titulo SPA,    	//Titulo ENG
			'Autenticação SSL', 'SSL de autenticacion', 'SSL authentication',; 	//Descricao		//Descricao SPA  	//Descricao ENG
			'', '', cUsado,; 													//Picture   	//Valid          	//USADO
			'.F.', '', 1,; 														//RELACAO		//F3   				//NIVEL
			cReservado, '', '',; 												//RESERV    	//CHECK,         	//TRIGGER
			'', 'N', 'A',; 														//PROPRI,  		//BROWSE, 		 	//VISUAL
			'R', '', '',; 														//CONTEXT,  	//OBRIGAT,       	//VLDUSER
			'', '', '',; 														//CBOX,     	//CBOX SPA,      	//CBOX ENG
			'', '', '',; 														//PICTVAR,  	//WHEN, 		 	//INIBRW 		
			'', '', 'S',; 														//SXG, 	   		//FOLDER, 		 	//PYME
			'N', 'N'})															//IDXSRV		//IDXFLD               
	
	cOrd := soma1(cOrd) 						

	aAdd(aNewFields,{'WF7', cOrd, 'WF7_SMTPSE',;           				//Arquivo,  	//Ordem,         	//Campo,
			'C', 15, 0,;               									//Tipo,     	//Tamanho,       	//Decimal
			'SMTPS', 'SMTPS', 'SMTPS',;           						//Titulo,   	//Titulo SPA,    	//Titulo ENG
			'Segurança SMTP', 'SMTP Security', 'Seguridad SMTP',;		//Descricao		//Descricao SPA  	//Descricao ENG
			'', '', cUsado,;											//Picture   	//Valid          	//USADO
			'.F.', '', 1,;												//RELACAO		//F3   		 		//NIVEL
			cReservado, '', '',;										//RESERV    	//CHECK,         	//TRIGGER
			'', 'N', 'A',;												//PROPRI,  		//BROWSE, 		 	//VISUAL
			'R', '', '',;	            								//CONTEXT,  	//OBRIGAT,       	//VLDUSER
			'', '', '',;												//CBOX,     	//CBOX SPA,      	//CBOX ENG
			'', '', '',;												//PICTVAR,  	//WHEN, 		 	//INIBRW 		
			'', '', 'S',;												//SXG, 	   		//FOLDER, 		 	//PYME
       		'N', 'N'})													//IDXSRV		//IDXFLD               
       
	cOrd := soma1(cOrd) 						
Return        
         
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addFldWF4
Cria o campo WF4_HRINI (hora inicio) e WF4_HRFIM (hora fim) na tabela WF4, visando uma 
melhor programacao de email substituto

@author    4828 - Pedro Imai Gomes
@version   P10
@since     15/09/2011
/*/
//-------------------------------------------------------------------------------------     
Static Function	addFldWF4(aNewFields)  
	Local cUsado		:= 	""
	Local cReservado	:=	"" 
	 
   	SX3->(dbSetOrder(2))
	If SX3->(dbSeek("WF4_NDIAS") ) 
		cUsado		:= SX3->X3_USADO
		cReservado	:= SX3->X3_RESERV 
	EndIf                    
	
	//Verifica qual eh a ultima ordem para incluir o registro na proxima ordem
	dbSelectArea('SX3')
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("WF4"))
	While SX3->(!Eof() .and. Left(X3_ARQUIVO, 3) == "WF4" )
		cOrd := SX3->X3_ORDEM
		SX3->(dbSkip())
	Enddo
	
	//Soma 1 na Ordem
  	if cOrd >= "99"
		if SubStr(cOrd, 2, 1) == "9"
			cOrd := soma1(SubStr(cOrd, 1, 1))+"0"
		else
			cOrd := soma1(cOrd)
		endif
	else
		cOrd := soma1(cOrd)
		cOrd := StrZero(val(cOrd), 2)
	endif                      
	
	aAdd(aNewFields,{'WF4', cOrd, 'WF4_HRINI',;               						//Arquivo,  	//Ordem,         	//Campo,
			'C', 5, 0,;               												//Tipo,     	//Tamanho,       	//Decimal
			'Hora Início', 'Hora Inicio', 'Initial Time',;               			//Titulo,   	//Titulo SPA,    	//Titulo ENG
			'Hora Início', 'Hora Inicio', 'Initial Time',;							//Descricao		//Descricao SPA  	//Descricao ENG
			'99:99', 'ValidaHoras(M->WF4_HRINI) .and. ValCampoHora()', cUsado,;		//Picture   	//Valid          	//USADO
			'', '', 1,;																//RELACAO		//F3   				//NIVEL
			'—€', '', '',;															//RESERV    	//CHECK,         	//TRIGGER
			'', 'S', 'A',;															//PROPRI,  		//BROWSE, 		 	//VISUAL
			'R', '', '',;	            											//CONTEXT,  	//OBRIGAT,       	//VLDUSER
			'', '', '',;															//CBOX,     	//CBOX SPA,      	//CBOX ENG
			'', '', '',;															//PICTVAR,  	//WHEN, 		 	//INIBRW 		
			'', '', 'S',;															//SXG, 	   		//FOLDER, 		 	//PYME
			'N', 'N'})																//IDXSRV		//IDXFLD
	
    cOrd := soma1(cOrd)

	aAdd(aNewFields,{'WF4', cOrd, 'WF4_HRFIM',;               						//Arquivo,  	//Ordem,         	//Campo,
			'C', 5, 0,;               												//Tipo,     	//Tamanho,       	//Decimal
			'Hora Fim', 'Hora Final', 'Final Time',;               					//Titulo,   	//Titulo SPA,    	//Titulo ENG
			'Hora Final', 'Hora Final', 'Final Time',;								//Descricao		//Descricao SPA  	//Descricao ENG
			'99:99', 'ValidaHoras(M->WF4_HRFIM) .and. ValCampoHora()', cUsado,;		//Picture   	//Valid          	//USADO
			'', '', 1,;																//RELACAO		//F3   				//NIVEL
			'—€', '', '',;															//RESERV    	//CHECK,         	//TRIGGER
			'', 'S', 'A',;															//PROPRI,  		//BROWSE, 		 	//VISUAL
			'R', '', '',;	            											//CONTEXT,  	//OBRIGAT,       	//VLDUSER
			'', '', '',;															//CBOX,     	//CBOX SPA,      	//CBOX ENG
			'', '', '',;															//PICTVAR,  	//WHEN, 		 	//INIBRW 		
			'', '', 'S',;															//SXG, 	   		//FOLDER, 		 	//PYME
			'N', 'N'})																//IDXSRV		//IDXFLD               

    cOrd := soma1(cOrd)
Return 
             
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuOrdem
Atualiza a ordem dos campos para uma melhor visualizacao na tela

	
@author    4828 - Pedro Imai Gomes
@version   P10
@since     15/09/2011
/*/
//------------------------------------------------------------------------------------- 
Static Function AtuOrdem()	      
	if ( SX3->( dbSeek('WF4_HRINI') ) )
	   	RecLock('SX3', .F.) 
	   		SX3->X3_ORDEM := '06'
		SX3->(msUnLock())
	endif   
		
	if ( SX3->( dbSeek('WF4_HRFIM') ) )
		RecLock('SX3', .F.) 
	   		SX3->X3_ORDEM := '07'
	   	SX3->(msUnLock())
	EndIf
		
	if ( SX3->( dbSeek('WF4_NDIAS') ) )
		RecLock('SX3', .F.) 
	   		SX3->X3_ORDEM := '08'
		SX3->(msUnLock())	
	endif                 
Return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuTrigger
Atualiza a chamada do gatilho no campo
	
@author    Marcia Junko
@version   P11
@since     06/08/2013
/*/
//-------------------------------------------------------------------------------------
Static Function AtuTrigger()	      
	if ( SX3->( dbSeek('WF4_DTINI') ) )
		if SX3->X3_TRIGGER != "S"
		   	RecLock('SX3', .F.) 
			   	SX3->X3_TRIGGER := 'S'
			SX3->(msUnLock())
		EndIf
	endif   
Return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuOthField
Atualiza o conteúdo de outros campos do SX3

@author    Marcia Junko
@version   P11
@since     06/08/2013
/*/
//-------------------------------------------------------------------------------------
Static Function AtuOthField()	      
	if ( SX3->( dbSeek('WF7_TCONEX') ) )
		if SX3->X3_PICTURE != "9"
		   	RecLock('SX3', .F.) 
			   	SX3->X3_PICTURE := '9'
			SX3->(msUnLock())
		EndIf
	endif   
Return
         
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuGatilho
Atualiza os gatilhos WF4_DTFIM e WF4_NDIAS para calcular corretamente o numero de dias
a ser utilizado no email substituto


@author    4828 - Pedro Imai Gomes
@version   P10
@since     15/09/2011
/*/
//------------------------------------------------------------------------------------- 
Static Function AtuGatilho()	      
	if ( SX7->( dbSeek('WF4_DTFIM') ) )
		RecLock('SX7', .F.) 
		   	SX7->X7_REGRA := 'M->WF4_DTFIM - M->WF4_DTINI + 1'
	   	SX7->(msUnLock())
	endif   
	
	if ( SX7->( dbSeek('WF4_NDIAS') ) )
		RecLock('SX7', .F.) 
			SX7->X7_REGRA := 'M->WF4_DTINI + M->WF4_NDIAS - 1'
	   	SX7->(msUnLock())
	endif              
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0Ex
Efetua a abertura do SM0 exclusivo

@author    Sergio Silveira
@version   P10
@since     07/01/2003
/*/
//------------------------------------------------------------------------------------- 
Static Function MyOpenSM0Ex()
	Local lOpen := .F. 
	Local nLoop := 0 
	
	For nLoop := 1 To 20  
		dbUseArea( .T., , "sigamat.emp", "SM0", .F., .F. ) 	
		If !Empty( Select( "SM0" ) ) 
			lOpen := .T. 
			dbSetIndex("sigamat.ind") 
			Exit	
		EndIf
		Sleep( 500 ) 
	Next nLoop
	
	If !lOpen
		Aviso( STR0020, STR0021, {"Ok"}, 2 ) 	//"Atenção!", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
		cTexto += STR0021 + cPulaLin
	EndIf
Return(lOpen)                                                                                                                                    

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getEmp
Retorna a lista de empresas e filiais disponíveis.
/*/
//------------------------------------------------------------------------------------- 
Function getEmp()                        
   	Local aRecnoSM0:={} 
   	Local lOpen
   
	if ( lOpen := MyOpenSM0Ex() )
		//Adiciona as empresas existentes no array aRecnoSM0
		dbSelectArea("SM0")
		SM0->(dbGotop())
		
		While SM0->(!Eof())
			// Só adiciona no aRecnoSM0 se a empresa não estiver no array
	  		If ( Ascan( aRecnoSM0, {|x| x[2] == M0_CODIGO} ) == 0) 
				aAdd(aRecnoSM0,{ .F., SM0->M0_CODIGO, SM0->M0_NOME, SM0->M0_CODFIL} )
			EndIf
			SM0->(dbSkip()) 
		EndDo
     
		dbCloseArea()  
	endif
Return aRecnoSM0
