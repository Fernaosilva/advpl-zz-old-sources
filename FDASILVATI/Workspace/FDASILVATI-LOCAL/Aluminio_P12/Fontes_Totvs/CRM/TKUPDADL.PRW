#INCLUDE "Protheus.ch"
#INCLUDE "TkUpdADJ.ch"

#define X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo 
#define X3_USADO_CPOESPEC 	"€€€€€€€€€€€€€€ "		//Campo especial (MSBLQL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TmkUpdADL ³ Autor ³ Vendas Clientes       ³ Data ³ 18/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao da tabela ADL: Produtos e categorias da oportunida-³±±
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
User Function TkUpdADL()

cArqEmp     := "SIGAMAT.EMP"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	:= {}
PRIVATE aREOPEN	:= {}
PRIVATE oMainWnd
Private oText

Set Dele On

If MsgYesNo("Deseja efetuar a atualização do Dicionário, para criar a tabela de carteira do vendedor(ADL)? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização.",STR0002)//#"Atencao"
	MsgMeter( { | oMeter, oText, oDlg, lEnd | UpdDB( oMeter, oText, oDlg ) }, STR0003, STR0004) //"Processando"###"Aguarde, processando preparação dos arquivos"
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
			//"Criando índices da tabela ADL no dicionário de dados"
			cTexto += STR0007 + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0007)
			UpdSIX()
			//"Criando tabela ADL no dicionário de tabelas"
			cTexto += STR0008 + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0008)
			UpdSX2()
			//Cria os campos do arquivo no dicionário
			//"Criando campos das tabelas ADL"
			cTexto += STR0009 +CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0009)
			UpdSX3()

			//Cria os gatilhos do arquivo no dicionário
			//"Criando gatilhos das tabelas ADL"
//			cTexto += STR0009 +CHR(13)+CHR(10)
//			IncMeter(oMeter,oText,STR0009)
			UpdSX7()
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen
			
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
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Vendas Clientes       ³ Data ³07/01/2003³±±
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
±±ºPrograma  ³UpdSX3       ºAutor  ³Vendas Clientes  º Data ³  27/12/06   º±±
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui campo "Parceiro" no cadastro do produtos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(DbSeek("B1_PARCEI"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a proxima ordem do campo para o SB1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a proxima ordem do campo para o AD2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
		"þA",;						//RESERV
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
		"þA",;						//RESERV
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
		"þA",;						//RESERV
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
		"þA",;						//RESERV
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
		"þA",;						//RESERV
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
		"þA",;						//RESERV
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
		"þA",;						//RESERV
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

If !SX3->(DbSeek("ADL_CODOPO"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_CODOPO     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADL",;				//Arquivo
		"07",;						//Ordem
		"ADL_CODOPO",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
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
		"þA",;						//RESERV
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
		"þA",;						//RESERV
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
		"þA",;						//RESERV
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

SX3->(DbSetOrder(2))
If SX3->(DbSeek("AD7_HORA1"))
	RecLock("SX3",.F.)
	SX3->X3_TRIGGER	:= "S"
	MsUnLock()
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

SX3->(DbSetOrder(2))
If SX3->(DbSeek("ACH_VEND")) .AND. !SIX->(DbSeek("ACH5"))	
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IncMeter  ºAutor  ³Vendas Clientes     º Data ³  11/09/07   º±±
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