
#INCLUDE "Protheus.ch"
#INCLUDE "UPDSMCTI.CH"

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdTelServ³ Autor ³Michel W. Mosca        ³ Data ³ 03/10/07 ³±±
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
User Function UpdTmk02()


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
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			nModulo := 13 //SIGATMK
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "			

			ProcRegua(8)


			//Cria os campos do arquivo no dicionário
			cTexto += "Criando campos nas tabelas SU0 no dicionário de dados" + CRLF
			UpdSX3()    
			UpdSx7()

			//Cria Consulta padrao      
			cTexto += "Criando consulta padrão" + CRLF
			UpdSXB()                                  
			
			//Cria novo indice na tabela ADE      
			cTexto += "Criando novo indice na tabela ADE" + CRLF			
			UpdSIX() 
			
			cTexto += "Criando novo botão no TeleAtendimento" + CRLF			
			UpdHelpDesk()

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
	Aviso( STR0002, STR0016, { "Ok" }, 2 )  //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen )  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSXB       ºAutor  ³Michel W. Mosca  º Data ³  14/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria as consultas padroes.                                  º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSXB()
Local aSXB 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"XB_ALIAS",		"XB_TIPO", "XB_SEQ", "XB_COLUNA",; 	//Estrutura do SXA
					"XB_DESCRI", 	"XB_DESCSPA", 	"XB_DESCENG", 	"XB_CONTEM"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens do SXA
Local nCols																		//Colunas do SXA


aAdd(aSXB,{ "TMK004",;//"XB_ALIAS"
			"1",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"RE",;//"XB_COLUNA"
			"Selecao de Equipes",;//"XB_DESCRI"
			"Selecao de Equipes",;//"XB_DESCSPA"
			"Selecao de Equipes",;//"XB_DESCENG"
			"SU0"})//"XB_CONTEM"  

aAdd(aSXB,{ "TMK004",;//"XB_ALIAS"
			"2",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"01",;//"XB_COLUNA"
			"",;//"XB_DESCRI"
			"",;//"XB_DESCSPA"
			"",;//"XB_DESCENG"
			"Tk510I()"})//"XB_CONTEM"  			

aAdd(aSXB,{ "TMK004",;//"XB_ALIAS"
			"5",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"",;//"XB_COLUNA"
			"",;//"XB_DESCRI"
			"",;//"XB_DESCSPA"
			"",;//"XB_DESCENG"
			""})//"XB_CONTEM" 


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
                     
             

PutHelp("PTK510IAS",{"A equipe não possue o assunto deste ","chamado em seu perfil de atendimento. ","O chamado não será compartilhado ","com esta equipe. ","Nome da equipe: "},;
	{"A equipe não possue o assunto deste ","chamado em seu perfil de atendimento. ","O chamado não será compartilhado ","com esta equipe. ","Nome da equipe: "},;
	{"A equipe não possue o assunto deste ","chamado em seu perfil de atendimento. ","O chamado não será compartilhado ","com esta equipe. ","Nome da equipe: "},.F.)
                   

PutHelp("STK510IAS",{"Associar o assunto deste chamado ", "ao Grupo de Atendimento desta equipe."},;
	{"Associar o assunto deste chamado ", "ao Grupo de Atendimento desta equipe."},;
	{"Associar o assunto deste chamado ", "ao Grupo de Atendimento desta equipe."},.F.)	

Return Nil      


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
Local aSX3   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX3	 := .F.
//Local cTexto := ''
Local cAlias := '' 
Local nX        := 0	            //Contador para laco
Local cUsadoKey		 := ""				//String que servira para cadastrar um campo como "USADO" em campos chave
Local cReservKey	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos chave
Local cUsadoObr		 := ""				//String que servira para cadastrar um campo como "USADO" em campos obrigatorios
Local cReservObr	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
Local cUsadoOpc		 := ""				//String que servira para cadastrar um campo como "USADO" em campos opcionais
Local cReservOpc	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos opcionais
Local cUsadoNao		 := ""				//String que servira para cadastrar um campo como "USADO" em campos fora de uso
Local cReservNao	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos fora de uso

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ UQ_COMPART                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SUQ",;				//Arquivo
	"14",;						//Ordem
	"UQ_COMPART",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Compartilhar",;		   		//Titulo
	"Compartilhar",;		  		//Titulo SPA
	"Compartilhar",;		  		//Titulo ENG
	"Define se o chamado será compartilhado com outras áreas",;	//Descricao
	"Define se o chamado será compartilhado com outras áreas",;	//Descricao SPA
	"Define se o chamado será compartilhado com outras áreas",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Sim;2=Não;3=Pergunte",;						//CBOX
	"1=Sim;2=Não;3=Pergunte",;						//CBOX SPA
	"1=Sim;2=Não;3=Pergunte",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ UQ_COMPSU0                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SUQ",;				//Arquivo
	"15",;						//Ordem
	"UQ_COMPSU0",;				//Campo
	"C",;						//Tipo
	255,;							//Tamanho
	0,;							//Decimal
	"Sel Grupos",;		   		//Titulo
	"Sel Grupos",;		  		//Titulo SPA
	"Sel Grupos",;		  		//Titulo ENG
	"Lista de Grupos de Atendimento selecionados",;		//Descricao
	"Lista de Grupos de Atendimento selecionados",;		//Descricao SPA
	"Lista de Grupos de Atendimento selecionados",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER   
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ UQ_SELSU0                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SUQ",;				//Arquivo
	"16",;						//Ordem
	"UQ_SELSU0",;				//Campo
	"C",;						//Tipo
	5,;							//Tamanho
	0,;							//Decimal
	"Equipes",;		   		//Titulo
	"Equipes",;		  		//Titulo SPA
	"Equipes",;		  		//Titulo ENG
	"Lista de equipes selecionadas para compartilhar",;		//Descricao
	"Lista de equipes selecionadas para compartilhar",;		//Descricao SPA
	"Lista de equipes selecionadas para compartilhar",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIf(!Empty(SUQ->UQ_COMPSU0), 'Sim', 'Não')",;						//RELACAO
	"TMK004",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"M->UQ_COMPART=='1' .OR. M->UQ_COMPART=='3'",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ADE_CHORIG                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"ADE",;				//Arquivo
	"55",;						//Ordem
	"ADE_CHORIG",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Ch Original",;		   		//Titulo
	"Ch Original",;		  		//Titulo SPA
	"Ch Original",;		  		//Titulo ENG
	"Chamado gerado originalmente",;		//Descricao
	"Chamado gerado originalmente",;		//Descricao SPA
	"Chamado gerado originalmente",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER                
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ K5_PAUSED                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SK5",;				//Arquivo
	"20",;						//Ordem
	"K5_PAUSED",;				//Campo
	"L",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Pausado?",;		   		//Titulo
	"Pausado?",;		  		//Titulo SPA
	"Pausado?",;		  		//Titulo ENG
	"Se o registro está pausado",;		//Descricao
	"Se o registro está pausado",;		//Descricao SPA
	"Se o registro está pausado",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ K5_PAUSEDT                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SK5",;				//Arquivo
	"21",;						//Ordem
	"K5_PAUSEDT",;				//Campo
	"N",;						//Tipo
	6,;							//Tamanho
	2,;							//Decimal
	"Tempo pausa",;		   		//Titulo
	"Tempo pausa",;		  		//Titulo SPA
	"Tempo pausa",;		  		//Titulo ENG
	"Tempo de pausa Hora/Min.",;			//Descricao
	"Tempo de pausa Hora/Min.",;			//Descricao SPA
	"Tempo de pausa Hora/Min.",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ U0_GRPSUP                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SU0",;				//Arquivo
	"40",;						//Ordem
	"U0_GRPSUP",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Gp Superior",;		   		//Titulo
	"Gp Superior",;		  		//Titulo SPA
	"Gp Superior",;		  		//Titulo ENG
	"Define o Grupo de Atendimento superior",;	//Descricao
	"Define o Grupo de Atendimento superior",;	//Descricao SPA
	"Define o Grupo de Atendimento superior",;	//Descricao ENG
	"",;						//Picture
	"ExistCpo('SU0') .AND. M->U0_CODIGO <> M->U0_GRPSUP",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SU0",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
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
	"8"})						//FOLDER	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ U0_DSCSUP                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SU0",;				//Arquivo
	"41",;						//Ordem
	"U0_DESCSUP",;				//Campo	
	"C",;						//Tipo
	15,;							//Tamanho
	0,;							//Decimal
	"Nome",;		   		//Titulo
	"Nome",;		  		//Titulo SPA
	"Nome",;		  		//Titulo ENG
	"Nome do Grupo de Atendimento superior",;	//Descricao
	"Nome do Grupo de Atendimento superior",;	//Descricao SPA
	"Nome do Grupo de Atendimento superior",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IF(!INCLUI,Posicione('SU0', 1, xFilial('SU0')+M->U0_GRPSUP, 'U0_NOME'),'')",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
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
	"8"})						//FOLDER	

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o campo U9_ACAOSLA     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("U9_ACAOSLA")
	RecLock("SX3",.F.)       
	REPLACE SX3->X3_CBOX		WITH "0=Nenhuma;1=Iniciar;2=Finalizar;3=Atualizar;4=Pausar"	
	REPLACE SX3->X3_CBOXSPA		WITH "0=Nenhuma;1=Iniciar;2=Finalizar;3=Atualizar;4=Pausar"	
	REPLACE SX3->X3_CBOXENG		WITH "0=Nenhuma;1=Iniciar;2=Finalizar;3=Atualizar;4=Pausar"	
	dbCommit()
	MsUnLock()	
EndIf  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso o campo K5_PAUSEDT já exista, 		³
//³ altera o X3_DECIMAL para 2 casas decim.	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->(dbSeek("K5_PAUSEDT")) .And. SX3->X3_DECIMAL == 0
	RecLock("SX3",.F.)       
	SX3->X3_DECIMAL	:= 2
	dbCommit()
	MsUnLock()	
	X31UpdTable("SK5")
EndIf  

PutSx1("TMKR501","11","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR11","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).") 
	
PutSx1("TMKR502","13","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR13","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).")  
	
PutSx1("TMKR503","15","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR15","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).")							

PutSx1("TMKR504","15","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR15","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).")							
	
PutSx1("TMKR505","15","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR15","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).")	
	
PutSx1("TMKR507","13","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR13","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).") 
	
PutSx1("TMKR508","09","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).")
	
PutSx1("TMKR509","14","Exibe sub-equipes ?","Exibe sub-equipes ?","Exibe sub-equipes ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR14","Sim","Sim","Sim","",;
	"Não","Não","Não",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	{"Informe o relatório deverá exibir as equipes associadas (Grupo Superior)."},;
	"Informe o relatório deverá exibir as equipes associadas (Grupo Superior).")				

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSXI       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os indices no dicionario de dados.                     º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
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

AAdd(aSXI,{	"ADE",; 			//INDICE
			"L",;				//ORDEM 
			"ADE_FILIAL+ADE_CHORIG",;//CHAVE
			"Ch Original",;			//DESCRICAO
			"Ch Original",;			//DESCSPA
			"Ch Original",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ


AAdd(aSXI,{	"SU0",; 			//INDICE
			"3",;				//ORDEM 
			"U0_FILIAL+U0_GRPSUP",;//CHAVE
			"Gp Superior",;			//DESCRICAO
			"Gp Superior",;			//DESCSPA
			"Gp Superior",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ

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
±±ºPrograma  ³UpdHelpDesk  ºAutor  ³Michel W. Mosca  º Data ³  15/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o modelo de atendimento Help Desk                      º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdHelpDesk()

//Botoes na tela de atendimento					
Local aSKJ 		:= {}															//Registros a serem inseridos
Local aEstrutSKJ:= {"KJ_FILIAL",	"KJ_CODIGO",	"KJ_CODTELE", 	"KJ_TIPO",; 	//Estrutura do SKJ
					"KJ_NOME",		"KJ_POSICAO",	"KJ_AJUDA",		"KJ_IMAGEM",;
					"KJ_CDBLOCK",	"KJ_USERLVL"}      
Local nKACodigo := "000001"
Local nCount	:= 0   
Local nCols		:= 0					


AAdd(aSKJ,{xFilial("SKJ"),TKNUMERO('SKJ','KJ_CODIGO'),nKACodigo,"1","Compart","1","Consulta os chamados compartilhados por este chamado","bmpgroup","Tk510IConGr","0"})
ConfirmSX8()

dbSelectArea("SKJ")
dbSetOrder(3)     //KJ_FILIAL+KJ_CODTELE+KJ_CODIGO
nItens := Len(aSKJ)
For nCount := 1 To nItens  
	If !dbSeek(aSKJ[nCount][1] + aSKJ[nCount][3] + aSKJ[nCount][2])
		RecLock("SKJ",.T.)
		For nCols:=1 To Len(aSKJ[nCount])
			If FieldPos(aEstrutSKJ[nCols])>0
				FieldPut(FieldPos(aEstrutSKJ[nCols]),aSKJ[nCount,nCols])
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


			
AAdd(aSXI,{	"U0_GRPSUP",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SU0',1,xFilial('SU0')+M->U0_GRPSUP, 'U0_NOME')",; 	//"X7_REGRA" 	
			"U0_DESCSUP",; 	//"X7_CDOMIN"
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