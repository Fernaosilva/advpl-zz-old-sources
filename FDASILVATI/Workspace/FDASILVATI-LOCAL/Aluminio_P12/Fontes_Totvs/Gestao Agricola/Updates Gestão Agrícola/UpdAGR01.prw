#INCLUDE "Protheus.ch"
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"   
#DEFINE X3_OBRIGAT "Á€" 
#DEFINE X3_NAOOBRIGAT "šÀ" 

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³UpdAGR01  ³ Autor ³Ricardo Berti          ³ Data ³ 26.11.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas AGR - Gestao Agricola 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR			                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Para prox. release retirar puthelp
*/

User Function UpdAGR01(lBat)

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

DEFAULT lBat := .F.

Set Dele On

lHistorico 	:= If(lbat,.t.,MsgYesNo("Deseja efetuar a atualização do dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da base de dados antes da atualização para eventuais falhas de atualização !", "Atenção"))
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| AGrProc(@lEnd)},"Processando","Aguarde, processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AGRProc  ³ Autor ³Ricardo Berti          ³ Data ³ 26.11.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AGRProc(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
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
			nModulo := 25 // MODULO Gestao Agricola
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos (SX2) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//  			ProcRegua(8)
//			IncProc("Analisando Dicionario de Arquivos...")
//			cTexto += AGRAtuSX2()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX3) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += AGRAtuSX3()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os gatilhos (SX7)	  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Gatilhos...")
			cTexto += AGRAtuSX7()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			cTexto += AGRAtuSIX()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX6) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//-- 
//			IncProc(OemToAnsi('Analisando Parametros...'))
//			cTexto += AGRAtuSX6()
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
                Else
					IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				EndIf
			Next nX		
		
			// U_AtuBase() //Rotina para atualizar algum campo da base

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuBase    ³ Autor ³Ricardo Berti         ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campo                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
/*User Function AtuBase()

Local cQuery    := ''
Local cAliasQry := GetNextAlias()

If TCCanOpen(RetSQLName("SB1")) //Se nao existir a tabela nao processa a atualizacao
	cQuery := " SELECT B1_TRANSGE, SB1.R_E_C_N_O_ R_E_C_N_O_ "
	cQuery += "   FROM "
	cQuery += RetSQLName("SB1") + " SB1 "
	cQuery += "    WHERE B1_FILIAL = '" + xFilial("SB1") + "' "
	cQuery += "      AND B1_TRANSGE <> '2' AND SB1.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	
	While (cAliasQry)->(!Eof())
		cQuery := " UPDATE " + RetSqlName("SB1") + " SET B1_TRANSGE = '1'"
		cQuery += "   WHERE B1_TRANSGE <> '2' AND R_E_C_N_O_  = '" + AllTrim(Str(R_E_C_N_O_)) + "' "
		TCSqlExec( cQuery ) 
		(cAliasQry)->(DbSkip())
	EndDo
	
	(cAliasQry)->(DbCloseArea())
	
Endif	
	
Return Nil
*/


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AGRAtuSX3 ³ Autor ³Ricardo Berti          ³ Data ³ 26.11.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AGRAtuSX3()
Local aSX3           := {}
Local aEstrut        := {}
Local aHelpPor	:=	{}
Local aHelpEng	:=	{}
Local aHelpEsp	:=	{}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ' '
Local cAlias         := ''
Local cOrdem         := ''

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

//Criacao de novos campos em uma tabela nova, nao precisa verificar ordem 

Aadd(aSX3,{"NNA",;				//Arquivo
	"",;						//Ordem
	"NNA_NICK",;				//Campo
	"C",;						//Tipo
	20,;							//Tamanho
	0,;							//Decimal
	"Apelido",;					//Titulo
	"Apelido",;					//Titulo SPA
	"Apelido",;					//Titulo ENG
	"Apelido",;		//Descricao
	"Apelido",;		//Descricao SPA
	"Apelido",;			//Descricao ENG
	"@!",;						//Picture
	'',;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"S"})						//PYME

aHelpPor	:=	{"Informar o apelido do trabalhador.      "}
aHelpEng	:=	{"                                        "}
aHelpEsp	:=	{"                                        "}
PutHelp("PNNA_NICK",aHelpPor,aHelpEng,aHelpEsp,.T.)


Aadd(aSX3,{"NNA",;				//Arquivo
	"",;						//Ordem
	"NNA_CPF",;					//Campo
	"C",;						//Tipo
	11,;							//Tamanho
	0,;							//Decimal
	"CPF",;					//Titulo
	"CPF",;					//Titulo SPA
	"CPF",;					//Titulo ENG
	"CPF do Trabalhador",;		//Descricao
	"CPF do Trabalhador",;		//Descricao SPA
	"CPF do Trabalhador",;			//Descricao ENG
	"@R 999.999.999-99",;						//Picture
	'',;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"S"})						//PYME
aHelpPor	:=	{"Informar o CPF do trabalhador.          "}
aHelpEng	:=	{"                                        "}
aHelpEsp	:=	{"                                        "}
PutHelp("PNNA_CPF",aHelpPor,aHelpEng,aHelpEsp,.T.)


Aadd(aSX3,{"NNA",;				//Arquivo
	"",;						//Ordem
	"NNA_TIPO",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Tipo",;					//Titulo
	"Tipo",;					//Titulo SPA
	"Tipo",;					//Titulo ENG
	"Tipo da Mao de Obra",;		//Descricao
	"Tipo da Mao de Obra",;		//Descricao SPA
	"Tipo da Mao de Obra",;			//Descricao ENG
	"@!",;						//Picture
	'',;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"Pertence('12345')",;						//VLDUSER
	"1=Funcionario;2=Terceiro;3=Motorista;4=Diarista",;						//CBOX
	"1=Funcionario;2=Terceiro;3=Motorista;4=Diarista",;						//CBOX SPA
	"1=Funcionario;2=Terceiro;3=Motorista;4=Diarista",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"S"})						//PYME

aHelpPor	:=	{"Informar o tipo da mao-de-obra.         "}
aHelpEng	:=	{"                                        "}
aHelpEsp	:=	{"                                        "}
PutHelp("PNNA_TIPO",aHelpPor,aHelpEng,aHelpEsp,.T.)


Aadd(aSX3,{"NNA",;				//Arquivo
	"",;						//Ordem
	"NNA_CHAVE",;				//Campo
	"C",;						//Tipo
	20,;							//Tamanho
	0,;							//Decimal
	"Chave",;					//Titulo
	"Chave",;					//Titulo SPA
	"Chave",;					//Titulo ENG
	"Chave",;		//Descricao
	"Chave",;		//Descricao SPA
	"Chave",;			//Descricao ENG
	"@!",;						//Picture
	'',;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"S"})						//PYME


Aadd(aSX3,{"NNB",;				//Arquivo
	"",;						//Ordem
	"NNB_CODMOT",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Motorista",;					//Titulo
	"Motorista",;					//Titulo SPA
	"Motorista",;					//Titulo ENG
	"Codigo do Motorista",;		//Descricao
	"Codigo do Motorista",;		//Descricao SPA
	"Codigo do Motorista",;			//Descricao ENG
	"@!",;						//Picture
	"Vazio() .Or. ExistCpo('NNA')",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"NNA",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"S"})						//PYME

aHelpPor	:=	{"Informar o codigo do motorista.         "}
aHelpEng	:=	{"                                        "}
aHelpEsp	:=	{"                                        "}
PutHelp("PNNB_CODMOT",aHelpPor,aHelpEng,aHelpEsp,.T.)


Aadd(aSX3,{"NNB",;				//Arquivo
	"",;						//Ordem
	"NNB_PESCRG",;				//Campo
	"N",;						//Tipo
	14,;							//Tamanho
	2,;							//Decimal
	"Peso Carga",;					//Titulo
	"Peso Carga",;					//Titulo SPA
	"Peso Carga",;					//Titulo ENG
	"Peso Estimado de Carga",;		//Descricao
	"Peso Estimado de Carga",;		//Descricao SPA
	"Peso Estimado de Carga",;			//Descricao ENG
	"@E 999,999,999.99",;						//Picture
	"Positivo()",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"S"})						//PYME

aHelpPor	:=	{"Informar o peso maximo de carga.        "}
aHelpEng	:=	{"                                        "}
aHelpEsp	:=	{"                                        "}
PutHelp("PNNB_PESCRG",aHelpPor,aHelpEng,aHelpEsp,.T.)


Aadd(aSX3,{"NNB",;				//Arquivo
	"",;						//Ordem
	"NNB_CODBEM",;				//Campo
	"C",;						//Tipo
	16,;							//Tamanho
	0,;							//Decimal
	"Cod. Bem    ",;					//Titulo
	"Cod. Bem    ",;					//Titulo SPA
	"Cod. Bem    ",;					//Titulo ENG
	"Codigo do Bem            ",;		//Descricao
	"Codigo do Bem            ",;		//Descricao SPA
	"Codigo do Bem            ",;			//Descricao ENG
	"@!",;						//Picture
	"",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"ST9",;						//F3
	9,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"S"})						//PYME

aHelpPor	:=	{"Informe o cod.do bem ref.ao equipamento."}
aHelpEng	:=	{"                                        "}
aHelpEsp	:=	{"                                        "}
PutHelp("PNNB_CODBEM",aHelpPor,aHelpEng,aHelpEsp,.T.)


Aadd(aSX3,{"NNB",;				//Arquivo
	"",;						//Ordem
	"NNB_CODFAM",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Familia     ",;					//Titulo
	"Familia     ",;					//Titulo SPA
	"Familia     ",;					//Titulo ENG
	"Familia do Equipamento   ",;		//Descricao
	"Familia do Equipamento   ",;		//Descricao SPA
	"Familia do Equipamento   ",;			//Descricao ENG
	"@!",;						//Picture
	"ExistCpo('NND')",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"NND",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"S"})						//PYME

aHelpPor	:=	{"Informar a familia do equipamento.      "}
aHelpEng	:=	{"                                        "}
aHelpEsp	:=	{"                                        "}
PutHelp("PNNB_CODFAM",aHelpPor,aHelpEng,aHelpEsp,.T.)


Aadd(aSX3,{"NNR",;				//Arquivo
	"",;						//Ordem
	"NNR_PADOPE",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Padrao Oper.",;					//Titulo
	"Padrao Oper.",;					//Titulo SPA
	"Padrao Oper.",;					//Titulo ENG
	"Padrao de Operacao       ",;		//Descricao
	"Padrao de Operacao       ",;		//Descricao SPA
	"Padrao de Operacao       ",;			//Descricao ENG
	"@!",;						//Picture
	'Pertence("RV")',;			//VALID
	X3_USADO_EMUSO,;			//USADO
	'"R"',;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"R=Remessa;V=Venda",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"S"})						//PYME

aHelpPor	:=	{"Informar a operacao padrao para o local."}
aHelpEng	:=	{"                                        "}
aHelpEsp	:=	{"                                        "}
PutHelp("PNNR_PADOPE",aHelpPor,aHelpEng,aHelpEsp,.T.)


Aadd(aSX3,{"NO3",;				//Arquivo
	"",;						//Ordem
	"NO3_TXJURO",;				//Campo
	"N",;						//Tipo
	14,;							//Tamanho
	8,;							//Decimal
	"Juros (a.d.)",;					//Titulo
	"Juros (a.d.)",;					//Titulo SPA
	"Juros (a.d.)",;					//Titulo ENG
	"Juros ao Dia             ",;		//Descricao
	"Juros ao Dia             ",;		//Descricao SPA
	"Juros ao Dia             ",;			//Descricao ENG
	"@E 9,999.99999999",;						//Picture
	"Positivo()",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"S"})						//PYME

aHelpPor	:=	{"Informar a taxa de juros ao dia.        "}
aHelpEng	:=	{"                                        "}
aHelpEsp	:=	{"                                        "}
PutHelp("PNO3_TXJURO",aHelpPor,aHelpEng,aHelpEsp,.T.)


Aadd(aSX3,{"NOA",;				//Arquivo
	"",;						//Ordem
	"NOA_CODEQU",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Equipamento ",;					//Titulo
	"Equipamento ",;					//Titulo SPA
	"Equipamento ",;					//Titulo ENG
	"Codigo do Equipamento    ",;		//Descricao
	"Codigo do Equipamento    ",;		//Descricao SPA
	"Codigo do Equipamento    ",;			//Descricao ENG
	"@!",;						//Picture
	"Vazio() .Or. ExistCpo('NNB')",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"NNB",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"S"})						//PYME

aHelpPor	:=	{"Informar o codigo do equipamento.       "}
aHelpEng	:=	{"                                        "}
aHelpEsp	:=	{"                                        "}
PutHelp("PNOA_CODEQU",aHelpPor,aHelpEng,aHelpEsp,.T.)


Aadd(aSX3,{"NOA",;				//Arquivo
	"",;						//Ordem
	"NOA_CODMOT",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Motorista",;					//Titulo
	"Motorista",;					//Titulo SPA
	"Motorista",;					//Titulo ENG
	"Codigo do Motorista",;		//Descricao
	"Codigo do Motorista",;		//Descricao SPA
	"Codigo do Motorista",;			//Descricao ENG
	"@!",;						//Picture
	"Vazio() .Or. ExistCpo('NNA')",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"NNA",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"S"})						//PYME

aHelpPor	:=	{"Informar o codigo do motorista.         "}
aHelpEng	:=	{"                                        "}
aHelpEsp	:=	{"                                        "}
PutHelp("PNOA_CODMOT",aHelpPor,aHelpEng,aHelpEsp,.T.)


Aadd(aSX3,{"NP2",;				//Arquivo
	"",;						//Ordem
	"NP2_QTDHAS",;				//Campo
	"N",;						//Tipo
	6,;							//Tamanho
	2,;							//Decimal
	"Qtd. Hectare",;					//Titulo
	"Qtd. Hectare",;					//Titulo SPA
	"Qtd. Hectare",;					//Titulo ENG
	"Quantidade de hectares   ",;		//Descricao
	"Quantidade de hectares   ",;		//Descricao SPA
	"Quantidade de hectares   ",;			//Descricao ENG
	"@E 999.99",;						//Picture
	"",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"S"})						//PYME

aHelpPor	:=	{"Informe qtde.de hectares p/ a aplicacao."}
aHelpEng	:=	{"                                        "}
aHelpEsp	:=	{"                                        "}
PutHelp("PNP2_QTDHAS",aHelpPor,aHelpEng,aHelpEsp,.T.)


Aadd(aSX3,{"NPA",;				//Arquivo
	"",;						//Ordem
	"NPA_CODPRO",;				//Campo
	"C",;						//Tipo
	15,;							//Tamanho
	0,;							//Decimal
	"Cod. Produto",;					//Titulo
	"Cod.Producto",;					//Titulo SPA
	"Product Code",;					//Titulo ENG
	"Codigo do Produto        ",;		//Descricao
	"Codigo del Producto      ",;		//Descricao SPA
	"Product Code             ",;			//Descricao ENG
	"@!",;						//Picture
	"",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"S"})						//PYME


Aadd(aSX3,{"NPA",;				//Arquivo
	"",;						//Ordem
	"NPA_NFSEMI",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Emitida NF? ",;					//Titulo
	"Emitida NF? ",;					//Titulo SPA
	"Emitida NF? ",;					//Titulo ENG
	"NF Emitida no Sistema?   ",;		//Descricao
	"NF Emitida no Sistema?    ",;		//Descricao SPA
	"NF Emitida no Sistema?    ",;			//Descricao ENG
	"@!",;						//Picture
	'Pertence("NS")',;			//VALID
	X3_USADO_EMUSO,;			//USADO
	'"N"',;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"N=Nao;S=Sim",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"S"})						//PYME

aHelpPor	:=	{"Informe se ja foi emitida a NF de Saida.",;
				 "Se SIM e se o parametro MV_AGRXFAT ",;
				 "estiver ativado, sera' gerado pedido de ",;
				 "venda, ao confirmar o apontamento."}
aHelpEng:={}
aHelpEsp:={}
PutHelp("PNPA_NFSEMI",aHelpPor,aHelpEng,aHelpEsp,.T.)


Aadd(aSX3,{"NPR",;				//Arquivo
	"",;						//Ordem
	"NPR_NFSSER",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Serie da NF ",;					//Titulo
	"Serie da NF ",;					//Titulo SPA
	"Serie da NF ",;					//Titulo ENG
	"Serie da Nota Fiscal     ",;		//Descricao
	"Serie da Nota Fiscal     ",;		//Descricao SPA
	"Serie da Nota Fiscal     ",;			//Descricao ENG
	"@!",;						//Picture
	'',;			//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"S"})						//PYME


Aadd(aSX3,{"NPR",;				//Arquivo
	"",;						//Ordem
	"NPR_NFSNUM",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Numero da NF",;					//Titulo
	"Numero da NF",;					//Titulo SPA
	"Numero da NF",;					//Titulo ENG
	"Numero da Nota Fiscal    ",;		//Descricao
	"Numero da Nota Fiscal    ",;		//Descricao SPA
	"Numero da Nota Fiscal    ",;			//Descricao ENG
	"@!",;						//Picture
	'',;			//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"S"})						//PYME


Aadd(aSX3,{"NN2",;				//Arquivo
	"",;						//Ordem
	"NN2_ARM   ",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Arm. Padrao ",;					//Titulo
	"Dep. estand.",;					//Titulo SPA
	"Stand. Wareh",;					//Titulo ENG
	"Armazem Padrao           ",;		//Descricao
	"Deposito estandar",;		//Descricao SPA
	"Standard Warehouse",;			//Descricao ENG
	"@!",;						//Picture
	"Vazio() .Or. ExistCpo('NNR')",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"NNR",;						//F3
	1,;							//NIVEL
	X3_NAOOBRIGAT,;				//RESERV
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
	"",;						//FOLDER
	"S"})						//PYME

aHelpPor	:=	{"Informar o codigo do armazem padrao.    "}
aHelpEng	:=	{"                                        "}
aHelpEsp	:=	{"                                        "}
PutHelp("PNN2_ARM",aHelpPor,aHelpEng,aHelpEsp,.T.)


ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	

If SX3->(dbSeek("NN2_ARMPAD"))
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_USADO_NAOUSADO
	SX3->X3_BROWSE := "N"
	MsUnLock()
EndIf	


For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !SX3->(dbSeek( PADR(aSX3[i,3],10) ))
			If Empty(aSX3[i,2])
				cOrdem		:= ProxOrdem(aSX3[i,1])
				aSX3[i,2] 	:= cOrdem
			EndIf
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionário de Dados...") //
		Endif
	EndIf
Next i

*/
If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AGRAtuSX6| Autor ³ Microsiga S/A            ³Data³10.05.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processamento da gravacao do SX6 - Parametros              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±

Static Function AGRAtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

AADD(aSx6,{"  ",'MV_WMSMPSP','C','Numero do Mapa de Separacao WMS','','','','','','','','','000000','','','S','N'})
AADD(aSx6,{"  ",'MV_WMSACES','C','Recursos Humanos com livre acesso ao programa ','','','WMSA370 - Atribui operador ao mapa consolidado','','','','','','','','','S','N'})

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Atualizando Parametros...") //
		EndIf
	EndIf
Next i

If lSX6
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto
*/


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AGRAtuSX7 ³ Autor ³Ricardo Berti          ³ Data ³ 26.11.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AGRAtuSX7()

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX7   := .F.
Local cTexto := ''
Local aAreaSX3 := SX3->(GetArea())

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

aAdd(aSX7,{	"NN1_CODPRO",;					//Campo
			"001",;							//Sequencia
			"M->NN1_DESPRO := SB1->B1_DESC",;	//Regra
			"NN1_DESPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SB1",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("SB1")+M->NN1_CODPRO',;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NN3_SAFRA ",;					//Campo
			"001",;							//Sequencia
			"M->NN3_CODPRO := NN1->NN1_CODPRO",;	//Regra
			"NN3_CODPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NN1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('NN1')+M->NN3_SAFRA",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao


aAdd(aSX7,{	"NN3_SAFRA ",;					//Campo
			"002",;							//Sequencia
			"M->NN3_UM1PRO := SB1->B1_UM",;	//Regra
			"NN3_UM1PRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SB1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SB1')+M->NN3_CODPRO",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NN4_CODVAR",;					//Campo
			"001",;							//Sequencia
			"M->NN4_DESVAR := NNV->NNV_DESCRI",;	//Regra
			"NN4_DESVAR",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NNV",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('NNV')+M->NN3_CODPRO+M->NN4_CODVAR",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao
                                                  
aAdd(aSX7,{	"NNI_CODPRO",;					//Campo
			"001",;							//Sequencia
			"M->NNI_DESPRO := SB1->B1_DESC",;	//Regra
			"NNI_DESPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SB1",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("SB1")+M->NNI_CODPRO',;	//Chave
			"S",;							//Proprietario
			""})							//Condicao
                                                   

aAdd(aSX7,{	"NNJ_CODDES",;					//Campo
			"001",;							//Sequencia
			"M->NNJ_DESDES := NNH->NNH_DESCRI",; //Regra
			"NNJ_DESDES",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NNH",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("NNH")+M->NNJ_CODDES',;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NO1_CODCLI",;					//Campo
			"001",;							//Sequencia
			"M->NO1_NOMCLI := SA1->A1_NOME",; //Regra
			"NO1_NOMCLI",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SA1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SA1')+M->NO1_CODCLI+M->NO1_LOJCLI",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NO1_LOJCLI",;					//Campo
			"001",;							//Sequencia
			"M->NO1_NOMCLI := SA1->A1_NOME",; //Regra
			"NO1_NOMCLI",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			" ",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NO1_SAFRA ",;					//Campo
			"001",;							//Sequencia
			"M->NO1_CODPRO := NN1->NN1_CODPRO",; //Regra
			"NO1_CODPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NN1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('NN1')+M->NO1_SAFRA",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NO1_SAFRA ",;					//Campo
			"002",;							//Sequencia
			"M->NO1_DESPRO := SB1->B1_DESC",; //Regra
			"NO1_DESPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SB1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SB1')+M->NO1_CODPRO",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NP1_CODSRV",;					//Campo
			"001",;							//Sequencia
			"M->NP1_DESSRV := NN9->NN9_DESCRI",;	//Regra
			"NP1_DESSRV",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NN9",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("NN9")+M->NP1_CODSRV',;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NP1_FAZ   ",;						//Campo
			"001",;							//Sequencia
			"M->NP1_FAZNOM := NN2->NN2_NOME",;	//Regra
			"NP1_FAZNOM",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NN2",;							//Alias
			2,;								//Ordem do Indice
			'xFilial("NN2")+M->NP1_FAZ',;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NP1_SAFRA ",;					//Campo
			"001",;							//Sequencia
			"M->NP1_SAFDES := NN1->NN1_DESCRI",;	//Regra
			"NP1_SAFDES",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NN1",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("NN1")+M->NP1_SAFRA',;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NP1_TALHAO",;					//Campo
			"001",;							//Sequencia
			"M->NP1_AREA := AGRA200H()",;	//Regra
			"NP1_AREA",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NP6_PDCOD ",;					//Campo
			"001",;							//Sequencia
			'""',;							//Regra
			"NP6_CONTA",;	      			//Campo Dominio
			"X",;              				//Tipo
			"S",;  							//Posiciona?
			"CTH",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("CTH")+NN1->NN1_CLVL',;	//Chave
			"U",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NP6_PDCOD ",;					//Campo
			"002",;							//Sequencia
			'""',;							//Regra
			"NP6_CONTA",;	      			//Campo Dominio
			"X",;              				//Tipo
			"S",;  							//Posiciona?
			"SBM",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("SBM")+SB1->B1_GRUPO',;	//Chave
			"U",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NP6_PDCOD ",;					//Campo
			"003",;							//Sequencia
			'AllTrim(NN1->NN1_CONTA)+AllTrim(CTH->CTH_COMPH)+AllTrim(SBM->BM_COMPCTB)',;	//Regra
			"NP6_CONTA",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			'',;							//Chave
			"U",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPA_CODREQ",;					//Campo
			"001",;							//Sequencia
			'NNB->NNB_DESCRI',;				//Regra
			"NPA_DESEQU",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NNB",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('NNB')+M->NPA_CODEQU",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao


aAdd(aSX7,{	"NPA_CODREQ",;					//Campo
			"002",;							//Sequencia
			'M->NPA_CODTRA := NNB->NNB_CODTRA',;	//Regra
			"NPA_CODTRA",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPA_CODREQ",;					//Campo
			"003",;							//Sequencia
			'M->NPA_CODMOT := NNB->NNB_CODMOT',;	//Regra
			"NPA_CODMOT",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPA_CODREQ",;					//Campo
			"004",;							//Sequencia
			'M->NPA_QTDEST := NNB->NNB_PESCRG',;	//Regra
			"NPA_QTDEST",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPA_CODMOT",;					//Campo
			"001",;							//Sequencia
			'NNA->NNA_NOME',;				//Regra
			"NPA_NOMMOT",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NNA",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('NNA')+M->NPA_CODMOT",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPA_CODTRA",;					//Campo
			"001",;							//Sequencia
			'SA4->A4_NOME',;				//Regra
			"NPA_DESTRA",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SA4",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SA4')+M->NPA_CODTRA",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPA_QTDEST",;					//Campo
			"001",;							//Sequencia
			'(M->NPA_QTDEST * M->NPA_VLRUNI)',;		//Regra
			"NPA_VLRTOT",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPA_SAFRA ",;					//Campo
			"001",;							//Sequencia
			"M->NPA_CODPRO := NN1->NN1_CODPRO",;	//Regra
			"NPA_CODPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NN1",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("NN1")+M->NPA_SAFRA',;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPA_SAFRA ",;					//Campo
			"002",;							//Sequencia
			"M->NPA_DESPRO := SB1->B1_DESC",;	//Regra
			"NPA_DESPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SB1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SB1')+M->NPA_CODPRO",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPA_SAFRA ",;					//Campo
			"003",;							//Sequencia
			"M->NPA_UM := SB1->B1_UM",;		//Regra
			"NPA_UM",;	      				//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPA_VLRUNI",;					//Campo
			"001",;							//Sequencia
			"(M->NPA_QTDEST * M->NPA_VLRUNI)",;		//Regra
			"NPA_VLRTOT",;	      				//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPD_SAFRA ",;					//Campo
			"001",;							//Sequencia
			"M->NPD_CODPRO := NN1->NN1_CODPRO",;	//Regra
			"NPD_CODPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NN1",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("NN1")+M->NPD_SAFRA',;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPD_SAFRA ",;					//Campo
			"002",;							//Sequencia
			"M->NPD_UM1PRO := SB1->B1_UM",;	//Regra
			"NPD_UM1PRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SB1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SB1')+M->NPD_CODPRO",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPI_ARM   ",;					//Campo
			"001",;							//Sequencia
			"M->NPI_ARMDES := NNR->NNR_DESCRI",;	//Regra
			"NPI_ARMDES",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NNR",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('NNR')+M->NPI_ARM",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPI_CDCLID",;					//Campo
			"001",;							//Sequencia
			"M->NPI_DSCLID := SA1->A1_NOME",;	//Regra
			"NPI_DSCLID",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SA1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SA1')+M->NPI_CDCLID+IIf(Empty(M->NPI_LJCLID),'01',M->NPI_LJCLID)",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPI_CDCLID",;					//Campo
			"002",;							//Sequencia
			"M->NPI_EDCLID := SA1->A1_END",;	//Regra
			"NPI_EDCLID",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPI_CDCLIO",;					//Campo
			"001",;							//Sequencia
			"M->NPI_DSCLIO := SA1->A1_NOME",;	//Regra
			"NPI_DSCLIO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SA1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SA1')+M->NPI_CDCLIO+IIf(Empty(M->NPI_LJCLIO),'01',M->NPI_LJCLIO)",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPI_CDCLIO",;					//Campo
			"002",;							//Sequencia
			"M->NPI_EDCLIO := SA1->A1_END",;	//Regra
			"NPI_EDCLIO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPI_CODMOT",;					//Campo
			"001",;							//Sequencia
			"M->NPI_DESMOT := NNE->NNE_DESCRI",;	//Regra
			"NPI_DESMOT",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NNE",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('NNE')+M->NPI_CODMOT",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPI_LJCLID",;					//Campo
			"001",;							//Sequencia
			"M->NPI_EDCLID := SA1->A1_END",;	//Regra
			"NPI_EDCLID",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SA1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SA1')+M->NPI_CDCLID+M->NPI_LJCLID",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPI_LJCLIO",;					//Campo
			"001",;							//Sequencia
			"M->NPI_EDCLIO := SA1->A1_END",;	//Regra
			"NPI_EDCLIO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SA1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SA1')+M->NPI_CDCLIO+M->NPI_LJCLIO",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPI_SAFRA ",;					//Campo
			"001",;							//Sequencia
			"M->NPI_CODPRO := NN1->NN1_CODPRO",;	//Regra
			"NPI_CODPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NN1",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("NN1")+M->NPI_SAFRA',;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPI_SAFRA ",;					//Campo
			"002",;							//Sequencia
			"M->NPI_UM := SB1->B1_UM",;	//Regra
			"NPI_UM",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SB1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SB1')+M->NPI_CODPRO",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPI_SAFRA ",;					//Campo
			"003",;							//Sequencia
			"M->NPI_DESPRO := SB1->B1_DESC",;		//Regra
			"NPI_DESPRO",;	      				//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPI_SAFRA ",;					//Campo
			"004",;							//Sequencia
			"M->NPI_SAFDES := NN1->NN1_DESCRI",;	//Regra
			"NPI_SAFDES",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			'',;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPK_CODCLI",;					//Campo
			"001",;							//Sequencia
			"SA1->A1_NOME",;	//Regra
			"NPK_NOMCLI",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SA1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SA1')+M->NPK_CODCLI+IIF(Empty(M->NPK_LOJCLI),'',M->NPK_LOJCLI)",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPK_LOJCLI",;					//Campo
			"001",;							//Sequencia
			"SA1->A1_NOME",;	//Regra
			"NPK_NOMCLI",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SA1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SA1')+M->NPK_CODCLI+M->NPK_LOJCLI",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao


aAdd(aSX7,{	"NPL_CODCLI",;					//Campo
			"001",;							//Sequencia
			"M->NPL_NOMCLI := SA1->A1_NOME",;	//Regra
			"NPL_NOMCLI",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SA1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SA1')+M->NPL_CODCLI",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPL_LOJCLI",;					//Campo
			"001",;							//Sequencia
			"M->NPL_NOMCLI := SA1->A1_NOME",;	//Regra
			"NPL_NOMCLI",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SA1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SA1')+M->NPL_CODCLI+M->NPL_LOJCLI",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPO_SAFRA ",;					//Campo
			"001",;							//Sequencia
			"M->NPO_CODPRO := NN1->NN1_CODPRO",;	//Regra
			"NPO_CODPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NN1",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("NN1")+M->NPO_SAFRA',;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPO_SAFRA ",;					//Campo
			"002",;							//Sequencia
			"M->NPO_UM := SB1->B1_UM",;		//Regra
			"NPO_UM",;	      	 			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SB1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SB1')+M->NPO_CODPRO",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao


aAdd(aSX7,{	"NPR_SAFRA ",;					//Campo
			"001",;							//Sequencia
			"M->NPR_CODPRO := NN1->NN1_CODPRO",;	//Regra
			"NPR_CODPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NN1",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("NN1")+M->NPR_SAFRA',;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPR_UM    ",;						//Campo
			"002",;							//Sequencia
			"M->NPR_UM := SB1->B1_UM",;		//Regra
			"NPR_UM",;	      	 			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SB1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SB1')+M->NPR_CODPRO",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NQD_CODEQU",;						//Campo
			"001",;							//Sequencia
			"NNB->NNB_DESCRI",;		//Regra
			"NQD_DESEQU",;	      	 			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NNB",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('NNB')+M->NQD_CODEQU",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao
                
aAdd(aSX7,{	"NQD_CODSRV",;					//Campo
			"001",;							//Sequencia
			"NN9->NN9_DESCRI",;	//Regra
			"NQD_DESSRV",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NN9",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("NN9")+M->NQD_CODSRV',;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NQT_CODPRO",;					//Campo
			"001",;							//Sequencia
			"SB1->B1_UM",; 					//Regra
			"NQT_UM",;		      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SB1",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SB1')+M->NQT_CODPRO",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NQT_CODPRO",;					//Campo
			"002",;							//Sequencia
			"SB1->B1_DESC",;				//Regra
			"NQT_DESPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			'',;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NQT_QUANT ",;					//Campo
			"001",;							//Sequencia
			"M->NQT_QUANT * SB1->B1_UPRC",;	//Regra
			"NQT_CUSTO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			'',;							//Chave
			"S",;							//Proprietario
			""})							//Condicao


aAdd(aSX7,{	"NPR_NUMAUT",;					//Campo
			"001",;							//Sequencia
			'SA4->A4_NOME',;				//Regra
			"NPA_DESTRA",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"SA4",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('SA4')+M->NPA_CODTRA",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPR_NUMAUT",;					//Campo
			"002",;							//Sequencia
			"M->NPR_CODCLI := NPD->NPD_CODCLI",;	//Regra
			"NPR_CODCLI",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NPD",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('NPD')+M->NPR_NUMAUT",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPR_NUMAUT",;					//Campo
			"003",;							//Sequencia
			"M->NPR_LOJCLI := NPD->NPD_LOJCLI",;	//Regra
			"NPR_LOJCLI",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NPD",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('NPD')+M->NPR_NUMAUT",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPR_NUMAUT",;					//Campo
			"004",;							//Sequencia
			"M->NPR_CODPRO := NPD->NPD_CODPRO",;	//Regra
			"NPR_CODPRO",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NPD",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('NPD')+M->NPR_NUMAUT",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPR_NUMAUT",;					//Campo
			"005",;							//Sequencia
			"M->NPR_UM := NPD->NPD_UM1PRO",;	//Regra
			"NPR_UM",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NPD",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('NPD')+M->NPR_NUMAUT",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"NPR_NUMAUT",;					//Campo
			"006",;							//Sequencia
			"M->NPR_PSBRUT := NPD->NPD_QTDPRO",;	//Regra
			"NPR_PSBRUT",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"NPD",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('NPD')+M->NPR_NUMAUT",;	//Chave
			"S",;							//Proprietario
			""})							//Condicao

ProcRegua(Len(aSX7))

dbSelectArea("SX7")
SX7->(DbSetOrder(1))
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
		Else	
			RecLock("SX7",.F.)
		Endif
		lSX7 := .T.
		For j:=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Gatilhos...")
	
		If SX3->(MsSeek(aSX7[i,1])) .And. SX3->X3_TRIGGER <> "S"
			SX3->(RecLock("SX3",.F.))
			SX3->X3_TRIGGER:="S"	
			SX3->(MsUnLock())
		EndIf
	
	EndIf
Next i

If lSX7
	cTexto += "Gatilhos Atualizados"+CHR(13)+CHR(10)
EndIf

SX3->(RestArea(aAreaSX3))
Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AGRAtuSIX ³ Autor ³Ricardo Berti          ³ Data ³ 26.11.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AGRAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.
Local cDelInd   := ''  
Local cMsg		:= ''  
#IFNDEF TOP
	Local cDriver	:= __cRDD
	Local cIndice	:= ''
#ENDIF

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

aadd(aSIX,{"NP1",;   											//Indice
	"2",;                 										//Ordem
	"NP1_FILIAL+NP1_SAFRA+NP1_FAZ+NP1_TALHAO+NP1_CODSRV",;  	//Chave
	"Cod. Safra+Cod. Fazenda+Cod. Talhao+Cod. Serv.",; 			//Descicao Port.
	"Cod. Safra+Cod. Fazenda+Cod. Talhao+Cod. Serv.",;		//Descicao Spa.
	"Cod. Safra+Cod. Fazenda+Cod. Talhao+Cod. Serv.",;				//Descicao Eng.
	"S",; 		 												//Proprietario
	"",;  														//F3
	"",;  														//NickName
	"S"}) 														//ShowPesq

aadd(aSIX,{"NPK",;   											//Indice
	"1",;                 										//Ordem
	"NPK_FILIAL+NPK_CODCLI+NPK_LOJCLI+NPK_SAFRA+NPK_ARM",;  	//Chave
	"Cod. Cliente+Loj. Cliente+Safra+Armazem",; 			//Descicao Port.
	"Cod. Cliente + Tiend Client + Cosecha + Almacen",;		//Descicao Spa.
	"Custom.Code + Custom.Store + Crop + Warehouse",;				//Descicao Eng.
	"S",; 		 												//Proprietario
	"",;  														//F3
	"",;  														//NickName
	"S"}) 														//ShowPesq

aadd(aSIX,{"NPL",;   											//Indice
	"1",;                 										//Ordem
	"NPL_FILIAL+NPL_CODCLI+NPL_LOJCLI+NPL_SAFRA+NPL_ARM",;  	//Chave
	"Cod. Cliente+Loj. Cliente+Safra+Armazem",; 			//Descicao Port.
	"Cod. Cliente + Tiend Client + Cosecha + Almacen",;		//Descicao Spa.
	"Custom.Code + Custom.Store + Crop + Warehouse",;				//Descicao Eng.
	"S",; 		 												//Proprietario
	"",;  														//F3
	"",;  														//NickName
	"S"}) 														//ShowPesq

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					(aSix[i,1])->(DbCloseArea())
					DbSelectArea("SX2")
					DbSetOrder(1)
					
					If DbSeek(aSix[i,1])
						cIndice	:= RetArq( cDriver, AllTrim(SX2->X2_PATH) + AllTrim( SX2->X2_ARQUIVO ), .F. )
						MsErase(cIndice)	
						cMsg:= "Foram excluídos os indices das tabelas: "
					Else
						cMsg:= "Apague os indices das tabelas: "
					Endif
				
					cDelInd += aSix[i,1]+"/"
					dbSelectArea("SIX")
				#ENDIF
			EndIf
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf
If !Empty(cDelInd)
	cTexto += cMsg+cDelInd+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAGR			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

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
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Kleber Dias Gomes   º Data ³  27/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima ordem no SX3 para criacao de novos camposº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Geral                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProxOrdem(cTabela,cOrdem)

Local aOrdem	:= {"0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","X","W","Y","Z"}
Local cProxOrdem:= ""
Local nX		:= 0
Local aAreaSX3 := SX3->(GetArea())

Default cOrdem	:= ""

// Verificando a ultima ordem utilizada
If Empty(cOrdem)
	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek(cTabela)
	Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
		cOrdem := SX3->X3_ORDEM
		SX3->(dbSkip())
	Enddo
Endif

// Criando a nova ordem para o cadastro do novo campo
If Val(SubStr(cOrdem,2,1)) < 9
	cProxOrdem 	:= SubStr(cOrdem,1,1) + Str((Val(SubStr(cOrdem,2,1))+1),1)
Else
	For nX := 1 To Len(aOrdem)
		If aOrdem[nX] == SubStr(cOrdem,1,1)
			Exit
		Endif
	Next
	cProxOrdem 	:= aOrdem[nX+1] + "0"
Endif

SX3->(RestArea(aAreaSX3))
Return cProxOrdem
