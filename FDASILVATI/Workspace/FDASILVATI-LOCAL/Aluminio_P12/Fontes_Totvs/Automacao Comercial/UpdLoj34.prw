#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLOJ34.CH"

#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"
#DEFINE X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo 

User Function UpdLoj34()

PRIVATE cArqEmp     := "SIGAMAT.EMP"
PRIVATE __cInterNet := Nil
PRIVATE aArqUpd		:= {}
PRIVATE aREOPEN		:= {}
PRIVATE cMessage
PRIVATE oMainWnd
PRIVATE oText

Set Dele On

MsgMeter( { | oMeter, oText, oDlg, lEnd | UpdDB( oMeter, oText, oDlg ) }, STR0001, STR0002) //"Processando" //"Aguarde, processando preparação dos arquivos"

Return Nil       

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
Static Function UpdDB(oMeter, oText, oDlg )

Local cFile     := ""									//Nome do arq. de log
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|" 
Local cTexto    := ''									//Texto a ser gravado no Log
Local nRecno    := 0									//Nr. do registro
Local nI        := 0									//Usada em lacos For...Next
Local nX        := 0									//Usada em lacos For...Next
Local aRecnoSM0 := {}     								//Array com os Recnos da tab. de empresas
Local lOpen     := .F.									//Indica se conseguiu fazer a abertura

oMeter:nTotal := 5

//IncMeter(oMeter,oText,"Verificando integridade dos dicionários...")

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
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,,,'FRT')
			nModulo := 13 //SIGATMK
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0003 + SM0->M0_CODIGO+" "+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
	
			//Cria os campos do arquivo no dicionário
			cTexto += STR0004 +CHR(13)+CHR(10) //"Criando campos das tabelas"
			IncMeter(oMeter,oText, STR0005) //"Criando campos das tabelas SL1/SLQ"
			UpdSX3(@cTexto)	
		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen
			
			cTexto := STR0006 +CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME STR0007 SIZE 5,12 //"Mono AS"
			DEFINE MSDIALOG oDlg TITLE STR0008 From 3,0 to 340,417 PIXEL //"Atualizacao concluida com sucesso"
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
	Aviso( STR0009, STR0010, { STR0011 }, 2 ) //"Atencao" //"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !" //"Ok"
EndIf                                 

Return( lOpen )

/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³UpdSX3       ºAutor  ³Vendas Clientes  º Data ³  04/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os campos das tabelas no dicionario de dados.          º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 10                                                º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function UpdSX3(cTexto)

Local aSX3  	:= {}
Local a2SX3		:= {}
Local aEstrut	:= {}
Local a2Estrut	:= {}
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
//³Obtem a proxima ordem do campo para o SLF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTexto += "Tabela: SLF" +CHR(13)+CHR(10)

SX3->(DbSetOrder(1))
SX3->(DbSeek("SLF"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLF"
	cOrdem  := SX3->X3_ORDEM
EndIf 

SX3->(DbSetOrder(2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Opcao de desconto"            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("LF_OPCDESC"))
	cTexto += "		Campo: LF_OPCDESC" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)
	cOrdem  := Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LF_OPCDESC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SLF",;								//Arquivo
		cOrdem,;									//Ordem
		"LF_OPCDESC",;								//Campo
		"N",;										//Tipo
		1,;											//Tamanho
		0,;											//Decimal
		"Opc.Desconto",;							//Titulo				//"País"
		"Opc.Desconto",;							//Titulo SPA
		"Opc.Desconto",;							//Titulo ENG
		"Opcao de desconto",;						//Descricao				//"País do vendedor"
		"Opcao de desconto",;						//Descricao SPA
		"Opcao de desconto",;		 				//Descricao ENG
		"9",;										//Picture
		"",;										//VALID
		X3_USADO_NAOUSADO,;							//USADO
		"",;										//RELACAO
		"",;										//F3
		0,;											//NIVEL
		"’A",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"V",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"",;		  								//CBOX
		"",;		 								//CBOX SPA
		"",;			 					  		//CBOX ENG
		"",;								  		//PICTVAR
		"",;								  		//WHEN
		"",;								  		//INIBRW
		"",;								  		//SXG
		"",;								   		//FOLDER
		"S",;								   		//PYME
		"N",;								   		//IDXSRV
		"N",;										//ORTOGRA
		"N"})								   		//IDXFLD
		
	//Help do Campo LQ_TABELA
	aPHelpPor := {"Opcao para desconto"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PLF_OPCDESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a proxima ordem do campo para o SLF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SB1"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SB1"
	cOrdem  := SX3->X3_ORDEM
EndIf 

SX3->(DbSetOrder(2))

cTexto += "Tabela: SB1" +CHR(13)+CHR(10)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Opcao de desconto"            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("B1_IAT"))
	cTexto += "		Campo: B1_IAT" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)
	cOrdem  := Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LF_OPCDESC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SB1",;								//Arquivo
		cOrdem,;									//Ordem
		"B1_IAT",;									//Campo
		"C",;										//Tipo
		1,;											//Tamanho
		0,;											//Decimal
		"Trunc ou Arr",;							//Titulo				//"País"
		"Trunc ou Arr",;							//Titulo SPA
		"Trunc ou Arr",;							//Titulo ENG
		"Indicador de Arredondamento ou Truncamento (IAT)", ;		//Descricao				//"País do vendedor"
		"Indicador de Arredondamento ou Truncamento (IAT)", ;		//Descricao SPA
		"Indicador de Arredondamento ou Truncamento (IAT)", ;		//Descricao ENG
		"",;										//Picture
		"",;										//VALID
		X3_USADO_EMUSO,;							//USADO
		"",;										//RELACAO
		"",;										//F3
		0,;											//NIVEL
		"",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"A",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"A=Arredondamento;T=Truncamento",;		  	//CBOX
		"",;		 								//CBOX SPA
		"",;			 					  		//CBOX ENG
		"",;								  		//PICTVAR
		"",;								  		//WHEN
		"",;								  		//INIBRW
		"",;								  		//SXG
		"",;								   		//FOLDER
		"S",;								   		//PYME
		"N",;								   		//IDXSRV
		"N",;										//ORTOGRA
		"N"})								   		//IDXFLD
		
	//Help do Campo LQ_TABELA
	aPHelpPor := {"Indicador de Arredondamento ou Truncamento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PLF_OPCDESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Opcao de desconto"            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("B1_IPPT"))
	cTexto += "		Campo: B1_IPPT" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)
	cOrdem  := Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LF_OPCDESC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SB1",;								//Arquivo
		cOrdem,;									//Ordem
		"B1_IPPT",;									//Campo
		"C",;										//Tipo
		1,;											//Tamanho
		0,;											//Decimal
		"Prop ou Terc",;							//Titulo				//"País"
		"Prop ou Terc",;							//Titulo SPA
		"Prop ou Terc",;							//Titulo ENG
		"Indicador de Produção Propria ou de Terceiro (IPPT)", ;		//Descricao				//"País do vendedor"
		"Indicador de Produção Propria ou de Terceiro (IPPT)", ;		//Descricao SPA
		"Indicador de Produção Propria ou de Terceiro (IPPT)", ;		//Descricao ENG
		"",;										//Picture
		"",;										//VALID
		X3_USADO_EMUSO,;							//USADO
		"",;										//RELACAO
		"",;										//F3
		0,;											//NIVEL
		"",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"A",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"P=Propria;T=Terceiros",;		  			//CBOX
		"",;		 								//CBOX SPA
		"",;			 					  		//CBOX ENG
		"",;								  		//PICTVAR
		"",;								  		//WHEN
		"",;								  		//INIBRW
		"",;								  		//SXG
		"",;								   		//FOLDER
		"S",;								   		//PYME
		"N",;								   		//IDXSRV
		"N",;										//ORTOGRA
		"N"})								   		//IDXFLD
		
	//Help do Campo LQ_TABELA
	aPHelpPor := {"Indicador de Producao Propria ou de Terceiro (IPPT)"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PLF_OPCDESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Opcao de desconto"            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("B1_SITTRIB"))
	cTexto += "		Campo: B1_IPPT" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)
	cOrdem  := Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LF_OPCDESC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SB1",;								//Arquivo
		cOrdem,;									//Ordem
		"B1_SITTRIB",;									//Campo
		"C",;										//Tipo
		1,;											//Tamanho
		0,;											//Decimal
		"Sit Trib",;								//Titulo				//"País"
		"Sit Trib",;								//Titulo SPA
		"Sit Trib",;								//Titulo ENG
		"Situacao Tributaria", ;					//Descricao				//"País do vendedor"
		"Situacao Tributaria", ;					//Descricao SPA
		"Situacao Tributaria", ;					//Descricao ENG
		"",;										//Picture
		"",;										//VALID
		X3_USADO_EMUSO,;							//USADO
		"",;										//RELACAO
		"",;										//F3
		0,;											//NIVEL
		"",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"A",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"",;							  			//CBOX
		"",;		 								//CBOX SPA
		"",;			 					  		//CBOX ENG
		"",;								  		//PICTVAR
		"",;								  		//WHEN
		"",;								  		//INIBRW
		"",;								  		//SXG
		"",;								   		//FOLDER
		"S",;								   		//PYME
		"N",;								   		//IDXSRV
		"N",;										//ORTOGRA
		"N"})								   		//IDXFLD
		
	//Help do Campo LQ_TABELA
	aPHelpPor := {"Situacao Tributaria"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PLF_OPCDESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

///////////////////////////////////////


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a proxima ordem do campo para o SB1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SBI"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SBI"
	cOrdem  := SX3->X3_ORDEM
EndIf 

cTexto += "Tabela: SBI" +CHR(13)+CHR(10)

SX3->(DbSetOrder(2))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Opcao de desconto"            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("BI_IAT"))
	cTexto += "		Campo: BI_IAT" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)
	cOrdem  := Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LF_OPCDESC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SBI",;								//Arquivo
		cOrdem,;									//Ordem
		"BI_IAT",;									//Campo
		"C",;										//Tipo
		1,;											//Tamanho
		0,;											//Decimal
		"Trunc ou Arr",;							//Titulo				//"País"
		"Trunc ou Arr",;							//Titulo SPA
		"Trunc ou Arr",;							//Titulo ENG
		"Indicador de Arredondamento ou Truncamento (IAT)", ;		//Descricao				//"País do vendedor"
		"Indicador de Arredondamento ou Truncamento (IAT)", ;		//Descricao SPA
		"Indicador de Arredondamento ou Truncamento (IAT)", ;		//Descricao ENG
		"",;										//Picture
		"",;										//VALID
		X3_USADO_EMUSO,;							//USADO
		"",;										//RELACAO
		"",;										//F3
		0,;											//NIVEL
		"",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"A",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"A=arredondamento;T=Truncamento",;		  	//CBOX
		"",;		 								//CBOX SPA
		"",;			 					  		//CBOX ENG
		"",;								  		//PICTVAR
		"",;								  		//WHEN
		"",;								  		//INIBRW
		"",;								  		//SXG
		"",;								   		//FOLDER
		"S",;								   		//PYME
		"N",;								   		//IDXSRV
		"N",;										//ORTOGRA
		"N"})								   		//IDXFLD
		
	//Help do Campo LQ_TABELA
	aPHelpPor := {"Indicador de Arredondamento ou Truncamento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PLF_OPCDESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Opcao de desconto"            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("BI_IPPT"))
	cTexto += "		Campo: BI_IPPT" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	
	cOrdem  := Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LF_OPCDESC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SBI",;								//Arquivo
		cOrdem,;									//Ordem
		"BI_IPPT",;									//Campo
		"C",;										//Tipo
		1,;											//Tamanho
		0,;											//Decimal
		"Prop ou Terc",;							//Titulo				//"País"
		"Prop ou Terc",;							//Titulo SPA
		"Prop ou Terc",;							//Titulo ENG
		"Indicador de Produção Propria ou de Terceiro (IPPT)", ;		//Descricao				//"País do vendedor"
		"Indicador de Produção Propria ou de Terceiro (IPPT)", ;		//Descricao SPA
		"Indicador de Produção Propria ou de Terceiro (IPPT)", ;		//Descricao ENG
		"",;										//Picture
		"",;										//VALID
		X3_USADO_EMUSO,;							//USADO
		"",;										//RELACAO
		"",;										//F3
		0,;											//NIVEL
		"",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"A",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"P=Propria;T=Terceiros",;		  			//CBOX
		"",;		 								//CBOX SPA
		"",;			 					  		//CBOX ENG
		"",;								  		//PICTVAR
		"",;								  		//WHEN
		"",;								  		//INIBRW
		"",;								  		//SXG
		"",;								   		//FOLDER
		"S",;								   		//PYME
		"N",;								   		//IDXSRV
		"N",;										//ORTOGRA
		"N"})								   		//IDXFLD
		
	//Help do Campo LQ_TABELA
	aPHelpPor := {"Indicador de Producao Propria ou de Terceiro (IPPT)"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PLF_OPCDESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Opcao de desconto"            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("BI_SITTRIB"))
	cTexto += "		Campo: BI_IPPT" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)
	cOrdem  := Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LF_OPCDESC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SBI",;								//Arquivo
		cOrdem,;									//Ordem
		"BI_SITTRIB",;									//Campo
		"C",;										//Tipo
		1,;											//Tamanho
		0,;											//Decimal
		"Sit Trib",;							//Titulo				//"País"
		"Sit Trib",;							//Titulo SPA
		"Sit Trib",;							//Titulo ENG
		"Situacao Tributaria", ;		//Descricao				//"País do vendedor"
		"Situacao Tributaria", ;		//Descricao SPA
		"Situacao Tributaria", ;		//Descricao ENG
		"",;										//Picture
		"",;										//VALID
		X3_USADO_EMUSO,;							//USADO
		"",;										//RELACAO
		"",;										//F3
		0,;											//NIVEL
		"",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"A",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"",;		  			//CBOX
		"",;		 								//CBOX SPA
		"",;			 					  		//CBOX ENG
		"",;								  		//PICTVAR
		"",;								  		//WHEN
		"",;								  		//INIBRW
		"",;								  		//SXG
		"",;								   		//FOLDER
		"S",;								   		//PYME
		"N",;								   		//IDXSRV
		"N",;										//ORTOGRA
		"N"})								   		//IDXFLD
		
	//Help do Campo LQ_TABELA
	aPHelpPor := {"Indicador de Producao Propria ou de Terceiro (IPPT)"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PLF_OPCDESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a proxima ordem do campo para o SFI³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SFI"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SFI"
	cOrdem  := SX3->X3_ORDEM
EndIf 

cTexto += "Tabela: SFI" +CHR(13)+CHR(10)

SX3->(DbSetOrder(2))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Opcao de desconto"            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("FI_DTREDZ"))
	cTexto += "		Campo: FI_DTREDZ" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)
	cOrdem  := Soma1(cOrdem)	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LF_OPCDESC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SFI",;								//Arquivo
		cOrdem,;									//Ordem
		"FI_DTREDZ",;									//Campo
		"D",;										//Tipo
		8,;											//Tamanho
		0,;											//Decimal
		"Dt. Redução Z",;							//Titulo				//"País"
		"Dt. Redução Z",;							//Titulo SPA
		"Dt. Redução Z",;							//Titulo ENG
		"Data Reducao Z", ;		//Descricao				//"País do vendedor"
		"Data Reducao Z", ;		//Descricao SPA
		"Data Reducao Z", ;		//Descricao ENG
		"@D",;										//Picture
		"",;										//VALID
		X3_USADO_EMUSO,;							//USADO
		"",;										//RELACAO
		"",;										//F3
		0,;											//NIVEL
		"",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"A",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"",;							  			//CBOX
		"",;		 								//CBOX SPA
		"",;			 					  		//CBOX ENG
		"",;								  		//PICTVAR
		"",;								  		//WHEN
		"",;								  		//INIBRW
		"",;								  		//SXG
		"",;								   		//FOLDER
		"S",;								   		//PYME
		"N",;								   		//IDXSRV
		"N",;										//ORTOGRA
		"N"})								   		//IDXFLD
		
	//Help do Campo LQ_TABELA
	aPHelpPor := {"Data Reducao Z"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PLF_OPCDESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf

SX3->(DbSetOrder(2))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Opcao de desconto"            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("FI_HRREDZ"))
	cTexto += "		Campo: FI_HRREDZ" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	
	cOrdem  := Soma1(cOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LF_OPCDESC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SFI",;								//Arquivo
		cOrdem,;									//Ordem
		"FI_HRREDZ",;									//Campo
		"C",;										//Tipo
		6,;											//Tamanho
		0,;											//Decimal
		"Hr. Redução Z" ,;							//Titulo				//"País"
		"Hr. Redução Z" ,;							//Titulo SPA
		"Hr. Redução Z" ,;							//Titulo ENG
		"Hr. Redução Z" ,;		//Descricao				//"País do vendedor"
		"Hr. Redução Z" ,;		//Descricao SPA
		"Hr. Redução Z" ,;		//Descricao ENG
		"99:99:99",;										//Picture
		"",;										//VALID
		X3_USADO_EMUSO,;							//USADO
		"",;										//RELACAO
		"",;										//F3
		0,;											//NIVEL
		"",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"A",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"",;							  			//CBOX
		"",;		 								//CBOX SPA
		"",;			 					  		//CBOX ENG
		"",;								  		//PICTVAR
		"",;								  		//WHEN
		"",;								  		//INIBRW
		"",;								  		//SXG
		"",;								   		//FOLDER
		"S",;								   		//PYME
		"N",;								   		//IDXSRV
		"N",;										//ORTOGRA
		"N"})								   		//IDXFLD
		
	//Help do Campo LQ_TABELA
	aPHelpPor := {"Hora Reducao Z"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PLF_OPCDESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a proxima ordem do campo para o SL1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL1"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL1"
	cOrdem  := SX3->X3_ORDEM
EndIf 

cTexto += "Tabela: SL1" +CHR(13)+CHR(10)

SX3->(DbSetOrder(2))
//³Inclui campo "L1_CONTDOC"
If SX3->(DbSeek("L1_CONTDOC"))
	a2Estrut:= {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	:= {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i
	cTexto += "		Campo: L1_CONTDOC" +CHR(13)+CHR(10)
	cTexto += "		Alterado " +CHR(13)+CHR(10)
	
	if aScan(aArqUpd, "SL1") == 0
		aAdd(aArqUpd,"SL1")
	endif
Else
	cTexto += "		Campo: L1_CONTDOC" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	
	cOrdem  := Soma1(cOrdem)
	
	Aadd(aSX3,{;
			'SL1',;
			cOrdem,;
			'L1_CONTDOC',;
			'C',;
			9,;
			0,;
			'N º Cont Doc',;
			'N º Cont Doc',;
			'N º Cont Doc',;
			'Numero Contador do Docume',;
			'Numero Contador do Docume',;
			'Numero Contador do Docume',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'018',;
			'',;
			'',;
			'',;
			'',;
			''})
EndIf

//³Inclui campo "L1_CONTONF"
If SX3->(DbSeek("L1_CONTONF"))
	a2Estrut := {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	 := {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i

	cTexto += "		Campo: L1_CONTONF" +CHR(13)+CHR(10)
	cTexto += "		Alterado "  +CHR(13)+CHR(10)
	
	if aScan(aArqUpd, "SL1") == 0
		aAdd(aArqUpd,"SL1")
	endif
Else
	cTexto += "		Campo: L1_CONTONF" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)
	cOrdem  := Soma1(cOrdem)

	Aadd(aSX3,{;
			'SL1',;
			cOrdem,;
			'L1_CONTONF',;
			'C',;
			9,;
			0,;
			'N° Op. Nao F',;
			'N° Op. Nao F',;
			'N° Op. Nao F',;
			'Numero Op. Nao Fiscal',;
			'Numero Op. Nao Fiscal',;
			'Numero Op. Nao Fiscal',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'018',;
			'',;
			'',;
			'',;
			'',;
			''})
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "L1_CONTRG"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("L1_CONTRG"))
	cTexto += "		Campo: L1_CONTRG" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	
	cOrdem  := Soma1(cOrdem)
	
	Aadd(aSX3,{;
			'SL1',;
			cOrdem,;
			'L1_CONTRG',;
			'C',;
			6,;
			0,;
			'Nº Rel. Gere',;
			'Nº Rel. Gere',;
			'Nº Rel. Gere',;
			'Numero Rel. Gerenciais',;
			'Numero Rel. Gerenciais',;
			'Numero Rel. Gerenciais',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "L1_CONTCDC"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("L1_CONTCDC"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: L1_CONTCDC" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	
 
	Aadd(aSX3,{;
			'SL1',;
			cOrdem,;
			'L1_CONTCDC',;
			'C',;
			6,;
			0,;
			'Nº Com Cre D',;
			'Nº Com Cre D',;
			'Nº Com Cre D',;
			'Numero Com. Cred. Debito',;
			'Numero Com. Cred. Debito',;
			'Numero Com. Cred. Debito',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})
 
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Tabela de preco"              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("L1_TABELA"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: L1_TABELA" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³L1_TABELA         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SL1",;								//Arquivo
		cOrdem,;									//Ordem
		"L1_TABELA",;								//Campo
		"C",;										//Tipo
		3,;											//Tamanho
		0,;											//Decimal
		"Tabela",;									//Titulo				//"País"
		"Tabela",;	 								//Titulo SPA
		"Tabela",;									//Titulo ENG
		"Tabela de preco",;							//Descricao				//"País do vendedor"
		"Tabela de preco",;							//Descricao SPA
		"Tabela de preco",;			 				//Descricao ENG
		"@!",;										//Picture
		"",;										//VALID
		X3_USADO_NAOUSADO,;							//USADO
		"",;										//RELACAO
		"DA0",;										//F3
		0,;											//NIVEL
		"’A",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"V",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"",;		  								//CBOX
		"",;		 								//CBOX SPA
		"",;			 					  		//CBOX ENG
		"",;								  		//PICTVAR
		"",;								  		//WHEN
		"",;								  		//INIBRW
		"",;								  		//SXG
		"",;								   		//FOLDER
		"S",;								   		//PYME
		"N",;								   		//IDXSRV
		"N",;										//ORTOGRA
		"N"})								   		//IDXFLD
		
	//Help do Campo L1_TABELA
	aPHelpPor := {"Tabela de preco"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PL1_TABELA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Tabela de preco"              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("L1_SUBSERI"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: L1_SUBSERI" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³L1_SUBSERI        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SL1",;								//Arquivo
		cOrdem,;									//Ordem
		"L1_SUBSERI",;								//Campo
		"C",;										//Tipo
		3,;											//Tamanho
		0,;											//Decimal
		STR0016,;									//Titulo				//"Sub Serie"
		STR0016,; 									//Titulo SPA
		STR0016,;									//Titulo ENG
		STR0017,;									//Descricao				//"Sub Serie NF"
		STR0017,;									//Descricao SPA
		STR0017,;			 						//Descricao ENG
		"@!",;										//Picture
		"",;										//VALID
		X3_USADO_NAOUSADO,;							//USADO
		"",;										//RELACAO
		"DA0",;										//F3
		0,;											//NIVEL
		"’A",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"V",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"",;		  								//CBOX
		"",;		 								//CBOX SPA
		"",;			 					  		//CBOX ENG
		"",;								  		//PICTVAR
		"",;								  		//WHEN
		"",;								  		//INIBRW
		"",;								  		//SXG
		"",;								   		//FOLDER
		"S",;								   		//PYME
		"N",;								   		//IDXSRV
		"N",;										//ORTOGRA
		"N"})								   		//IDXFLD
		
	//Help do Campo Sub Serie NF
	aPHelpPor := {"Sub Serie NF"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("Sub Serie NF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

/*Inclui campo "L1_DOCCCF"*/
If !SX3->(DbSeek("L1_DOCCCF"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: L1_DOCCCF" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SL1',;
			cOrdem,;
			'L1_DOCCCF',;
			'C',;
			9,;
			0,;
			'N° Comp Canc',;
			'N° Comp Canc',;
			'N° Comp Canc',;
			'Num Comp. Cancelamento',;
			'Num Comp. Cancelamento',;
			'Num Comp. Cancelamento',;
			'',;
			'',;
			X3_USADO_NAOUSADO,;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			' ',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'018',; //X3_GRPSXG
			'',;
			''})
	
	aPHelpPor := {"Num Comp Cancelamento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("Num Comp Cancelamento",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a proxima ordem do campo para o SLQ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLQ"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLQ"
	cOrdem  := SX3->X3_ORDEM
EndIf 
cTexto += "Tabela: SLQ" +CHR(13)+CHR(10)

SX3->(DbSetOrder(2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "LQ_CONTDOC"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->(DbSeek("LQ_CONTDOC"))
	a2Estrut := {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	 := {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i

	cTexto += "		Campo: LQ_CONTDOC" +CHR(13)+CHR(10)
	cTexto += "		Alterado "  +CHR(13)+CHR(10)
	if aScan(aArqUpd, "SLQ") == 0
		aAdd(aArqUpd,"SLQ")
	endif
Else
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: LQ_CONTDOC" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SLQ',;
			cOrdem,;
			'LQ_CONTDOC',;
			'C',;
			9,;
			0,;
			'N º Cont Doc',;
			'N º Cont Doc',;
			'N º Cont Doc',;
			'Numero Contador do Docume',;
			'Numero Contador do Docume',;
			'Numero Contador do Docume',;
			'',;
			'',;
			X3_USADO_NAOUSADO,;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'018',;
			'',;
			'',;
			'',;
			'',;
			''})

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "LQ_CONTONF"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->(DbSeek("LQ_CONTONF"))
	a2Estrut := {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	 := {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i

	cTexto += "		Campo: LQ_CONTONF" +CHR(13)+CHR(10)
	cTexto += "		Alterado "  +CHR(13)+CHR(10)
	
	if aScan(aArqUpd, "SLQ") == 0
		aAdd(aArqUpd,"SLQ")
	endif
Else
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: LQ_CONTONF" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SLQ',;
			cOrdem,;
			'LQ_CONTONF',;
			'C',;
			6,;
			0,;
			'N° Op. Nao F',;
			'N° Op. Nao F',;
			'N° Op. Nao F',;
			'Numero Op. Nao Fiscal',;
			'Numero Op. Nao Fiscal',;
			'Numero Op. Nao Fiscal',;
			'',;
			'',;
			X3_USADO_NAOUSADO,;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "LQ_CONTRG"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("LQ_CONTRG"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: LQ_CONTRG" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SLQ',;
			cOrdem,;
			'LQ_CONTRG',;
			'C',;
			6,;
			0,;
			'Nº Rel. Gere',;
			'Nº Rel. Gere',;
			'Nº Rel. Gere',;
			'Numero Rel. Gerenciais',;
			'Numero Rel. Gerenciais',;
			'Numero Rel. Gerenciais',;
			'',;
			'',;
			X3_USADO_NAOUSADO,;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "LQ_CONTCDC"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("LQ_CONTCDC"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: LQ_CONTCDC" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	
 
	Aadd(aSX3,{;
			'SLQ',;
			cOrdem,;
			'LQ_CONTCDC',;
			'C',;
			6,;
			0,;
			'Nº Com Cre D',;
			'Nº Com Cre D',;
			'Nº Com Cre D',;
			'Numero Com. Cred. Debito',;
			'Numero Com. Cred. Debito',;
			'Numero Com. Cred. Debito',;
			'',;
			'',;
			X3_USADO_NAOUSADO,;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Tabela de preco"              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("LQ_TABELA"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: LQ_TABELA" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LQ_TABELA         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SLQ",;								//Arquivo
		cOrdem,;									//Ordem
		"LQ_TABELA",;								//Campo
		"C",;										//Tipo
		3,;											//Tamanho
		0,;											//Decimal
		"Tabela",;									//Titulo				//"País"
		"Tabela",;	 								//Titulo SPA
		"Tabela",;									//Titulo ENG
		"Tabela de preco",;							//Descricao				//"País do vendedor"
		"Tabela de preco",;							//Descricao SPA
		"Tabela de preco",;			 				//Descricao ENG
		"@!",;										//Picture
		"",;										//VALID
		X3_USADO_NAOUSADO,;							//USADO
		"",;										//RELACAO
		"DA0",;										//F3
		0,;											//NIVEL
		"’A",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"V",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"",;		  								//CBOX
		"",;		 								//CBOX SPA
		"",;			 					  		//CBOX ENG
		"",;								  		//PICTVAR
		"",;								  		//WHEN
		"",;								  		//INIBRW
		"",;								  		//SXG
		"",;								   		//FOLDER
		"S",;								   		//PYME
		"N",;								   		//IDXSRV
		"N",;										//ORTOGRA
		"N"})								   		//IDXFLD
		
	//Help do Campo LQ_TABELA
	aPHelpPor := {"Tabela de preco"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PLQ_TABELA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	
EndIf

/*Inclui campo "LQ_DOCCCF"*/
If !SX3->(DbSeek("LQ_DOCCCF"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: LQ_DOCCCF" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SLQ',;
			cOrdem,;
			'LQ_DOCCCF',;
			'C',;
			9,;
			0,;
			'N° Comp Canc',;
			'N° Comp Canc',;
			'N° Comp Canc',;
			'Num Comp. Cancelamento',;
			'Num Comp. Cancelamento',;
			'Num Comp. Cancelamento',;
			'',;
			'',;
			X3_USADO_NAOUSADO,;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			' ',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'018',; //X3_GRPSXG
			'',;
			''})
	aPHelpPor := {"Num Comp Cancelamento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("Num Comp Cancelamento",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a proxima ordem do campo para o SL2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL2"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL2"
	cOrdem  := SX3->X3_ORDEM
EndIf 

cTexto += "Tabela: SL2" +CHR(13)+CHR(10)

SX3->(DbSetOrder(2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "L2_CODREG"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("L2_CODREG"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: L2_CODREG"  +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SL2',;
			cOrdem,;
			'L2_CODREG',;
			'C',;
			6,;
			0,;
			'Cod. R. Desc',;
			'Cod. R. Desc',;
			'Cod. R. Desc',;
			'Codigo Regra de Desconto' ,;
			'Codigo Regra de Desconto',;
			'Codigo Regra de Desconto',;
			'',;
			'',;
			X3_USADO_NAOUSADO,;	
			"",;				
			"",;
			0,;	
			"’A",;
			"",;
			"",;
			"",;
			"",;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})

EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "L2_VLDESRE"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("L2_VLDESRE"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: L2_VLDESRE"  +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem    +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SL2',;
			cOrdem,;
			'L2_VLDESRE',;
			'N',;
			14,;
			2,;
			'Per Desc Reg',;
			'Per Desc Reg',;
			'Per Desc Reg',;
			'Perce Desconto p/ Regra' ,;
			'Perce Desconto p/ Regra' ,;
			'Perce Desconto p/ Regra' ,;
			'',;
			'',;
			X3_USADO_NAOUSADO,;	
			"",;				
			"",;
			0,;	
			"’A",;
			"",;
			"",;
			"",;
			"",;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})

EndIf
           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a proxima ordem do campo para o SLR³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLR"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLR"
	cOrdem  := SX3->X3_ORDEM
EndIf 

cTexto += "Tabela: SLR" +CHR(13)+CHR(10)

SX3->(DbSetOrder(2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "LR_CODREG"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("LR_CODREG"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: LR_CODREG"  +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SLR',;
			cOrdem,;
			'LR_CODREG',;
			'C',;
			6,;
			0,;
			'Cod. R. Desc',;
			'Cod. R. Desc',;
			'Cod. R. Desc',;
			'Codigo Regra de Desconto' ,;
			'Codigo Regra de Desconto',;
			'Codigo Regra de Desconto',;
			'',;
			'',;
			X3_USADO_NAOUSADO,;	
			"",;				
			"",;
			0,;	
			"’A",;
			"",;
			"",;
			"",;
			"",;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})

EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "LR_VLDESRE"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("LR_VLDESRE"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: LR_VLDESRE"  +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SLR',;
			cOrdem,;
			'LR_VLDESRE',;
			'N',;
			14,;
			2,;
			'Per Desc Reg',;
			'Per Desc Reg',;
			'Per Desc Reg',;
			'Perce Desconto p/ Regra' ,;
			'Perce Desconto p/ Regra' ,;
			'Perce Desconto p/ Regra' ,;
			'',;
			'',;
			X3_USADO_NAOUSADO,;	
			"",;				
			"",;
			0,;	
			"’A",;
			"",;
			"",;
			"",;
			"",;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})

EndIf

SX3->(DbSetOrder(1))
SX3->(DbSeek("SLQ"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLQ"
	cOrdem  := SX3->X3_ORDEM
EndIf 

cTexto += "Tabela: SLQ" +CHR(13)+CHR(10)

SX3->(DbSetOrder(2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Tabela de preco"              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("LQ_SUBSERI"))
	cOrdem	:= Soma1(cOrdem)
	cTexto += "		Campo: LQ_SUBSERI" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³LQ_SUBSERI        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SLQ",;								//Arquivo
		cOrdem,;									//Ordem
		"LQ_SUBSERI",;								//Campo
		"C",;										//Tipo
		3,;											//Tamanho
		0,;											//Decimal
		STR0016,;									//Titulo				//"País"
		STR0016,;	 								//Titulo SPA
		STR0016,;									//Titulo ENG
		STR0017,;									//Descricao				//"País do vendedor"
		STR0017,;									//Descricao SPA
		STR0017,;			 						//Descricao ENG
		"@!",;										//Picture
		"",;										//VALID
		X3_USADO_NAOUSADO,;							//USADO
		"",;										//RELACAO
		"",;										//F3
		0,;											//NIVEL
		"’A",;										//RESERV
		"",;										//CHECK
		"",;										//TRIGGER
		"",;										//PROPRI
		"",;										//BROWSE
		"V",;										//VISUAL
		"R",;										//CONTEXT
		"",;										//OBRIGAT
		"",;										//VLDUSER
		"",;		  								//CBOX
		"",;		 								//CBOX SPA
		"",;			 					  		//CBOX ENG
		"",;								  		//PICTVAR
		"",;								  		//WHEN
		"",;								  		//INIBRW
		"",;								  		//SXG
		"",;								   		//FOLDER
		"S",;								   		//PYME
		"N",;								   		//IDXSRV
		"N",;										//ORTOGRA
		"N"})								   		//IDXFLD
		
	//Help do Campo LQ_TABELA
	aPHelpPor := {STR0016}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PLQ_TABELA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a proxima ordem do campo para o SL2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL2"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL2"
	cOrdem  := SX3->X3_ORDEM
EndIf 

cTexto += "Tabela: SL2" +CHR(13)+CHR(10)

SX3->(DbSetOrder(2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "L2_MARCA"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !SX3->(DbSeek("L2_MARCA"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: L2_MARCA" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SL2',;
			cOrdem,;
			'L2_MARCA',;
			'C',;
			20,;
			0,;
			STR0018,;	//"Marca do Prod"
			STR0018,;
			STR0018,;
			STR0019,;  // "Marca do Produto"
			STR0019,;
			STR0019,;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "L2_TIPO"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("L2_TIPO"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: L2_TIPO" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SL2',;
			cOrdem,;
			'L2_TIPO',;
			'C',;
			5,;
			0,;
			STR0020,; 					// 'Tipo Prod'
			STR0020,;
			STR0020,;
			STR0021,;					//"Tipo de Produto"
			STR0021,;
			STR0021,;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "L2_MODELO"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("L2_MODELO"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: L2_MODELO" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SL2',;
			cOrdem,;
			'L2_MODELO',;
			'C',;
			20,;
			0,;
			STR0022,; // "Modelo Prod"
			STR0022,;
			STR0022,;
			STR0023,; // "Modelo do Produto"
			STR0023,;
			STR0023,;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "L2_ESPECIE"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("L2_ESPECIE"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: L2_ESPECIE" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SL2',;
			cOrdem,;
			'L2_ESPECIE',;
			'C',;
			5,;
			0,;
			STR0024,; // "Especie Prod"
			STR0024,;
			STR0024,;
			STR0025,; // "Especie do Produto"
			STR0025,;
			STR0025,;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Qualidade"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("L2_QUALIDA"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: L2_QUALIDA" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SL2',;
			cOrdem,;
			'L2_QUALIDA',;
			'C',;
			5,;
			0,;
			STR0026,; // "Qualidade"
			STR0026,;
			STR0026,;
			STR0027,; // "Qualidade do Produto"
			STR0027,;
			STR0027,;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a proxima ordem do campo para o SLR³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLR"+"Z",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLR"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 

cTexto += "Tabela: SLR" +CHR(13)+CHR(10)

SX3->(DbSetOrder(2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "LR_MARCA"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("LR_MARCA"))
	cTexto += "		Campo: LR_MARCA" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SLR',;
			cOrdem,;
			'LR_MARCA',;
			'C',;
			20,;
			0,;
			'Marca Prod',;
			'Marca Prod',;
			'Marca Prod',;
			'Marca do Produto',;
			'Marca do Produto',;
			'Marca do Produto',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "LR_TIPO"  			           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("LR_TIPO"))
	cOrdem := Soma1(cOrdem)
	cTexto += "		Campo: LR_TIPO" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SLR',;
			cOrdem,;
			'LR_TIPO',;
			'C',;
			5,;
			0,;
			STR0020,; //'Tipo Prod'
			STR0020,;
			STR0020,;
			STR0021,; // 'Tipo de Produto'
			STR0021,;
			STR0021,;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})
EndIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "LR_MODELO"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("LR_MODELO"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: LR_MODELO" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SLR',;
			cOrdem,;
			'LR_MODELO',;
			'C',;
			20,;
			0,;
			STR0022,; // 'Modelo Prod'
			STR0022,;
			STR0022,;
			STR0023,; // 'Modelo do Produto'
			STR0023,;
			STR0022,;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "LR_ESPECIE"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("LR_ESPECIE"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: LR_ESPECIE" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SLR',;
			cOrdem,;
			'LR_ESPECIE',;
			'C',;
			5,;
			0,;
			STR0024,; // "Especie Prod"
			STR0024,;
			STR0024,;
			STR0025,; // "Especie do Produto"
			STR0025,;
			STR0025,;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})
EndIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Qualidade"  			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("LR_QUALIDA"))
	cOrdem  := Soma1(cOrdem)
	cTexto += "		Campo: LR_QUALIDA" +CHR(13)+CHR(10)
	cTexto += "		Ordem: " + cOrdem  +CHR(13)+CHR(10)	

	Aadd(aSX3,{;
			'SLR',;
			cOrdem,;
			'LR_QUALIDA',;
			'C',;
			5,;
			0,;
			STR0026,; // "Qualidade"
			STR0026,;
			STR0026,;
			STR0027,; // "Qualidade do Produto"
			STR0027,;
			STR0027,;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'V',;
			'R',;
			' ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})
EndIF




If SX3->(DbSeek("ACO_PERDES"))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_VALID	WITH "(M->ACO_PERDES >= 0) .AND. (M->ACO_PERDES < 100)"
	MsUnLock()
EndIf		

If SX3->(DbSeek("ACP_PERDES"))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_VALID	WITH "(M->ACP_PERDES >= 0) .AND. (M->ACP_PERDES < 100)"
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
		Aviso(	STR0012, STR0013+; //"Ocorreu um erro desconhecido durante a atualizacao da tabela : " //". Verifique a integridade do dicionario e da tabela."
				aArqUpd[nx] + STR0014,{STR0014},2) //"Continuar" //"Continuar"
	EndIf
	Conout( dtoc( Date() )+" "+Time() +STR0015+ aArqUpd[nx]) //" Fim da atualização de estruturas "
Next nX
 
Return Nil 
