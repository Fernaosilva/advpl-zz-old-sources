#INCLUDE "Protheus.ch"

// X3_USADO
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "			
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"

// X3_RESERV
#DEFINE X3_OBRIGATR "Á€"		// o campo fica obrigatorio
#DEFINE X3_RESER_NUMERICO "øÇ"	// nao deixa alterar a ordem
#DEFINE X3_RESER "þÀ"			// deixa alterar a ordem
#DEFINE X3_RES	"€€"			// nao usado  -  nao deve ser usado junto com o X3_USADO_EMUSO

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDVEIEM ³ Autor ³ Andre Luis Almeida    ³ Data ³ 21/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ UPDATE referente ao Requisito: 0015-Comissao Concessionaria³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracoes³ SX2 / SX3 / SIX / SXB ( UPDM0015.PRW )                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ VZ8 / VD1 / VD2                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Concessionarias                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDVEIEM()
cArqEmp := "SigaMat.Emp"
nModulo		:= 11
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 		:= {}
PRIVATE aREOPEN	 		:= {}
PRIVATE oMainWnd 
PRIVATE lMsFinalAuto 	:= .F.
PRIVATE lOpen			:= .F.

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário V.2012? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário V.2012"
ACTIVATE 	WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| VEIProc(@lEnd,@lOpen)},"Processando","Aguarde , processando preparação dos arquivos",.F.) ,If(lOpen,Final("Atualização efetuada!"),oMainWnd:End())),oMainWnd:End())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIProc   ³ Autor ³Eduardo Riera          ³ Data ³01/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIProc(lEnd,lOpen)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo   := "DM"
Local nRecno    := 0
Local nI        := 0
Local aRecnoSM0 := {}     
Local nX		:= 0

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")

If MyOpenSm0Ex()
	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
		Aadd(aRecnoSM0,SM0->(RECNO()))
		dbSkip()
	EndDo
		
	For nI := 1 To Len(aRecnoSM0)
		SM0->(dbGoto(aRecnoSM0[nI]))
		RpcSetType(2) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
	Next nI
	         
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			ProcRegua(8)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Arquivos...")
			cTexto += VEIAtuSX2()   

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += VEIAtuSX3()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza indices                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando indices...")
			cTexto += VEIAtuSIX()			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padroes.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas Padroes...")
		    cTexto += VEIAtuSXB()				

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
				EndIf
			Next nX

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

/*    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSX2 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cNome

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("VV1")
cNome := cEmpAnt+"0"

Aadd(aSX2,{'VD1','','VD1990','Premiações','Premiações','Premiações','','E','E','E',0,'','VD1_FILIAL+VD1_CODPRE','S',11,''})
Aadd(aSX2,{'VD2','','VD2990','Movimento Comissões/Premiações','Movimento Comissões/Premiações','Movimento Comissões/Premiações','','E','E','E',0,'','VD2_FILIAL+VD2_CODIGO','S',11,''})

If Len(aSX2) == 0
	Return ""
Endif

ProcRegua(Len(aSX2))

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
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Arquivos...") //
		EndIf
	EndIf
Next i
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function VEIAtuSX3()
Local aSX3    := {}
Local aHelpPor:= {}
Local aHelpEng:= {}
Local aHelpSpa:= {}
Local j       := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := ''
Local ni      := 0

aHelpPor:= {}
aHelpEng:= {}
aHelpSpa:= {}

aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicoes a serem consideradas na definicao dos campos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Titulo 		= 12 caracteres
// Descricao 	= 25 caracteres
// Help			= 40 caracteres por linha de help

DbSelectArea("SX3")
DbSetOrder(2)

//////////////////////////////////////////////////    V Z 8    //////////////////////////////////////////////////

If DbSeek("VZ8_FILIAL") // Alterar Ordem
	Aadd(aSX3,{'VZ8',"01",'VZ8_FILIAL',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf

Aadd(aSX3,{'VZ8',"02",'VZ8_CODCOM','C',6,0,'Cód Comissão','Cód Comissão','Cód Comissão','Cód Referência Comissão','Cód Referência Comissão','Cód Referência Comissão','@!', ,X3_USADO_EMUSO,'If(Inclui,GetSXENum("VZ8","VZ8_CODCOM"),VZ8->VZ8_CODCOM)',,1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'V'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         , ,'N','N','N', , })
aHelpPor :=	{"Informe o código de Referência","da Comissão."}
aHelpSpa :=	{"Informe o código de Referência","da Comissão."}
aHelpEng :=	{"Informe o código de Referência","da Comissão."}
PutHelp("PVZ8_CODCOM",aHelpPor,aHelpEng,aHelpSpa,.T.)

If DbSeek("VZ8_MODVDA") // Alterar Ordem
	Aadd(aSX3,{'VZ8',"03",'VZ8_MODVDA',,,,,,,,,,,,,,,,X3_OBRIGATR,,,,,,,,,,,,,,,,,,,,,,,})
	aHelpPor :=	{"Informe a Modalidade de Venda para","a regra de comissão, exemplo:","- Veiculos Novos","- Veiculos Usados","- Faturamento Direto"}
	aHelpSpa :=	{"Informe a Modalidade de Venda para","a regra de comissão, exemplo:","- Veiculos Novos","- Veiculos Usados","- Faturamento Direto"}
	aHelpEng :=	{"Informe a Modalidade de Venda para","a regra de comissão, exemplo:","- Veiculos Novos","- Veiculos Usados","- Faturamento Direto"}
	PutHelp("PVZ8_MODVDA",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf
If DbSeek("VZ8_DESMOD") // Alterar Ordem
	Aadd(aSX3,{'VZ8',"03",'VZ8_DESMOD',,,,,,,,,,,,,'if(!Inclui,Posicione("SX5",1,xFilial("SX5")+"V4"+VZ8->VZ8_MODVDA,"X5_DESCRI"),"")',,,,,,,,'V','V',,,,,,,,'Posicione("SX5",1,xFilial("SX5")+"V4"+VZ8->VZ8_MODVDA,"X5_DESCRI")',,,,,,,,,})
EndIf

Aadd(aSX3,{'VZ8',"03",'VZ8_MAPRES','C',3,0,'Mapa Result.','Mapa Result.','Mapa Result.','Mapa de Resultado','Mapa de Resultado','Mapa de Resultado','@!','VA310MAPA()',X3_USADO_EMUSO,,'VS5',1            ,X3_OBRIGATR,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o código do Mapa de Resultado","que será usado para se escolher o","campo Base para a aplicação dos","percentuais da Comissão."}
aHelpPor :=	{"Informe o código do Mapa de Resultado","que será usado para se escolher o","campo Base para a aplicação dos","percentuais da Comissão."}
aHelpPor :=	{"Informe o código do Mapa de Resultado","que será usado para se escolher o","campo Base para a aplicação dos","percentuais da Comissão."}
PutHelp("PVZ8_MAPRES",aHelpPor,aHelpEng,aHelpSpa,.T.)

If DbSeek("VZ8_FXAINI") // Alterar Ordem
	Aadd(aSX3,{'VZ8',"04",'VZ8_FXAINI',,,,,,,,,,,,,,,,X3_OBRIGATR,,,,,,,,,,,,,,,,,,,,,,,})
	aHelpPor :=	{"Informe o percentual inicial para","verificação do resultado do campo","determinante e enquadramento na ","regra de Comissão."}
	aHelpSpa :=	{"Informe o percentual inicial para","verificação do resultado do campo","determinante e enquadramento na ","regra de Comissão."}
	aHelpEng :=	{"Informe o percentual inicial para","verificação do resultado do campo","determinante e enquadramento na ","regra de Comissão."}
	PutHelp("PVZ8_FXAINI",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf
If DbSeek("VZ8_FXAFIN") // Alterar Ordem
	Aadd(aSX3,{'VZ8',"05",'VZ8_FXAFIN',,,,,,,,,,,,,,,,X3_OBRIGATR,,,,,,,,,,,,,,,,,,,,,,,})
	aHelpPor :=	{"Informe o percentual final para","verificação do resultado do campo","determinante e enquadramento na ","regra de Comissão."}
	aHelpSpa :=	{"Informe o percentual final para","verificação do resultado do campo","determinante e enquadramento na ","regra de Comissão."}
	aHelpEng :=	{"Informe o percentual final para","verificação do resultado do campo","determinante e enquadramento na ","regra de Comissão."}
	PutHelp("PVZ8_FXAFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

If DbSeek("VZ8_CPODET") // Alterar Ordem
	Aadd(aSX3,{'VZ8',"06",'VZ8_CPODET','C',30,,,,,,,,'@!',,,,'VOQ',,X3_OBRIGATR,,,,,,,,,,,,,,,,,,,,,,,})
	aHelpPor :=	{"Informe o Campo Determinante,","utilizado para Análise da Faixa","de Comissionamento."}
	aHelpSpa :=	{"Informe o Campo Determinante,","utilizado para Análise da Faixa","de Comissionamento."}
	aHelpEng :=	{"Informe o Campo Determinante,","utilizado para Análise da Faixa","de Comissionamento."}
	PutHelp("PVZ8_CPODET",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

Aadd(aSX3,{'VZ8',"07",'VZ8_CODVEN','C',6,0,'Cód.Vendedor','Cód.Vendedor','Cód.Vendedor','Código do Vendedor','Código do Vendedor','Código do Vendedor','@!','vazio() .or. FG_Seek("SA3","M->VZ8_CODVEN",1,.f.)',X3_USADO_EMUSO,,'SA3',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o código do Vendedor."}
aHelpSpa :=	{"Informe o código do Vendedor."}
aHelpEng :=	{"Informe o código do Vendedor."}
PutHelp("PVZ8_CODVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)

If DbSeek("VZ8_PERCOM") // Alterar Ordem
	Aadd(aSX3,{'VZ8',"08",'VZ8_PERCOM',,,,,,,,,,,,,,,,X3_OBRIGATR,,,,,,,,,,,,,,,,,,,,,,,})
	aHelpPor :=	{"Informe o percentual para geração","da Comissão do vendedor."}
	aHelpSpa :=	{"Informe o percentual para geração","da Comissão do vendedor."}
	aHelpEng := {"Informe o percentual para geração","da Comissão do vendedor."}
	PutHelp("PVZ8_PERCOM",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

If DbSeek("VZ8_CPOBAS") // Alterar Ordem
	Aadd(aSX3,{'VZ8',"09",'VZ8_CPOBAS','C',30,,,,,,,,'@!',,,,'VOQ',,X3_OBRIGATR,,,,,,,,,,,,,,,,,,,,,,,})
	aHelpPor :=	{"Informe o Campo Base, utilizado","para Aplicação do Percentual de","Comissão."}
	aHelpSpa :=	{"Informe o Campo Base, utilizado","para Aplicação do Percentual de","Comissão."}
	aHelpEng :=	{"Informe o Campo Base, utilizado","para Aplicação do Percentual de","Comissão."}
	PutHelp("PVZ8_CPOBAS",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

Aadd(aSX3,{'VZ8',"10",'VZ8_CODSUP','C',6,0,'Cód.Vend.Sup','Cód.Vend.Sup','Cód.Vend.Sup','Cód Vendedor Superior','Cód Vendedor Superior','Cód Vendedor Superior','@!','vazio() .or. FG_Seek("SA3","M->VZ8_CODSUP",1,.f.)',X3_USADO_EMUSO,,'SA3',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o código de Vendedor do","Superior."}
aHelpSpa :=	{"Informe o código de Vendedor do","Superior."}
aHelpEng :=	{"Informe o código de Vendedor do","Superior."}
PutHelp("PVZ8_CODSUP",aHelpPor,aHelpEng,aHelpSpa,.T.)

If DbSeek("VZ8_PERSUP") // Alterar Ordem
	Aadd(aSX3,{'VZ8',"11",'VZ8_PERSUP',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,})
	aHelpPor :=	{"Informe o percentual para geração","da Comissão do superior."}
	aHelpSpa :=	{"Informe o percentual para geração","da Comissão do superior."}
	aHelpEng := {"Informe o percentual para geração","da Comissão do superior."}
	PutHelp("PVZ8_PERSUP",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

If DbSeek("VZ8_BASSUP") // Alterar Ordem
	Aadd(aSX3,{'VZ8',"12",'VZ8_BASSUP','C',30,,,,,,,,'@!',,,,'VOQ',,,,,,,,,,,,,,,,,,,,,,,,,})
	aHelpPor :=	{"Informe a Base Superior, utilizado","para Aplicação do Percentual de","Comissão do Superior."}
	aHelpSpa :=	{"Informe a Base Superior, utilizado","para Aplicação do Percentual de","Comissão do Superior."}
	aHelpEng :=	{"Informe a Base Superior, utilizado","para Aplicação do Percentual de","Comissão do Superior."}
	PutHelp("PVZ8_BASSUP",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

Aadd(aSX3,{'VZ8',"34",'VZ8_MODVEI','C',30,0,'Modelo Veíc','Modelo Veíc','Modelo Veíc','Modelo do Veículo','Modelo do Veículo','Modelo do Veículo','@!','VA310MODV()',X3_USADO_EMUSO,,'VV2',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o Modelo do Veículo."}
aHelpSpa :=	{"Informe o Modelo do Veículo."}
aHelpEng :=	{"Informe o Modelo do Veículo."}
PutHelp("PVZ8_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VZ8',"35",'VZ8_CODMAR','C',3,0,'Marca Veícul','Marca Veícul','Marca Veícul','Marca do Veículo','Marca do Veículo','Marca do Veículo','@!','vazio() .or. FG_Seek("VE1","M->VZ8_CODMAR",1,.f.)',X3_USADO_EMUSO,,'VE1',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,  'Empty(M->VZ8_MODVEI) .and. Empty(M->VZ8_GRUMOD)' ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe a Marca do Veículo."}
aHelpSpa :=	{"Informe a Marca do Veículo."}
aHelpEng :=	{"Informe a Marca do Veículo."}
PutHelp("PVZ8_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VZ8',"36",'VZ8_GRUMOD','C',6,0,'Grupo Veícul','Grupo Veícul','Grupo Veícul','Grupo do Modelo Veículo','Grupo do Modelo Veículo','Grupo do Modelo Veículo','@!','vazio() .or. FG_Seek("VVR","M->VZ8_CODMAR+M->VZ8_GRUMOD",2,.f.)',X3_USADO_EMUSO,,'VVR',1            ,X3_RESER, ,  ,'S'  ,'S'  ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            , 'Empty(M->VZ8_MODVEI)' ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o Grupo do Modelo do Veículo."}
aHelpSpa :=	{"Informe o Grupo do Modelo do Veículo."}
aHelpEng :=	{"Informe o Grupo do Modelo do Veículo."}
PutHelp("PVZ8_GRUMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)

If DbSeek("VZ8_DATINI") // Alterar Ordem
	Aadd(aSX3,{'VZ8',"80",'VZ8_DATINI',,,,,,,,,,'',,,,,,X3_OBRIGATR,,,,,,,,,,,,,,,,,,,,,,,})
	aHelpPor :=	{"Informe a data inicial do período","de vigência da regra de Comissão."}
	aHelpSpa :=	{"Informe a data inicial do período","de vigência da regra de Comissão."}
	aHelpEng :=	{"Informe a data inicial do período","de vigência da regra de Comissão."}
	PutHelp("PVZ8_DATINI",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf
If DbSeek("VZ8_DATFIN") // Alterar Ordem
	Aadd(aSX3,{'VZ8',"90",'VZ8_DATFIN',,,,,,,,,,'',,,,,,X3_OBRIGATR,,,,,,,,,,,,,,,,,,,,,,,})
	aHelpPor :=	{"Informe a data final do período","de vigência da regra de Comissão."}
	aHelpSpa :=	{"Informe a data final do período","de vigência da regra de Comissão."}
	aHelpEng :=	{"Informe a data final do período","de vigência da regra de Comissão."}
	PutHelp("PVZ8_DATFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

//////////////////////////////////////////////////    V D 1    //////////////////////////////////////////////////

Aadd(aSX3,{'VD1','01','VD1_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a Filial."}
aHelpSpa :=	{"Informe a Filial."}
aHelpEng :=	{"Informe a Filial."}
PutHelp("PVD1_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"02",'VD1_CODPRE','C',6,0,'Cd.Premiação','Cd.Premiação','Cd.Premiação','Cód Referência Premiação','Cód Referência Premiação','Cód Referência Premiação','@!', ,X3_USADO_EMUSO,'If(Inclui,GetSXENum("VD1","VD1_CODPRE"),VD1->VD1_CODPRE)',,1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'V'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o código de Premiação."}
aHelpSpa :=	{"Informe o código de Premiação."}
aHelpEng :=	{"Informe o código de Premiação."}
PutHelp("PVD1_CODPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"03",'VD1_MODVDA','C',1,0,'Modalidade','Modalidade','Modalidade','Modalidade da Venda','Modalidade da Venda','Modalidade da Venda','@!','FG_Seek("SX5","'+"'V4'"+'+M->VD1_MODVDA",1,.f.,"VD1_DESMOD","X5_DESCRI")',X3_USADO_EMUSO,,'V4',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe a Modalidade de Venda para","a regra de premiação, exemplo:","- Veiculos Novos","- Veiculos Usados","- Faturamento Direto"}
aHelpSpa :=	{"Informe a Modalidade de Venda para","a regra de premiação, exemplo:","- Veiculos Novos","- Veiculos Usados","- Faturamento Direto"}
aHelpEng :=	{"Informe a Modalidade de Venda para","a regra de premiação, exemplo:","- Veiculos Novos","- Veiculos Usados","- Faturamento Direto"}
PutHelp("PVD1_MODVDA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"04",'VD1_DESMOD','C',15,0,'Descr.Modal','Descr.Modal','Descr.Modal','Descrição da Modalidade','Descrição da Modalidade','Descrição da Modalidade','@!',,X3_USADO_EMUSO,'if(!Inclui,Posicione("SX5",1,xFilial("SX5")+"V4"+VD1->VD1_MODVDA,"X5_DESCRI"),"")',,1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'V'        ,'V'          ,           ,            ,         ,            ,            ,            ,         ,'Posicione("SX5",1,xFilial("SX5")+"V4"+VD1->VD1_MODVDA,"X5_DESCRI")'     ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe a Descrição da Modalidade","da Venda."}
aHelpSpa :=	{"Informe a Descrição da Modalidade","da Venda."}
aHelpEng :=	{"Informe a Descrição da Modalidade","da Venda."}
PutHelp("PVD1_DESMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"05",'VD1_CODVEN','C',6,0,'Cód.Vendedor','Cód.Vendedor','Cód.Vendedor','Código do Vendedor','Código do Vendedor','Código do Vendedor','@!','vazio() .or. FG_Seek("SA3","M->VD1_CODVEN",1,.f.)',X3_USADO_EMUSO,,'SA3',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o código do Vendedor."}
aHelpSpa :=	{"Informe o código do Vendedor."}
aHelpEng :=	{"Informe o código do Vendedor."}
PutHelp("PVD1_CODVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1','06','VD1_CATVEN','C',1,0,'Categ. Venda','Categ. Venta','Sale Categ.','Categoria da Venda','Categoria de Venta','Sale Category','@!','vazio() .or. Pertence("345670")',X3_USADO_EMUSO,,,1,X3_RESER,'','','','N','','','','','3=CDC/Financiamento;4=Finame;5=Consórcio Não Quitado;6=Consórcio Quitado;7=Leasing;0=Outros','3=CDC/Financiamento;4=Finame;5=Consorcio Nao Quitado;6=Consorcio Quitado;7=Leasing;0=Outros','3=CDC/Financiamento;4=Finame;5=Consorcio Nao Quitado;6=Consorcio Quitado;7=Leasing;0=Outros','','','','','','S','','','N','N','N',''})
aHelpPor :=	{"Informe a Categoria da Venda."}
aHelpSpa :=	{"Informe a Categoria da Venda."}
aHelpEng :=	{"Informe a Categoria da Venda."}
PutHelp("PVD1_CATVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"07",'VD1_CODBCO','C',3,0,'Cód. Banco','Cód. Banco','Cód. Banco','Código do Banco','Código do Banco','Código do Banco','@!','vazio() .or. FG_Seek("SA6","M->VD1_CODBCO",1,.f.)',X3_USADO_EMUSO,,'A62',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o código do Banco."}
aHelpSpa :=	{"Informe o código do Banco."}
aHelpEng :=	{"Informe o código do Banco."}
PutHelp("PVD1_CODBCO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"08",'VD1_TABFEI','C',6,0,'Tabela F&I','Tabela F&I','Tabela F&I','Tabela F&I','Tabela F&I','Tabela F&I','@!','vazio() .or. FG_Seek("VAR","M->VD1_CODBCO+M->VD1_TABFEI",1,.f.)',X3_USADO_EMUSO,,'',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o código da tabela","de F&I utilizada."}
aHelpSpa :=	{"Informe o código da tabela","de F&I utilizada."}
aHelpEng :=	{"Informe o código da tabela","de F&I utilizada."}
PutHelp("PVD1_TABFEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"09",'VD1_ADMCON','C',2,0,'Adm.Consórc','Adm.Consórc','Adm.Consórc','Adm. de Consórcio','Adm. de Consórcio','Adm. de Consórcio','@!','vazio() .or. FG_Seek("VV4","M->VD1_ADMCON",1,.f.)',X3_USADO_EMUSO,,'VV4',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o código da Administradora","de Consórcio."}
aHelpSpa :=	{"Informe o código da Administradora","de Consórcio."}
aHelpEng :=	{"Informe o código da Administradora","de Consórcio."}
PutHelp("PVD1_ADMCON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"10",'VD1_MODVEI','C',30,0,'Modelo Veíc','Modelo Veíc','Modelo Veíc','Modelo do Veículo','Modelo do Veículo','Modelo do Veículo','@!','VA730MODV()',X3_USADO_EMUSO,,'VV2',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o Modelo do Veículo."}
aHelpSpa :=	{"Informe o Modelo do Veículo."}
aHelpEng :=	{"Informe o Modelo do Veículo."}
PutHelp("PVD1_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"11",'VD1_CODMAR','C',3,0,'Marca Veícul','Marca Veícul','Marca Veícul','Marca do Veículo','Marca do Veículo','Marca do Veículo','@!','vazio() .or. FG_Seek("VE1","M->VD1_CODMAR",1,.f.)',X3_USADO_EMUSO,,'VE1',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,   'Empty(M->VD1_MODVEI) .and. Empty(M->VD1_GRUMOD)'  ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe a Marca do Veículo."}
aHelpSpa :=	{"Informe a Marca do Veículo."}
aHelpEng :=	{"Informe a Marca do Veículo."}
PutHelp("PVD1_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"12",'VD1_GRUMOD','C',6,0,'Grupo Veícul','Grupo Veícul','Grupo Veícul','Grupo do Modelo Veículo','Grupo do Modelo Veículo','Grupo do Modelo Veículo','@!','vazio() .or. FG_Seek("VVR","M->VD1_CODMAR+M->VD1_GRUMOD",2,.f.)',X3_USADO_EMUSO,,'VVR',1   ,X3_RESER,    ,    ,'S'  ,'S'     ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,  'Empty(M->VD1_MODVEI)'  ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o Grupo do Modelo do Veículo."}
aHelpSpa :=	{"Informe o Grupo do Modelo do Veículo."}
aHelpEng :=	{"Informe o Grupo do Modelo do Veículo."}
PutHelp("PVD1_GRUMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"13",'VD1_QTUNVD','N',6,0,'Unid.Vendid.','Unid.Vendid.','Unid.Vendid.','Qtde de Unidades Vendidas','Qtde de Unidades Vendidas','Qtde de Unidades Vendidas','@E 999999','Positivo()',X3_USADO_EMUSO,,,1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe a quantidade de Unidades","Vendidas para o critério utilizado."}
aHelpSpa :=	{"Informe a quantidade de Unidades","Vendidas para o critério utilizado."}
aHelpEng :=	{"Informe a quantidade de Unidades","Vendidas para o critério utilizado."}
PutHelp("PVD1_QTUNVD",aHelpPor,aHelpEng,aHelpSpa,.T.)
                     
Aadd(aSX3,{'VD1',"14",'VD1_PERQVD','N',6,2,'% Unid.Vend.','% Unid.Vend.','% Unid.Vend.','% de Unidades Vendidas','% de Unidades Vendidas','% de Unidades Vendidas','@E 999.99','Positivo()',X3_USADO_EMUSO,,,1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o % de Premiação a ser paga","quando a Quantidade de Unidades","Vendidas é atingida."}
aHelpSpa :=	{"Informe o % de Premiação a ser paga","quando a Quantidade de Unidades","Vendidas é atingida."}
aHelpEng :=	{"Informe o % de Premiação a ser paga","quando a Quantidade de Unidades","Vendidas é atingida."}
PutHelp("PVD1_PERQVD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"15",'VD1_VRPQVD','N',12,2,'Vlr.Prem.Qtd','Vlr.Prem.Qtd','Vlr.Prem.Qtd','Vlr. Premiação Qtde ating','Vlr. Premiação Qtde ating','Vlr. Premiação Qtde ating','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o Valor Fixo de Premiação a","ser paga quando a Quantidade de","Unidades Vendidas é atingida."}
aHelpSpa :=	{"Informe o Valor Fixo de Premiação a","ser paga quando a Quantidade de","Unidades Vendidas é atingida."}
aHelpEng :=	{"Informe o Valor Fixo de Premiação a","ser paga quando a Quantidade de","Unidades Vendidas é atingida."}
PutHelp("PVD1_VRPQVD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"16",'VD1_VRTTVD','N',12,2,'Total Vendid','Total Vendid','Total Vendid','Vlr. Total Vendido','Vlr. Total Vendido','Vlr. Total Vendido','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o Valor Total Vendido","para o critério utilizado."}
aHelpSpa :=	{"Informe o Valor Total Vendido","para o critério utilizado."}
aHelpEng :=	{"Informe o Valor Total Vendido","para o critério utilizado."}
PutHelp("PVD1_VRTTVD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"17",'VD1_PERTVD','N',6,2,'% Total Vend','% Total Vend','% Total Vend','% do Vlr. Total Vendido','% do Vlr. Total Vendido','% do Vlr. Total Vendido','@E 999.99','Positivo()',X3_USADO_EMUSO,,,1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o % de Premiação a ser paga","quando o Valor Total Vendido","é atingido."}
aHelpSpa :=	{"Informe o % de Premiação a ser paga","quando o Valor Total Vendido","é atingido."}
aHelpEng :=	{"Informe o % de Premiação a ser paga","quando o Valor Total Vendido","é atingido."}
PutHelp("PVD1_PERTVD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1',"18",'VD1_VRPTVD','N',12,2,'Vlr.Prem.Tot','Vlr.Prem.Tot','Vlr.Prem.Tot','Vlr.Premiação Total ating','Vlr.Premiação Total ating','Vlr.Premiação Total ating','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o Valor Fixo de Premiação a","ser paga quando o Valor Total","Vendido é atingido."}
aHelpSpa :=	{"Informe o Valor Fixo de Premiação a","ser paga quando o Valor Total","Vendido é atingido."}
aHelpEng :=	{"Informe o Valor Fixo de Premiação a","ser paga quando o Valor Total","Vendido é atingido."}
PutHelp("PVD1_VRPTVD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1','19','VD1_PAGPRE','C',1,0,'Premiação','Premiação','Premiação','Premiação','Premiação','Premiação','@!','Pertence("12")',X3_USADO_EMUSO,,,1,X3_RESER,'','','','N','','','','','1=Maior Critério;2=Ambos','1=Maior Critério;2=Ambos','1=Maior Critério;2=Ambos','','','','','','S','','','N','N','N',''})
aHelpPor :=	{"Informe se a Premiação é válida para o","MAIOR critério Atingido ou para Ambos,","se houverem."}
aHelpSpa :=	{"Informe se a Premiação é válida para o","MAIOR critério Atingido ou para Ambos,","se houverem."}
aHelpEng :=	{"Informe se a Premiação é válida para o","MAIOR critério Atingido ou para Ambos,","se houverem."}
PutHelp("PVD1_PAGPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD1','20','VD1_ATIVO','C',1,0,'Ativo','Ativo','Ativo','Ativo','Ativo','Ativo','@!','Pertence("01")',X3_USADO_EMUSO,'"1"',,1,X3_RESER,'','','','N','','','','','0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim','','','','','','S','','','N','N','N',''})
aHelpPor :=	{"Informe se a Premiação esta Ativa."}
aHelpSpa :=	{"Informe se a Premiação esta Ativa."}
aHelpEng :=	{"Informe se a Premiação esta Ativa."}
PutHelp("PVD1_ATIVO",aHelpPor,aHelpEng,aHelpSpa,.T.)

//////////////////////////////////////////////////    V D 2    //////////////////////////////////////////////////

Aadd(aSX3,{'VD2','01','VD2_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a Filial."}
aHelpSpa :=	{"Informe a Filial."}
aHelpEng :=	{"Informe a Filial."}
PutHelp("PVD2_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2',"02",'VD2_CODIGO','C',6,0,'Código','Código','Código','Código','Código','Código','@!','',X3_USADO_EMUSO,,'',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'V'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o código."}
aHelpSpa :=	{"Informe o código."}
aHelpEng :=	{"Informe o código."}
PutHelp("PVD2_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2',"03",'VD2_CODVEN','C',6,0,'Cód.Vendedor','Cód.Vendedor','Cód.Vendedor','Código do Vendedor','Código do Vendedor','Código do Vendedor','@!','vazio() .or. FG_Seek("SA3","M->VD2_CODVEN",1,.f.)',X3_USADO_EMUSO,,'SA3',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o código do Vendedor."}
aHelpSpa :=	{"Informe o código do Vendedor."}
aHelpEng :=	{"Informe o código do Vendedor."}
PutHelp("PVD2_CODVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2','04','VD2_DATLEV','D',8,0,'Dt.Levantam','Dt.Levantam','Dt.Levantam','Levant Comissão/Premiação','Levant Comissão/Premiação','Levant Comissão/Premiação','','',X3_USADO_EMUSO,,,1,X3_RESER,'','','','S','','','','','','','','','','','','','S','','','N','N','N',''})
aHelpPor :=	{"Informe a Data de Levantamento","da Comissão/Premiação."}
aHelpSpa :=	{"Informe a Data de Levantamento","da Comissão/Premiação."}
aHelpEng :=	{"Informe a Data de Levantamento","da Comissão/Premiação."}
PutHelp("PVD2_DATLEV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2',"05",'VD2_MODVDA','C',1,0,'Modalidade','Modalidade','Modalidade','Modalidade da Venda','Modalidade da Venda','Modalidade da Venda','@!','FG_Seek("SX5","'+"'V4'"+'+M->VD2_MODVDA",1,.f.,"VD2_DESMOD","X5_DESCRI")',X3_USADO_EMUSO,,'V4',1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o Código da Modalidade","da Venda."}
aHelpSpa :=	{"Informe o Código da Modalidade","da Venda."}
aHelpEng :=	{"Informe o Código da Modalidade","da Venda."}
PutHelp("PVD2_MODVDA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2','06','VD2_COMPRE','C',1,0,'Comiss/Prem','Comiss/Prem','Comiss/Prem','Comissão/Premiação','Comissão/Premiação','Comissão/Premiação','@!','Pertence("12")',X3_USADO_EMUSO,,,1,X3_RESER,'','','','S','','','','','1=Comissão;2=Premiação','1=Comissão;2=Premiação','1=Comissão;2=Premiação','','','','','','S','','','N','N','N',''})
aHelpPor :=	{"Informe 1 se o registro se tratar de","Comissão e 2 se o registro tratar de","Premiação."}
aHelpSpa :=	{"Informe 1 se o registro se tratar de","Comissão e 2 se o registro tratar de","Premiação."}
aHelpEng :=	{"Informe 1 se o registro se tratar de","Comissão e 2 se o registro tratar de","Premiação."}
PutHelp("PVD2_COMPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2',"07",'VD2_CDCMPR','C',6,0,'Cód.Com/Prem','Cód.Com/Prem','Cód.Com/Prem','Cód. Comissão/Premiação','Cód. Comissão/Premiação','Cód. Comissão/Premiação','@!', ,X3_USADO_EMUSO,,,1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o código da Comissão/Premiação."}
aHelpSpa :=	{"Informe o código da Comissão/Premiação."}
aHelpEng :=	{"Informe o código da Comissão/Premiação."}
PutHelp("PVD2_CDCMPR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2',"08",'VD2_NUMNFI','C',9,0,'Nro.NF','Nro.NF','Nro.NF','Numero da NF de Venda','Numero da NF de Venda','Numero da NF de Venda','@!', ,X3_USADO_EMUSO,,,1            ,X3_RESER,,,,'S',,,,,,,,,,,'018',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o numero da NF de Venda."}
aHelpSpa :=	{"Informe o numero da NF de Venda."}
aHelpEng :=	{"Informe o numero da NF de Venda."}
PutHelp("PVD2_NUMNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2',"09",'VD2_SERNFI','C',3,0,'Serie NF','Serie NF','Serie NF','Serie da NF de Venda','Serie da NF de Venda','Serie da NF de Venda','@!', ,X3_USADO_EMUSO,,,1            ,X3_RESER,,,,'S',,,,,,,,,,,'',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a serie da NF de Venda."}
aHelpSpa :=	{"Informe a serie da NF de Venda."}
aHelpEng :=	{"Informe a serie da NF de Venda."}
PutHelp("PVD2_SERNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2',"10",'VD2_VALCAL','N',12,2,'Vlr.Calculad','Vlr.Calculad','Vlr.Calculad','Valor calculado','Valor calculado','Valor calculado','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o Valor calculado."}
aHelpSpa :=	{"Informe o Valor calculado."}
aHelpEng :=	{"Informe o Valor calculado."}
PutHelp("PVD2_VALCAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2','11','VD2_JAPAGO','C',1,0,'Pago','Pago','Pago','Comissão/Premiação Paga','Comissão/Premiação Paga','Comissão/Premiação Paga','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RESER,'','','','S','','','','','1=Sim;0=Não','1=Sim;0=Não','1=Sim;0=Não','','','','','','S','','','N','N','N',''})
aHelpPor :=	{"Informe 1 se a Comissão/Premiação","tiver sido paga e 0, caso contrário."}
aHelpSpa :=	{"Informe 1 se a Comissão/Premiação","tiver sido paga e 0, caso contrário."}
aHelpEng :=	{"Informe 1 se a Comissão/Premiação","tiver sido paga e 0, caso contrário."}
PutHelp("PVD2_JAPAGO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2',"12",'VD2_VALPAG','N',12,2,'Vlr.Pago','Vlr.Pago','Vlr.Pago','Valor a ser Pago','Valor a ser Pago','Valor a ser Pago','@E 999,999,999.99','Positivo()',X3_USADO_EMUSO,,,1            ,X3_RESER,             ,            ,'S'        ,'S'        ,'A'        ,'R'          ,           ,            ,         ,            ,            ,            ,         ,' '        ,           ,         ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
aHelpPor :=	{"Informe o Valor a ser Pago."}
aHelpSpa :=	{"Informe o Valor a ser Pago."}
aHelpEng :=	{"Informe o Valor a ser Pago."}
PutHelp("PVD2_VALPAG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2','13','VD2_DATPAG','D',8,0,'Dt.Pagamento','Dt.Pagamento','Dt.Pagamento','Data Pagamento','Data Pagamento','Data Pagamento','','',X3_USADO_EMUSO,,,1,X3_RESER,'','','','S','','','','','','','','','','','','','S','','','N','N','N',''})
aHelpPor :=	{"Informe a Data do Pagamento da","Comissão/Premiação."}
aHelpSpa :=	{"Informe a Data do Pagamento da","Comissão/Premiação."}
aHelpEng :=	{"Informe a Data do Pagamento da","Comissão/Premiação."}
PutHelp("PVD2_DATPAG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2','14','VD2_DATGER','D',8,0,'Dt.Geração','Dt.Geração','Dt.Geração','Data Geração','Data Geração','Data Geração','','',X3_USADO_EMUSO,,,1,X3_RESER,'','','','S','','','','','','','','','','','','','S','','','N','N','N',''})
aHelpPor :=	{"Informe a Data de Geração da","Comissão/Premiação."}
aHelpSpa :=	{"Informe a Data do Geração da","Comissão/Premiação."}
aHelpEng :=	{"Informe a Data do Geração da","Comissão/Premiação."}
PutHelp("PVD2_DATGER",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2','15','VD2_DATINI','D',8,0,'Dt.Inicial','Dt.Inicial','Dt.Inicial','Dt.Inicial Levantamento','Dt.Inicial Levantamento','Dt.Inicial Levantamento','','',X3_USADO_EMUSO,,,1,X3_RESER,'','','','S','','','','','','','','','','','','','S','','','N','N','N',''})
aHelpPor :=	{"Informe a Data Inicial do Levantamento","da Comissão/Premiação."}
aHelpSpa :=	{"Informe a Data Inicial do Levantamento","da Comissão/Premiação."}
aHelpEng :=	{"Informe a Data Inicial do Levantamento","da Comissão/Premiação."}
PutHelp("PVD2_DATINI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD2','16','VD2_DATFIN','D',8,0,'Dt.Final','Dt.Final','Dt.Final','Dt.Final Levantamento','Dt.Final Levantamento','Dt.Final Levantamento','','',X3_USADO_EMUSO,,,1,X3_RESER,'','','','S','','','','','','','','','','','','','S','','','N','N','N',''})
aHelpPor :=	{"Informe a Data Final do Levantamento","da Comissão/Premiação."}
aHelpSpa :=	{"Informe a Data Final do Levantamento","da Comissão/Premiação."}
aHelpEng :=	{"Informe a Data Final do Levantamento","da Comissão/Premiação."}
PutHelp("PVD2_DATFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)

If Len(aSX3) == 0
	Return ""
Endif
cCpoErr := ""	
ProcRegua(Len(aSX3))
DbSelectArea("SX3")
DbSetOrder(2)
For ni:= 1 To Len(aSX3)
	If !Empty(aSX3[ni,1])
		DbSeek(aSX3[ni,3])
		If !Found()
			If Empty(aSX3[ni,1]) .or. Empty(aSX3[ni,2]) .or. Empty(aSX3[ni,3]) .or. Empty(aSX3[ni,4]) .or. Empty(aSX3[ni,5]) .or. Empty(aSX3[ni,7])
			   cCpoErr += aSx3[ni,3]+" / "
			Endif
		Endif
	Endif
Next
If !Empty(cCpoErr)
	MsgStop("Atencao! Ocorreu um erro na criação dos seguintes campos no SX3!"+Chr(13)+chr(10)+cCpoErr)
	return ""
Endif

DbSelectArea("SX3")
DbSetOrder(2)
For ni:= 1 To Len(aSX3)
	If !Empty(aSX3[ni,1])
		DbSeek(aSX3[ni,3])
		lSX3	:= .T.
		If !(aSX3[ni,1]$cAlias)
			cAlias += aSX3[ni,1]+"/"
			aAdd(aArqUpd,aSX3[ni,1])
		EndIf
		RecLock("SX3",!Found())
		For j:=1 To Len(aSX3[ni])
			If ( FieldPos(aEstrut[j])>0 ;
				.And. aSX3[ni,j] # NIL )
				
				FieldPut(FieldPos(aEstrut[j]),aSX3[ni,j])
				
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionario de Dados...") //
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica entre os campos que nao sao novos, quais tiveram alteracao de tamanho         ³
//³O parametro passado em aAlterTb é o nome da tabela que contem o campo que foi alterado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
FS_ALTORDX3(cAlias)

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSIX ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIAtuSIX()
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local aOld      := {}
Local nOld      := 0
Local nI         := 0
Local nJ         := 0
Local cAlias    := ''
Local lDelInd   := .F.
Local cDelInd   := ''

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

Aadd(aSIX,{'VZ8','2','VZ8_FILIAL+VZ8_CODCOM','Cod.Comissão','Cod.Comissão','Cod.Comissão','S','','','S'})

Aadd(aSIX,{'VD1','1','VD1_FILIAL+VD1_CODPRE','Cod.Premiação','Cod.Premiação','Cod.Premiação','S','','','S'})
Aadd(aSIX,{'VD1','2','VD1_FILIAL+VD1_MODVDA+VD1_CODVEN','Modalidade Venda + Vendedor','Modalidade Venda + Vendedor','Modalidade Venda + Vendedor','S','','','S'})

Aadd(aSIX,{'VD2','1','VD2_FILIAL+VD2_MODVDA+DTOS(VD2_DATLEV)+VD2_COMPRE','Modalidade Vda + Dt.Levantamento + Comissão/Premiação','Modalidade Vda + Dt.Levantamento + Comissão/Premiação','Modalidade Vda + Dt.Levantamento + Comissão/Premiação','S','','','S'})
Aadd(aSIX,{'VD2','2','VD2_FILIAL+VD2_MODVDA+DTOS(VD2_DATPAG)+VD2_COMPRE','Modalidade Vda + Dt.Pagto + Comissão/Premiação','Modalidade Vda + Dt.Pagto + Comissão/Premiação','Modalidade Vda + Dt.Pagto + Comissão/Premiação','S','','','S'})
Aadd(aSIX,{'VD2','3','VD2_FILIAL+VD2_CODVEN+DTOS(VD2_DATLEV)+VD2_COMPRE','Vendedor + Dt.Levantamento + Comissão/Premiação','Vendedor + Dt.Levantamento + Comissão/Premiação','Vendedor + Dt.Levantamento + Comissão/Premiação','S','','','S'})
Aadd(aSIX,{'VD2','4','VD2_FILIAL+VD2_CODVEN+DTOS(VD2_DATPAG)+VD2_COMPRE','Vendedor + Dt.Pagto + Comissão/Premiação','Vendedor + Dt.Pagto + Comissão/Premiação','Vendedor + Dt.Pagto + Comissão/Premiação','S','','','S'})
Aadd(aSIX,{'VD2','5','VD2_FILIAL+VD2_NUMNFI+VD2_SERNFI+DTOS(VD2_DATPAG)','NF + Serie NF + Dt.Pagto','NF + Serie NF + Dt.Pagto','NF + Serie NF + Dt.Pagto','S','','','S'})

If Len(aSIX) == 0
	Return ""
Endif
 
ProcRegua(Len(aSIX))  

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	
For nI := 1 To Len(aSIX)
	If !Empty(aSIX[nI,1])
		If MsSeek(aSIX[nI,1]+aSIX[nI,2])
			If SIX->PROPRI<>"S"
				aOld := {}
				While !Eof() .And. SIX->INDICE==aSIX[nI,1]				
					aadd(aOld,SIX->(RecNo()))						
					dbSelectArea("SIX")
					dbSkip()
				EndDo
				For nOld := 1 To Len(aOld)
					SIX->(MsGoto(aOld[nOld]))
					RecLock("SIX")
					SIX->ORDEM := Soma1(SIX->ORDEM,Len(SIX->ORDEM))
					MsUnLock()
				Next nOld
		    EndIf
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		Else
			lDelInd := .F.
	    EndIf
		If !MsSeek(aSIX[nI,1]+aSIX[nI,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		EndIf		
		If "["+UPPER(AllTrim(CHAVE))+"]" != "["+UPPER(Alltrim(aSIX[nI,3]))+"]"
			aAdd(aArqUpd,aSIX[nI,1])
			lSix := .T.
			If !(aSIX[nI,1]$cAlias)
				cAlias += aSIX[nI,1]+"/"
			EndIf
			For nJ:=1 To Len(aSIX[nI])
				If FieldPos(aEstrut[nJ])>0
					FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
				EndIf
			Next nJ
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[nI][1] + " - " + aSix[nI][3] + Chr(13) + Chr(10))
			If lDelInd
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + aSix[nI,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					cDelInd += aSix[nI,1]+"/"
				#ENDIF
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Indices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

If !Empty(cDelInd)
	cTexto += "Apague os indices das tabelas: "+cDelInd+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.
  
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

Aadd(aSXB,{'VOQ   ','1','01','DB','Campos do Resultado','','','VOQ'})
Aadd(aSXB,{'VOQ   ','2','01','01','Codigos'            ,'','',''})
Aadd(aSXB,{'VOQ   ','4','01','01','Descricao do Mapa'  ,'','','POSICIONE("VS5",1,XFILIAL("VS5")+VOQ->VOQ_CODMAP,"VS5_DESMAP","")'})
Aadd(aSXB,{'VOQ   ','4','01','02','Campo da Avaliacao' ,'','','VOQ_DESAVA'})
Aadd(aSXB,{'VOQ   ','5','01','  ',''                   ,'','','VOQ->VOQ_DESAVA'})
Aadd(aSXB,{'VOQ   ','6','01','  ',''                   ,'','','IIf(Type("cMapSXB")!="U".and.!Empty(cMapSXB),VOQ->VOQ_CODMAP==cMapSXB,.t.)'})

if Len(aSXB) != 0

	ProcRegua(Len(aSXB))
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	For i:= 1 To Len(aSXB)
		If !Empty(aSXB[i][1])
			If !dbSeek(Left(aSXB[i,1]+SPACE(10),len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
				lSXB := .T.
				RecLock("SXB",.T.)
	
				If !(aSXB[i,1]$cAlias)
					cAlias += aSXB[i,1]+"/"
				Endif
	
				For j:=1 To Len(aSXB[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
					EndIf
				Next j
	
				dbCommit()
				MsUnLock()
				IncProc("Atualizando Consultas Padroes...")
			EndIf
		EndIf
	Next i
	
Endif	
	
If lSXB
	cTexto := 'Foram incluídas as seguintes consultas padrão : '+cAlias+CHR(13)+CHR(10)
EndIf
Return(cTexto) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MyOpenSM0Ex()
                  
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


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_ALTORDX3³ Autor ³ Andre Luis Almeida   ³ Data ³25/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Altera a Ordem de todos os campos no SX3 referente a tabela³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/
Static Function FS_ALTORDX3(_cTab)
Local cAliasTab := ""
Local nT := (len(_cTab)/4)
Local ny := 0
Local nx := 0
Local cABC := "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
Local aOrd := {}
Local aCpo := {}
For nx := 1 to 99 // 01 a 99
	aadd(aOrd,strzero(nx,2))
Next
For nx := 1 to len(cABC) // A0 a Z9
	For ny := 0 to 9
		aadd(aOrd,substr(cABC,nx,1)+strzero(ny,1))
	Next
Next
For nx := 1 to nT
	cAliasTab := substr(_cTab,(nx*4)-3,3)
	aCpo := {}
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek( cAliasTab	)	
	While !Eof() .and. SX3->X3_ARQUIVO == cAliasTab
		aadd(aCpo,SX3->X3_CAMPO)
		dbSkip()
	EndDo
	nOrd := 0
	For ny := 1 to len(aCpo)
		DbSelectArea("SX3")
		DbSetOrder(2)
		If DbSeek( aCpo[ny] )	
			nOrd++
			RecLock("SX3",.f.)
				SX3->X3_ORDEM := aOrd[nOrd]		
			MsUnLock()
		EndIf	
	Next
Next
DbSelectArea("SX3")
DbSetOrder(1)
Return 