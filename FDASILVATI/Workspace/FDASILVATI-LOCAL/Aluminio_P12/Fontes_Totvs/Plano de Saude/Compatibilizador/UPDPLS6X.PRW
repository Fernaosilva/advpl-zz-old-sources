#INCLUDE "UPDPLS6X.ch"
#INCLUDE "protheus.ch"
#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV '€€'
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'þÀ'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS6X()³ Autor ³ Microsiga             ³ Data ³ 11.05.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas do GH    				            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Planos de Saúde                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLS6X()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.
Private nModulo 	:= 33 // modulo SIGAHSP
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd
Private cCadastro := STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS6X"
Private cFnc      := "00000033087/2011"
Private cRef      := STR0002 //"Faturamento Patrocinado"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0003) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0004) //"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0005 + cRef) //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0006)  //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
	If  Aviso(STR0007, STR0008, {STR0009,STR0010}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0011,STR0012,.F.) //"Processando"###"Aguarde , processando preparação dos arquivos"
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
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= STR0013 //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""


// Insere os helps da rotina
U24PutHelp()

ProcRegua(1)
IncProc(STR0014)  //"Verificando integridade dos dicionários...."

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
		cTexto += STR0015 + aRecnoSM0[nI][2]+CHR(13)+CHR(10)  //"Empresa: "
		                      
		// Verifica a Existencia de Tabelas Pre-Requisitos.
		
		ProcRegua(8)
		
		Begin Transaction
		
			IncProc(STR0016)  //"Atualizando dicionário de tabelas..."
		                   
			// Atualiza SX3
			cTexto += PLSAtuSX2()
					
			IncProc(STR0017) //"Atualizando dicionário de campos..."
			// Atualiza SX3
			cTexto += PlsAtuSX3()
	
			IncProc(STR0018) //"Atualizando dicionário de índices..."
			// Atualiza SIX
    		cTexto += PlsAtuSIX()
        
	        IncProc(STR0019) //"Atualizando dicionário de consultas padrões..."
			// Atualiza SXB
		    cTexto += PLSAtuSXB()		
	
			IncProc(STR0020) //"Atualizando dicionário de gatilhos..."
	    	// Atualiza SX7
		    cTexto += PLSAtuSX7()
		    
			// Atualiza SX3
			PLAtuBJ2()
                        
			// Cria os lancamentos de faturamento.
			PLSCRIABFQ()                          
			
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0021 +"["+aArqUpd[nx]+"]") //"Atualização concluída."
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0022,STR0023+ aArqUpd[nx] + STR0024 ,{STR0025},2) //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cTexto += STR0026 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto := STR0027 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao "
		
		If !lSel
			cTexto+= STR0028 //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE "   FNC: "+" ["+cFnc+"]"+ STR0005  From 3,0 to 340,417 PIXEL //"   Referência: "
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL 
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
	Aviso( STR0001, STR0029, { "Ok" }, 2 )  //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: Não foi possível abrir o arquivo de empresas!"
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
Local cTitulo  := STR0030 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0031,STR0167,.F.)} //"Atualizando estruturas. Aguarde..." //"Atenção!"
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
		Aviso( cTitulo, STR0032, {"Ok"} )  //"Não existe bancos a consultar"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ",STR0033,STR0034,STR0035,STR0036,STR0037,STR0038,STR0034,"Recno" ; //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"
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
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0039 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDPLS05  ºAutor  ³Microsiga           º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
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
Local cTexto         := STR0040 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10) //"SX3 - Dicionário de Campos"
Local cAlias         := ""

SX3->( DbSetOrder(2) )

aAdd(aSX3,{	'B1F',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B1F_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0041,;			// X3_TITULO //'Filial'
			STR0041,;			// X3_TITSPA //'Filial'
			STR0041,;			// X3_TITENG //'Filial'
			STR0042,;			// X3_DESCRIC //'Filial do Sistema'
			STR0042,;			// X3_DESCSPA //'Filial do Sistema'
			STR0042,;			// X3_DESCENG //'Filial do Sistema'
			'@!',;			// X3_PICTURE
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
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA



aAdd(aSX3,{	'B1F',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B1F_CODIGO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0043,;			// X3_TITULO //'Codigo Plano'
			STR0043,;			// X3_TITSPA //'Codigo Plano'
			STR0043,;			// X3_TITENG //'Codigo Plano'
			STR0043,;			// X3_DESCRIC //'Codigo Plano'
			STR0043,;			// X3_DESCSPA //'Codigo Plano'
			STR0043,;			// X3_DESCENG //'Codigo Plano'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1F',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B1F_VERSAO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0044,;			// X3_TITULO //'Versao Prod.'
			STR0044,;			// X3_TITSPA //'Versao Prod.'
			STR0044,;			// X3_TITENG //'Versao Prod.'
			STR0044,;			// X3_DESCRIC //'Versao Prod.'
			STR0044,;			// X3_DESCSPA //'Versao Prod.'
			STR0044,;			// X3_DESCENG //'Versao Prod.'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1F',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B1F_CODFOR',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0045,;			// X3_TITULO //'Forma Cobr.'
			STR0045,;			// X3_TITSPA //'Forma Cobr.'
			STR0045,;			// X3_TITENG //'Forma Cobr.'
			STR0046,;			// X3_DESCRIC //'Modalidade de Cobranca'
			STR0046,;			// X3_DESCSPA //'Modalidade de Cobranca'
			STR0046,;			// X3_DESCENG //'Modalidade de Cobranca'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodFor',;			// X3_RELACAO
			'B26PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1F',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B1F_CODFAI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0047,;			// X3_TITULO //'Codigo Faixa'
			STR0047,;			// X3_TITSPA //'Codigo Faixa'
			STR0047,;			// X3_TITENG //'Codigo Faixa'
			STR0047,;			// X3_DESCRIC //'Codigo Faixa'
			STR0047,;			// X3_DESCSPA //'Codigo Faixa'
			STR0047,;			// X3_DESCENG //'Codigo Faixa'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Type("oBrwB1A")=="O",oBrwB1A:FieldGet("B1A_CODFAI"),"001")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1F',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B1F_CODQTD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0048,;			// X3_TITULO //'Sequencia'
			STR0048,;			// X3_TITSPA //'Sequencia'
			STR0048,;			// X3_TITENG //'Sequencia'
			STR0048,;			// X3_DESCRIC //'Sequencia'
			STR0048,;			// X3_DESCSPA //'Sequencia'
			STR0048,;			// X3_DESCENG //'Sequencia'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'PLSINCRE("B1F_CODQTD")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1F',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B1F_QTDINI',;			// X3_CAMPO
			'N',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0049,;			// X3_TITULO //'Qtd Inicial'
			STR0049,;			// X3_TITSPA //'Qtd Inicial'
			STR0049,;			// X3_TITENG //'Qtd Inicial'
			STR0050,;			// X3_DESCRIC //'Quantidade Inicial'
			STR0050,;			// X3_DESCSPA //'Quantidade Inicial'
			STR0050,;			// X3_DESCENG //'Quantidade Inicial'
			'@E 9,999',;			// X3_PICTURE
			'PlVerFSal("B1F_QTDINI","B1F_QTDFIN",1,OBrwB1F:aHeader,OBrwB1F:aCols)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þA',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0168,; //"Indica a quantidade mínima "
			STR0169}) //"da faixa."



aAdd(aSX3,{	'B1F',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B1F_QTDFIN',;			// X3_CAMPO
			'N',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0051,;			// X3_TITULO //'Qtd Final'
			STR0051,;			// X3_TITSPA //'Qtd Final'
			STR0051,;			// X3_TITENG //'Qtd Final'
			STR0052,;			// X3_DESCRIC //'Quantidade Fin'
			STR0052,;			// X3_DESCSPA //'Quantidade Fin'
			STR0052,;			// X3_DESCENG //'Quantidade Fin'
			'@E 9,999',;			// X3_PICTURE
			'PlVerFSal("B1F_QTDINI","B1F_QTDFIN",2,OBrwB1F:aHeader,OBrwB1F:aCols)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0170,; //"Indica a quantidade máxima "
			STR0169}) //"da faixa."



aAdd(aSX3,{	'B1F',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B1F_VALOR',;			// X3_CAMPO
			'N',;			// X3_TIPO
			15,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0053,;			// X3_TITULO //'Valor'
			STR0053,;			// X3_TITSPA //'Valor'
			STR0053,;			// X3_TITENG //'Valor'
			STR0054,;			// X3_DESCRIC //'Valor da Faixa'
	  		STR0054,;			// X3_DESCSPA //'Valor da Faixa'
			STR0054,;			// X3_DESCENG //'Valor da Faixa'
			'@E 999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0171}) //"Indica o valor da faixa."



aAdd(aSX3,{	'B1F',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'B1F_AUTOMA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0055,;			// X3_TITULO //'Automatico'
			STR0055,;			// X3_TITSPA //'Automatico'
			STR0055,;			// X3_TITENG //'Automatico'
			STR0056,;			// X3_DESCRIC //'Gerado Automaticamente ?'
			STR0056,;			// X3_DESCSPA //'Gerado Automaticamente ?'
			STR0056,;			// X3_DESCENG //'Gerado Automaticamente ?'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0057,;			// X3_CBOX //'1=Automatico;0=Informado Manualmente'
			STR0057,;			// X3_CBOXSPA //'1=Automatico;0=Informado Manualmente'
			STR0057,;			// X3_CBOXENG //'1=Automatico;0=Informado Manualmente'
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1F',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'B1F_FAIFAM',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0058,;			// X3_TITULO //'Fx. Familiar'
			STR0058,;			// X3_TITSPA //'Fx. Familiar'
			STR0058,;			// X3_TITENG //'Fx. Familiar'
			STR0059,;			// X3_DESCRIC //'Faixa define Cobr. Famili'
			STR0059,;			// X3_DESCSPA //'Faixa define Cobr. Famili'
			STR0059,;			// X3_DESCENG //'Faixa define Cobr. Famili'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'(BJ1->(DbSeek(xFilial() + cCodFor)), If(BJ1->BJ1_FAIFAM = "1", "1", "0"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0060,;			// X3_CBOX //'1=Sim;0=Nao'
			STR0060,;			// X3_CBOXSPA //'1=Sim;0=Nao'
			STR0060,;			// X3_CBOXENG //'1=Sim;0=Nao'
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
			'',;			//X3_AGRUP
			STR0172}) //"Indica se é ou não uma faixa familiar"

aAdd(aSX3,{	'B1F',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'B1F_VLRANT',;			// X3_CAMPO
			'N',;			// X3_TIPO
			15,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0061,;			// X3_TITULO //'Vlr.Antigo'
			STR0061,;			// X3_TITSPA //'Vlr.Antigo'
			STR0061,;			// X3_TITENG //'Vlr.Antigo'
			STR0062,;			// X3_DESCRIC //'Valor Antigo'
			STR0062,;			// X3_DESCSPA //'Valor Antigo'
			STR0062,;			// X3_DESCENG //'Valor Antigo'
			'@E 999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1F',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'B1F_ANOMES',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0063,;			// X3_TITULO //'Ano/Mes'
			STR0063,;			// X3_TITSPA //'Ano/Mes'
			STR0063,;			// X3_TITENG //'Ano/Mes'
			STR0063,;			// X3_DESCRIC //'Ano/Mes'
			STR0063,;			// X3_DESCSPA //'Ano/Mes'
			STR0063,;			// X3_DESCENG //'Ano/Mes'
			'@R !!!!/!!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B1G_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0041,;			// X3_TITULO //'Filial'
			STR0041,;			// X3_TITSPA //'Filial'
			STR0041,;			// X3_TITENG //'Filial'
			STR0042,;			// X3_DESCRIC //'Filial do Sistema'
			STR0042,;			// X3_DESCSPA //'Filial do Sistema'
			STR0042,;			// X3_DESCENG //'Filial do Sistema'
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
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B1G_CODIGO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0064,;			// X3_TITULO //'Codigo'
			STR0064,;			// X3_TITSPA //'Codigo'
			STR0064,;			// X3_TITENG //'Codigo'
			STR0065,;			// X3_DESCRIC //'Cod.Operadora+Cod.Empresa'
			STR0065,;			// X3_DESCSPA //'Cod.Operadora+Cod.Empresa'
			STR0065,;			// X3_DESCENG //'Cod.Operadora+Cod.Empresa'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA


aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B1G_NUMCON',;			// X3_CAMPO
			'C',;			// X3_TIPO
			12,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0066,;			// X3_TITULO //'Num.Contrato'
			STR0066,;			// X3_TITSPA //'Num.Contrato'
			STR0066,;			// X3_TITENG //'Num.Contrato'
			STR0067,;			// X3_DESCRIC //'Numero Contrato'
			STR0067,;			// X3_DESCSPA //'Numero Contrato'
			STR0067,;			// X3_DESCENG //'Numero Contrato'
			'@!',;			// X3_PICTURE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B1G_VERCON',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0068,;			// X3_TITULO //'Versao'
			STR0068,;			// X3_TITSPA //'Versao'
			STR0068,;			// X3_TITENG //'Versao'
			STR0068,;			// X3_DESCRIC //'Versao'
			STR0068,;			// X3_DESCSPA //'Versao'
			STR0068,;			// X3_DESCENG //'Versao'
			'@!',;			// X3_PICTURE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B1G_CODPRO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0043,;			// X3_TITULO //'Codigo Plano'
			STR0043,;			// X3_TITSPA //'Codigo Plano'
			STR0043,;			// X3_TITENG //'Codigo Plano'
			STR0043,;			// X3_DESCRIC //'Codigo Plano'
			STR0043,;			// X3_DESCSPA //'Codigo Plano'
			STR0043,;			// X3_DESCENG //'Codigo Plano'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodProSel',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B1G_VERPRO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0044,;			// X3_TITULO //'Versao Prod.'
			STR0044,;			// X3_TITSPA //'Versao Prod.'
			STR0044,;			// X3_TITENG //'Versao Prod.'
			STR0044,;			// X3_DESCRIC //'Versao Prod.'
			STR0044,;			// X3_DESCSPA //'Versao Prod.'
			STR0044,;			// X3_DESCENG //'Versao Prod.'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cVersaoSel',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA

aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B1G_SUBCON',;			// X3_CAMPO
			'C',;			// X3_TIPO
			9,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0069,;			// X3_TITULO //'Sub-contrato'
			STR0069,;			// X3_TITSPA //'Sub-contrato'
			STR0069,;			// X3_TITENG //'Sub-contrato'
			STR0069,;			// X3_DESCRIC //'Sub-contrato'
			STR0069,;			// X3_DESCSPA //'Sub-contrato'
			STR0069,;			// X3_DESCENG //'Sub-contrato'
			'@!',;			// X3_PICTURE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B1G_VERSUB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0070,;			// X3_TITULO //'Versao Sub.'
			STR0070,;			// X3_TITSPA //'Versao Sub.'
			STR0070,;			// X3_TITENG //'Versao Sub.'
			STR0071,;			// X3_DESCRIC //'Versao Sub-contrato'
			STR0071,;			// X3_DESCSPA //'Versao Sub-contrato'
			STR0071,;			// X3_DESCENG //'Versao Sub-contrato'
			'@!',;			// X3_PICTURE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B1G_CODFOR',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0045,;			// X3_TITULO //'Forma Cobr.'
			STR0045,;			// X3_TITSPA //'Forma Cobr.'
			STR0045,;			// X3_TITENG //'Forma Cobr.'
			STR0046,;			// X3_DESCRIC //'Modalidade de Cobranca'
			STR0046,;			// X3_DESCSPA //'Modalidade de Cobranca'
			STR0046,;			// X3_DESCENG //'Modalidade de Cobranca'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodFor',;		// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'B1G_CODFAI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0047,;			// X3_TITULO //'Codigo Faixa'
			STR0047,;			// X3_TITSPA
			STR0047,;			// X3_TITENG
			STR0047,;			// X3_DESCRIC
			STR0047,;			// X3_DESCSPA
			STR0047,;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Type("oBrwB1B")=="O",oBrwB1B:FieldGet("B1B_CODFAI"),"001")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'B1G_CODSEQ',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0048,;			// X3_TITULO //'Sequencia'
			STR0048,;			// X3_TITSPA //'Sequencia'
			STR0048,;			// X3_TITENG //'Sequencia'
			STR0048,;			// X3_DESCRIC //'Sequencia'
			STR0048,;			// X3_DESCSPA //'Sequencia'
			STR0048,;			// X3_DESCENG //'Sequencia'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'PLSINCRE("B1G_CODSEQ")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'B1G_QTDINI',;			// X3_CAMPO
			'N',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0072,;			// X3_TITULO //'Qtd.Inicial'
			STR0072,;			// X3_TITSPA //'Qtd.Inicial'
			STR0072,;			// X3_TITENG //'Qtd.Inicial'
			STR0050,;			// X3_DESCRIC //'Quantidade Inicial'
			STR0050,;			// X3_DESCSPA //'Quantidade Inicial'
			STR0050,;			// X3_DESCENG //'Quantidade Inicial'
			'@E 9,999',;			// X3_PICTURE
			'PlVerFSal("B1G_QTDINI","B1G_QTDFIN",1,OBrwB1G:aHeader,OBrwB1G:aCols)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0168,; //"Indica a quantidade mínima "
			STR0169}) //"da faixa."



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'B1G_QTDFIN',;			// X3_CAMPO
			'N',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0073,;			// X3_TITULO //'Qtd.Final'
			STR0073,;			// X3_TITSPA //'Qtd.Final'
			STR0073,;			// X3_TITENG //'Qtd.Final'
			STR0074,;			// X3_DESCRIC //'Quantida Final'
			STR0074,;			// X3_DESCSPA //'Quantida Final'
			STR0074,;			// X3_DESCENG //'Quantida Final'
			'@E 9,999',;			// X3_PICTURE
			'PlVerFSal("B1G_QTDINI","B1G_QTDFIN",2,OBrwB1G:aHeader,OBrwB1G:aCols)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0170,; //"Indica a quantidade máxima "
			STR0169}) //"da faixa."



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'14',;			// X3_ORDEM
			'B1G_VALOR',;			// X3_CAMPO
			'N',;			// X3_TIPO
			15,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0053,;			// X3_TITULO //'Valor'
			STR0053,;			// X3_TITSPA //'Valor'
			STR0053,;			// X3_TITENG //'Valor'
			STR0054,;			// X3_DESCRIC //'Valor da Faixa'
			STR0054,;			// X3_DESCSPA //'Valor da Faixa'
			STR0054,;			// X3_DESCENG //'Valor da Faixa'
			'@E 999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0171}) //"Indica o valor da faixa."



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'B1G_AUTOMA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0055,;			// X3_TITULO //'Automatico'
			STR0055,;			// X3_TITSPA //'Automatico'
			STR0055,;			// X3_TITENG //'Automatico'
			STR0056,;			// X3_DESCRIC //'Gerado Automaticamente ?'
			STR0056,;			// X3_DESCSPA //'Gerado Automaticamente ?'
			STR0056,;			// X3_DESCENG //'Gerado Automaticamente ?'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0057,;			// X3_CBOX //'1=Automatico;0=Informado Manualmente'
			STR0057,;			// X3_CBOXSPA //'1=Automatico;0=Informado Manualmente'
			STR0057,;			// X3_CBOXENG //'1=Automatico;0=Informado Manualmente'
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'B1G_VLRANT',;			// X3_CAMPO
			'N',;			// X3_TIPO
			15,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0061,;			// X3_TITULO //'Vlr.Antigo'
			STR0061,;			// X3_TITSPA //'Vlr.Antigo'
			STR0061,;			// X3_TITENG //'Vlr.Antigo'
			STR0062,;			// X3_DESCRIC //'Valor Antigo'
			STR0062,;			// X3_DESCSPA //'Valor Antigo'
			STR0062,;			// X3_DESCENG //'Valor Antigo'
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'B1G_FAIFAM',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0058,;			// X3_TITULO //'Fx. Familiar'
			STR0058,;			// X3_TITSPA //'Fx. Familiar'
			STR0058,;			// X3_TITENG //'Fx. Familiar'
			STR0059,;			// X3_DESCRIC //'Faixa define Cobr. Famili'
			STR0059,;			// X3_DESCSPA //'Faixa define Cobr. Famili'
			STR0059,;			// X3_DESCENG //'Faixa define Cobr. Famili'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'(BJ1->(DbSeek(xFilial() + cCodFor)), If(BJ1->BJ1_FAIFAM = "1", "1", "0"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0060,;			// X3_CBOX //'1=Sim;0=Nao'
			STR0060,;			// X3_CBOXSPA //'1=Sim;0=Nao'
			STR0060,;			// X3_CBOXENG //'1=Sim;0=Nao'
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
			'',;			//X3_AGRUP
			STR0173}) //"Indica se é ou não uma faixa familiar."


aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'B1G_TIPUSR',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0075,;			// X3_TITULO //'Tipo Benef.'
			STR0075,;			// X3_TITSPA //'Tipo Benef.'
			STR0075,;			// X3_TITENG //'Tipo Benef.'
			STR0076,;			// X3_DESCRIC //'Tipo Beneficiario'
			STR0076,;			// X3_DESCSPA //'Tipo Beneficiario'
			STR0076,;			// X3_DESCENG //'Tipo Beneficiario'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B47PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->B1G_FAIFAM=="0"',;			// X3_WHEN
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
			'',;			//X3_AGRUP
			STR0174,; //"Indica o tipo de usuário "
			STR0175}) //"a que se destina a faixa."



aAdd(aSX3,{	'B1G',; 		//X3_ARQUIVO 
			'23',;			// X3_ORDEM
			'B1G_DESTIP',;			// X3_CAMPO
			'C',;			// X3_TIPO
			30,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0077,;			// X3_TITULO //'Desc.Tip.Ben'
			STR0077,;			// X3_TITSPA //'Desc.Tip.Ben'
			STR0077,;			// X3_TITENG //'Desc.Tip.Ben'
			STR0078,;			// X3_DESCRIC //'Descricao Tipo Benef.'
			STR0078,;			// X3_DESCSPA //'Descricao Tipo Benef.'
			STR0078,;			// X3_DESCENG //'Descricao Tipo Benef.'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",Posicione("BIH",1,xFilial("BIH")+B1G->B1G_TIPUSR,"BIH_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B1H_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0041,;			// X3_TITULO //'Filial'
			STR0041,;			// X3_TITSPA //'Filial'
			STR0041,;			// X3_TITENG //'Filial'
			STR0042,;			// X3_DESCRIC //'Filial do Sistema'
			STR0042,;			// X3_DESCSPA //'Filial do Sistema'
			STR0042,;			// X3_DESCENG //'Filial do Sistema'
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
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA


aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B1H_CODOPE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0079,;			// X3_TITULO //'Cd.Operadora'
			STR0079,;			// X3_TITSPA //'Cd.Operadora'
			STR0079,;			// X3_TITENG //'Cd.Operadora'
			STR0080,;			// X3_DESCRIC //'Codigo da Operadora'
			STR0080,;			// X3_DESCSPA //'Codigo da Operadora'
			STR0080,;			// X3_DESCENG //'Codigo da Operadora'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA



aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B1H_CODEMP',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0081,;			// X3_TITULO //'Cod. Empresa'
			STR0081,;			// X3_TITSPA //'Cod. Empresa'
			STR0081,;			// X3_TITENG //'Cod. Empresa'
			STR0082,;			// X3_DESCRIC //'Codigo da Empresa'
			STR0082,;			// X3_DESCSPA //'Codigo da Empresa'
			STR0082,;			// X3_DESCENG //'Codigo da Empresa'
			'@!',;			// X3_PICTURE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA



aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B1H_MATRIC',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0083,;			// X3_TITULO //'Matricula'
			STR0083,;			// X3_TITSPA //'Matricula'
			STR0083,;			// X3_TITENG //'Matricula'
			STR0083,;			// X3_DESCRIC //'Matricula'
			STR0083,;			// X3_DESCSPA //'Matricula'
			STR0083,;			// X3_DESCENG //'Matricula'
			'@!',;			// X3_PICTURE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA



aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B1H_CODFOR',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0045,;			// X3_TITULO //'Forma Cobr.'
			STR0045,;			// X3_TITSPA //'Forma Cobr.'
			STR0045,;			// X3_TITENG //'Forma Cobr.'
			STR0046,;			// X3_DESCRIC //'Modalidade de Cobranca'
			STR0046,;			// X3_DESCSPA //'Modalidade de Cobranca'
			STR0046,;			// X3_DESCENG //'Modalidade de Cobranca'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodFor',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B1H_CODFAI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0047,;			// X3_TITULO //'Codigo Faixa'
			STR0047,;			// X3_TITSPA //'Codigo Faixa'
			STR0047,;			// X3_TITENG //'Codigo Faixa'
			STR0084,;			// X3_DESCRIC //'Codigo da Faixa'
			STR0084,;			// X3_DESCSPA //'Codigo da Faixa'
			STR0084,;			// X3_DESCENG //'Codigo da Faixa'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Type("oBrwB1C")=="O",oBrwB1C:FieldGet("B1C_CODFAI"),"001")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B1H_CODSEQ',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0048,;			// X3_TITULO //'Sequencia'
			STR0048,;			// X3_TITSPA //'Sequencia'
			STR0048,;			// X3_TITENG //'Sequencia'
			STR0048,;			// X3_DESCRIC //'Sequencia'
			STR0048,;			// X3_DESCSPA //'Sequencia'
			STR0048,;			// X3_DESCENG //'Sequencia'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'PLSINCRE("B1H_CODSEQ")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B1H_QTDINI',;			// X3_CAMPO
			'N',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0085,;			// X3_TITULO //'Qtd. Inic'
			STR0085,;			// X3_TITSPA //'Qtd. Inic'
			STR0085,;			// X3_TITENG //'Qtd. Inic'
			STR0050,;			// X3_DESCRIC //'Quantidade Inicial'
			STR0050,;			// X3_DESCSPA //'Quantidade Inicial'
			STR0050,;			// X3_DESCENG //'Quantidade Inicial'
			'@E 9,999',;			// X3_PICTURE
			'PlVerFSal("B1H_QTDINI","B1H_QTDFIN",1,OBrwB1H:aHeader,OBrwB1H:aCols)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0168,; //"Indica a quantidade mínima "
			STR0169}) //"da faixa."



aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B1H_QTDFIN',;			// X3_CAMPO
			'N',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0086,;			// X3_TITULO //'Qtd. Final'
			STR0086,;			// X3_TITSPA //'Qtd. Final'
			STR0086,;			// X3_TITENG //'Qtd. Final'
			STR0087,;			// X3_DESCRIC //'Quantidade Final'
			STR0087,;			// X3_DESCSPA //'Quantidade Final'
			STR0087,;			// X3_DESCENG //'Quantidade Final'
			'@E 9,999',;			// X3_PICTURE
			'PlVerFSal("B1H_QTDINI","B1H_QTDFIN",2,OBrwB1H:aHeader,OBrwB1H:aCols)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0170,; //"Indica a quantidade máxima "
			STR0169}) //"da faixa."

aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'B1H_VALOR',;			// X3_CAMPO
			'N',;			// X3_TIPO
			15,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0053,;			// X3_TITULO //'Valor'
			STR0053,;			// X3_TITSPA //'Valor'
			STR0053,;			// X3_TITENG //'Valor'
			STR0054,;			// X3_DESCRIC //'Valor da Faixa'
			STR0054,;			// X3_DESCSPA //'Valor da Faixa'
			STR0054,;			// X3_DESCENG //'Valor da Faixa'
			'@E 999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0171}) //"Indica o valor da faixa."


aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'B1H_AUTOMA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0055,;			// X3_TITULO //'Automatico'
			STR0055,;			// X3_TITSPA //'Automatico'
			STR0055,;			// X3_TITENG //'Automatico'
			STR0056,;			// X3_DESCRIC //'Gerado Automaticamente ?'
			STR0056,;			// X3_DESCSPA //'Gerado Automaticamente ?'
			STR0056,;			// X3_DESCENG //'Gerado Automaticamente ?'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0057,;			// X3_CBOX //'1=Automatico;0=Informado Manualmente'
			STR0057,;			// X3_CBOXSPA //'1=Automatico;0=Informado Manualmente'
			STR0057,;			// X3_CBOXENG //'1=Automatico;0=Informado Manualmente'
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'B1H_VLRANT',;			// X3_CAMPO
			'N',;			// X3_TIPO
			15,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0061,;			// X3_TITULO //'Vlr.Antigo'
			STR0061,;			// X3_TITSPA //'Vlr.Antigo'
			STR0061,;			// X3_TITENG //'Vlr.Antigo'
			STR0062,;			// X3_DESCRIC //'Valor Antigo'
			STR0062,;			// X3_DESCSPA //'Valor Antigo'
			STR0062,;			// X3_DESCENG //'Valor Antigo'
			'@E 999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'B1H_FAIFAM',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0058,;			// X3_TITULO //'Fx. Familiar'
			STR0058,;			// X3_TITSPA //'Fx. Familiar'
			STR0058,;			// X3_TITENG //'Fx. Familiar'
			STR0059,;			// X3_DESCRIC //'Faixa define Cobr. Famili'
			STR0059,;			// X3_DESCSPA //'Faixa define Cobr. Famili'
			STR0059,;			// X3_DESCENG //'Faixa define Cobr. Famili'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'(BJ1->(DbSeek(xFilial() + cCodFor)), If(BJ1->BJ1_FAIFAM = "1", "1", "0"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0060,;			// X3_CBOX //'1=Sim;0=Nao'
			STR0060,;			// X3_CBOXSPA //'1=Sim;0=Nao'
			STR0060,;			// X3_CBOXENG //'1=Sim;0=Nao'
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
			'',;			//X3_AGRUP
			STR0173}) //"Indica se é ou não uma faixa familiar."

aAdd(aSX3,{	'B1H',; 		//X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'B1H_ANOMES',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0063,;			// X3_TITULO //'Ano/Mes'
			STR0063,;			// X3_TITSPA //'Ano/Mes'
			STR0063,;			// X3_TITENG //'Ano/Mes'
			STR0063,;			// X3_DESCRIC //'Ano/Mes'
			STR0063,;			// X3_DESCSPA //'Ano/Mes'
			STR0063,;			// X3_DESCENG //'Ano/Mes'
			'@R !!!!/!!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1I',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B1I_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0041,;			// X3_TITULO //'Filial'
			STR0041,;			// X3_TITSPA //'Filial'
			STR0041,;			// X3_TITENG //'Filial'
			STR0042,;			// X3_DESCRIC //'Filial do Sistema'
			STR0042,;			// X3_DESCSPA //'Filial do Sistema'
			STR0042,;			// X3_DESCENG //'Filial do Sistema'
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
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA



aAdd(aSX3,{	'B1I',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B1I_CODOPE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0088,;			// X3_TITULO //'Operadora'
			STR0088,;			// X3_TITSPA //'Operadora'
			STR0089,;			// X3_TITENG //'Operator'
			STR0088,;			// X3_DESCRIC //'Operadora'
			STR0088,;			// X3_DESCSPA //'Operadora'
			STR0089,;			// X3_DESCENG //'Operator'
			'@!',;			// X3_PICTURE
			'(lRet := PLSVLDINT(M->B1I_CODOPE), If(lRet, (cCodInt := M->B1I_CODOPE, .T.), .F.))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodInt := PLSINTPAD(RETCODUSR())',;			// X3_RELACAO
			'B89PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0173}) //"Informe o código da operadora."


aAdd(aSX3,{	'B1I',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B1I_DESOPE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0090,;			// X3_TITULO //'Descricao'
			STR0090,;			// X3_TITSPA //'Descricao'
			STR0090,;			// X3_TITENG //'Descricao'
			STR0090,;			// X3_DESCRIC //'Descricao'
			STR0090,;			// X3_DESCSPA //'Descricao'
			STR0090,;			// X3_DESCENG //'Descricao'
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Posicione("BA0",1,xFilial("BA0")+M->B1I_CODOPE,"BA0_NOMINT")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1I',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B1I_CODIGO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0064,;			// X3_TITULO //'Codigo'
			STR0064,;			// X3_TITSPA //'Codigo'
			STR0064,;			// X3_TITENG //'Codigo'
			STR0091,;			// X3_DESCRIC //'Codigo do Cliente'
			STR0091,;			// X3_DESCSPA //'Codigo do Cliente'
			STR0091,;			// X3_DESCENG //'Codigo do Cliente'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'Iif(inclui, B1I->( GetSx8Num("B1I", "B1I_CODIGO") ), B1I->B1I_CODIGO)',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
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
			'',;			//X3_AGRUP
			STR0176,; //"Indica o código da tabela de "
			STR0177}) //" reembolso patronal."



aAdd(aSX3,{	'B1I',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B1I_DESCRI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0090,;			// X3_TITULO //'Descricao'
			STR0090,;			// X3_TITSPA //'Descricao'
			STR0090,;			// X3_TITENG //'Descricao'
			STR0090,;			// X3_DESCRIC //'Descricao'
			STR0090,;			// X3_DESCSPA //'Descricao'
			STR0090,;			// X3_DESCENG //'Descricao'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'“€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'texto()',;			// X3_VLDUSER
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
			'S',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0178,; //"Indica a descrição da tabela de "
			STR0179}) //"reembolso patronal."

aAdd(aSX3,{	'B1J',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B1J_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0041,;			// X3_TITULO //'Filial'
			STR0041,;			// X3_TITSPA //'Filial'
			STR0041,;			// X3_TITENG //'Filial'
			STR0042,;			// X3_DESCRIC //'Filial do Sistema'
			STR0042,;			// X3_DESCSPA //'Filial do Sistema'
			STR0042,;			// X3_DESCENG //'Filial do Sistema'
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
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA



aAdd(aSX3,{	'B1J',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B1J_CODOPE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0088,;			// X3_TITULO //'Operadora'
			STR0088,;			// X3_TITSPA //'Operadora'
			STR0088,;			// X3_TITENG //'Operadora'
			STR0088,;			// X3_DESCRIC //'Operadora'
			STR0088,;			// X3_DESCSPA //'Operadora'
			STR0088,;			// X3_DESCENG //'Operadora'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'B1I->B1I_CODOPE',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1J',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B1J_CODIGO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0092,;			// X3_TITULO //'Cod. Tabela'
			STR0092,;			// X3_TITSPA //'Cod. Tabela'
			STR0092,;			// X3_TITENG //'Cod. Tabela'
			STR0093,;			// X3_DESCRIC //'Codigo da Tabela'
			STR0093,;			// X3_DESCSPA //'Codigo da Tabela'
			STR0093,;			// X3_DESCENG //'Codigo da Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'B1I->B1I_CODIGO',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1J',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B1J_CODFAI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0047,;			// X3_TITULO //'Codigo Faixa'
			STR0047,;			// X3_TITSPA //'Codigo Faixa'
			STR0047,;			// X3_TITENG //'Codigo Faixa'
			STR0084,;			// X3_DESCRIC //'Codigo da Faixa'
			STR0084,;			// X3_DESCSPA //'Codigo da Faixa'
			STR0084,;			// X3_DESCENG //'Codigo da Faixa'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'PlsB1JFx("1")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1J',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B1J_VLSLIN',;			// X3_CAMPO
			'N',;			// X3_TIPO
			15,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0094,;			// X3_TITULO //'Salario Ini'
			STR0094,;			// X3_TITSPA //'Salario Ini'
			STR0094,;			// X3_TITENG //'Salario Ini'
			STR0094,;			// X3_DESCRIC //'Salario Ini'
			STR0094,;			// X3_DESCSPA //'Salario Ini'
			STR0094,;			// X3_DESCENG //'Salario Ini'
			'@E 999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0180,; //"Indica o valor mínimo da faixa "
			STR0181}) //"salarial."



aAdd(aSX3,{	'B1J',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B1J_VLSLFN',;			// X3_CAMPO
			'N',;			// X3_TIPO
			15,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0095,;			// X3_TITULO //'Salario Fin'
			STR0095,;			// X3_TITSPA //'Salario Fin'
			STR0095,;			// X3_TITENG //'Salario Fin'
			STR0095,;			// X3_DESCRIC //'Salario Fin'
			STR0095,;			// X3_DESCSPA //'Salario Fin'
			STR0095,;			// X3_DESCENG //'Salario Fin'
			'@E 999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0182,; //"Indica o valor máxima da faixa"
			STR0181}) //"salarial."



aAdd(aSX3,{	'B1L',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B1L_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0041,;			// X3_TITULO //'Filial'
			STR0041,;			// X3_TITSPA //'Filial'
			STR0041,;			// X3_TITENG //'Filial'
			STR0042,;			// X3_DESCRIC //'Filial do Sistema'
			STR0042,;			// X3_DESCSPA //'Filial do Sistema'
			STR0042,;			// X3_DESCENG //'Filial do Sistema'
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
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA



aAdd(aSX3,{	'B1L',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B1L_CODOPE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0079,;			// X3_TITULO //'Cd.Operadora'
			STR0079,;			// X3_TITSPA //'Cd.Operadora'
			STR0079,;			// X3_TITENG //'Cd.Operadora'
			STR0080,;			// X3_DESCRIC //'Codigo da Operadora'
			STR0080,;			// X3_DESCSPA //'Codigo da Operadora'
			STR0080,;			// X3_DESCENG //'Codigo da Operadora'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'B1I->B1I_CODOPE',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1L',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B1L_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0096,;			// X3_TITULO //'Cd.Tab Reemb'
			STR0096,;			// X3_TITSPA //'Cd.Tab Reemb'
			STR0096,;			// X3_TITENG //'Cd.Tab Reemb'
			STR0046,;			// X3_DESCRIC //'Modalidade de Cobranca'
			STR0046,;			// X3_DESCSPA //'Modalidade de Cobranca'
			STR0046,;			// X3_DESCENG //'Modalidade de Cobranca'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'B1I->B1I_CODIGO',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1L',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B1L_CDFXSL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0097,;			// X3_TITULO //'Cd Fx Sal.'
			STR0097,;			// X3_TITSPA //'Cd Fx Sal.'
			STR0097,;			// X3_TITENG //'Cd Fx Sal.'
			STR0084,;			// X3_DESCRIC //'Codigo da Faixa'
			STR0084,;			// X3_DESCSPA //'Codigo da Faixa'
			STR0084,;			// X3_DESCENG //'Codigo da Faixa'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'B1J->B1J_CODFAI',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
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
			''})			//X3_TELA



aAdd(aSX3,{	'B1L',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B1L_CODFAI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0047,;			// X3_TITULO //'Codigo Faixa'
			STR0047,;			// X3_TITSPA //'Codigo Faixa'
			STR0047,;			// X3_TITENG //'Codigo Faixa'
			STR0084,;			// X3_DESCRIC //'Codigo da Faixa'
			STR0084,;			// X3_DESCSPA //'Codigo da Faixa'
			STR0084,;			// X3_DESCENG //'Codigo da Faixa'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'PlsB1JFx("2")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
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
			''})			//X3_TELA

aAdd(aSX3,{	'B1L',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B1L_IDAINI',;			// X3_CAMPO
			'N',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0098,;			// X3_TITULO //'Idade Minima'
			STR0098,;			// X3_TITSPA //'Idade Minima'
			STR0098,;			// X3_TITENG //'Idade Minima'
			STR0098,;			// X3_DESCRIC //'Idade Minima'
			STR0098,;			// X3_DESCSPA //'Idade Minima'
			STR0098,;			// X3_DESCENG //'Idade Minima'
			'@E 999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0183,; //"Indica a idade mínima da faixa "
			STR0184}) //"etária."



aAdd(aSX3,{	'B1L',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B1L_IDAFIN',;			// X3_CAMPO
			'N',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0099,;			// X3_TITULO //'Idade Maxima'
			STR0099,;			// X3_TITSPA //'Idade Maxima'
			STR0099,;			// X3_TITENG //'Idade Maxima'
			STR0099,;			// X3_DESCRIC //'Idade Maxima'
			STR0099,;			// X3_DESCSPA //'Idade Maxima'
			STR0099,;			// X3_DESCENG //'Idade Maxima'
			'@E 999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'999',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0185,; //"Indica a idade máxima da faixa "
			STR0184}) //"etária."

aAdd(aSX3,{	'B1L',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B1L_VALOR',;			// X3_CAMPO
			'N',;			// X3_TIPO
			15,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0100,;			// X3_TITULO //'Valor Faixa'
			STR0100,;			// X3_TITSPA //'Valor Faixa'
			STR0100,;			// X3_TITENG //'Valor Faixa'
			STR0054,;			// X3_DESCRIC //'Valor da Faixa'
			STR0054,;			// X3_DESCSPA //'Valor da Faixa'
			STR0054,;			// X3_DESCENG //'Valor da Faixa'
			'@E 999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0186}) //"Indica o valor da faixa etária"

aAdd(aSX3,{	'B1L',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B1L_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Valida De',;			// X3_TITULO //
			'Valida De',;			// X3_TITSPA //'Valida ate'
			'Valida De',;			// X3_TITENG //'Valida ate'
			'Tabela Valida de',;			// X3_DESCRIC //'Tabela Valida ate'
			'Tabela Valida de',;			// X3_DESCSPA //'Tabela Valida ate'
			'Tabela Valida de',;			// X3_DESCENG //'Tabela Valida ate'
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0187,; //"Indica a data de inicio da "
			STR0188}) //"vigência da faixa."



aAdd(aSX3,{	'B1L',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'B1L_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0101,;			// X3_TITULO //'Valida ate'
			STR0101,;			// X3_TITSPA //'Valida ate'
			STR0101,;			// X3_TITENG //'Valida ate'
			STR0102,;			// X3_DESCRIC //'Tabela Valida ate'
			STR0102,;			// X3_DESCSPA //'Tabela Valida ate'
			STR0102,;			// X3_DESCENG //'Tabela Valida ate'
			'@D',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0189,; //"Indica a data final da "
			STR0188}) //"vigência da faixa."

aAdd(aSX3,{	'BQC',; 		//X3_ARQUIVO 
			'A8',;			// X3_ORDEM
			'BQC_CODPAT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0103,;			// X3_TITULO //'Cd. Patronal'
			STR0103,;			// X3_TITSPA //'Cd. Patronal'
			STR0103,;			// X3_TITENG //'Cd. Patronal'
			STR0104,;			// X3_DESCRIC //'Codigo Tab Reem Patronal'
			STR0104,;			// X3_DESCSPA //'Codigo Tab Reem Patronal'
			STR0104,;			// X3_DESCENG //'Codigo Tab Reem Patronal'
			'@!',;			// X3_PICTURE
			'PL660VLPAT("BQC")',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B1JPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'N',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0176,; //"Indica o código da tabela de "
			STR0179}) //"reembolso patronal."



aAdd(aSX3,{	'BQC',; 		//X3_ARQUIVO 
			'A9',;			// X3_ORDEM
			'BQC_DESPAT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0105,;			// X3_TITULO //'Ds. Patronal'
			STR0105,;			// X3_TITSPA //'Ds. Patronal'
			STR0105,;			// X3_TITENG //'Ds. Patronal'
			STR0090,;			// X3_DESCRIC //'Descricao'
			STR0090,;			// X3_DESCSPA //'Descricao'
			STR0090,;			// X3_DESCENG //'Descricao'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Iif(Inclui, "", Posicione("B1I",1,xFilial("B1I")+BQC->BQC_CODINT+BQC->BQC_CODPAT,"B1I_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'N',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'S',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA

aAdd(aSX3,{	'BQC',; 		//X3_ARQUIVO 
			'B1',;			// X3_ORDEM
			'BQC_MDFTPT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0106,;			// X3_TITULO //'Mod Cobranca'
			STR0106,;			// X3_TITSPA //'Mod Cobranca'
			STR0106,;			// X3_TITENG //'Mod Cobranca'
			STR0107,;			// X3_DESCRIC //'Modo de cobranca'
			STR0107,;			// X3_DESCSPA //'Modo de cobranca'
			STR0107,;			// X3_DESCENG //'Modo de cobranca'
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
			'',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'N',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0108,;			// X3_CBOX //'1=Empresa;2=Titular;3=Compartilhado'
			STR0108,;			// X3_CBOXSPA //'1=Empresa;2=Titular;3=Compartilhado'
			STR0108,;			// X3_CBOXENG //'1=Empresa;2=Titular;3=Compartilhado'
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0190,; //"Indica o modo de cobrança da "
			STR0191}) //"parcela patrocinada."

aAdd(aSX3,{	'BT6',; 		//X3_ARQUIVO 
			'40',;			// X3_ORDEM
			'BT6_CODPAT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0103,;			// X3_TITULO //'Cd. Patronal'
			STR0103,;			// X3_TITSPA //'Cd. Patronal'
			STR0103,;			// X3_TITENG //'Cd. Patronal'
			STR0104,;			// X3_DESCRIC //'Codigo Tab Reem Patronal'
			STR0104,;			// X3_DESCSPA //'Codigo Tab Reem Patronal'
			STR0104,;			// X3_DESCENG //'Codigo Tab Reem Patronal'
			'@!',;			// X3_PICTURE
			'PL660VLPAT("BT6")',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B1JPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'N',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0176,; //"Indica o código da tabela de "
			STR0179}) //"reembolso patronal."

aAdd(aSX3,{	'BT6',; 		//X3_ARQUIVO 
			'41',;			// X3_ORDEM
			'BT6_DESPAT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0105,;			// X3_TITULO //'Ds. Patronal'
			STR0105,;			// X3_TITSPA //'Ds. Patronal'
			STR0105,;			// X3_TITENG //'Ds. Patronal'
			STR0090,;			// X3_DESCRIC //'Descricao'
			STR0090,;			// X3_DESCSPA //'Descricao'
			STR0090,;			// X3_DESCENG //'Descricao'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Iif(Inclui, "", Posicione("B1I",1,xFilial("B1I")+BT6->BT6_CODINT+BT6->BT6_CODPAT,"B1I_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'N',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'S',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA

aAdd(aSX3,{	'BT6',; 		//X3_ARQUIVO 
			'42',;			// X3_ORDEM
			'BT6_MDFTPT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0106,;			// X3_TITULO //'Mod Cobranca'
			STR0106,;			// X3_TITSPA //'Mod Cobranca'
			STR0106,;			// X3_TITENG //'Mod Cobranca'
			STR0107,;			// X3_DESCRIC //'Modo de cobranca'
			STR0107,;			// X3_DESCSPA //'Modo de cobranca'
			STR0107,;			// X3_DESCENG //'Modo de cobranca'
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
			'',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'N',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0108,;			// X3_CBOX //'1=Empresa;2=Titular;3=Compartilhado'
			STR0108,;			// X3_CBOXSPA //'1=Empresa;2=Titular;3=Compartilhado'
			STR0108,;			// X3_CBOXENG //'1=Empresa;2=Titular;3=Compartilhado'
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0190,; //"Indica o modo de cobrança da "
			STR0191}) //"parcela patrocinada."
		  
aAdd(aSX3,{	'B1B',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'B1B_VALFAI',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Valor',;			// X3_TITULO
			'Valor',;			// X3_TITSPA
			'Amount',;			// X3_TITENG
			'Valor da Faixa',;			// X3_DESCRIC
			'Valor del Rango',;			// X3_DESCSPA
			'Range Amount',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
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
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			'Valor da faixa'}) 
				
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
		
		cCampos += aSX3[i,3]+CHR(13)+CHR(10)

		
		For j:=1 To Len(aSX3[i])
					
			If j <= SX3->( fCount() )
				If aSX3[i,j] != NIL
					SX3->( FieldPut(j ,aSX3[i,j]) )
				EndIf
			Else
				// Grava Help
				If j >= 44
					cHelp1 := Iif(Len(aSX3[i])>=44,aSX3[i,44],"")
					cHelp2 := Iif(Len(aSX3[i])>=45,aSX3[i,45],"")
					cHelp3 := Iif(Len(aSX3[i])>=46,aSX3[i,46],"")
					cHelp4 := Iif(Len(aSX3[i])>=47,aSX3[i,47],"")
					cHelp5 := Iif(Len(aSX3[i])>=48,aSX3[i,48],"")
					cHelp6 := Iif(Len(aSX3[i])>=49,aSX3[i,49],"")
					cCampo := aSX3[i,3]
				
					PutHelp("P"+aSX3[i,3], 	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
											{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
											{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
				Endif
			Endif
		Next j
		
		SX3->( dbCommit() )
		SX3->( MsUnLock() )
		IncProc(STR0112) //"Atualizando Dicionário de Dados..."
	EndIf
next i

If lSX3
	cTexto := STR0113+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)   //"Foram alteradas as estruturas das seguintes tabelas : "
	cTexto += STR0114+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) //"Sendo criados/alterados os seguintes campos: "
EndIf

Return(cTexto)			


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
     
aAdd(aSIX,{	'B1F' ,;	// INDICE
			'1',;			// ORDEM
			'B1F_FILIAL + B1F_CODIGO + B1F_VERSAO + B1F_CODFOR + B1F_CODFAI + B1F_CODQTD',;			// CHAVE
			STR0115,;			// DESCRICAO //'Cod. Plano + Versao + Forma Cobr. + Codigo Faixa'
			STR0115,;			// DESCSPA //'Cod. Plano + Versao + Forma Cobr. + Codigo Faixa'
			STR0115,;			// DESCENG //'Cod. Plano + Versao + Forma Cobr. + Codigo Faixa'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ

aAdd(aSIX,{	'B1G' ,;	// INDICE
			'1',;			// ORDEM
			'B1G_FILIAL + B1G_CODIGO + B1G_NUMCON + B1G_VERCON + B1G_SUBCON + B1G_VERSUB + B1G_CODPRO + B1G_VERPRO + B1G_CODFOR + B1G_CODFAI + B1G_CODSEQ',;			// CHAVE
			STR0116,;			// DESCRICAO //'Codigo + Num.Contrato + Versao + Sub-contrato + Versao Sub. + Codigo P'
			STR0116,;			// DESCSPA //'Codigo + Num.Contrato + Versao + Sub-contrato + Versao Sub. + Codigo P'
			STR0116,;			// DESCENG //'Codigo + Num.Contrato + Versao + Sub-contrato + Versao Sub. + Codigo P'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ

aAdd(aSIX,{	'B1H' ,;	// INDICE
			'1',;			// ORDEM
			'B1H_FILIAL + B1H_CODOPE + B1H_CODEMP + B1H_MATRIC + B1H_CODFOR + B1H_CODFAI+ B1H_CODSEQ',;			// CHAVE
			STR0117,;			// DESCRICAO //'Cd.Operadora + Cod. Empresa + Matricula + Forma Cobr. + Codigo Faixa'
			STR0117,;			// DESCSPA //'Cd.Operadora + Cod. Empresa + Matricula + Forma Cobr. + Codigo Faixa'
			STR0117,;			// DESCENG //'Cd.Operadora + Cod. Empresa + Matricula + Forma Cobr. + Codigo Faixa'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ

aAdd(aSIX,{	'B1I' ,;	// INDICE
			'1',;			// ORDEM
			'B1I_FILIAL + B1I_CODOPE + B1I_CODIGO',;			// CHAVE
			STR0192,;			// DESCRICAO  //'Operadora + Tabela de Reembolso Patronal'
			STR0192,;			// DESCSPA  //'Operadora + Tabela de Reembolso Patronal'
			STR0192,;			// DESCENG  //'Operadora + Tabela de Reembolso Patronal'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ

aAdd(aSIX,{	'B1I' ,;	// INDICE
			'2',;			// ORDEM
			'B1I_FILIAL + B1I_DESCRI',;			// CHAVE
			STR0193,; //"Descrição da Tabela de Reembolso Patronal"
			STR0193,;			// DESCSPA  //"Descrição da Tabela de Reembolso Patronal"
			STR0193,;			// DESCENG  //"Descrição da Tabela de Reembolso Patronal"
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ

aAdd(aSIX,{	'B1J' ,;	// INDICE
			'1',;			// ORDEM
			'B1J_FILIAL + B1J_CODOPE + B1J_CODIGO + B1J_CODFAI',;			// CHAVE
			STR0194,; //"Operadora + Tab. Reem. Patr. + Cod. Faixa"
			STR0194,;			// DESCSPA  //"Operadora + Tab. Reem. Patr. + Cod. Faixa"
			STR0194,;			// DESCENG  //"Operadora + Tab. Reem. Patr. + Cod. Faixa"
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ

aAdd(aSIX,{	'B1L' ,;	// INDICE
			'1',;			// ORDEM
			'B1L_FILIAL + B1L_CODOPE + B1L_CODTAB + B1L_CDFXSL + B1L_CODFAI',;			// CHAVE
			STR0194,;			// DESCRICAO //"Operadora + Tab. Reem. Patr. + Cod. Faixa"
			STR0194,;			// DESCSPA //"Operadora + Tab. Reem. Patr. + Cod. Faixa"
			STR0194,;			// DESCENG //"Operadora + Tab. Reem. Patr. + Cod. Faixa"
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ
			
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

cTexto += STR0119+CHR(13)+CHR(10) //"Indices atualizados  : "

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
				cTexto += +CHR(13)+CHR(10)+("Alias - "+cAlias)+CHR(13)+CHR(10) 
			EndIf
			
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc(STR0120) //"Atualizando dicionário de indices..."
	EndIf   
	cTexto  += (STR0121 + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10)) //"Índice "
Next i

Return(cTexto+CHR(13)+CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PLSAtuSX7³ Autor ³ Helio F. R. Lecchi    ³ Data ³ 17.11.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX7()

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC", "X7_PROPRI"}

aAdd(aSX7,{	'BQC_CODPAT' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B1I->B1I_DESCRI',;			// X7_REGRA
			'BQC_DESPAT',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B1I',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B1I")+M->BQC_CODINT+M->BQC_CODPAT',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
						               
aAdd(aSX7,{	'BT6_CODPAT' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B1I->B1I_DESCRI',;			// X7_REGRA
			'BT6_DESPAT',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B1I',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B1I")+M->BQC_CODINT+M->BT6_CODPAT',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
			
dbSelectArea("SX7")
SX7->(DbSetOrder(1))
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !Msseek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
		Else
			RecLock("SX7",.F.)
		Endif
		For j:=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc(STR0122) //"Atualizando Gatilhos..."
	EndIf
Next i

Return("")


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Alexander Santos		³ Data ³ 22/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao das consultas SXB	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ 				                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''
Local aAliasAux	:= {}
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
                       
SXB->(DbSetOrder(1))
If SXB->( MsSeek("B1JPLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "B1JPLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"B1JPLS",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'DB',;			// XB_COLUNA
			STR0123,;			// XB_DESCRI //'Tab. Reemb. Patronal'
			STR0123,;			// XB_DESCSPA //'Tab. Reemb. Patronal'
			STR0123,;			// XB_DESCENG //'Tab. Reemb. Patronal'
			'B1I',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B1JPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			STR0090,;			// XB_DESCRI //'Descricao'
			STR0090,;			// XB_DESCSPA //'Descricao'
			STR0090,;			// XB_DESCENG //'Descricao'
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B1JPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'02',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0064,;			// XB_DESCRI //'Codigo'
			STR0064,;			// XB_DESCSPA //'Codigo'
			STR0064,;			// XB_DESCENG //'Codigo'
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B1JPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0064,;			// XB_DESCRI //'Codigo'
			STR0064,;			// XB_DESCSPA //'Codigo'
			STR0064,;			// XB_DESCENG //'Codigo'
			'B1I_CODIGO',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B1JPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			STR0090,;			// XB_DESCRI //'Descricao'
			STR0090,;			// XB_DESCSPA //'Descricao'
			STR0090,;			// XB_DESCENG //'Descricao'
			'B1I_DESCRI',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B1JPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'02',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0064,;			// XB_DESCRI //'Codigo'
			STR0064,;			// XB_DESCSPA //'Codigo'
			STR0064,;			// XB_DESCENG //'Codigo'
			'B1I_CODIGO',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B1JPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'02',;			// XB_SEQ
			'02',;			// XB_COLUNA
			STR0090,;			// XB_DESCRI //'Descricao'
			STR0090,;			// XB_DESCSPA //'Descricao'
			STR0090,;			// XB_DESCENG //'Descricao'
			'B1I_DESCRI',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B1JPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'B1I->B1I_CODIGO',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B1JPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'B1I->B1I_CODIGO',;			// XB_CONTEM
			''})			//XB_WCONTEM


ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))

aAliasAux := {}
For i:= 1 To Len(aSXB)
	
	If !MsSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	Endif  
	
	nPos := Ascan(aAliasAux, aSXB[i,1])
	If nPos == 0 
		cTexto += aSXB[i,1]+CHR(13)+CHR(10)
		Aadd(aAliasAux, aSXB[i,1])
	Endif
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc(STR0124) //"Atualizando dicionário de consultas..."
Next i

cTexto := STR0125+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) //"Foram alteradas/criadas as seguintes consultas: "

Return(cTexto)			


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
LOCAL aSX2           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSX2	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
			"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO",;
			"X2_DISPLAY","X2_SYSOBJ","X2_USROBJ"}
                   
DbSelectarea("SX2")                                                                                    
SX2->( DbSetOrder(1) )     
SX2->( MsSeek("BA1") )
cPath := SX2->X2_PATH

aAdd(aSX2,{	'B1F',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B1F'+Substr(RetSqlName("BA1"),4),;			// X2_ARQUIVO
			STR0126,;			// X2_NOME //'Prod X Fx Salarial X Qtd'
			STR0126,;			// X2_NOMESPA //'Prod X Fx Salarial X Qtd'
			STR0126,;			// X2_NOMEENG //'Prod X Fx Salarial X Qtd'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'B1F_FILIAL + B1F_CODIGO + B1F_VERSAO + B1F_CODFOR + B1F_CODFAI + B1F_CODQTD',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			''})			//X2_DISPLAY



aAdd(aSX2,{	'B1G',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B1G'+Substr(RetSqlName("BA1"),4),;			// X2_ARQUIVO
			STR0127,;			// X2_NOME //'Sub X Fx Salarial X Qtd'
			STR0127,;			// X2_NOMESPA //'Sub X Fx Salarial X Qtd'
			STR0127,;			// X2_NOMEENG //'Sub X Fx Salarial X Qtd'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'B1G_FILIAL + B1G_CODIGO + B1G_NUMCON + B1G_VERCON + B1G_SUBCON + B1G_VERSUB + B1G_CODPRO + B1G_VERPRO + B1G_CODFOR + B1G_CODFAI + B1G_CODSEQ',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			''})			//X2_DISPLAY



aAdd(aSX2,{	'B1H',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B1H'+Substr(RetSqlName("BA1"),4),;			// X2_ARQUIVO
			STR0128,;			// X2_NOME //'Faixa Salárial Família x QTD.'
			STR0128,;			// X2_NOMESPA //'Faixa Salárial Família x QTD.'
			STR0128,;			// X2_NOMEENG //'Faixa Salárial Família x QTD.'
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



aAdd(aSX2,{	'B1I',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B1I'+Substr(RetSqlName("BA1"),4),;			// X2_ARQUIVO
			STR0118,;			// X2_NOME //'Tabela de reembolso patronal'
			STR0118,;			// X2_NOMESPA //'Tabela de reembolso patronal'
			STR0118,;			// X2_NOMEENG //'Tabela de reembolso patronal'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'B1I_FILIAL+B1I_CODOPE + B1I_CODIGO',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			''})			//X2_DISPLAY

aAdd(aSX2,{	'B1J',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B1J'+Substr(RetSqlName("BA1"),4),;			// X2_ARQUIVO
			STR0129,;			// X2_NOME //'Tab. Reemb. X Fx Salarial'
			STR0129,;			// X2_NOMESPA //'Tab. Reemb. X Fx Salarial'
			STR0129,;			// X2_NOMEENG //'Tab. Reemb. X Fx Salarial'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'B1J_FILIAL + B1J_CODOPE + B1J_CODIGO + B1J_CODFAI',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			''})			//X2_DISPLAY


aAdd(aSX2,{	'B1L',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B1L'+Substr(RetSqlName("BA1"),4),;			// X2_ARQUIVO
			STR0130,;			// X2_NOME //'Tab. Reembo X Fx Etaria'
			STR0130,;			// X2_NOMESPA //'Tab. Reembo X Fx Etaria'
			STR0130,;			// X2_NOMEENG //'Tab. Reembo X Fx Etaria'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'B1L_FILIAL + B1L_CODOPE + B1L_CODTAB + B1L_CDFXSL + B1L_CODFAI',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			''})			//X2_DISPLAY
			
													
ProcRegua(Len(aSX2))

SX2->(DbSetOrder(1))
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !SX2->( MsSeek(aSX2[i,1]) )
			SX2->( RecLock("SX2",.T.) )
		Else
			SX2->( RecLock("SX2",.F.) )
		EndIf
		lSX2	:= .T.
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX2[i,1])
		EndIf
		For j:=1 To Len(aSX2[i])
			If SX2->( FieldPos(aEstrut[j]) ) >0 .And. aSX2[i,j] != NIL
				SX2->( FieldPut(FieldPos(aEstrut[j]),aSX2[i,j]) )
			EndIf
		Next j
		SX2->( dbCommit() )
		SX2->( MsUnLock() )
		IncProc(STR0112+aSX2[i,1]+")") //"Atualizando Dicionário de Dados..."
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := STR0131+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //"As seguintes tabelas foram criadas/alteradas no SX2 : "
EndIf

Return cTexto




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDPLS47  ºAutor  ³Microsiga           º Data ³  03/21/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function U24PutHelp()

PutHelp("PPLSA106A",{STR0132,STR0133},{},{},.T.) //"Existe RDA utilizando esta Tabela "###"de Preço"
PutHelp("SPLSA106A",{STR0134},{},{},.T.) //"Exclua o relacionamento com a RDA"

PutHelp("PPLSA106B",{STR0135, STR0136},{},{},.T.) //"Existe(m) procedimento(s) relacionado(s) "###"a esta Tabela de Preço. "
PutHelp("SPLSA106B",{STR0137,STR0138},{},{},.T.)  //"Primeiro exclua o(s) procedimento(s) "###"desta Tabela de Preço."
                                                                                                    
PutHelp("PPLSA106C",{STR0139,STR0140},{},{},.T.)  //"Existe um registro com estes mesmos "###"codigos de Procedimentos De/Ate."
PutHelp("SPLSA106C",{STR0141},{},{},.T.)  //"Verifique o registro já cadastrado."

PutHelp("PPLSA106D",{STR0142},{},{},.T.)  //"Não existe Tabela de Preço cadastrada!"
PutHelp("SPLSA106D",{STR0143},{},{},.T.)  //"Cadastre uma Tabela de Preço!"
							                                  
PutHelp("PPLSA112A",{STR0144},{},{},.T.)  //"Já existe uma Vigência em aberto!"
PutHelp("SPLSA112A",{STR0145},{},{},.T.)  //"Encerre a Vigência em aberto!"
							                                     
PutHelp("PPLSA112B",{STR0146, STR0147},{},{},.T.)  //"Data final maior que a data "###"inicial em aberto!"
PutHelp("SPLSA112B",{STR0148},{},{},.T.)   //"Informe uma faixa de datas válida!"

PutHelp("PPLSA112C",{STR0149,STR0150},{},{},.T.)  //"Já existe um intervalo de data que "###"compreende a data selecionada!"
PutHelp("SPLSA112C",{STR0148},{},{},.T.)   //"Informe uma faixa de datas válida!"
							
PutHelp("PPLSA112D",{STR0151},{},{},.T.) //"Data Inicial inválida!"
PutHelp("SPLSA112D",{STR0152,; //"A data incial da nova vigência "
					 STR0153,;  //"precisa ser maior que a data "
					 STR0154},{},{},.T.)   //"final da ultima vigência!"

PutHelp("PPLSA112E",{STR0155,; //"Existe Tabela de Preço utilizando "
					 STR0156,; //"esta Tabela de Valorização. "
					 STR0157},{},{},.T.) //"Não é possível excluir!"
PutHelp("SPLSA112E",{STR0158,STR0159},{},{},.T.)  //"Exclua o relacionamento com a Tabela "###"de Preço!"

PutHelp("PPLSA106F",{STR0160,STR0161,STR0162},{},{},.T.) //"O Padrão de tabela do campo Cod. TDE "###"não confere com o Padrão de Tabela "###"informado no campo Cod. Padrão"
PutHelp("SPLSA106F",{STR0163},{},{},.T.) //"Informe um Cod. TDE Valido parao Cod. Padrão."

PutHelp("PPLSA112G",{STR0164},{},{},.T.) //"Faixa de Procedimentos é Inválida!"
PutHelp("SPLSA112G",{STR0165},{},{},.T.) //"Infome uma Faixa de Procedimentos Válida!"


PutHelp("PPLVFSAL",{STR0195},{},{},.T.) 
PutHelp("SPLVFSAL",{STR0196,STR0197+"."},{},{},.T.) 

Return()                



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDPLS6X  ºAutor  ³Microsiga           º Data ³  10/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLAtuBJ2()
local i
local n
Local aCampos := {	'BJ2_FILIAL', 'BJ2_CODIGO', 'BJ2_ORDEM', 'BJ2_ALIAS', 'BJ2_DESCRI', 'BJ2_TIPO', 'BJ2_USO', 'BJ2_BFILT', 'BJ2_EXPF', 'BJ2_APLREJ', 'BJ2_EXPREF'} 


Local aRecords := { {'' , '108' , '02' , 'B1F' , STR0126 , '1' , '1' , '1' , '{|NLINE,ACOLS,AHEADER| OBRWB1A:FIELDGET("B1A_CODFAI",OBRWB1A:LINHA(),OBRWB1A:AHEADER) == ACOLS[NLINE,GDFIELDPOS("B1F_CODFAI",AHEADER)] }' , '0' , '{ || OBRWB1F:FORCEREFRESH(OBRWB1A) }' },; //'Prod X Fx Salarial X Qtd'
{  '' , '108' , '02' , 'B1G' , STR0127 , '1' , '2' , '1' , '{|NLINE,ACOLS,AHEADER| OBRWB1B:FIELDGET("B1B_CODFAI",OBRWB1B:LINHA(),OBRWB1B:AHEADER) == ACOLS[NLINE,GDFIELDPOS("B1G_CODFAI",AHEADER)] }' , '0' , '{ || OBRWB1G:FORCEREFRESH(OBRWB1B) }' },; //'Sub X Fx Salarial X Qtd'
{  '' , '108' , '02' , 'B1H' , STR0166 , '1' , '3' , '1' , '{|NLINE,ACOLS,AHEADER| OBRWB1C:FIELDGET("B1C_CODFAI",OBRWB1C:LINHA(),OBRWB1C:AHEADER) == ACOLS[NLINE,GDFIELDPOS("B1H_CODFAI",AHEADER)] }' , '0' , '{ || OBRWB1H:FORCEREFRESH(OBRWB1C) }' }}               //'Faixa Salarial Familia x QTD.'

BJ2->( dbSetorder(01) )
For i := 1 to Len(aRecords)        
	
	If !BJ2->( dbSeek(xFilial("BJ2") + aRecords[i][2] + aRecords[i][7] + aRecords[i][3] + aRecords[i][4]) )
		BJ2->( RecLock("BJ2", .T.) )
		
	Else
		BJ2->( RecLock("BJ2", .F.) )	
		
	Endif
	
	For n := 1 to Len(aCampos)
		If n == 1
			BJ2->BJ2_FILIAL := xFilial("BJ2")
		Else
			BJ2->( FieldPut(FieldPos(aCampos[n]), aRecords[i][n]) )
		Endif
	Next
	
	BJ2->( MsUnlock() )
	
Next

Return
	