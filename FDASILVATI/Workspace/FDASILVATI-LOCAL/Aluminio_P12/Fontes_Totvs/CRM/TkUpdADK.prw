#INCLUDE "Protheus.ch"
#INCLUDE "TkUpdAdk.ch"

#define X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo 
#define X3_USADO_CPOESPEC 	"€€€€€€€€€€€€€€ "		//Campo especial (MSBLQL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TmkUpdADK ³ Autor ³ Vendas Clientes       ³ Data ³ 19/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao da tabela ADK: Cadastro de unidades de negocio.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Protheus 10                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function TKUpdADK(lTelaConf)

Local lAtualiza	:= .F.
Local lShowLog	:= .T.

cArqEmp     := "SIGAMAT.EMP"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	:= {}
PRIVATE aREOPEN	:= {}
PRIVATE oMainWnd
Private oText

Default lTelaConf := .T.

//Testa se a base deve ser atualizada
lAtualiza 	:= !lTelaConf .OR. (lTelaConf .AND. MsgYesNo(STR0001,STR0002))//"Deseja efetuar a atualização do Dicionário, para criar a tabela de cadastro de unidades(ADK)? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atencao"
lShowLog	:= lTelaConf

Set Dele On

If lAtualiza
	MsgMeter( { | oMeter, oText, oDlg, lEnd | UpdDB( oMeter, oText, oDlg,lShowLog ) }, STR0003, STR0004) //"Processando"###"Aguarde, processando preparação dos arquivos"
EndIf

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdDB        ºAutor  ³Vendas Clientes  º Data ³  21/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa as rotina de criacao no dicionario de dados na ordemº±±
±±º          |correta.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdDB(oMeter, oText, oDlg,lShowLog )

Local cFile     := ""									//Nome do arq. de log
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|" 
Local cTexto    := ''									//Texto a ser gravado no Log
Local nRecno    := 0									//Nr. do registro
Local nI        := 0									//Usada em lacos For...Next
Local nX        := 0									//Usada em lacos For...Next
Local aRecnoSM0 := {}     								//Array com os Recnos da tab. de empresas
Local lOpen     := .F.									//Indica se conseguiu fazer a abertura

oMeter:nTotal := 5

IncMeter(oMeter,oText,STR0005)//"Verificando integridade dos dicionários..."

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
			cTexto += STR0006 + SM0->M0_CODIGO+" "+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//"Criando índices da tabela ADK no dicionário de dados"
			cTexto += STR0007 + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0007)
			UpdSIX()
			//"Criando tabela ADK no dicionário de tabelas"
			cTexto += STR0008 + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0008)
			UpdSX2()
			//Cria os campos do arquivo no dicionário
			//"Criando campos das tabelas ADK"
			cTexto += STR0009 +CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0009)
			UpdSX3()

			//Cria SXB para a tabela ADK
			UpdSXB()
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen .AND. lShowLog
			
			cTexto := STR0010+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0011 From 3,0 to 340,417 PIXEL //"Atualizacao concluida com sucesso"
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 		

    EndIf
EndIf   


Return .T.  
                           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Protheus 10                                                º±±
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
	Aviso( STR0002, STR0012, { "Ok" }, 2 ) //"Atencao"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX3       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os campos das tabelas no dicionario de dados.          º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSX3()

Local aSX3  	:= {}
Local aEstrut	:= {}
Local i			:= 0
Local j			:= 0
Local lSX3		:= .F.
Local cAlias 	:= '' 
Local nX        := 0	            //Contador para laco
Local cOrdem	:= ""

aEstrut := {	"X3_ARQUIVO", "X3_ORDEM"	, "X3_CAMPO"	, "X3_TIPO"		,;
				"X3_TAMANHO", "X3_DECIMAL"	, "X3_TITULO"	, "X3_TITSPA"	,;
				"X3_TITENG" , "X3_DESCRIC"	, "X3_DESCSPA"	, "X3_DESCENG"	,;
				"X3_PICTURE", "X3_VALID"	, "X3_USADO"	, "X3_RELACAO"	,;
				"X3_F3"		, "X3_NIVEL"	, "X3_RESERV"	, "X3_CHECK"	,;
				"X3_TRIGGER", "X3_PROPRI"	, "X3_BROWSE"	, "X3_VISUAL"	,;
				"X3_CONTEXT", "X3_OBRIGAT"	, "X3_VLDUSER"	, "X3_CBOX"   	,;
				"X3_CBOXSPA", "X3_CBOXENG"	, "X3_PICTVAR"	, "X3_WHEN"   	,;
				"X3_INIBRW" , "X3_GRPSXG" 	, "X3_FOLDER"	, "X3_PYME"		,;
				"X3_IDXSRV"	, "X3_ORTOGRA"	, "X3_IDXFLD"	}
				
DbSelectArea("SX3")
DbSetOrder(2)

If !SX3->(DbSeek("ADK_FILIAL"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_FILIAL        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;				//Arquivo
		"01",;						//Ordem
		"ADK_FILIAL",;				//Campo
		"C",;						//Tipo
		FWGETTAMFILIAL ,;				//Tamanho
		0,;							//Decimal
		"Filial      ",;			//Titulo
		"Sucursal    ",;			//Titulo SPA
		"Branch      ",;			//Titulo ENG
		"Filial do Sistema",;		//Descricao
		"Sucursal",;				//Descricao SPA
		"Branch of the System",;	//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_NAOUSADO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"€€",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"€",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo ADK_FILIAL
	aPHelpPor := {"Filial do Sistema"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_COD"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_COD          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;			   		//Arquivo
		"02",;					   		//Ordem
		"ADK_COD",;				   		//Campo
		"C",;					   		//Tipo
		6,;						   		//Tamanho
		0,;						   		//Decimal
		STR0017,;				   		//Titulo			//"Codigo"
		STR0017,;	 			  		//Titulo SPA		//"Codigo"
		STR0017,;				  		//Titulo ENG		//"Codigo"
		STR0018,;				  		//Descricao			//"Codigo da unidade"
		STR0018,;	  					//Descricao SPA		//"Codigo da unidade"
		STR0018,;		  				//Descricao ENG		//"Codigo da unidade"
		"@!",;					  		//Picture
		"ExistChav('ADK')",;	   		//VALID
		X3_USADO_NAOALTERA,;	  		//USADO
		"GetSxeNum('ADK','ADK_COD')",;	//RELACAO
		"",;					 		//F3
		0,;						  		//NIVEL
		"‡€",;							//RESERV
		"",;							//CHECK
		"",;					  		//TRIGGER
		"",;					 		//PROPRI
		"S",;					  		//BROWSE
		"A",;							//VISUAL
		"R",;				   			//CONTEXT
		"€",;							//OBRIGAT
		"",;					   		//VLDUSER
		"",;		  			   		//CBOX
		"",;					  		//CBOX SPA
		"",;			 		   		//CBOX ENG
		"",;					   		//PICTVAR
		"",;					   		//WHEN
		"",;					   		//INIBRW
		"",;					   		//SXG
		"",;					  		//FOLDER
		"S",;					  		//PYME
		"N",;					  		//IDXSRV
		"N",;					  		//ORTOGRA
		"N"})					  		//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0018}	//"Codigo da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_NOME"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_NOME         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;				//Arquivo
		"03",;						//Ordem
		"ADK_NOME",;				//Campo
		"C",;						//Tipo
		40,;						//Tamanho
		0,;							//Decimal
		STR0019,;					//Titulo				//"Nome"
		STR0019,;	 				//Titulo SPA			//"Nome"
		STR0019,;					//Titulo ENG			//"Nome"
		STR0020,;					//Descricao				//"Nome da unidade"
		STR0020,;					//Descricao SPA			//"Nome da unidade"
		STR0020,;					//Descricao ENG			//"Nome da unidade"
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"—€",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"S",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"€",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0020}	//"Nome da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_NOME",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_CNPJ"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_CNPJ         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;			 			//Arquivo
		"04",;					 			//Ordem
		"ADK_CNPJ",;						//Campo
		"C",;					  			//Tipo
		14,;								//Tamanho
		0,;						   			//Decimal
		STR0021,;							//Titulo 			//"CNPJ"
		STR0021,;	 			   			//Titulo SPA		//"CNPJ"
		STR0021,;							//Titulo ENG		//"CNPJ"
		STR0022,;		   		   	 		//Descricao			//"CNPJ da unidade"
		STR0022,;		 		 	 		//Descricao SPA		//"CNPJ da unidade"
		STR0022,;		 		  	  		//Descricao ENG		//"CNPJ da unidade"
		"@R 99.999.999/9999-99",;  			//Picture
		"Vazio().Or.(Cgc(M->ADK_CNPJ))",;	//VALID
		X3_USADO_EMUSO,;		 			//USADO
		"",;								//RELACAO
		"",;					 			//F3
		0,;						  			//NIVEL
		"‚À",;					 			//RESERV
		"",;								//CHECK
		"",;					 			//TRIGGER
		"",;								//PROPRI
		"S",;								//BROWSE
		"A",;					 			//VISUAL
		"R",;								//CONTEXT
		"",;					 			//OBRIGAT
		"",;					  			//VLDUSER
		"",;		  			  			//CBOX
		"",;					 			//CBOX SPA
		"",;			 		 			//CBOX ENG
		"",;					  			//PICTVAR
		"",;					  			//WHEN
		"",;					  			//INIBRW
		"",;					  			//SXG
		"",;					  			//FOLDER
		"S",;					  			//PYME
		"N",;					   			//IDXSRV
		"N",;					   			//ORTOGRA
		"N"})					   			//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0022} //"CNPJ da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_CNPJ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf     

If !SX3->(DbSeek("ADK_RAZAO"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_RAZAO        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;			 			//Arquivo
		"05",;					 			//Ordem
		"ADK_RAZAO",;						//Campo
		"C",;					  			//Tipo
		40,;								//Tamanho
		0,;						   			//Decimal
		STR0023,;			  		  		//Titulo			//"Razao Social"
		STR0023,;		   	   	 			//Titulo SPA		//"Razao Social"
		STR0023,;			   	 			//Titulo ENG		//"Razao Social"
		STR0023,;		   	   	 			//Descricao			//"Razao Social"
		STR0023,;		 		  			//Descricao SPA		//"Razao Social"
		STR0023,;		 		 			//Descricao ENG		//"Razao Social"
		"@!",;  		 					//Picture
		"",;   								//VALID
		X3_USADO_EMUSO,;		 			//USADO
		"",;								//RELACAO
		"",;					 			//F3
		0,;						  			//NIVEL
		"‚À",;					 			//RESERV
		"",;								//CHECK
		"",;					 			//TRIGGER
		"",;								//PROPRI
		"S",;								//BROWSE
		"A",;					 			//VISUAL
		"R",;								//CONTEXT
		"",;					 			//OBRIGAT
		"",;					  			//VLDUSER
		"",;		  			  			//CBOX
		"",;					 			//CBOX SPA
		"",;			 		 			//CBOX ENG
		"",;					  			//PICTVAR
		"",;					  			//WHEN
		"",;					  			//INIBRW
		"",;					  			//SXG
		"",;					  			//FOLDER
		"S",;					  			//PYME
		"N",;					   			//IDXSRV
		"N",;					   			//ORTOGRA
		"N"})					   			//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0024} //"Razao social da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_RAZAO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

If !SX3->(DbSeek("ADK_TIPO"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_TIPO         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;			 			//Arquivo
		"06",;					 			//Ordem
		"ADK_TIPO",;						//Campo
		"C",;					  			//Tipo
		1,;						   			//Tamanho
		0,;						   			//Decimal
		STR0025,;			  				//Titulo				//"Tipo"
		STR0025,;		   	   		   		//Titulo SPA			//"Tipo"
		STR0025,;					   		//Titulo ENG			//"Tipo"
		STR0026,;				   			//Descricao				//"Tipo da unidade"
		STR0026,;				 			//Descricao SPA			//"Tipo da unidade"
		STR0026,;				 			//Descricao ENG			//"Tipo da unidade"
		"@!",;  		 					//Picture
		"Pertence('123')",; 				//VALID
		X3_USADO_EMUSO,;		 			//USADO
		"",;								//RELACAO
		"",;					 			//F3
		0,;						  			//NIVEL
		"‚À",;					 			//RESERV
		"",;								//CHECK
		"",;					 			//TRIGGER
		"",;								//PROPRI
		"N",;								//BROWSE
		"A",;					 			//VISUAL
		"R",;								//CONTEXT
		"",;					 			//OBRIGAT
		"",;					  			//VLDUSER
		STR0027,;							//CBOX					//"1=Franquia;2=Revenda;3=Filial"
		STR0027,;							//CBOX SPA				//"1=Franquia;2=Revenda;3=Filial"
		STR0027,;							//CBOX ENG				//"1=Franquia;2=Revenda;3=Filial"
		"",;					  			//PICTVAR
		"",;					  			//WHEN
		"",;					  			//INIBRW
		"",;					  			//SXG
		"",;					  			//FOLDER
		"S",;					  			//PYME
		"N",;					   			//IDXSRV
		"N",;					   			//ORTOGRA
		"N"})					   			//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0026} //"Tipo da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_TIPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

If !SX3->(DbSeek("ADK_RESP"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_RESP         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;			 			//Arquivo
		"07",;					 			//Ordem
		"ADK_RESP",;						//Campo
		"C",;					  			//Tipo
		6,;		   							//Tamanho
		0,;						   			//Decimal
		STR0028,;							//Titulo			//"Responsavel"
		STR0028,;			   				//Titulo SPA		//"Responsavel"
		STR0028,;					  		//Titulo ENG		//"Responsavel"
		STR0029,;	   						//Descricao			//"Responsavel pela unidade"
		STR0029,;	   						//Descricao SPA		//"Responsavel pela unidade"
		STR0029,;	  						//Descricao ENG		//"Responsavel pela unidade"
		"@!",;  		 					//Picture
		"Vazio().OR.ExistCpo('SA3')",;		//VALID
		X3_USADO_EMUSO,;		 			//USADO
		"",;								//RELACAO
		"SA3",;					 			//F3
		0,;						  			//NIVEL
		"‚À",;					 			//RESERV
		"",;								//CHECK
		"",;					 			//TRIGGER
		"",;								//PROPRI
		"S",;								//BROWSE
		"A",;					 			//VISUAL
		"R",;								//CONTEXT
		"",;					 			//OBRIGAT
		"",;					  			//VLDUSER
		"",;		  			  			//CBOX
		"",;					 			//CBOX SPA
		"",;			 		 			//CBOX ENG
		"",;					  			//PICTVAR
		"",;					  			//WHEN
		"",;					  			//INIBRW
		"",;					  			//SXG
		"",;					  			//FOLDER
		"S",;					  			//PYME
		"N",;					   			//IDXSRV
		"N",;					   			//ORTOGRA
		"N"})					   			//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0029} //"Responsavel pela unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_RESP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_END"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_END          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;			 			//Arquivo
		"08",;					 			//Ordem
		"ADK_END",;	   						//Campo
		"C",;					  			//Tipo
		40,;		   						//Tamanho
		0,;						   			//Decimal
		STR0030,;				   			//Titulo				//"Endereco"
		STR0030,;				   			//Titulo SPA			//"Endereco"
		STR0030,;				  			//Titulo ENG			//"Endereco"
		STR0031,;				  			//Descricao				//"Endereco da unidade"
		STR0031,;				  			//Descricao SPA			//"Endereco da unidade"
		STR0031,;				  			//Descricao ENG			//"Endereco da unidade"
		"@!",;  		 					//Picture
		"",;									//VALID
		X3_USADO_EMUSO,;		 			//USADO
		"",;								//RELACAO
		"",;					 			//F3
		0,;						  			//NIVEL
		"‚À",;					 			//RESERV
		"",;								//CHECK
		"",;					 			//TRIGGER
		"",;								//PROPRI
		"N",;								//BROWSE
		"A",;					 			//VISUAL
		"R",;								//CONTEXT
		"",;					 			//OBRIGAT
		"",;					  			//VLDUSER
		"",;		  			  			//CBOX
		"",;					 			//CBOX SPA
		"",;			 		 			//CBOX ENG
		"",;					  			//PICTVAR
		"",;					  			//WHEN
		"",;					  			//INIBRW
		"",;					  			//SXG
		"",;					  			//FOLDER
		"S",;					  			//PYME
		"N",;					   			//IDXSRV
		"N",;					   			//ORTOGRA
		"N"})					   			//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0031} //"Endereco da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_END",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_BAIRRO"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_BAIRRO       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;			 			//Arquivo
		"09",;					 			//Ordem
		"ADK_BAIRRO",;	  					//Campo
		"C",;					  			//Tipo
		20,;		   						//Tamanho
		0,;						   			//Decimal
		STR0032,;				   			//Titulo				//"Bairro"
		STR0032,;			   				//Titulo SPA			//"Bairro"
		STR0032,;				   			//Titulo ENG			//"Bairro"
		STR0033,;			  		 		//Descricao				//"Bairro da unidade"
		STR0033,;					 		//Descricao SPA			//"Bairro da unidade"
		STR0033,;			  				//Descricao ENG			//"Bairro da unidade"
		"@!",;  		 					//Picture
		"",;								//VALID
		X3_USADO_EMUSO,;		 			//USADO
		"",;								//RELACAO
		"",;					 			//F3
		0,;						  			//NIVEL
		"‚À",;					 			//RESERV
		"",;								//CHECK
		"",;					 			//TRIGGER
		"",;								//PROPRI
		"N",;								//BROWSE
		"A",;					 			//VISUAL
		"R",;								//CONTEXT
		"",;					 			//OBRIGAT
		"",;					  			//VLDUSER
		"",;		  			  			//CBOX
		"",;					 			//CBOX SPA
		"",;			 		 			//CBOX ENG
		"",;					  			//PICTVAR
		"",;					  			//WHEN
		"",;					  			//INIBRW
		"",;					  			//SXG
		"",;					  			//FOLDER
		"S",;					  			//PYME
		"N",;					   			//IDXSRV
		"N",;					   			//ORTOGRA
		"N"})					   			//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0033}	//"Bairro da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_BAIRRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_MUN"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_MUN          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;			 			//Arquivo
		"10",;					 			//Ordem
		"ADK_MUN",;	  		 				//Campo
		"C",;					  			//Tipo
		15,;		   						//Tamanho
		0,;						   			//Decimal
		STR0034,;			   				//Titulo    		//"Municipio"
		STR0034,;				   			//Titulo SPA		//"Municipio"
		STR0034,;				   			//Titulo ENG		//"Municipio"
		STR0035,;				  	 		//Descricao			//"Municipio da unidade"
		STR0035,;							//Descricao SPA		//"Municipio da unidade"
		STR0035,;							//Descricao ENG		//"Municipio da unidade"
		"@!",;  		 					//Picture
		"",;								//VALID
		X3_USADO_EMUSO,;		 			//USADO
		"",;								//RELACAO
		"",;					 			//F3
		0,;						  			//NIVEL
		"‚À",;					 			//RESERV
		"",;								//CHECK
		"",;					 			//TRIGGER
		"",;								//PROPRI
		"N",;								//BROWSE
		"A",;					 			//VISUAL
		"R",;								//CONTEXT
		"",;					 			//OBRIGAT
		"",;					  			//VLDUSER
		"",;		  			  			//CBOX
		"",;					 			//CBOX SPA
		"",;			 		 			//CBOX ENG
		"",;					  			//PICTVAR
		"",;					  			//WHEN
		"",;					  			//INIBRW
		"",;					  			//SXG
		"",;					  			//FOLDER
		"S",;					  			//PYME
		"N",;					   			//IDXSRV
		"N",;					   			//ORTOGRA
		"N"})					   			//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0035}	//"Municipio da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_MUN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_EST"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_EST          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;		 				 			//Arquivo
		"11",;					 						//Ordem
		"ADK_EST",;	   					 				//Campo
		"C",;								  			//Tipo
		2,;		  			   							//Tamanho
		0,;									   			//Decimal
		STR0036,;	   			   						//Titulo			//"Estado"
		STR0036,;			   			 				//Titulo SPA		//"Estado"
		STR0036,;				   	  	 		   		//Titulo ENG		//"Estado"
		STR0037,;			  	 	  	 		  		//Descricao			//"Estado da unidade"
		STR0037,;		   	   				  			//Descricao SPA		//"Estado da unidade"
		STR0037,;		   			  	 		   		//Descricao ENG		//"Estado da unidade"
		"@!",;  		 				   				//Picture
		"Vazio().OR.ExistCpo('SX5','12'+M->ADK_EST)",;	//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"12",;					 						//F3
		0,;									  			//NIVEL
		"‚À",;								 			//RESERV
		"",;											//CHECK
		"",;								 			//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;					 						//VISUAL
		"R",;											//CONTEXT
		"",;		  						 			//OBRIGAT
		"",;		   					   				//VLDUSER
		"",;				  			  				//CBOX
		"",;					 		  				//CBOX SPA
		"",;						 		 			//CBOX ENG
		"",;				   				  			//PICTVAR
		"",;			 					  			//WHEN
		"",;		 						  			//INIBRW
		"010",;								  			//SXG
		"",;					  						//FOLDER
		"S",;			   					  			//PYME
		"N",;					   						//IDXSRV
		"N",;					   		 				//ORTOGRA
		"N"})					   						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0037}	//"Estado da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_EST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_PAIS"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_PAIS         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;		 				 			//Arquivo
		"12",;					 						//Ordem
		"ADK_PAIS",;	 				 				//Campo
		"C",;								  			//Tipo
		3,;		  	   			 						//Tamanho
		0,;									   			//Decimal
		STR0038,;	   			   						//Titulo			//"Pais"
		STR0038,;			   			 				//Titulo SPA
		STR0038,;				   	  	 		   		//Titulo ENG
		STR0039,;			   		 	  	 	  		//Descricao			//"Pais da unidade"
		STR0039,;	  		   		  	 				//Descricao SPA
		STR0039,;		   		  				   		//Descricao ENG
		"@!",;  		 				   				//Picture
		"Vazio() .OR. ExistCpo('SYA')",;				//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"SYA",;					 						//F3
		0,;									  			//NIVEL
		"‚À",;								 			//RESERV
		"",;											//CHECK
		"",;								 			//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;					 						//VISUAL
		"R",;											//CONTEXT
		"",;		  						 			//OBRIGAT
		"",;		   					   				//VLDUSER
		"",;				  			  				//CBOX
		"",;					 		  				//CBOX SPA
		"",;						 		 			//CBOX ENG
		"",;				   				  			//PICTVAR
		"",;			 					  			//WHEN
		"",;		 						  			//INIBRW
		"",;								  			//SXG
		"",;					  						//FOLDER
		"S",;			   					  			//PYME
		"N",;					   						//IDXSRV
		"N",;					   		 				//ORTOGRA
		"N"})					   						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0039}	//"Pais da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_PAIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_CEP"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_CEP          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;		 				 			//Arquivo
		"13",;					 						//Ordem
		"ADK_CEP",;	 			  		 				//Campo
		"C",;								  			//Tipo
		8,;		  	   			 						//Tamanho
		0,;									   			//Decimal
		STR0040,;		   			  					//Titulo			//"CEP"
		STR0040,;		 		   			 			//Titulo SPA
		STR0040,;	  				   	  	 	   		//Titulo ENG
		STR0041,;    				 	  	 	  		//Descricao   		//"CEP da unidade"
		STR0041,;	  		  	 	   		 			//Descricao SPA
		STR0041,;		   		  	  		   			//Descricao ENG
		"@R 99999-999",;  		 		   				//Picture
		"",;	 										//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"",;					 						//F3
		0,;									  			//NIVEL
		"‚À",;								 			//RESERV
		"",;											//CHECK
		"",;								 			//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;					 						//VISUAL
		"R",;											//CONTEXT
		"",;		  						 			//OBRIGAT
		"",;		   					   				//VLDUSER
		"",;				  			  				//CBOX
		"",;					 		  				//CBOX SPA
		"",;						 		 			//CBOX ENG
		"",;				   				  			//PICTVAR
		"",;			 					  			//WHEN
		"",;		 						  			//INIBRW
		"",;								  			//SXG
		"",;					  						//FOLDER
		"S",;			   					  			//PYME
		"N",;					   						//IDXSRV
		"N",;					   		 				//ORTOGRA
		"N"})					   						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0041}	//"CEP da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_CEP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf  


If !SX3->(DbSeek("ADK_DDI"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_DDI          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;		 				 			//Arquivo
		"14",;					 						//Ordem
		"ADK_DDI",;	 			  		 				//Campo
		"C",;								  			//Tipo
		6,;		  	   			 						//Tamanho
		0,;									   			//Decimal
		STR0042,;   			   						//Titulo			//"DDI"
		STR0042,;	 		   			 				//Titulo SPA
		STR0042,;				   	  	 		   		//Titulo ENG
		STR0043,;		   		 	  	 	  	  		//Descricao			//"Codigo DDI"
		STR0043,;	  		   	   			 	 		//Descricao SPA
		STR0043,;		   		  		   	 	  		//Descricao ENG
		"999999",; 		 		 		   				//Picture
		"Vazio().OR.ExistCpo('ACJ',M->ADK_DDI)",;		//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"ACJ",;					 						//F3
		0,;									  			//NIVEL
		"‚À",;								 			//RESERV
		"",;											//CHECK
		"",;								 			//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;					 						//VISUAL
		"R",;											//CONTEXT
		"",;		  						 			//OBRIGAT
		"",;		   					   				//VLDUSER
		"",;				  			  				//CBOX
		"",;					 		  				//CBOX SPA
		"",;						 		 			//CBOX ENG
		"",;				   				  			//PICTVAR
		"",;			 					  			//WHEN
		"",;		 						  			//INIBRW
		"",;								  			//SXG
		"",;					  						//FOLDER
		"S",;			   					  			//PYME
		"N",;					   						//IDXSRV
		"N",;					   		 				//ORTOGRA
		"N"})					   						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0043} //"Codigo DDI"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_DDI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf                

If !SX3->(DbSeek("ADK_DDD"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_DDD          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;		 				 			//Arquivo
		"15",;					 						//Ordem
		"ADK_DDD",;	 			  		 				//Campo
		"C",;								  			//Tipo
		3,;		  	   			 						//Tamanho
		0,;									   			//Decimal
		STR0044,;				   						//Titulo			//"DDD"
		STR0044,;		 		   			 			//Titulo SPA
		STR0044,;	 			   	  	 		   		//Titulo ENG
		STR0045,;   			 	  	 	  	  		//Descricao			//"Codigo DDD"
		STR0045,;		  		   	   			 		//Descricao SPA
		STR0045,;			   		  		   	 		//Descricao ENG
		"999",; 		 		 		   				//Picture
		"",;	 											//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"",;					 						//F3
		0,;									  			//NIVEL
		"‚À",;								 			//RESERV
		"",;											//CHECK
		"",;								 			//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;					 						//VISUAL
		"R",;											//CONTEXT
		"",;		  						 			//OBRIGAT
		"",;		   					   				//VLDUSER
		"",;				  			  				//CBOX
		"",;					 		  				//CBOX SPA
		"",;						 		 			//CBOX ENG
		"",;				   				  			//PICTVAR
		"",;			 					  			//WHEN
		"",;		 						  			//INIBRW
		"",;								  			//SXG
		"",;					  						//FOLDER
		"S",;			   					  			//PYME
		"N",;					   						//IDXSRV
		"N",;					   		 				//ORTOGRA
		"N"})					   						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0045}	//"Codigo DDD"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_DDD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_TEL"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_TEL          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;		 				 			//Arquivo
		"16",;					 						//Ordem
		"ADK_TEL",;	 			  		 				//Campo
		"C",;								  			//Tipo
		15,;	  	   			 						//Tamanho
		0,;									   			//Decimal
		STR0046,;	   			   						//Titulo			//"Telefone"
		STR0046,;			   			 				//Titulo SPA
		STR0046,;				   	  	 		   		//Titulo ENG
		STR0047,; 	  	 	  	  						//Descricao			//"Telefone da unidade"
		STR0047,;	   	   			 	   				//Descricao SPA
		STR0047,;		  		   	 	   				//Descricao ENG
		"@R 9999-9999",; 		  		   				//Picture
		"",;	 										//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"",;					 						//F3
		0,;									  			//NIVEL
		"‚À",;								 			//RESERV
		"",;											//CHECK
		"",;								 			//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;					 						//VISUAL
		"R",;											//CONTEXT
		"",;		  						 			//OBRIGAT
		"",;		   					   				//VLDUSER
		"",;				  			  				//CBOX
		"",;					 		  				//CBOX SPA
		"",;						 		 			//CBOX ENG
		"",;				   				  			//PICTVAR
		"",;			 					  			//WHEN
		"",;		 						  			//INIBRW
		"",;								  			//SXG
		"",;					  						//FOLDER
		"S",;			   					  			//PYME
		"N",;					   						//IDXSRV
		"N",;					   		 				//ORTOGRA
		"N"})					   						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0047} //"Telefone da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_TEL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_TEL2"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_TEL2         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;		 				 			//Arquivo
		"17",;					 						//Ordem
		"ADK_TEL2",; 			  		 				//Campo
		"C",;								  			//Tipo
		15,;	  	   			 						//Tamanho
		0,;									   			//Decimal
		STR0048,; 		 		  						//Titulo				//"Telefone(2)"
		STR0048,;		   			 			   		//Titulo SPA
		STR0048,;			   	  	 		   	  		//Titulo ENG
		STR0049,; 	  	 	 	 	  		 			//Descricao				//"Telefone 2 da unidade"
		STR0049,;	   	   				 				//Descricao SPA
		STR0049,;		  		   		  				//Descricao ENG
		"@R 9999-9999",; 		  		   				//Picture
		"",;	 										//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"",;					 						//F3
		0,;									  			//NIVEL
		"‚À",;								 			//RESERV
		"",;											//CHECK
		"",;								 			//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;					 						//VISUAL
		"R",;											//CONTEXT
		"",;		  						 			//OBRIGAT
		"",;		   					   				//VLDUSER
		"",;				  			  				//CBOX
		"",;					 		  				//CBOX SPA
		"",;						 		 			//CBOX ENG
		"",;				   				  			//PICTVAR
		"",;			 					  			//WHEN
		"",;		 						  			//INIBRW
		"",;								  			//SXG
		"",;					  						//FOLDER
		"S",;			   					  			//PYME
		"N",;					   						//IDXSRV
		"N",;					   		 				//ORTOGRA
		"N"})					   						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0049}//"Telefone 2 da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_TEL2",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf


If !SX3->(DbSeek("ADK_FAX"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_FAX          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;		 				 			//Arquivo
		"18",;					 						//Ordem
		"ADK_FAX",; 			  		 				//Campo
		"C",;								  			//Tipo
		15,;	  	   			 						//Tamanho
		0,;									   			//Decimal
		STR0050,;		 		   						//Titulo			//"Fax"
		STR0050,;	   			 		  				//Titulo SPA
		STR0050,;		   	  	 		   				//Titulo ENG
		STR0051,;		 	  	 	  	  				//Descricao			//"Fax da unidade"
		STR0051,;		   		   			   			//Descricao SPA
		STR0051,;			  			   	   			//Descricao ENG
		"@R 9999-9999",; 		  		   				//Picture
		"",;	 										//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"",;					 						//F3
		0,;									  			//NIVEL
		"‚À",;								 			//RESERV
		"",;											//CHECK
		"",;								 			//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;					 						//VISUAL
		"R",;											//CONTEXT
		"",;		  						 			//OBRIGAT
		"",;		   					   				//VLDUSER
		"",;				  			  				//CBOX
		"",;					 		  				//CBOX SPA
		"",;						 		 			//CBOX ENG
		"",;				   				  			//PICTVAR
		"",;			 					  			//WHEN
		"",;		 						  			//INIBRW
		"",;								  			//SXG
		"",;					  						//FOLDER
		"S",;			   					  			//PYME
		"N",;					   						//IDXSRV
		"N",;					   		 				//ORTOGRA
		"N"})					   						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0051} //"Fax da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_FAX",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_EMAIL"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_EMAIL        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;		 				 			//Arquivo
		"19",;					 						//Ordem
		"ADK_EMAIL",; 			  		 				//Campo
		"C",;								  			//Tipo
		40,;		  	   		 						//Tamanho
		0,;									   			//Decimal
		STR0052,;			 		   					//Titulo			//"Email"
		STR0052,;		   			 		  			//Titulo SPA
		STR0052,;			   	  	 		   			//Titulo ENG
		STR0053,; 	  	   		  		  				//Descricao			//"Email da unidade"
		STR0053,;	   	   					  			//Descricao SPA
		STR0053,;		  			   	 				//Descricao ENG
		"",; 		  	   				   				//Picture
		"",; 											//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"",;					 						//F3
		0,;									  			//NIVEL
		"‚À",;								 			//RESERV
		"",;											//CHECK
		"",;								 			//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;					 						//VISUAL
		"R",;											//CONTEXT
		"",;		  						 			//OBRIGAT
		"",;		   					   				//VLDUSER
		"",;				  			  				//CBOX
		"",;					 		  				//CBOX SPA
		"",;						 		 			//CBOX ENG
		"",;				   				  			//PICTVAR
		"",;			 					  			//WHEN
		"",;		 						  			//INIBRW
		"",;								  			//SXG
		"",;					  						//FOLDER
		"S",;			   					  			//PYME
		"N",;					   						//IDXSRV
		"N",;					   		 				//ORTOGRA
		"N"})					   						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0053}	//"Email da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_EMAIL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_GRUNVE"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_EMAIL        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;		 				 			//Arquivo
		"20",;					 						//Ordem
		"ADK_GRUNVE",; 			  		 				//Campo
		"C",;								  			//Tipo
		6,;	  		  	   		 						//Tamanho
		0,;									   			//Decimal
		STR0054,;	 		   	   						//Titulo			//"Grp.Unid.Ven"
		STR0054,;   			 			  			//Titulo SPA
		STR0054,;	   	  	 		   					//Titulo ENG
		STR0055,;  	 	  	  		  					//Descricao			//"Grupo Unidade Vendas"
		STR0055,;  				 	   			  		//Descricao SPA
		STR0055,;	  						   	 		//Descricao ENG
		"@!",; 		  	   				   				//Picture
		"",; 											//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"",;					 						//F3
		0,;									  			//NIVEL
		"‚À",;								 			//RESERV
		"",;											//CHECK
		"",;								 			//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"V",;					 						//VISUAL
		"R",;											//CONTEXT
		"",;		  						 			//OBRIGAT
		"",;		   					   				//VLDUSER
		"",;				  			  				//CBOX
		"",;					 		  				//CBOX SPA
		"",;						 		 			//CBOX ENG
		"",;				   				  			//PICTVAR
		"",;			 					  			//WHEN
		"",;		 						  			//INIBRW
		"",;								  			//SXG
		"",;					  						//FOLDER
		"S",;			   					  			//PYME
		"N",;					   						//IDXSRV
		"N",;					   		 				//ORTOGRA
		"N"})					   						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0055} //"Grupo Unidade Vendas"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_GRUNVE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_OBS"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_OBS          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;		 				 			//Arquivo
		"21",;					 						//Ordem
		"ADK_OBS",; 			  		 				//Campo
		"C",;								  			//Tipo
		200,;		  	   		 						//Tamanho
		0,;									   			//Decimal
		STR0056,;			 		 	  				//Titulo				//"Observacao"
		STR0056,;		   			 		  			//Titulo SPA
		STR0056,;			   	  	 		   			//Titulo ENG
		STR0056,; 	  	 	  	  	 					//Descricao
		STR0056,;	   	   			  					//Descricao SPA
		STR0056,;		  		   	 		 			//Descricao ENG
		"@!",;	  	   				   		   			//Picture
		"",; 											//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"",;					 						//F3
		0,;									  			//NIVEL
		"‚À",;								 			//RESERV
		"",;											//CHECK
		"",;								 			//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;					 						//VISUAL
		"R",;											//CONTEXT
		"",;		  						 			//OBRIGAT
		"",;		   					   				//VLDUSER
		"",;				  			  				//CBOX
		"",;					 		  				//CBOX SPA
		"",;						 		 			//CBOX ENG
		"",;				   				  			//PICTVAR
		"",;			 					  			//WHEN
		"",;		 						  			//INIBRW
		"",;								  			//SXG
		"",;					  						//FOLDER
		"S",;			   					  			//PYME
		"N",;					   						//IDXSRV
		"N",;					   		 				//ORTOGRA
		"N"})					   						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0057}	//"Observacao da unidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_OBS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADK_MSBLQL"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_MSBLQL        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;				//Arquivo
		"22",;						//Ordem
		"ADK_MSBLQL",;				//Campo
		"C",;						//Tipo
		1,;							//Tamanho
		0,;							//Decimal
		STR0058,;		  			//Titulo			//"Bloqueado"
		STR0058,;		  			//Titulo SPA
		STR0058,;					//Titulo ENG
		STR0059,;					//Descricao			//"Registro bloqueado"
		STR0059,;					//Descricao SPA
		STR0059,;					//Descricao ENG
		"@!",;						//Picture
		"pertence('12')",;			//VALID
		X3_USADO_CPOESPEC,;			//USADO
		"'2'",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"†À",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"1=Sim;2=Näo",;				//CBOX
		"1=Si;2=No",;				//CBOX SPA
		"1=Yes;2=No",;				//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0059}	//"Registro bloqueado"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_MSBLQL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf


If !SX3->(DbSeek("ADK_CEPDE"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_CEP          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;		 				 			//Arquivo
		"23",;					 						//Ordem
		"ADK_CEPDE",;	 		  		 				//Campo
		"C",;								  			//Tipo
		8,;		  	   			 						//Tamanho
		0,;									   			//Decimal
		STR0060,;	  			   						//Titulo			//"Cep de"
		STR0060,;		 				 				//Titulo SPA
		STR0060,;	  			   	  	 		   		//Titulo ENG
		STR0060,; 		  		 	  	 	 	 		//Descricao
		STR0060,;	  				   	   				//Descricao SPA
		STR0060,;		   				  		   		//Descricao ENG
		"@R 99999-999",;  		 		   				//Picture
		"",;	 										//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"",;					 						//F3
		0,;									  			//NIVEL
		"‚À",;								 			//RESERV
		"",;											//CHECK
		"",;								 			//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;					 						//VISUAL
		"R",;											//CONTEXT
		"",;		  						 			//OBRIGAT
		"",;		   					   				//VLDUSER
		"",;				  			  				//CBOX
		"",;					 		  				//CBOX SPA
		"",;						 		 			//CBOX ENG
		"",;				   				  			//PICTVAR
		"",;			 					  			//WHEN
		"",;		 						  			//INIBRW
		"",;								  			//SXG
		"",;					  						//FOLDER
		"S",;			   					  			//PYME
		"N",;					   						//IDXSRV
		"N",;					   		 				//ORTOGRA
		"N"})					   						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0060}	//"Cep de"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_CEPDE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf  


If !SX3->(DbSeek("ADK_CEPATE"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADK_CEP          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;		 				 			//Arquivo
		"24",;					 						//Ordem
		"ADK_CEPATE",;	 		  		 				//Campo
		"C",;								  			//Tipo
		8,;		  	   			 						//Tamanho
		0,;									   			//Decimal
		STR0061,;		   		   						//Titulo			//"Cep Ate"
		STR0061,;		 	   			 				//Titulo SPA
		STR0061,;	  			   	  	 		   		//Titulo ENG
   		STR0061,; 		  		 	  	 	  	  		//Descricao
		STR0061,;	  				   	   				//Descricao SPA
		STR0061,;		   				  		   		//Descricao ENG
		"@R 99999-999",;  		 		   				//Picture
		"",;	 										//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"",;					 						//F3
		0,;									  			//NIVEL
		"‚À",;								 			//RESERV
		"",;											//CHECK
		"",;								 			//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;					 						//VISUAL
		"R",;											//CONTEXT
		"",;		  						 			//OBRIGAT
		"",;		   					   				//VLDUSER
		"",;				  			  				//CBOX
		"",;					 		  				//CBOX SPA
		"",;						 		 			//CBOX ENG
		"",;				   				  			//PICTVAR
		"",;			 					  			//WHEN
		"",;		 						  			//INIBRW
		"",;								  			//SXG
		"",;					  						//FOLDER
		"S",;			   					  			//PYME
		"N",;					   						//IDXSRV
		"N",;					   		 				//ORTOGRA
		"N"})					   						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {STR0061}	//"Cep Ate"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADK_CEPATE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf  

If !SX3->(DbSeek("ACA_TIPSUP"))

	cOrdem := Soma1(cOrdem)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACA_TIPSUP        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACA",;					//Arquivo
		"16",;							//Ordem
		"ACA_TIPSUP",;					//Campo
		"C",;							//Tipo
		3,;								//Tamanho
		0,;								//Decimal
		STR0062,;	  					//Titulo				//"Tip.Superior"
		STR0062,; 						//Titulo SPA
		STR0062,;						//Titulo ENG
		STR0063,; 		   				//Descricao				//"Tipo do Superior"
		STR0063,;	   				    //Descricao SPA
		STR0063,;						//Descricao ENG
		"@!",;							//Picture
		"",;	            			//VALID
		X3_USADO_EMUSO,;				//USADO
		"",;							//RELACAO
		"",;							//F3
		0,;								//NIVEL
		"’A",;							//RESERV
		"",;							//CHECK
		"",;							//TRIGGER
		"",;							//PROPRI
		"",;							//BROWSE
		"V",;							//VISUAL
		"R",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"",;		        			//CBOX
		"",;		        			//CBOX SPA
		"",;	        				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
	aPHelpPor := {STR0063}	//"Tipo do Superior"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("ACA_TIPSUP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

If !SX3->(DbSeek("ADK_TIPSUP"))

	cOrdem := Soma1(cOrdem)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A3_UNIDAD         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADK",;					//Arquivo
		"25",;							//Ordem
		"ADK_TIPSUP",;					//Campo
		"C",;							//Tipo
		3,;								//Tamanho
		0,;								//Decimal
		STR0062,;						//Titulo			//"Tip.Superior"
		STR0062,; 						//Titulo SPA
		STR0062,;						//Titulo ENG
		STR0063,; 						//Descricao			//"Tipo do Superior"
		STR0063,;				        //Descricao SPA
		STR0063,;						//Descricao ENG
		"@!",;							//Picture
		"",;	            			//VALID
		X3_USADO_EMUSO,;				//USADO
		"",;							//RELACAO
		"",;							//F3
		0,;								//NIVEL
		"’A",;							//RESERV
		"",;							//CHECK
		"",;							//TRIGGER
		"",;							//PROPRI
		"",;							//BROWSE
		"A",;							//VISUAL
		"R",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"",;		        			//CBOX
		"",;		        			//CBOX SPA
		"",;	        				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
	aPHelpPor := {STR0063}	//"Tipo do Superior"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("ADK_TIPSUP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

SX3->(DbSetOrder(1))
SX3->(DbSeek("SUT"))
SX3->(DbSkip(-1))
cOrdem	:= Soma1(SX3->X3_ORDEM)
SX3->(DbSetOrder(2))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³US_TRASLA         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("US_TRASLA"))

	Aadd(aSX3,{"SUS",;									//Arquivo
		cOrdem,;										//Ordem
		"US_TRASLA",;									//Campo
		"C",;					   						//Tipo
		5,;						 						//Tamanho
		0,;						  						//Decimal
		"Translado",;			  						//Titulo
		"Traslado",;			 						//Titulo SPA
		"Transfer",;		   							//Titulo ENG
		"Translado",;		  							//Descricao
		"Traslado",;  		  							//Descricao SPA
		"Transfer",;	 	 							//Descricao ENG
		"99:99",;			  							//Picture
		"Vazio() .OR. AtVldHora(M->US_TRASLA,.T.)",;	//VALID
		X3_USADO_EMUSO,;								//USADO
		"",;											//RELACAO
		"",;											//F3
		0,;												//NIVEL
		"þA",;											//RESERV
		"",;											//CHECK
		"",;											//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;											//VISUAL
		"R",;											//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;		  									//CBOX
		"",;											//CBOX SPA
		"",;			 								//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;											//INIBRW
		"",;											//SXG
		"",;											//FOLDER
		"S",;											//PYME
		"N",;											//IDXSRV
		"N",;											//ORTOGRA
		"N"})											//IDXFLD
		
	aPHelpPor := {STR0064}	//"Tempo de locomocao ate o cliente"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUS_TRASLAN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

SX3->(DbSetOrder(1))
SX3->(DbSeek("SA2"))
SX3->(DbSkip(-1))
cOrdem	:= Soma1(SX3->X3_ORDEM)
SX3->(DbSetOrder(2))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A1_HRTRANS         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("A1_HRTRANS"))

	Aadd(aSX3,{"SA1",;									//Arquivo
		cOrdem,;										//Ordem
		"A1_HRTRANS",;									//Campo
		"C",;					   						//Tipo
		5,;						 						//Tamanho
		0,;						  						//Decimal
		"Translado",;			  						//Titulo
		"Traslado",;			 						//Titulo SPA
		"Transfer",;		   							//Titulo ENG
		"Translado",;		  							//Descricao
		"Traslado",;  		  							//Descricao SPA
		"Transfer",;	 	 							//Descricao ENG
		"99:99",;			  							//Picture
		"Vazio() .OR. AtVldHora(M->A1_HRTRANS,.T.)",;	//VALID
		X3_USADO_EMUSO,;								//USADO
		"",;											//RELACAO
		"",;											//F3
		0,;												//NIVEL
		"þA",;											//RESERV
		"",;											//CHECK
		"",;											//TRIGGER
		"",;											//PROPRI
		"N",;											//BROWSE
		"A",;											//VISUAL
		"R",;											//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;		  									//CBOX
		"",;											//CBOX SPA
		"",;			 								//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;											//INIBRW
		"",;											//SXG
		"",;											//FOLDER
		"S",;											//PYME
		"N",;											//IDXSRV
		"N",;											//ORTOGRA
		"N"})											//IDXFLD
		
	aPHelpPor := {STR0064} //"Tempo de locomocao ate o cliente"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA1_HRTRANS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A1_UNIDVEN        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("A1_UNIDVEN"))

	Aadd(aSX3,{"SA1",;				//Arquivo
		cOrdem,;					//Ordem
		"A1_UNIDVEN",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		STR0065,;					//Titulo			//"Un.Venda"
		STR0065,;					//Titulo SPA
		STR0065,;					//Titulo ENG
		STR0066,;	 				//Descricao			//"Unidade de Venda"
		STR0066,;					//Descricao SPA
		STR0066,;					//Descricao ENG
		"@!",;						//Picture
		"ExistCpo('ADK')",;//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"ADK",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {STR0066}	//"Unidade de Venda"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA1_UNIDVEN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³D8_UNIDVEN        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->(DbSetOrder(1))
SX3->(DbSeek("AD9"))
SX3->(DbSkip(-1))
cOrdem	:= Soma1(SX3->X3_ORDEM)
SX3->(DbSetOrder(2))


If !SX3->(DbSeek("AD8_NROPOR"))

	Aadd(aSX3,{"AD8",;					//Arquivo
		cOrdem,;						//Ordem
		"AD8_NROPOR",;					//Campo
		"C",;							//Tipo
		6,;								//Tamanho
		0,;								//Decimal
		STR0067,;			   			//Titulo				//"Oportunidade"
		STR0067,;						//Titulo SPA
		STR0067,;						//Titulo ENG
		STR0068,;						//Descricao				//"Numero da Oportunidade"
		STR0068,;	 					//Descricao SPA
		STR0068,;						//Descricao ENG
		"@!",;				   			//Picture
		"",;							//VALID
		X3_USADO_EMUSO,;				//USADO
		"",;						//RELACAO
		"AD1",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {STR0068}//"Numero da Oportunidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD8_NROPOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³AD8_PROSPE³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("AD8_PROSPE"))

	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{"AD8",;					//Arquivo
		cOrdem,;						//Ordem
		"AD8_PROSPE",;					//Campo
		"C",;							//Tipo
		6,;								//Tamanho
		0,;								//Decimal
		STR0070,;   					//Titulo			//"Prospect"
		STR0070,;		 				//Titulo SPA
		STR0070,;		 				//Titulo ENG
		STR0070,;	   					//Descricao
		STR0070,;	   					//Descricao SPA
		STR0070,;	 					//Descricao ENG
		"@!",;				   			//Picture
		"ExistCpo('SUS')",;				//VALID
		X3_USADO_EMUSO,;				//USADO
		"",;						//RELACAO
		"SUS",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {STR0069} //"Codigo do Prospect"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD8_PROSPE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf


//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³AD8_LOJPRO³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("AD8_LOJPRO"))
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{"AD8",;					//Arquivo
		cOrdem,;						//Ordem
		"AD8_LOJPRO",;					//Campo
		"C",;							//Tipo
		2,;								//Tamanho
		0,;								//Decimal
		STR0071,; 			   			//Titulo			//"Loja Prosp."
		STR0071,;						//Titulo SPA
		STR0071,;		 				//Titulo ENG
		STR0071,;	   					//Descricao
		STR0071,;	   					//Descricao SPA
		STR0071,;	 					//Descricao ENG
		"@!",;				   			//Picture
		"",;  							//VALID
		X3_USADO_EMUSO,;				//USADO
		"",;						//RELACAO
		"SUS",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {STR0072}	//"Loja do Prospect"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD8_LOJPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf


//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³AD8_EVENTO³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("AD8_EVENTO"))
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{"AD8",;					//Arquivo
		cOrdem,;						//Ordem
		"AD8_EVENTO",;					//Campo
		"C",;							//Tipo
		6,;								//Tamanho
		0,;								//Decimal
		STR0073,;   					//Titulo			//"Cod. Evento"
		STR0073,;	 					//Titulo SPA
		STR0073,;			 			//Titulo ENG
		STR0073,;	   					//Descricao
		STR0073,;	   					//Descricao SPA
		STR0073,;	 					//Descricao ENG
		"@!",;				   			//Picture
		"ExistCpo('AC5')",;				//VALID
		X3_USADO_EMUSO,;				//USADO
		"",;							//RELACAO
		"AC5",;							//F3
		0,;								//NIVEL
		"þA",;							//RESERV
		"",;							//CHECK
		"",;							//TRIGGER
		"S",;							//PROPRI
		"N",;							//BROWSE
		"A",;							//VISUAL
		"R",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"",;		  					//CBOX
		"",;							//CBOX SPA
		"",;			 				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
	aPHelpPor := {STR0074}	//"Codigo do Evento"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD8_EVENTO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	
EndIf

//-----

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³AD8_CONTAT³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("AD8_CONTAT"))
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{"AD8",;					//Arquivo
		cOrdem,;						//Ordem
		"AD8_CONTAT",;					//Campo
		"C",;							//Tipo
		6,;								//Tamanho
		0,;								//Decimal
		STR0075,;   	   				//Titulo			//"Contato"
		STR0075,;						//Titulo SPA
		STR0075,;		 				//Titulo ENG
		STR0075,;	   					//Descricao
		STR0075,;	   					//Descricao SPA
		STR0075,;	 					//Descricao ENG
		"@!",;				   			//Picture
		"ExistCpo('AC8')",;				//VALID
		X3_USADO_EMUSO,;				//USADO
		"",;							//RELACAO
		"CTOENT",;						//F3
		0,;								//NIVEL
		"þA",;							//RESERV
		"",;							//CHECK
		"",;							//TRIGGER
		"S",;							//PROPRI
		"N",;							//BROWSE
		"A",;							//VISUAL
		"R",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"",;		  					//CBOX
		"",;							//CBOX SPA
		"",;			 				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
	aPHelpPor := {STR0076}	//"Contato da Entidade"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD8_CONTAT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Tip. Superior"  cad. do vendedor  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("A3_TIPSUP"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A3_UNIDAD         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SA3",;					//Arquivo
		"53",;							//Ordem
		"A3_TIPSUP",;					//Campo
		"C",;							//Tipo
		3,;								//Tamanho
		0,;								//Decimal
		STR0077,;						//Titulo			//"Tip.Superior"
		STR0077,; 						//Titulo SPA
		STR0077,;						//Titulo ENG
		STR0078,; 	 					//Descricao			//"Tipo do Superior"
		STR0078,;	   	   			  	//Descricao SPA
		STR0078,;						//Descricao ENG
		"@!",;							//Picture
		"",;	            			//VALID
		X3_USADO_EMUSO,;				//USADO
		"",;							//RELACAO
		"",;							//F3
		0,;								//NIVEL
		"’A",;							//RESERV
		"",;							//CHECK
		"",;							//TRIGGER
		"",;							//PROPRI
		"",;							//BROWSE
		"A",;							//VISUAL
		"R",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"",;		        			//CBOX
		"",;		        			//CBOX SPA
		"",;	        				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"1",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo A3_QTCONTA
	aPHelpPor := {STR0078}	//"Tipo do Superior"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("A3_TIPSUP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	cOrdem	:= Alltrim(Str( Val(cOrdem) + 1 ))	
EndIf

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
		EndIf
	EndIf
Next i    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a estrutura do banco de dados, conforme o dicionário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf
	X31UpdTable(aArqUpd[nx])
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(	STR0013,STR0014+; //"Ocorreu um erro desconhecido durante a atualizacao da tabela : "### ". Verifique a integridade do dicionario e da tabela."
				aArqUpd[nx] + STR0015,{STR0015},2)//"Continuar"
	EndIf
	Conout( dtoc( Date() )+" "+Time()+STR0016+aArqUpd[nx]) //" Fim da atualização de estruturas "
Next nX
 
Return Nil   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX2       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria a tabela no dicionario de dados.                       º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
//Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath	 := ""
Local cNome	 := ""

aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_MODO","X2_PYME","X2_UNICO"}

Aadd(aSX2,{"ADK",;										//X2_CHAVE
	"",;												//X2_PATH
	"ADK"+cEmpAnt+"0",;									//X2_ARQUIVO
	STR0079,; 			 								//X2_NOME			//"Cad. de Unidade de negocios"
	STR0079,;											//X2_NOMESPA
	STR0079,;											//X2_NOMEENG
	"E",;												//X2_MODO
	"S",;												//X2_PYME
	"ADK_FILIAL+ADK_COD"})	  							//X2_UNICO

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SA1")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH 	:= cPath
			SX2->X2_ARQUIVO	:= aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSIX       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os indices no dicionario de dados.                     º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSIX()
Local aSXI 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"INDICE",	"ORDEM", 	"CHAVE", 	"DESCRICAO",; 	//Estrutura do SXA
					"DESCSPA",	"DESCENG",	"PROPRI",	"F3",;
					"NICKNAME", "SHOWPESQ"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens
Local nCols																		//Colunas

DbSelectArea("SIX")
DbSetOrder(1)

If !SIX->(DbSeek("ADK1"))
	AAdd(aSXI,{	"ADK",; 												//INDICE
				"1",;													//ORDEM 
				"ADK_FILIAL+ADK_COD",;									//CHAVE
				STR0017,;				 								//DESCRICAO		//"Codigo"
				STR0017,;					   							//DESCSPA
				STR0017,;												//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADK2"))
	AAdd(aSXI,{	"ADK",; 												//INDICE
				"2",;													//ORDEM 
				"ADK_FILIAL+ADK_NOME",;									//CHAVE
				STR0019,;			  									//DESCRICAO		//"Nome"
				STR0019,;			   						   			//DESCSPA
		   		STR0019,;	   								   			//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf    

If !SIX->(DbSeek("ADK3"))
	AAdd(aSXI,{	"ADK",; 												//INDICE
				"3",;													//ORDEM 
				"ADK_FILIAL+ADK_CNPJ",;									//CHAVE
				STR0021,;			  									//DESCRICAO		//"CNPJ"
				STR0021,;			   						   			//DESCSPA
		   		STR0021,;	   								   			//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf           

If !SIX->(DbSeek("ADK4"))
	AAdd(aSXI,{	"ADK",; 												//INDICE
				"4",;													//ORDEM 
				"ADK_FILIAL+ADK_GRUNVE",;								//CHAVE
				STR0080,;												//DESCRICAO		//"Grupo Unidade Vendas"
				STR0080,;									   			//DESCSPA
		   		STR0080,;		  							   			//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("SU59"))
	AAdd(aSXI,{	"SU5",; 												//INDICE
				"9",;													//ORDEM 
				"U5_FILIAL+U5_EMAIL",;									//CHAVE
				STR0052,;												//DESCRICAO		//"Email"
				STR0052,;									   			//DESCSPA
		   		STR0052,;					   							//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

dbSelectArea("SIX")
dbSetOrder(1)
nItens := Len(aSXI)
For nCount := 1 To nItens  
	If !dbSeek(aSXI[nCount][1] + aSXI[nCount][2])
		RecLock("SIX",.T.)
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IncMeter  ºAutor  ³Norbert Waage Juniorº Data ³  11/09/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para atualizar a barra de progresso da atualizacao daº±±
±±º          ³base                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IncMeter(oMeter,oText,cText)

Static _nMeterAtu	:= 1

oText:SetText( Str(_nMeterAtu) + "-" + cText )
bBlock:={|| oMeter:Set(++_nMeterAtu), SysRefresh() }
EVAL(bBlock)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSXB       ºAutor  ³Vendas Clientes  º Data ³  21/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria pesquisa no SXB                                        º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Call Center                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local aSX3Atu	:= {}
Local i      	:= 0
Local j      	:= 0
Local cF3ADK	:= "" 
Local cF3CTOENT	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos do SX3 que deve utilizar a consulta³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSX3Atu	:= {}
cF3ADK	  := "ADK"
cF3CTOENT := "CTOENT"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o nome da pesquisa para os campos que a utilizam³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(2)

For i := 1 to Len(aSX3Atu)
	If DbSeek(aSX3Atu[i]) .AND. (SX3->X3_F3 <> cF3ADK)
		RecLock("SX3",.F.)
		Replace SX3->X3_F3	With cF3ADK
		MsUnLock()
	EndIf
Next i
       

For i := 1 to Len(aSX3Atu)
	If DbSeek(aSX3Atu[i]) .AND. (SX3->X3_F3 <> cF3CTOENT)
		RecLock("SX3",.F.)
		Replace SX3->X3_F3	With cF3CTOENT
		MsUnLock()
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXB com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

Aadd(aSXB,{"ADK   ","1","01","DB",STR0081 	,STR0081	,STR0081	,"ADK"}) 		//"Un. de Negocio"
Aadd(aSXB,{"ADK   ","2","01","01",STR0017	,STR0017	,STR0017	,""})			//"Codigo"
Aadd(aSXB,{"ADK   ","2","02","02",STR0019	,STR0019	,STR0019	,""}) 			//"Nome"
Aadd(aSXB,{"ADK   ","2","03","03",STR0021	,STR0021	,STR0021	,""})			//"CNPJ"
Aadd(aSXB,{"ADK   ","4","01","01",STR0017	,STR0017	,STR0017	,"ADK_COD"})	//"Codigo"
Aadd(aSXB,{"ADK   ","4","01","02",STR0019	,STR0019	,STR0019	,"ADK_NOME"}) 	//"Nome"
Aadd(aSXB,{"ADK   ","4","01","03",STR0021	,STR0021	,STR0021	,"ADK_CNPJ"})	//"CNPJ"
Aadd(aSXB,{"ADK   ","4","01","04",STR0023	,STR0023	,STR0023	,"ADK_RAZAO"})	//"Razao Social"
Aadd(aSXB,{"ADK   ","4","01","05",STR0028	,STR0028	,STR0028	,"ADK_RESP"})	//"Responsavel"
Aadd(aSXB,{"ADK   ","4","01","06",STR0082	,STR0082	,STR0082	,'Posicione("SA3",1,xFilial("SA3")+ADK->ADK_RESP,"A3_NOME")'}) //"Nome do Responsavel"	
Aadd(aSXB,{"ADK   ","4","02","01",STR0019	,STR0019	,STR0019	,"ADK_NOME"}) 	//"Nome"
Aadd(aSXB,{"ADK   ","4","02","02",STR0017	,STR0017	,STR0017	,"ADK_COD"})	//"Codigo"
Aadd(aSXB,{"ADK   ","4","02","03",STR0021	,STR0021	,STR0021	,"ADK_CNPJ"})	//"CNPJ"
Aadd(aSXB,{"ADK   ","4","02","04",STR0023	,STR0023	,STR0023	,"ADK_RAZAO"})	//"Razao Social"
Aadd(aSXB,{"ADK   ","4","02","05",STR0028	,STR0028	,STR0028	,"ADK_RESP"})	//"Responsavel"
Aadd(aSXB,{"ADK   ","4","02","06",STR0082	,STR0082	,STR0082	,'Posicione("SA3",1,xFilial("SA3")+ADK->ADK_RESP,"A3_NOME")'})	//"Nome do Responsavel"	
Aadd(aSXB,{"ADK   ","4","03","01",STR0021	,STR0021	,STR0021	,"ADK_CNPJ"})	//"CNPJ"
Aadd(aSXB,{"ADK   ","4","03","02",STR0017	,STR0017	,STR0017	,"ADK_COD"})	//"Codigo"
Aadd(aSXB,{"ADK   ","4","03","03",STR0019	,STR0019	,STR0019	,"ADK_NOME"}) 	//"Nome"
Aadd(aSXB,{"ADK   ","4","03","04",STR0023	,STR0023	,STR0023	,"ADK_RAZAO"})	//"Razao Social"
Aadd(aSXB,{"ADK   ","4","03","05",STR0028	,STR0028	,STR0028	,"ADK_RESP"})	//"Responsavel"
Aadd(aSXB,{"ADK   ","4","03","06",STR0082	,STR0082	,STR0082	,'Posicione("SA3",1,xFilial("SA3")+ADK->ADK_RESP,"A3_NOME")'})	//"Nome do Responsavel"	
Aadd(aSXB,{"ADK   ","5","01",""  ,""		,""			,""			,"ADK->ADK_COD"})

//----- Consulta SXB - CTOENT - Criacao dos campos - consulta customizada

Aadd(aSXB,{"CTOENT","1","01","RE",STR0083	,STR0083	,STR0083,"AC8"})			//"Contatos"
Aadd(aSXB,{"CTOENT","2","01","01",STR0083	,STR0083	,STR0083,"TkFilAC8()"})		//"Contatos"
Aadd(aSXB,{"CTOENT","5","01",""  ,""		,""			,""		,"AC8->AC8_CODCON"})

dbSelectArea("SXB")
dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
			RecLock("SXB",.T.)
	   
			For j:=1 To Len(aSXB[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
		EndIf
	EndIf
Next i    

Return Nil