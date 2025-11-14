#Include 'Protheus.ch'

User Function UPDPLSX7()
//	Cria Gatilho para limpar o campo Procedimento se trocar a Tabela

Local nOpca := 0
Local aSays := {}, aButtons := {}
Private cCadastro := "Compatibilizador de Gatilho"
Private nModulo := 33 // modulo SIGAPLS
Private cChamado := "TSURM0"
Private oMainWnd
Private lChk := .F.

//	Monta texto para janela de processamento
aadd(aSays, "Esta rotina irá efetuar a criação de gatilho no compo BG8_CODPAD,")
aadd(aSays, "das Empresas selecionadas.")
aadd(aSays, "Referente ao chamado: " + cChamado)
aadd(aSays, "Grupos de Cobertura")
aadd(aSays, " ")
aadd(aSays, "Atenção: efetuar backup dos dicionários e do banco de dados previamente ")

//	Monta botoes para janela de processamento                                  
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//	Exibe janela de processamento                                              
FormBatch( cCadastro, aSays, aButtons,, 230 )

//	Processa calculo                                                           
If  nOpca == 1
	If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?", {"Sim","Não"}) == 1
		Processa({||UpdEmp()},"Processando","Aguarde , processando preparação dos arquivos",.F.)
	Endif
Endif

Return

///////////////////////////////////////////////////////////////////////////////////////////////////
Static Function UpdEmp

Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(aRecnoSM0)},"Atualizando estruturas. Aguarde...","Atenção!",.F.)}
Local cTitulo := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local oOk := LoadBitmap( GetResources(), "CHECKED" )
Local oNo := LoadBitmap( GetResources(), "UNCHECKED")
LOCAL aRecSM0 := {}, aRecnoSM0 := {}
Local cVar, oDlg, oChk
LOCAL cCodigo := ' '
Local lMark := .F.
Local nI :=0

Set Dele On
OpenSm0()
SM0->(dbGotop())
aRecSM0 := FWLoadSM0()	//	Retorna todas as Filias
For nI := 1 to  len(aRecSM0)
	IF cCodigo <> aRecSM0[nI, 1]
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI, 1],aRecSM0[nI, 6],aRecSM0[nI, 12]})
		cCodigo := aRecSM0[nI, 1]
	ENDIF
Next
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
" ", "Grupo Emp", "Descrição", "Recno" ;
SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
oLbx:SetArray( aRecnoSM0)
oLbx:bLine := {|| {Iif(;
aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
aRecnoSM0[oLbx:nAt,2],;
aRecnoSM0[oLbx:nAt,3],;
Alltrim(Str(aRecnoSM0[oLbx:nAt,4]))}}
	
// Para marcar e desmarcar todos existem duas opçoes
@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ;
ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTER

Return

///////////////////////////////////////////////////////////////////////////////////////////////////
Static Function ProcATU(aRecnoSM0)
//	Funcao de processamento da gravacao dos arquivos 

Local cMask := "Arquivos Texto (*.TXT) |*.txt|"
LOCAL cArq := Criatrab(,.f.) + ".LOG"
Local cTexto := ""
LOCAL lMark := .F.
Local nI := 0

ProcRegua(Len(aRecnoSM0) + 1)
IncProc("Verificando integridade dos dicionários....")  //"Verificando integridade dos dicionários...."
For nI := 1 To Len(aRecnoSM0)
	IncProc('Dicionário de tabelas - ' + aRecnoSM0[nI, 2] + ' / ' + aRecnoSM0[nI, 3])
	If aRecnoSM0[nI, 1]		//	Executa a Empresa selecionada
		cTexto += Replicate("-", 128) + CHR(13) + CHR(10)
		cTexto += "Empresa: " + aRecnoSM0[nI, 2] + ' / ' + aRecnoSM0[nI, 3] + CHR(13) + CHR(10)
		lMsFinalAuto := .F.
		SM0->(dbGoto(aRecnoSM0[nI, 4]))	//	Próxima filial
		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)	//	Carrega as tabelas da Empresa corrente
		AJUSTASX7()
		__SetX31Mode(.F.)
		RpcClearEnv()	//	Fecha todas as tabelas
		OpenSm0()	//	Reabre o SM0
		lMark := .T.
	EndIf
Next
IF lMark
	cTexto := "Log da atualizacao " + CHR(13) + CHR(10) + cTexto  //"Log da atualizacao "
	MemoWrite(cArq, cTexto)
	DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
	DEFINE MSDIALOG oDlg TITLE "Chamado"+" ["+cChamado+"]"  From 3,0 to 340,417 PIXEL
	@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:oFont:=oFont
	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL
	ACTIVATE MSDIALOG oDlg CENTER
	FCLOSE(cArq)
	FERASE(cArq)
ELSE
	ALERT("Nenhuma Empresa foi Selecionada !")	
ENDIF

RETURN

///////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION AJUSTASX7()
//	Cria ou Atualiza o Gatilho

LOCAL aEstrut := {;
	"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS",;
	"X7_ORDEM",	"X7_CHAVE","X7_CONDIC","X7_PROPRI"}
LOCAL aSX7 := { ;
	'BG8_CODPAD', ; 		// X7_CAMPO
	'001', ;			// X7_SEQUENC
	'" "', ;			// X7_REGRA	-> Limpa o campo Procedimento
	'BG8_CODPSA', ;			// X7_CDOMIN
	'P', ;			// X7_TIPO
	'N', ;			// X7_SEEK
	' ', ;			// X7_ALIAS
	0, ;			// X7_ORDEM
	' ', ;			// X7_CHAVE
	' ', ;			// X7_CONDIC
	'S'}				// X7_PROPRI
LOCAL aGatUser := {}	//	Gatilhos de Usuário
LOCAL lInclui := .T.
LOCAL i := 0

SX7->(DbSetOrder(1))
IF SX7->(MsSeek(aSX7[1]))
	WHILE !SX7(EOF()) .AND. SX7->X7_CAMPO == aSX7[1]
		IF SX7->(X7_CAMPO + X7_CDOMIN) == aSX7[1] + aSX7[4]	//	Se existir o ContraDominio será atualizado
			lInclui := .F.
			EXIT
		ENDIF
		SX7->(DBSKIP())
	ENDDO
ENDIF
RecLock("SX7", lInclui)	//		Se não achou um Gatilho para o campo, inclui registro, senão altera
For i := 1 To Len(aSX7)
	If SX7->(FIELDGET(FIELDPOS(aEstrut[i]))) <> aSX7[i]
		SX7->(FieldPut(FieldPos(aEstrut[i]), aSX7[i]))
	EndIf
Next
MsUnLock()
IF SX7->(MsSeek(aSX7[1]))
	WHILE !SX7(EOF()) .AND. SX7->X7_CAMPO == aSX7[1]
		IF SX7->X7_PROPRI == 'U'
			AADD(aGatUser, SX7->(RECNO()))	//	Guarda posição do Gatilho de usuário para ser reorganizado
 		ENDIF
		SX7->(DBSKIP())
	ENDDO
ENDIF
FOR i := 1 TO LEN(aGatUser)
	SX7->(DBGOTO(aGatUser[i]))
	RECLOCK("SX7")
	X7_SEQUENC := STRZERO(VAL(X7_SEQUENC) + 1, 3)	//	Regrava a sequência do usuário 
	MsUnLock()
NEXT
SX3->(DBSETORDER(2))
IF SX3->(DBSEEK(aSX7[1])) .AND. EMPTY(SX3->X3_TRIGGER) 
	RECLOCK("SX3")
	SX3->X3_TRIGGER := 'S'	//	Habilita o disparo do Gatilho
	MSUNLOCK()
ENDIF

Return
