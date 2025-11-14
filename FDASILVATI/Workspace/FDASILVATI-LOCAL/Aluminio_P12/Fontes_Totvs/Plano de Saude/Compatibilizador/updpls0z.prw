#INCLUDE "protheus.ch"
#DEFINE X3_NAOUSADO	  '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO 	  '€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV 	  'Ã'
#DEFINE X3_NAORESERV 'þÀ'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSCZ  ³ Autor ³ TOTVS S/A             ³ Data ³01/12/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao de dicionario de dados referente ao portal pls  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLS0Z()
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0   := {}
Local lOpen       := .F.
Private nModulo   := 33 // SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd  := NIL
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS0Z"
Private cFnc      := "00000031695/2011"
Private cRef      := "UpLoad de Arquivo XML pelo Portal"
Set Dele On

aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")
aadd(aSays,"e demais ajustes referentes a FNC:" + cFnc)
aadd(aSays,"Referência: " + cRef)
aadd(aSays,"Atenção: efetuar backup dos dicionários e do banco de dados previamente ")

aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons,, 230 )

If  nOpca == 1
	If  Aviso("Compatibilizador","Deseja confirmar o processamento do compatibilizador ?",{"Sim","Não"}) == 1
		Processa({||UpdEmp(aRecnoSM0,lOpen)},"Processando","Aguarde , processando preparação dos arquivos",.F.)
	Endif
Endif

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
Local cTexto  := ""
Local cFile   := ""
Local cMask   := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno  := 0
Local nI      := 0
Local nX      := 0
Local cCodigo := ""

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")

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
		nModulo := 33
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa: " + aRecnoSM0[nI][2]+CHR(13)+CHR(10)		
		ProcRegua(8)		

		Begin Transaction
		
		IncProc("Atualizando dicionário de tabelas...")
		cTexto += PlsAtuSX2()		
		IncProc("Atualizando dicionário de tabelas...")
		cTexto += PlsAtuSIX()		
		IncProc("Atualizando dicionário de campos...")
		cTexto += PlsAtuSX3()
		IncProc("Atualizando menu do portal...")
		cTexto += PlsMnuPor()
		
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)

			IncProc("Atualização concluída." +"["+aArqUpd[nx]+"]")

			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf

			X31UpdTable(aArqUpd[nx])

			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " + aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela." ,{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " +aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf

			dbSelectArea(aArqUpd[nx])

		Next nX
		
		RpcClearEnv()

		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf

	Next nI
	
	If lOpen
		
		cTexto := "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
		
		If !lSel
			cTexto += "Não foram selecionadas nenhuma empresa para Atualização"
		Endif

		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE "   FNC: "+" ["+cFnc+"]"+ "   Referência: "  From 3,0 to 340,417 PIXEL
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
	
EndIf

Return(Nil)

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
	Aviso( "Compatibilizador de Dicionários x Banco de dados","Atenção: Não foi possível abrir o arquivo de empresas!", { "Ok" }, 2 )
EndIf

Return( lOpen )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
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
Local cVar    := Nil
Local oDlg    := Nil
Local cTitulo := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark   := .F.
Local oOk     := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo     := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk    := Nil
Local bCode   := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},"Atualizando estruturas. Aguarde...","Atenção!",.F.)}
Local nI      :=0
Local aRecSM0 :={}

Private lChk     := .F.
Private oLbx := Nil

If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()	
	aRecSM0:=FWLoadSM0()	
	
	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI

	If Len( aRecnoSM0 ) == 0
		Aviso( cTitulo, "Não existe bancos a consultar", {"Ok"} )
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ","Grupo Emp","Descrição","Código","Empresa","Unidade","Filial","Descrição","Recno";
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
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ;
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER

Endif

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSXI ºAutor  ³Microsiga           º Data ³ 01/12/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza arquivo de indices                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPLS                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PlsAtuSIX()
Local cTexto  := ''
Local lSix    := .F.
Local aSix    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local cAlias  := ''
Local lDelInd := .F.
aEstrut       := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

aAdd(aSIX,{	'BXX',; // INDICE
'1',; // ORDEM
'BXX_FILIAL + BXX_CODINT + BXX_CODUSR + BXX_ARQIN',; // CHAVE
"Ope. de Movto + Usuario",;	 // DESCRICAO
"",; // DESCSPA
"",; // DESCENG
'S',; // PROPRI
'',; // F3
'',; // NICKNAME
'S'})

ProcRegua(Len(aSIX))
dbSelectArea("SIX")
SIX->(DbSetOrder(1))
cTexto += "Indices atualizados: "+CHR(13)+CHR(10)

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
				cTexto += +CHR(13)+CHR(10)+( "Alias - "+cAlias )+CHR(13)+CHR(10)

			EndIf
			
			For j:=1 To Len(aSIX[i])

				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf

			Next j

			dbCommit()
			MsUnLock()			
			cTexto  += ("Índice " + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))

			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif

		Else
			MsUnLock()
		Endif

		IncProc("Atualizando dicionário de indices...")

	EndIf

Next i

Return(cTexto+CHR(13)+CHR(10))

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSX2 ºAutor  | TOTVS S/A          º Data ³ 01/12/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza arquivo de tabelas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPLS                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()
LOCAL cPath
LOCAL aSX2    := {}
LOCAL aEstrut := {}
LOCAL i       := 0
LOCAL j       := 0
LOCAL lSX2	  := .F.
LOCAL cTexto  := ''
LOCAL cAlias  := ''

aEstrut := { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

DbSelectarea("SX2")
SX2->( DbSetOrder(1) )
SX2->( MsSeek("BAU") )
cPath := SX2->X2_PATH

aAdd(aSX2,{	"BXX",;								// Chave
cPath,;								// Path
"BXX"+Substr(RetSqlName("BA1"),4),;// Arquivo
"Filial + Ope + Usr + Arq. IN",; 				// Nome Portugues
"",;				// Nome Espanhol
"",;				// nome ingles
"",;								// Rotina
"C",;								// Modo
"E",;								// ModoUn
"E",;								// ModoEmp
0,;									// Delet
"",;								// TTS
"BXX_FILIAL + BXX_CODINT + BXX_CODUSR + BXX_ARQIN",;// Unico
"N",;								// PYME
33})								// Modulo

ProcRegua(Len(aSX2))
SX2->(DbSetOrder(1))

For i:= 1 To Len(aSX2)

	If !Empty(aSX2[i][1])

		If !MsSeek(aSX2[i,1])
			RecLock("SX2",.T.)
		Else
			RecLock("SX2",.F.)
		EndIf

		lSX2 := .T.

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
		IncProc("Atualizando arquivo: "+aSX2[i,1])
		ProcessMessage()

	EndIf

Next i

If lSX2
	cTexto := "As seguintes tabelas foram criadas/alteradas no SX2 : " +CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSX3 ºAutor  | TOTVS S/A          º Data ³ 01/12/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza arquivo de campos                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPLS                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()
Local aSX3           := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := "SX3 - Dicionário de Campos" + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)
Local cAlias         := ""
Local cSeq			 := ""

cSeq := "ZZ"
SX3->(dbSetOrder(1))
SX3->(MsSeek("B04"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B04"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf

aAdd(aSX3,{	'BXX',; // X3_ARQUIVO
'01',; // X3_ORDEM
'BXX_FILIAL',; // X3_CAMPO
'C',; // X3_TIPO
FWSizeFilial(),; // X3_TAMANHO
0,; // X3_DECIMAL
'Filial',; // X3_TITULO
'',; // X3_TITSPA
'',; // X3_TITENG
'Filial',; // X3_DESCRIC
'',; // X3_DESCSPA
'',; // X3_DESCENG
'@!',; // X3_PICTURE
'',; // X3_VALID
X3_NAOUSADO,; // X3_USADO
'',; // X3_RELACAO
'',; // X3_F3
1,;	// X3_NIVEL
X3_NAORESERV,; // X3_RESERV
'',; // X3_CHECK
'',; // X3_TRIGGER
'',; // X3_PROPRI
'',; // X3_BROWSE
'',; // X3_VISUAL
'',; // X3_CONTEXT
'',; // X3_OBRIGAT
'',; // X3_VLDUSER
'',; // X3_CBOX
'',; // X3_CBOXSPA
'',; // X3_CBOXENG
'',; // X3_PICTVAR
'',; // X3_WHEN
'',; // X3_INIBRW
'',; // X3_GRPSXG
'',; // X3_FOLDER
'S',; // X3_PYME
'',; // X3_CONDSQL
'',; // X3_CHKSQL
'N',; // X3_IDXSRV
'N',; // X3_ORTOGRA
'N',; // X3_IDXFLD
'',; // X3_TELA
"Informe a filial correspondente        ",;
"                                       "})

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO
'02',;			// X3_ORDEM
'BXX_CODINT',;	// X3_CAMPO
'C',;			// X3_TIPO
4,;				// X3_TAMANHO
0,;				// X3_DECIMAL
'Operadora',;// X3_TITULO
'',;// X3_TITSPA
'',;// X3_TITENG
'Oper. Moviment',;// X3_DESCRIC
'',;// X3_DESCSPA
'',;// X3_DESCENG
'@R !.!!!',;	// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_NAORESERV,;	// X3_RESERV
'',;			// X3_CHECK
'',;			// X3_TRIGGER
'',;			// X3_PROPRI
'S',;			// X3_BROWSE
'V',;			// X3_VISUAL
'',;			// X3_CONTEXT
'',;			// X3_OBRIGAT
'',;			// X3_VLDUSER
'',;			// X3_CBOX
'',;			// X3_CBOXSPA
'',;			// X3_CBOXENG
'',;			// X3_PICTVAR
'',;			// X3_WHEN
'',;			// X3_INIBRW
'',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Operadora de Movimento	                ",;
"                                       "})

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO
'03',;			// X3_ORDEM
'BXX_DATMOV',;	// X3_CAMPO
'D',;			// X3_TIPO
8,;				// X3_TAMANHO
0,;				// X3_DECIMAL
'Dt. Moviment',;// X3_TITULO
'',;// X3_TITSPA
'',;// X3_TITENG
'Data da Movimen',;// X3_DESCRIC
'',;// X3_DESCSPA
'',;// X3_DESCENG
'@D',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'dDataBase',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_NAORESERV,;	// X3_RESERV
'',;			// X3_CHECK
'',;			// X3_TRIGGER
'',;			// X3_PROPRI
'S',;			// X3_BROWSE
'V',;			// X3_VISUAL
'',;			// X3_CONTEXT
'',;			// X3_OBRIGAT
'',;			// X3_VLDUSER
'',;			// X3_CBOX
'',;			// X3_CBOXSPA
'',;			// X3_CBOXENG
'',;			// X3_PICTVAR
'',;			// X3_WHEN
'',;			// X3_INIBRW
'',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Informe a Data da Movimentação         ",;
"                                       "})

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO
'04',;			// X3_ORDEM
'BXX_CODUSR',;	// X3_CAMPO
'C',;			// X3_TIPO
6,;				// X3_TAMANHO
0,;				// X3_DECIMAL
'Cod Usuario',;// X3_TITULO
'',;// X3_TITSPA
'',;// X3_TITENG
'Codigo do Usuario',;// X3_DESCRIC
'',;// X3_DESCSPA
'',;// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_NAORESERV,;	// X3_RESERV
'',;			// X3_CHECK
'',;			// X3_TRIGGER
'',;			// X3_PROPRI
'S',;			// X3_BROWSE
'V',;			// X3_VISUAL
'',;			// X3_CONTEXT
'',;			// X3_OBRIGAT
'',;			// X3_VLDUSER
'',;	// X3_CBOX
'',;			// X3_CBOXSPA
'',;			// X3_CBOXENG
'',;			// X3_PICTVAR
'',;			// X3_WHEN
'',;			// X3_INIBRW
'',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Informe o Usuario         				",;
"                                       "})

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO
'05',;			// X3_ORDEM
'BXX_ARQIN',;	// X3_CAMPO
'C',;			// X3_TIPO
200,;			// X3_TAMANHO
0,;				// X3_DECIMAL
'Arq. Entrada',;// X3_TITULO
'',;// X3_TITSPA
'',;// X3_TITENG
'Arquivo de Entrada',;// X3_DESCRIC
'',;// X3_DESCSPA
'',;// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_NAORESERV,;	// X3_RESERV
'',;			// X3_CHECK
'',;			// X3_TRIGGER
'',;			// X3_PROPRI
'S',;			// X3_BROWSE
'V',;			// X3_VISUAL
'',;			// X3_CONTEXT
'',;			// X3_OBRIGAT
'',;			// X3_VLDUSER
'',;	// X3_CBOX
'',;			// X3_CBOXSPA
'',;			// X3_CBOXENG
'',;			// X3_PICTVAR
'',;			// X3_WHEN
'',;			// X3_INIBRW
'',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Informe o arquivo de entrada			",;
"                                       "})

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO
'06',;			// X3_ORDEM
'BXX_ARQOUT',;	// X3_CAMPO
'C',;			// X3_TIPO
200,;			// X3_TAMANHO
0,;				// X3_DECIMAL
'Arq. Saida',;// X3_TITULO
'',;// X3_TITSPA
'',;// X3_TITENG
'Arquivo de Saida',;// X3_DESCRIC
'',;// X3_DESCSPA
'',;// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_NAORESERV,;	// X3_RESERV
'',;			// X3_CHECK
'',;			// X3_TRIGGER
'',;			// X3_PROPRI
'S',;			// X3_BROWSE
'V',;			// X3_VISUAL
'',;			// X3_CONTEXT
'',;			// X3_OBRIGAT
'',;			// X3_VLDUSER
'',;	// X3_CBOX
'',;			// X3_CBOXSPA
'',;			// X3_CBOXENG
'',;			// X3_PICTVAR
'',;			// X3_WHEN
'',;			// X3_INIBRW
'',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Informe o arquivo de saida",;
"                                       "})

aAdd(aSX3,{	'BXX',; 		// X3_ARQUIVO
'07',;			// X3_ORDEM
'BXX_STATUS',;	// X3_CAMPO
'C',;			// X3_TIPO
1,;			// X3_TAMANHO
0,;				// X3_DECIMAL
'Status',;// X3_TITULO
'',;// X3_TITSPA
'',;// X3_TITENG
'Status',;// X3_DESCRIC
'',;// X3_DESCSPA
'',;// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'"0"',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_NAORESERV,;	// X3_RESERV
'',;			// X3_CHECK
'',;			// X3_TRIGGER
'',;			// X3_PROPRI
'S',;			// X3_BROWSE
'V',;			// X3_VISUAL
'',;			// X3_CONTEXT
'',;			// X3_OBRIGAT
'',;			// X3_VLDUSER
'0=Não Processado;1=Processado',;	// X3_CBOX
'',;			// X3_CBOXSPA
'',;			// X3_CBOXENG
'',;			// X3_PICTVAR
'',;			// X3_WHEN
'',;			// X3_INIBRW
'',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Status do arquivo de Upload			",;
"                                       "})

ProcRegua( Len(aSX3) )
dBSelectArea("SX3")
SX3->( DbGoTop() )
SX3->( DbSetOrder(2) )
cCampos := ""

For i:= 1 To Len(aSX3)

	If !Empty(aSX3[i][1])
		
		lFound := SX3->( dbSeek(aSX3[i,3]) )
		
		If !lFound
			SX3->( RecLock("SX3",.T.) )
		Else
			SX3->( RecLock("SX3",.F.) )
		EndIf
		
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+' '
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		If !(Alltrim(aSX3[i,3]) $ "BGH_CODSEQ,BPI_CODSEQ,BFS_CODSEQ,BPI_SEQFIL,BF5_SEQFIL")
			cCampos += aSX3[i,3]+CHR(13)+CHR(10)
		Endif
		
		For j:=1 To Len(aSX3[i])
			
			// Nao troca a ordem do campo caso o campo ja exista. Para evitar de refazer a ordem se rodar o comp. mais de uma vez.
			If j == 2 .and. lFound
				loop
			Endif
			
			If j <= 42
				If aSX3[i,j] != NIL
					FieldPut(j ,aSX3[i,j])
				EndIf
			Else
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
		
		SX3->( dbCommit() )
		SX3->( MsUnLock() )
		IncProc("Atualizando Dicionário de Dados...")

	EndIf

next i

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10)
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ PlsMnuPor ³ Autor ³ TOTVS S/A             ³ Data ³01/12/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao do menu do portal PLS                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsMnuPor()
Local cLogTxt  := "Atualização de menu do portal" + Chr(13)+Chr(10)
Local cTitulo  := "Upload XML TISS"
Local cCodMnu  := ""
Local cCodPai  := ""
Local lCriaMnu := .T.

dbSelectArea("AI8")
AI8->(dbSetOrder(1))

If AI8->(dbSeek(xFilial("AI8")+"000008"))
	While !AI8->(Eof())
		
		If Empty(cCodPai) .And. AllTrim(AI8->AI8_TEXTO) == "Portal TISS"
			cCodPai := AI8->AI8_CODMNU
		EndIf

		If AllTrim(AI8->AI8_TEXTO) == AllTrim(cTitulo)
			lCriaMnu := .F.
			Exit
		EndIf

		AI8->(dbSkip())
	EndDo
EndIf

If lCriaMnu
                                     
	AI8->(dbGoBottom())
	cCodMnu := Soma1(AI8->AI8_CODMNU)
	AI8->(RecLock("AI8",.T.))
	AI8->AI8_FILIAL := xFilial("AI8")
	AI8->AI8_TEXTO  := cTitulo
	AI8->AI8_TEXTOE := cTitulo
	AI8->AI8_TEXTOS := cTitulo
	AI8->AI8_WEBSRV := "PLSXFUN"
	AI8->AI8_ROTINA := "W_PPLCHAIMP.APW"
	AI8->AI8_ORDEM  := 4
	AI8->AI8_INIAPV := 0
	AI8->AI8_APRVLV := 0
	AI8->AI8_CODMNU := cCodMnu
	AI8->AI8_PORTAL := "000008"
	AI8->AI8_CODPAI := cCodPai
	AI8->(msUnLock())
	cLogTxt += "Criado o menu: " + cTitulo + Chr(13)+Chr(10)

Else
	cLogTxt += "Menu " + cTitulo + " já cadastrado " + Chr(13)+Chr(10)
EndIf

Return cLogTxt