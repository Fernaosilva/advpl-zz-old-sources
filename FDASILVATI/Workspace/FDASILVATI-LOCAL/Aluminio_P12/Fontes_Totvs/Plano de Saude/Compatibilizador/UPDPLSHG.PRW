#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} UPDPLSHA
Funcao de processamento da gravacao dos arquivos
@author Lucas Nonato
@since 26/07/2016
@version P11
/*/
//-------------------------------------------------------------------
User Function UPDPLSHG()
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.

Private nModulo   := 33 // modulo SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := ""
Private cFNC      := "TVILYR / Ticket: 409028" 
Private cRef      := "TISS 3.03.01"
Private cRef1     := ""
Private cAlias    := ''

Set Delete On

//-------------------------------------------------------------------
//  Monta texto para janela de processamento                                    
//-------------------------------------------------------------------
aadd(aSays,STR0002)				//"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)				//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   Chamado: " + cFnc)
aadd(aSays,STR0004 + cRef)		//"   Referência: "
aadd(aSays,cRef1)
aadd(aSays,STR0005)   			//"Atenção: efetuar backup dos dicionários e do banco de dados previamente "

//-------------------------------------------------------------------
//  Monta botoes para janela de processamento                                   
//-------------------------------------------------------------------
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//-------------------------------------------------------------------
//  Exibe janela de processamento                                               
//-------------------------------------------------------------------
FormBatch( cCadastro , aSays , aButtons ,, 230 )

//-------------------------------------------------------------------
//  Processa                                                                    
//-------------------------------------------------------------------
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {"Sim","Não"}) == 1
          Processa( {|| UpdEmp( aRecnoSM0 , lOpen ) } , STR0008 , STR0009 , .F. ) //"Processando", "Aguarde , processando preparação dos arquivos"
    Endif
Endif

Return()
//-------------------------------------------------------------------
/*/{Protheus.doc} PLSProc
Funcao de processamento da gravacao dos arquivos
@author Lucas Nonato
@since 26/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function PLSProc( lEnd , aRecnoSM0 , lOpen )

Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local lSel      := .T.
Local cCodigo:= ""
	
ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
ProcessMessage()

If lOpen

	lSel:=.F.

	For nI := 1 To Len(aRecnoSM0)
	
		DbSelectArea("SM0")
  		DbGotop()
 		SM0->(dbGoto(aRecnoSM0[nI,9]))
		 			
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		Endif 
		lSel:=.T.   
		
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
 		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)
		cTexto += "Grupo Empresa: " + aRecnoSM0[nI][2] + CHR(13) + CHR(10)
		
		ProcRegua(8)
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()  
       
       	    			
		cTexto += PlsAtuSX3() 
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)      
	      
		
		cTexto += FSAtuSXB()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)
		cCodigo := SM0->M0_CODIGO
		__SetX31Mode(.F.)
		
		For nX := 1 To Len(aArqUpd)
		
			IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
			
			ProcessMessage()
			
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			
			X31UpdTable(aArqUpd[nx])
			
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atenção!", "Ocorreu um erro desconhecido durante a atualização da tabela: "+ aArqUpd[nx] + ". Verifique a integridade do dicionário e da tabela.",{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "+aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
			
			dbSelectArea(aArqUpd[nx])
	  
		Next nX

		RpcClearEnv()
		
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
		
	Next nI 
	   
	If lOpen
	
		cTexto := "Log da atualização "+CHR(13)+CHR(10)+cTexto 
		
		if !lSel 
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		
		DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 3,0 to 340,417 PIXEL
		
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		
		oMemo:bRClicked := {||AllwaysTrue() } 
		
		oMemo:oFont:=oFont
		
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
	
EndIf
		
Return(.T.)
//-------------------------------------------------------------------
/*/{Protheus.doc} PlsAtuSX3
Atualiza SX3
@author Lucas Nonato
@since 26/07/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function PlsAtuSX3()
Local aSX3           := {}
Local ni              := 0
Local nj              := 0
Local lSX3	         := .F.
Local cTexto         := ""
Local cUsado         := ""
Local cUsFil   		:= ""
Local nNivFil			:= 1
Local cReserv        := ""   
Local nNivel         := 0
Local cResfil			:= ""
Local cAlias         := ""   
Local cOrdem         := ""
Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME",;
                   "X3_IDXSRV","X3_ORTOGRA" ,"X3_IDXFLD"}     

//-------------------------------------------------------------------
//  Usado, Reservado e Nivel                                                   
//-------------------------------------------------------------------                       
DbSelectarea("SX3")
SX3->(DbSetOrder(2))
// Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("BA1_CODEMP")) // Este campo nao eh obrigatorio e permite alterar
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := "þA"//SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_NIVEL"  $ SX3->(FieldName(nI))
			nNivel  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf    

If SX3->(MsSeek("BA1_FILIAL")) // campo filial
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cResfil := "†A" //SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_NIVEL"  $ SX3->(FieldName(nI))
			nNivFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf  

SX3->(DbSetOrder(1))	
SX3->(MsSeek("B4A"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B4A"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf      
  
//-------------------------------------------------------------------
//  Campos B4A                                                                 
//-------------------------------------------------------------------
aAdd(aSX3,{	"B4A",;						// Arquivo
			cOrdem,;							// Ordem
			"B4A_TUMOR",;					// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Tumor",;		     	    		// Titulo
			"",; 								// Titulo SPA
			"",; 			 			// Titulo ENG
			"Tumor",;	 	    	    		// Descricao
			"",;						    // Descricao SPA
			"",; 	   			 	    // Descricao ENG
			"@!",;        					// Picture           			
			"PLSA09Aprt(.t.)[2]",;				// Valid
			cUsado,;							// Usado
			' ',;                           // Relacao
			"PLSTUM",;    					// F3
			nNivel,;		 				   	// Nivel
	   		'ƒ€',;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"S",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD  
			{"Conforme tabela de domínio nº 67 TISS"}})	// HELP 
    cTexto += 'Foi incluído o campo "B4A_TUMOR" com sucesso' + CHR(13) + CHR(10)     


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4A",;						// Arquivo
			cOrdem,;							// Ordem
			"B4A_NODULO",;					// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Nodulo",;		     	 			// Titulo
			"",; 								// Titulo SPA
			"",; 				 				// Titulo ENG
			"Nodulo",;	 						// Descricao
			"",;								// Descricao SPA
			"",; 								// Descricao ENG
			"@!",;        					// Picture           			
			"PLSA09Aprt(.t.)[2]",; 				// Valid
			cUsado,;							// Usado
			' ',;								// Relacao
			"PLSNOD",; 						// F3
			nNivel,;		 				   	// Nivel
	   		'ƒ€',;	   	 						// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"S",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD  
			{"Conforme tabela de domínio nº 66 TISS"}})	// HELP 
    cTexto += 'Foi incluído o campo "B4A_NODULO" com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4A",;						  	// Arquivo
			cOrdem,;								// Ordem
			"B4A_METAST",;					    // Campo
			"C",;									// Tipo
			 1,;									// Tamanho
			 0,;									// Decimal
			"Metástase",;		     	 		// Titulo
			"",; 								// Titulo SPA
			"",; 				 				// Titulo ENG
			"Metástase",;	 					// Descricao
			"",;								// Descricao SPA
			"",; 								// Descricao ENG
			"@!",;        					// Picture           			
			"PLSA09Aprt(.t.)[2]",; 				// Valid
			cUsado,;							// Usado
			' ',;								// Relacao
			"PLSMET",; 					  		// F3
			nNivel,;		 				   	// Nivel
	   		'ƒ€',;	   	 						// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"S",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Conforme tabela de domínio nº 65 TISS"}})	// HELP 
    cTexto += 'Foi incluído o campo "B4A_METASTA" com sucesso' + CHR(13) + CHR(10)
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4A",;						// Arquivo
			cOrdem,;							// Ordem
			"B4A_DCICAT",;					// Campo
			"N",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Nro.Cicl.Atu",;				    // Titulo
			"",; 								// Titulo SPA
			"",; 				 				// Titulo ENG
			"Nro.Cicl.Atu",;					// Descricao
			"",;								// Descricao SPA
			"",; 	   							// Descricao ENG
			"@E 999",;        				// Picture           			
			'',;								// Valid
			cUsado,;							// Usado
			' ',;								// Relacao
			"",; 						// F3
			nNivel,;		 				   	// Nivel
	   		'ƒ€',;	   	 						// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"S",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Quantidade de dias do ciclo atual"}})	// HELP 
cTexto += 'Foi incluído o campo "B4A_DCICAT" com sucesso' + CHR(13) + CHR(10)  



//-------------------------------------------------------------------
//  Campos B4C                                                                 
//-------------------------------------------------------------------

SX3->(DbSetOrder(1))	
SX3->(MsSeek("B4C"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B4C"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf   

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B4C",;						// Arquivo
			cOrdem,;							// Ordem
			"B4C_UNMED",;					// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Un.Medida",;				    // Titulo
			"",; 					// Titulo SPA
			"",; 				 	// Titulo ENG
			"Un.Medida",;					// Descricao
			"",;					// Descricao SPA
			"",; 	   				// Descricao ENG
			"@!",;        					// Picture           			
			'PLSA09Aprt(.t.)[2]',;				// Valid
			cUsado,;							// Usado
			' ',;								// Relacao
			"PLSUMT",; 						  		// F3
			nNivel,;		 				   	// Nivel
	   		'ƒ€',;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"A",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"S",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Conforme tabela de domínio nº 60 TISS"}})	// HELP 
cTexto += 'Foi incluído o campo "B4C_UNMED" com sucesso' + CHR(13) + CHR(10)  


    


ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
For nI:= 1 To Len(aSX3)
		
	If !Empty(aSX3[nI][1])
		If !dbSeek(aSX3[nI,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf
		lSX3	:= .T.
		If !(aSX3[nI,1]$cAlias)
			cAlias += CHR(13)+CHR(10)+aSX3[nI,1]+CHR(13)+CHR(10)                                            
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 40
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,40],aSX3[nI,40],aSX3[nI,40],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...") 
	EndIf
next nI         

Return(cTexto)       

//-------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0Ex
Efetua a abertura do SM0 exclusivo
@author Lucas Nonato
@since 26/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function MyOpenSM0Ex()
LOCAL lOpen 	:= .F. 
LOCAL nLoop 	:= 0       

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
	Aviso("Atenção !", "Não foi possível a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf            

Return( lOpen )
 
//-------------------------------------------------------------------
/*/{Protheus.doc} UpdEmp
Trata Empresa. Verifica as Empresas para Atualizar
@author Lucas Nonato
@since 26/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function UpdEmp( aRecnoSM0 , lOpen )
		
Local cVar		:= Nil
Local oDlg		:= Nil
Local cTitulo	:= "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark		:= .F.
Local oOk		:= LoadBitmap( GetResources() , "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo		:= LoadBitmap( GetResources() , "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk		:= Nil
Local bCode		:= {|| oDlg:End() , Processa( {|lEnd| PLSProc( @lEnd , aRecnoSM0 , lOpen ) } , STR0008 , STR0009 , .F. ) }
Local nI		:=0
Local aRecSM0	:={}

Private lChk	:= .F.
Private oLbx	:= Nil


If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
		
	aRecSM0:=FWLoadSM0()		

	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI 

	If Len( aRecnoSM0 ) == 0
   		Aviso( cTitulo, "Não existem bancos a consultar...", {"Ok"} )
	   	Return()
	Endif

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
	@ 10,10	LISTBOX oLbx VAR cVar FIELDS HEADER " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" SIZE 430,095 OF oDlg PIXEL ;
			ON dblClick( aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1] , oLbx:Refresh() )

	oLbx:SetArray( aRecnoSM0 )
	oLbx:bLine := {|| {Iif(	aRecnoSM0[oLbx:nAt,1],oOk,oNo)			,;
    	                   	aRecnoSM0[oLbx:nAt,2]					,;
        	               	aRecnoSM0[oLbx:nAt,3]					,;
            	           	aRecnoSM0[oLbx:nAt,4]					,;
                	       	aRecnoSM0[oLbx:nAt,5]					,;
                    	   		aRecnoSM0[oLbx:nAt,6]					,;
	                       	aRecnoSM0[oLbx:nAt,7]					,;
    	                   	aRecnoSM0[oLbx:nAt,8]					,;
        	               	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))	}}
     
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ON CLICK( aEval( aRecnoSM0 , {|x| x[1] := lChk } ) , oLbx:Refresh() )
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTER
	
Endif 

Return()      

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Consultas Padrao

@author TOTVS Protheus
@since  13/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cTexto	:= ""

aEstrut := { "XB_ALIAS"  , "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI" , "XB_DESCSPA", "XB_DESCENG", ;
             "XB_WCONTEM", "XB_CONTEM" }


//
// Consulta PLSTUM
//
aAdd( aSXB, { ;
	'PLSTUM'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tumor Term TISS 67'													, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSTUM'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial+codtab+termo '												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSTUM'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod Termo           '												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ_CDTERM'															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'PLSTUM'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Desc. Termo         '												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ_DESTER'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSTUM'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ->BTQ_CDTERM'														} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'PLSTUM'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ_CODTAB = "67" '														} ) //XB_CONTEM
	

//
// Consulta PLSNOD
//
aAdd( aSXB, { ;
	'PLSNOD'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Nodulo Term TISS 66'												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSNOD'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial+codtab+termo '												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSNOD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod Termo           '												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ_CDTERM'															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'PLSNOD'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Desc. Termo         '												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ_DESTER'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSNOD'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ->BTQ_CDTERM'														} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'PLSNOD'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ_CODTAB = "66" '														} ) //XB_CONTEM	

//
// Consulta PLSUMT
//
aAdd( aSXB, { ;
	'PLSUMT'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Un Med Term TISS 60'												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSUMT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial+codtab+termo '												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSUMT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod Termo           '												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ_CDTERM'															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'PLSUMT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Desc. Termo         '												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ_DESTER'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSUMT'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ->BTQ_CDTERM'														} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'PLSUMT'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ_CODTAB = "60" '														} ) //XB_CONTEM	


//
// Consulta PLSNOD
//
aAdd( aSXB, { ;
	'PLSMET'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Metastase Term TISS 65'												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSMET'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial+codtab+termo '												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSMET'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod Termo           '												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ_CDTERM'															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'PLSMET'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Desc. Termo         '												, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ_DESTER'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSMET'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ->BTQ_CDTERM'														} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'PLSMET'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'BTQ_CODTAB = "65" '														} ) //XB_CONTEM	

	
//
// Atualizando dicionario
//

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
			EndIf

			RecLock( "SXB", .T. )

			For nJ := 1 To Len( aSXB[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				EndIf
			Next nJ

			dbCommit()
			MsUnLock()

		Else

			//
			// Verifica todos os campos
			//
			For nJ := 1 To Len( aSXB[nI] )

				//
				// Se o campo estiver diferente da estrutura
				//
				If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
					!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
					 StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )

					RecLock( "SXB", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
					dbCommit()
					MsUnLock()

					If !( aSXB[nI][1] $ cAlias )
						cAlias += aSXB[nI][1] + "/"
					EndIf

				EndIf

			Next

		EndIf

	EndIf

Next nI

Return cTexto  