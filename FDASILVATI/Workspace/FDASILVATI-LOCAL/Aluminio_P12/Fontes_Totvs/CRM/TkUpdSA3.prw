#INCLUDE "Protheus.ch"
#INCLUDE "TkUpdSA3.ch"

#define X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo 
#define X3_USADO_CPOESPEC 	"€€€€€€€€€€€€€€ "		//Campo especial (MSBLQL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TmkUpdSA3 ³ Autor ³ Vendas Clientes       ³ Data ³ 04/01/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao da tabela ADJ: Produtos e categorias da oportunida-³±±
±±³          ³de de vendas.                                               ³±±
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
User Function TkUpdSA3(lTelaConf)

Local lAtualiza	:= .F.
Local lShowLog	:= .T.

cArqEmp     := "SIGAMAT.EMP"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	:= {}
PRIVATE aREOPEN	:= {}
PRIVATE oMainWnd
Private oText

Set Dele On

lAtualiza 	:= !lTelaConf .OR. (lTelaConf .AND. MsgYesNo(STR0001,STR0002))//"Deseja efetuar a atualização do Dicionário, para criar os novos campos da tabela de vendedor(SA3)? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização."#"Atencao"
lShowLog	:= lTelaConf

If lAtualiza
	MsgMeter( { | oMeter, oText, oDlg, lEnd | UpdDB( oMeter, oText, oDlg,lShowLog ) }, STR0003, STR0004) //"Processando"###"Aguarde, processando preparação dos arquivos"
EndIf

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdDB        ºAutor  ³Vendas Clientes  º Data ³  04/01/08   º±±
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
	
			//Cria os campos do arquivo no dicionário
			//"Criando campos das tabelas ADJ"
			cTexto += STR0007 +CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0007)
			UpdSX3()	
		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen .AND. lShowLog
			
			cTexto := STR0008+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0009 From 3,0 to 340,417 PIXEL //"Atualizacao concluida com sucesso"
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
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Vendas Clientes       ³ Data ³04/01/2008³±±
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
	Aviso( STR0002, STR0010, { "Ok" }, 2 ) //"Atencao"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX3       ºAutor  ³Vendas Clientes  º Data ³  04/01/08   º±±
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a proxima ordem do campo para o SA3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SA4"))
SX3->(DbSkip(-1))
cOrdem	:= Soma1(SX3->X3_ORDEM)
SX3->(DbSetOrder(2))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "País" no cadastro do vendedor ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("A3_PAIS"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A3_PAIS           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SA3",;								//Arquivo
		cOrdem,;									//Ordem
		"A3_PAIS",;									//Campo
		"C",;										//Tipo
		3,;											//Tamanho
		0,;											//Decimal
		STR0015,;									//Titulo				//"País"
		STR0015,;	 								//Titulo SPA
		STR0015,;									//Titulo ENG
		STR0016,;									//Descricao				//"País do vendedor"
		STR0016,;		  							//Descricao SPA
		STR0016,;					 				//Descricao ENG
		"@!",;										//Picture
		"Vazio() .or. ExistCpo('SYA',M->A3_PAIS)",;	//VALID
		X3_USADO_EMUSO,;							//USADO
		"",;										//RELACAO
		"SYA",;										//F3
		0,;											//NIVEL
		"’A",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"A",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"",;		  							//CBOX
		"",;									//CBOX SPA
		"",;			 						//CBOX ENG
		"",;									//PICTVAR
		"",;									//WHEN
		"",;									//INIBRW
		"",;									//SXG
		"1",;									//FOLDER
		"S",;									//PYME
		"N",;									//IDXSRV
		"N",;									//ORTOGRA
		"N"})									//IDXFLD
		
	//Help do Campo A3_PAIS
	aPHelpPor := {STR0016} //"País do vendedor"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA3_PAIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	cOrdem	:= Alltrim(Str( Val(cOrdem) + 1 ))
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "DDI" no cadastro do vendedor ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("A3_DDI"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A3_DDI            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SA3",;												//Arquivo
		cOrdem,;													//Ordem
		"A3_DDI",;													//Campo
		"C",;														//Tipo
		6,;															//Tamanho
		0,;															//Decimal
		STR0017,;													//Titulo			//"DDI"
		STR0017,; 													//Titulo SPA
		STR0017,;													//Titulo ENG
		STR0018,;													//Descricao			//"DDI do vendedor"
		STR0018,;													//Descricao SPA
		STR0018,;													//Descricao ENG
		"999999",;													//Picture
		"IIF(!EMPTY(M->A3_DDI), ExistCpo('ACJ',M->A3_DDI),.T.)",;	//VALID
		X3_USADO_EMUSO,;											//USADO
		"",;														//RELACAO
		"ACJ",;														//F3
		0,;															//NIVEL
		"’A",;														//RESERV
		"",;														//CHECK
		"",;														//TRIGGER
		"",;														//PROPRI
		"",;														//BROWSE
		"A",;														//VISUAL
		"R",;														//CONTEXT
		"",;														//OBRIGAT
		"",;														//VLDUSER
		"",;		  										   		//CBOX
		"",;														//CBOX SPA
		"",;			 											//CBOX ENG
		"",;														//PICTVAR
		"",;														//WHEN
		"",;														//INIBRW
		"",;														//SXG
		"1",;														//FOLDER
		"S",;														//PYME
		"N",;														//IDXSRV
		"N",;														//ORTOGRA
		"N"})														//IDXFLD
		
	//Help do Campo A3_DDI
	aPHelpPor := {STR0018}//"DDI do vendedor"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA3_DDI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	cOrdem	:= Alltrim(Str( Val(cOrdem) + 1 ))	
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Celular" no cadastro do vendedor ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("A3_CEL"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A3_CEL            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SA3",;					//Arquivo
		cOrdem,;						//Ordem
		"A3_CEL",;						//Campo
		"C",;							//Tipo
		15,;							//Tamanho
		0,;								//Decimal
		STR0019,;						//Titulo			//"Celular"
		STR0019,;	 					//Titulo SPA
		STR0019,;						//Titulo ENG
		STR0020,;	  	 				//Descricao			//"Celular do vendedor"
		STR0020,;	   	   				//Descricao SPA
		STR0020,;	   		  			//Descricao ENG
		"",;							//Picture
		"",;							//VALID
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
		"",;		  					//CBOX
		"",;							//CBOX SPA
		"",;			 				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"1",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo A3_CEL
	aPHelpPor := {STR0020} //"Celular do vendedor"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA3_CEL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	cOrdem	:= Alltrim(Str( Val(cOrdem) + 1 ))	
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Unidade" no cadastro do vendedor ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("A3_UNIDAD"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A3_UNIDAD         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SA3",;						//Arquivo
		cOrdem,;							//Ordem
		"A3_UNIDAD",;						//Campo
		"C",;								//Tipo
		6,;									//Tamanho
		0,;									//Decimal
		STR0021,;							//Titulo			//"Unidade"
		STR0021,;	 						//Titulo SPA
		STR0021,;							//Titulo ENG
		STR0022,;		 					//Descricao			//"Unidade do vendedor"
		STR0022,;							//Descricao SPA
		STR0022,;							//Descricao ENG
		"@!",;								//Picture
		"ExistCpo('ADK',M->A3_UNIDAD)",;	//VALID
		X3_USADO_EMUSO,;					//USADO
		"",;								//RELACAO
		"ADK",;								//F3
		0,;									//NIVEL
		"’A",;								//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"",;								//PROPRI
		"",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;								//OBRIGAT
		"",;								//VLDUSER
		"",;		  						//CBOX
		"",;								//CBOX SPA
		"",;			 					//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"1",;								//FOLDER
		"S",;								//PYME
		"N",;								//IDXSRV
		"N",;								//ORTOGRA
		"N"})								//IDXFLD
		
	//Help do Campo A3_UNIDAD
	aPHelpPor := {STR0022}//"Unidade do vendedor"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA3_UNIDAD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	cOrdem	:= Alltrim(Str( Val(cOrdem) + 1 ))	
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "HandHeld" no cadastro do vendedor ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("A3_HAND"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A3_UNIDAD         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SA3",;					//Arquivo
		cOrdem,;						//Ordem
		"A3_HAND",;						//Campo
		"C",;							//Tipo
		1,;								//Tamanho
		0,;								//Decimal
		STR0023,;						//Titulo			//"HandHeld"
		STR0023,;	 					//Titulo SPA
		STR0023,;	  					//Titulo ENG
		STR0024,;		  				//Descricao			//"Usa HandHeld?"
		STR0024,;						//Descricao SPA
		STR0024,;						//Descricao ENG
		"9",;							//Picture
		"Pertence('12')",;				//VALID
		X3_USADO_EMUSO,;				//USADO
		"'2'",;							//RELACAO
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
		"1=Sim;2=Não",;					//CBOX
		"1=Si;2=No",;					//CBOX SPA
		"1=Yes;2=No",;	 				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"1",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo A3_HAND
	aPHelpPor := {STR0024} //"Usa HandHeld"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA3_HAND",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	cOrdem	:= Alltrim(Str( Val(cOrdem) + 1 ))	
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Qtd. Contas" no cadastro do vendedor ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("A3_QTCONTA"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A3_UNIDAD         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SA3",;					//Arquivo
		cOrdem,;						//Ordem
		"A3_QTCONTA",;					//Campo
		"N",;							//Tipo
		6,;								//Tamanho
		0,;								//Decimal
		STR0025,;						//Titulo			//"Qtd. Contas"
		STR0025,;	 					//Titulo SPA
		STR0025,;						//Titulo ENG
		STR0026,;  						//Descricao			//"Quant. de Contas do Vend."
		STR0026,; 						//Descricao SPA
		STR0026,; 						//Descricao ENG
		"999999",;						//Picture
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
		
	//Help do Campo A3_QTCONTA
	aPHelpPor := {STR0026} //"Quant. de Contas do Vend."
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA3_QTCONTA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	cOrdem	:= Alltrim(Str( Val(cOrdem) + 1 ))	
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo Nivel da estrutura do vendedor     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("A3_NVLSTR")) .OR. (SX3->X3_TAMANHO <> 30)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A3_NVLSTR         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SA3",;					//Arquivo
		cOrdem,;						//Ordem
		"A3_NVLSTR",;					//Campo
		"C",;							//Tipo
		30,;							//Tamanho
		0,;								//Decimal
		"Nvl.Estrutur",;				//Titulo			//"Qtd. Contas"
		"Nvl.Estrutur",;				//Titulo SPA
		"Nvl.Estrutur",;				//Titulo ENG
		"Nivel estrutura de vendas",;	//Descricao			//"Quant. de Contas do Vend."
		"Nivel estrutura de vendas",;	//Descricao SPA
		"Nivel estrutura de vendas",;	//Descricao ENG
		"@!",;							//Picture
		"",;	            			//VALID
		X3_USADO_NAOUSADO,;				//USADO
		"",;							//RELACAO
		"",;							//F3
		0,;								//NIVEL
		"’A",;							//RESERV
		"",;							//CHECK
		"",;							//TRIGGER
		"",;							//PROPRI
		"N",;							//BROWSE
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
		
	cOrdem	:= Alltrim(Str( Val(cOrdem) + 1 ))	
	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo nivel da estrutura de vendas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("A3_NIVEL"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A3_NIVEL          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SA3",;					//Arquivo
		cOrdem,;						//Ordem
		"A3_NIVEL",;					//Campo
		"N",;							//Tipo
		2,;								//Tamanho
		0,;								//Decimal
		"Nivel Estr.",;					//Titulo			//"Qtd. Contas"
		"Nivel Estr.",;	 				//Titulo SPA
		"Nivel Estr.",;					//Titulo ENG
		"Nivel estrutura de vendas",;  	//Descricao			//"Quant. de Contas do Vend."
		"Nivel estrutura de vendas",; 	//Descricao SPA
		"Nivel estrutura de vendas",; 	//Descricao ENG
		"99",;							//Picture
		"",;	            			//VALID
		X3_USADO_NAOUSADO,;				//USADO
		"",;							//RELACAO
		"",;							//F3
		0,;								//NIVEL
		"’A",;							//RESERV
		"",;							//CHECK
		"",;							//TRIGGER
		"",;							//PROPRI
		"N",;							//BROWSE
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
	
	cOrdem	:= Alltrim(Str( Val(cOrdem) + 1 ))	
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega ordem para os campos ACA.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("ACB"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM
SX3->(DbSetOrder(2))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Tip. Superior"  cad. do vendedor  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !SX3->(DbSeek("ACA_TIPSUP"))

	cOrdem := Soma1(cOrdem)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A3_UNIDAD         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACA",;					//Arquivo
		cOrdem,;						//Ordem
		"ACA_TIPSUP",;					//Campo
		"C",;							//Tipo
		6,;								//Tamanho
		0,;								//Decimal
		STR0027,;						//Titulo			//"Tip.Superior"
		STR0027,; 						//Titulo SPA
		STR0027,;						//Titulo ENG
		STR0028,;  						//Descricao			//"Tipo do Superior"
		STR0028,;				        //Descricao SPA
		STR0028,;						//Descricao ENG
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
		
	//Help do Campo A3_QTCONTA
	aPHelpPor := {STR0028} //"Tipo do Superior"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACA_TIPSUP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Lib.Orcamento"  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ACA_LIBORC"))

	cOrdem := Soma1(cOrdem)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACA_LIBORC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACA",;					//Arquivo
		cOrdem,;						//Ordem
		"ACA_LIBORC",;					//Campo
		"C",;							//Tipo
		1,;								//Tamanho
		0,;								//Decimal
		STR0029,;						//Titulo			//"Lib.Orcamen."
		STR0029,; 						//Titulo SPA
		STR0029,;						//Titulo ENG
		STR0030,;	 					//Descricao			//"Libera orcamentos"
		STR0030,;			   		    //Descricao SPA
		STR0030,;						//Descricao ENG
		"@!",;							//Picture
		"Pertence('12')",;     			//VALID
		X3_USADO_EMUSO,;				//USADO
		'"2"',;							//RELACAO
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
		"1=Sim;2=Nao",;        			//CBOX
		"1=Si;2=No",;        			//CBOX SPA
		"1=Yes;2=No",;    				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"2",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo ACA_LIBORC
	aPHelpPor := {STR0031} //"Permissao para liberar orcamentos com bloqueio"
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACA_LIBORC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Propostas"      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ACA_PROPOS"))

	cOrdem := Soma1(cOrdem)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACA_PROPOS        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACA",;					//Arquivo
		cOrdem,;						//Ordem
		"ACA_PROPOS",;					//Campo
		"C",;							//Tipo
		1,;								//Tamanho
		0,;								//Decimal
		STR0032,;  						//Titulo			//"Proposta"
		STR0032,; 						//Titulo SPA
		STR0032,;						//Titulo ENG
		STR0033,; 	   					//Descricao			//"Acessa Proposta  "
		STR0033,;	   		   	  		//Descricao SPA
		STR0033,;						//Descricao ENG
		"@!",;							//Picture
		"Pertence('12')",;     			//VALID
		X3_USADO_EMUSO,;				//USADO
		'"2"',;							//RELACAO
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
		"1=Sim;2=Nao",;        			//CBOX
		"1=Si;2=No",;        			//CBOX SPA
		"1=Yes;2=No",;    				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"2",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo ACA_LIBORC
	aPHelpPor := {STR0034} //"Permissao para acessar as propostas."
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACA_PROPOS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Suspects "      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ACA_ACSUSP"))

	cOrdem := Soma1(cOrdem)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACA_SUSPEC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACA",;					//Arquivo
		cOrdem,;						//Ordem
		"ACA_ACSUSP",;					//Campo
		"C",;							//Tipo
		1,;								//Tamanho
		0,;								//Decimal
		STR0035,; 						//Titulo		//"Suspects"
		STR0035,; 						//Titulo SPA
		STR0035,;						//Titulo ENG
		STR0036,; 						//Descricao
		STR0036,;			   		    //Descricao SPA	//"Acesso Suspects  "
		STR0036,;						//Descricao ENG
		"@!",;							//Picture
		"Pertence('123456789A')",;		//VALID
		X3_USADO_EMUSO,;				//USADO
		'"2"',;							//RELACAO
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
		STR0037,;	        			//CBOX			//"1=Sim;2=Não;3=Inclui,Altera,Exclui;4=Inclui,Altera;5=Inclui,Exclui;6=Altera,Exclui;7=Só inclui;8=Só altera;9=Só exclui;A=Visual"
		STR0037,;	        			//CBOX SPA
		STR0037,;	    				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"2",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo ACA_LIBORC
	aPHelpPor := {STR0038} //"Permissão para acessar os Suspects."
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACA_SUSPEC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Contatos"       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ACA_ACCONT"))

	cOrdem := Soma1(cOrdem)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACA_ACCONT        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACA",;					//Arquivo
		cOrdem,;						//Ordem
		"ACA_ACCONT",;					//Campo
		"C",;							//Tipo
		1,;								//Tamanho
		0,;								//Decimal
		STR0039,;						//Titulo			//"Contatos"
		STR0039,;  						//Titulo SPA
		STR0039,;						//Titulo ENG
		STR0040,; 		  				//Descricao			//"Acesso Contatos  "
		STR0040,;	      		 		//Descricao SPA
		STR0040,;						//Descricao ENG
		"@!",;							//Picture
		"Pertence('123456789A')",;		//VALID
		X3_USADO_EMUSO,;				//USADO
		'"2"',;							//RELACAO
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
		STR0037,;		       			//CBOX		//"1=Sim;2=Não;3=Inclui,Altera,Exclui;4=Inclui,Altera;5=Inclui,Exclui;6=Altera,Exclui;7=Só inclui;8=Só altera;9=Só exclui;A=Visual"
		STR0037,;	        			//CBOX SPA
		STR0037,;	    				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"2",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo ACA_LIBORC
	aPHelpPor := {STR0041} //"Permissão para acessar os Contatos."
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACA_ACCONT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Meta de Vendas" ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ACA_ACMETA"))

	cOrdem := Soma1(cOrdem)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACA_ACMETA        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACA",;					//Arquivo
		cOrdem,;						//Ordem
		"ACA_ACMETA",;					//Campo
		"C",;							//Tipo
		1,;								//Tamanho
		0,;								//Decimal
		STR0042,;						//Titulo		//"Metas de Vendas"
		STR0042,; 						//Titulo SPA
		STR0042,;						//Titulo ENG
		STR0043,;		 				//Descricao		//"Acesso Metas de Vendas "
		STR0043,;					   	//Descricao SPA
		STR0043,;						//Descricao ENG
		"@!",;							//Picture
		"Pertence('123456789A')",;		//VALID
		X3_USADO_EMUSO,;				//USADO
		'"2"',;							//RELACAO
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
		STR0037,;		       			//CBOX			//"1=Sim;2=Não;3=Inclui,Altera,Exclui;4=Inclui,Altera;5=Inclui,Exclui;6=Altera,Exclui;7=Só inclui;8=Só altera;9=Só exclui;A=Visual"
		STR0037,;	        			//CBOX SPA
		STR0037,;	    				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"2",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo ACA_LIBORC
	aPHelpPor := {STR0044} //"Permissão para acessar metas de vendas."
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACA_ACMETA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Produtos"       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ACA_ACPROD"))

	cOrdem := Soma1(cOrdem)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACA_ACPROD        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACA",;					//Arquivo
		cOrdem,;						//Ordem
		"ACA_ACPROD",;					//Campo
		"C",;							//Tipo
		1,;								//Tamanho
		0,;								//Decimal
		STR0045,;						//Titulo			//"Produtos"
		STR0045,; 			  			//Titulo SPA
		STR0045,;						//Titulo ENG
		STR0046,;						//Descricao			//"Acesso Produtos"
		STR0046,;			    		//Descricao SPA
		STR0046,;						//Descricao ENG
		"@!",;							//Picture
		"Pertence('123456789A')",;		//VALID
		X3_USADO_EMUSO,;				//USADO
		'"2"',;							//RELACAO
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
		STR0037,;		       			//CBOX				//"1=Sim;2=Não;3=Inclui,Altera,Exclui;4=Inclui,Altera;5=Inclui,Exclui;6=Altera,Exclui;7=Só inclui;8=Só altera;9=Só exclui;A=Visual"
		STR0037,;   	     			//CBOX SPA
		STR0037,;	    				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"2",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo ACA_LIBORC
	aPHelpPor := {STR0047} //"Permissão para acessar produtos."
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACA_ACPROD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Scripts"      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ACA_SCRIPT"))

	cOrdem := Soma1(cOrdem)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACA_SUSPEC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACA",;					//Arquivo
		cOrdem,;						//Ordem
		"ACA_SCRIPT",;					//Campo
		"C",;							//Tipo
		1,;								//Tamanho
		0,;								//Decimal
		STR0048,;						//Titulo			//"Exec.Scripts"
		STR0048,; 	  					//Titulo SPA
		STR0048,;		  				//Titulo ENG
		STR0049,;						//Descricao			//"Exec. Scripts na WorkArea"
		STR0049,; 						//Descricao SPA
		STR0049,;						//Descricao ENG
		"@!",;							//Picture
		"Pertence('12')",;     			//VALID
		X3_USADO_EMUSO,;				//USADO
		'"2"',;							//RELACAO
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
		"1=Sim;2=Nao",;        			//CBOX
		"1=Si;2=No",;        			//CBOX SPA
		"1=Yes;2=No",;    				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"2",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo ACA_SCRIPT
	aPHelpPor := {{STR0050},{STR0051}} //"Permissao para executar scripts na"###"qualificacao do suspect."
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACA_SCRIPT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf               

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Qual. Susp"   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("ACA_QUASUS"))

	cOrdem := Soma1(cOrdem)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACA_QUASUS        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACA",;					//Arquivo
		cOrdem,;						//Ordem
		"ACA_QUASUS",;					//Campo
		"C",;							//Tipo
		1,;								//Tamanho
		0,;								//Decimal
		"Qual.Supects",;				//Titulo			//"Exec.Scripts"
		"Qual.Supects",;				//Titulo SPA
		"Qual.Supects",;  				//Titulo ENG
		"Qualificar Suspect",;			//Descricao			//"Exec. Scripts na WorkArea"
		"Qualificar Suspect",;			//Descricao SPA
		"Qualificar Suspect",;			//Descricao ENG
		"@!",;							//Picture
		"Pertence('12')",;     			//VALID
		X3_USADO_EMUSO,;				//USADO
		'"2"',;							//RELACAO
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
		"1=Sim;2=Nao",;        			//CBOX
		"1=Si;2=No",;        			//CBOX SPA
		"1=Yes;2=No",;    				//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"2",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo ACA_QUASUS
	aPHelpPor := {"Qualificar Suspect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACA_QUASUS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf              

DbSelectArea("SX3")
DbSetOrder(2)
If SX3->(DbSeek("ACA_ACCLIE"))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_CBOX 	WITH STR0037 //"1=Sim;2=Não;3=Inclui,Altera,Exclui;4=Inclui,Altera;5=Inclui,Exclui;6=Altera,Exclui;7=Só inclui;8=Só altera;9=Só exclui;A=Visual"
	REPLACE SX3->X3_CBOXSPA	WITH STR0037
	REPLACE SX3->X3_CBOXENG	WITH STR0037
	REPLACE SX3->X3_VALID	WITH 'Pertence( "123456789A" )'
	MsUnLock()
EndIf		

If SX3->(DbSeek("ACA_ACPROS"))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_CBOX 	WITH STR0037 //"1=Sim;2=Não;3=Inclui,Altera,Exclui;4=Inclui,Altera;5=Inclui,Exclui;6=Altera,Exclui;7=Só inclui;8=Só altera;9=Só exclui;A=Visual"
	REPLACE SX3->X3_CBOXSPA	WITH STR0037
	REPLACE SX3->X3_CBOXENG	WITH STR0037
	REPLACE SX3->X3_VALID	WITH 'Pertence( "123456789A" )'
	MsUnLock()
EndIf		

If SX3->(DbSeek("ACA_ACCONT"))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_CBOX 	WITH STR0037 //"1=Sim;2=Não;3=Inclui,Altera,Exclui;4=Inclui,Altera;5=Inclui,Exclui;6=Altera,Exclui;7=Só inclui;8=Só altera;9=Só exclui;A=Visual"
	REPLACE SX3->X3_CBOXSPA	WITH STR0037
	REPLACE SX3->X3_CBOXENG	WITH STR0037
	REPLACE SX3->X3_VALID	WITH 'Pertence( "123456789A" )'
	MsUnLock()
EndIf			

If SX3->(DbSeek("ACA_ACSUSP"))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_CBOX 	WITH STR0037 //"1=Sim;2=Não;3=Inclui,Altera,Exclui;4=Inclui,Altera;5=Inclui,Exclui;6=Altera,Exclui;7=Só inclui;8=Só altera;9=Só exclui;A=Visual"
	REPLACE SX3->X3_CBOXSPA	WITH STR0037
	REPLACE SX3->X3_CBOXENG	WITH STR0037
	REPLACE SX3->X3_VALID	WITH 'Pertence( "123456789A" )'
	MsUnLock()
EndIf		

If SX3->(DbSeek("ACA_ACMETA"))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_CBOX 	WITH STR0037 //"1=Sim;2=Não;3=Inclui,Altera,Exclui;4=Inclui,Altera;5=Inclui,Exclui;6=Altera,Exclui;7=Só inclui;8=Só altera;9=Só exclui;A=Visual"
	REPLACE SX3->X3_CBOXSPA	WITH STR0037
	REPLACE SX3->X3_CBOXENG	WITH STR0037
	REPLACE SX3->X3_VALID	WITH 'Pertence( "123456789A" )'
	MsUnLock()
EndIf			

If SX3->(DbSeek("ACA_ACPROD"))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_CBOX 	WITH STR0037 //"1=Sim;2=Não;3=Inclui,Altera,Exclui;4=Inclui,Altera;5=Inclui,Exclui;6=Altera,Exclui;7=Só inclui;8=Só altera;9=Só exclui;A=Visual"
	REPLACE SX3->X3_CBOXSPA	WITH STR0037
	REPLACE SX3->X3_CBOXENG	WITH STR0037
	REPLACE SX3->X3_VALID	WITH 'Pertence( "123456789A" )'
	MsUnLock()
EndIf

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		lNovoReg	:= !dbSeek(aSX3[i,3])
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			if aScan(aArqUpd, aSX3[i,1] ) == 0
				aAdd(aArqUpd,aSX3[i,1])
			endif				
		EndIf
		RecLock("SX3",lNovoReg)
		For j:=1 To Len(aSX3[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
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
		Aviso(	STR0011,STR0012+; //"Ocorreu um erro desconhecido durante a atualizacao da tabela : "### ". Verifique a integridade do dicionario e da tabela."
				aArqUpd[nx] + STR0013,{STR0013},2)//"Continuar"
	EndIf
	Conout( dtoc( Date() )+" "+Time()+STR0014+aArqUpd[nx]) //" Fim da atualização de estruturas "
Next nX
 
Return Nil   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IncMeter  ºAutor  ³Vendas Clientes     º Data ³  04/01/08   º±±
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

oText:SetText( Str(_nMeterAtu) +"-"+ cText )
bBlock:={|| oMeter:Set(++_nMeterAtu), SysRefresh() }
EVAL(bBlock)

Return Nil