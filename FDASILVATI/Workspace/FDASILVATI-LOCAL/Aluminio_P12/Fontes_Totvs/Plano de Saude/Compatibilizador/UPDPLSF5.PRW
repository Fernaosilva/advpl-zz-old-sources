#include "PROTHEUS.CH"
#INCLUDE "UPDGHPAD.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSF5  ³ Autor ³ Microsiga             ³ Data ³ 29/04/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Alteracoes referentes ao pagamento medico                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSF5()
Local nOpca       := 0
Local lOpen       := .F.
Local aSays       := {}
Local aButtons 	  := {}
Local aRecnoSM0   := {}
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLSF5"
Private cFNC      := "TFSBKT - Pagamento aos Prestadores"
Private cAlias    := ''
Private nModulo	  := 0
Private cMessage
Private oMainWnd

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
__lPyme     :=.F.

Set Dele On
aadd(aSays,"ATENÇÃO!!!")
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários de")
aadd(aSays,"dados, banco de dados e demais ajustes referentes ao chamado:")
aadd(aSays, cFNC )
aadd(aSays,"Esta rotina deve ser utilizada em modo exclusivo!")
aadd(aSays,"Faça um backup dos dicionários e da Base de Dados!")
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
FormBatch( cCadastro, aSays, aButtons,, 230, 400 )
If  nOpca == 1
	If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?", {"Sim","Não"}) == 1
		Processa({||UpdEmp(aRecnoSM0,lOpen)},"Processando","Aguarde, processando preparação dos arquivos",.F.)
	EndIf
EndIf

Return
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
Local cTexto  := ''
Local cFile   := ""
Local cMask   := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno  := 0
Local nI      := 0
Local nX      := 0
Local lSel    := .T.
Local cCodigo := ""

ProcRegua(1)
IncProc("VerIficando integridade dos dicionários....")
ProcessMessage()

If lOpen

	lSel := .F.

	For nI := 1 To Len(aRecnoSM0)

		DbSelectArea("SM0")
		DbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))
		
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		EndIf

		lSel := .T.
		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0025 + aRecnoSM0[nI][2]+CHR(13)+CHR(10)//"Grupo Empresa: "
		
		ProcRegua(8)
		
		IncProc("Analisando Arquivo de Índices...")
		ProcessMessage()
		cTexto += PLSAtuSIX()
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3()
		
		IncProc("Analisando Arquivo de Helps...")
		ProcessMessage()
		cTexto += FSAtuHlp()

		IncProc("Analisando Arquivo de Gatilhos...")
		ProcessMessage()
		cTexto += PlsAtuSx7()

		cCodigo := SM0->M0_CODIGO
		__SetX31Mode(.F.)
		
		For nX := 1 To Len(aArqUpd)
		
			IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
			ProcessMessage()
		
			If Select(aArqUpd[nx]) > 0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
		
			X31UpdTable(aArqUpd[nx])
		
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atenção!", "Ocorreu um erro desconhecido durante a atualização da tabela: "+ aArqUpd[nx] + ". VerIfique a integridade do dicionário e da tabela.",{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "+aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf

			dbSelectArea(aArqUpd[nx])
			
		Next nX
		
		RpcClearEnv()

		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf

	Next nI
	
	If lOpen

		cTexto := "Log da atualização "+CHR(13)+CHR(10)+cTexto

		If !lSel
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"
		EndIf

		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)

		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 3,0 to 340,417 PIXEL
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue() }
		oMemo:oFont := oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER

	EndIf
EndIf

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSX3³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSX3()

dbSelectArea("SX3")
SX3->(DbSetOrder(2))	

cTexto := "For Pagto RDA"
If  SX3->(MsSeek("BAU_CALIMP")) .And. AllTrim(Upper(SX3->X3_TITULO)) <> Upper(cTexto) 
	SX3->(RecLock("SX3",.F.))
	SX3->X3_TITULO := cTexto
	SX3->( MsUnlock() ) 
EndIf

cTexto := "1=Pedido Compra;2=Financeiro;3=Folha Pagamento"
If SX3->(MsSeek("BAU_CALIMP")) .And. AllTrim(Upper(SX3->X3_CBOX)) <> Upper(cTexto) 
	SX3->(RecLock("SX3",.F.))
	SX3->X3_CBOX := cTexto
	SX3->X3_DESCRIC := 'Forma de Pagto do RDA'
	SX3->( MsUnlock() )
EndIf

cTexto := "Atualizado o campo BAU_CALIMP"

Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSIX³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSIX()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.
Local cOrdem		:= ""
Local cChvInd := "B4D_FILIAL+B4D_OPELOT+B4D_NUMLOT"

dbSelectArea("SIX")
SIX->(dbSetOrder(1))
If SIX->(dbSeek("B4D1"))

	While !SIX->(Eof())
		If AllTrim(SIX->CHAVE) == cChvInd
			Return ('Arquivo de índice já atualizado' + CHR(13) + CHR(10))
		EndIf
		SIX->(dbSkip())
	EndDo

EndIf

SIX->(MsSeek("B4D"+"Z",.T.))
SIX->(DbSkip(-1))

If SIX->(!Eof()) .And. SIX->INDICE == "B4D"
	cOrdem := SIX->ORDEM
EndIf				
cOrdem := Soma1(cOrdem)

aRegs  := {}
AADD(aRegs,{"B4D",cOrdem,cChvInd,"Oper+Num.Lot.","Oper+Num.Lot.","Oper+Num.Lot.","S","","","S"})

For i := 1 To Len(aRegs)
	
	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf
	
	dbSetOrder(1)
	lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2])
	
	If lInclui
		cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
		
		RecLock("SIX", lInclui)
		For j := 1 to FCount()
			If j <= Len(aRegs[i])
				If allTrim(Field(j)) == "X2_ARQUIVO"
					aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
				EndIf
				If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
					Loop
				Else
					FieldPut(j,aRegs[i,j])
				EndIf
			EndIf
		Next
		MsUnlock()
	Else
		cTexto += "Já atualizado" + CHR(13) + CHR(10)
	EndIf
Next i

RestArea(aArea)
Return('SIX : ' + cTexto  + CHR(13) + CHR(10))
/*/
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
/*/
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
	Aviso("Atenção !", "Não foi possível a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
EndIf

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. VerIfica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function  UpdEmp(aRecnoSM0,lOpen)

Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := STR0027  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| PLSProc(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
Local nI :=0
Local aRecSM0 :={}

Private lChk     := .F.
Private oLbx := Nil


If !MsgYesNo('A execução deste compatibilizador irá gerar uma demanda de revisão do cadastro de Rede de Atendimento. Deseja continuar ?')
	Return
EndIf


If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	dbGotop()	
	aRecSM0:=FWLoadSM0()	
	
	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI

	If Len( aRecnoSM0 ) == 0
		Aviso( cTitulo, STR0028, {"Ok"} ) //"Nao existe bancos a consultar"
		Return
	EndIf
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
	SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
	
	oLbx:SetArray( aRecnoSM0)
	oLbx:bLine := {|| {IIf(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
	aRecnoSM0[oLbx:nAt,2],;
	aRecnoSM0[oLbx:nAt,3],;
	aRecnoSM0[oLbx:nAt,4],;
	aRecnoSM0[oLbx:nAt,5],;
	aRecnoSM0[oLbx:nAt,6],;
	aRecnoSM0[oLbx:nAt,7],;
	aRecnoSM0[oLbx:nAt,8],;
	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))}}

	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0029 SIZE 60,007 PIXEL OF oDlg ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
EndIf

Return

/*
Crio o help de campo do campo bau_forpag
*/
Static Function FSAtuHlp()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

aAdd(aHlpPor, 'Forma que sera efetuado')
aAdd(aHlpPor, 'o pagamento da RDA.')
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBAU_CALIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )

Return('HELP : Help de campos atualizado.' + CHR(13) + CHR(10))

/*
Atualizo o cadastro da rede de atendimento de acordo com o parmametro mv_plsmpag e campo matricula do funcionario
*/
Static Function PlsAtuBAU()
Local nParMV := GetNewPar('MV_PLSMPAG',1)

dbSelectArea("BAU")
BAU->(dbGoTop())

While !BAU->(Eof())

	BAU->(RecLock("BAU",.F.))
	If Empty(BAU->BAU_MATFUN)
		BAU->BAU_FORPAG := Iif( nParMV == 1,'1','2' )
	Else
		BAU->BAU_FORPAG := '3'
	EndIf
	BAU->(msUnLock())
	BAU->(ConfirmSX8())
	BAU->(dbSkip())

EndDo

BAU->(dbCloseArea())

Return( 'Atualizado o cadastro de Rede de atendimento.' + CHR(13) + CHR(10))

/*
Realiza ajusta no gatilho do campo bau_calimp
*/
Static Function PlsAtuSx7()
Local cTexto := 'IIF(M->BAU_CALIMP == "2" .Or. M->BAU_TIPPE=="J", "1", "0")'

dbSelectArea("SX7")
SX7->(dbSetOrder(1))
If SX7->(msSeek("BAU_CALIMP001")) .And. AllTrim(SX7->X7_REGRA) <> AllTrim(cTexto)
	SX7->(RecLock("SX7",.F.))
	SX7->X7_REGRA := cTexto
	SX7->(msUnLock())
EndIf

Return 'Atualizaco o gatilho do campo BAU_CALIMP  sequencia 001.'            