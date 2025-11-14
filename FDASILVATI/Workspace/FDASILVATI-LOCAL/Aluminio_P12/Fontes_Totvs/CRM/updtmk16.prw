#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDTMK16.CH"

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdTmk16  ³ Autor ³Vendas Clientes        ³ Data ³ 03/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas para SLA							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ADE                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpdTmk16()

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
±±ºPrograma  ³UpdDB        ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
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
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 24 // SIGALOJ
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			
			ProcRegua(8)

			// Cria os campos do arquivo no dicionário
			cTexto += STR0010 + CRLF	// "Criando campos da tabela ADE no dicionário de dados"
			UpdSX3() 
									
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen
			
			cTexto := STR0012+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0013 From 3,0 to 340,417 PIXEL //"Atualizacao concluida com sucesso"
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
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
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
	Aviso( STR0002, STR0014, { "Ok" }, 2 )  //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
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
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSX3()
Local aSX3   		:= {}
Local aEstrut		:= {}
Local i      		:= 0
Local j      		:= 0
Local lSX3	 		:= .F.
Local cNum			:= ""
Local cAlias 		:= '' 
Local nX       		:= 0	            // Contador para laco
Local aPHelpPor		:= {}

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

aEstrut := {	"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
				"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
				"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
				"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"	} 

DbSetOrder(1)
DbSeek( "ADE" )
DbSkip(-1)
cNum := SX3->X3_ORDEM

DbSetOrder(2)
If !DbSeek("ADE_DINISL")
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"ADE",;						// Arquivo
				cNum,;						// Ordem
				"ADE_DINISL",;				// Campo
				"D",;						// Tipo
				8,;							// Tamanho
				0,;							// Decimal
				"Dt.Ini SLA",;				// Titulo
				"Dt.Ini SLA",;				// Titulo SPA
				"Dt.Ini SLA",;				// Titulo ENG
				"Data de Inicio do SLA",;	// Descricao
				"Data de Inicio do SLA",;	// Descricao SPA
				"Data de Inicio do SLA",;	// Descricao ENG
				"99/99/99",;				// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€ ",;		   	// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"",;						// RESERV
				"",;						// CHECK
				"",;						// TRIGGER
				"",;						// PROPRI
				"",;						// BROWSE
				"V",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER                       
				
	aPHelpPor := {	"Data em que foi iniciado o "	,;
					" SLA do chamado."	}
	PutHelp("ADE_DINISL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

DbSetOrder(2)				
If !DbSeek("ADE_HINISL")				
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"ADE",;						// Arquivo
				cNum,;						// Ordem
				"ADE_HINISL",;				// Campo
				"C",;						// Tipo
				5,;							// Tamanho
				0,;							// Decimal
				"Hr.Ini SLA",;				// Titulo
				"Hr.Ini SLA",;				// Titulo SPA
				"Hr.Ini SLA",;				// Titulo ENG
				"Hora de Inicio do SLA",;	// Descricao
				"Hora de Inicio do SLA",;	// Descricao SPA
				"Hora de Inicio do SLA",;	// Descricao ENG
				"99:99",;					// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€ ",;		   	// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"",;						// RESERV
				"",;						// CHECK
				"",;						// TRIGGER
				"S",;						// PROPRI
				"S",;						// BROWSE
				"V",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
	 			"",;						// SXG
				""})						// FOLDER                       
				
	aPHelpPor := {	"Hora em que foi iniciado  "	,;
					" o SLA do chamado.      "}
	PutHelp("ADE_HINISL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

// diego
DbSetOrder(2)
If !DbSeek("ADE_DPSEUL") 
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"ADE",;						// Arquivo
				cNum,;						// Ordem
				"ADE_DPSEUL",;				// Campo
				"D",;						// Tipo
				8,;							// Tamanho
				0,;							// Decimal
				"Dt. Pausa SLA",;			// Titulo
				"Dt. Pausa SLA",;			// Titulo SPA
				"Dt. Pausa SLA",;			// Titulo ENG
				"Data da ultima pausa do SLA",;	// Descricao
				"Data da ultima pausa do SLA",;	// Descricao SPA
				"Data da ultima pausa do SLA",;	// Descricao ENG
				"",;						// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€ ",;		   	// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"",;						// RESERV
				"",;						// CHECK
				"",;						// TRIGGER
				"S",;						// PROPRI
				"S",;						// BROWSE
				"V",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER                       
				
	aPHelpPor := {	"Data que foi a ultima  "	,;
					"Pausa no SLA."}
	PutHelp("ADE_DPSEUL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

DbSetOrder(2)
If !DbSeek("ADE_HPSEUL")
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"ADE",;						// Arquivo
				cNum,;						// Ordem
				"ADE_HPSEUL",;				// Campo
				"C",;						// Tipo
				5,;						        // Tamanho
				0,;							    // Decimal
				"Hr. Pausa SLA",;				// Titulo
				"Hr. Pausa SLA",;				// Titulo SPA
				"Hr. Pausa SLA",;				// Titulo ENG
				"Hr da ultima pausa do SLA",;	// Descricao
				"Hr da ultima pausa do SLA",;	// Descricao SPA
				"Hr da ultima pausa do SLA",;	// Descricao ENG
				"99:99",;						// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€ ",;		   	// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"",;						// RESERV
				"",;						// CHECK
				"",;						// TRIGGER
				"",;						// PROPRI
				"",;						// BROWSE
				"V",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER                       
				
	aPHelpPor := {	"Hora que foi a ultima  "	,;
					"Pausa no SLA."}
	PutHelp("ADE_HPSEUL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

//fim diego

DbSetOrder(2)
If !DbSeek("ADE_DPSE1S")
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"ADE",;						// Arquivo
				cNum,;						// Ordem
				"ADE_DPSE1S",;				// Campo
				"D",;						// Tipo
				8,;							// Tamanho
				0,;							// Decimal
				"Dt.Pse SLA",;				// Titulo
				"Dt.Pse SLA",;				// Titulo SPA
				"Dt.Pse SLA",;				// Titulo ENG
				"Data da primeira pausa no SLA",;		// Descricao
				"Data da primeira pausa no SLA",;		// Descricao SPA
				"Data da primeira pausa no SLA",;		// Descricao ENG
				"",;						// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€ ",;		   	// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"",;						// RESERV
				"",;						// CHECK
				"",;						// TRIGGER
				"S",;						// PROPRI
				"S",;						// BROWSE
				"V",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER                       
				
	aPHelpPor := {	"Data em que foi pausado o  "	,;
					"SLA do chamado pela primeiravez."}
	PutHelp("ADE_DPSE1S",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

DbSetOrder(2)
If !DbSeek("ADE_HPSE1S")
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"ADE",;						// Arquivo
				cNum,;						// Ordem
				"ADE_HPSE1S",;				// Campo
				"C",;						// Tipo
				5,;						// Tamanho
				0,;							// Decimal
				"Hr.Pse SLA",;				// Titulo
				"Hr.Pse SLA",;				// Titulo SPA
				"Hr.Pse SLA",;				// Titulo ENG
				"Hora da primeira pausa no SLA",;	// Descricao
				"Hora da primeira pausa no SLA",;	// Descricao SPA
				"Hora da primeira pausa no SLA",;	// Descricao ENG
				"99:99",;						// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€ ",;		   	// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"",;						// RESERV
				"",;						// CHECK
				"",;						// TRIGGER
				"",;						// PROPRI
				"",;						// BROWSE
				"V",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER                       
				
	aPHelpPor := {	"Hora em que foi pausado o ",;
					"SLA do chamado pela "	,;
					"primeira vez. "				}
	PutHelp("ADE_HPSE1S",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

DbSetOrder(2)
If !DbSeek("ADE_DATUSL")
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"ADE",;						// Arquivo
				cNum,;						// Ordem
				"ADE_DATUSL",;				// Campo
				"D",;						// Tipo
				8,;						// Tamanho
				0,;							// Decimal
				"Dt.Atu SLA",;				// Titulo
				"Dt.Atu SLA",;				// Titulo SPA
				"Dt.Atu SLA",;				// Titulo ENG
				"Data de Atualização do SLA",;	// Descricao
				"Data de Atualização do SLA",;	// Descricao SPA
				"Data de Atualização do SLA",;	// Descricao ENG
				"99/99/99",;						// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€ ",;		   	// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"",;						// RESERV
				"",;						// CHECK
				"",;						// TRIGGER
				"",;						// PROPRI
				"",;						// BROWSE
				"V",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER                       
				
	aPHelpPor := {	"Data em que foi atualizado ",;
					"o SLA do chamado."	}
	PutHelp("ADE_DATUSL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf


DbSetOrder(2)
If !DbSeek("ADE_HATUSL")
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"ADE",;						// Arquivo
				cNum,;						// Ordem
				"ADE_HATUSL",;				// Campo
				"C",;						// Tipo
				5,;						// Tamanho
				0,;							// Decimal
				"Hr.Atu SLA",;				// Titulo
				"Hr.Atu SLA",;				// Titulo SPA
				"Hr.Atu SLA",;				// Titulo ENG
				"Hora de Atualização do SLA",;	// Descricao
				"Hora de Atualização do SLA",;	// Descricao SPA
				"Hora de Atualização do SLA",;	// Descricao ENG
				"99:99",;						// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€ ",;		   	// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"",;						// RESERV
				"",;						// CHECK
				"",;						// TRIGGER
				"",;						// PROPRI
				"",;						// BROWSE
				"V",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER                       
				
	aPHelpPor := {	"Hora em que foi atualizado ",;
					"o SLA do chamado."	}
	PutHelp("ADE_HATUSL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf


DbSetOrder(2)
If !DbSeek("ADE_DENCSL")
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"ADE",;						// Arquivo
				cNum,;						// Ordem
				"ADE_DENCSL",;				// Campo
				"D",;						// Tipo
				8,;						// Tamanho
				0,;							// Decimal
				"Dt.Enc SLA",;				// Titulo
				"Dt.Enc SLA",;				// Titulo SPA
				"Dt.Enc SLA",;				// Titulo ENG
				"Data de Encerramento do SLA",;	// Descricao
				"Data de Encerramento do SLA",;	// Descricao SPA
				"Data de Encerramento do SLA",;	// Descricao ENG
				"99/99/99",;						// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€ ",;		   	// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"",;						// RESERV
				"",;						// CHECK
				"",;						// TRIGGER
				"",;						// PROPRI
				"",;						// BROWSE
				"V",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER                       
				
	aPHelpPor := {	"Data em que foi encerrado o ",;
					"SLA do chamado."	}
	PutHelp("ADE_DENCSL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf


DbSetOrder(2)
If !DbSeek("ADE_HENCSL")
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"ADE",;						// Arquivo
				cNum,;						// Ordem
				"ADE_HENCSL",;				// Campo
				"C",;						// Tipo
				5,;						// Tamanho
				0,;							// Decimal
				"Hr.Enc SLA",;				// Titulo
				"Hr.Enc SLA",;				// Titulo SPA
				"Hr.Enc SLA",;				// Titulo ENG
				"Hora de Encerramento do SLA",;	// Descricao
				"Hora de Encerramento do SLA",;	// Descricao SPA
				"Hora de Encerramento do SLA",;	// Descricao ENG
				"99:99",;						// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€ ",;		   	// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"",;						// RESERV
				"",;						// CHECK
				"",;						// TRIGGER
				"",;						// PROPRI
				"",;						// BROWSE
				"V",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER                       
				
	aPHelpPor := {	"Hora em que foi encerrado o ",;
					"SLA do chamado."	}
	PutHelp("ADE_HENCSL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf


DbSetOrder(2)
If !DbSeek("ADE_DENCCH")
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"ADE",;						// Arquivo
				cNum,;						// Ordem
				"ADE_DENCCH",;				// Campo
				"D",;						// Tipo
				8,;						// Tamanho
				0,;							// Decimal
				"Dt.Enc Ch",;				// Titulo
				"Dt.Enc Ch",;				// Titulo SPA
				"Dt.Enc Ch",;				// Titulo ENG
				"Data de Encerramento do Chamado",;	// Descricao
				"Data de Encerramento do Chamado",;	// Descricao SPA
				"Data de Encerramento do Chamado",;	// Descricao ENG
				"99/99/99",;						// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€ ",;		   	// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"",;						// RESERV
				"",;						// CHECK
				"",;						// TRIGGER
				"",;						// PROPRI
				"",;						// BROWSE
				"V",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER                       
				
	aPHelpPor := {	"Data de Encerramento do ", ;
	 						"Chamado"}
	PutHelp("ADE_DENCCH",aPHelpPor,aPHelpPor,aPHelpPor,.T.)
	
									
EndIf


DbSetOrder(2)
If !DbSeek("ADE_HENCCH")
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"ADE",;						// Arquivo
				cNum,;						// Ordem
				"ADE_HENCCH",;				// Campo
				"C",;						// Tipo
				5,;						// Tamanho
				0,;							// Decimal
				"Hr.Enc Ch",;				// Titulo
				"Hr.Cie Ch",;				// Titulo SPA
				"Call Clos.Hr.",;			// Titulo ENG
				"Hora de Encerramento Ch",;	// Descricao
				"Hora de Cierre del Ch",;	// Descricao SPA
				"Call Closing Hour",;  		// Descricao ENG
				"99:99",;						// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€ ",;		   	// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"",;						// RESERV
				"",;						// CHECK
				"",;						// TRIGGER
				"",;						// PROPRI
				"",;						// BROWSE
				"V",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER                       
				
	aPHelpPor := {	"Hora de Encerramento ", ;
	 						"do Chamado."}
	PutHelp("ADE_HENCCH",aPHelpPor,aPHelpPor,aPHelpPor,.T.)
	
									
EndIf




ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(PadR(aSX3[i,3], Len(X3_CAMPO)))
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
			IncProc(STR0016)//"Atualizando Dicionario de Dados..."
		EndIf
	EndIf
Next i    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a estrutura do banco de dados, conforme o dicionário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)
	IncProc( dtoc( Date() )+" "+Time()+" "+STR0017+aArqUpd[nX])//"Inicio Atualizando Estruturas "
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf
	X31UpdTable(aArqUpd[nx])
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(STR0002,STR0018+ aArqUpd[nx] + STR0019,{STR0020},2)//"Ocorreu um erro desconhecido durante a atualizacao da tabela : " ## ". Verifique a integridade do dicionario e da tabela." ## "Continuar"
	EndIf
	IncProc( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
	Conout( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
Next nX       



Return Nil








