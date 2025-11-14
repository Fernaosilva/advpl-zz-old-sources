#INCLUDE "Protheus.ch"
#INCLUDE "UpdRODZ.ch"

#define X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo
#define X3_USADO_CPOESPEC 	"€€€€€€€€€€€€€€ "			//Campo especial (MSBLQL)
#define X3_RESERV_1			"’A"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdRODZ   ³ Autor ³ Deosdete P. Silva     ³ Data ³ 21/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao das tabelas pertinentes ao rodizio de vendedores   ³±±
±±³          ³ no modulo CRM                                              ³±±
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
User Function UpdRODZ(lTelaConf)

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
           
lAtualiza 	:= !lTelaConf .OR. (lTelaConf .AND. MsgYesNo(STR0001,STR0002)) //"Deseja efetuar a atualização do Dicionário, para criar o cadastro (ADG, ADH e ADI) do rodizio.  Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
lShowLog	:= lTelaConf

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
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 13 //SIGATMK
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0006 + SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//"Criando índices das tabelas no dicionário de dados"
			cTexto += STR0007 + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0007)
			UpdSIX()
			//"Criando tabelas no dicionário de tabelas"
			cTexto += STR0008 + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0008)
			UpdSX2()
			//Cria os campos do arquivo no dicionário
			//"Criando campos das tabelas "
			cTexto += STR0009 +CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0009)
			UpdSX3()
			
			//Cria SXB para as tabelas 
			UpdSXB()

			//Cria SX7 para tabelas
			UpdSX7()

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
Local cF3		:= ""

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
				
#IFDEF TOP
	cF3	:= "ROD001"
#ELSE
	cF3	:= "ROD"
#ENDIF

DbSelectArea("SX3")
DbSetOrder(2)

If !SX3->(DbSeek("AG7_FILIAL"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADG_FILIAL        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG7",;				//Arquivo
		"01",;						//Ordem
		"AG7_FILIAL",;				//Campo
		"C",;						//Tipo
		2,;							//Tamanho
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
		
	//Help do Campo AG7_FILIAL
	aPHelpPor := {"Filial do Sistema"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG7_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("AG7_DATA"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ AG5_DTRES        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG7",;				//Arquivo
	"02",;							//Ordem
	"AG7_DATA",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Dt.Inclusao",;				//Titulo
	"Dt.Inclusao",;	 			//Titulo SPA
	"Dt.Inclusao",;				//Titulo ENG
	"Dt.Incl. do Rodizio",;	//Descricao
	"Dt.Incl. do Rodizio",;	//Descricao SPA
	"Dt.Incl. do Rodizio",;	//Descricao ENG
	"@D",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	X3_RESERV_1,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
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
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Data do processamento do Rodizio"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG7_DATA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

If !SX3->(DbSeek("AG7_HORA"))

	Aadd(aSX3,{"AG7",;									//Arquivo
		"03",;										//Ordem
		"AG7_HORA",;									//Campo
		"C",;					   						//Tipo
		8,;						 						//Tamanho
		0,;						  						//Decimal
		"Hr rodizio",;			  						//Titulo
		"Hr rodizio",;			 						//Titulo SPA
		"Hr rodizio",;		   							//Titulo ENG
		"Hr rodizio",;		  							//Descricao
		"Hr rodizio",;  		  						//Descricao SPA
		"Hr rodizio",;	 	 							//Descricao ENG
		"99:99",;			  							//Picture
		"",;											//VALID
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
		
	aPHelpPor := {"Horario que o Rodizio foi processado"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG7_HORA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	
EndIf

If !SX3->(DbSeek("AG7_VEND"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_VEND     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG7",;				//Arquivo
		"04",;						//Ordem
		"AG7_VEND",;				//Campo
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
	PutHelp("PAG7_VEND",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf  

If !SX3->(DbSeek("AG7_EXEC"))
	Aadd(aSX3,{"AG7",;				//Arquivo
	"05",;						//Ordem
	"AG7_EXEC",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Exec Rodiz",;				//Titulo
	"Exec Rodiz",;	 			//Titulo SPA
	"Exec Rodiz",;				//Titulo ENG
	"Exec Rodizio",;			//Descricao
	"Exec Rodizio",;	//Descricao SPA
	"Exec Rodizio",;	//Descricao ENG
	"@!",;						//Picture
	"Pertence('1234')",;		//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	X3_RESERV_1,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Exec rodiz;2=Pulou;3=Vend Padrao;4=Vend Manual",;	//CBOX
	"1=Exec rodiz;2=Pulou;3=Vend Padrao;4=Vend Manual",;	//CBOX SPA
	"1=Exec rodiz;2=Pulou;3=Vend Padrao;4=Vend Manual",;    //CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"LOG de Status do rodizio: 1=Exec rodiz;2=Pulou;3=Vend Padrao;4=Vend Manual"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("AG7_EXEC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

If !SX3->(DbSeek("AG7_COD"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADL_VEND     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG7",;				//Arquivo
		"06",;						//Ordem
		"AG7_COD",;					//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Cod. Entid",;				//Titulo
		"Cod. Entid",;				//Titulo SPA
		"Cod. Entid",;				//Titulo ENG
		"Codigo da Entidade",;		//Descricao
		"Codigo da Entidade",;		//Descricao SPA
		"Código da Entidade",;		//Descricao ENG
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
	aPHelpPor := {"Código da entidade "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG7_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

If !SX3->(DbSeek("ADG_FILIAL"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADG_FILIAL        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADG",;				//Arquivo
		"01",;						//Ordem
		"ADG_FILIAL",;				//Campo
		"C",;						//Tipo
		2,;							//Tamanho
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
		
	//Help do Campo ADG_FILIAL
	aPHelpPor := {"Filial do Sistema"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADG_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADG_COD"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADG_COD        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADG",;				//Arquivo
		"02",;						//Ordem
		"ADG_COD",;					//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Código ",;	        		//Titulo
		"Código ",;			        //Titulo SPA
		"Código ",;	         		//Titulo ENG
		"Código da Regra  ",;		//Descricao
		"Código da Regra  ",;		//Descricao SPA
		"Código da Regra  ",;		//Descricao ENG
		"@!",;      				//Picture
		"ExistChav('ADG')",;		//VALID
		X3_USADO_EMUSO,;			//USADO
		"GetSx8Num('ADG','ADG_COD')",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"€",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;			     		//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo ADG_COD
	aPHelpPor := {"Codigo da regra de rodizio  ",;
				  "                                  "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADG_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

If !SX3->(DbSeek("ADG_CODVEN"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADG_CODVEN          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADG",;				//Arquivo
		"03",;						//Ordem
		"ADG_CODVEN",;				//Campo
		"C",;						//Tipo
		6,;			     			//Tamanho
		0,;							//Decimal
		"Vendedor    ",;			//Titulo
		"Vendedor    ",;			//Titulo SPA
		"Vendedor    ",;			//Titulo ENG
		"Codigo do vendedor      ",;//Descricao
		"Codigo do vendedor      ",;//Descricao SPA
		"Codigo do vendedor     ",;//Descricao ENG
		"@!",;						//Picture
		"vazio().or.(existcpo('SA3') .And. ExistChav('ADG',M->ADG_CODVEN,3))",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"SA3",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"S",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"A",;						//VISUAL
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
		
	//Help do Campo CC3_DESC
	aPHelpPor := {"Codigo do vendedor      "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADG_CODVEN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf

If !SX3->(DbSeek("ADG_NOME"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|ADG_NOME          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADG",;				//Arquivo
		"04",;						//Ordem
		"ADG_NOME",;				//Campo
		"C",;						//Tipo
		30,;							//Tamanho
		0,;							//Decimal
		"Nome Ven",;			//Titulo
		"Nome Ven",;			//Titulo SPA
		"Nome Ven",;			//Titulo ENG
		"Nome do vendedor  ",;		//Descricao
		"Nome do vendedor  ",;		//Descricao SPA
		"Nome do vendedor  ",;		//Descricao ENG
		"@!",;						//Picture
		"",;		            	//VALID
		X3_USADO_CPOESPEC,;			//USADO
		"IIf(!INCLUI,Posicione('SA3',1,xFilial('SA3') + ADG->ADG_CODVEN,'A3_NOME'),'')",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"†À",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"V",;						//VISUAL
		"V",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		                //CBOX
		"",;		        		//CBOX SPA
		"",;			        	//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"Posicione('SA3',1,xFilial('SA3') + ADG->ADG_CODVEN,'A3_NOME')",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
   		"N"})						//IDXFLD
		
	//Help do Campo ADG_NOME
	aPHelpPor := {"Nome do vendedor"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADG_NOME",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADG_DESREG"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADG_DESREG        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADG",;				//Arquivo
		"05",;						//Ordem
		"ADG_DESREG",;				//Campo
		"C",;						//Tipo
		30,;							//Tamanho
		0,;							//Decimal
		"Descricao",;		//Titulo
		"Descricao",;				//Titulo SPA
		"Descricao",;				//Titulo ENG
		"Descricao da Regra ",;			//Descricao
		"Descricao da Regra ",;     //Descricao SPA
		"Descricao da Regra ",;			//Descricao ENG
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
		"S",;						//BROWSE
		"A",;						//VISUAL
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
		
	//Help do Campo ADG_DESREG
	aPHelpPor := {"Descricao da regra"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADG_DESREG",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf

If !SX3->(DbSeek("ADG_POSICA"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADG_DESREG        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADG",;				//Arquivo
		"06",;						//Ordem
		"ADG_POSICA",;				//Campo
		"C",;						//Tipo
		4,;						//Tamanho
		0,;							//Decimal
		"Posicao",;		//Titulo
		"Posicao",;		//Titulo SPA
		"Posicao",;		//Titulo ENG
		"Posicao na fila",;	//Descricao
		"Posicao na fila",;	//Descricao SPA
		"Posicao na fila",;	//Descricao ENG
		"",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;                      	//RELACAO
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
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo ADG_POSICA
	aPHelpPor := {"Posicao na fila"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADG_POSICA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf


If !SX3->(DbSeek("ADG_CTASUB"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADG_CTASUB        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADG",;				//Arquivo
		"07",;						//Ordem
		"ADG_CTASUB",;				//Campo
		"C",;						//Tipo
		1,;							//Tamanho
		0,;							//Decimal
		"Contas",;			//Titulo
		"Contas",;			//Titulo SPA
		"Contas",;			//Titulo ENG
		"Contas subordinados",;		//Descricao
		"Contas subordinados",;		//Descricao SPA
		"Contas subordinados",;		//Descricao ENG
		"",;						//Picture
		"Pertence('123')",;			//VALID
		X3_USADO_EMUSO,;			//USADO
		"'3'",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"A",;						//VISUAL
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
		
	//Help do Campo ADG_CTASUB
	aPHelpPor := {"Contas subordinados"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADG_CTASUB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf



//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela ADH³
//ÀÄÄÄÄÄÄÄÄÄÄÙ



If !SX3->(DbSeek("ADH_FILIAL"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADH_FILIAL        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADH",;				//Arquivo
		"01",;						//Ordem
		"ADH_FILIAL",;				//Campo
		"C",;						//Tipo
		2,;							//Tamanho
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
		
	//Help do Campo ADH_FILIAL
	aPHelpPor := {"Filial do Sistema"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADH_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADH_COD"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADH_COD        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADH",;				//Arquivo
		"02",;						//Ordem
		"ADH_COD",;					//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Código ",;	        		//Titulo
		"Código ",;			        //Titulo SPA
		"Código ",;	         		//Titulo ENG
		"Código da Regra  ",;		//Descricao
		"Código da Regra  ",;		//Descricao SPA
		"Código da Regra  ",;		//Descricao ENG
		"",;	 					//Picture
		"",;  						//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"€",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"INCLUI",; 					//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo ADH_COD
	aPHelpPor := {"Codigo da regra  ",;
				  "                                  "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADH_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf

If !SX3->(DbSeek("ADH_NUMITE"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADH_NUMITE        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADH",;				//Arquivo
		"03",;						//Ordem
		"ADH_NUMITE",;				//Campo
		"C",;						//Tipo
		4,;						//Tamanho
		0,;							//Decimal
		"Item    ",;			//Titulo
		"Item    ",;			//Titulo SPA
		"Item    ",;			//Titulo ENG
		"Sequencia do item     ",;//Descricao
		"Sequencia do item     ",;//Descricao SPA
		"Sequencia do item     ",;//Descricao ENG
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
		"S",;						//BROWSE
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
		
	//Help do Campo ADH_NUMITE
	aPHelpPor := {"Sequencia do item      "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADH_NUMITE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf

If !SX3->(DbSeek("ADH_TIPREG"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADH_TIPREG        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADH",;				//Arquivo
		"04",;						//Ordem
		"ADH_TIPREG",;				//Campo
		"C",;						//Tipo
		2,;							//Tamanho
		0,;							//Decimal
		"Tipo regra    ",;			//Titulo
		"Tipo regra    ",;			//Titulo SPA
		"Tipo regra    ",;			//Titulo ENG
		"Tipo de regra  ",;		//Descricao
		"Tipo de regra  ",;		//Descricao SPA
		"Tipo de regra  ",;		//Descricao ENG
		"@!",;						//Picture
		"FA571F3()",;		       	//VALID
		X3_USADO_CPOESPEC,;			//USADO
		"",;						//RELACAO
		"ADI",;						//F3
		0,;							//NIVEL
		"†À",;						//RESERV
		"",;						//CHECK
		"S",;						//TRIGGER
		"",;						//PROPRI
		"",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"€",;						//OBRIGAT
		"",;						//VLDUSER
		"",;		                //CBOX
		"",;		        		//CBOX SPA
		"",;			        	//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo ADH_TIPREG
	aPHelpPor := {"Tipo de regra"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADH_TIPREG",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADH_TIPDES"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADG_DESREG        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADH",;				//Arquivo
		"05",;						//Ordem
		"ADH_TIPDES",;				//Campo
		"C",;						//Tipo
		40,;							//Tamanho
		0,;							//Decimal
		"Descricao",;		//Titulo
		"Descricao",;				//Titulo SPA
		"Descricao",;				//Titulo ENG
		"Descricao da Regra ",;			//Descricao
		"Descricao da Regra ",;     //Descricao SPA
		"Descricao da Regra ",;			//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		'IF(INCLUI,"",GetAdvFVal("ADI","ADI_DESCRI",xFilial("ADI")+ADH->ADH_TIPREG,1,""))',;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"V",;						//CONTEXT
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
		
	//Help do Campo ADG_DESREG
	aPHelpPor := {"Descricao da regra"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADH_TIPDES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf

If !SX3->(DbSeek("ADH_FAIXDE"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADH_FAIXDE        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADH",;				//Arquivo
		"06",;						//Ordem
		"ADH_FAIXDE",;				//Campo
		"C",;						//Tipo
		15,;						//Tamanho
		0,;							//Decimal
		"Faixa de",;		//Titulo
		"Faixa de",;		//Titulo SPA
		"Faixa de",;		//Titulo ENG
		"Faixa de",;	//Descricao
		"Faixa de",;	//Descricao SPA
		"Faixa de",;	//Descricao ENG
		"@!",;						//Picture
		"fa571Vld()",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;							//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"A",;						//VISUAL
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
		
	//Help do Campo ADH_FAIXDE
	aPHelpPor := {"Faixa de"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADH_FAXDE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf


If !SX3->(DbSeek("ADH_FAIXAT"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADG_FAIXAT        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADH",;				//Arquivo
		"07",;						//Ordem
		"ADH_FAIXAT",;				//Campo
		"C",;						//Tipo
		15,;						//Tamanho
		0,;							//Decimal
		"Faixa ate",;			//Titulo
		"Faixa ate",;			//Titulo SPA
		"Faixa ate",;			//Titulo ENG
		"Faixa ate",;		//Descricao
		"Faixa ate",;		//Descricao SPA
		"Faixa ate",;		//Descricao ENG
		"@!",;						//Picture
		"fa571Vld()",;			//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"A",;						//VISUAL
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
		
	//Help do Campo ADG_FAIXAT
	aPHelpPor := {"Faixa ate"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADH_FAIXAT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf









//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela ADI³
//ÀÄÄÄÄÄÄÄÄÄÄÙ



If !SX3->(DbSeek("ADI_FILIAL"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADI_FILIAL        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADI",;				//Arquivo
		"01",;						//Ordem
		"ADI_FILIAL",;				//Campo
		"C",;						//Tipo
		2,;							//Tamanho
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
		
	//Help do Campo ADI_FILIAL
	aPHelpPor := {"Filial do Sistema"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADI_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
EndIf

If !SX3->(DbSeek("ADI_COD"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADI_COD        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADI",;				//Arquivo
		"02",;						//Ordem
		"ADI_COD",;					//Campo
		"C",;						//Tipo
		2,;							//Tamanho
		0,;							//Decimal
		"Código ",;	        		//Titulo
		"Código ",;			        //Titulo SPA
		"Código ",;	         		//Titulo ENG
		"Código da Regra  ",;		//Descricao
		"Código da Regra  ",;		//Descricao SPA
		"Código da Regra  ",;		//Descricao ENG
		"",;				//Picture
		"",;		//VALID
		X3_USADO_EMUSO,;			//USADO
		"GetSxeNum('ADI','ADI_COD')",;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"A",;						//VISUAL
		"R",;						//CONTEXT
		"€",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;					//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"",;						//FOLDER
		"S",;						//PYME
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N"})						//IDXFLD
		
	//Help do Campo ADI_COD
	aPHelpPor := {"Codigo do tipo de regra  ",;
				  "                                  "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADI_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
EndIf


If !SX3->(DbSeek("ADI_DESCRI"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADI_DESCRI        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADI",;				//Arquivo
		"03",;						//Ordem
		"ADI_DESCRI",;				//Campo
		"C",;						//Tipo
		40,;							//Tamanho
		0,;							//Decimal
		"Descricao",;		//Titulo
		"Descricao",;				//Titulo SPA
		"Descricao",;				//Titulo ENG
		"Descricao da Regra ",;			//Descricao
		"Descricao da Regra ",;     //Descricao SPA
		"Descricao da Regra ",;			//Descricao ENG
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
		"S",;						//BROWSE
		"A",;						//VISUAL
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
		
	//Help do Campo ADG_DESREG
	aPHelpPor := {"Descricao da regra"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADI_DESCRI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf

If !SX3->(DbSeek("ADI_ALIAS"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADI_ALIAS         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADI",;				//Arquivo
		"04",;						//Ordem
		"ADI_ALIAS",;				//Campo
		"C",;						//Tipo
		3,;						//Tamanho
		0,;							//Decimal
		"Tabela",;		//Titulo
		"Tabela",;		//Titulo SPA
		"Tabela",;		//Titulo ENG
		"Tabela",;	//Descricao
		"Tabela",;	//Descricao SPA
		"Tabela",;	//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;							//RELACAO
		"SX2ROD",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"A",;						//VISUAL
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
		
	//Help do Campo ADI_TABELA
	aPHelpPor := {"Tabela"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADI_ALIAS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf


If !SX3->(DbSeek("ADI_TABDES"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADI_TABDES        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADI",;				//Arquivo
		"05",;						//Ordem
		"ADI_TABDES",;				//Campo
		"C",;						//Tipo
		30,;							//Tamanho
		0,;							//Decimal
		"Descricao",;			//Titulo
		"Descricao",;			//Titulo SPA
		"Descricao",;			//Titulo ENG
		"Descricao da tabela",;		//Descricao
		"Descricao da tabela",;		//Descricao SPA
		"Descricao da tabela",;		//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		'If(INCLUI,"",Posicione("SX2",1,ADI->ADI_ALIAS,"X2_NOME"))',;	//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"V",;						//CONTEXT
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
		
	//Help do Campo ADI_TABDES
	aPHelpPor := {"Descricao da tabela"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADI_TABDES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf

If !SX3->(DbSeek("ADI_CAMPO"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADI_CAMPO         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADI",;				//Arquivo
		"06",;						//Ordem
		"ADI_CAMPO",;				//Campo
		"C",;						//Tipo
		10,;							//Tamanho
		0,;							//Decimal
		"Campo",;			//Titulo
		"Campo",;			//Titulo SPA
		"Campo",;			//Titulo ENG
		"Campo da tabela",;		//Descricao
		"Campo da tabela",;		//Descricao SPA
		"Campo da tabela",;		//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"ADISX3",;					//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"A",;						//VISUAL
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
		
	//Help do Campo ADI_CAMPO
	aPHelpPor := {"Campo da tabela"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADI_CAMPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf

If !SX3->(DbSeek("ADI_CPODES"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADI_CPODES        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADI",;				//Arquivo
		"07",;						//Ordem
		"ADI_CPODES",;				//Campo
		"C",;						//Tipo
		25,;							//Tamanho
		0,;							//Decimal
		"Descricao",;			//Titulo
		"Descricao",;			//Titulo SPA
		"Descricao",;			//Titulo ENG
		"Descricao do campo",;		//Descricao
		"Descricao do campo",;		//Descricao SPA
		"Descricao do campo",;		//Descricao ENG
		"@!",;						//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		'If(INCLUI,"",Posicione("SX3",2,ADI->ADI_CAMPO,"X3_TITULO"))',;						//RELACAO
		"",;						//F3
		0,;							//NIVEL
		"þA",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"V",;						//CONTEXT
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
		
	//Help do Campo ADI_CPODES
	aPHelpPor := {"Descricao do campo"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADI_CPODES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf
If !SX3->(DbSeek("ADI_PESO"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ADI_PESO          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ADI",;				//Arquivo
		"08",;						//Ordem
		"ADI_PESO",;				//Campo
		"C",;						//Tipo
		6,;							//Tamanho
		0,;							//Decimal
		"Peso",;			//Titulo
		"Peso",;			//Titulo SPA
		"Peso",;			//Titulo ENG
		"Peso do tipo de regra",;		//Descricao
		"Peso do tipo de regra",;		//Descricao SPA
		"Peso do tipo de regra",;		//Descricao ENG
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
		"S",;						//BROWSE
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
		
	//Help do Campo ADI_PESO
	aPHelpPor := {"Peso do tipo de regra"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PADI_PESO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)				
EndIf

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

Aadd(aSX2,{"ADG",;										//X2_CHAVE
	"\DATABRA\",;												//X2_PATH
	"ADG"+cEmpAnt+"0",;									//X2_ARQUIVO
	"REGRA DE RODIZIO",;								//X2_NOME
	"REGLA DE LA ROTACION",;								//X2_NOMESPA
	"RULE OF ROTATION",;								//X2_NOMEENG
	"C",;												//X2_MODO
	"S",;												//X2_PYME
	"ADG_FILIAL+ADG_COD"})								//X2_UNICO

Aadd(aSX2,{"ADH",;										//X2_CHAVE
	"\DATABRA\",;												//X2_PATH
	"ADH"+cEmpAnt+"0",;									//X2_ARQUIVO
	"ITENS DA REGRA  DE RODIZIO",;								//X2_NOME
	"ITENS DA REGRA  DE RODIZIO",;								//X2_NOMESPA
	"ITENS DA REGRA  DE RODIZIO",;								//X2_NOMEENG
	"C",;												//X2_MODO
	"S",;												//X2_PYME
	"ADH_FILIAL+ADH_COD+ADH_NUMITE"})					//X2_UNICO

Aadd(aSX2,{"ADI",;										//X2_CHAVE
	"\DATABRA\",;												//X2_PATH
	"ADI"+cEmpAnt+"0",;									//X2_ARQUIVO
	"TIPO DE REGRA DE RODIZIO",;						//X2_NOME
	"TIPO DE REGRA DE RODIZIO",;						//X2_NOMESPA
	"TIPO DE REGRA DE RODIZIO",;						//X2_NOMEENG
	"C",;												//X2_MODO
	"S",;												//X2_PYME
	"ADI_FILIAL+ADI_COD"})	            				//X2_UNICO

Aadd(aSX2,{"AG7",;										//X2_CHAVE
	"\DATABRA\",;										//X2_PATH
	"AG7"+cEmpAnt+"0",;									//X2_ARQUIVO
	"LOG DO RODIZIO",;									//X2_NOME
	"LOG DO RODIZIO",;									//X2_NOMESPA
	"LOG DO RODIZIO",;									//X2_NOMEENG
	"C",;												//X2_MODO
	"S",;												//X2_PYME
	""}) 							      				//X2_UNICO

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

If !SIX->(DbSeek("AG71"))
	AAdd(aSXI,{	"AG7",; 												//INDICE
				"1",;													//ORDEM 
				"AG7_FILIAL+DTOS(AG7_DATA)+AG7_HORA+AG7_VEND",;			//CHAVE
				"DATA+HORA+VENDEDOR",;									//DESCRICAO
				"DATA+HORA+VENDEDOR",;									//DESCSPA
				"DATA+HORA+VENDEDOR",;									//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("AG72"))
	AAdd(aSXI,{	"AG7",; 												//INDICE
				"2",;													//ORDEM 
				"AG7_FILIAL+AG7_VEND+DTOS(AG7_DATA)+AG7_HORA",;			//CHAVE
				"VENDEDOR + DATA + HORA",;								//DESCRICAO
				"VENDEDOR + DATA + HORA",;								//DESCSPA
				"VENDEDOR + DATA + HORA",;								//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADG1"))
	AAdd(aSXI,{	"ADG",; 												//INDICE
				"1",;													//ORDEM 
				"ADG_FILIAL+ADG_COD",;									//CHAVE
				"Código",;												//DESCRICAO
				"Código",;												//DESCSPA
				"Código",;												//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADG2"))
	AAdd(aSXI,{	"ADG",; 												//INDICE
				"2",;													//ORDEM 
				"ADG_FILIAL+ADG_POSICA",;									//CHAVE
				"Posicao",;											//DESCRICAO
				"Posicao",;											//DESCSPA
				"Posicao",;											//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADG3"))
	AAdd(aSXI,{	"ADG",; 												//INDICE
				"3",;													//ORDEM 
				"ADG_FILIAL+ADG_CODVEN",;						//CHAVE
				"Vendedor",;										//DESCRICAO
				"Vendedor",;										//DESCSPA
				"Vendedor",;										//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf


If !SIX->(DbSeek("ADH1"))
	AAdd(aSXI,{	"ADH",; 												//INDICE
				"1",;													//ORDEM 
				"ADH_FILIAL+ADH_COD+ADH_NUMITE",;		            				//CHAVE
				"Codigo+Numero",;										//DESCRICAO
				"Codigo+Numero",;										//DESCSPA
				"Codigo+Numero",;										//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf


If !SIX->(DbSeek("ADI1"))
	AAdd(aSXI,{	"ADI",; 												//INDICE
				"1",;													//ORDEM 
     			"ADI_FILIAL+ADI_COD",;		           				//CHAVE                      
				"Codigo",;									//DESCRICAO
				"Codigo",;									//DESCSPA
				"Codigo",;									//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("ADI2"))
	AAdd(aSXI,{	"ADI",; 												//INDICE
				"2",;													//ORDEM 
     			"ADI_FILIAL+ADI_PESO",;		           				//CHAVE                      
				"Peso",;									//DESCRICAO
				"Peso",;									//DESCSPA
				"Peso",;									//DESCENG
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ft530SXB     ºAutor  ³Vendas Clientes  º Data ³  15/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria pesquisa no SXB                                        º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Call Center                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSXB()

Local aSXB   	:= {}                                       
Local aEstrut	:= {}
Local aSX3Atu	:= {}
Local i      	:= 0
Local j      	:= 0
Local cF3		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos do SX3 que deve utilizar a consulta F3        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSX3Atu	:= {"ADI_CAMPO"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipo de pesquisa utlizado:³
//³Comum    - Codebase       ³
//³Avancado - TopConnect     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cF3	:= "ADISX3"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o nome da pesquisa para os campos que a utilizam³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(2)

For i := 1 to Len(aSX3Atu)
	If DbSeek(aSX3Atu[i]) .AND. (SX3->X3_F3 <> cF3)
		RecLock("SX3",.F.)
		Replace SX3->X3_F3	With cF3
		MsUnLock()
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXB com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

//Consulta especifica para o campo ADI_CAMPO
Aadd(aSXB,{"ADISX3","1","01","RE","Campos do sistema   "	,"Campos del sistema  "	,"System fields       "	,"SX3"})
Aadd(aSXB,{"ADISX3","2","01","01",""					,""						,""						,'FA572F3()'})
Aadd(aSXB,{"ADISX3","5","01",""  ,""					,""						,""						,""})

//Consulta especifica para o campo ADI_ALIAS
Aadd(aSXB,{"SX2ROD","1","01","DB","Tabelas do Sistema  ","Tablas del Sistema  "	,"System Tables       "	,"SX2"})
Aadd(aSXB,{"SX2ROD","2","01","01","Codigo"				,"Codigo"				,"Code"					,''})
Aadd(aSXB,{"SX2ROD","4","01","01","Chave"				,"Clave"				,"Key"					,'X2_CHAVE'})
Aadd(aSXB,{"SX2ROD","4","01","02","Descricao Portugues"	,"DescripcionPortugues"	,"Portuguese Descript."	,'X2_NOME'})
Aadd(aSXB,{"SX2ROD","5","01",""  ,""					,""						,""						,"SX2->X2_CHAVE"})
Aadd(aSXB,{"SX2ROD","5","02",""  ,""					,""						,""						,"SX2->X2_NOME"})
Aadd(aSXB,{"SX2ROD","6","01","01",""					,""						,""						,"SX2->X2_CHAVE == 'ACH' .OR. SX2->X2_CHAVE == 'SUS'"})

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

aSXB := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos do SX3 que deve utilizar a consulta F3        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSX3Atu	:= {"ADH_TIPREG"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipo de pesquisa utlizado:³
//³Comum    - Codebase       ³
//³Avancado - TopConnect     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cF3	:= "ADI"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o nome da pesquisa para os campos que a utilizam³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(2)

For i := 1 to Len(aSX3Atu)
	If DbSeek(aSX3Atu[i]) .AND. (SX3->X3_F3 <> cF3)
		RecLock("SX3",.F.)
		Replace SX3->X3_F3	With cF3
		MsUnLock()
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXB com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

//Consulta padrao para o campo ADI_CAMPO
Aadd(aSXB,{"ADI   ","1","01","DB","Tipo de Regra      "	,"Tipo del Regla      "	,"Rule Type           "	,"ADI"})
Aadd(aSXB,{"ADI   ","2","01","01","Codigo"				,"Codigo"				,"Code"					,""})
Aadd(aSXB,{"ADI   ","3","01","01","Cadastra novo"    	,"Incluye Nuevo"		,"Add New"				,"01"})
Aadd(aSXB,{"ADI   ","4","01","01","Codigo"				,"Codigo"				,"Code"					,"ADI_COD"})
Aadd(aSXB,{"ADI   ","4","01","02","Descricao"			,"Descricion"			,"Description"			,"ADI_DESCRI"})
Aadd(aSXB,{"ADI   ","4","01","03","Peso"				,"Peso"					,"Peso"					,"ADI_PESO"})
Aadd(aSXB,{"ADI   ","5","01",""  ,""					,""						,""						,"ADI->ADI_COD"})
Aadd(aSXB,{"ADI   ","5","01",""  ,""					,""						,""						,"ADI->ADI_DESCRI"})
                                                                                                                                                                                                                                           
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui gatilho no SX7 para preenchimento na selecao do³
//³titulo no telecobranca                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX7")
DbSetOrder(1)

AAdd(aSX7,{	"ADG_CODVEN" 				   		,;	//X7_CAMPO
			"001"	   				   		,;	//X7_SEQUENC
			"GetAdvFVal('SA3', 'A3_NOME', xFilial('SA3')+M->ADG_CODVEN,1,'')",;	//X7_REGRA
			"ADG_NOME"				 		,;	//X7_CDOMIN
			"P"		   				 		,;	//X7_TIPO
			"N"		   				 		,;	//X7_SEEK
			""					   			,;	//X7_ALIAS
			0								,;	//X7_ORDEM								
			""								,;	//X7_CHAVE
			""								,;	//X7_CONDIC
			""				   		   		})	//X7_PROPRI 
			
AAdd(aSX7,{	"ADH_TIPREG"			   		,;	//X7_CAMPO
			"001"	   				   		,;	//X7_SEQUENC
			"GetAdvFVal('ADI', 'ADI_DESCRI', xFilial('ADI')+M->ADH_TIPREG,1,'')",;	//X7_REGRA
			"ADH_TIPDES"			 		,;	//X7_CDOMIN
			"P"		   				 		,;	//X7_TIPO
			"N"		   				 		,;	//X7_SEEK
			""					   			,;	//X7_ALIAS
			0								,;	//X7_ORDEM								
			""								,;	//X7_CHAVE
			""								,;	//X7_CONDIC
			""				   		   		})	//X7_PROPRI 

dbSelectArea("SX7")
dbSetOrder(1)
nItens := Len(aSX7)
For nCount := 1 To nItens  
	If !DbSeek(aSX7[nCount][1] + Space(10-Len(aSX7[nCount][1]))+aSX7[nCount][2])
		RecLock("SX7",.T.)
		For nCols:=1 To Len(aSX7[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSX7[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

Return Nil