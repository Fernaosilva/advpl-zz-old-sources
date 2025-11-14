#INCLUDE "UPDPLS25.ch"

#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV '€€'
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'þÀ'
#include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS23()³ Autor ³ Totvs S/A                 ³ Data ³ 02.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas do PLS              				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLS25()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0 
Local aRecnoSM0   := {}                    
Local lOpen     	:= .F.   
Local aSays       := {}, aButtons := {}
Private nModulo   := 33 //SIGAPLS
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd 
Private cCadastro := STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS25"
Private cBops     := "00000025752/2010"
Private cRef      := STR0002 //"Verificação de procedimentos Pré-requisitos"
Set Dele On      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0003)   //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0004) //"e demais ajustes referentes ao bops abaixo:"
aadd(aSays,STR0005 + cBops) //"   FNC: "
aadd(aSays,STR0006 + cRef) //"   Referência: "
aadd(aSays," ")
aadd(aSays,STR0007) //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 230 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso(STR0008, STR0009, {STR0010,STR0011}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
        Processa({|| UpdEmp(aRecnoSM0,lOpen)},STR0012,STR0013,.F.) //"Processando"###"Aguarde, processando preparação dos arquivos"
        Final(STR0014) //"Processamento concluído com sucesso !"
    Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcATU(lEnd,aRecnoSM0,lOpen)
Local cTexto    := ''
Local cFile     := ""
Local cMask     := STR0015 //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local lSel      := .T.
Local cCodigo		:= ""

ProcRegua(1)
IncProc(STR0016) //"Verificando integridade dos dicionários...."
ProcessMessage()

If lOpen
	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		DbSelectArea("SM0")
		DbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))
		
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		Endif
		lSel:=.T.
		
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
		nModulo := 51 // modulo SIGAHSP
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0017 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) // //"Empresa: Verificando integridade dos dicionários...."
		
		ProcRegua(8)
		Begin Transaction
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza SX3                                                               |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0018) //"Atualizando dicionário de arquivos..."
			ProcessMessage()
			PLSAtuSX2()

			IncProc(STR0019) //"Atualizando dicionário de campos..."
			ProcessMessage()
			cTexto += PlsAtuSX3()
                            
			IncProc(STR0020) //"Atualizando dicionário de indices..."
			ProcessMessage()
			PlsAtuSIX()
                            
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0021+aArqUpd[nx]+"]") // //"Atualizando estruturas. Aguarde... ["
			
			ProcessMessage()
			
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0022, STR0023 + aArqUpd[nx] + STR0024,{STR0025},2) //"Atenção!"###"Ocorreu um erro desconhecido durante a atualização da tabela: "###". Verifique a integridade do dicionário e da tabela."###"Continuar"
				cTexto += STR0026+aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "
			EndIf
			dbSelectArea(aArqUpd[nx])
			
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto := STR0027+CHR(13)+CHR(10)+cTexto //"Log da atualização "
		
		If !lSel
			cTexto+= STR0028 //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		DEFINE MSDIALOG oDlg TITLE STR0029 From 3,0 to 340,417 PIXEL //"Atualização concluída."
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue() }
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
	
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ Daher      ³ Data ³ 02/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX3                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PlsAtuSX3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSX3           := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := STR0030 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)           // // // // // //"SX3 - Dicionário de Campos"
Local cAlias         := ""

aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B0N_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0062,;			// X3_TITULO // //'Filial'
			STR0062,;			// X3_TITSPA //'Filial' //'Filial'
			STR0062,;			// X3_TITENG //'Filial' //'Filial'
			STR0062,;			// X3_DESCRIC //'Filial' //'Filial'
			STR0062,;			// X3_DESCSPA //'Filial' //'Filial'
			STR0062,;			// X3_DESCENG //'Filial' //'Filial'
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0031}) //"Filial"


aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B0N_CHVPAD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0063,;			// X3_TITULO // //'Tp.Tab.'
			STR0063,;			// X3_TITSPA //'Tp.Tab.' //'Tp.Tab.'
			STR0063,;			// X3_TITENG //'Tp.Tab.' //'Tp.Tab.'
			STR0064,;			// X3_DESCRIC //'Tp.Tab.' //'Tipo de Tabela'
			STR0064,;			// X3_DESCSPA //'Tp.Tab.' //'Tipo de Tabela'
			STR0064,;			// X3_DESCENG //'Tp.Tab.' //'Tipo de Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cChvPad',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0032,; //"Codigo do Tipo de Tabela a ser "
			STR0033}) //"considerado."


aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B0N_CHVREG',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0065,;			// X3_TITULO // //'Dente/Reg.'
			STR0065,;			// X3_TITSPA //'Dente/Reg.' //'Dente/Reg.'
			STR0065,;			// X3_TITENG //'Dente/Reg.' //'Dente/Reg.'
			STR0066,;			// X3_DESCRIC //'Dente/Reg.' //'Dente/Região'
			STR0066,;			// X3_DESCSPA //'Dente/Reg.' //'Dente/Região'
			STR0066,;			// X3_DESCENG //'Dente/Reg.' //'Dente/Região'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cChvReg',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0034}) // //"Informe o código do dente/região"

aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B0N_CHVPSA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0067,;			// X3_TITULO // //'Cod.Tab.Pad.'
			STR0067,;			// X3_TITSPA //'Cod.Tab.Pad.' //'Cod.Tab.Pad.'
			STR0067,;			// X3_TITENG //'Cod.Tab.Pad.' //'Cod.Tab.Pad.'
			STR0068,;			// X3_DESCRIC //'Cod.Tab.Pad.' //'Código Procedimento'
			STR0068,;			// X3_DESCSPA //'Cod.Tab.Pad.' //'Código Procedimento'
			STR0068,;			// X3_DESCENG //'Cod.Tab.Pad.' //'Código Procedimento'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cChvPsa',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0035,; // //"Codigo do Procedimento de acordo "
			STR0036}) // //"com  a Tabela Padrao"


aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B0N_CODPAD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0063,;			// X3_TITULO // //'Tp.Tab.'
			STR0063,;			// X3_TITSPA //'Tp.Tab.' //'Tp.Tab.'
			STR0063,;			// X3_TITENG //'Tp.Tab.' //'Tp.Tab.'
			STR0064,;			// X3_DESCRIC //'Tp.Tab.' //'Tipo de Tabela'
			STR0064,;			// X3_DESCSPA //'Tp.Tab.' //'Tipo de Tabela'
			STR0064,;			// X3_DESCENG //'Tp.Tab.' //'Tipo de Tabela'
			'@!',;			// X3_PICTURE
			'PLSvld940()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B41PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'…À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0032,; // //"Codigo do Tipo de Tabela a ser "
			STR0033}) // //"considerado."


aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B0N_DESPAD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0069,;			// X3_TITULO // //'Desc.Tipo'
			STR0069,;			// X3_TITSPA //'Desc.Tipo' //'Desc.Tipo'
			STR0069,;			// X3_TITENG //'Desc.Tipo' //'Desc.Tipo'
			STR0070,;			// X3_DESCRIC //'Desc.Tipo' //'Descrição Tipo Tabela'
			STR0070,;			// X3_DESCSPA //'Desc.Tipo' //'Descrição Tipo Tabela'
			STR0070,;			// X3_DESCENG //'Desc.Tipo' //'Descrição Tipo Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Posicione("BR4",1,xFilial("BR4")+M->B0N_CODPAD,"BR4_DESCRI")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'Pls940Brw("B0N_DESPAD")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0037}) // //"Descricao da Tabela Padrao"

aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B0N_CODPSA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0067,;			// X3_TITULO // //'Cod.Tab.Pad.'
			STR0067,;			// X3_TITSPA //'Cod.Tab.Pad.' //'Cod.Tab.Pad.'
			STR0067,;			// X3_TITENG //'Cod.Tab.Pad.' //'Cod.Tab.Pad.'
			STR0068,;			// X3_DESCRIC //'Cod.Tab.Pad.' //'Código Procedimento'
			STR0068,;			// X3_DESCSPA //'Cod.Tab.Pad.' //'Código Procedimento'
			STR0068,;			// X3_DESCENG //'Cod.Tab.Pad.' //'Código Procedimento'
			'@!',;			// X3_PICTURE
			'PLSVLD940()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B07PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'…À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0035,; // //"Codigo do Procedimento de acordo "
			STR0036}) // //"com  a Tabela Padrao"

aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B0N_DESCRI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0071,;			// X3_TITULO // //'Descrição'
			STR0071,;			// X3_TITSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_TITENG //'Descrição' //'Descrição'
			STR0071,;			// X3_DESCRIC //'Descrição' //'Descrição'
			STR0071,;			// X3_DESCSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_DESCENG //'Descrição' //'Descrição'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Posicione("BR8",1,xFilial("BR8")+M->B0N_CODPAD+M->B0N_CODPSA,"BR8_DESCRI")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'Pls940Brw("B0N_DESCRI")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0038,; // //"Indica a descrição referente ao código "
			STR0039,; // //"anteriormente informado. Esta pode conter "
			STR0040,; // //"caracteres alfa-numéricos, entretanto, "
			STR0041}) // //"evite a utilização de números."


aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B0N_DENREG',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0065,;			// X3_TITULO // //'Dente/Reg.'
			STR0065,;			// X3_TITSPA //'Dente/Reg.' //'Dente/Reg.'
			STR0065,;			// X3_TITENG //'Dente/Reg.' //'Dente/Reg.'
			STR0066,;			// X3_DESCRIC //'Dente/Reg.' //'Dente/Região'
			STR0066,;			// X3_DESCSPA //'Dente/Reg.' //'Dente/Região'
			STR0066,;			// X3_DESCENG //'Dente/Reg.' //'Dente/Região'
			'@!',;			// X3_PICTURE
			'PLSVLD940()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B05PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'…À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;				//X3_TELA
			STR0034}) // //"Informe o código do Dente/Região"



aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'B0N_DESREG',;			// X3_CAMPO
			'C',;			// X3_TIPO
			50,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0071,;			// X3_TITULO // //'Descrição'
			STR0071,;			// X3_TITSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_TITENG //'Descrição' //'Descrição'
			STR0071,;			// X3_DESCRIC //'Descrição' //'Descrição'
			STR0071,;			// X3_DESCSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_DESCENG //'Descrição' //'Descrição'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Posicione("B05",1,xFilial("B05")+M->B0N_CODPAD+M->B0N_CODPSA+M->B0N_DENREG,"B05_DESCRI")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'Pls940Brw("B0N_DESREG")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0042}) // //"Descrição do Dente/Região"



aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'B0N_NIVEL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0072,;			// X3_TITULO // //'Nivel'
			STR0072,;			// X3_TITSPA //'Nivel' //'Nivel'
			STR0072,;			// X3_TITENG //'Nivel' //'Nivel'
			STR0072,;			// X3_DESCRIC //'Nivel' //'Nivel'
			STR0072,;			// X3_DESCSPA //'Nivel' //'Nivel'
			STR0072,;			// X3_DESCENG //'Nivel' //'Nivel'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'…À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0043,; // //"Meramente informativo:  Nivel do Evento "
			STR0044,; // //"que sera utilizado neste registro, de "
			STR0045,; // //"a-cordo com cadastro de Niveis: 1= Grupo; "
			STR0046,; // //"2= Sub Grupo; 3= Item; 4= Digito "
			STR0047}) // //"Verifi-cador.   "


aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'B0N_CDNV01',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0073,;			// X3_TITULO // //'Cd.Niv.01'
			STR0073,;			// X3_TITSPA //'Cd.Niv.01' //'Cd.Niv.01'
			STR0073,;			// X3_TITENG //'Cd.Niv.01' //'Cd.Niv.01'
			STR0073,;			// X3_DESCRIC //'Cd.Niv.01' //'Cd.Niv.01'
			STR0073,;			// X3_DESCSPA //'Cd.Niv.01' //'Cd.Niv.01'
			STR0073,;			// X3_DESCENG //'Cd.Niv.01' //'Cd.Niv.01'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0048}) // //"Código nivel 01"


aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'B0N_CDNV02',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0074,;			// X3_TITULO // //'Cd.Niv.02'
			STR0074,;			// X3_TITSPA //'Cd.Niv.02' //'Cd.Niv.02'
			STR0074,;			// X3_TITENG //'Cd.Niv.02' //'Cd.Niv.02'
			STR0074,;			// X3_DESCRIC //'Cd.Niv.02' //'Cd.Niv.02'
			STR0074,;			// X3_DESCSPA //'Cd.Niv.02' //'Cd.Niv.02'
			STR0074,;			// X3_DESCENG //'Cd.Niv.02' //'Cd.Niv.02'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0049}) // //"Código nivel 02"
			

aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'14',;			// X3_ORDEM
			'B0N_CDNV03',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0075,;			// X3_TITULO // //'Cd.Niv.03'
			STR0075,;			// X3_TITSPA //'Cd.Niv.03' //'Cd.Niv.03'
			STR0075,;			// X3_TITENG //'Cd.Niv.03' //'Cd.Niv.03'
			STR0075,;			// X3_DESCRIC //'Cd.Niv.03' //'Cd.Niv.03'
			STR0075,;			// X3_DESCSPA //'Cd.Niv.03' //'Cd.Niv.03'
			STR0075,;			// X3_DESCENG //'Cd.Niv.03' //'Cd.Niv.03'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0050}) // //"Código nivel 03"



aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'B0N_CDNV04',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0076,;			// X3_TITULO // //'Cd.Niv.04'
			STR0076,;			// X3_TITSPA //'Cd.Niv.04' //'Cd.Niv.04'
			STR0076,;			// X3_TITENG //'Cd.Niv.04' //'Cd.Niv.04'
			STR0076,;			// X3_DESCRIC //'Cd.Niv.04' //'Cd.Niv.04'
			STR0076,;			// X3_DESCSPA //'Cd.Niv.04' //'Cd.Niv.04'
			STR0076,;			// X3_DESCENG //'Cd.Niv.04' //'Cd.Niv.04'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0051}) // //"Código nivel 04"

aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'B0N_QTDMIN',;			// X3_CAMPO
			'N',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0077,;			// X3_TITULO // //'Period Minim'
			STR0077,;			// X3_TITSPA //'Period Minim' //'Period Minim'
			STR0077,;			// X3_TITENG //'Period Minim' //'Period Minim'
			STR0078,;			// X3_DESCRIC // //'Periodo Minimo'
			STR0078,;			// X3_DESCSPA //'Periodo Minimo' //'Periodo Minimo'
			STR0078,;			// X3_DESCENG //'Periodo Minimo' //'Periodo Minimo'
			'999',;			// X3_PICTURE
			'Positivo()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0052,; // //"Informe o periodo minimo exigido "
			STR0053})  // //"para esse pre-requisito"
			
aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'B0N_UNIMIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0079,;			// X3_TITULO // //'Unid Minimo'
			STR0079,;			// X3_TITSPA //'Unid Minimo' //'Unid Minimo'
			STR0079,;			// X3_TITENG //'Unid Minimo' //'Unid Minimo'
			STR0080,;			// X3_DESCRIC // //'Unidade Minimo'
			STR0080,;			// X3_DESCSPA //'Unidade Minimo' //'Unidade Minimo'
			STR0080,;			// X3_DESCENG //'Unidade Minimo' //'Unidade Minimo'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0081,;			// X3_CBOX // //'1=Dias;2=Meses;3=Anos'
			STR0081,;			// X3_CBOXSPA //'1=Dias;2=Meses;3=Anos' //'1=Dias;2=Meses;3=Anos'
			STR0081,;			// X3_CBOXENG //'1=Dias;2=Meses;3=Anos' //'1=Dias;2=Meses;3=Anos'
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0054,; // //"Informe a Unidade de Medida que "
			STR0055,; // //"representará o numeral informado "
			STR0056}) // //"no campo Periodo minimo."



aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'B0N_QTDMAX',;			// X3_CAMPO
			'N',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0082,;			// X3_TITULO // //'Period Maxim'
			STR0082,;			// X3_TITSPA //'Period Maxim' //'Period Maxim'
			STR0082,;			// X3_TITENG //'Period Maxim' //'Period Maxim'
			STR0083,;			// X3_DESCRIC // //'Periodo Maximo'
			STR0083,;			// X3_DESCSPA //'Periodo Maximo' //'Periodo Maximo'
			STR0083,;			// X3_DESCENG //'Periodo Maximo' //'Periodo Maximo'
			'999',;			// X3_PICTURE
			'Positivo()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0057,; // //"Informe o periodo maximo exigido "
			STR0053}) // //"para esse pre-requisito"


aAdd(aSX3,{	'B0N',; 		//X3_ARQUIVO 
			'19',;			// X3_ORDEM
			'B0N_UNIMAX',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0084,;			// X3_TITULO // //'Unid Maximo'
			STR0084,;			// X3_TITSPA //'Unid Maximo' //'Unid Maximo'
			STR0084,;			// X3_TITENG //'Unid Maximo' //'Unid Maximo'
			STR0085,;			// X3_DESCRIC // //'Unidade Maximo'
			STR0085,;			// X3_DESCSPA //'Unidade Maximo' //'Unidade Maximo'
			STR0085,;			// X3_DESCENG //'Unidade Maximo' //'Unidade Maximo'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0081,;			// X3_CBOX // //'1=Dias;2=Meses;3=Anos'
			STR0081,;			// X3_CBOXSPA //'1=Dias;2=Meses;3=Anos' //'1=Dias;2=Meses;3=Anos'
			STR0081,;			// X3_CBOXENG //'1=Dias;2=Meses;3=Anos' //'1=Dias;2=Meses;3=Anos'
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0054,; // //"Informe a Unidade de Medida que "
			STR0055,; // //"representará o numeral informado "
			STR0058}) // //"no campo Quantidade Maxima."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
cCampos := ""
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+' '
			aAdd(aArqUpd,aSX3[i,1])
		EndIf                      
		cCampos += aSX3[i,3]+CHR(13)+CHR(10)
		For j:=1 To Len(aSX3[i])
		
			If j <= 42
				If aSX3[i,j] != NIL
					FieldPut(j ,aSX3[i,j])
				EndIf
			Else
				// Grava Help
				cHelp1 := Iif(Len(aSX3[i])>42,aSX3[i,43],"")
				cHelp2 := Iif(Len(aSX3[i])>43,aSX3[i,44],"")
				cHelp3 := Iif(Len(aSX3[i])>44,aSX3[i,45],"")
				cHelp4 := Iif(Len(aSX3[i])>45,aSX3[i,46],"")
				cHelp5 := Iif(Len(aSX3[i])>46,aSX3[i,47],"")
				cHelp6 := Iif(Len(aSX3[i])>47,aSX3[i,48],"")
				cCampo := aSX3[i,3]
				
				PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
				{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
				{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
			Endif
		Next j
				
		dbCommit()
		MsUnLock()
		IncProc(STR0059) //"Atualizando Dicionário de Dados..."
	EndIf
next i

If lSX3
	cTexto := STR0060+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : " //"Foram alteradas as estruturas das seguintes tabelas : "
	cTexto += STR0061 + CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) // "Sendo criados/alterados os seguintes campos: " //"Sendo criados/alterados os seguintes campos: "
EndIf

Return(cTexto)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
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
	Aviso( STR0001, STR0007, { "Ok" }, 2 ) //### //### //### //### //### //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
EndIf

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function  UpdEmp(aRecnoSM0,lOpen)

Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := STR0086 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0021,STR0022,.F.)}  //"Atualizando estruturas. Aguarde... ["###"Atenção!"
Local nI :=0
Local aRecSM0 :={}

Private lChk     := .F.
Private oLbx := Nil


If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	
	/////////////////////////////////////////
	//| Carrega o vetor conforme a condicao |/
	//////////////////////////////////////////
	dbGotop()
	
	aRecSM0:=FWLoadSM0()
	
	
	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI
	
	///////////////////////////////////////////////////
	//| Monta a tela para usuario visualizar consulta |
	///////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
		Aviso( cTitulo, STR0087, {"Ok"} )  //"Não existe bancos a consultar"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ",STR0088,STR0089,STR0090,STR0091,STR0092, STR0031,STR0089,STR0093 ; //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"###"Recno"
	SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
	
	oLbx:SetArray( aRecnoSM0)
	oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
	aRecnoSM0[oLbx:nAt,2],;
	aRecnoSM0[oLbx:nAt,3],;
	aRecnoSM0[oLbx:nAt,4],;
	aRecnoSM0[oLbx:nAt,5],;
	aRecnoSM0[oLbx:nAt,6],;
	aRecnoSM0[oLbx:nAt,7],;
	aRecnoSM0[oLbx:nAt,8],;
	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))}}
	
	////////////////////////////////////////////////////////////////////
	//| Para marcar e desmarcar todos existem duas opçoes, acompanhe...
	////////////////////////////////////////////////////////////////////
	
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0094 SIZE 60,007 PIXEL OF oDlg ;  // // // // // //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX2 ³ Autor ³ Daher				    ³ Data ³ 11/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()
LOCAL cPath
LOCAL aSX2           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSX2	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
			"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

DbSelectarea("SX2")                                                                                    
SX2->( DbSetOrder(1) )     
SX2->( MsSeek("BAU") )
cPath := SX2->X2_PATH

aAdd(aSX2,{	'B0N',; 		//X2_ALIAS 
			cPath,;			// X2_PATH
			'B0N'+Substr(RetSqlName("BA1"),4),;			// X2_ARQUIVO
			STR0095,;			// X2_NOME // //'Procedimentos pre-requisitos'
			'',;			// X2_NOMESPA
			'',;			// X2_NOMEENG
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			''})			//X2_DISPLAY
     
ProcRegua(Len(aSX2))

SX2->(DbSetOrder(1))
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !MsSeek(aSX2[i,1])
			RecLock("SX2",.T.)
		Else
			RecLock("SX2",.F.)
		EndIf
		lSX2	:= .T.
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX2[i,1])
		EndIf
		For j:=1 To Len(aSX2[i])
			If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc(STR0059+aSX2[i,1]+")")  //"Atualizando Dicionário de Dados..."
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := STR0096+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //"As seguintes tabelas foram criadas/alteradas no SX2 : "
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSIX ³ Autor ³ Alexander      		³ Data ³ 23/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SIX                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PlsAtuSIX()

Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

				    
aAdd(aSIX,{	'B0N' ,;	// INDICE
			'1',;			// ORDEM
			'B0N_FILIAL + B0N_CHVPAD + B0N_CHVPSA + B0N_CHVREG + B0N_CODPAD + B0N_CODPSA + B0N_NIVEL + B0N_DENREG',;		
			STR0097,;			 //'Tp.Tab. + Cod.Tab.Pad. + Dente/Reg. + Tp.Tab. + Cod.Tab.Pad. + Nivel +'
			STR0097,;			 //'Tp.Tab. + Cod.Tab.Pad. + Dente/Reg. + Tp.Tab. + Cod.Tab.Pad. + Nivel +'
			STR0097,;			 //'Tp.Tab. + Cod.Tab.Pad. + Dente/Reg. + Tp.Tab. + Cod.Tab.Pad. + Nivel +'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B0N' ,;	// INDICE
			'2',;			// ORDEM
			'B0N_FILIAL + B0N_CHVPAD + B0N_CHVPSA + B0N_CHVREG + B0N_CODPAD + B0N_CDNV01 + B0N_NIVEL + B0N_DENREG',;			// CHAVE
			STR0098,;			// DESCRICAO // //'Tp.Tab. + Cod.Tab.Pad. + Dente/Reg. + Tp.Tab. + Cd.Niv.01 + Nivel + De'
			STR0099,;			// DESCSPA // //'Tp.Tab. + Cod.Tab.Est. + Diente/Reg. + Tp.Tab. + Cd.Niv.01 + Nivel + D'
			STR0100,;			// DESCENG // //'Tab.Tp. + Stand.Tab.Cd + Tooth/Reg. + Tab.Tp. + Lev.01 Cd. + Level + T'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B0N' ,;	// INDICE
			'3',;			// ORDEM
			'B0N_FILIAL + B0N_CHVPAD + B0N_CHVPSA + B0N_CHVREG + B0N_CODPAD + B0N_CDNV02 + B0N_NIVEL + B0N_DENREG',;			// CHAVE
			STR0101,;			// DESCRICA //'Tp.Tab. + Cod.Tab.Pad. + Dente/Reg. + Tp.Tab. + Cd.Niv.02 + Nivel + De'
			STR0101,;			// DESCSPA  //'Tp.Tab. + Cod.Tab.Pad. + Dente/Reg. + Tp.Tab. + Cd.Niv.02 + Nivel + De'
			STR0101,;			// DESCENG  //'Tp.Tab. + Cod.Tab.Pad. + Dente/Reg. + Tp.Tab. + Cd.Niv.02 + Nivel + De'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B0N' ,;	// INDICE
			'4',;			// ORDEM
			'B0N_FILIAL + B0N_CHVPAD + B0N_CHVPSA + B0N_CHVREG + B0N_CODPAD + B0N_CDNV03 + B0N_NIVEL + B0N_DENREG',;			// CHAVE
			STR0102,;			// DESCRICAO // //'Tp.Tab. + Cod.Tab.Pad. + Dente/Reg. + Tp.Tab. + Cd.Niv.03 + Nivel + De'
			STR0102,;			// DESCSPA //'Tp.Tab. + Cod.Tab.Est. + Diente/Reg. + Tp.Tab. + Cd.Niv.03 + Nivel + D' //'Tp.Tab. + Cod.Tab.Pad. + Dente/Reg. + Tp.Tab. + Cd.Niv.03 + Nivel + De'
			STR0102,;			// DESCENG //'Tab.Tp. + Stand.Tab.Cd + Tooth/Reg. + Tab.Tp. + Lev.03 Cd. + Level + T' //'Tp.Tab. + Cod.Tab.Pad. + Dente/Reg. + Tp.Tab. + Cd.Niv.03 + Nivel + De'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B0N' ,;	// INDICE
			'5',;			// ORDEM
			'B0N_FILIAL + B0N_CHVPAD + B0N_CHVPSA + B0N_CHVREG + B0N_CODPAD + B0N_CDNV04 + B0N_NIVEL + B0N_DENREG',;			// CHAVE
			STR0103,;			// DESCRICAO // //'Tp.Tab. + Cod.Tab.Pad. + Dente/Reg. + Tp.Tab. + Cd.Niv.04 + Nivel + De'
			STR0103,;			// DESCSPA //'Tp.Tab. + Cod.Tab.Est. + Diente/Reg. + Tp.Tab. + Cd.Niv.04 + Nivel + D' //'Tp.Tab. + Cod.Tab.Pad. + Dente/Reg. + Tp.Tab. + Cd.Niv.04 + Nivel + De'
			STR0103,;			// DESCENG //'Tab.Tp. + Stand.Tab.Cd + Tooth/Reg. + Tab.Tp. + Lev.04 Cd. + Level + T' //'Tp.Tab. + Cod.Tab.Pad. + Dente/Reg. + Tp.Tab. + Cd.Niv.04 + Nivel + De'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ
							
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

cTexto += STR0104+CHR(13)+CHR(10) // // // //"Indices atualizados  : "

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If PadR(UPPER(AllTrim(CHAVE)),160) != PadR(UPPER(Alltrim(aSIX[i,3])),160)
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias := aSIX[i,1]
				cTexto += +CHR(13)+CHR(10)+(STR0105+cAlias)+CHR(13)+CHR(10) // // // //"Alias - "
			EndIf
			
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			
			cTexto  += (STR0106 + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10)) // // // //"Índice "
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) 
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc(STR0020) //"Atualizando dicionário de indices..."
	EndIf
Next i

Return(cTexto+CHR(13)+CHR(10))
