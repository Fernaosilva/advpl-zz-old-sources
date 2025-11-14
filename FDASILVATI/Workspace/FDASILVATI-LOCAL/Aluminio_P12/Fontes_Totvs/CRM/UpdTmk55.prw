#INCLUDE "Protheus.ch"
#INCLUDE "UPDTMK03.CH"

#define STR0001 "Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo!"+;
	" Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"
#define STR0002 "Atenção"
#define STR0003 "Atualização do Dicionário"
#define STR0004 "Processando"
#define STR0005 "Aguarde, processando preparação dos arquivos"
#define STR0006 "Atualização efetuada!"
#define STR0007 "Arquivos Texto (*.TXT) |*.txt|"
#define STR0008 "Verificando integridade dos dicionários...."
#define STR0009 "Empresa : "
#define STR0010 "Atualizando dicionário"
#define STR0011 "Log da atualizacao "
#define STR0012 "Atualizacao concluida com sucesso"
#define STR0013 "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
#define STR0014 "Destinatarios do email da geracao de titulos,"
#define STR0015 "separados por ponto-e-virgula"
#define STR0016 "Atualizado parametro "

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "       //Nao permite alteracao do campo

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdTmk55 ³ Autor ³ Service Desk          ³ Data ³ 07/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas para utilizacao do TeleAtendimento.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ P10                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdTmk55()

cArqEmp     := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd     := {}
PRIVATE aREOPEN     := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico  := MsgYesNo(STR0001, STR0002) //"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
lEmpenho    := .F.
lAtuMnu     := .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0003 //"Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| UpdDB(@lEnd)},STR0004,STR0005,.F.),oMainWnd:End() , STR0006),oMainWnd:End()) //"Processando"###"Aguarde, processando preparação dos arquivos"###"Atualização efetuada!"

Return     


/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±ºPrograma  ³UpdDB        ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas para utilizacao do TeleAtendimento.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ P10                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdDB(lEnd)
	Local cFile		:=""						//Nome do arq. de log
	Local cMask		:= STR0007					//"Arquivos Texto (*.TXT) |*.txt|"
	Local cTexto	:= ''						//Texto a ser gravado no Log
	Local nRecno	:= 0						//Nr. do registro
	Local nI		:= 0						//Usada em lacos For...Next
	Local nX		:= 0						//Usada em lacos For...Next
	Local aRecnoSM0	:= {}     					//Array com os Recnos da tab. de empresas
	Local lOpen     := .F.						//Indica se conseguiu fazer a abertura
	Local aPHelpPor :={}
	Local aPHelpEng :={}
	Local aPHelpSpa :={}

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

				cTexto += STR0010 + CRLF // "Atualizando dicionário"
				//Cria os campos do arquivo no dicionário
				UpdSx3()

				RpcClearEnv()
				If !( lOpen := MyOpenSm0Ex() )
					Exit
				EndIf
			Next nI

			If lOpen

				cTexto := STR0011+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
				__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
				DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
				DEFINE MSDIALOG oDlg TITLE STR0012 From 3,0 to 340,417 PIXEL //"Atualizacao concluida com sucesso"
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
                           
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³ Service Desk         ³ Data ³ 28/09/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ P10                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
Local lShared	:= .F.
Local lReadonly	:= .F.
Local lNewArea	:= .T.


	Local lOpen := .F.		//Indica se conseguiu fazer a abertura
	Local nLoop := 0 		//Usada em lacos For...Next

	For nLoop := 1 To 20
		dbUseArea( lNewArea,, "SIGAMAT.EMP", "SM0", lShared, lReadonly )
		If !Empty( Select( "SM0" ) )
			lOpen := .T.
			dbSetIndex("SIGAMAT.IND")
			Exit
		EndIf
		Sleep( 500 )
	Next nLoop

	If !lOpen
		Aviso( STR0002, STR0013, { "Ok" }, 2 )  //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	EndIf

Return( lOpen )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX3       ºAutor  ³Service Desk     º Data ³  07/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria  campos das tabelas no dicionario de dados.            º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSX3()
Local aSX3   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX3	 	:= .F.
Local nX	 	:= 0
Local cAlias	:= '' 
Local aPHelpPor := {}
Local cNum      := ""

aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			 "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			 "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			 "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ADE_CODOBS                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->( DbSeek( "ADF" ) )
SX3->( DbSkip(-1) )
cNum := Soma1( SX3->X3_ORDEM, 2 )

Aadd(aSX3,{"ADE",;				//Arquivo
   			cNum,;			//Ordem
			"ADE_CODOBS",;				//Campo
			"C",;						//Tipo
			6,;							//Tamanho
			0,;							//Decimal
			"Cod Observ",;		   		//Titulo
			"Cod Observ",;		  		//Titulo SPA
			"Cod Observ",;		  		//Titulo ENG
			"Codigo Observacoes",;	    //Descricao
			"Codigo Observacoes",;	    //Descricao SPA
			"Codigo Observacoes",;	    //Descricao ENG
			"",;						//Picture
			"",;	   	       		    //VALID
			X3_USADO_NAOUSADO,;			//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			"",;						//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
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
			"1"})						//FOLDER  	

aPHelpPor := {"Codigo do Memo das Observacoes ",;
			  "do Solicitante",;
			  "",;
			  ""}                                       
			  
PutHelp("PADE_CODOBS",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ADE_OBSMEM                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cNum := Soma1( cNum, 2 )

Aadd(aSX3,{"ADE",;				//Arquivo
			cNum,;						//Ordem
			"ADE_OBSMEM",;				//Campo
			"M",;						//Tipo
			80,;						//Tamanho
			0,;							//Decimal
			"Obs Solicitante",;			//Titulo
			"Obs Solicitante",;			//Titulo SPA
			"Obs Solicitante",;			//Titulo ENG
			"Obs Solicitante",;			//Descricao
			"Obs Solicitante",;			//Descricao SPA
			"Obs Solicitante",;	 		//Descricao ENG
			"",;						//Picture
			"",;						//VALID
			X3_USADO_EMUSO,;			//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			"",;						//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"s",;						//BROWSE
			"A",;						//VISUAL
			"V",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;							//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			""})						//FOLDER  		

aPHelpPor := {"Observacoes do Solicitante",;
			  "",;
			  "",;
			  ""}
			  
PutHelp("PADE_OBSMEM",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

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
			IncProc(STR0016)//"Atualizando Dicionario de Dados..."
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

Return Nil