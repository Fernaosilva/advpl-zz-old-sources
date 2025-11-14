#INCLUDE "PROTHEUS.CH"
#INCLUDE "TMKUPDACH.CH"

#define X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo
#define X3_USADO_CPOESPEC 	"€€€€€€€€€€€€€€ "			//Campo especial (MSBLQL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TmkUpdACH ³ Autor ³ Vendas Clientes       ³ Data ³ 21/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao de campos novos na tabela ACH                      ³±±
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
User Function TmkUpdACH(lTelaConf)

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
lAtualiza 	:= !lTelaConf .OR. (lTelaConf .AND. MsgYesNo(STR0001,STR0002))//"Deseja efetuar a atualização do Dicionário, para atualizacao da tabela de Suspects(ACH)? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
lShowLog	:= lTelaConf

Set Dele On

If lAtualiza        

	//Executa o update referente as unidades de vendas
	If FindFunction("U_TkUpdSA3")
		
		U_TkUpdSA3(.F.)
		
		If Select("SM0") > 0
			SM0->(DbCloseArea())
		EndIf

	EndIf 

	MsgMeter( { | oMeter, oText, oDlg, lEnd | UpdDB( oMeter, oText, oDlg,lShowLog ) }, STR0003,STR0004)//"Processando"###"Aguarde, processando preparação dos arquivos"
	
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
			cTexto += STR0006+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)//"Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
			//"Criando índices da tabela ADL no dicionário de dados"
			cTexto += "Criando índices da tabela ADL no dicionário de dados" + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,"Criando índices da tabela ADL no dicionário de dados")
			UpdSIX() 
			
			//"Criando tabela ADL no dicionário de tabelas"
			cTexto += "Criando tabela ADL no dicionário de tabelas" + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,"Criando tabela ADL no dicionário de tabelas")
			UpdSX2()
			
			//"Criando campos das tabelas ACH E SUS"
			cTexto += STR0007+CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0007)
			UpdSX3()   

			//"Criando registro na tabela SX5"
			cTexto += STR0008+CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0005)
			UpdSX5() 
			
			UpdSX7()
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen .AND. lShowLog
			
			cTexto := STR0009+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0010 From 3,0 to 340,417 PIXEL//"Atualizacao concluida com sucesso"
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
	Aviso( STR0002, STR0011, { "Ok" }, 2 )//"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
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
Local lNovo		:= .F.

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega ordem para os campos ACH.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("ACI"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM
SX3->(DbSetOrder(2))

If !SX3->(DbSeek("ACH_FATANU"))

	cOrdem	:= Soma1(cOrdem)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACH_FATANU     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACH",;							//Arquivo
		cOrdem,;								//Ordem
		"ACH_FATANU",;	 						//Campo
		"N",;									//Tipo
		14,;									//Tamanho
		2,;										//Decimal
		"Faturamento",;							//Titulo
		"Faturamento",;							//Titulo SPA
		"Faturamento",;		   					//Titulo ENG
		"Faturamento Anual",;					//Descricao
		"Faturamento Anual",;					//Descricao SPA
		"Faturamento Anual",;					//Descricao ENG
		"@E 999,999,999.99",;					//Picture
		"",;									//VALID
		X3_USADO_EMUSO,;						//USADO
		"",;									//RELACAO
		"",;									//F3
		0,;										//NIVEL
		"şA",;									//RESERV
		"",;									//CHECK
		"",;									//TRIGGER
		"S",;									//PROPRI
		"N",;									//BROWSE
		"A",;									//VISUAL
		"R",;									//CONTEXT
		"",;									//OBRIGAT
		"",;									//VLDUSER
		"",;									//CBOX
		"",;									//CBOX SPA
		"",;									//CBOX ENG
		"",;									//PICTVAR
		"",;									//WHEN
		"",;									//INIBRW
		"",;									//SXG
		"",;									//FOLDER
		"S",;									//PYME
		"N",;									//IDXSRV
		"N",;									//ORTOGRA
		"N"})									//IDXFLD
		
	//Help do Campo ACH_FATANU
	aPHelpPor := {"Faturamento Anual do Suspect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_FATANU",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

If !SX3->(DbSeek("ACH_QTFUNC"))

	cOrdem	:= Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACH_QTFUNC     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACH",;					//Arquivo
		cOrdem,;						//Ordem
		"ACH_QTFUNC",;	 				//Campo
		"C",;							//Tipo
		1,;							   	//Tamanho
		0,;								//Decimal
		"Funcionários",;				//Titulo
		"Funcionários",;				//Titulo SPA
		"Funcionários",;				//Titulo ENG
		"Quant. de funcionários",;		//Descricao
		"Quant. de funcionários",;		//Descricao SPA
		"Quant. de funcionários",;		//Descricao ENG
		"@!",;							//Picture
		"Pertence('012345')",;			//VALID
		X3_USADO_EMUSO,;				//USADO
		"",;							//RELACAO
		"",;							//F3
		0,;								//NIVEL
		"şA",;							//RESERV
		"",;							//CHECK
		"",;							//TRIGGER
		"S",;							//PROPRI
		"N",;							//BROWSE
		"A",;							//VISUAL
		"R",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"0= < 50;1= 51 a 200;2= 201 a 500;3= 501 a 1000;4= 1001 a 5000;5= > 5000",;	//CBOX
		"0= < 50;1= 51 a 200;2= 201 a 500;3= 501 a 1000;4= 1001 a 5000;5= > 5000",;	//CBOX SPA
		"0= < 50;1= 51 a 200;2= 201 a 500;3= 501 a 1000;4= 1001 a 5000;5= > 5000",;	//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"",;							//FOLDER
		"S",;							//PYME
		"N",;							//IDXSRV
		"N",;							//ORTOGRA
		"N"})							//IDXFLD
		
	//Help do Campo ACH_QTFUNC
	aPHelpPor := {"Quantidade de funcionários ",;
				  "do Suspect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_QTFUNC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

If !SX3->(DbSeek("ACH_PAIS"))

	cOrdem	:= Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACH_PAIS       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACH",;								//Arquivo
		cOrdem,;									//Ordem
		"ACH_PAIS",;	 							//Campo
		"C",;										//Tipo
		3,;							   				//Tamanho
		0,;											//Decimal
		"País",;									//Titulo
		"País",;									//Titulo SPA
		"País",;									//Titulo ENG
		"País do Suspect",;							//Descricao
		"País do Suspect",;							//Descricao SPA
		"País do Suspect",;							//Descricao ENG
		"@!",;										//Picture
		"Vazio() .OR. ExistCpo('SYA',M->ACH_PAIS)",;//VALID
		X3_USADO_EMUSO,;							//USADO
		"",;										//RELACAO
		"SYA",;										//F3
		0,;											//NIVEL
		"şA",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"S",;										//PROPRI
		"N",;										//BROWSE
		"A",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"",;										//CBOX
		"",;										//CBOX SPA
		"",;										//CBOX ENG
		"",;										//PICTVAR
		"",;										//WHEN
		"",;										//INIBRW
		"",;										//SXG
		"",;										//FOLDER
		"S",;										//PYME
		"N",;										//IDXSRV
		"N",;										//ORTOGRA
		"N"})										//IDXFLD
		
	//Help do Campo ACH_PAIS
	aPHelpPor := {"País do Suspect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_PAIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

If !SX3->(DbSeek("ACH_MIDIA"))

	cOrdem	:= Soma1(cOrdem)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACH_MIDIA      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACH",;												//Arquivo
		cOrdem,;													//Ordem
		"ACH_MIDIA",;	 											//Campo
		"C",;														//Tipo
		6,;							   								//Tamanho
		0,;															//Decimal
		"Mídia",;													//Titulo
		"Mídia",;													//Titulo SPA
		"Mídia",;													//Titulo ENG
		"Mídia pela qual o Suspect conheceu a marca",;				//Descricao
		"Mídia pela qual o Suspect conheceu a marca",;				//Descricao SPA
		"Mídia pela qual o Suspect conheceu a marca",;				//Descricao ENG
		"@!",;										   				//Picture
		"Vazio() .OR. ExistCpo('SUH',M->ACH_MIDIA)",;				//VALID
		X3_USADO_EMUSO,;											//USADO
		"",;														//RELACAO
		"SUH",;														//F3
		0,;															//NIVEL
		"şA",;														//RESERV
		"",;														//CHECK
		"",;														//TRIGGER
		"S",;														//PROPRI
		"N",;														//BROWSE
		"A",;														//VISUAL
		"R",;														//CONTEXT
		"",;														//OBRIGAT
		"",;														//VLDUSER
		"",;														//CBOX
		"",;														//CBOX SPA
		"",;														//CBOX ENG
		"",;														//PICTVAR
		"",;														//WHEN
		"",;														//INIBRW
		"",;														//SXG
		"",;														//FOLDER
		"S",;														//PYME
		"N",;														//IDXSRV
		"N",;														//ORTOGRA
		"N"})														//IDXFLD
		
	//Help do Campo ACH_MIDIA
	aPHelpPor := {"Mídia pela qual o Suspect",;
				  " conheceu a marca"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_MIDIA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

If !SX3->(DbSeek("ACH_OBS"))

	cOrdem	:= Soma1(cOrdem)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACH_OBS        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACH",;												//Arquivo
		cOrdem,;													//Ordem
		"ACH_OBS",;		 											//Campo
		"C",;														//Tipo
		250,;						   								//Tamanho
		0,;															//Decimal
		"Observacao  ",;											//Titulo
		"Observacao  ",;											//Titulo SPA
		"Observacao  ",;											//Titulo ENG
		"Observacao  ",; 											//Descricao
		"Observacao  ",;											//Descricao SPA
		"Observacao  ",;	 										//Descricao ENG
		"",;										   				//Picture
		"",;														//VALID
		X3_USADO_NAOUSADO,;											//USADO
		"",;														//RELACAO
		"",;														//F3
		0,;															//NIVEL
		"şA",;														//RESERV
		"",;														//CHECK
		"",;														//TRIGGER
		"S",;														//PROPRI
		"N",;														//BROWSE
		"V",;														//VISUAL
		"R",;														//CONTEXT
		"",;														//OBRIGAT
		"",;														//VLDUSER
		"",;														//CBOX
		"",;														//CBOX SPA
		"",;														//CBOX ENG
		"",;														//PICTVAR
		"",;														//WHEN
		"",;														//INIBRW
		"",;														//SXG
		"",;														//FOLDER
		"S",;														//PYME
		"N",;														//IDXSRV
		"N",;														//ORTOGRA
		"N"})														//IDXFLD
		
	//Help do Campo ACH_MIDIA
	aPHelpPor := {"Descricao do motivo da   ",;
				  "desqualificacao. "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_OBS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

If !SX3->(DbSeek("ACH_MOTIVO"))

	cOrdem	:= Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACH_MOTIVO     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACH",;				  						//Arquivo
		cOrdem,;					   						//Ordem
		"ACH_MOTIVO",;	 			  						//Campo
		"C",;						   						//Tipo
		TamSx3("X5_CHAVE")[1],;		   						//Tamanho
		0,;							  						//Decimal
		"Motivo Desq.",;			  						//Titulo
		"Motivo Desq.",;			  						//Titulo SPA
		"Motivo Desq.",;			  						//Titulo ENG
		"Motivo da desqualificacao",; 						//Descricao
		"Motivo da desqualificacao",; 						//Descricao SPA
		"Motivo da desqualificacao",;  						//Descricao ENG
		"@!",;						   						//Picture
		"Vazio() .OR. ExistCpo('SX5','A6'+M->ACH_MOTIVO)",;	//VALID
		X3_USADO_NAOUSADO,;			   						//USADO
		"",;					   							//RELACAO
		"",;												//F3
		0,;							 						//NIVEL
		"şA",;												//RESERV
		"",;						 						//CHECK
		"",;						  						//TRIGGER
		"S",;						   						//PROPRI
		"N",;						 						//BROWSE
		"A",;						   						//VISUAL
		"R",;						  						//CONTEXT
		"",;						   						//OBRIGAT
		"",;						  						//VLDUSER
		"",;  												//CBOX
		"",;												//CBOX SPA
		"",;												//CBOX ENG
		"",;				  								//PICTVAR
		"",;			   									//WHEN
		"",;				   								//INIBRW
		"",;					  							//SXG
		"",;												//FOLDER
		"S",;					  							//PYME
		"N",;					  							//IDXSRV
		"N",;												//ORTOGRA
		"N"})						 						//IDXFLD
		
	//Help do Campo ACH_MOTIVO
	aPHelpPor := {"Motivo de desqualificacao  ",;
				  "do Suspect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_MOTIVO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

If !SX3->(DbSeek("ACH_CONCOR"))

	cOrdem	:= Soma1(cOrdem)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACH_CONCOR     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACH",;												//Arquivo
		cOrdem,;													//Ordem
		"ACH_CONCOR",;		 										//Campo
		"C",;														//Tipo
		6,;							   								//Tamanho
		0,;															//Decimal
		"Concorrente ",;											//Titulo
		"Concorrente ",;											//Titulo SPA
		"Concorrente ",;											//Titulo ENG
		"Codigo do Concorrente",;									//Descricao
		"Codigo do Concorrente",;									//Descricao SPA
		"Codigo do Concorrente",;	 								//Descricao ENG
		"",;										   				//Picture
		"Vazio() .OR. ExistCpo('AC3')",;							//VALID
		X3_USADO_NAOUSADO,;											//USADO
		"",;														//RELACAO
		"AC3",;														//F3
		0,;															//NIVEL
		"şA",;														//RESERV
		"",;														//CHECK
		"",;														//TRIGGER
		"S",;														//PROPRI
		"N",;														//BROWSE
		"V",;														//VISUAL
		"R",;														//CONTEXT
		"",;														//OBRIGAT
		"",;														//VLDUSER
		"",;														//CBOX
		"",;														//CBOX SPA
		"",;														//CBOX ENG
		"",;														//PICTVAR
		"",;														//WHEN
		"",;														//INIBRW
		"",;														//SXG
		"",;														//FOLDER
		"S",;														//PYME
		"N",;														//IDXSRV
		"N",;														//ORTOGRA
		"N"})														//IDXFLD
		
	//Help do Campo ACH_CONCOR
	aPHelpPor := {"Codigo do concorrente pa-",;
				  "ra este suspect. "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_CONCOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

If !SX3->(DbSeek("ACH_VEND"))

	cOrdem	:= Soma1(cOrdem)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACH_VEND       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACH",;												//Arquivo
		cOrdem,;													//Ordem
		"ACH_VEND",;		 										//Campo
		"C",;														//Tipo
		6,;							   								//Tamanho
		0,;															//Decimal
		"Vendedor",;												//Titulo
		"Vendedor",;												//Titulo SPA
		"Vendedor",;												//Titulo ENG
		"Codigo do Vendedor",;										//Descricao
		"Codigo do Vendedor",;										//Descricao SPA
		"Codigo do Vendedor",;		 								//Descricao ENG
		"",;										   				//Picture
		"Vazio() .OR. ExistCpo('SA3')",;							//VALID
		X3_USADO_EMUSO,;											//USADO
		"",;														//RELACAO
		"SA3",;														//F3
		0,;															//NIVEL
		"şA",;														//RESERV
		"",;														//CHECK
		"",;														//TRIGGER
		"S",;														//PROPRI
		"N",;														//BROWSE
		"A",;														//VISUAL
		"R",;														//CONTEXT
		"",;														//OBRIGAT
		"",;														//VLDUSER
		"",;														//CBOX
		"",;														//CBOX SPA
		"",;														//CBOX ENG
		"",;														//PICTVAR
		"",;														//WHEN
		"",;														//INIBRW
		"",;														//SXG
		"",;														//FOLDER
		"S",;														//PYME
		"N",;														//IDXSRV
		"N",;														//ORTOGRA
		"N"})														//IDXFLD
		
	//Help do Campo ACH_VEND
	aPHelpPor := {"Codigo do vendedor associ-",;
				  "ado a este suspect. "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACH_VEND",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega ordem para os campos SUS.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SUV"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM
SX3->(DbSetOrder(2))

If !SX3->(DbSeek("US_FATANU"))

	cOrdem	:= Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³US_FATANU      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SUS",;							// Arquivo
		cOrdem,;								// Ordem
		"US_FATANU",;	 						// Campo
		"N",;									// Tipo
		14,;									// Tamanho
		2,;										// Decimal
		"Faturamento",;				   			// Titulo
		"Faturamento",;				   			// Titulo SPA
		"Faturamento",;				   			// Titulo ENG
		"Faturamento Anual",;		// Descricao
		"Faturamento Anual",;		//Descricao SPA
		"Faturamento Anual",;		//Descricao ENG
		"@E 999,999,999.99",;					//Picture
		"",;									//VALID
		X3_USADO_EMUSO,;						//USADO
		"",;									//RELACAO
		"",;									//F3
		0,;										//NIVEL
		"şA",;									//RESERV
		"",;									//CHECK
		"",;									//TRIGGER
		"S",;									//PROPRI
		"S",;									//BROWSE
		"A",;									//VISUAL
		"R",;									//CONTEXT
		"",;									//OBRIGAT
		"",;									//VLDUSER
		"",;									//CBOX
		"",;									//CBOX SPA
		"",;									//CBOX ENG
		"",;									//PICTVAR
		"",;									//WHEN
		"",;									//INIBRW
		"",;									//SXG
		"1",;									//FOLDER
		"S",;									//PYME
		"N",;									//IDXSRV
		"N",;									//ORTOGRA
		"N"})									//IDXFLD
		
	//Help do Campo US_FATANU
	aPHelpPor := {"Faturamento Anual do ",;
				  "Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUS_FATANU",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("US_QTFUNC"))

	cOrdem	:= Soma1(cOrdem)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³US_QTFUNC      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SUS",;								//Arquivo
		cOrdem,;									//Ordem
		"US_QTFUNC",;	 							//Campo
		"C",;										//Tipo
		1,;							   				//Tamanho
		0,;											//Decimal
		"Funcionários",;							//Titulo
		"Funcionários",;							//Titulo SPA
		"Funcionários",;							//Titulo ENG
		"Quant. de funcionários",;	//Descricao
		"Quant. de funcionários",;	//Descricao SPA
		"Quant. de funcionários",;	//Descricao ENG
		"@!",;										//Picture
		"Pertence(012345)",;						//VALID
		X3_USADO_EMUSO,;							//USADO
		"",;										//RELACAO
		"",;										//F3
		0,;											//NIVEL
		"şA",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"S",;										//PROPRI
		"S",;										//BROWSE
		"A",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"0= < 50;1= 51 a 200;2= 201 a 500;3= 501 a 1000;4= 1001 a 5000;5= > 5000",;	//CBOX
		"0= < 50;1= 51 a 200;2= 201 a 500;3= 501 a 1000;4= 1001 a 5000;5= > 5000",;	//CBOX SPA
		"0= < 50;1= 51 a 200;2= 201 a 500;3= 501 a 1000;4= 1001 a 5000;5= > 5000",;	//CBOX ENG
		"",;										//PICTVAR
		"",;										//WHEN
		"",;										//INIBRW
		"",;										//SXG
		"1",;										//FOLDER
		"S",;										//PYME
		"N",;										//IDXSRV
		"N",;										//ORTOGRA
		"N"})										//IDXFLD
		
	//Help do Campo US_QTFUNC
	aPHelpPor := {"Quantidade de funcionários",;
				  " do Prospect"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUS_QTFUNC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("US_PAIS"))

	cOrdem	:= Soma1(cOrdem)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³US_PAIS        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SUS",;								//Arquivo
		cOrdem,;									//Ordem
		"US_PAIS",;	 								//Campo
		"C",;										//Tipo
		3,;							   				//Tamanho
		0,;											//Decimal
		"País",;									//Titulo
		"País",;									//Titulo SPA
		"País",;									//Titulo ENG
		"País do Prospect",;						//Descricao
		"País do Prospect",;						//Descricao SPA
		"País do Prospect",;						//Descricao ENG
		"@!",;										//Picture
		"Vazio() .or. ExistCpo('SYA',M->US_PAIS)",;	//VALID
		X3_USADO_EMUSO,;							//USADO
		"",;										//RELACAO
		"SYA",;										//F3
		0,;											//NIVEL
		"şA",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"S",;										//PROPRI
		"S",;										//BROWSE
		"A",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"",;										//CBOX
		"",;										//CBOX SPA
		"",;										//CBOX ENG
		"",;										//PICTVAR
		"",;										//WHEN
		"",;										//INIBRW
		"",;										//SXG
		"1",;										//FOLDER
		"S",;										//PYME
		"N",;										//IDXSRV
		"N",;										//ORTOGRA
		"N"})										//IDXFLD
		
	//Help do Campo US_PAIS
	aPHelpPor := {"Número da autenticação bancária",;
	               " do documento de arrecadação."}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUS_PAIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

If !SX3->(DbSeek("US_MIDIA"))

	cOrdem	:= Soma1(cOrdem)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³US_MIDIA       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SUS",;												//Arquivo
		cOrdem,;													//Ordem
		"US_MIDIA",;	 											//Campo
		"C",;														//Tipo
		6,;							   								//Tamanho
		0,;															//Decimal
		"Mídia",;													//Titulo
		"Mídia",;													//Titulo SPA
		"Mídia",;													//Titulo ENG
		"Mídia de conhecimento",;	 								//Descricao
		"Mídia de conhecimento",;		 							//Descricao SPA
		"Mídia de conhecimento",;		  							//Descricao ENG
		"@!",;										   				//Picture
		"Vazio() .OR. ExistCpo('SUH',M->US_MIDIA)",;				//VALID
		X3_USADO_EMUSO,;											//USADO
		"",;														//RELACAO
		"SUH",;														//F3
		0,;															//NIVEL
		"şA",;														//RESERV
		"",;														//CHECK
		"",;														//TRIGGER
		"S",;														//PROPRI
		"N",;														//BROWSE
		"A",;														//VISUAL
		"R",;														//CONTEXT
		"",;														//OBRIGAT
		"",;														//VLDUSER
		"",;														//CBOX
		"",;														//CBOX SPA
		"",;														//CBOX ENG
		"",;														//PICTVAR
		"",;														//WHEN
		"",;														//INIBRW
		"",;														//SXG
		"1",;														//FOLDER
		"S",;														//PYME
		"N",;														//IDXSRV
		"N",;														//ORTOGRA
		"N"})														//IDXFLD
		
	//Help do Campo ACH_MIDIA
	aPHelpPor := {"Mídia pela qual o Suspect",;
				  " conheceu a marca"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUS_MIDIA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega ordem para os campos SUS.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("AD2"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM
SX3->(DbSetOrder(2))

If !SX3->(DbSeek("AD1_COMUNI"))

	cOrdem	:= Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD1_COMUNI     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD1",;					  				// Arquivo
		cOrdem,;						  				// Ordem
		"AD1_COMUNI",;	 				   				// Campo
		"C",;											// Tipo
		6,;												// Tamanho
		0,;								   				// Decimal
		"Comunicacao",;				   		 			// Titulo
		"Comunicacion",;			   		 			// Titulo SPA
		"Communicat.",;				   		 			// Titulo ENG
		"Tipo de Comunicacao",;				 			// Descricao
		"Tipo de Comunicacion",;   						//Descricao SPA
		"Communication Type",;	   		  				//Descricao ENG
		"999999",;	 					   				//Picture
		"Vazio() .OR. ExistCpo('SUL',M->AD1_COMUNI)",;	//VALID
		X3_USADO_EMUSO,;					 			//USADO
		"",;											//RELACAO
		"SUL",;											//F3
		0,;												//NIVEL
		"şA",;								 			//RESERV
		"",;								 			//CHECK
		"",;							  				//TRIGGER
		"S",;											//PROPRI
		"N",;											//BROWSE
		"A",;											//VISUAL
		"R",;							   				//CONTEXT
		"",;							 				//OBRIGAT
		"",;							  				//VLDUSER
		"",;								 			//CBOX
		"",;							   				//CBOX SPA
		"",;								 			//CBOX ENG
		"",;								  			//PICTVAR
		"",;								  			//WHEN
		"",;								   			//INIBRW
		"",;								   			//SXG
		"",;											//FOLDER
		"S",;											//PYME
		"N",;								   			//IDXSRV
		"N",;								  			//ORTOGRA
		"N"})								   			//IDXFLD
		
	//Help do Campo US_FATANU
	aPHelpPor := {"Tipo de comunicacao  "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_COMUNI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If SX3->(DbSeek("U5_CODCONT"))
	RecLock("SX3",.F.)
	SX3->X3_VISUAL	:= "A"
	SX3->X3_WHEN	:= "INCLUI"
	SX3->X3_VALID	:= "Tk070Cod(M->U5_CODCONT)"
	MsUnLock()
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Parceiro" no cadastro do produtos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("B1_PARCEI"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a proxima ordem do campo para o SB1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SB2"))
	SX3->(DbSkip(-1))
	cOrdem	:= Soma1(SX3->X3_ORDEM)
	SX3->(DbSetOrder(2))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³B1_PARCEI         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SB1",;				//Arquivo
		cOrdem,;					//Ordem
		"B1_PARCEI",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Parceiro",;				//Titulo
		"Socio",;	 				//Titulo SPA
		"Partner",;					//Titulo ENG
		"Parceiro de Venda",;		//Descricao
		"Socio de la Venta",;		//Descricao SPA
		"Sales Business Partner",;	//Descricao ENG
		"@!",;						//Picture
		"Vazio().OR.ExistCpo('AC4')",;//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"AC4",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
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
		"1",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Parceiro para o produto"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PB1_PARCEI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo cargo no time de vendas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("AD2_CARGO"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a proxima ordem do campo para o AD2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("AD3"))
	SX3->(DbSkip(-1))
	cOrdem	:= Soma1(SX3->X3_ORDEM)
	SX3->(DbSetOrder(2))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD2_CARGO         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD2",;				//Arquivo
		cOrdem,;					//Ordem
		"AD2_CARGO",;				//Campo
		"C",;						//Tipo
		55,;						//Tamanho
		0,;							//Decimal
		"Cargo",;					//Titulo
		"Cargo",;	 				//Titulo SPA
		"Cargo",;					//Titulo ENG
		"Cargo do vendedor",;		//Descricao
		"Cargo do vendedor",;		//Descricao SPA
		"Cargo do vendedor",;		//Descricao ENG
		"",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		"IF(!INCLUI,FT300CARGO(),'')",;	//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"šA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"V",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		  				//CBOX
		"",;						//CBOX SPA
		"",;			 			//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"Ft500Cargo(AD2->AD2_VEND)",;//INIBRW
		"",;						//SXG
		"1",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Cargo do vendedor"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD2_CARGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a proxima ordem do campo para o AD1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("AD2"))
SX3->(DbSkip(-1))
cOrdem	:= SX3->X3_ORDEM
SX3->(DbSetOrder(2))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo 'Canal de vendas' na oportunidade ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("AD1_CANAL"))
	
	cOrdem	:= Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD1_CANAL         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD1",;				//Arquivo
		cOrdem,;					//Ordem
		"AD1_CANAL",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Canal",;					//Titulo
		"Canal",;	 				//Titulo SPA
		"Canal",;					//Titulo ENG
		"Canal de vendas",;			//Descricao
		"Canal de vendas",;			//Descricao SPA
		"Canal de vendas",;			//Descricao ENG
		"@!",;						//Picture
		"Vazio().OR.ExistCpo('ADK')",;//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"ADK",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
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
		"1",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	aPHelpPor := {"Canal de vendas"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_CANAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo 'Motivo de encerramento"   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("AD1_ENCERR"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a proxima ordem do campo para o AD1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cOrdem	:= Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD1_ENCERR        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD1",;				//Arquivo
		cOrdem,;					//Ordem
		"AD1_ENCERR",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Encerramento",;			//Titulo
		"Encerramento",;			//Titulo SPA
		"Encerramento",;			//Titulo ENG
		"Codigo de Encerramento",;	//Descricao
		"Codigo de Encerramento",;	//Descricao SPA
		"Codigo de Encerramento",;	//Descricao ENG
		"@!",;						//Picture
		"Vazio().OR.ExistCpo('SUN')",;//VALID
		X3_USADO_NAOUSADO,;			//USADO
		"",;						//RELACAO
		"SUN",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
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
		
	aPHelpPor := {"Codigo de Encerramento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_ENCERR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo 'Descricao do encerramento"   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("AD1_MEMENC"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a proxima ordem do campo para o AD1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cOrdem	:= Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AD1_MEMENC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AD1",;				//Arquivo
		cOrdem,;					//Ordem
		"AD1_MEMENC",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Descr.Encerr.",;			//Titulo
		"Descr.Encerr.",;			//Titulo SPA
		"Descr.Encerr.",;			//Titulo ENG
		"Descr. de Encerramento",;	//Descricao
		"Descr. de Encerramento",;	//Descricao SPA
		"Descr. de Encerramento",;	//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_NAOUSADO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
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
		
	aPHelpPor := {"Descricao do Encerramento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAD1_MEMENC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

EndIf

If !SX3->(DbSeek("ADL_FILIAL"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_FILIAL        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"01",;						//Ordem
		"ADL_FILIAL",;				//Campo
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
		"",;						//OBRIGAT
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
		
	//Help do Campo ADL_FILIAL
	aPHelpPor := {"Filial do Sistema"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADL_VEND"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_VEND     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"02",;						//Ordem
		"ADL_VEND",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Vendedor",;				//Titulo
		"Vendedor",;				//Titulo SPA
		"Vendedor",;				//Titulo ENG
		"Código do vendedor",;		//Descricao
		"Código do vendedor",;		//Descricao SPA
		"Código do vendedor",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"SA3",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo CC3_COD
	aPHelpPor := {"Código do vendedor "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_VEND",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf              

If !SX3->(DbSeek("ADL_FILENT"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_FILENT        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"03",;						//Ordem
		"ADL_FILENT",;				//Campo
		"C",;						//Tipo
		FWGETTAMFILIAL ,;				//Tamanho
		0,;							//Decimal
		"Filial Ent  ",;			//Titulo
		"Sucursal Ent",;			//Titulo SPA
		"Branch   Ent",;			//Titulo ENG
		"Filial da entidade",;		//Descricao
		"Sucursal",;				//Descricao SPA
		"Branch of the System",;	//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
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
		
	//Help do Campo
	aPHelpPor := {"Filial da entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_FILENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADL_ENTIDA"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_ENTIDA     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"04",;						//Ordem
		"ADL_ENTIDA",;				//Campo
		"C",;						//Tipo
		3,;							//Tamanho
		0,;							//Decimal
		"Entidade",;				//Titulo
		"Entidade",;				//Titulo SPA
		"Entidade",;				//Titulo ENG
		"Sigla da entidade",;		//Descricao
		"Sigla da entidade",;		//Descricao SPA
		"Sigla da entidade",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo CC3_COD
	aPHelpPor := {"Tabela da Entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_ENTIDA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

If !SX3->(DbSeek("ADL_CODENT"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_CODENT     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"05",;						//Ordem
		"ADL_CODENT",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Cod Entidade",;			//Titulo
		"Cod Entidade",;			//Titulo SPA
		"Cod Entidade",;			//Titulo ENG
		"Codigo da entidade",;		//Descricao
		"Codigo da entidade",;		//Descricao SPA
		"Código da entidade",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"001",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo CC3_COD
	aPHelpPor := {"Codigo da Entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_CODENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

If !SX3->(DbSeek("ADL_LOJENT"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_LOJENT     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"06",;						//Ordem
		"ADL_LOJENT",;				//Campo
		"C",;						//Tipo
		2,;							//Tamanho
		0,;							//Decimal
		"Loj.Entidade",;			//Titulo
		"Loj.Entidade",;			//Titulo SPA
		"Loj.Entidade",;			//Titulo ENG
		"Loja da entidade",;		//Descricao
		"Loja da entidade",;		//Descricao SPA
		"Loja da entidade",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"002",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo CC3_COD
	aPHelpPor := {"Loja da Entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_LOJENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
	
EndIf

If !SX3->(DbSeek("ADL_CODOPO")) .OR. (SX3->X3_TAMANHO <> 8)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_CODOPO     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"07",;						//Ordem
		"ADL_CODOPO",;				//Campo
		"C",;						//Tipo
		8,;							//Tamanho
		0,;							//Decimal
		"Cod. Oportu.",;			//Titulo
		"Cod. Oportu.",;			//Titulo SPA
		"Cod. Oportu.",;			//Titulo ENG
		"Codigo da oportunidade",;	//Descricao
		"Codigo da oportunidade",;	//Descricao SPA
		"Codigo da oportunidade",;	//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {"Codigo da oportunidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_CODOPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
	
EndIf

If !SX3->(DbSeek("ADL_CODORC"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_CODORC     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"08",;						//Ordem
		"ADL_CODORC",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Cod. Orcam.",;				//Titulo
		"Cod. Orcam.",;				//Titulo SPA
		"Cod. Orcam.",;				//Titulo ENG
		"Codigo do orcamento",;		//Descricao
		"Codigo da orcamento",;		//Descricao SPA
		"Codigo da orcamento",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {"Codigo do orcamento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADL_CODORC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
	
EndIf

If !SX3->(DbSeek("ADL_CODPRO"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_CODPRO     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"09",;						//Ordem
		"ADL_CODPRO",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Cod.Proposta",;			//Titulo
		"Cod.Proposta",;			//Titulo SPA
		"Cod.Proposta",;			//Titulo ENG
		"Codigo da proposta",;		//Descricao
		"Codigo da proposta",;		//Descricao SPA
		"Codigo da proposta",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo
	aPHelpPor := {"Codigo da proposta"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("ADL_CODPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
	
EndIf

If !SX3->(DbSeek("ADL_NIVE01"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE01     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"10",;						//Ordem
		"ADL_NIVE01",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 01",;				//Titulo
		"Nivel 01",;	 			//Titulo SPA
		"Nivel 01",;				//Titulo ENG
		"Reprs. nivel 01",;			//Descricao
		"Reprs. nivel 01",;			//Descricao SPA
		"Reprs. nivel 01",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf    

If !SX3->(DbSeek("ADL_NIVE02"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE02     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"11",;						//Ordem
		"ADL_NIVE02",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 02",;				//Titulo
		"Nivel 02",;	 			//Titulo SPA
		"Nivel 02",;				//Titulo ENG
		"Reprs. nivel 02",;			//Descricao
		"Reprs. nivel 02",;			//Descricao SPA
		"Reprs. nivel 02",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf    

If !SX3->(DbSeek("ADL_NIVE03"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE03     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"12",;						//Ordem
		"ADL_NIVE03",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 03",;				//Titulo
		"Nivel 03",;	 			//Titulo SPA
		"Nivel 03",;				//Titulo ENG
		"Reprs. nivel 03",;			//Descricao
		"Reprs. nivel 03",;			//Descricao SPA
		"Reprs. nivel 03",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf   

If !SX3->(DbSeek("ADL_NIVE04"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE04     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"13",;						//Ordem
		"ADL_NIVE04",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 04",;				//Titulo
		"Nivel 04",;	 			//Titulo SPA
		"Nivel 04",;				//Titulo ENG
		"Reprs. nivel 04",;			//Descricao
		"Reprs. nivel 04",;			//Descricao SPA
		"Reprs. nivel 04",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf  

If !SX3->(DbSeek("ADL_NIVE05"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE05     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"14",;						//Ordem
		"ADL_NIVE05",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 05",;				//Titulo
		"Nivel 05",;	 			//Titulo SPA
		"Nivel 05",;				//Titulo ENG
		"Reprs. nivel 05",;			//Descricao
		"Reprs. nivel 05",;			//Descricao SPA
		"Reprs. nivel 05",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf

If !SX3->(DbSeek("ADL_NIVE06"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE06     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"15",;						//Ordem
		"ADL_NIVE06",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 06",;				//Titulo
		"Nivel 06",;	 			//Titulo SPA
		"Nivel 06",;				//Titulo ENG
		"Reprs. nivel 06",;			//Descricao
		"Reprs. nivel 06",;			//Descricao SPA
		"Reprs. nivel 06",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf     

If !SX3->(DbSeek("ADL_NIVE07"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE07     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"16",;						//Ordem
		"ADL_NIVE07",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 07",;				//Titulo
		"Nivel 07",;	 			//Titulo SPA
		"Nivel 07",;				//Titulo ENG
		"Reprs. nivel 07",;			//Descricao
		"Reprs. nivel 07",;			//Descricao SPA
		"Reprs. nivel 07",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf
       
If !SX3->(DbSeek("ADL_NIVE08"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE08     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"17",;						//Ordem
		"ADL_NIVE08",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 08",;				//Titulo
		"Nivel 08",;	 			//Titulo SPA
		"Nivel 08",;				//Titulo ENG
		"Reprs. nivel 08",;			//Descricao
		"Reprs. nivel 08",;			//Descricao SPA
		"Reprs. nivel 08",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf

If !SX3->(DbSeek("ADL_NIVE09"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE09     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"18",;						//Ordem
		"ADL_NIVE09",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 09",;				//Titulo
		"Nivel 09",;	 			//Titulo SPA
		"Nivel 09",;				//Titulo ENG
		"Reprs. nivel 09",;			//Descricao
		"Reprs. nivel 09",;			//Descricao SPA
		"Reprs. nivel 09",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf    

If !SX3->(DbSeek("ADL_NIVE10"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE10     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"19",;						//Ordem
		"ADL_NIVE10",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 10",;				//Titulo
		"Nivel 10",;	 			//Titulo SPA
		"Nivel 10",;				//Titulo ENG
		"Reprs. nivel 10",;			//Descricao
		"Reprs. nivel 10",;			//Descricao SPA
		"Reprs. nivel 10",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf

If !SX3->(DbSeek("ADL_NIVE11"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE11     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"20",;						//Ordem
		"ADL_NIVE11",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 11",;				//Titulo
		"Nivel 11",;	 			//Titulo SPA
		"Nivel 11",;				//Titulo ENG
		"Reprs. nivel 11",;			//Descricao
		"Reprs. nivel 11",;			//Descricao SPA
		"Reprs. nivel 11",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf

If !SX3->(DbSeek("ADL_NIVE12"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE12     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"21",;						//Ordem
		"ADL_NIVE12",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 12",;				//Titulo
		"Nivel 12",;	 			//Titulo SPA
		"Nivel 12",;				//Titulo ENG
		"Reprs. nivel 12",;			//Descricao
		"Reprs. nivel 12",;			//Descricao SPA
		"Reprs. nivel 12",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf

If !SX3->(DbSeek("ADL_NIVE13"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE13     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"22",;						//Ordem
		"ADL_NIVE13",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 13",;				//Titulo
		"Nivel 13",;	 			//Titulo SPA
		"Nivel 13",;				//Titulo ENG
		"Reprs. nivel 13",;			//Descricao
		"Reprs. nivel 13",;			//Descricao SPA
		"Reprs. nivel 13",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf

If !SX3->(DbSeek("ADL_NIVE14"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE14     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"23",;						//Ordem
		"ADL_NIVE14",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 14",;				//Titulo
		"Nivel 14",;	 			//Titulo SPA
		"Nivel 14",;				//Titulo ENG
		"Reprs. nivel 14",;			//Descricao
		"Reprs. nivel 14",;			//Descricao SPA
		"Reprs. nivel 14",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf

If !SX3->(DbSeek("ADL_NIVE15"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE15     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"24",;						//Ordem
		"ADL_NIVE15",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel 15",;				//Titulo
		"Nivel 15",;	 			//Titulo SPA
		"Nivel 15",;				//Titulo ENG
		"Reprs. nivel 15",;			//Descricao
		"Reprs. nivel 15",;			//Descricao SPA
		"Reprs. nivel 15",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf

If !SX3->(DbSeek("ADL_NVLSTR"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_NIVE15     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"25",;						//Ordem
		"ADL_NVLSTR",;				//Campo
		"C",;						//Tipo
		30,;						//Tamanho
		0,;							//Decimal
		"Nivel Estr.",;				//Titulo
		"Nivel Estr.",;	 			//Titulo SPA
		"Nivel Estr.",;				//Titulo ENG
		"Nivel na estrutura",;		//Descricao
		"Nivel na estrutura",;		//Descricao SPA
		"Nivel na estrutura",;		//Descricao ENG
		"@!",;						//Picture
		"",;				 		//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"şA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"R",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;		   				//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
EndIf


dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		lNovo	:= !dbSeek(aSX3[i,3])
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			if aScan(aArqUpd, aSX3[i,1] ) == 0
				aAdd(aArqUpd,aSX3[i,1])
			endif				
		EndIf
		RecLock("SX3",lNovo)
		For j:=1 To Len(aSX3[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
	EndIf
Next i    

//Ajuste no tamanho do campo
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("ACH_OBS")  .AND. SX3->X3_TAMANHO > 250
	RecLock("SX3",.F.)
	Replace SX3->X3_TAMANHO With 250
	MsUnlock()
	If aScan(aArqUpd, "ACH" ) == 0
		aAdd(aArqUpd,"ACH")
	EndIf				
EndIf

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
		Aviso(	STR0012,;//"Ocorreu um erro desconhecido durante a atualizacao da tabela : "
				STR0013+;//". Verifique a integridade do dicionario e da tabela."
				aArqUpd[nx] + STR0014,{STR0014},2)//"Continuar"
	EndIf
	Conout( dtoc( Date() )+" "+Time()+STR0015 +aArqUpd[nx])//" Fim da atualização de estruturas "
Next nX    
 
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

oText:SetText( Str(_nMeterAtu) + cText )
bBlock:={|| oMeter:Set(++_nMeterAtu), SysRefresh() }
EVAL(bBlock)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX2       ºAutor  ³Vendas Clientes  º Data ³  27/12/06   º±±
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
Local lSX2	 := .F.
Local cAlias := ''
Local cPath	 := ""
Local cNome	 := ""

aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_MODO","X2_PYME","X2_UNICO"}

Aadd(aSX2,{"ADL",;									   			//X2_CHAVE
	"",;										  				//X2_PATH
	"ADL"+cEmpAnt+"0",;							  				//X2_ARQUIVO
	"Controle de Conta do Vendedor",;			 				//X2_NOME
	"Controle da Conta do Vendedor",;				 			//X2_NOMESPA
	"Controle da Conta do Vendedor",;			  				//X2_NOMEENG
	"C",;														//X2_MODO
	"S",;														//X2_PYME
	""})														//X2_UNICO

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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX5    ºAutor  ³Vendas Clientes     º Data ³  05/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Criacao de registros no SX5                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSX5()

Local aSX5   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local cProxChav	:= StrZero(1,TamSX3("X5_CHAVE")[1])
Local cChavAtu	:= ""
Local lCria		:= .T.

aEstrut := {"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

DbSelectArea("SX5")
DbSetOrder(1)
DbSeek(xFilial("SX5")+"A6")

While !SX5->(Eof()) 					.AND.;
	SX5->X5_FILIAL == xFilial("SX5")	.AND.;
	SX5->X5_TABELA == "A6"				.AND.;
	lCria
	
	cChavAtu	:= AllTrim(SX5->X5_CHAVE)
	
	If cChavAtu > cProxChav
		cProxChav := cChavAtu
	EndIf
	
	If "CONCORR" $ Upper(AllTrim(SX5->X5_DESCRI))
		lCria := .F.
	EndIf
	
	SX5->(DbSkip())
	
End

If lCria

	cProxChav	:= Soma1(cProxChav)	
	Aadd(aSX5,{xFilial("SX5"),;		//X5_FILIAL
		"A6",;						//X5_TABELA
		cProxChav,;					//X5_CHAVE
		"Concorrente",;				//X5_DESCRI
		"Concorrente",;				//X5_DESCSPA
		"Concorrente"})				//X5_DESCENG
	
	dbSelectArea("SX5")
	dbSetOrder(1)
	
	For i:= 1 To Len(aSX5)
		If !DbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
			RecLock("SX5",.T.)
			For j:=1 To Len(aSX5[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf
	Next i
	
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSIX       ºAutor  ³Vendas Clientes  º Data ³  27/12/06   º±±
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

If !SIX->(DbSeek("AD22"))
	AAdd(aSXI,{	"AD2",; 											 			  		//INDICE
				"2",;												 		   	 		//ORDEM 
				"AD2_FILIAL+AD2_VEND+AD2_NROPOR+AD2_REVISA",;							//CHAVE
				"Vendedor+Oportunidade+Revisao",;			 							//DESCRICAO
				"Vendedor+Oportunidade+Revisao",;		  								//DESCSPA
				"Vendedor+Oportunidade+Revisao",;			  							//DESCENG
				"S",;  															 		//PROPRI
				"",;															 		//F3
				"",;															  		//NICKNAME
				"S"})												 			   		//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADL1"))
	AAdd(aSXI,{	"ADL",; 											 			  		//INDICE
				"1",;												 		   	 		//ORDEM 
				"ADL_FILIAL+ADL_CODOPO+ADL_VEND",;										//CHAVE
				"Oportunidade+Vendedor",;					 							//DESCRICAO
				"Oportunidade+Vendedor",;			 	  								//DESCSPA
				"Oportunidade+Vendedor",;		 			  							//DESCENG
				"S",;  															 		//PROPRI
				"",;															 		//F3
				"",;															  		//NICKNAME
				"S"})												 			   		//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADL2"))
	AAdd(aSXI,{	"ADL",; 											 			  		//INDICE
				"2",;												 		   	 		//ORDEM 
				"ADL_FILIAL+ADL_CODORC+ADL_VEND",;										//CHAVE
				"Orcamento+Vendedor",;						 							//DESCRICAO
				"Orcamento+Vendedor",;		   		 	  								//DESCSPA
				"Orcamento+Vendedor",;			 			  							//DESCENG
				"S",;  															 		//PROPRI
				"",;															 		//F3
				"",;															  		//NICKNAME
				"S"})												 			   		//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADL3"))
	AAdd(aSXI,{	"ADL",; 											 			  		//INDICE
				"3",;												 		   	 		//ORDEM 
				"ADL_FILIAL+ADL_CODPRO+ADL_VEND",;										//CHAVE
				"Proposta+Vendedor",;  						 							//DESCRICAO
				"Proposta+Vendedor",;				 	  								//DESCSPA
				"Proposta+Vendedor",;  			 			  							//DESCENG
				"S",;  															 		//PROPRI
				"",;															 		//F3
				"",;													  				//NICKNAME
				"S"})												 			 		//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADL4"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"4",;											   						//ORDEM 
				"ADL_FILIAL+ADL_VEND+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT",;		//CHAVE
				"Fil.Ent+Vendedor+Entidade+Codigo+Loja",;			   		  			//DESCRICAO
				"Fil.Ent+Vendedor+Entidade+Codigo+Loja",;					 			//DESCSPA
				"Fil.Ent+Vendedor+Entidade+Codigo+Loja",;		  			 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADL5"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"5",;											   						//ORDEM 
				"ADL_FILIAL+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT",;				//CHAVE
				"Fil.Ent+Entidade+Codigo+Loja",;					   		  			//DESCRICAO
				"Fil.Ent+Entidade+Codigo+Loja",;							 			//DESCSPA
				"Fil.Ent+Entidade+Codigo+Loja",;				  			 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADL6"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"6",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE01+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT",;	//CHAVE
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;		   		  			//DESCRICAO
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;	  			 			//DESCSPA
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;				 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADL7"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"7",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE02+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT",;	//CHAVE
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;		   		  			//DESCRICAO
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;	  			 			//DESCSPA
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;				 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf  

If !SIX->(DbSeek("ADL8"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"8",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE03+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT",;	//CHAVE
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;		   		  			//DESCRICAO
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;	  			 			//DESCSPA
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;				 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf   

If !SIX->(DbSeek("ADL9"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"9",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE04+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT",;	//CHAVE
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;		   		  			//DESCRICAO
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;	  			 			//DESCSPA
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;				 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf   

If !SIX->(DbSeek("ADLA"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"A",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE05+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT",;	//CHAVE
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;		   		  			//DESCRICAO
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;	  			 			//DESCSPA
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;				 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf  

If !SIX->(DbSeek("ADLB"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"B",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE06+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT",;	//CHAVE
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;		   		  			//DESCRICAO
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;	  			 			//DESCSPA
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;				 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf  

If !SIX->(DbSeek("ADLC"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"C",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE07+ADL_FILENT+ADL_ENTIDA+ADL_CODENT+ADL_LOJENT",;	//CHAVE
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;		   		  			//DESCRICAO
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;	  			 			//DESCSPA
				"Filial+Nivel+Fil.Ent+Entidade+Codigo+Loja",;				 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf  

If !SIX->(DbSeek("ADLD"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"D",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE01+ADL_CODOPO",;									//CHAVE
				"Filial+Nivel+Oportunidade",;						   		  			//DESCRICAO
				"Filial+Nivel+Oportunidade",;								 			//DESCSPA
				"Filial+Nivel+Oportunidade",;					  			 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADLE"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"E",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE02+ADL_CODOPO",;									//CHAVE
				"Filial+Nivel+Oportunidade",;						   		  			//DESCRICAO
				"Filial+Nivel+Oportunidade",;								 			//DESCSPA
				"Filial+Nivel+Oportunidade",;					  			 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADLF"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"F",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE03+ADL_CODOPO",;									//CHAVE
				"Filial+Nivel+Oportunidade",;						   		  			//DESCRICAO
				"Filial+Nivel+Oportunidade",;								 			//DESCSPA
				"Filial+Nivel+Oportunidade",;					  			 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADLG"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"G",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE04+ADL_CODOPO",;									//CHAVE
				"Filial+Nivel+Oportunidade",;						   		  			//DESCRICAO
				"Filial+Nivel+Oportunidade",;								 			//DESCSPA
				"Filial+Nivel+Oportunidade",;					  			 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADLH"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"H",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE05+ADL_CODOPO",;									//CHAVE
				"Filial+Nivel+Oportunidade",;						   		  			//DESCRICAO
				"Filial+Nivel+Oportunidade",;								 			//DESCSPA
				"Filial+Nivel+Oportunidade",;					  			 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADLI"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"I",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE06+ADL_CODOPO",;									//CHAVE
				"Filial+Nivel+Oportunidade",;						   		  			//DESCRICAO
				"Filial+Nivel+Oportunidade",;								 			//DESCSPA
				"Filial+Nivel+Oportunidade",;					  			 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADLJ"))
	AAdd(aSXI,{	"ADL",; 											 					//INDICE
				"J",;											   						//ORDEM 
				"ADL_FILIAL+ADL_NIVE07+ADL_CODOPO",;									//CHAVE
				"Filial+Nivel+Oportunidade",;						   		  			//DESCRICAO
				"Filial+Nivel+Oportunidade",;								 			//DESCSPA
				"Filial+Nivel+Oportunidade",;					  			 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})												  		 			//SHOWPESQ
EndIf

If !SIX->(DbSeek("ACH5"))	
	AAdd(aSXI,{	"ACH",; 											 					//INDICE
				"5",;											   						//ORDEM 
				"ACH_FILIAL+ACH_VEND+ACH_CODIGO+ACH_LOJA",;								//CHAVE
				"Fil.Ent+Vendedor+Codigo+Loja",;					   		  			//DESCRICAO
				"Fil.Ent+Vendedor+Codigo+Loja",;							 			//DESCSPA
				"Fil.Ent+Vendedor+Codigo+Loja",;				  			 			//DESCENG
				"S",;  														   			//PROPRI
				"",;														 			//F3
				"",;												 		  			//NICKNAME
				"S"})	 											  		 			//SHOWPESQ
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX7       ºAutor  ³Vendas Clientes  º Data ³  05/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o gatilho  no dicionario de dados.                     º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSX7()      

Local aSX7 		:= {}														   		//Registros a serem inseridos
Local aEstrut 	:= { "X7_CAMPO"	, "X7_SEQUENC"	, "X7_REGRA"	, "X7_CDOMIN"	,;	//Estrutura do SXA
					 "X7_TIPO"	, "X7_SEEK"		, "X7_ALIAS"	, "X7_ORDEM"	,;
					 "X7_CHAVE"	, "X7_CONDIC"	, "X7_PROPRI"	}
Local nCount																		//Contador utilizado no Loop
Local nItens																		//Total de itens do SXA
Local nCols																			//Colunas do SXA
Local lAchou	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui gatilho no SX7 para preenchimento na selecao do³
//³titulo no telecobranca                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX7")
DbSetOrder(1)

AAdd(aSX7,{	"AD2_VEND" 				   		,;	//X7_CAMPO
			"002"	   				   		,;	//X7_SEQUENC
			"Ft300Cargo(M->AD2_VEND)"  		,;	//X7_REGRA
			"AD2_CARGO"				 		,;	//X7_CDOMIN
			"P"		   				 		,;	//X7_TIPO
			""		   				 		,;	//X7_SEEK
			""						   		,;	//X7_ALIAS
			0								,;	//X7_ORDEM								
			""								,;	//X7_CHAVE
			""								,;	//X7_CONDIC
			"S"				   		   		})	//X7_PROPRI 
			
AAdd(aSX7,{	"AD7_HORA1"						,; //X7_CAMPO
			"001"							,; //X7_SEQUENC
			"Ft320SomHr(M->AD7_HORA1)" 		,;	//X7_REGRA
			"AD7_HORA2"						,; //X7_CDOMIN
			"P"								,; //X7_TIPO
  			""								,; //X7_SEEK
			""								,; //X7_ALIAS
			0								,; //X7_ORDEM
			""								,; //X7_CHAVE
			""								,; //X7_CONDIC
			"S"								}) //X7_PROPRI

AAdd(aSX7,{	"AD8_DTINI"						,; //X7_CAMPO
			"001"							,; //X7_SEQUENC
			"M->AD8_DTINI"					,; //X7_REGRA
			"AD8_DTFIM"						,; //X7_CDOMIN
			"P"								,; //X7_TIPO
			""								,; //X7_SEEK
			""								,; //X7_ALIAS
			0								,; //X7_ORDEM
			""								,; //X7_CHAVE
			""								,; //X7_CONDIC
			"S"								}) //X7_PROPRI 

AAdd(aSX7,{	"AD8_NROPOR"					,; //X7_CAMPO
			"001"							,; //X7_SEQUENC
			'Posicione("AD1",1,xFilial("AD1")+M->AD8_NROPOR,"AD1->AD1_PROSPE")'					,; //X7_REGRA
			"AD8_PROSPE"						,; //X7_CDOMIN
			"P"								,; //X7_TIPO
			"N"								,; //X7_SEEK
			""								,; //X7_ALIAS
			0								,; //X7_ORDEM
			""								,; //X7_CHAVE
			""								,; //X7_CONDIC
			"S"								}) //X7_PROPRI 

AAdd(aSX7,{	"AD8_NROPOR"					,; //X7_CAMPO
			"001"							,; //X7_SEQUENC
			'Posicione("AD1",1,xFilial("AD1")+M->AD8_NROPOR,"AD1->AD1_LOJPRO")'					,; //X7_REGRA
			"AD8_LOJPRO"						,; //X7_CDOMIN
			"P"								,; //X7_TIPO
			"N"								,; //X7_SEEK
			""								,; //X7_ALIAS
			0								,; //X7_ORDEM
			""								,; //X7_CHAVE
			""								,; //X7_CONDIC
			"S"								}) //X7_PROPRI 

AAdd(aSX7,{	"AD8_NROPOR"					,; //X7_CAMPO
			"001"							,; //X7_SEQUENC
			'Posicione("AD1",1,xFilial("AD1")+M->AD8_NROPOR,"AD1->AD1_CODCLI")'					,; //X7_REGRA
			"AD8_CODCLI"						,; //X7_CDOMIN
			"P"								,; //X7_TIPO
			"N"								,; //X7_SEEK
			""								,; //X7_ALIAS
			0								,; //X7_ORDEM
			""								,; //X7_CHAVE
			""								,; //X7_CONDIC
			"S"								}) //X7_PROPRI 

AAdd(aSX7,{	"AD8_NROPOR"					,; //X7_CAMPO
			"001"							,; //X7_SEQUENC
			'Posicione("AD1",1,xFilial("AD1")+M->AD8_NROPOR,"AD1->AD1_LOJCLI")'					,; //X7_REGRA
			"AD8_LOJCLI"						,; //X7_CDOMIN
			"P"								,; //X7_TIPO
			"N"								,; //X7_SEEK
			""								,; //X7_ALIAS
			0								,; //X7_ORDEM
			""								,; //X7_CHAVE
			""								,; //X7_CONDIC
			"S"								}) //X7_PROPRI 

dbSelectArea("SX7")
dbSetOrder(1)
nItens := Len(aSX7)
For nCount := 1 To nItens

	lAchou	:= dbSeek(aSX7[nCount][1]+ Space(10-Len(aSX7[nCount][1])) + aSX7[nCount][2])

	RecLock("SX7",!lAchou)
	For nCols:=1 To Len(aSX7[nCount])
		If FieldPos(aEstrut[nCols])>0
			FieldPut(FieldPos(aEstrut[nCols]),aSX7[nCount,nCols])
		EndIf
	Next nCols
	dbCommit()
	MsUnLock()			

Next nCount

Return Nil