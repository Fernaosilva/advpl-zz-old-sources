#INCLUDE "Protheus.ch"
#INCLUDE "UPDSMCTI.CH"

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSMCTI  ³ Autor ³Michel W. Mosca        ³ Data ³ 27/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas para utilizacao da API SmartCTI.   ³±±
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
User Function UpdSMCTI()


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
	ON INIT If(lHistorico,(Processa({|lEnd| UpdDB(@lEnd)},STR0004,STR0005,.F.) , STR0006),oMainWnd:End()) //"Processando"###"Aguarde, processando preparação dos arquivos"###"Atualização efetuada!"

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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//Cria a tabela no dicionário de dados 
			cTexto += STR0010+CHR(13)+CHR(10)//"Criando tabela SK4 no dicionário de dados"
			UpdSX2()
			//Cria os campos do arquivo no dicionário
			cTexto += STR0011+CHR(13)+CHR(10)//"Criando campos da tabela SK4, SU7 e SUO no dicionário de dados"
			UpdSX3()     
			//Cria Indices                                     
			cTexto += STR0012+CHR(13)+CHR(10)//"Criando indices da tabela SK4 no dicionário de dados"
			UpdSIX()
			//Cria folders
			cTexto += STR0013+CHR(13)+CHR(10)//"Criando novo folder de Telefonia em SU7"
			UpdSxA()      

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
±±ºPrograma  ³UpdSX2       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria a tabela no dicionario de dados.                       º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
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

aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_MODO","X2_PYME"}

Aadd(aSX2,{"SK4",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Conexões CTI",;			//X2_NOME
	"Conexión CTI",;			//X2_NOMESPA
	"CTI Link",;			//X2_NOMEENG
	"C",;						//X2_MODO
	"S"})						//X2_PYME

ProcRegua(Len(aSX2))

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
			IncProc(STR0017)//"Atualizando Dicionario de Arquivos..."
		EndIf
	EndIf
Next i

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

aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ K4_FILIAL                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SK4",;				//Arquivo
	"01",;						//Ordem
	"K4_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Filial",;					//Titulo SPA
	"Filial",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Filial do Sistema",;		//Descricao SPA
	"Filial do Sistema",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ K4_COD                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SK4",;				//Arquivo
	"02",;						//Ordem
	"K4_COD",;					//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Codigo",;					//Titulo
	"Codigo",;					//Titulo SPA
	"Code",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"99",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"IIF(INCLUI,GETSXENUM('SK4','K4_COD'),'')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"¦+",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"Ç",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ K4_LINKID                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SK4",;				//Arquivo
	"03",;						//Ordem
	"K4_LINKID",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"LINK ID",;					//Titulo
	"LINK ID",;					//Titulo SPA
	"LINK ID",;		   			//Titulo ENG
	"Id. da conexão",;			//Descricao
	"Id. de la conexión",;		//Descricao SPA
	"Id of connection",;		//Descricao ENG
	"99",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"¦+",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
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
	""})						//FOLDER

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ K4_DESC                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SK4",;				//Arquivo
	"04",;						//Ordem
	"K4_DESC",;			   		//Campo
	"C",;						//Tipo
	255,;						//Tamanho
	0,;							//Decimal
	"DESCRICAO",;				//Titulo
	"DESCRIPCION",;				//Titulo SPA
	"DESCRIPTION",;				//Titulo ENG
	"Descreva o Link",;			//Descricao
	"Describe el Link",;		//Descricao SPA
	"Describe Link",;			//Descricao ENG
	"@X",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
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
	""})						//FOLDER

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ K4_CMD_URL                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SK4",;				//Arquivo
	"05",;						//Ordem
	"K4_CMD_URL",;				//Campo
	"C",;						//Tipo
	255,;						//Tamanho
	0,;							//Decimal
	"URL LOCATION",;			//Titulo
	"URL LOCATION",;			//Titulo SPA
	"URL LOCATION",;			//Titulo ENG
	"End. IP do WS",;			//Descricao
	"End. IP do WS",;			//Descricao SPA
	"WS IP Address",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"Ç",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ K4_ENABLE                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SK4",;				//Arquivo
	"06",;						//Ordem
	"K4_ENABLE",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"LINK ATIVO",;		   		//Titulo
	"LINK ACTIVO",;		  		//Titulo SPA
	"ACTIVE LINK",;		  		//Titulo ENG
	"Indica link ativo",;		//Descricao
	"Indica link ativo",;		//Descricao SPA
	"Set active link",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(INCLUI,'1','')",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"Ç",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Sim;2=Não",;				//CBOX
	"1=Si;2=No",;				//CBOX SPA
	"1=Yes;2=No",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ U7_AGENTID                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SU7",;				//Arquivo
	"28",;						//Ordem
	"U7_AGENTID",;				//Campo
	"C",;						//Tipo
	50,;						//Tamanho
	0,;							//Decimal
	"Agent ID",;				//Titulo
	"Agent ID",;				//Titulo SPA
	"Agent ID",;				//Titulo ENG
	"ID do agente DAC",;		//Descricao
	"ID do agente DAC",;		//Descricao SPA
	"ACD Agent ID",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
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
	"3"})						//FOLDER

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ U0_ACDGRP                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"SU0",;				//Arquivo
	"35",;						//Ordem
	"U0_ACDGRP",;				//Campo
	"C",;						//Tipo
	50,;						//Tamanho
	0,;							//Decimal
	"GRUPO DAC",;				//Titulo
	"GRUPO DAC",;				//Titulo SPA
	"ACD GROUP",;				//Titulo ENG
	"Id do grupo DAC",;	   		//Descricao
	"Id do grupo DAC",;	  		//Descricao SPA
	"ACD Group ID",;	  		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;   						//CBOX
	"",;   						//CBOX SPA
	"",;  						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"2"})						//FOLDER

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
//³ Atualiza o campo U0_TIPOCTI     ³
//³ Considerando que este campo     |
//| ja existe desde a versão 6.09   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("U0_TIPOCTI")
	RecLock("SX3",.F.)      
	Replace SX3->X3_VALID 		With "Vazio() .OR. Pertence('1234')"
	Replace SX3->X3_CBOX  		With "1=MODEM;2=CTI;3=MANUAL;4=SMARTCTI"
	Replace SX3->X3_CBOXSPA 	With "1=MODEM;2=CTI;3=MANUAL;4=SMARTCTI"
	Replace SX3->X3_CBOXENG 	With "1=MODEM;2=CTI;3=MANUAL;4=SMARTCTI"  
	dbCommit()
	MsUnLock()	
EndIf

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

AAdd(aSXA,{	"SU7",; 		//XA_ALIAS
			"3",;			//XA_ORDEM
			"Telefonia",;	//XA_DESCRIC
			"Telefonia",;	//XA_DESCSPA
			"Telephony",;	//XA_DESCENG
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

AAdd(aSXI,{	"SK4",; 			//INDICE
			"1",;				//ORDEM 
			"K4_FILIAL+K4_COD",;//CHAVE
			"CODIGO",;			//DESCRICAO
			"CODIGO",;			//DESCSPA
			"CODE",;			//DESCENG
			"U",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			""})				//SHOWPESQ
			
AAdd(aSXI,{	"SK4",;				//INDICE
			"2",;	 			//ORDEM 
			"K4_FILIAL+K4_LINKID",;//CHAVE
			"LINK ID",;			//DESCRICAO
			"LINK ID",;			//DESCSPA
			"LINK ID",;			//DESCENG
			"U",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			""})				//SHOWPESQ
	

                    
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