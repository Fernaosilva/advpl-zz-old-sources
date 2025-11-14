#INCLUDE "Protheus.ch"
#INCLUDE "TkUpdAdj.ch"                                                                                       

#define X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo 
#define X3_USADO_CPOESPEC 	"€€€€€€€€€€€€€€ "		//Campo especial (MSBLQL)
#define X3_RESERV_1			"’A"
#define X3_RESERV_OBG		"—A"
//X3Reserv('xxxxxx  ')
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TmkUpdAG5 ³ Autor ³  Carlos A. Queiroz    ³ Data ³ 18/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao da tabela AG5 (Lista de Presenca) e novos campos   ³±±
±±³          ³ de de vendas.                                              ³±±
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
User Function TkUpdAG5()

cArqEmp     := "SIGAMAT.EMP"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	:= {}
PRIVATE aREOPEN	:= {}
PRIVATE oMainWnd
Private oText

Set Dele On

If MsgYesNo("Deseja efetuar a atualização do Dicionário, para criar os novos campos(ACD e ACE) e tabelas da Lista de Presença(AG5)? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização.",STR0002)//"Deseja efetuar a atualização do Dicionário, para criar os novos campos(ACD e ACE) e tabelas da Lista de Presença(AG5)? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização."#"Atencao"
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
			//"Criando índices da tabela AG5 no dicionário de dados"
			cTexto += "Criando índices da tabela AG5, SUW e ACE no dicionário de dados no SIX." + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0007)
			UpdSIX()
			//"Criando tabela ADJ no dicionário de tabelas"
			cTexto += "Criando tabela AG5 no dicionário de tabelas no SX2." + CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0008)
			UpdSX2()
			//Cria os campos do arquivo no dicionário
			//"Criando campos das tabelas ADJ"
			cTexto += "Criando campos das tabelas SUD, SUQ, AG5, ACD e ACE no SX3." +CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0009)
			UpdSX3()
			
			//Criando parametros do configurador 
			cTexto += "Criando Consulta Padrão SUW e ACE no SXB." +CHR(13)+CHR(10)
			IncMeter(oMeter,oText,STR0018)
			UpdSXB()
						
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
Local cOrdem	:= "1"
Local cAliasTab	:= ""				// Conteudo do valid do X3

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
SX3->(DbSetOrder(2))
cAliasTab := "SUQ"

cOrdem := NextOrdem(cAliasTab)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("UQ_EVENTO"))
//	cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ AG5_PRESE        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SUQ",;				//Arquivo
	cOrdem,;						//Ordem
	"UQ_EVENTO",;				//Campo
	"C",;						//Tipo
	1,;						//Tamanho
	0,;							//Decimal
	"Evento",;				//Titulo
	"Evento",;	 			//Titulo SPA
	"Evento",;				//Titulo ENG
	"Evento",;	//Descricao
	"Evento",;	//Descricao SPA
	"Evento",;	//Descricao ENG
	"@!",;						//Picture
	"Pertence('123')",;						//VALID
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
	"1=Confirmar;2=Recusar;3=Desistir",;			//CBOX
	"1=Confirmar;2=Recusar;3=Desistir",;			//CBOX SPA
	"1=Confirmar;2=Recusar;3=Desistir",;		    //CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Evento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUQ_EVENTO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
cAliasTab := "SUD"
cOrdem := NextOrdem(cAliasTab)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("UD_EVENTO"))
//	cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ AG5_PRESE        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SUD",;				//Arquivo
	cOrdem,;						//Ordem
	"UD_EVENTO",;				//Campo
	"C",;						//Tipo
	6,;						//Tamanho
	0,;							//Decimal
	"Evento",;				//Titulo
	"Evento",;	 			//Titulo SPA
	"Evento",;				//Titulo ENG
	"Evento",;	//Descricao
	"Evento",;	//Descricao SPA
	"Evento",;	//Descricao ENG
	"@!",;						//Picture
	"Tk271LimpSUD() .and. Tk271ValSUW()",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SUW",;						//F3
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
	"",;			//CBOX
	"",;			//CBOX SPA
	"",;		    //CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Evento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUD_EVENTO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
Else
	RecLock("SX3",.F.)
		SX3->X3_VALID := 'Tk271LimpSUD() .and. Tk271ValSUW()'
	MsUnLock()
EndIf



DbSelectArea("SX3")
SX3->(DbSetOrder(2))
cAliasTab := "SUD"      

cOrdem := Soma1(cOrdem,2)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("UD_GRADE"))
//	cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ AG5_PRESE        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"SUD",;				//Arquivo
	cOrdem,;						//Ordem
	"UD_GRADE",;				//Campo
	"C",;						//Tipo
	20,;						//Tamanho
	0,;							//Decimal
	"Grade",;				//Titulo
	"Grade",;	 			//Titulo SPA
	"Grade",;				//Titulo ENG
	"Grade do Evento",;		//Descricao
	"Grade do Evento",;	//Descricao SPA
	"Grade do Evento",;	//Descricao ENG
	"@!",;						//Picture
	"Tk271LimpSUD() .and. Tk271ValSUW()",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"ACE",;						//F3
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
	"",;			//CBOX
	"",;			//CBOX SPA
	"",;		    //CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Grade do Evento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PUD_GRADE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
Else
	RecLock("SX3",.F.)
		SX3->X3_VALID := 'Tk271LimpSUD() .and. Tk271ValSUW()'
	MsUnLock()

EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TABELA AG5 -  Lista de Presenca			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
SX3->(DbSetOrder(1))
SX3->(DbSeek("SA4"))
SX3->(DbSkip(-1))
cOrdem	:= Soma1(SX3->X3_ORDEM)
SX3->(DbSetOrder(2))
*/            
                 
cOrdem:="00"
cOrdem:=Soma1(cOrdem,2)
If !SX3->(DbSeek("AG5_FILIAL"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AG5_FILIAL        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG5",;				//Arquivo
	cOrdem,;						//Ordem
	"AG5_FILIAL",;				//Campo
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
	X3_RESERV_1,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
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
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Filial do Sistema"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG5_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf                  

cOrdem:=Soma1(cOrdem,2)
If !SX3->(DbSeek("AG5_PRESE"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ AG5_PRESE        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG5",;				//Arquivo
	cOrdem,;						//Ordem
	"AG5_PRESE",;				//Campo
	"C",;						//Tipo
	1,;						//Tamanho
	0,;							//Decimal
	"Presente",;				//Titulo
	"Presente",;	 			//Titulo SPA
	"Presente",;				//Titulo ENG
	"Presente no Evento",;	//Descricao
	"Presente no Evento",;	//Descricao SPA
	"Presente no Evento",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"'2'",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	X3_RESERV_1,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Sim;2=Nao",;				//CBOX
	"1=Sim;2=Nao",;				//CBOX SPA
	"1=Sim;2=Nao",;			 	//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Presente no Evento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG5_PRESE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf                  

cOrdem:=Soma1(cOrdem,2)
If !SX3->(DbSeek("AG5_CODCO"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ AG5_CODCO     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG5",;				//Arquivo
	cOrdem,;						//Ordem
	"AG5_CODCO",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod.Contato",;					//Titulo
	"Cod.Contato",;					//Titulo SPA
	"Cod.Contato",;					//Titulo ENG
	"Codigo do Contato",;	//Descricao
	"Codigo do Contato",;	//Descricao SPA
	"Codigo do Contato",;	//Descricao ENG
	"@!",;						//Picture
	"TkEnt2EvCont(M->AG5_CODCO)",;   						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SU5",;						//F3
	0,;							//NIVEL
	X3_RESERV_OBG,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
	"A",;						//VISUAL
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
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Codigo do Contato"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG5_CODCO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
Else
	RecLock("SX3",.F.)
		SX3->X3_VALID := 'TkEnt2EvCont(M->AG5_CODCO)'
	MsUnLock()

EndIf

//////////////////////////////////////////////////////////////////////////////////////////////
cOrdem:=Soma1(cOrdem,2)
If !SX3->(DbSeek("AG5_DESCCO"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  AG5_ENTID       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG5",;			//Arquivo
	cOrdem,;					//Ordem
	"AG5_DESCCO",;				//Campo
	"C",;						//Tipo
	40,;		 				//Tamanho
	0,;							//Decimal
	"Desc.Contato",;  			//Titulo
	"Desc.Contato",;	  		//Titulo SPA
	"Desc.Contato",;	  		//Titulo ENG
	"Descricao do Contato",;	//Descricao
	"Descricao do Contato",;	//Descricao SPA
	"Descricao do Contato",;	//Descricao ENG
	"@!",;						//Picture
	"",;		  				//VALID
	X3_USADO_EMUSO,;			//USADO
	"tk340IniCont()",;			//RELACAO
	"",;						//F3
	0,;							//NIVEL
	X3_RESERV_1,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;			 			//CBOX
	"",;			  			//CBOX SPA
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
	
	aPHelpPor := {"Desc.Contato"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG5_DESCCO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
Else
	RecLock("SX3",.F.)
		SX3->X3_RELACAO := 'tk340IniCont()'
	MsUnLock()

EndIf
//////////////////////////////////////////////////////////////////////////////////////////////


cOrdem:=Soma1(cOrdem,2)
If !SX3->(DbSeek("AG5_ENTID"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  AG5_ENTID       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG5",;			//Arquivo
	cOrdem,;					//Ordem
	"AG5_ENTID",;				//Campo
	"C",;						//Tipo
	3,;		 					//Tamanho
	0,;							//Decimal
	"Entidade",;  				//Titulo
	"Entidade",;	  			//Titulo SPA
	"Entidade",;	  			//Titulo ENG
	"Alias da Entidade",;		//Descricao
	"Alias da Entidade",;		//Descricao SPA
	"Alias da Entidade",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	X3_RESERV_1,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;			   			//CBOX
	"",;			  			//CBOX SPA
	"",;			  			//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG5_ENTID",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

cOrdem:=Soma1(cOrdem,2)
If !SX3->(DbSeek("AG5_CODEN"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AG5_CODEN         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG5",;	//Arquivo
	cOrdem,;					//Ordem
	"AG5_CODEN",;				//Campo
	"C",;						//Tipo
	25,;			   			//Tamanho
	0,;							//Decimal
	"Cod.Entidade",;			//Titulo
	"Cod.Entidade",; 			//Titulo SPA
	"Cod.Entidade",;			//Titulo ENG
	"Codigo da Entidade",;		//Descricao
	"Codigo da Entidade",;		//Descricao SPA
	"Codigo da Entidade",;		//Descricao ENG
	"@!",;						//Picture
	"",;		  				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	X3_RESERV_1,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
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
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Codigo da Entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG5_CODEN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

//////////////////////////////////////////////////////////////////////////////////////////////
cOrdem:=Soma1(cOrdem,2)
If !SX3->(DbSeek("AG5_DESCEN"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  AG5_ENTID       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG5",;				//Arquivo
	cOrdem,;						//Ordem
	"AG5_DESCEN",;				//Campo
	"C",;						//Tipo
	40,;		 					//Tamanho
	0,;							//Decimal
	"Descricao",;  				//Titulo
	"Descricao",;	  			//Titulo SPA
	"Descricao",;	  			//Titulo ENG
	"Descricao da Entidade",;//Descricao
	"Descricao da Entidade",;//Descricao SPA
	"Descricao da Entidade",;//Descricao ENG
	"@!",;						//Picture
	"",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"Tk340EntIni()",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	X3_RESERV_1,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Descricao da Entidade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG5_DESCEN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
Else
	RecLock("SX3",.F.)
		SX3->X3_RELACAO := 'tk340EntIni()'
	MsUnLock()
EndIf

cOrdem:=Soma1(cOrdem,2)
If !SX3->(DbSeek("AG5_DTRES"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ AG5_DTRES        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG5",;				//Arquivo
	cOrdem,;						//Ordem
	"AG5_DTRES",;				//Campo
	"D",;						//Tipo
	8,;						//Tamanho
	0,;							//Decimal
	"Dt.Inclusao",;				//Titulo
	"Dt.Inclusao",;	 			//Titulo SPA
	"Dt.Inclusao",;				//Titulo ENG
	"Dt.Incl. Lista de Reserva",;	//Descricao
	"Dt.Incl. Lista de Reserva",;	//Descricao SPA
	"Dt.Incl. Lista de Reserva",;	//Descricao ENG
	"@D",;						//Picture
	"",;						//VALID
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
	
	aPHelpPor := {"Data de inclusão da lista de reserva"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG5_DTRES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf


cOrdem:=Soma1(cOrdem,2)
If !SX3->(DbSeek("AG5_STRES"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³AG5_STRES         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG5",;				//Arquivo
	cOrdem,;						//Ordem
	"AG5_STRES",;				//Campo
	"C",;						//Tipo
	1,;						//Tamanho
	0,;							//Decimal
	"Status",;					//Titulo
	"Status",;	 				//Titulo SPA
	"Status",;					//Titulo ENG
	"Status da reserva",;		//Descricao
	"Status da reserva",;		//Descricao SPA
	"Status da reserva",;		//Descricao ENG
	"@!",;						//Picture
	"",;				//VALID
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
	"1=Confirmada;2=Cancelada",;	//CBOX
	"1=Confirmada;2=Cancelada",;	//CBOX SPA
	"1=Confirmada;2=Cancelada",;	//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Status da Reserva"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG5_STRES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

cOrdem:=Soma1(cOrdem,2)
If !SX3->(DbSeek("AG5_LISTA"))
	cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ AG5_LISTA        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG5",;				//Arquivo
	cOrdem,;					//Ordem
	"AG5_LISTA",;				//Campo
	"C",;						//Tipo
	26,;							//Tamanho
	0,;							//Decimal
	"Cod.Lista",;					//Titulo
	"Cod.Lista",;	 				//Titulo SPA
	"Cod.Lista",;					//Titulo ENG
	"Codigo Lista de Presenca",;		//Descricao
	"Codigo Lista de Presenca",;		//Descricao SPA
	"Codigo Lista de Presenca",;		//Descricao ENG
	"@!",;						//Picture
	" ",;//VALID
	X3_USADO_EMUSO,;			//USADO
	"Tk340ListIni()",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	X3_RESERV_1,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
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
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Codigo Lista de Presenca"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG5_LISTA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
Else
	RecLock("SX3",.F.)
		SX3->X3_TAMANHO := 26
		SX3->X3_RELACAO := "Tk340ListIni()"
		SX3->X3_VISUAL  := "V"
	MsUnLock()

EndIf
                 
cOrdem:=Soma1(cOrdem,2)
If !SX3->(DbSeek("AG5_EVENT"))
	
	cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³   AG5_EVENT      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG5",;				//Arquivo
	cOrdem,;						//Ordem
	"AG5_EVENT",;				//Campo
	"C",;						//Tipo
	6,;			   				//Tamanho
	0,;							//Decimal
	"Cod.Evento",;			//Titulo
	"Cod.Evento",; 			//Titulo SPA
	"Cod.Evento",;			//Titulo ENG
	"Codigo do Evento",;		//Descricao
	"Codigo do Evento",;		//Descricao SPA
	"Codigo do Evento",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"M->ACD_CODIGO",;						//RELACAO
	" ",;						//F3
	0,;							//NIVEL
	X3_RESERV_1,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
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
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Codigo do Evento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG5_EVENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
Else
	RecLock("SX3",.F.)
		SX3->X3_RELACAO := "M->ACD_CODIGO"
		SX3->X3_VISUAL  := "V"
	MsUnLock()
EndIf

cOrdem:=Soma1(cOrdem,2)
If !SX3->(DbSeek("AG5_GRADE"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ AG5_GRADE     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"AG5",;				//Arquivo
	cOrdem,;						//Ordem
	"AG5_GRADE",;				//Campo
	"C",;						//Tipo
	20,;							//Tamanho
	0,;							//Decimal
	"Cod.Grade",;			//Titulo
	"Cod.Grade",;			//Titulo SPA
	"Cod.Grade",;			//Titulo ENG
	"Código da Grade",;		//Descricao
	"Código da Grade",;		//Descricao SPA
	"Código da Grade",;		//Descricao ENG
	"@!",;						//Picture
	"",; 		//VALID
	X3_USADO_EMUSO,;			//USADO
	"tk340InGrad()",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	X3_RESERV_1,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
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
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Código da grade"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PAG5_GRADE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
Else
	RecLock("SX3",.F.)
		SX3->X3_RELACAO := 'tk340InGrad()'
		SX3->X3_VISUAL  := "V"
	MsUnLock()

EndIf


DbSelectArea("SX3")
SX3->(DbSetOrder(2))
cAliasTab := "ACD"
cOrdem := NextOrdem(cAliasTab)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ACD_STATUS"))
//	cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACD_STATUS        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACD",;				//Arquivo
	cOrdem,;						//Ordem
	"ACD_STATUS",;				//Campo
	"C",;						//Tipo
	1,;						//Tamanho
	0,;							//Decimal
	"Status",;				//Titulo
	"Status",;	 			//Titulo SPA
	"Status",;				//Titulo ENG
	"Status",;				//Descricao
	"Status",;				//Descricao SPA
	"Status",;				//Descricao ENG
	"@!",;			//Picture
	"",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"'1'",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	X3_RESERV_1,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;				//VLDUSER
	"1=Aberto;2=Lotado;3=Finalizado;4=Cancelado",;		//CBOX
	"1=Aberto;2=Lotado;3=Finalizado;4=Cancelado",;		//CBOX SPA
	"1=Aberto;2=Lotado;3=Finalizado;4=Cancelado",;		//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Status do Evento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACD_STATUS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
Else
	RecLock("SX3",.F.)
		SX3->X3_VISUAL  := "V"
	MsUnLock()
EndIf

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
cAliasTab := "ACE"
cOrdem := NextOrdem(cAliasTab)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ACE_CAPAC"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ ACE_CAPAC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACE",;				//Arquivo
	cOrdem,;						//Ordem
	"ACE_CAPAC",;				//Campo
	"N",;						//Tipo
	6,;						//Tamanho
	0,;							//Decimal
	"Capacidade",;			//Titulo
	"Capacidade",;			//Titulo SPA
	"Capacidade",;			//Titulo ENG
	"Capacidade da sala",;			//Descricao
	"Capacidade da sala",;			//Descricao SPA
	"Capacidade da sala",;			//Descricao ENG
	"@E 99,999",;			//Picture
	"",;			//VALID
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
	"",;				//VLDUSER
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
	
	aPHelpPor := {"Capacidade da sala"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACE_CAPAC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
cAliasTab := "ACE"
cOrdem := Soma1(cOrdem,2)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ACE_OCUPAC"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ ACE_CAPAC        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACE",;				//Arquivo
	cOrdem,;						//Ordem
	"ACE_OCUPAC",;				//Campo
	"N",;						//Tipo
	6,;						//Tamanho
	0,;							//Decimal
	"Ocupacao",;			//Titulo
	"Ocupacao",;			//Titulo SPA
	"Ocupacao",;			//Titulo ENG
	"Ocupacao atual da sala",;			//Descricao
	"Ocupacao atual da sala",;			//Descricao SPA
	"Ocupacao atual da sala",;			//Descricao ENG
	"@E 99,999",;			//Picture
	"",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	X3_RESERV_1,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;				//VLDUSER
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
	
	aPHelpPor := {"Ocupacao atual da sala"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACE_OCUPAC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
Else
	RecLock("SX3",.F.)
		SX3->X3_VISUAL  := "V"
	MsUnLock()
EndIf


DbSelectArea("SX3")
SX3->(DbSetOrder(2))
cAliasTab := "ACE"
cOrdem := Soma1(cOrdem,2)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ACE_MARGEM"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACE_MARGEM        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACE",;				//Arquivo
	cOrdem,;						//Ordem
	"ACE_MARGEM",;				//Campo
	"N",;						//Tipo
	6,;						    //Tamanho
	2,;							//Decimal
	"%Margem Seg.",;			//Titulo
	"%Margem Seg.",;			//Titulo SPA
	"%Margem Seg.",;			//Titulo ENG
	"% Margem de Seguranca",;			//Descricao
	"% Margem de Seguranca",;			//Descricao SPA
	"% Margem de Seguranca",;			//Descricao ENG
	"@E 999.99",;		        //Picture
	"",;			            //VALID
	X3_USADO_EMUSO,;			//USADO
	"100",;						//RELACAO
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
	
	aPHelpPor := {"% Margem de Segurança"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACE_MARGEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
cAliasTab := "ACE"
cOrdem := Soma1(cOrdem,2)
SX3->(DbSetOrder(2))
If !SX3->(DbSeek("ACE_STATUS"))
//	cOrdem	:= Soma1(cOrdem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACD_STATUS        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSX3,{"ACE",;				//Arquivo
	cOrdem,;						//Ordem
	"ACE_STATUS",;				//Campo
	"C",;						//Tipo
	1,;						//Tamanho
	0,;							//Decimal
	"Status",;				//Titulo
	"Status",;	 			//Titulo SPA
	"Status",;				//Titulo ENG
	"Status Grade de Eventos",;				//Descricao
	"Status Grade de Eventos",;				//Descricao SPA
	"Status Grade de Eventos",;				//Descricao ENG
	"@!",;			//Picture
	"",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"'1'",;						//RELACAO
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
	"",;			  			//VLDUSER
	"1=Aberto;2=Lotado;3=Finalizado;4=Cancelado",;		//CBOX
	"1=Aberto;2=Lotado;3=Finalizado;4=Cancelado",;		//CBOX SPA
	"1=Aberto;2=Lotado;3=Finalizado;4=Cancelado",;		//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"",;						//PYME
	"",;						//IDXSRV
	"N",;						//ORTOGRA
	"N"})						//IDXFLD
	
	aPHelpPor := {"Status da Grade do Evento"}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PACE_STATUS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

// recklock na sx3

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
SX2->(DbSetOrder(1))

__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)
	
	SX2->(DbSeek(aArqUpd[nx]))
	cArquivo := AllTrim(SX2->X2_PATH) + AllTrim(SX2->X2_ARQUIVO)
	
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf   
	
	X31UpdTable(aArqUpd[nx])
	
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf

	ChkFile( aArqUpd[nx],.T.,aArqUpd[nx] )
	dbSelectArea(aArqUpd[nx])  
	
	X31IndErase(aArqUpd[nx], cArquivo, __cRdd)
	
	DbCloseArea()
	
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(	STR0013,STR0014+; //"Ocorreu um erro desconhecido durante a atualizacao da tabela : "### ". Verifique a integridade do dicionario e da tabela."
		aArqUpd[nx] + STR0015,{STR0015},2)//"Continuar"
	EndIf
	Conout( dtoc( Date() )+" "+Time()+STR0016+aArqUpd[nx]) //" Fim da atualização de estruturas "
Next nX

DbSelectArea("SX3")
DbSetOrder(2)

If SX3->(DbSeek("UC_CODCAMP"))
	RecLock("SX3",.F.)
		SX3->X3_VALID := 'Tk271LimpSUD()'
	MsUnLock()
EndIf  

If SX3->(DbSeek("UD_OCORREN"))
	RecLock("SX3",.F.)
		SX3->X3_VALID := 'Tk271LimpSUD() .and. Tk272OcoTmk()'
	MsUnLock()
EndIf

If SX3->(DbSeek("UD_SOLUCAO"))
	RecLock("SX3",.F.)
		SX3->X3_VALID := 'Tk271LimpSUD() .and. Tk272AcaTmk()'
	MsUnLock()
EndIf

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
//Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath	 := ""
Local cNome	 := ""

aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_MODO","X2_PYME","X2_UNICO"}

Aadd(aSX2,{"AG5",;										//X2_CHAVE
	"           ",;												//X2_PATH
	"AG5"+cEmpAnt+"0",;									//X2_ARQUIVO
	"LISTA DE PRESENCA",;					//X2_NOME
	"LISTA DE PRESENCA",;					//X2_NOMESPA
	"LISTA DE PRESENCA",;					//X2_NOMEENG
	"C",;												//X2_MODO
	"",;												//X2_PYME
	""})		//X2_UNICO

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
Local nCols	//Colunas
Local lAchou

DbSelectArea("SIX")
DbSetOrder(1)

If !SIX->(DbSeek("AG51"))
	AAdd(aSXI,{	"AG5",; 												//INDICE
				"1",;													//ORDEM 
				"AG5_FILIAL+AG5_LISTA+AG5_EVENT+AG5_GRADE",;			//CHAVE
				"Cod.Lista+Cod. Evento+Cod.Grade",;						//DESCRICAO
				"Cod.Lista+Cod. Evento+Cod.Grade",;						//DESCSPA
				"Cod.Lista+Cod. Evento+Cod.Grade",;						//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("AG52"))
	AAdd(aSXI,{	"AG5",; 												//INDICE
				"2",;													//ORDEM 
				"AG5_FILIAL+AG5_EVENT+AG5_GRADE+AG5_CODCO",;	    	//CHAVE
				"Cod. Evento+Cod.Grade+Cod.Contato",;					//DESCRICAO
				"Cod. Evento+Cod.Grade+Cod.Contato",;					//DESCSPA
				"Cod. Evento+Cod.Grade+Cod.Contato",;					//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf  


If !SIX->(DbSeek("AG53"))
	AAdd(aSXI,{	"AG5",; 												//INDICE
				"3",;													//ORDEM 
				"AG5_FILIAL+AG5_EVENT+AG5_GRADE+AG5_CODEN",;			//CHAVE
				"Cod. Evento+Cod.Grade+Cod.Entidade",;					//DESCRICAO
				"Cod. Evento+Cod.Grade+Cod.Entidade",;					//DESCSPA
				"Cod. Evento+Cod.Grade+Cod.Entidade",;					//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("AG54"))
	AAdd(aSXI,{	"AG5",; 												//INDICE
				"4",;													//ORDEM 
				"AG5_FILIAL+AG5_CODCO+AG5_EVENT+AG5_GRADE",;	    //CHAVE
				"Cod.Contato+Cod. Evento+Cod.Grade",;				//DESCRICAO
				"Cod.Contato+Cod. Evento+Cod.Grade",;				//DESCSPA
				"Cod.Contato+Cod. Evento+Cod.Grade",;				//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("AG55"))
	AAdd(aSXI,{	"AG5",; 												//INDICE
				"5",;													//ORDEM 
				"AG5_FILIAL+AG5_CODEN+AG5_ENTID+AG5_EVENT+AG5_GRADE",;	//CHAVE
				"Cod.Entidade+Entidade+Cod. Evento+Cod.Grade",;				//DESCRICAO
				"Cod.Entidade+Entidade+Cod. Evento+Cod.Grade",;				//DESCSPA
				"Cod.Entidade+Entidade+Cod. Evento+Cod.Grade",;				//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

If !SIX->(DbSeek("SUW2"))
	AAdd(aSXI,{	"SUW",; 												//INDICE
				"2",;													//ORDEM 
				"UW_FILIAL+UW_CODCAMP+UW_CODEVE",;	//CHAVE
				"Campanha+Evento",;				//DESCRICAO
				"Campana+Evento",;				//DESCSPA
				"Campaign+Event",;				//DESCENG
				"S",;  													//PROPRI
				"",;													//F3
				"",;													//NICKNAME
				"S"})													//SHOWPESQ
EndIf

AAdd(aSXI,{	"ACE",; 												//INDICE
			"1",;													//ORDEM 
			"ACE_FILIAL+ACE_CODIGO+ACE_GRADE",;	//CHAVE
			"Codigo+Grade",;					//DESCRICAO
			"Codigo+Cuadricula",;				//DESCSPA
			"Code+Grid",;						//DESCENG
			"S",;  													//PROPRI
			"",;													//F3
			"",;													//NICKNAME
			"S"})													//SHOWPESQ


dbSelectArea("SIX")
dbSetOrder(1)
nItens := Len(aSXI)
For nCount := 1 To nItens  

	lAchou := dbSeek(aSXI[nCount][1] + aSXI[nCount][2])
	
	RecLock("SIX",!lAchou)
	For nCols:=1 To Len(aSXI[nCount])
		If FieldPos(aEstrut[nCols])>0
			FieldPut(FieldPos(aEstrut[nCols]),aSXI[nCount,nCols])
		EndIf
	Next nCols
	dbCommit()
	MsUnLock()			
	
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
Local i      	:= 0
Local j      	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXB com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

Aadd(aSXB,{"SUW   ","1","01","RE","Campanha x Eventos"	,"Campanha x Eventos" ,"Campanha x Eventos"	,"SUW"				})
Aadd(aSXB,{"SUW   ","2","01","01",""		            ,""	                  ,""	                ,"Tk271SUWF3()"	})
Aadd(aSXB,{"SUW   ","5","01",""  ,""		            ,""	                  ,""	                ,"SUW->UW_CODEVE"   })
Aadd(aSXB,{"ACE   ","1","01","RE","Evento x Grade"	    ,"Evento x Grade"     ,"Evento x Grade"  	,"ACE"				})
Aadd(aSXB,{"ACE   ","2","01","01",""		            ,""	                  ,""	                ,"Tk271ACEF3()"	})
Aadd(aSXB,{"ACE   ","5","01",""  ,""		            ,""	                  ,""	                ,"ACE->ACE_GRADE"   })

dbSelectArea("SXB")
dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
			RecLock("SXB",.T.)
		Else	
			RecLock("SXB",.F.)
		EndIf
	   
		For j:=1 To Len(aSXB[i])		
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
			EndIf
		Next j
  
		dbCommit()        
		MsUnLock()
	EndIf
Next i

If SXB->(DbSeek("ACV   "+"6" ))
	RecLock("SXB",.F.)                   
		SXB->XB_CONTEM  := "IIF( !Empty( GdFieldGet( 'ADJ_CATEG' ) ),  ACV->ACV_CATEGO == GdFieldGet('ADJ_CATEG' ) ,  .T.)"
	MsUnLock()
EndIf

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKUPDAG5  ºAutor  ³Microsiga           º Data ³  07/29/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static function NextOrdem(cAliasTab)
Local aAreaAtu:=GetArea()
Local aAreaSX3:=SX3->(GetArea())
Local cOrder:=""

SX3->(DbSetOrder(1))                                                         
SX3->(DbSeek(cAliasTab))
SX3->( DbEval( {||cOrder := SX3->X3_ORDEM },{|| .T.}, {||X3_ARQUIVO==cAliasTab}  )  )
If  Empty(cOrder)                               
  cOrder:=Soma1("00",Len(SX3->X3_ORDEM))
Else
  cOrder:=Soma1(cOrder,Len(SX3->X3_ORDEM))
EndIf
             
RestArea(aAreaSX3)
RestArea(aAreaAtu)

Return cOrder