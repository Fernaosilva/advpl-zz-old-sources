#INCLUDE "protheus.ch"
#DEFINE X3_NAOUSADO 	'€€€€€€€€€€€€€€€'
#DEFINE X3_USADO 		'€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV 		'€€'
#DEFINE X3_OBRIGAT 		'€'
#DEFINE X3_NAOOBRIGAT 	'þÀ'

/*/ 
{ Protheus.doc } UPDPLBA8
Compatibilizador de dados

@author Totvs
@since 11/02/14
@version 1.0
/*/
User Function UPDPLBA8()
Local cTexto			:= ''
Local nOpca       	:= 0
Local aSays       	:= {}, aButtons := {}
Local aRecnoSM0 		:= {}
Local lOpen     		:= .F.
Private nModulo 		:= 33 // modulo SIGAHSP
Private cMessage
Private aArqUpd	  	:= {}
Private aREOPEN	  	:= {}
Private oMainWnd
Private cCadastro 	:= "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   	:= "UPDPLBA8"
Private cRef      	:= "Chamado.:(TPGT93)- Importação de tabela utilizando layout MILE"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")
aadd(aSays,"   Referência: " + cRef)
aadd(aSays," ")
aadd(aSays, "Atenção: efetuar backup dos dicionários e do banco de dados previamente ") 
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
If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?", {"Sim","Não"}) == 1 
		Processa({||UpdEmp(aRecnoSM0,lOpen)},"Processando","Aguarde , processando preparação dos arquivos",.F.)
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/ 
{ Protheus.doc } ProcATU
Funcao de processamento da gravacao dos arquivos

@author Totvs
@since 11/02/14
@version 1.0
/*/
Static Function ProcATU(lEnd,aRecnoSM0,lOpen)
local cTexto		:= ''
Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""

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
		nModulo := 51 // modulo SIGAHSP
		lMsFinalAuto := .F.
		
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa: " + aRecnoSM0[nI][2]+CHR(13)+CHR(10) 
		                      		
		ProcRegua(8)
		
		Begin Transaction
		
			IncProc("Atualizando dicionário de índices...")
			
			// Atualiza SX2
    		cTexto += FSAtuSX2(cTexto)

			// Atualiza SX3
    		cTexto += FSAtuSX3(cTexto)
    		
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
				Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela." ,{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " +aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto := "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
		
		If !lSel
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE  "   Referência: "  From 3,0 to 340,417 PIXEL
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL 
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
EndIf

Return(Nil)

/*/
{ Protheus.doc } MyOpenSM0Ex
Efetua a abertura do SM0 exclusivo

@author Totvs
@since 11/02/14
@version 1.0
/*/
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
	Aviso( "Compatibilizador de Dicionários x Banco de dados", "Atenção: Não foi possível abrir o arquivo de empresas!", { "Ok" }, 2 ) 
EndIf

Return( lOpen )


/*/
{ Protheus.doc } UpdEmp
Trata Empresa. Verifica as Empresas para Atualizar

@author Totvs
@since 11/02/14
@version 1.0
/*/
static function  UpdEmp(aRecnoSM0,lOpen)
Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},"Atualizando estruturas. Aguarde...","Atenção!",.F.)}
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
		Aviso( cTitulo, "Não existe bancos a consultar", {"Ok"} ) 
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ","Grupo Emp","Descrição","Código","Empresa","Unidade","Filial","Descrição","Recno" ;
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
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ;
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return

/*/
{ Protheus.doc } FSAtuSX2
Atualizacao de tabela SX2

@author Totvs
@since 11/02/14
@version 1.0
/*/
Static Function FSAtuSX2(cTexto)
LOCAL cPath	:= ''		
LOCAL aSX2	:= {}
LOCAL aEstrut	:= {}
LOCAL I		:= 0
LOCAL J		:= 0
LOCAL lSX2	:= .F.
LOCAL cAlias	:= ''

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
            "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
            "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea("SX2")

SX2->(dbSetOrder(1))
SX2->(dbGoTop())

cPath := SX2->X2_PATH
cEmpr := Substr(SX2->X2_ARQUIVO,4)

//
// Tabela BF8
//
aAdd( aSX2,{	'BF8',; //X2_CHAVE
				cPath,; //X2_PATH
				'BF8'+cEmpr,; //X2_ARQUIVO
				NIL,; //X2_NOME
				NIL,; //X2_NOMESPA
				NIL,; //X2_NOMEENG
				NIL,; //X2_DELET
				NIL,; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				NIL,; //X2_PYME
				'BF8_FILIAL+BF8_CODINT+BF8_CODIGO+BF8_CODPAD',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				NIL} ) //X2_MODULO

//
// Tabela BA8
//
aAdd( aSX2,{	'BA8',; //X2_CHAVE
				cPath,; //X2_PATH
				'BA8'+cEmpr,; //X2_ARQUIVO
				NIL,; //X2_NOME
				NIL,; //X2_NOMESPA
				NIL,; //X2_NOMEENG
				NIL,; //X2_DELET
				NIL,; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				NIL,; //X2_PYME
				'BA8_FILIAL+BA8_CODTAB+BA8_CDPADP+BA8_CODPRO+BA8_CODPAD+BA8_NIVEL',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				NIL} ) //X2_MODULO

//
// Tabela BD4
//
aAdd( aSX2,{	'BD4',; //X2_CHAVE
				cPath,; //X2_PATH
				'BD4'+cEmpr,; //X2_ARQUIVO
				NIL,; //X2_NOME
				NIL,; //X2_NOMESPA
				NIL,; //X2_NOMEENG
				NIL,; //X2_DELET
				NIL,; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				NIL,; //X2_PYME
				'BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+BD4_CODPRO+BD4_CODIGO+DTOS(BD4_VIGINI)',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				NIL} ) //X2_MODULO


//
// Tabela BDY
//
aAdd( aSX2,{	'BDY',; //X2_CHAVE
				cPath,; //X2_PATH
				'BDY'+cEmpr,; //X2_ARQUIVO
				NIL,; //X2_NOME
				NIL,; //X2_NOMESPA
				NIL,; //X2_NOMEENG
				NIL,; //X2_DELET
				NIL,; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				NIL,; //X2_PYME
				'BDY_FILIAL+BDY_CODTAB+BDY_CDPADP+BDY_CODPRO+BDY_CDTBPD+BDY_CDPRO',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				NIL} ) //X2_MODULO



dbSelectArea( "SX2" )
dbSetOrder( 1 )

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
	EndIf
Next i

if lSX2
	cTexto := "As seguintes tabelas foram criadas/alteradas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
endIf

Return (cTexto)

/*/
{ Protheus.doc } FSAtuSX3
Atualizacao de campos SX3

@author Totvs
@since 11/02/14
@version 1.0
/*/
Static Function FSAtuSX3(cTexto)
Local aSX3    	:= {}
Local ni      	:= 0
LOCAL cCampo		:= ""
Local nj      	:= 0
Local lSX3		:= .F.
Local cAlias  	:= ""   
Local aEstrut 	:= { 	"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   	"X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   	"X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   	"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   	"X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}


// Tabela BF8
if findFunction("PLBF8VLC")
	aAdd( aSX3, {;
		'BF8',; //X3_ARQUIVO
		Nil,; //X3_ORDEM
		'BF8_CODIGO',; //X3_CAMPO
		Nil,; //X3_TIPO
		Nil	,; //X3_TAMANHO
		Nil	,; //X3_DECIMAL
		Nil,; //X3_TITULO
		Nil	,; //X3_TITSPA
		Nil	,; //X3_TITENG
		Nil	,; //X3_DESCRIC
		Nil,; //X3_DESCSPA
		Nil	,; //X3_DESCENG
		Nil,; //X3_PICTURE
		Nil,; //X3_VALID
		Nil,; //X3_USADO
		'PLBF8VLC(M->BF8_CODINT)'	,; //X3_RELACAO
		Nil	,; //X3_F3
		Nil	,; //X3_NIVEL
		Nil	,; //X3_RESERV
		Nil	,; //X3_CHECK
		Nil	,; //X3_TRIGGER
		Nil	,; //X3_PROPRI
		Nil	,; //X3_BROWSE
		Nil	,; //X3_VISUAL
		Nil	,; //X3_CONTEXT
		Nil	,; //X3_OBRIGAT
		Nil	,; //X3_VLDUSER
		Nil	,; //X3_CBOX
		Nil	,; //X3_CBOXSPA
		Nil	,; //X3_CBOXENG
		Nil	,; //X3_PICTVAR
		Nil	,; //X3_WHEN
		Nil	,; //X3_INIBRW
		Nil,; //X3_GRPSXG
		Nil	,; //X3_FOLDER
		Nil	}) //X3_PYME
endIf
                   
                   
                   
aAdd( aSX3, {;
	'BA8',; //X3_ARQUIVO
	Nil,; //X3_ORDEM
	'BA8_CODTAB',; //X3_CAMPO
	Nil,; //X3_TIPO
	Nil	,; //X3_TAMANHO
	Nil	,; //X3_DECIMAL
	Nil,; //X3_TITULO
	Nil	,; //X3_TITSPA
	Nil	,; //X3_TITENG
	Nil	,; //X3_DESCRIC
	Nil,; //X3_DESCSPA
	Nil	,; //X3_DESCENG
	Nil,; //X3_PICTURE
	Nil,; //X3_VALID
	Nil,; //X3_USADO
	'BF8->(BF8_CODINT+BF8_CODIGO)'	,; //X3_RELACAO
	Nil	,; //X3_F3
	Nil	,; //X3_NIVEL
	Nil	,; //X3_RESERV
	Nil	,; //X3_CHECK
	Nil	,; //X3_TRIGGER
	Nil	,; //X3_PROPRI
	Nil	,; //X3_BROWSE
	Nil	,; //X3_VISUAL
	Nil	,; //X3_CONTEXT
	Nil	,; //X3_OBRIGAT
	Nil	,; //X3_VLDUSER
	Nil	,; //X3_CBOX
	Nil	,; //X3_CBOXSPA
	Nil	,; //X3_CBOXENG
	Nil	,; //X3_PICTVAR
	Nil	,; //X3_WHEN
	Nil	,; //X3_INIBRW
	Nil,; //X3_GRPSXG
	Nil	,; //X3_FOLDER
	Nil	}) //X3_PYME


aAdd( aSX3, {;
	'BA8',; //X3_ARQUIVO
	Nil,; //X3_ORDEM
	'BA8_CODPAD',; //X3_CAMPO
	Nil,; //X3_TIPO
	Nil	,; //X3_TAMANHO
	Nil	,; //X3_DECIMAL
	Nil,; //X3_TITULO
	Nil	,; //X3_TITSPA
	Nil	,; //X3_TITENG
	Nil	,; //X3_DESCRIC
	Nil,; //X3_DESCSPA
	Nil	,; //X3_DESCENG
	Nil,; //X3_PICTURE
	Nil,; //X3_VALID
	Nil,; //X3_USADO
	Nil	,; //X3_RELACAO
	Nil	,; //X3_F3
	Nil	,; //X3_NIVEL
	Nil	,; //X3_RESERV
	Nil	,; //X3_CHECK
	Nil	,; //X3_TRIGGER
	Nil	,; //X3_PROPRI
	Nil	,; //X3_BROWSE
	Nil	,; //X3_VISUAL
	Nil	,; //X3_CONTEXT
	Nil	,; //X3_OBRIGAT
	Nil	,; //X3_VLDUSER
	Nil	,; //X3_CBOX
	Nil	,; //X3_CBOXSPA
	Nil	,; //X3_CBOXENG
	Nil	,; //X3_PICTVAR
	''	,; //X3_WHEN
	Nil	,; //X3_INIBRW
	Nil,; //X3_GRPSXG
	Nil	,; //X3_FOLDER
	Nil	}) //X3_PYME

// Tabela BA8
if findFunction("PLBA8VLDP")
	aAdd( aSX3, {;
		'BA8',; //X3_ARQUIVO
		Nil,; //X3_ORDEM
		'BA8_CODPRO',; //X3_CAMPO
		Nil,; //X3_TIPO
		Nil	,; //X3_TAMANHO
		Nil	,; //X3_DECIMAL
		Nil,; //X3_TITULO
		Nil	,; //X3_TITSPA
		Nil	,; //X3_TITENG
		Nil	,; //X3_DESCRIC
		Nil,; //X3_DESCSPA
		Nil	,; //X3_DESCENG
		Nil,; //X3_PICTURE
		'PLBA8VLDP()',; //X3_VALID
		Nil,; //X3_USADO
		Nil	,; //X3_RELACAO
		Nil	,; //X3_F3
		Nil	,; //X3_NIVEL
		Nil	,; //X3_RESERV
		Nil	,; //X3_CHECK
		Nil	,; //X3_TRIGGER
		Nil	,; //X3_PROPRI
		Nil	,; //X3_BROWSE
		Nil	,; //X3_VISUAL
		Nil	,; //X3_CONTEXT
		Nil	,; //X3_OBRIGAT
		Nil	,; //X3_VLDUSER
		Nil	,; //X3_CBOX
		Nil	,; //X3_CBOXSPA
		Nil	,; //X3_CBOXENG
		Nil	,; //X3_PICTVAR
		Nil	,; //X3_WHEN
		Nil	,; //X3_INIBRW
		Nil,; //X3_GRPSXG
		Nil	,; //X3_FOLDER
		Nil	}) //X3_PYME
endIf

// Tabela BD4


aAdd( aSX3, {;
		'BD4',; //X3_ARQUIVO
		Nil,; //X3_ORDEM
		'BD4_UNIDAD',; //X3_CAMPO
		Nil,; //X3_TIPO
		Nil	,; //X3_TAMANHO
		Nil	,; //X3_DECIMAL
		Nil,; //X3_TITULO
		Nil	,; //X3_TITSPA
		Nil	,; //X3_TITENG
		Nil	,; //X3_DESCRIC
		Nil,; //X3_DESCSPA
		Nil	,; //X3_DESCENG
		Nil,; //X3_PICTURE
		Nil,; //X3_VALID
		Nil,; //X3_USADO
		Nil	,; //X3_RELACAO
		Nil	,; //X3_F3
		Nil	,; //X3_NIVEL
		Nil	,; //X3_RESERV
		Nil	,; //X3_CHECK
		Nil	,; //X3_TRIGGER
		Nil	,; //X3_PROPRI
		Nil	,; //X3_BROWSE
		Nil	,; //X3_VISUAL
		Nil	,; //X3_CONTEXT
		Nil	,; //X3_OBRIGAT
		Nil	,; //X3_VLDUSER
		Nil	,; //X3_CBOX
		Nil	,; //X3_CBOXSPA
		Nil	,; //X3_CBOXENG
		Nil	,; //X3_PICTVAR
		Nil	,; //X3_WHEN
		'Posicione("BD3",1,xFilial("BD3")+BD4->BD4_CODIGO,"BD3_UNIDAD")'	,; //X3_INIBRW
		Nil,; //X3_GRPSXG
		Nil	,; //X3_FOLDER
		Nil	}) //X3_PYME

aAdd( aSX3, {;
		'BD4',; //X3_ARQUIVO
		Nil,; //X3_ORDEM
		'BD4_DESCRI',; //X3_CAMPO
		Nil,; //X3_TIPO
		Nil	,; //X3_TAMANHO
		Nil	,; //X3_DECIMAL
		Nil,; //X3_TITULO
		Nil	,; //X3_TITSPA
		Nil	,; //X3_TITENG
		Nil	,; //X3_DESCRIC
		Nil,; //X3_DESCSPA
		Nil	,; //X3_DESCENG
		Nil,; //X3_PICTURE
		Nil,; //X3_VALID
		Nil,; //X3_USADO
		Nil	,; //X3_RELACAO
		Nil	,; //X3_F3
		Nil	,; //X3_NIVEL
		Nil	,; //X3_RESERV
		Nil	,; //X3_CHECK
		Nil	,; //X3_TRIGGER
		Nil	,; //X3_PROPRI
		Nil	,; //X3_BROWSE
		Nil	,; //X3_VISUAL
		Nil	,; //X3_CONTEXT
		Nil	,; //X3_OBRIGAT
		Nil	,; //X3_VLDUSER
		Nil	,; //X3_CBOX
		Nil	,; //X3_CBOXSPA
		Nil	,; //X3_CBOXENG
		Nil	,; //X3_PICTVAR
		Nil	,; //X3_WHEN
		'Posicione("BD3",1,xFilial("BD3")+BD4->BD4_CODIGO,"BD3_DESCRI")'	,; //X3_INIBRW
		Nil,; //X3_GRPSXG
		Nil	,; //X3_FOLDER
		Nil	}) //X3_PYME

aAdd( aSX3, {;
		'BD4',; //X3_ARQUIVO
		Nil,; //X3_ORDEM
		'BD4_CODTAB',; //X3_CAMPO
		Nil,; //X3_TIPO
		Nil	,; //X3_TAMANHO
		Nil	,; //X3_DECIMAL
		Nil,; //X3_TITULO
		Nil	,; //X3_TITSPA
		Nil	,; //X3_TITENG
		Nil	,; //X3_DESCRIC
		Nil,; //X3_DESCSPA
		Nil	,; //X3_DESCENG
		Nil,; //X3_PICTURE
		Nil,; //X3_VALID
		'€€€€€€€€€€€€€€ ',; //X3_USADO
		Nil	,; //X3_RELACAO
		Nil	,; //X3_F3
		Nil	,; //X3_NIVEL
		X3_RESERV	,; //X3_RESERV
		Nil	,; //X3_CHECK
		Nil	,; //X3_TRIGGER
		Nil	,; //X3_PROPRI
		Nil	,; //X3_BROWSE
		'V'	,; //X3_VISUAL
		Nil	,; //X3_CONTEXT
		Nil	,; //X3_OBRIGAT
		Nil	,; //X3_VLDUSER
		Nil	,; //X3_CBOX
		Nil	,; //X3_CBOXSPA
		Nil	,; //X3_CBOXENG
		Nil	,; //X3_PICTVAR
		Nil	,; //X3_WHEN
		Nil	,; //X3_INIBRW
		Nil,; //X3_GRPSXG
		Nil	,; //X3_FOLDER
		Nil	}) //X3_PYME

aAdd( aSX3, {;
		'BD4',; //X3_ARQUIVO
		Nil,; //X3_ORDEM
		'BD4_CDPADP',; //X3_CAMPO
		Nil,; //X3_TIPO
		Nil	,; //X3_TAMANHO
		Nil	,; //X3_DECIMAL
		Nil,; //X3_TITULO
		Nil	,; //X3_TITSPA
		Nil	,; //X3_TITENG
		Nil	,; //X3_DESCRIC
		Nil,; //X3_DESCSPA
		Nil	,; //X3_DESCENG
		Nil,; //X3_PICTURE
		Nil,; //X3_VALID
		X3_USADO,; //X3_USADO
		Nil	,; //X3_RELACAO
		Nil	,; //X3_F3
		Nil	,; //X3_NIVEL
		X3_RESERV	,; //X3_RESERV
		Nil	,; //X3_CHECK
		Nil	,; //X3_TRIGGER
		Nil	,; //X3_PROPRI
		Nil	,; //X3_BROWSE
		'V'	,; //X3_VISUAL
		Nil	,; //X3_CONTEXT
		Nil	,; //X3_OBRIGAT
		Nil	,; //X3_VLDUSER
		Nil	,; //X3_CBOX
		Nil	,; //X3_CBOXSPA
		Nil	,; //X3_CBOXENG
		Nil	,; //X3_PICTVAR
		Nil	,; //X3_WHEN
		Nil	,; //X3_INIBRW
		Nil,; //X3_GRPSXG
		Nil	,; //X3_FOLDER
		Nil	}) //X3_PYME

aAdd( aSX3, {;
		'BD4',; //X3_ARQUIVO
		Nil,; //X3_ORDEM
		'BD4_CODIGO',; //X3_CAMPO
		Nil,; //X3_TIPO
		Nil	,; //X3_TAMANHO
		Nil	,; //X3_DECIMAL
		Nil,; //X3_TITULO
		Nil	,; //X3_TITSPA
		Nil	,; //X3_TITENG
		Nil	,; //X3_DESCRIC
		Nil,; //X3_DESCSPA
		Nil	,; //X3_DESCENG
		Nil,; //X3_PICTURE
		Nil,; //X3_VALID
		Nil,; //X3_USADO
		Nil	,; //X3_RELACAO
		Nil	,; //X3_F3
		Nil	,; //X3_NIVEL
		Nil	,; //X3_RESERV
		Nil	,; //X3_CHECK
		Nil	,; //X3_TRIGGER
		Nil	,; //X3_PROPRI
		Nil	,; //X3_BROWSE
		Nil	,; //X3_VISUAL
		Nil	,; //X3_CONTEXT
		X3_OBRIGAT	,; //X3_OBRIGAT
		Nil	,; //X3_VLDUSER
		Nil	,; //X3_CBOX
		Nil	,; //X3_CBOXSPA
		Nil	,; //X3_CBOXENG
		Nil	,; //X3_PICTVAR
		Nil	,; //X3_WHEN
		Nil	,; //X3_INIBRW
		Nil,; //X3_GRPSXG
		Nil	,; //X3_FOLDER
		Nil	}) //X3_PYME

aAdd( aSX3, {;
		'BD4',; //X3_ARQUIVO
		Nil,; //X3_ORDEM
		'BD4_CODPRO',; //X3_CAMPO
		Nil,; //X3_TIPO
		Nil	,; //X3_TAMANHO
		Nil	,; //X3_DECIMAL
		Nil,; //X3_TITULO
		Nil	,; //X3_TITSPA
		Nil	,; //X3_TITENG
		Nil	,; //X3_DESCRIC
		Nil,; //X3_DESCSPA
		Nil	,; //X3_DESCENG
		'@!',; //X3_PICTURE
		Nil,; //X3_VALID
		X3_USADO,; //X3_USADO
		Nil	,; //X3_RELACAO
		Nil	,; //X3_F3
		Nil	,; //X3_NIVEL
		X3_RESERV	,; //X3_RESERV
		Nil	,; //X3_CHECK
		Nil	,; //X3_TRIGGER
		Nil	,; //X3_PROPRI
		Nil	,; //X3_BROWSE
		'V'	,; //X3_VISUAL
		Nil	,; //X3_CONTEXT
		Nil	,; //X3_OBRIGAT
		Nil	,; //X3_VLDUSER
		Nil	,; //X3_CBOX
		Nil	,; //X3_CBOXSPA
		Nil	,; //X3_CBOXENG
		Nil	,; //X3_PICTVAR
		Nil	,; //X3_WHEN
		Nil	,; //X3_INIBRW
		Nil,; //X3_GRPSXG
		Nil	,; //X3_FOLDER
		Nil	}) //X3_PYME



if findFunction("PLBA8VldVi")
	aAdd( aSX3, {;
		'BD4',; //X3_ARQUIVO
		Nil,; //X3_ORDEM
		'BD4_VIGINI',; //X3_CAMPO
		Nil,; //X3_TIPO
		Nil	,; //X3_TAMANHO
		Nil	,; //X3_DECIMAL
		Nil,; //X3_TITULO
		Nil	,; //X3_TITSPA
		Nil	,; //X3_TITENG
		Nil	,; //X3_DESCRIC
		Nil,; //X3_DESCSPA
		Nil	,; //X3_DESCENG
		Nil,; //X3_PICTURE
		'PLBA8VldVi(M->BD4_VIGINI,M->BD4_CODIGO,"I")',; //X3_VALID
		Nil,; //X3_USADO
		Nil	,; //X3_RELACAO
		Nil	,; //X3_F3
		Nil	,; //X3_NIVEL
		X3_RESERV	,; //X3_RESERV
		Nil	,; //X3_CHECK
		Nil	,; //X3_TRIGGER
		Nil	,; //X3_PROPRI
		'S'	,; //X3_BROWSE
		Nil	,; //X3_VISUAL
		Nil	,; //X3_CONTEXT
		X3_OBRIGAT,; //X3_OBRIGAT
		Nil	,; //X3_VLDUSER
		Nil	,; //X3_CBOX
		Nil	,; //X3_CBOXSPA
		Nil	,; //X3_CBOXENG
		Nil	,; //X3_PICTVAR
		Nil	,; //X3_WHEN
		Nil	,; //X3_INIBRW
		Nil,; //X3_GRPSXG
		Nil	,; //X3_FOLDER
		Nil	}) //X3_PYME

	aAdd( aSX3, {;
		'BD4',; //X3_ARQUIVO
		Nil,; //X3_ORDEM
		'BD4_VIGFIM',; //X3_CAMPO
		Nil,; //X3_TIPO
		Nil	,; //X3_TAMANHO
		Nil	,; //X3_DECIMAL
		Nil,; //X3_TITULO
		Nil	,; //X3_TITSPA
		Nil	,; //X3_TITENG
		Nil	,; //X3_DESCRIC
		Nil,; //X3_DESCSPA
		Nil	,; //X3_DESCENG
		Nil,; //X3_PICTURE
		'PLBA8VldVi(M->BD4_VIGFIM,M->BD4_CODIGO,"F")',; //X3_VALID
		Nil,; //X3_USADO
		Nil	,; //X3_RELACAO
		Nil	,; //X3_F3
		Nil	,; //X3_NIVEL
		Nil	,; //X3_RESERV
		Nil	,; //X3_CHECK
		Nil	,; //X3_TRIGGER
		Nil	,; //X3_PROPRI
		'S'	,; //X3_BROWSE
		Nil	,; //X3_VISUAL
		Nil	,; //X3_CONTEXT
		Nil	,; //X3_OBRIGAT
		Nil	,; //X3_VLDUSER
		Nil	,; //X3_CBOX
		Nil	,; //X3_CBOXSPA
		Nil	,; //X3_CBOXENG
		Nil	,; //X3_PICTVAR
		Nil	,; //X3_WHEN
		Nil	,; //X3_INIBRW
		Nil,; //X3_GRPSXG
		Nil	,; //X3_FOLDER
		Nil	}) //X3_PYME
endIf

aAdd( aSX3, {;
	'BDY',; //X3_ARQUIVO
	Nil,; //X3_ORDEM
	'BDY_DESCRI',; //X3_CAMPO
	Nil,; //X3_TIPO
	230	,; //X3_TAMANHO
	Nil	,; //X3_DECIMAL
	Nil,; //X3_TITULO
	Nil	,; //X3_TITSPA
	Nil	,; //X3_TITENG
	Nil	,; //X3_DESCRIC
	Nil,; //X3_DESCSPA
	Nil	,; //X3_DESCENG
	Nil,; //X3_PICTURE
	Nil,; //X3_VALID
	Nil,; //X3_USADO
	Nil	,; //X3_RELACAO
	Nil	,; //X3_F3
	Nil	,; //X3_NIVEL
	Nil	,; //X3_RESERV
	Nil	,; //X3_CHECK
	Nil	,; //X3_TRIGGER
	Nil	,; //X3_PROPRI
	Nil	,; //X3_BROWSE
	Nil	,; //X3_VISUAL
	Nil	,; //X3_CONTEXT
	Nil	,; //X3_OBRIGAT
	Nil	,; //X3_VLDUSER
	Nil	,; //X3_CBOX
	Nil	,; //X3_CBOXSPA
	Nil	,; //X3_CBOXENG
	Nil	,; //X3_PICTVAR
	Nil	,; //X3_WHEN
	'Posicione("BR8",1,xFilial("BR8")+BDY->(BDY_CDTBPD+BDY_CDPRO),"BR8_DESCRI")',; //X3_INIBRW
	Nil,; //X3_GRPSXG
	Nil	,; //X3_FOLDER
	Nil	}) //X3_PYME

aAdd( aSX3, {;
		'BDY',; //X3_ARQUIVO
		Nil,; //X3_ORDEM
		'BDY_CODTAB',; //X3_CAMPO
		Nil,; //X3_TIPO
		Nil	,; //X3_TAMANHO
		Nil	,; //X3_DECIMAL
		Nil,; //X3_TITULO
		Nil	,; //X3_TITSPA
		Nil	,; //X3_TITENG
		Nil	,; //X3_DESCRIC
		Nil,; //X3_DESCSPA
		Nil	,; //X3_DESCENG
		Nil,; //X3_PICTURE
		Nil,; //X3_VALID
		X3_USADO,; //X3_USADO
		Nil	,; //X3_RELACAO
		Nil	,; //X3_F3
		Nil	,; //X3_NIVEL
		X3_RESERV	,; //X3_RESERV
		Nil	,; //X3_CHECK
		Nil	,; //X3_TRIGGER
		Nil	,; //X3_PROPRI
		Nil	,; //X3_BROWSE
		'V'	,; //X3_VISUAL
		Nil	,; //X3_CONTEXT
		Nil	,; //X3_OBRIGAT
		Nil	,; //X3_VLDUSER
		Nil	,; //X3_CBOX
		Nil	,; //X3_CBOXSPA
		Nil	,; //X3_CBOXENG
		Nil	,; //X3_PICTVAR
		Nil	,; //X3_WHEN
		Nil	,; //X3_INIBRW
		Nil,; //X3_GRPSXG
		Nil	,; //X3_FOLDER
		Nil	}) //X3_PYME

aAdd( aSX3, {;
		'BDY',; //X3_ARQUIVO
		Nil,; //X3_ORDEM
		'BDY_CDPADP',; //X3_CAMPO
		Nil,; //X3_TIPO
		Nil	,; //X3_TAMANHO
		Nil	,; //X3_DECIMAL
		Nil,; //X3_TITULO
		Nil	,; //X3_TITSPA
		Nil	,; //X3_TITENG
		Nil	,; //X3_DESCRIC
		Nil,; //X3_DESCSPA
		Nil	,; //X3_DESCENG
		Nil,; //X3_PICTURE
		Nil,; //X3_VALID
		X3_USADO,; //X3_USADO
		Nil	,; //X3_RELACAO
		Nil	,; //X3_F3
		Nil	,; //X3_NIVEL
		X3_RESERV	,; //X3_RESERV
		Nil	,; //X3_CHECK
		Nil	,; //X3_TRIGGER
		Nil	,; //X3_PROPRI
		Nil	,; //X3_BROWSE
		'V'	,; //X3_VISUAL
		Nil	,; //X3_CONTEXT
		Nil	,; //X3_OBRIGAT
		Nil	,; //X3_VLDUSER
		Nil	,; //X3_CBOX
		Nil	,; //X3_CBOXSPA
		Nil	,; //X3_CBOXENG
		Nil	,; //X3_PICTVAR
		Nil	,; //X3_WHEN
		Nil	,; //X3_INIBRW
		Nil,; //X3_GRPSXG
		Nil	,; //X3_FOLDER
		Nil	}) //X3_PYME

aAdd( aSX3, {;
		'BDY',; //X3_ARQUIVO
		Nil,; //X3_ORDEM
		'BDY_CODPRO',; //X3_CAMPO
		Nil,; //X3_TIPO
		Nil	,; //X3_TAMANHO
		Nil	,; //X3_DECIMAL
		Nil,; //X3_TITULO
		Nil	,; //X3_TITSPA
		Nil	,; //X3_TITENG
		Nil	,; //X3_DESCRIC
		Nil,; //X3_DESCSPA
		Nil	,; //X3_DESCENG
		Nil,; //X3_PICTURE
		Nil,; //X3_VALID
		X3_USADO,; //X3_USADO
		Nil	,; //X3_RELACAO
		Nil	,; //X3_F3
		Nil	,; //X3_NIVEL
		X3_RESERV	,; //X3_RESERV
		Nil	,; //X3_CHECK
		Nil	,; //X3_TRIGGER
		Nil	,; //X3_PROPRI
		Nil	,; //X3_BROWSE
		'V'	,; //X3_VISUAL
		Nil	,; //X3_CONTEXT
		Nil	,; //X3_OBRIGAT
		Nil	,; //X3_VLDUSER
		Nil	,; //X3_CBOX
		Nil	,; //X3_CBOXSPA
		Nil	,; //X3_CBOXENG
		Nil	,; //X3_PICTVAR
		Nil	,; //X3_WHEN
		Nil	,; //X3_INIBRW
		Nil,; //X3_GRPSXG
		Nil	,; //X3_FOLDER
		Nil	}) //X3_PYME
					
ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")

cCampo := ""
	
For nI:= 1 To Len(aSX3)
		
	If !Empty(aSX3[nI][1])
		If !dbSeek(aSX3[nI,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf
		lSX3	:= .T.
		If !(aSX3[nI,1]$cAlias)
			cAlias += CHR(13)+CHR(10)+aSX3[nI,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		
		cCampo += aSX3[nI,3]+CHR(13)+CHR(10)
		
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...") 
	EndIf
next nI        

If lSX3                                                       
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) 
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampo
EndIf

Return(cTexto)