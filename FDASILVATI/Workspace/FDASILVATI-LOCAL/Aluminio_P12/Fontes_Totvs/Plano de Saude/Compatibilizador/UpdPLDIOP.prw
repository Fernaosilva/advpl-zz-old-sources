#include "PROTHEUS.CH"   
#include "UPDPLS45.CH"   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UpdPLDIOP ³ Autor ³ Microsiga             ³ Data ³ 05/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Criacao de campos de bloqueio para Procedimentos Autorizados³±±
±±³          ³ e para o Corpo Clinico, cadastro RDA.					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpdPLDIOP()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.  
Private nModulo   := 33 // modulo SIGAPLS
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLDIOP"
Private cFNC      := "TDNSW0"
Private cRef      := "Criacao de dicionario de dados referente a DIOPS"
Private cRef2     := ""
Set Dele On      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0003) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0004) //"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0005 + cRef) //"   Referência: "
aadd(aSays,cRef2)
aadd(aSays, STR0006) //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "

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
	If  Aviso(STR0007,STR0008, {STR0009,STR0010}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
          Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0011, STR0012,.F.) //"Processando"###"Aguarde , processando preparação dos arquivos"
    Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08.01.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSProc(lEnd,aRecnoSM0,lOpen)

Local cTexto    := ''
Local cFile     := ""
Local cMask     := STR0013 //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local lSel      := .T.
Local cCodigo:= ""
	
ProcRegua(1)
IncProc(STR0014) //"Verificando integridade dos dicionários...."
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
		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0015 + aRecnoSM0[nI][2] + CHR(13) + CHR(10) //"Grupo Empresa: "
		
		ProcRegua(8)
		
		IncProc(STR0018) //"Analisando Arquivo de Gatilhos..."
		ProcessMessage()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza SXA                                                               |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando dicionário de folders...")
		cTexto += PLSAtuSXA() 
		cTexto += CHR(13)+CHR(10)
		
		IncProc("Atualizando dicionário de Arquivos...")
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza SX2                                                               |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTexto += PLSAtuSX2()
		cTexto += CHR(13)+CHR(10)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza SX3                                                               |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando dicionário de campos...")
		cTexto += PlsAtuSX3()
		cTexto += CHR(13)+CHR(10)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza SIX                                                               |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Analisando indices...")
		cTexto += PLSAtuSIX()
		cTexto += CHR(13)+CHR(10)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza SX5                                                               |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando SX5 - Tabelas Genéricas...")
		cTexto += PLSAtuSX5()
		cTexto += CHR(13)+CHR(10)
		
		cCodigo := SM0->M0_CODIGO
		__SetX31Mode(.F.)
		
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0019+aArqUpd[nx]) //"Atualizando estruturas. Aguarde... ["
			ProcessMessage()
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0020, STR0021+ aArqUpd[nx] +; //"Atenção!"###"Ocorreu um erro desconhecido durante a atualização da tabela: "
				STR0022,{STR0023},2) //". Verifique a integridade do dicionário e da tabela."###"Continuar"
				cTexto += STR0024+aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "
			EndIf
			dbSelectArea(aArqUpd[nx])
			
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		cTexto := STR0025+CHR(13)+CHR(10)+cTexto  //"Log da atualização "
		if !lSel
			cTexto+= STR0026 //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		DEFINE MSDIALOG oDlg TITLE STR0027 From 3,0 to 340,417 PIXEL //"Atualização concluída."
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
±±³Fun‡…o    ³PLSAtuSXA ³ Autor ³ Microsiga			    ³ Data ³ 11/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXA()
LOCAL aSXA           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSXA	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"} 

aAdd(aSXA,{	"BA0",; //XA_ALIAS
      '1',; //XA_ORDEM
      'Cadastro',; //XA_DESCRIC
      'Cadastro',; //XA_DESCSPA
      'Cadastro',; //XA_DESCENG
      'S'}) //XA_PROPRI

aAdd(aSXA,{	"BA0",; //XA_ALIAS
      '2',; //XA_ORDEM
      'DIOPS',; //XA_DESCRIC
      'DIOPS',; //XA_DESCSPA
      'DIOPS',; //XA_DESCENG
      'S'}) //XA_PROPRI

DBSELECTAREA("SXA")             
ProcRegua(Len(aSXA))

SXA->(DbSetOrder(1))
For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i][1]+aSXA[i][2])
		If !MsSeek(aSXA[i][1]+aSXA[i][2])
			RecLock("SXA",.T.)
		Else
			RecLock("SXA",.F.)
		EndIf
		lSXA	:= .T.
		If !(aSXA[i,1]$cAlias)
			cAlias += aSXA[i,1]
			aAdd(aArqUpd,aSXA[i,1])
		EndIf
		For j:=1 To Len(aSXA[i])
			If FieldPos(aEstrut[j])>0 .And. aSXA[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXA[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...("+aSXA[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSXA
	cTexto := 'As seguintes tabelas foram criadas/alteradas no SXA : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX2 ³ Autor ³ Geraldo Felix Junior  ³ Data ³ 12/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Tabelas       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()
Local aSX2           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX2	         := .F.
Local cTexto         := ''
Local cAlias         := ''

aEstrut:= { "X2_CHAVE"	,;
			"X2_PATH"  	,;
			"X2_ARQUIVO",;
			"X2_NOME"   ,;
			"X2_NOMESPA",;
			"X2_NOMEENG",;
			"X2_ROTINA"	,;
			"X2_MODO"	,;
			"X2_DELET"	,;
			"X2_TTS"	,;
			"X2_UNICO"	,;
			"X2_PYME"}
                    
SX2->(DbSetOrder(1))
SX2->( dbSeek("BA1") ) // Posiciona em uma tabela do PLS para pegar o numero da empresa.
cEmp := Substr(SX2->X2_ARQUIVO,4,3)

//If ! SX2->(MsSeek("BHO"))
	aAdd(aSX2,{	"B07",;				// CHAVE
		"",;				 		// PATH
		"B07"+cEmp,;				// ARQUIVO - Usa o BA1 como referencia para montar o arquivo.
		"Informações ANS Operadora",;		// NOME
		"",;						// NOMESPA
		"",;						// NOMEENG
		"",;						// ROTINA
		"C",;						// MODO
		0,;							// DELETE 
		"",;						// TTS
		"",;						// UNICO
		"S"})						// PYME
//EndIf

ProcRegua(Len(aSX2))

dbSelectarea("SX2")
SX2->(DbSetOrder(1))
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,3])
			RecLock("SX2",.T.)
		Else
			RecLock("SX2",.F.)
		EndIf
		lSX2	:= .T.
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+"/"
			aAdd(aArqUpd,aSX2[i,1])
		EndIf
		For j:=1 To Len(aSX2[i])
			If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
	EndIf
Next i

If lSX2
	cTexto := 'Foi includa a seguintes tabela : '+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ Luciano Aparecido     ³ Data ³ 14/11/07 ³±±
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
Local cTexto         := ""
Local cAlias         := ""
Local cOrdem         := ""
Local cUsado 		 
Local nNivel
Local cReserv
Local cUsfil 		 
Local nNivfil
Local cResfil
Local nI
Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME",;
                   "L_DELETED"}

DbSelectarea("SX3")
SX3->(DbSetOrder(2))	
// Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("BA1_CODEMP")) // Este campo nao eh obrigatorio e permite alterar
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_NIVEL"  $ SX3->(FieldName(nI))
			nNivel  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf

If SX3->(MsSeek("BA1_FILIAL")) // campo filial
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cResfil := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_NIVEL"  $ SX3->(FieldName(nI))
			nNivFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf

SX3->(DbSetOrder(1))	
SX3->(MsSeek("BA0"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BA0"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf             

If SX3->(MsSeek("BA0")) 
	While !	SX3->(Eof()) .and. SX3->X3_ARQUIVO = 'BA0'
		RecLock("SX3",.F.)
		SX3->X3_FOLDER := '1'
		SX3->(MsUnlock())
	    SX3->(DbSkip())
	EndDo
EndIf

// Operadora de Saúde
aAdd(aSX3,{	"BA0",;								// Arquivo
			cOrdem,;							// Ordem
			"BA0_NATJUR",;						// Campo
			"C",;								// Tipo
			 5,;								// Tamanho
			  0,;								// Decimal
			"Nat. Juridica",;					// Titulo
			"Nat. Juridica",;					// Titulo SPA
			"Nat. Juridica",;					// Titulo ENG
			"Nat. Juridica",;					// Descricao
			"Nat. Juridica",;				   	// Descricao SPA
			"Nat. Juridica",;					// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;					   			// Relacao
			"B8",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "BA0_NATJUR" com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem,2)
aAdd(aSX3,{	"BA0",;								// Arquivo
			cOrdem,;							// Ordem
			"BA0_MODALI",;						// Campo
			"C",;								// Tipo
			  5,;								// Tamanho
			  0,;								// Decimal
			"Modalidade",;					  	// Titulo
			"Modalidade",;						// Titulo SPA
			"Modalidade",;						// Titulo ENG
			"Modalidade",;					    // Descricao
			"Modalidade",;				   		// Descricao SPA
			"Modalidade",;					 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"BA",;								// F3
			nNivel,;						   	// Nivel
	   		cUsado,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "BA0_MODALI" com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem,2)
aAdd(aSX3,{	"BA0",;								// Arquivo
			cOrdem,;							// Ordem
			"BA0_SEGMEN",;						// Campo
			"C",;								// Tipo
			  5,;								// Tamanho
			  0,;								// Decimal
			"Segmentação",;						// Titulo
			"Segmentação",;						// Titulo SPA
			"Segmentação",;						// Titulo ENG
			"Segmentação",;					    // Descricao
			"Segmentação",;						// Descricao SPA
			"Segmentação",;					 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"BD",;								// F3
			nNivel,;							// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "BA0_SEGMEN" com sucesso' + CHR(13) + CHR(10)

cOrdem := Soma1(cOrdem,2)
aAdd(aSX3,{	"BA0",;								// Arquivo
			cOrdem,;							// Ordem
			"BA0_CODREG",;						// Campo
			"C",;								// Tipo
			  5,;								// Tamanho
			  0,;								// Decimal
			"Região",;							// Titulo
			"Região",;				 			// Titulo SPA
			"Região",;			 				// Titulo ENG
			"Região",;						    // Descricao
			"Região",;	   		 		   		// Descricao SPA
			"Região",;			 			 	// Descricao ENG
			"@!",;		 						// Picture
			"",;		 						// Valid
			cUsado,;  							// Usado
			"",;								// Relacao
			"B56PLS",;							// F3
			nNivel,;						   	// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "BA0_CODREG" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"BA0",;								// Arquivo
			"19",;								// Ordem
			"BA0_NUMEND",;						// Campo
			"C",;								// Tipo
			  5,;								// Tamanho
			  0,;								// Decimal
			"Numero",;							// Titulo
			"Numero",;							// Titulo SPA
			"Numero",;							// Titulo ENG
			"Numero",;						    // Descricao
			"Numero",;					   		// Descricao SPA
			"Numero",;						 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;							// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "BA0_NUMEND" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"BA0",;								// Arquivo
			"20",;								// Ordem
			"BA0_COMPEN",;						// Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			  0,;								// Decimal
			"Complemento",;						// Titulo
			"Complemento",;						// Titulo SPA
			"Complemento",;						// Titulo ENG
			"Complemento",;					    // Descricao
			"Complemento",;				   		// Descricao SPA
			"Complemento",;					 	// Descricao ENG
			"@!",;		   						// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "BA0_COMPEND" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"BA0",;								// Arquivo
			"21",;							// Ordem
			"BA0_ACOPUL",;						// Campo
			"C",;								// Tipo
			  1,;								// Tamanho
			  0,;								// Decimal
			"Ações Pulv.",;							// Titulo
			"Ações Pulv.",;				 			// Titulo SPA
			"Ações Pulv.",;			 				// Titulo ENG
			"Ações Pulv.",;						    // Descricao
			"Ações Pulv.",;	   		 		   		// Descricao SPA
			"Ações Pulv.",;			 			 	// Descricao ENG
			"@!",;		 						// Picture
			"",;		 						// Valid
			cUsado,;  							// Usado
			"",;								// Relacao
			"",;							// F3
			nNivel,;						   	// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"S=Sim;N=Não",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "BA0_ACOPUL" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"BA0",;								// Arquivo
			"22",;							// Ordem
			"BA0_TOTACO",;						// Campo
			"N",;								// Tipo
			  17,;								// Tamanho
			  2,;								// Decimal
			"Tot. Ações",;							// Titulo
			"Tot. Ações",;				 			// Titulo SPA
			"Tot. Ações",;			 				// Titulo ENG
			"Tot. Ações",;						    // Descricao
			"Tot. Ações",;	   		 		   		// Descricao SPA
			"Tot. Ações",;			 			 	// Descricao ENG
			"@E 999,999,999.99",;		 						// Picture
			"",;		 						// Valid
			cUsado,;  							// Usado
			"",;								// Relacao
			"",;							// F3
			nNivel,;						   	// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "BA0_TOTACO" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"BA0",;								// Arquivo
			"23",;				  				// Ordem
			"BA0_RAMAL1",;							// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ramal 1",;							// Titulo
			"Ramal 1",;		  					// Titulo SPA
			"Ramal 1",;							// Titulo ENG
			"Ramal 1",;						    // Descricao
			"Ramal 1",;					   		// Descricao SPA
			"Ramal 1",;						 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "BA0_RAMAL1" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"BA0",;								// Arquivo
			"24",;				  				// Ordem
			"BA0_RAMAL2",;							// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ramal 2",;							// Titulo
			"Ramal 2",;		  					// Titulo SPA
			"Ramal 2",;							// Titulo ENG
			"Ramal 2",;						    // Descricao
			"Ramal 2",;					   		// Descricao SPA
			"Ramal 2",;						 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "BA0_RAMAL2" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"BA0",;								// Arquivo
			"25",;				  				// Ordem
			"BA0_RAMAL3",;							// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ramal 3",;							// Titulo
			"Ramal 3",;		  					// Titulo SPA
			"Ramal 3",;							// Titulo ENG
			"Ramal 3",;						    // Descricao
			"Ramal 3",;					   		// Descricao SPA
			"Ramal 3",;						 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "BA0_RAMAL3" com sucesso' + CHR(13) + CHR(10)

// Informações ANS da Operadora
aAdd(aSX3,{	"B07",;								// Arquivo
			"01",;								// Ordem
			"B07_FILIAL",;						// Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Filial",;							// Titulo
			"",;					 			// Titulo SPA
			"",;				 				// Titulo ENG
			"Filial",;			 			    // Descricao
			"",;				 		  		// Descricao SPA
			"",;				 			 	// Descricao ENG
			"@!",;				  				// Picture
			"",;								// Valid
			cUsFil,; 							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivFil,;						   	// Nivel
	   		cResFil,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_FILIAL" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;				   				// Arquivo
			"02",;				   				// Ordem
			"B07_CODINT",;						// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Operadora",;						// Titulo
			"Operadora",;						// Titulo SPA
			"Operadora",;						// Titulo ENG
			"Operadora",;					    // Descricao
			"Operadora",;						// Descricao SPA
			"Operadora",;					 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsFil,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivFil,;						   	// Nivel
	   		cResFil,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_CODINT" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"03",;								// Ordem
			"B07_TIPO",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Tipo Inf.",;						// Titulo
			"Tipo Inf.",;						// Titulo SPA
			"Tipo Inf.",;						// Titulo ENG
			"Tipo de Informação",;				// Descricao
			"Tipo de Informação",; 				// Descricao SPA
			"Tipo de Informação",;	 			// Descricao ENG
			"@!",;					   			// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;							// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Administrador;2=Representante;3=Congenere;4=Rep.RN117;5=Acion.;6=Colig.;7=Dependencias",; // CBox
			"1=Administrador;2=Representante;3=Congenere;4=Rep.RN117;5=Acion.;6=Colig.;7=Dependencias",;	// CBox SPA
			"1=Administrador;2=Representante;3=Congenere;4=Rep.RN117;5=Acion.;6=Colig.;7=Dependencias",;	// CBox ENG
			"",;								// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_TIPO" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"04",;				 				// Ordem
			"B07_TPDOC",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Tipo Doc.",;						// Titulo
			"Tipo Doc.",;						// Titulo SPA
			"Tipo Doc.",;						// Titulo ENG
			"Tipo de Documento",;			    // Descricao
			"Tipo de Documento",;		   		// Descricao SPA
			"Tipo de Documento",;			 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;							// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"F=cpf;J=CNPJ",; 					// CBox
			"F=cpf;J=CNPJ",;					// CBox SPA
			"F=cpf;J=CNPJ",;					// CBox ENG
			"",;								// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_TPDOC" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"05",;						  		// Ordem
			"B07_NUMDOC",;						// Campo
			"C",;								// Tipo
			 15,;								// Tamanho
			  0,;								// Decimal
			"Num. Doc.",;						// Titulo
			"",;								// Titulo SPA
			"",;								// Titulo ENG
			"Número do Documento",;				// Descricao
			"",;				   				// Descricao SPA
			"",;					 			// Descricao ENG
			"@!",;				  				// Picture
			"",;				  				// Valid
			cUsado,;   							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   	   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",; 								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"PicPes(M->B07_TPDOC)",;		    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_NUMDOC" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"06",;			   					// Ordem
			"B07_REPTEC",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Rep. Tec?",;						// Titulo
			"Rep. Tec?",;						// Titulo SPA
			"Rep. Tec?",;						// Titulo ENG
			"Representante Tec.",;			    // Descricao
			"Representante Tec.",;		   		// Descricao SPA
			"Representante Tec.",;			 	// Descricao ENG
			"@!",;					  			// Picture
			"",;			   					// Valid
			cUsado,; 							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   	  				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"0=Não;1=Sim",;						// CBox
			"0=Não;1=Sim",;						// CBox SPA
			"0=Não;1=Sim",;						// CBox ENG
			"",;		  						// PictVar
			"M->B07_TIPO = '1'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_REPTEC" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"07",;			  					// Ordem
			"B07_TPRESP",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Tp Rep",;							// Titulo
			"Tp Rep",;							// Titulo SPA
			"Tp Rep",;			 				// Titulo ENG
			"Tipo de Representante",;		    // Descricao
			"Tipo de Representante",;	   		// Descricao SPA
			"Tipo de Representante",;		 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;							// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"M=Medico;D=Dentista;C=Contabilidade;T=Atuaria;U=Auditoria",; 			// CBox
			"M=Medico;D=Dentista;C=Contabilidade;T=Atuaria;U=Auditoria",;				// CBox SPA
			"M=Medico;D=Dentista;C=Contabilidade;T=Atuaria;U=Auditoria",;				// CBox ENG
			"",;		   						// PictVar
			"M->B07_REPTEC = '1'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_TPRESP" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"08",;				  				// Ordem
			"B07_CR",;			  				// Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"CR Rep Tec",;						// Titulo
			"CR Rep Tec",;						// Titulo SPA
			"CR Rep Tec",;						// Titulo ENG
			"CR Representante",;			    // Descricao
			"CR Representante",;		   		// Descricao SPA
			"CR Representante",;			 	// Descricao ENG
			"@!",;				  				// Picture
			"",;				 				// Valid
			cUsado,;  							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",; 								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;		 					    // PictVar
			"M->B07_REPTEC = '1'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_CR" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"09",;								// Ordem
			"B07_NOME",;						// Campo
			"C",;								// Tipo
			 30,;								// Tamanho
			  0,;								// Decimal
			"Nome",;							// Titulo
			"Nome",;							// Titulo SPA
			"Nome",;							// Titulo ENG
			"Nome",;						    // Descricao
			"Nome",;					   		// Descricao SPA
			"Nome",;						 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;							 	// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;		    					// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_NOME" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"10",;				 				// Ordem
			"B07_MAE",;							// Campo
			"C",;			   					// Tipo
			 30,;								// Tamanho
			  0,;								// Decimal
			"Mae",;								// Titulo
			"Mae",;								// Titulo SPA
			"Mae",;						 		// Titulo ENG
			"Mae",;					 	        // Descricao
			"Mae",;				   				// Descricao SPA
			"Mae",;				   			 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",; 								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;	 						    // PictVar
			"M->B07_TIPO = '1'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_MAE" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"11",;				  				// Ordem
			"B07_CARGO",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Cargo",;							// Titulo
			"Cargo",;		  					// Titulo SPA
			"Cargo",;							// Titulo ENG
			"Cargo",;						    // Descricao
			"Cargo",;					   		// Descricao SPA
			"Cargo",;						 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"B6",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->B07_TIPO $ '1,4'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_CARGO" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"12",;			  					// Ordem
			"B07_INIMAN",;						// Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Ini. Mand.",;						// Titulo
			"Ini. Mand.",;						// Titulo SPA
			"Ini. Mand.",;						// Titulo ENG
			"Inicio Mandato",;				    // Descricao
			"Inicio Mandato",;			   		// Descricao SPA
			"Inicio Mandato",;				 	// Descricao ENG
			"@D",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   		  			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",; 								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;		   						// PictVar
			"M->B07_TIPO = '1'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_INIMAN" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"13",;						 		// Ordem
			"B07_FIMMAN",;						// Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			  0,;								// Decimal
			"Fim. Mand.",;						// Titulo
			"Fim. Mand.",;						// Titulo SPA
			"Fim. Mand.",;						// Titulo ENG
			"Fim Mandato",;					    // Descricao
			"Fim Mandato",;				   		// Descricao SPA
			"Fim Mandato",;					 	// Descricao ENG
			"@D",;								// Picture
			"",;			   					// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;	  			   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;	  							// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;  							    // PictVar
			"M->B07_TIPO = '1'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_FIMMAN" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"14",;	   							// Ordem
			"B07_EMAIL",;						// Campo
			"C",;								// Tipo
			 60,;								// Tamanho
			  0,;								// Decimal
			"E-mail",;							// Titulo
			"E-mail",; 							// Titulo SPA
			"E-mail",; 							// Titulo ENG
			"E-mail",; 						    // Descricao
			"E-mail",; 					   		// Descricao SPA
			"E-mail",; 						 	// Descricao ENG
			"@!",; 								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",; 							    // PictVar
			"M->B07_TIPO $ '2,4,7'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_EMAIL" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"15",;				  				// Ordem
			"B07_LOGRA",;						// Campo
			"C",;								// Tipo
			 40,;								// Tamanho
			  0,;								// Decimal
			"Logradouro",;						// Titulo
			"Logradouro",;						// Titulo SPA
			"Logradouro",;						// Titulo ENG
			"Logradouro",;					    // Descricao
			"Logradouro",;				   		// Descricao SPA
			"Logradouro",;					 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",; 							    // PictVar
			"M->B07_TIPO $ '2,4,7'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_LOGRA" com sucesso' + CHR(13) + CHR(10)


aAdd(aSX3,{	"B07",;								// Arquivo
			"16",;								// Ordem
			"B07_NUMLOG",;						// Campo
			"C",;								// Tipo
			 5,;								// Tamanho
			 0,;								// Decimal
			"Numero",;							// Titulo
			"Numero",;							// Titulo SPA
			"Numero",;			 				// Titulo ENG
			"Numero",;		  				    // Descricao
			"Numero",;		 			   		// Descricao SPA
			"Numero",;		 				 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;	   			   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",; 								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",; 							    // PictVar
			"M->B07_TIPO $ '2,4,7'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_NUMLOG" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"17",;			   					// Ordem
			"B07_COMLOG",;						// Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			  0,;								// Decimal
			"Complemento",;						// Titulo
			"Complemento",;						// Titulo SPA
			"Complemento",;						// Titulo ENG
			"Complemento",;					    // Descricao
			"Complemento",;				   		// Descricao SPA
			"Complemento",;					 	// Descricao ENG
			"@!",;								// Picture
			"",;		  						// Valid
			cUsado,; 							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",; 								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->B07_TIPO $ '2,4,7'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_COMLOG" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"18",;								// Ordem
			"B07_CEPLOG",;						// Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"CEP",;								// Titulo
			"CEP",;	   							// Titulo SPA
			"CEP",;								// Titulo ENG
			"CEP",;	   						    // Descricao
			"CEP",;	   					   		// Descricao SPA
			"CEP",;	   						 	// Descricao ENG
			"@!",;	   							// Picture
			"",;	  							// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",; 								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",; 							    // PictVar
			"M->B07_TIPO $ '2,4,7'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_CEPLOG" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"19",;		  						// Ordem
			"B07_BAILOG",;						// Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			  0,;								// Decimal
			"Bairro",;							// Titulo
			"Bairro",;							// Titulo SPA
			"Bairro",;	   						// Titulo ENG
			"Bairro",;	   					    // Descricao
			"Bairro",;	  				   		// Descricao SPA
			"Bairro",;	  					 	// Descricao ENG
			"@!",;		  						// Picture
			"",;								// Valid
			cUsado,;  							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",; 								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;	 						    // PictVar
			"M->B07_TIPO $ '2,4,7'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_BAILOG" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"20",;								// Ordem
			"B07_MUNLOG",;						// Campo
			"C",;								// Tipo
			 7,;								// Tamanho
			 0,;								// Decimal
			"Municipio",;						// Titulo
			"Municipio",;						// Titulo SPA
			"Municipio",;						// Titulo ENG
			"Municipio",;					    // Descricao
			"Municipio",;				   		// Descricao SPA
			"Municipio",;					 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"B57PLS",;							// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->B07_TIPO $ '2,4,7'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_MUNLOG" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"21",;								// Ordem
			"B07_VLRPAR",;						// Campo
			"N",;								// Tipo
			 17,;								// Tamanho
			  2,;								// Decimal
			"Vlr.Particip.",;					// Titulo
			"Vlr.Particip.",;					// Titulo SPA
			"Vlr.Particip.",;					// Titulo ENG
			"Valor da Participação",;			// Descricao
			"Valor da Participação",;			// Descricao SPA
			"Valor da Participação",;			// Descricao ENG
			"@E 999,999,999.99",;				// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;							// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",; 								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;		    					// PictVar
			"M->B07_TIPO = '3'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_VLRPAR" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"22",;				  				// Ordem
			"B07_DDI",;							// Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"DDI",;							// Titulo
			"DDI",;		  					// Titulo SPA
			"DDI",;							// Titulo ENG
			"DDI",;						    // Descricao
			"DDI",;					   		// Descricao SPA
			"DDI",;						 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->B07_TIPO $ '4,7'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_DDI" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"23",;				  				// Ordem
			"B07_DDD",;							// Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"DDD",;							// Titulo
			"DDD",;		  					// Titulo SPA
			"DDD",;							// Titulo ENG
			"DDD",;						    // Descricao
			"DDD",;					   		// Descricao SPA
			"DDD",;						 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->B07_TIPO $ '4,7'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_DDD" com sucesso' + CHR(13) + CHR(10)


aAdd(aSX3,{	"B07",;								// Arquivo
			"24",;				  				// Ordem
			"B07_TEL",;							// Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Telefone",;							// Titulo
			"Telefone",;		  					// Titulo SPA
			"Telefone",;							// Titulo ENG
			"Telefone",;						    // Descricao
			"Telefone",;					   		// Descricao SPA
			"Telefone",;						 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->B07_TIPO $ '4,7'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_TEL" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"25",;				  				// Ordem
			"B07_RAMAL",;							// Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Ramal",;							// Titulo
			"Ramal",;		  					// Titulo SPA
			"Ramal",;							// Titulo ENG
			"Ramal",;						    // Descricao
			"Ramal",;					   		// Descricao SPA
			"Ramal",;						 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->B07_TIPO $ '4,7'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_RAMAL" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"26",;				  				// Ordem
			"B07_RG",;							// Campo
			"C",;								// Tipo
			 9,;								// Tamanho
			 0,;								// Decimal
			"RG",;							// Titulo
			"RG",;		  					// Titulo SPA
			"RG",;							// Titulo ENG
			"RG",;						    // Descricao
			"RG",;					   		// Descricao SPA
			"RG",;						 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->B07_TIPO = '4'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_RG" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"27",;				  				// Ordem
			"B07_DTEXP",;							// Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Expedição",;							// Titulo
			"Expedição",;		  					// Titulo SPA
			"Expedição",;							// Titulo ENG
			"Expedição",;						    // Descricao
			"Expedição",;					   		// Descricao SPA
			"Expedição",;						 	// Descricao ENG
			"@D",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->B07_TIPO = '4'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_DTEXP" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"28",;				  				// Ordem
			"B07_ORGEXP",;							// Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Org. Exp.",;							// Titulo
			"Org. Exp.",;		  					// Titulo SPA
			"Org. Exp.",;							// Titulo ENG
			"Org. Exp.",;						    // Descricao
			"Org. Exp.",;					   		// Descricao SPA
			"Org. Exp.",;						 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->B07_TIPO = '4'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_ORGEXP" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"29",;				  				// Ordem
			"B07_DTVAL",;							// Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Dt. Valid.",;							// Titulo
			"Dt. Valid.",;		  					// Titulo SPA
			"Dt. Valid.",;							// Titulo ENG
			"Dt. Valid.",;						    // Descricao
			"Dt. Valid.",;					   		// Descricao SPA
			"Dt. Valid.",;						 	// Descricao ENG
			"@D",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->B07_TIPO = '4'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_ORGEXP" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"30",;				  				// Ordem
			"B07_PAIS",;							// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Pais",;							// Titulo
			"Pais",;		  					// Titulo SPA
			"Pais",;							// Titulo ENG
			"Pais",;						    // Descricao
			"Pais",;					   		// Descricao SPA
			"Pais",;						 	// Descricao ENG
			"@!",;								// Picture
			"",;								// Valid
			cUsado,;							// Usado
			"",;								// Relacao
			"BH",;								// F3
			nNivel,;						   	// Nivel
	   		cReserv,;		   					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->B07_TIPO = '4'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_PAIS" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"31",;							// Ordem
			"B07_QTDACO",;						// Campo
			"N",;								// Tipo
			  17,;								// Tamanho
			  2,;								// Decimal
			"Tot. Ações",;							// Titulo
			"Tot. Ações",;				 			// Titulo SPA
			"Tot. Ações",;			 				// Titulo ENG
			"Tot. Ações",;						    // Descricao
			"Tot. Ações",;	   		 		   		// Descricao SPA
			"Tot. Ações",;			 			 	// Descricao ENG
			"@E 999,999,999.99",;		 						// Picture
			"",;		 						// Valid
			cUsado,;  							// Usado
			"",;								// Relacao
			"",;							// F3
			nNivel,;						   	// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"M->B07_TIPO $ '5,6'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_QTDACO" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"32",;							// Ordem
			"B07_TIPDEP",;						// Campo
			"C",;								// Tipo
			  1,;								// Tamanho
			  0,;								// Decimal
			"Tipo Depend.",;							// Titulo
			"Tipo Depend.",;				 			// Titulo SPA
			"Tipo Depend.",;			 				// Titulo ENG
			"Tipo Depend.",;						    // Descricao
			"Tipo Depend.",;	   		 		   		// Descricao SPA
			"Tipo Depend.",;			 			 	// Descricao ENG
			"@!",;		 						// Picture
			"",;		 						// Valid
			cUsado,;  							// Usado
			"",;								// Relacao
			"",;							// F3
			nNivel,;						   	// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"F=Filial;S=Sucursal;O=Outra",;	// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"M->B07_TIPO = '7'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_TIPDEP" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"33",;							// Ordem
			"B07_TIPTEL",;						// Campo
			"C",;								// Tipo
			  1,;								// Tamanho
			  0,;								// Decimal
			"Tipo Tel.",;							// Titulo
			"Tipo Tel.",;				 			// Titulo SPA
			"Tipo Tel.",;			 				// Titulo ENG
			"Tipo Tel.",;						    // Descricao
			"Tipo Tel.",;	   		 		   		// Descricao SPA
			"Tipo Tel.",;			 			 	// Descricao ENG
			"@!",;		 						// Picture
			"",;		 						// Valid
			cUsado,;  							// Usado
			"",;								// Relacao
			"",;							// F3
			nNivel,;						   	// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"F=Fax;T=Telefone",;				// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"M->B07_TIPO = '7'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_TIPTEL" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"34",;							// Ordem
			"B07_TIPVIN",;						// Campo
			"C",;								// Tipo
			  1,;								// Tamanho
			  0,;								// Decimal
			"Tipo Vinc.",;							// Titulo
			"Tipo Vinc.",;				 			// Titulo SPA
			"Tipo Vinc.",;			 				// Titulo ENG
			"Tipo Vinc.",;						    // Descricao
			"Tipo Vinc.",;	   		 		   		// Descricao SPA
			"Tipo Vinc.",;			 			 	// Descricao ENG
			"@!",;		 						// Picture
			"",;		 						// Valid
			cUsado,;  							// Usado
			"",;								// Relacao
			"",;							// F3
			nNivel,;						   	// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"N=Controlada;L=Coligada",;				// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"M->B07_TIPO = '6'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_TIPVIN" com sucesso' + CHR(13) + CHR(10)

aAdd(aSX3,{	"B07",;								// Arquivo
			"35",;							// Ordem
			"B07_CLASSI",;						// Campo
			"C",;								// Tipo
			  1,;								// Tamanho
			  0,;								// Decimal
			"Classif.",;							// Titulo
			"Classif.",;				 			// Titulo SPA
			"Classif.",;			 				// Titulo ENG
			"Classif.",;						    // Descricao
			"Classif.",;	   		 		   		// Descricao SPA
			"Classif.",;			 			 	// Descricao ENG
			"@!",;		 						// Picture
			"",;		 						// Valid
			cUsado,;  							// Usado
			"",;								// Relacao
			"",;							// F3
			nNivel,;						   	// Nivel
	   		cReserv,;				   			// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"C=Congenere;H=Hospital;O=Outras",; // CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;								// PictVar
			"M->B07_TIPO = '6'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S"})								// PYME    
cTexto += 'Foi incluído o campo "B07_CLASSI" com sucesso' + CHR(13) + CHR(10)


ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
For i:= 1 To Len(aSX3)
		
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			If Len(aSX3[i]) >= 37 .and. aSX3[i][Len(aSX3[i])] == .T.
				loop
			Endif
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += CHR(13)+CHR(10)+aSX3[i,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		For j:=1 To Len(aSX3[i])
			If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			EndIf              
			If aEstrut[j] == "L_DELETED"
			     If Len(aSX3[i]) == j .and. aSX3[i,j] != NIL .and. aSX3[i,j] == .T.
			          DbDelete()
			     Endif
			Endif
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...") //
	EndIf
next i

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSIX ³ Autor ³ Geraldo Felix Junior  ³ Data ³ 12/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSIX()
Local aSIX           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSIX	         := .F.
Local cTexto         := ''
Local cAlias         := ''
LOCAL cIndices		 := ''

aEstrut:= { "INDICE"	,;
			"ORDEM"  	,;
			"CHAVE"		,;
			"DESCRICAO"	,;
			"DESCSPA"	,;
			"DESCENG"	,;
			"PROPRI"	,;
			"F3"		,;
			"NICKNAME"	,;
			"SHOWPESQ"}
          
dbSelectArea("SIX")
SIX->(DbSetOrder(1))
//If ! SIX->(MsSeek("BHO1"))
		aAdd(aSiX,{	"B07",;			// INDICE
		"1",;						// ORDEM
		"B07_FILIAL+B07_CODINT+B07_TIPO+B07_REPTEC+B07_TPRESP",; // CHAVE
		"Operadora+Tipo Inf.+Rep. Tec+Tp. Resp?",;		// DESCRICAO 
		"",;						// NOMESPA
		"",;						// NOMEENG
		"S",;						// PROPRIETARIO
		"",;						// F3
		"",;						// NICKNAME
		"S"})						// SHOWPESQ
//EndIf

ProcRegua(Len(aSIX))

SIX->(DbSetOrder(1))
For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i][1])
		If !dbSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		EndIf
		lSIX	:= .T.
		
		// Atualiza variavel...
		If !(aSIX[i,1]$cAlias)
			cAlias += aSIX[i,1]+'/'
			aAdd(aArqUpd,aSIX[i,1])
		EndIf
		
		// Atualiza texto do log...
		If !(aSIX[i,2]$cIndices)
			cIndices	+= aSIX[i,2]
			cTexto 		+= "Índice "+aSIX[i,2]+":"+aSIX[i,3]+CHR(13)+CHR(10)
		Endif
		
		// Cria o indice no sindex...
		For j:=1 To Len(aSIX[i])
			If FieldPos(aEstrut[j])>0 .And. aSIX[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionario de Dados...") //
	EndIf
Next i

If lSix
	cTexto += 'Índices atualizados: '+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX5   ³ Autor ³ Luciano Aparecido     ³ Data ³ 27.11.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteração SX5                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PLSAtuSX5()

Local cTexto := ''
Local aSx5
Local cALias := ''
Local I

aSX5:= {{"  ","B6","001","PRESIDENTE",".","."},;//b6 cargos
{"  ","B6","002","VICE-PRESIDENTE",".","."},;
{"  ","B6","003","TESOUREIRO",".","."},;
{"  ","B6","004","ACIONISTA",".","."},;
{"  ","B6","005","ADMINISTRADOR",".","."},;
{"  ","B6","006","ADVOGADO",".","."},;
{"  ","B6","007","ANALISTA CONSULTOR",".","."},;
{"  ","B6","008","ANALISTA DE RECURSOS HUMANOS",".","."},;
{"  ","B6","009","ANALISTA DE SISTEMAS",".","."},;
{"  ","B6","010","ASSESSOR",".","."},;
{"  ","B6","011","ASSESSOR TÉCNICO",".","."},;
{"  ","B6","012","ASSISTENTE DE RECURSOS HUMANOS",".","."},;
{"  ","B6","013","ASSISTENTE DE SAÚDE OCUPACIONAL",".","."},;
{"  ","B6","014","ASSISTENTE SOCIAL",".","."},;
{"  ","B6","015","AUXILIAR DE ADMINISTRAÇÃO",".","."},;
{"  ","B6","016","CHEFE DE RECURSOS HUMANOS",".","."},;
{"  ","B6","017","CHEFE DEPARTAMENTO MÉDICO",".","."},;
{"  ","B6","018","CHEFE DEPARTAMENTO PESSOAL",".","."},;
{"  ","B6","019","CIRURGIÃO-DENTISTA",".","."},;
{"  ","B6","020","CONSELHEIRO",".","."},;
{"  ","B6","021","CONSELHEIRO FISCAL",".","."},;
{"  ","B6","022","CONTADOR",".","."},;
{"  ","B6","023","COORDENADOR",".","."},;
{"  ","B6","024","COORDENADOR ADMINISTRATIVO",".","."},;
{"  ","B6","025","COORDENADOR DE BENEFÍCIOS",".","."},;
{"  ","B6","026","COORDENADOR DE RECURSOS HUMANOS",".","."},;
{"  ","B6","027","COORDENADOR GERAL",".","."},;
{"  ","B6","028","COORDENADOR MÉDICO",".","."},;
{"  ","B6","029","COORDENADOR TÉCNICO",".","."},;
{"  ","B6","030","DELEGADO",".","."},;
{"  ","B6","031","DENTISTA",".","."},;
{"  ","B6","032","DIRETOR ADMINISTRATIVO",".","."},;
{"  ","B6","033","DIRETOR ADMINISTRATIVO-COMERCIAL",".","."},;
{"  ","B6","034","DIRETOR ADMINISTRATIVO-FINANCEIRO",".","."},;
{"  ","B6","035","DIRETOR CLÍNICO",".","."},;
{"  ","B6","036","DIRETOR COMERCIAL",".","."},;
{"  ","B6","037","DIRETOR DE ASSISTÊNCIA",".","."},;
{"  ","B6","038","DIRETOR DE ASSISTÊNCIA E SAÚDE",".","."},;
{"  ","B6","039","DIRETOR DE CONTROLADORIA",".","."},;
{"  ","B6","040","DIRETOR DE MERCADO",".","."},;
{"  ","B6","041","DIRETOR DE PATRIMÔNIO",".","."},;
{"  ","B6","042","DIRETOR DE RECURSOS HUMANOS",".","."},;
{"  ","B6","043","DIRETOR DE SAÚDE E ATENDIMENTO",".","."},;
{"  ","B6","044","DIRETOR DE SEGURIDADE SOCIAL",".","."},;
{"  ","B6","045","DIRETOR DE SERVIÇOS MÉDICOS ",".","."},;
{"  ","B6","046","DIRETOR DE SERVIÇOS MÉDICOS/ODONT. ",".","."},;
{"  ","B6","047","DIRETOR DE SERVIÇOS ODONTOLÓGICOS",".","."},;
{"  ","B6","048","DIRETOR EXECUTIVO",".","."},;
{"  ","B6","049","DIRETOR EXECUTIVO DE BENEFÍCIOS",".","."},;
{"  ","B6","050","DIRETOR FINANCEIRO",".","."},;
{"  ","B6","051","DIRETOR GERAL",".","."},;
{"  ","B6","052","DIRETOR HOSPITALAR",".","."},;
{"  ","B6","053","DIRETOR INDUSTRIAL",".","."},;
{"  ","B6","054","DIRETOR LIQUIDANTE",".","."},;
{"  ","B6","055","DIRETOR MÉDICO",".","."},;
{"  ","B6","056","DIRETOR OPERACIONAL",".","."},;
{"  ","B6","057","DIRETOR PRESIDENTE",".","."},;
{"  ","B6","058","DIRETOR SÓCIO",".","."},;
{"  ","B6","059","DIRETOR SUPERINTENDENTE",".","."},;
{"  ","B6","060","GERENTE",".","."},;
{"  ","B6","061","GERENTE ADMINISTRATIVO",".","."},;
{"  ","B6","062","GERENTE ADMINISTRATIVO-FINANCEIRO",".","."},;
{"  ","B6","063","GERENTE COMERCIAL",".","."},;
{"  ","B6","064","GERENTE DA DIVISÃO DE RECURSOS",".","."},;
{"  ","B6","065","GERENTE DE ADMINISTRAÇÃO DE BENEFÍCIOS",".","."},;
{"  ","B6","066","GERENTE DE ASSISTÊNCIA",".","."},;
{"  ","B6","067","GERENTE DE ASSISTÊNCIA E SAÚDE",".","."},;
{"  ","B6","068","GERENTE DE BENEFÍCIOS ASSISTENCIAIS",".","."},;
{"  ","B6","069","GERENTE DE CONTROLADORIA",".","."},;
{"  ","B6","070","GERENTE DE CONVÊNIOS",".","."},;
{"  ","B6","071","GERENTE DE DIVISÃO",".","."},;
{"  ","B6","072","GERENTE DE MEDICINA OCUPACIONAL",".","."},;
{"  ","B6","073","GERENTE DE OPERAÇOES",".","."},;
{"  ","B6","074","GERENTE DE PADROES",".","."},;
{"  ","B6","075","GERENTE DE PESSOAL",".","."},;
{"  ","B6","076","GERENTE DE PRODUÇAO",".","."},;
{"  ","B6","077","GERENTE DE RECURSOS HUMANOS",".","."},;
{"  ","B6","078","GERENTE DE SAÚDE E SEGURANÇA",".","."},;
{"  ","B6","079","GERENTE DE UNIDADE",".","."},;
{"  ","B6","080","GERENTE DELEGADO",".","."},;
{"  ","B6","081","GERENTE EXECUTIVO",".","."},;
{"  ","B6","082","GERENTE FINANCEIRO",".","."},;
{"  ","B6","083","GERENTE GERAL",".","."},;
{"  ","B6","084","GERENTE JURÍDICO",".","."},;
{"  ","B6","085","GERENTE OPERACIONAL",".","."},;
{"  ","B6","086","GERENTE OPERACIONAL DE PLANOS",".","."},;
{"  ","B6","087","GERENTE PROCURADOR",".","."},;
{"  ","B6","088","GERENTE RELAÇÕES INDUSTRIAIS",".","."},;
{"  ","B6","089","GERENTE RESPONSÁVEL TÉCNICO",".","."},;
{"  ","B6","090","GERENTE TÉCNICO",".","."},;
{"  ","B6","091","GERENTE TÉCNICO-ADMINISTRATIVO",".","."},;
{"  ","B6","092","GESTOR",".","."},;
{"  ","B6","093","INTERVENTOR",".","."},;
{"  ","B6","094","INTERVENTOR MUNICIPAL",".","."},;
{"  ","B6","095","LIQUIDANTE",".","."},;
{"  ","B6","096","MÉDICO",".","."},;
{"  ","B6","097","MÉDICO AUDITOR",".","."},;
{"  ","B6","098","MÉDICO RESPONSÁVEL",".","."},;
{"  ","B6","099","MÉDICO RESPONSÁVEL CONTRATADO",".","."},;
{"  ","B6","100","MEMBRO CONSELHO CURADOR",".","."},;
{"  ","B6","101","MEMBRO DE CONSELHO",".","."},;
{"  ","B6","102","MEMBRO DO CONSELHO FISCAL",".","."},;
{"  ","B6","103","ODONTÓLOGO",".","."},;
{"  ","B6","104","PRESIDENTE CONSELHO ADMINISTRATIVO",".","."},;
{"  ","B6","105","PRESIDENTE CONSELHO CURADOR",".","."},;
{"  ","B6","106","PRESIDENTE CONSELHO DELIBERATIVO",".","."},;
{"  ","B6","107","PRESIDENTE CONSELHO GERAL",".","."},;
{"  ","B6","108","PRESIDENTE EXECUTIVO",".","."},;
{"  ","B6","109","PRESIDENTE GRUPO GESTOR",".","."},;
{"  ","B6","110","PRESIDENTE NACIONAL",".","."},;
{"  ","B6","111","PROCURADOR",".","."},;
{"  ","B6","112","PROPRIETARIO",".","."},;
{"  ","B6","113","PROVEDOR",".","."},;
{"  ","B6","114","REPRESENTANTE",".","."},;
{"  ","B6","115","REPRESENTANTE JUNTO A ANS",".","."},;
{"  ","B6","116","REPRESENTANTE LEGAL",".","."},;
{"  ","B6","117","REPRESENTANTE TÉCNICO",".","."},;
{"  ","B6","118","REPRESENTANTE TÉCNICO CONTRATADO",".","."},;
{"  ","B6","119","RESPONSÁVEL",".","."},;
{"  ","B6","120","RESPONSÁVEL JUNTO A ANS",".","."},;
{"  ","B6","121","RESPONSÁVEL LEGAL",".","."},;
{"  ","B6","122","SECRETÁRIO",".","."},;
{"  ","B6","123","SECRETÁRIO DE FINANÇAS",".","."},;
{"  ","B6","124","SÓCIO",".","."},;
{"  ","B6","125","SÓCIO ADMINISTRADOR",".","."},;
{"  ","B6","126","SOCIO GERENTE",".","."},;
{"  ","B6","127","SUPERINTENDENTE",".","."},;
{"  ","B6","128","SUPERINTENDENTE ADMINISTRATIVO",".","."},;
{"  ","B6","129","SUPERINTENDENTE DE MEDICINA",".","."},;
{"  ","B6","130","SUPERINTENDENTE DE PLANOS",".","."},;
{"  ","B6","131","SUPERINTENDENTE DE RECURSOS HUMANOS",".","."},;
{"  ","B6","132","SUPERINTENDENTE EXECUTIVO",".","."},;
{"  ","B6","133","SUPERINTENDENTE GERAL",".","."},;
{"  ","B6","134","SUPERVISOR",".","."},;
{"  ","B6","135","SUPERVISOR DE RECURSOS HUMANOS",".","."},;
{"  ","B6","136","TÉCNICO DE SEGURANÇA DO TRABALHO",".","."},;
{"  ","B6","137","TÉCNICO EM CONTABILIDADE",".","."},;
{"  ","B6","138","TÉCNICO REPONSÁVEL",".","."},;
{"  ","B6","139","VICE-PRESIDENTE DE SAÚDE",".","."},;
{"  ","B6","140","VICE-PRESIDENTE EXECUTIVO",".","."},;
{"  ","B6","141","PRIMEIRO VICE PROVEDOR",".","."},;
{"  ","B6","142","PRIMEIRO TESOUREIRO",".","."},;
{"  ","B6","143","DIRETOR TESOUREIRO",".","."},;
{"  ","B6","144","DIRETOR SECRETÁRIO",".","."},;
{"  ","B6","145","DIRETOR TÉCNICO",".","."},;
{"  ","B6","146","SEGUNDO VICE PROVEDOR",".","."},;
{"  ","B8","ASSOC","Associação",".","."},; //b8 natureza Juridicas
{"  ","B8","DEPEX","Dependencia de empresa sediada no exterior",".","."},;
{"  ","B8","EMIND","Empresa individual",".","."},;
{"  ","B8","EMPUB","Empresa pública",".","."},;
{"  ","B8","FUNDA","Fundação",".","."},;
{"  ","B8","OUTRC","Outras com fins",".","."},;
{"  ","B8","OUTRS","Outras sem fins",".","."},;
{"  ","B8","SCIVL","Soc. civil com fins lucrativos",".","."},;
{"  ","B8","SCIVS","Soc. civil sem fins lucrativos",".","."},;
{"  ","B8","SCOOP","Soc. por cotas de responsabilidade Ltda",".","."},;
{"  ","B8","SCOTA","SOCIA	Soc. Anônima",".","."},;
{"  ","BA","ADMIN","Administradora",".","."},;//Ba ModaLidade
{"  ","BA","AUTOG","Autogestão",".","."},;
{"  ","BA","COOPM","Cooperativa médica",".","."},;
{"  ","BA","COOPO","Cooperativa odontológica",".","."},;
{"  ","BA","FILAN","Filantropia",".","."},;
{"  ","BA","MEGRP","Medicina de grupo",".","."},;
{"  ","BA","ODGRP","Odontologia de grupo",".","."},;
{"  ","BA","SEGUR","Seguradora",".","."},;
{"  ","BA","SGSAU","Seguradora Especializada em Saúde",".","."},;
{"  ","BD","SEM","(Sem enunciado)",".","."},; //BD Segmentações
{"  ","BD","ADMPL","Administradora de Planos",".","."},;
{"  ","BD","ADMSV","Administradora de Serviços",".","."},;
{"  ","BD","NPATR","Não Patrocinada",".","."},;
{"  ","BD","PATRM","Patrocinada Multipatrocinada",".","."},;
{"  ","BD","PATRS","Patrocinada Singular",".","."},;
{"  ","BD","SOM","Segmento Misto - SM",".","."},;
{"  ","BD","SOP","Segmento próprio - SP",".","."},;
{"  ","BD","SPP","Segmento Primário Principal",".","."},;
{"  ","BD","SPS","Segmento primário subsidiário - SPS",".","."},;
{"  ","BD","SPSUS","Segmento primário principal / SUS - SPP/SUS",".","."},;
{"  ","BD","SSP","Segmento secundário principal - SSP",".","."},;
{"  ","BD","SSS","Segmento secundário subsidiário - SSS",".","."},;
{"  ","BD","ST","Segmento terciário - ST",".","."}}

DBSelectArea("SX5")
SX5->(dbSetOrder(1))

For i:= 1 to Len(aSx5)
	
	If  !SX5->(dbSeek(aSx5[i,1]+aSx5[i,2]+aSx5[i,3]))
		SX5->(RecLock("SX5",.T.))
	Else
		SX5->(RecLock("SX5",.F.))
	EndIF		
	SX5->X5_TABELA := aSx5[i,2]
	SX5->X5_CHAVE :=  aSx5[i,3]		
	SX5->X5_DESCRI := aSx5[i,4]
	SX5->X5_DESCSPA := aSx5[i,5]
	SX5->X5_DESCENG := aSx5[i,6]
	SX5->(MsUnlock())
	
	If !aSx5[i,2] $ cAlias 
		cAlias += "/"+aSx5[i,2]
	
	EndIf 
Next

cTexto := "Foram Incluidas/Alteradas as Tabelas Genéricas: "+cAlias+CHR(13)+CHR(10)

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
LOCAL lOpen 	:= .F. 
LOCAL nLoop 	:= 0       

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
	Aviso(STR0060, STR0061, { STR0062 }, 2 ) //"Atenção !"###"Não foi possível a abertura da tabela de empresas de forma exclusiva !"###"Ok"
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
Static Function  UpdEmp(aRecnoSM0,lOpen) 
		
Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := STR0063 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil                                
Local bCode := {||oDlg:End(),Processa({|lEnd| PlsProc(@lEnd,aRecnoSM0,lOpen)},STR0011,STR0012,.F.)} //"Processando"###"Aguarde, processando preparação dos arquivos"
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
		Aviso( cTitulo, STR0064, {STR0062} ) //"Nao existe bancos a consultar"###"Ok"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ", "Recno", STR0065,STR0066,STR0067 ; //"Cod Empresa"###"Cod Filial"###"Empresa /Filial"
	SIZE 330,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
	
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
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT STR0068 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return