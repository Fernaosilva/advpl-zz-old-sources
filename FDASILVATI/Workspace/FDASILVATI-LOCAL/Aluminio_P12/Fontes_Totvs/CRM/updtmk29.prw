#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDTMK07.CH"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdTmk29  ³ Autor ³Vendas CRM             ³ Data ³ 11/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas para utilizacao do TeleAtendimento.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MP8                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpdTmk29()


cArqEmp     := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002) //"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0003 //"Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| UpdDB(@lEnd)},STR0004,STR0005,.F.),oMainWnd:End() , STR0006),oMainWnd:End()) //"Processando"###"Aguarde, processando preparação dos arquivos"###"Atualização efetuada!"

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdDB        ºAutor  ³Vendas CRM       º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa as rotina de criacao no dicionario de dados na ordemº±±
±±º          |correta.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdDB(lEnd)                      
Local cFile     :=""									//Nome do arq. de log
Local cMask     := STR0007 								//"Arquivos Texto (*.TXT) |*.txt|" 
Local cTexto    := ''									//Texto a ser gravado no Log
Local nRecno    := 0									//Nr. do registro
Local nI        := 0									//Usada em lacos For...Next
Local nX        := 0									//Usada em lacos For...Next
Local aRecnoSM0 := {}     								//Array com os Recnos da tab. de empresas
Local lOpen     := .F.									//Indica se conseguiu fazer a abertura

ProcRegua(1)
IncProc(STR0008) //"Verificando integridade dos dicionários...."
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
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			nModulo := 13 //SIGATMK
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			
			ProcRegua(8)

			//Cria os campos do arquivo no dicionário
			cTexto += STR0011 + CRLF //"Criando campos da tabela QAD no dicionário de dados"
			UpdSX3() 
			UpdSXA()
			UpdSX7()
			TkUpd29XB()
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen
			
			cTexto := STR0014+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0015 From 3,0 to 340,417 PIXEL //"Atualizacao concluida com sucesso"
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 		

    EndIf
EndIf   
lEnd := .T.     

Return .T.  
                           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Vendas CRM            ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()

Local lOpen := .F.		//Indica se conseguiu fazer a abertura
Local nLoop := 0 		//Usada em lacos For...Next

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
	Aviso( STR0002, STR0016, { "Ok" }, 2 )  //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen )    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX3       ºAutor  ³Vendas CRM       º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os campos das tabelas no dicionario de dados.          º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSX3()
Local aSX3   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX3	 := .F.
Local cAlias := '' 
Local nX       		 := 0	            // Contador para laco
Local cUsadoKey		 := ""				// String que servira para cadastrar um campo como "USADO" em campos chave
Local cReservKey	 := ""				// String que servira para cadastrar um campo como "Reservado" em campos chave
Local cUsadoObr		 := ""				// String que servira para cadastrar um campo como "USADO" em campos obrigatorios
Local cReservObr	 := ""				// String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
Local cUsadoOpc		 := ""				// String que servira para cadastrar um campo como "USADO" em campos opcionais
Local cReservOpc	 := ""				// String que servira para cadastrar um campo como "Reservado" em campos opcionais
Local cUsadoNao		 := ""				// String que servira para cadastrar um campo como "USADO" em campos fora de uso
Local cReservNao	 := ""				// String que servira para cadastrar um campo como "Reservado" em campos fora de uso
Local aPHelpSpa		 := {}
Local aPHelpEng		 := {}
Local aPHelpPor		 := {}
Local aNovosCpo		 := {}
Local cOrdem 		 := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a pasta para os campos ja existentes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aNovosCpo := {"ADE_CODREP","ADE_DESREP","ADE_ENTREP","ADE_DESENT","ADE_CHVREP","ADE_DCHREP","ADE_TELREP","ADE_DDDREP"}

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("ADE")

While !Eof() .AND. SX3->X3_ARQUIVO == "ADE"
 	If Upper(SX3->X3_PROPRI) <> "U" .AND. Empty(SX3->X3_FOLDER) .AND. 	aScan(aNovosCpo,AllTrim(SX3->X3_CAMPO)) == 0
		RecLock("SX3",.F.)
		SX3->X3_FOLDER := "1"
		MsUnlock()
	EndIf
	DbSkip()
End

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

If SX3->( dbSeek("A1_COD") ) //Este campo eh chave
	cUsadoKey	:= SX3->X3_USADO
	cReservKey	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_NOME") ) //Este campo eh obrigatorio e permite alterar
	cUsadoObr	:= SX3->X3_USADO
	cReservObr	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_DDI") ) //Este campo eh opcional e permite alterar
	cUsadoOpc	:= SX3->X3_USADO
	cReservOpc	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_FILIAL") ) //Este campo nao eh usado
	cUsadoNao	:= SX3->X3_USADO
	cReservNao	:= SX3->X3_RESERV
EndIf

aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"}

DbSetOrder(1)
Dbseek("ADF")
DbSkip(-1)
cOrdem := SX3->X3_ORDEM

DbSetOrder(2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ADE_CODREP                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ADE_CODREP"))

	cOrdem := Soma1(cOrdem,2)
	
	Aadd(aSX3,{"ADE",;			   			//Arquivo
		cOrdem,;				   			//Ordem
		"ADE_CODREP",;						//Campo
		"C",;								//Tipo
		6,;									//Tamanho
		0,;						   			//Decimal
		"Cont.Repres.",;	   		   		//Titulo
		"Cont.Repres.",;					//Titulo SPA
		"Cont.Repres.",;			   		//Titulo ENG
		"Contato representante",;			//Descricao
		"Contato representante",;			//Descricao SPA
		"Contato representante",;			//Descricao ENG
		"",;					 			//Picture
		"Vazio() .OR. ExistCpo('SU5')",;	//VALID
		cUsadoOpc,;							//USADO
		"",;								//RELACAO
		"TMK002",;				   			//F3
		0,;						  			//NIVEL
		cReservOpc,;						//RESERV
		"",;					  			//CHECK
		"S",;					 			//TRIGGER
		"S",;					 			//PROPRI
		"N",;					 			//BROWSE
		"A",;					 			//VISUAL
		"R",;					 			//CONTEXT
		"",;					 			//OBRIGAT
		"",;					 			//VLDUSER
		"",;					  			//CBOX
		"",;					  			//CBOX SPA
		"",;								//CBOX ENG
		"",;					  			//PICTVAR
		"",;					   			//WHEN
		"",;					   			//INIBRW
		"",;					   			//SXG
		"2"})					   			//FOLDER  						
	
	aPHelpPor := {}
	AAdd(aPHelpPor,"Código do contato que representa este ")
	AAdd(aPHelpPor,"chamado")
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor    
	
	PutHelp("PADE_CODREP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ADE_DESREP                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ADE_DESREP"))

	cOrdem := Soma1(cOrdem,2)
	
	Aadd(aSX3,{"ADE",;			   			//Arquivo
		cOrdem,;				   			//Ordem
		"ADE_DESREP",;						//Campo
		"C",;								//Tipo
		30,;								//Tamanho
		0,;						   			//Decimal
		"Nome Repres.",;	   		   		//Titulo
		"Nome Repres.",;					//Titulo SPA
		"Nome Repres.",;			   		//Titulo ENG
		"Nome do representante",;			//Descricao
		"Nome do representante",;			//Descricao SPA
		"Nome do representante",;			//Descricao ENG
		"",;					 			//Picture
		"",;								//VALID
		cUsadoOpc,;							//USADO
		"IF(!INCLUI,POSICIONE('SU5',1,XFILIAL('SU5')+ADE->ADE_CODREP,'U5_CONTAT'),'')",; //RELACAO
		"",;					   			//F3
		0,;						  			//NIVEL
		cReservOpc,;						//RESERV
		"",;					  			//CHECK
		"",;					 			//TRIGGER
		"S",;					 			//PROPRI
		"N",;					 			//BROWSE
		"V",;					 			//VISUAL
		"V",;					 			//CONTEXT
		"",;					 			//OBRIGAT
		"",;					 			//VLDUSER
		"",;					  			//CBOX
		"",;					  			//CBOX SPA
		"",;								//CBOX ENG
		"",;					  			//PICTVAR
		"",;					   			//WHEN
		"POSICIONE('SU5',1,XFILIAL('SU5')+ADE->ADE_CODREP,'U5_CONTAT')",; 			//INIBRW
		"",;					   			//SXG
		"2"})					   			//FOLDER         
		
	aPHelpPor := {}
	AAdd(aPHelpPor,"Nome do contato que representa este ")
	AAdd(aPHelpPor,"chamado")
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor    
	
	PutHelp("PADE_DESREP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ADE_ENTREP                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ADE_ENTREP"))
	
	cOrdem := Soma1(cOrdem,2)
	
	Aadd(aSX3,{"ADE",;			   			//Arquivo
		cOrdem,;				   			//Ordem
		"ADE_ENTREP",;						//Campo
		"C",;								//Tipo
		3,;									//Tamanho
		0,;						   			//Decimal
		"Ent.Repres.",;	   			   		//Titulo
		"Ent.Repres.",;						//Titulo SPA
		"Ent.Repres.",;				   		//Titulo ENG
		"Entidade representante",;			//Descricao
		"Entidade representante",;			//Descricao SPA
		"Entidade representante",;			//Descricao ENG
		"",;					 			//Picture
		"",;								//VALID
		cUsadoOpc,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		0,;						  			//NIVEL
		cReservOpc,;						//RESERV
		"",;					  			//CHECK
		"S",;					 			//TRIGGER
		"S",;					 			//PROPRI
		"N",;					 			//BROWSE
		"V",;					 			//VISUAL
		"R",;					 			//CONTEXT
		"",;					 			//OBRIGAT
		"",;					 			//VLDUSER
		"",;					  			//CBOX
		"",;					  			//CBOX SPA
		"",;								//CBOX ENG
		"",;					  			//PICTVAR
		"",;					   			//WHEN
		"",;					   			//INIBRW
		"",;					   			//SXG
		"2"})					   			//FOLDER  						
	
	aPHelpPor := {}
	AAdd(aPHelpPor,"Entidade do contato responsável por este")
	AAdd(aPHelpPor,"chamado")
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor    
	
	PutHelp("PADE_ENTREP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ADE_DESENT                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If !SX3->(DbSeek("ADE_DESENT"))

	cOrdem := Soma1(cOrdem,2)
	
	Aadd(aSX3,{"ADE",;			   			//Arquivo
		cOrdem,;				   			//Ordem
		"ADE_DESENT",;						//Campo
		"C",;								//Tipo
		30,;								//Tamanho
		0,;						   			//Decimal
		"Nome Ent.Rep",;	   		   		//Titulo
		"Nome Ent.Rep",;					//Titulo SPA
		"Nome Ent.Rep",;			   		//Titulo ENG
		"Nome do representante",;			//Descricao
		"Nome do representante",;			//Descricao SPA
		"Nome do representante",;			//Descricao ENG
		"",;					 			//Picture
		"",;								//VALID
		cUsadoOpc,;							//USADO
		"IIF(!INCLUI,POSICIONE('SX2',1,M->ADE_ENTREP,'X2NOME()'), '')",; //RELACAO
		"",;					   			//F3
		0,;						  			//NIVEL
		cReservOpc,;						//RESERV
		"",;					  			//CHECK
		"",;					 			//TRIGGER
		"S",;					 			//PROPRI
		"N",;					 			//BROWSE
		"V",;					 			//VISUAL
		"V",;					 			//CONTEXT
		"",;					 			//OBRIGAT
		"",;					 			//VLDUSER
		"",;					  			//CBOX
		"",;					  			//CBOX SPA
		"",;								//CBOX ENG
		"",;					  			//PICTVAR
		"",;					   			//WHEN
		"POSICIONE('SX2',1,ADE->ADE_ENTREP,'X2NOME()')",;	  			//INIBRW
		"",;					   			//SXG
		"2"})								//FOLDER
		
	aPHelpPor := {}
	AAdd(aPHelpPor,"Nome da entidade do contato responsável")
	AAdd(aPHelpPor,"por este chamado")
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor    
	
	PutHelp("PADE_DESENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ADE_CHVREP                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ADE_CHVREP"))

	cOrdem := Soma1(cOrdem,2)
	
	Aadd(aSX3,{"ADE",;			   			//Arquivo
		cOrdem,;				   			//Ordem
		"ADE_CHVREP",;						//Campo
		"C",;								//Tipo
		25,;								//Tamanho
		0,;						   			//Decimal
		"Cod.Ent.Rep.",;	   		   		//Titulo
		"Cod.Ent.Rep.",;					//Titulo SPA
		"Cod.Ent.Rep.",;			   		//Titulo ENG
		"Codigo Entidade Rep.",;			//Descricao
		"Codigo Entidade Rep.",;			//Descricao SPA
		"Codigo Entidade Rep.",;			//Descricao ENG
		"",;					 			//Picture
		"",;								//VALID
		cUsadoOpc,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		0,;						  			//NIVEL
		cReservOpc,;						//RESERV
		"",;					  			//CHECK
		"S",;					 			//TRIGGER
		"S",;					 			//PROPRI
		"N",;					 			//BROWSE
		"V",;					 			//VISUAL
		"R",;					 			//CONTEXT
		"",;					 			//OBRIGAT
		"",;					 			//VLDUSER
		"",;					  			//CBOX
		"",;					  			//CBOX SPA
		"",;								//CBOX ENG
		"",;					  			//PICTVAR
		"",;					   			//WHEN
		"",;					  			//INIBRW
		"",;					   			//SXG
		"2"}) 								//FOLDER

	aPHelpPor := {}
	AAdd(aPHelpPor,"Código da entidade do contato")
	AAdd(aPHelpPor,"responsável por este chamado")
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor    
	
	PutHelp("PADE_CHVREP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		

EndIf
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ADE_DCHREP                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ADE_DCHREP"))

	cOrdem := Soma1(cOrdem,2)
	
	Aadd(aSX3,{"ADE",;			   			//Arquivo
		cOrdem,;				   			//Ordem
		"ADE_DCHREP",;						//Campo
		"C",;								//Tipo
		40,;								//Tamanho
		0,;						   			//Decimal
		"Nome Rep.",;		   		   		//Titulo
		"Nome Rep.",;						//Titulo SPA
		"Nome Rep.",;			   			//Titulo ENG
		"Nome Entidade Rep.",;				//Descricao
		"Nome Entidade Rep.",;				//Descricao SPA
		"Nome Entidade Rep.",;				//Descricao ENG
		"",;					 			//Picture
		"",;								//VALID
		cUsadoOpc,;							//USADO
		"IIF(!INCLUI,TKENTIDADE(M->ADE_ENTREP,ADE->ADE_CHVREP,1),'')",;	//RELACAO
		"",;					   			//F3
		0,;						  			//NIVEL
		cReservOpc,;						//RESERV
		"",;					  			//CHECK
		"",;					 			//TRIGGER
		"S",;					 			//PROPRI
		"N",;					 			//BROWSE
		"V",;					 			//VISUAL
		"V",;					 			//CONTEXT
		"",;					 			//OBRIGAT
		"",;					 			//VLDUSER
		"",;					  			//CBOX
		"",;					  			//CBOX SPA
		"",;								//CBOX ENG
		"",;					  			//PICTVAR
		"",;					   			//WHEN
		"TKENTIDADE(ADE->ADE_ENTREP,ADE->ADE_CHVREP,1)",;		//INIBRW
		"",;					   			//SXG
		"2"})								//Folder 

	aPHelpPor := {}
	AAdd(aPHelpPor,"Nome da entidade do contato responsável")
	AAdd(aPHelpPor,"por este chamado")
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor    
	
	PutHelp("PADE_DCHREP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ADE_DDDREP                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ADE_DDDREP"))

	cOrdem := Soma1(cOrdem,2)
	
	Aadd(aSX3,{"ADE",;			   			//Arquivo
		cOrdem,;					   			//Ordem
		"ADE_DDDREP",;						//Campo
		"C",;								//Tipo
		2,;									//Tamanho
		0,;						   			//Decimal
		"DDD Repres.",;	   			   		//Titulo
		"DDD Repres.",;						//Titulo SPA
		"DDD Repres.",;				   		//Titulo ENG
		"DDD do representante",;			//Descricao
		"DDD do representante",;			//Descricao SPA
		"DDD do representante",;			//Descricao ENG
		"@R 99",;				 			//Picture
		"",;								//VALID
		cUsadoOpc,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		0,;						  			//NIVEL
		cReservOpc,;						//RESERV
		"",;					  			//CHECK
		"",;					 			//TRIGGER
		"S",;					 			//PROPRI
		"N",;					 			//BROWSE
		"A",;					 			//VISUAL
		"R",;					 			//CONTEXT
		"",;					 			//OBRIGAT
		"",;					 			//VLDUSER
		"",;					  			//CBOX
		"",;					  			//CBOX SPA
		"",;								//CBOX ENG
		"",;					  			//PICTVAR
		"",;					   			//WHEN
		"",;					   			//INIBRW
		"",;					   			//SXG
		"2"})					   			//FOLDER  						
	
	aPHelpPor := {}
	AAdd(aPHelpPor,"DDD do contato responsável por este")
	AAdd(aPHelpPor,"chamado")
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor    
	
	PutHelp("PADE_DDDREP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ADE_TELREP                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ADE_TELREP"))

	cOrdem := Soma1(cOrdem,2)
	
	Aadd(aSX3,{"ADE",;			   			//Arquivo
		cOrdem,;					   		//Ordem
		"ADE_TELREP",;						//Campo
		"C",;								//Tipo
		8,;									//Tamanho
		0,;						   			//Decimal
		"Tel.Repres.",;	   			   		//Titulo
		"Tel Repres.",;						//Titulo SPA
		"Tel Repres.",;				   		//Titulo ENG
		"Telefone do representante",;		//Descricao
		"Telefone do representante",;		//Descricao SPA
		"Telefone do representante",;		//Descricao ENG
		"@R 9999-9999",;		 			//Picture
		"",;								//VALID
		cUsadoOpc,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		0,;						  			//NIVEL
		cReservOpc,;						//RESERV
		"",;					  			//CHECK
		"",;					 			//TRIGGER
		"S",;					 			//PROPRI
		"N",;					 			//BROWSE
		"A",;					 			//VISUAL
		"R",;					 			//CONTEXT
		"",;					 			//OBRIGAT
		"",;					 			//VLDUSER
		"",;					  			//CBOX
		"",;					  			//CBOX SPA
		"",;								//CBOX ENG
		"",;					  			//PICTVAR
		"",;					   			//WHEN
		"",;					   			//INIBRW
		"",;					   			//SXG
		"2"})					   			//FOLDER  						

	aPHelpPor := {}
	AAdd(aPHelpPor,"Telefone do contato responsável por este")
	AAdd(aPHelpPor,"chamado")
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor    
	
	PutHelp("PADE_TELREP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				if aScan(aArqUpd, aSX3[i,1] ) == 0
					aAdd(aArqUpd,aSX3[i,1])
				endif				
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0018)//"Atualizando Dicionario de Dados..."
		EndIf
	EndIf
Next i    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a estrutura do banco de dados, conforme o dicionário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)
	IncProc( dtoc( Date() )+" "+Time()+" "+STR0019+aArqUpd[nX])//"Inicio Atualizando Estruturas "
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf
	X31UpdTable(aArqUpd[nx])
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(STR0002,STR0020+ aArqUpd[nx] + STR0021,{STR0022},2)//"Ocorreu um erro desconhecido durante a atualizacao da tabela : " ## ". Verifique a integridade do dicionario e da tabela." ## "Continuar"
	EndIf
	IncProc( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
	Conout( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
Next nX       
   

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX7       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os Gatilhos da base de dados.                          º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSx7()
Local aSXI 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"X7_CAMPO",	"X7_SEQUENC", 	"X7_REGRA", 	"X7_CDOMIN",; 	//Estrutura do SXA
					"X7_TIPO",	"X7_SEEK",	"X7_ALIAS",	"X7_ORDEM",;
					"X7_CHAVE", "X7_CONDIC", "X7_PROPRI"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens
Local nCols																		//Colunas
			
AAdd(aSXI,{	"ADE_CODREP",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SU5',1,XFILIAL('SU5')+M->ADE_CODREP, 'U5_CONTAT')",; 	//"X7_REGRA" 	
			"ADE_DESREP",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"			
			
AAdd(aSXI,{	"ADE_ENTREP",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SX2',1,M->ADE_ENTREP,'X2NOME()')",; 	//"X7_REGRA" 	
			"ADE_DESENT",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"			
		
			
AAdd(aSXI,{	"ADE_CHVREP",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"TKENTIDADE(M->ADE_ENTREP,M->ADE_CHVREP,1)",; 	//"X7_REGRA" 	
			"ADE_DCHREP",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"	
			
dbSelectArea("SX7")
dbSetOrder(1)
nItens := Len(aSXI)
For nCount := 1 To nItens  
	If !dbSeek(aSXI[nCount][1] + Space(10-Len(aSXI[nCount][1])) + aSXI[nCount][2])
		RecLock("SX7",.T.)
		For nCols:=1 To Len(aSXI[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXI[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount 

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSXA       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os folders no dicionario de dados.                     º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSXA()
Local aSXA 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"XA_ALIAS",		"XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA",; 	//Estrutura do SXA
					"XA_DESCENG", 	"XA_PROPRI"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens do SXA
Local nCols																		//Colunas do SXA

AAdd(aSXA,{	"ADE",; 		//XA_ALIAS
			"1",;			//XA_ORDEM
			"Chamado",;		//XA_DESCRIC
			"Chamado",;		//XA_DESCSPA
			"Chamado",;		//XA_DESCENG
			"S"})			//XA_PROPRI

AAdd(aSXA,{	"ADE",; 		//XA_ALIAS
			"2",;			//XA_ORDEM
			"Responsavel",;	//XA_DESCRIC
			"Responsavel",;	//XA_DESCSPA
			"Responsavel",;	//XA_DESCENG
			"S"})			//XA_PROPRI
                    
dbSelectArea("SXA")
dbSetOrder(1)
nItens := Len(aSXA)
For nCount := 1 To nItens  
	If !dbSeek(aSXA[nCount][1] + aSXA[nCount][2])
		RecLock("SXA",.T.)
		For nCols:=1 To Len(aSXA[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXA[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDTMK29  ºAutor  ³Microsiga           º Data ³  05/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TkUpd29XB()
Local aSXB 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"XB_ALIAS",		"XB_TIPO", "XB_SEQ", "XB_COLUNA",; 	//Estrutura do SXA
					"XB_DESCRI", 	"XB_DESCSPA", 	"XB_DESCENG", 	"XB_CONTEM"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens do SXA
Local nCols																		//Colunas do SXA


aAdd(aSXB,{ "TMK017",;//"XB_ALIAS"
			"1",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"RE",;//"XB_COLUNA"
			"Selecao de Entidades",;//"XB_DESCRI"
			"Selecao de Entidades",;//"XB_DESCSPA"
			"Selecao de Entidades",;//"XB_DESCENG"
			"SU0"})//"XB_CONTEM"  

aAdd(aSXB,{ "TMK017",;//"XB_ALIAS"
			"2",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"01",;//"XB_COLUNA"
			"",;//"XB_DESCRI"
			"",;//"XB_DESCSPA"
			"",;//"XB_DESCENG"
			"Tk503AEnt()"})//"XB_CONTEM"  			

aAdd(aSXB,{ "TMK017",;//"XB_ALIAS"
			"5",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"",;//"XB_COLUNA"
			"",;//"XB_DESCRI"
			"",;//"XB_DESCSPA"
			"",;//"XB_DESCENG"
			"SU5->U5_CODCONT"})//"XB_CONTEM" 


dbSelectArea("SXB")
dbSetOrder(1)     //XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA
nItens := Len(aSXB)
For nCount := 1 To nItens  
	If !dbSeek(aSXB[nCount][1]+ Space(6-Len(aSXB[nCount][1])) + aSXB[nCount][2] + aSXB[nCount][3] + aSXB[nCount][4])
		RecLock("SXB",.T.)
		For nCols:=1 To Len(aSXB[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXB[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

Return Nil 