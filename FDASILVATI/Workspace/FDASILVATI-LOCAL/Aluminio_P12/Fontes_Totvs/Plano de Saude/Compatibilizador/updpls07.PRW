#INCLUDE "updpls07.ch"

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
±±³Fun‡ao    ³ UPDGH089()³ Autor ³ Microsiga             ³ Data ³ 11.05.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas do GH    				            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Hospitalar                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLS07()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.
Private nModulo 	:= 51 // modulo SIGAHSP
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd
Private cCadastro := STR0001 //  // //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS07"
Private cFnc      := "00000018337/2010"
Private cRef      := STR0002
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0003)  // // //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0004)//"e demais ajustes referentes a FNC abaixo:" // //"e demais ajustes referente a fnc abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0005 + cRef)  // // //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0006)   // // //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
If  Aviso(STR0007, STR0008, {STR0009,STR0010}) == 1 //######### //######### //######### //######### //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0011,STR0012,.F.)//"Processando", "Aguarde , processando preparação dos arquivos" //### //"Atualizando estruturas. Aguarde... ["###"Atenção!"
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
Local cMask     	:= STR0013 // //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""


ProcRegua(1)
IncProc(STR0202) //"Verificando integridade dos dicionários...."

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
		cTexto += STR0015 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) //"Empresa: "
		
		ProcRegua(8)
		
		Begin Transaction
		
			IncProc(STR0203) //"Atualizando dicionário de tabelas..."
		                   
			// Atualiza SX3
			cTexto += PLSAtuSX2()
		
			IncProc(STR0204) //"Atualizando dicionário de campos..."
			// Atualiza SX3
			cTexto += PlsAtuSX3()
	
			IncProc(STR0192)                    //"Atualizando dicionário de índices..."
			// Atualiza SIX
    		cTexto += PlsAtuSIX()
        
	        IncProc(STR0205)                //"Atualizando dicionário de consultas padrões..."
			// Atualiza SXB
		    cTexto += PLSAtuSXB()		
	
			IncProc(STR0206)                        //"Atualizando dicionário de gatilhos..."
	    	// Atualiza SX7
		    cTexto += PLSAtuSX7()
		    
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0017 +"["+aArqUpd[nx]+"]") // //"Atualização concluída."
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0012,STR0014 + aArqUpd[nx] + STR0018 ,{STR0019},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " //". Verifique a integridade do dicionario e da tabela."  
				cTexto += STR0016 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " 
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto 				:= STR0020 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao " //"Log da atualização " //"Log. da atualização "
		
		If !lSel
			cTexto+= STR0021// // //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0022+" ["+cFnc+"]"+ STR0005  From 3,0 to 340,417 PIXEL  //"Atualizador   Atualizacao concluida." //### //"   FNC: "###"   Referência: "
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
	Aviso( STR0208, STR0209, {STR0210}, 2 )  //"Atenção !"###"Não foi possível a abertura da tabela de empresas de forma exclusiva !"//"Ok"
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
Local cTitulo  := STR0023  // // //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0011,STR0012,.F.)} //"Processando","Aguarde, processando preparação dos arquivos" //### //"Atualizando estruturas. Aguarde... ["###"Atenção!"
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
		Aviso( cTitulo, STR0024, {"Ok"} ) // //"Nao existe bancos a consultar" //"Não existe bancos a consultar"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ",STR0025,STR0026, STR0027,STR0028,STR0029,STR0030,STR0026,"Recno" ; //###"Descricao"###"Codigo"############"Descricao" //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"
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
	
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0031 SIZE 60,007 PIXEL OF oDlg ; // //"Marca/Desmarca"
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
Local cTexto         := STR0032 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)           // // // //"SX3 - Dicionário de Campos"
Local cAlias         := ""
//Local cSeq		 	 := "00"


aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B22_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial() ,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0136,;			// X3_TITULO // //'Filial'
			STR0136,;			// X3_TITSPA //'Filial'
			STR0136,;			// X3_TITENG //'Filial'
			STR0137,;			// X3_DESCRIC // //'Filial do Sistema'
			STR0137,;			// X3_DESCSPA //'Filial do Sistema'
			STR0137,;			// X3_DESCENG //'Filial do Sistema'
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


aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B22_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0138,;			// X3_TITULO //'Operadora'
			STR0138,;			// X3_TITSPA //'Operadora'
			STR0138,;			// X3_TITENG //'Operadora'
			STR0138,;			// X3_DESCRIC //'Operadora'
			STR0138,;			// X3_DESCSPA //'Operadora'
			STR0138,;			// X3_DESCENG //'Operadora'
			'@R !.!!!',;			// X3_PICTURE
			'PlsZero() .And. ExistCpo("BA0",M->B22_CODINT,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'PLSINTPAD(RETCODUSR())',;			// X3_RELACAO
			'B89PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			STR0041,; // //"Indica o código da Instituição de Saúde, "
			STR0042,; // //"para a qual,serão válidas as informações"
			STR0043}) // //"abaixo cadastradas."


aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B22_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0044,;			// X3_TITULO // //"Tabela"
			STR0044,;			// X3_TITSPA //"Tabela"
			STR0044,;			// X3_TITENG //"Tabela"
			STR0045,;			// X3_DESCRIC // //"Codigo da Tabela"
			STR0045,;			// X3_DESCSPA //"Codigo da Tabela"
			STR0045,;			// X3_DESCENG //"Codigo da Tabela"
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'B22->( GetSx8Num("B22","B22_CODTAB") )',;			// X3_RELACAO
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


aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B22_DESCRI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			30,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0046,;			// X3_TITULO // //"Descricao"
			STR0046,;			// X3_TITSPA //"Descricao"
			STR0046,;			// X3_TITENG //"Descricao"
			STR0047,;			// X3_DESCRIC // //"Descricao da Tabela"
			STR0047,;			// X3_DESCSPA //"Descricao da Tabela"
			STR0047,;			// X3_DESCENG //"Descricao da Tabela"
			'@!',;			// X3_PICTURE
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
			'',;			//X3_TELA
			STR0048}) // //"Nome da tabela"

aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B22_VPPP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			STR0049,;			// X3_TITULO // //"US PP Pagto"
			STR0049,;			// X3_TITSPA //"US PP Pagto"
			STR0049,;			// X3_TITENG //"US PP Pagto"
			STR0050,;			// X3_DESCRIC // //"Valor da US Pagamento"
			STR0050,;			// X3_DESCSPA //"Valor da US Pagamento"
			STR0050,;			// X3_DESCENG //"Valor da US Pagamento"
			'@E 9,999.9999',;			// X3_PICTURE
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
			'',;			//X3_TELA
			STR0051,; // //"Indica o valor da US, em atendimentos de "
			STR0052,; // //"pré pagamento, a ser utilizado no "
			STR0053}) // //"PAGAMENTO DO PRESTADOR."


aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B22_VRPP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			STR0054,;			// X3_TITULO // //"US PP Recebt"
			STR0054,;			// X3_TITSPA //"US PP Recebt"
			STR0054,;			// X3_TITENG //"US PP Recebt"
			STR0055,;			// X3_DESCRIC // //"Valor da US Recebimento"
			STR0055,;			// X3_DESCSPA //"Valor da US Recebimento"
			STR0055,;			// X3_DESCENG //"Valor da US Recebimento"
			'@E 9,999.9999',;			// X3_PICTURE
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
			'',;			//X3_TELA
			STR0051,; // //"Indica o valor da US, em atendimentos de "
			STR0056,; // //"pré pagamento, a ser utilizado para "
			STR0057}) // //"COBRANÇA DO BENEFICIARIO."


aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B22_VPCO',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			STR0058,;			// X3_TITULO // //"US CO Pagto"
			STR0058,;			// X3_TITSPA //"US CO Pagto"
			STR0058,;			// X3_TITENG //"US CO Pagto"
			STR0050,;			// X3_DESCRIC // //"Valor da US Pagamento"
			STR0050,;			// X3_DESCSPA //"Valor da US Pagamento"
			STR0050,;			// X3_DESCENG //"Valor da US Pagamento"
			'@E 9,999.9999',;			// X3_PICTURE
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
			'',;			//X3_TELA
			STR0051,; // //"Indica o valor da US, em atendimentos de "
			STR0059,; // //"custo operacional, a ser utilizado no "
			STR0053}) // //"PAGAMENTO DO PRESTADOR."


aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B22_VRCO',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			STR0060,;			// X3_TITULO // //"US CO Recebt"
			STR0060,;			// X3_TITSPA //"US CO Recebt"
			STR0060,;			// X3_TITENG //"US CO Recebt"
			STR0055,;			// X3_DESCRIC // //"Valor da US Recebimento"
			STR0055,;			// X3_DESCSPA //"Valor da US Recebimento"
			STR0055,;			// X3_DESCENG //"Valor da US Recebimento"
			'@E 9,999.9999',;			// X3_PICTURE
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
			'',;			//X3_TELA
			STR0051,; // //"Indica o valor da US, em atendimentos de "
			STR0061,; // //"custo operacional, a ser utilizado para "
			STR0057}) // //"COBRANÇA DO BENEFICIARIO."


aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B22_DATINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0062,;			// X3_TITULO // //"Vig. Inicial"
			STR0062,;			// X3_TITSPA //"Vig. Inicial"
			STR0062,;			// X3_TITENG //"Vig. Inicial"
			STR0063,;			// X3_DESCRIC // //"Vigencia Inicial"
			STR0063,;			// X3_DESCSPA //"Vigencia Inicial"
			STR0063,;			// X3_DESCENG //"Vigencia Inicial"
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
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0064,; // //"Indica a data para que as informações "
			STR0065,; // //"aqui cadastradas entrem em vigor. "
			STR0066,; // //"No momento da utilização destes "
			STR0067,; // //"dados o sistema checa: Data Atual >= "
			STR0068}) // //"Data De  Se SIM a operação é realizada."


aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'B22_DATFIM',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0069,;			// X3_TITULO // //"Vig. Final"
			STR0069,;			// X3_TITSPA //"Vig. Final"
			STR0069,;			// X3_TITENG //"Vig. Final"
			STR0070,;			// X3_DESCRIC // //"Vigencia Final"
			STR0070,;			// X3_DESCSPA //"Vigencia Final"
			STR0070,;			// X3_DESCENG //"Vigencia Final"
			'@D',;			// X3_PICTURE
			'empty(M->B22_DATFIM) .or. M->B22_DATFIM >= M->B22_DATINI',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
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
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0064,; // //"Indica a data para que as informações "
			STR0071,; // //"aqui cadastradas não mais vigorem.  No"
			STR0072,; // //"momento da utilização destes dados o "
			STR0073,; // //"sistema checa: Data Atual >= Data Até "
			STR0074}) // //"Se SIM a operação é abortada."


aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'B22_BANDAP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0075,;			// X3_TITULO // //"Banda Pagto."
			STR0075,;			// X3_TITSPA //"Banda Pagto."
			STR0075,;			// X3_TITENG //"Banda Pagto."
			STR0076,;			// X3_DESCRIC // //"Banda para pagamento"
			STR0076,;			// X3_DESCSPA //"Banda para pagamento"
			STR0076,;			// X3_DESCENG //"Banda para pagamento"
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þ€',;			// X3_RESERV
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
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0077,; // //"Informe o fator que sera utilizado para "
			STR0078,; // //"o calculo da Banda da CBHPM para "
			STR0079,; // //"Pagamento. Exemplo: Para uma redução de "
			STR0080}) // //"banda de 20% coloque neste campo 80."


aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'B22_BANDAR',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0081,;			// X3_TITULO // //"Banda Recto."
			STR0081,;			// X3_TITSPA //"Banda Recto."
			STR0081,;			// X3_TITENG //"Banda Recto."
			STR0082,;			// X3_DESCRIC // //"Banda para recebimento"
			STR0082,;			// X3_DESCSPA //"Banda para recebimento"
			STR0082,;			// X3_DESCENG //"Banda para recebimento"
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
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0077,; // //"Informe o fator que sera utilizado para "
			STR0078,; // //"o calculo da Banda da CBHPM para "
			STR0083,; // //"Cobrança. Exemplo: Para uma redução de "
			STR0080}) // //"banda de 20% coloque neste campo 80."
			
aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B23_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial() ,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0030,;			// X3_TITULO // //"Filial"
			STR0030,;			// X3_TITSPA //"Filial"
			STR0030,;			// X3_TITENG //"Filial"
			STR0084,;			// X3_DESCRIC // //"Filial do Sistema"
			STR0084,;			// X3_DESCSPA //"Filial do Sistema"
			STR0084,;			// X3_DESCENG //"Filial do Sistema"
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


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B23_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0085,;			// X3_TITULO // //"Operadora"
			STR0085,;			// X3_TITSPA //"Operadora"
			STR0085,;			// X3_TITENG //"Operadora"
			STR0085,;			// X3_DESCRIC //"Operadora" //"Operadora"
			STR0085,;			// X3_DESCSPA //"Operadora"
			STR0085,;			// X3_DESCENG //"Operadora"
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



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B23_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0044,;			// X3_TITULO // //"Tabela"
			STR0044,;			// X3_TITSPA //"Tabela"
			STR0044,;			// X3_TITENG //"Tabela"
			STR0045,;			// X3_DESCRIC // //"Codigo da Tabela"
			STR0045,;			// X3_DESCSPA //"Codigo da Tabela"
			STR0045,;			// X3_DESCENG //"Codigo da Tabela"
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


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B23_CDPRRA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0086,;			// X3_TITULO //  //"Cd Proc."
			STR0086,;			// X3_TITSPA //"Cd Proc."
			STR0086,;			// X3_TITENG //"Cd Proc."
			STR0087,;			// X3_DESCRIC // //"Codigo Procedimento"
			STR0087,;			// X3_DESCSPA //"Codigo Procedimento"
			STR0087,;			// X3_DESCENG //"Codigo Procedimento"
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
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
			'',;			//X3_TELA
			STR0088,; // //"Indica o código do procedimento para a"
			STR0089,; // //"rede de atendimento. Este código, "
			STR0090,; // //"normalmente, é o mesmo do informado no"
			STR0091})			 // //"Cod. Tab. Padr."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B23_CODPRO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0092,;			// X3_TITULO // //"Cod Tab Padr"
			STR0092,;			// X3_TITSPA //"Cod Tab Padr"
			STR0092,;			// X3_TITENG //"Cod Tab Padr"
			STR0093,;			// X3_DESCRIC // //"Codigo Tabela Padrao"
			STR0093,;			// X3_DESCSPA //"Codigo Tabela Padrao"
			STR0093,;			// X3_DESCENG //"Codigo Tabela Padrao"
			'@!',;			// X3_PICTURE
			'ExistCpo("BR8",M->B23_CODPAD+M->B23_CODPRO,1) .And. PLSGATNIV(M->B23_CODPAD,M->B23_CODPRO,"B23")',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BRHPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			STR0094,; // //"Indica o código do procedimento, para o "
			STR0095,; // //"qual, serão cadastrados valores "
			STR0096}) // //"específicos."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B23_DESCRI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0046,;			// X3_TITULO // //"Descricao"
			STR0046,;			// X3_TITSPA //"Descricao"
			STR0046,;			// X3_TITENG //"Descricao"
			STR0046,;			// X3_DESCRIC //"Descricao" //"Descricao"
			STR0046,;			// X3_DESCSPA //"Descricao"
			STR0046,;			// X3_DESCENG //"Descricao"
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BR8->(Posicione("BR8",1,xFilial("BR8")+B23->(B23_CODPAD+B23_CODPRO),"BR8_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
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
			'Posicione("BR8",1,xFilial("BR8")+B23->B23_CODPAD+B23->B23_CODPRO,"BR8_DESCRI")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B23_TIPLAN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0097,;			// X3_TITULO //"Tp Lanc Acom"
			STR0097,;			// X3_TITSPA //"Tp Lanc Acom"
			STR0097,;			// X3_TITENG //"Tp Lanc Acom"
			STR0098,;			// X3_DESCRIC // //"Tp Lancamento Acomodacao"
			STR0098,;			// X3_DESCSPA //"Tp Lancamento Acomodacao"
			STR0098,;			// X3_DESCENG //"Tp Lancamento Acomodacao"
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'"2"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0099,;			// X3_CBOX // //"1=Aplicado a todas as acomodacoes;2=Espeficico para uma unica acomodacao"
			STR0099,;			// X3_CBOXSPA //"1=Aplicado a todas as acomodacoes;2=Espeficico para uma unica acomodacao"
			STR0099,;			// X3_CBOXENG //"1=Aplicado a todas as acomodacoes;2=Espeficico para uma unica acomodacao"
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
			STR0100,; // //"Indica o tipo de acomodação para o qual "
			STR0101,; // //"serão válidas as informações abaixo "
			STR0102,; // //"cadastradas. Caso 2=Específico para "
			STR0103,; // //"uma única acomodação, deve ser "
			STR0104,; // //"cadastrado um código no campo "
			STR0105}) // //"Acomodação."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B23_CODACO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0106,;			// X3_TITULO // //"Acomodacao"
			STR0106,;			// X3_TITSPA //"Acomodacao"
			STR0106,;			// X3_TITENG //"Acomodacao"
			STR0106,;			// X3_DESCRIC //'Acomodacao' //"Acomodacao"
			STR0106,;			// X3_DESCSPA //"Acomodacao"
			STR0106,;			// X3_DESCENG //"Acomodacao"
			'@!',;			// X3_PICTURE
			'BI4->(ExistCpo("BI4",M->B23_CODACO,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BI4PLS',;			// X3_F3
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
			'M->B23_TIPLAN=="2"',;			// X3_WHEN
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
			STR0107}) // //"Indica o código do Tipo de Acomodação"


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B23_DESACO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0108,;			// X3_TITULO // //"Ds Acomod."
			STR0108,;			// X3_TITSPA //"Ds Acomod."
			STR0108,;			// X3_TITENG //"Ds Acomod."
			STR0109,;			// X3_DESCRIC // //"Descricao Acomodacao"
			STR0109,;			// X3_DESCSPA //"Descricao Acomodacao"
			STR0109,;			// X3_DESCENG //"Descricao Acomodacao"
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BI4->(Posicione("BI4",1,xFilial("BI4")+B23->B23_CODACO,"BI4_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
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
			'M->B23_TIPLAN=="2"',;			// X3_WHEN
			'Posicione("BI4",1,xFilial("BI4")+B23->B23_CODACO,"BI4_DESCRI")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'B23_USPCO',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			STR0058,;			// X3_TITULO // //"US CO Pagto"
			STR0058,;			// X3_TITSPA //"US CO Pagto"
			STR0058,;			// X3_TITENG //"US CO Pagto"
			STR0050,;			// X3_DESCRIC // //"Valor da US Pagamento"
			STR0050,;			// X3_DESCSPA //"Valor da US Pagamento"
			STR0050,;			// X3_DESCENG //"Valor da US Pagamento"
			'@E 9,999.9999',;			// X3_PICTURE
			'M->B23_USPCO >= 0',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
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
			'M->B23_VRPCO==0',;			// X3_WHEN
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
			STR0051,; // //"Indica o valor da US, em atendimentos de "
			STR0059,; // //"custo operacional, a ser utilizado no "
			STR0053}) // //"PAGAMENTO DO PRESTADOR."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'B23_VRPCO',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0110,;			// X3_TITULO // //"VL CO Pagto"
			STR0110,;			// X3_TITSPA //"VL CO Pagto"
			STR0110,;			// X3_TITENG //"VL CO Pagto"
			STR0111,;			// X3_DESCRIC // //"Valor em R$ Recebimento"
			STR0111,;			// X3_DESCSPA //"Valor em R$ Recebimento"
			STR0111,;			// X3_DESCENG //"Valor em R$ Recebimento"
			'@E 999,999,999.99',;			// X3_PICTURE
			'M->B23_VRPCO >= 0',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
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
			'M->B23_USPCO==0',;			// X3_WHEN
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
			STR0112,; // //"Indica o valor em reais, em atendimentos "
			STR0113,; // //"de custo operacional, a ser PAGO DO "
			STR0114}) // //"PRESTADOR."

aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'B23_USRCO',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			STR0115,;			// X3_TITULO // //"US CO Recto"
			STR0115,;			// X3_TITSPA //"US CO Recto"
			STR0115,;			// X3_TITENG //"US CO Recto"
			STR0055,;			// X3_DESCRIC // //"Valor da US Recebimento"
			STR0055,;			// X3_DESCSPA //"Valor da US Recebimento"
			STR0055,;			// X3_DESCENG //"Valor da US Recebimento"
			'@E 9,999.9999',;			// X3_PICTURE
			'M->B23_USRCO >= 0',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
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
			'M->B23_VRRCO==0',;			// X3_WHEN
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
			STR0051,; // //"Indica o valor da US, em atendimentos de "
			STR0061,; // //"custo operacional, a ser utilizado para "
			STR0057}) // //"COBRANÇA DO BENEFICIARIO."

aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'B23_VRRCO',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0116,;			// X3_TITULO // //"VL CO Recto"
			STR0116,;			// X3_TITSPA //"VL CO Recto"
			STR0116,;			// X3_TITENG //"VL CO Recto"
			STR0111,;			// X3_DESCRIC // //"Valor em R$ Recebimento"
			STR0111,;			// X3_DESCSPA //"Valor em R$ Recebimento"
			STR0111,;			// X3_DESCENG //"Valor em R$ Recebimento"
			'@E 999,999,999.99',;			// X3_PICTURE
			'M->B23_VRRCO >= 0',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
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
			'M->B23_USRCO==0',;			// X3_WHEN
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
			STR0112,; // //"Indica o valor em reais, em atendimentos "
			STR0117,; // //"de custo operacional, a ser COBRADO DO "
			STR0118}) // //"BENEFICIARIO."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'14',;			// X3_ORDEM
			'B23_USPPP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			STR0049,;			// X3_TITULO // //"US PP Pagto"
			STR0049,;			// X3_TITSPA //"US PP Pagto"
			STR0049,;			// X3_TITENG //"US PP Pagto"
			STR0050,;			// X3_DESCRIC // //"Valor da US Pagamento"
			STR0050,;			// X3_DESCSPA //"Valor da US Pagamento"
			STR0050,;			// X3_DESCENG //"Valor da US Pagamento"
			'@E 9,999.9999',;			// X3_PICTURE
			'M->B23_USPPP >= 0',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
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
			'M->B23_VRPPP==0',;			// X3_WHEN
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
			STR0119,; // //"Indica o valor da US, em atendimentos "
			STR0120,; // //"de pré pagamento, a ser utilizado no "
			STR0053}) // //"PAGAMENTO DO PRESTADOR."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'B23_VRPPP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0121,;			// X3_TITULO // //"VL PP Pagto"
			STR0121,;			// X3_TITSPA //"VL PP Pagto"
			STR0121,;			// X3_TITENG //"VL PP Pagto"
			STR0111,;			// X3_DESCRIC // //"Valor em R$ Recebimento"
			STR0111,;			// X3_DESCSPA //"Valor em R$ Recebimento"
			STR0111,;			// X3_DESCENG //"Valor em R$ Recebimento"
			'@E 999,999,999.99',;			// X3_PICTURE
			'M->B23_VRPPP >= 0',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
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
			'M->B23_USPPP==0',;			// X3_WHEN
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
			STR0112,; // //"Indica o valor em reais, em atendimentos "
			STR0122}) // //"de pré pagamento, a ser PAGO DO PRESTADOR."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'B23_USRPP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			STR0123,;			// X3_TITULO // //"US PP Recto"
			STR0123,;			// X3_TITSPA //"US PP Recto"
			STR0123,;			// X3_TITENG //"US PP Recto"
			STR0055,;			// X3_DESCRIC // //"Valor da US Recebimento"
			STR0055,;			// X3_DESCSPA //"Valor da US Recebimento"
			STR0055,;			// X3_DESCENG //"Valor da US Recebimento"
			'@E 9,999.9999',;			// X3_PICTURE
			'M->B23_USRPP >= 0',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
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
			'M->B23_VRRPP==0',;			// X3_WHEN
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
			STR0051,; // //"Indica o valor da US, em atendimentos de "
			STR0056,; // //"pré pagamento, a ser utilizado para "
			STR0057}) // //"COBRANÇA DO BENEFICIARIO."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'B23_VRRPP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0124,;			// X3_TITULO // //"VL PP Recto"
			STR0124,;			// X3_TITSPA //"VL PP Recto"
			STR0124,;			// X3_TITENG //"VL PP Recto"
			STR0111,;			// X3_DESCRIC // //"Valor em R$ Recebimento"
			STR0111,;			// X3_DESCSPA //"Valor em R$ Recebimento"
			STR0111,;			// X3_DESCENG //"Valor em R$ Recebimento"
			'@E 999,999,999.99',;			// X3_PICTURE
			'M->B23_VRRPP >= 0',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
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
			'M->B23_USRPP==0',;			// X3_WHEN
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
			STR0112,; // //"Indica o valor em reais, em atendimentos "
			STR0125,; // //"de pré pagamento, a ser COBRADO DO "
			STR0118}) // //"BENEFICIARIO."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'B23_TPLAN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0126,;			// X3_TITULO // //"Tp Lanc Ope."
			STR0126,;			// X3_TITSPA //"Tp Lanc Ope."
			STR0126,;			// X3_TITENG //"Tp Lanc Ope."
			STR0127,;			// X3_DESCRIC // //"Tp Lancamento Operadora"
			STR0127,;			// X3_DESCSPA //"Tp Lancamento Operadora"
			STR0127,;			// X3_DESCENG //"Tp Lancamento Operadora"
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'"2"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0128,;			// X3_CBOX // //"1=Aplicado a todas as operadoras;2=Especifico para uma unica operadora"
			STR0128,;			// X3_CBOXSPA //"1=Aplicado a todas as operadoras;2=Especifico para uma unica operadora"
			STR0128,;			// X3_CBOXENG //"1=Aplicado a todas as operadoras;2=Especifico para uma unica operadora"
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
			STR0129,; // //"Indica para qual(is) operadora(s) "
			STR0130,; // //"será(ão) válida(as) as informações "
			STR0131,; // //"abaixo cadastradas. Caso 2=Específico "
			STR0132,; // //"para uma única operadora, deve ser "
			STR0133}) // //"cadastrado um cód. no campo Operadora."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'19',;			// X3_ORDEM
			'B23_CODOPE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0085,;			// X3_TITULO // //"Operadora"
			STR0085,;			// X3_TITSPA //"Operadora"
			STR0085,;			// X3_TITENG //"Operadora"
			STR0085,;			// X3_DESCRIC //'Operadora' //"Operadora"
			STR0085,;			// X3_DESCSPA //"Operadora"
			STR0085,;			// X3_DESCENG //"Operadora"
			'@!',;			// X3_PICTURE
			'PlsZero() .And. BA0->(ExistCpo("BA0",M->B23_CODOPE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B89PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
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
			'M->B23_TPLAN=="2"',;			// X3_WHEN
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
			STR0134,; // //"Indica o código da Instituição de Saúde,"
			STR0135,; // //"para a qual, serão válidas as informações "
			STR0043}) // //"abaixo cadastradas."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'20',;			// X3_ORDEM
			'B23_DESOPE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0046,;			// X3_TITULO // //"Descricao"
			STR0046,;			// X3_TITSPA //"Descricao"
			STR0046,;			// X3_TITENG //"Descricao"
			STR0139,;			// X3_DESCRIC // //"Nome da Operora"
			STR0139,;			// X3_DESCSPA //"Nome da Operora"
			STR0139,;			// X3_DESCENG //"Nome da Operora"
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BA0->(Posicione("BA0",1,xFilial("BA0")+B23->B23_CODOPE,"BA0_NOMINT")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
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
			'M->B23_TPLAN=="2"',;			// X3_WHEN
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


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'21',;			// X3_ORDEM
			'B23_TPLANP',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0140,;			// X3_TITULO // //"Tp Lanc Prd."
			STR0140,;			// X3_TITSPA //"Tp Lanc Prd."
			STR0140,;			// X3_TITENG //"Tp Lanc Prd."
			STR0141,;			// X3_DESCRIC // //"Tp Lancamento Produto"
			STR0141,;			// X3_DESCSPA //"Tp Lancamento Produto"
			STR0141,;			// X3_DESCENG //"Tp Lancamento Produto"
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'"2"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0142,;			// X3_CBOX // //"1=Aplicado a todos os produtos;2=Espeficido para um unico Produto"
			STR0142,;			// X3_CBOXSPA //"1=Aplicado a todos os produtos;2=Espeficido para um unico Produto"
			STR0142,;			// X3_CBOXENG //"1=Aplicado a todos os produtos;2=Espeficido para um unico Produto"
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
			STR0143,; // //"Indica para qual(is) produto(s) "
			STR0130,; // //"será(ão) válida(as) as informações "
			STR0131,; // //"abaixo cadastradas. Caso 2=Específico "
			STR0144,; // //"para um único produto, deve ser "
			STR0145,; // //"cadastrado um produto no campo "
			STR0146}) // //"Cod. Produto."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'22',;			// X3_ORDEM
			'B23_CODPLA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0147,;			// X3_TITULO // //"Cod Produto"
			STR0147,;			// X3_TITSPA //"Cod Produto"
			STR0147,;			// X3_TITENG //"Cod Produto"
			STR0148,;			// X3_DESCRIC //'Cod Produto' //"Codigo Produto"
			STR0148,;			// X3_DESCSPA //"Codigo Produto"
			STR0148,;			// X3_DESCENG //"Codigo Produto"
			'@!',;			// X3_PICTURE
			'ExistCpo("BI3", B22->B22_CODINT+M->B23_CODPLA)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BIUPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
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
			'M->B23_TPLANP=="2"',;			// X3_WHEN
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
			STR0149}) // //"Código do Produto"


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'23',;			// X3_ORDEM
			'B23_DESPLA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0150,;			// X3_TITULO // //"Ds Produto"
			STR0150,;			// X3_TITSPA //"Ds Produto"
			STR0150,;			// X3_TITENG //"Ds Produto"
			STR0151,;			// X3_DESCRIC // //"Descricao Produto"
			STR0151,;			// X3_DESCSPA //"Descricao Produto"
			STR0151,;			// X3_DESCENG //"Descricao Produto"
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BI3->(Posicione("BI3",1,xFilial("BI3")+B22->B22_CODINT+B23->B23_CODPLA,"BI3_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'  ',;			// X3_RESERV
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


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 		???
			'24',;			// X3_ORDEM
			'B23_CODPAD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0152,;			// X3_TITULO // //"Cod. Padrao"
			STR0152,;			// X3_TITSPA //"Cod. Padrao"
			STR0152,;			// X3_TITENG //"Cod. Padrao"
			STR0153,;			// X3_DESCRIC // //"Codigo Padrao"
			STR0153,;			// X3_DESCSPA //"Codigo Padrao"
			STR0153,;			// X3_DESCENG //"Codigo Padrao"
			'@!',;			// X3_PICTURE
			'ExistCpo("BR4",M->B23_CODPAD,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'GETMV("MV_PLSTBPD")',;			// X3_RELACAO
			'B41PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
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
			'',;			//X3_TELA
			STR0154,; // //"Indica o código do tipo de tabela a qual "
			STR0155,; // //"as informações aqui cadastradas se "
			STR0156}) // //"referem."



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'25',;			// X3_ORDEM
			'B23_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0157,;			// X3_TITULO // //"Vigencia Ini"
			STR0157,;			// X3_TITSPA //"Vigencia Ini"
			STR0157,;			// X3_TITENG //"Vigencia Ini"
			STR0063,;			// X3_DESCRIC // //"Vigencia Inicial"
			STR0063,;			// X3_DESCSPA //"Vigencia Inicial"
			STR0063,;			// X3_DESCENG //"Vigencia Inicial"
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
			'',;			//X3_TELA
			STR0064,; //"Indica a data para que as informações "
			STR0065,; //"aqui cadastradas entrem em vigor. "
			STR0066,; //"No momento da utilização destes "
			STR0067,; //"dados o sistema checa: Data Atual >= "
			STR0158}) //"Data De. Se SIM a operação é realizada."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'26',;			// X3_ORDEM
			'B23_VIGFIM',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0159,;			// X3_TITULO // //"Vigencia Fim"
			STR0159,;			// X3_TITSPA //"Vigencia Fim"
			STR0159,;			// X3_TITENG //"Vigencia Fim"
			STR0160,;			// X3_DESCRIC // //"Viagencia Final"
			STR0160,;			// X3_DESCSPA //"Viagencia Final"
			STR0160,;			// X3_DESCENG //"Viagencia Final"
			'@D',;			// X3_PICTURE
			'dtos(M->B23_VIGFIM) >= dtos(M->B23_VIGINI)',;			// X3_VALID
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
			'',;			//X3_TELA
			STR0064,; //"Indica a data para que as informações "
			STR0071,; //"aqui cadastradas não mais vigorem.  No"
			STR0072,; //"momento da utilização destes dados o "
			STR0073,;  //"sistema checa: Data Atual >= Data Até "
			STR0074}) //"Se SIM a operação é abortada."



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'27',;			// X3_ORDEM
			'B23_CDNV01',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0161,;			// X3_TITULO // //"Cd Niv 01"
			STR0161,;			// X3_TITSPA //"Cd Niv 01"
			STR0161,;			// X3_TITENG //"Cd Niv 01"
			STR0162,;			// X3_DESCRIC // //"Cd Nivel 01"
			STR0162,;			// X3_DESCSPA //"Cd Nivel 01"
			STR0162,;			// X3_DESCENG //"Cd Nivel 01"
			'@!',;			// X3_PICTURE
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



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'28',;			// X3_ORDEM
			'B23_CDNV02',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0163,;			// X3_TITULO // //"Cd Niv 02"
			STR0163,;			// X3_TITSPA //"Cd Niv 02"
			STR0163,;			// X3_TITENG //"Cd Niv 02"
			STR0164,;			// X3_DESCRIC // //"Cd Nivel 02"
			STR0164,;			// X3_DESCSPA //"Cd Nivel 02"
			STR0164,;			// X3_DESCENG //"Cd Nivel 02"
			'@!',;			// X3_PICTURE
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


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'29',;			// X3_ORDEM
			'B23_CDNV03',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0165,;			// X3_TITULO // //"Cd Niv 03"
			STR0165,;			// X3_TITSPA //"Cd Niv 03"
			STR0165,;			// X3_TITENG //"Cd Niv 03"
			STR0166,;			// X3_DESCRIC // //"Cd Nivel 03"
			STR0166,;			// X3_DESCSPA //"Cd Nivel 03"
			STR0166,;			// X3_DESCENG //"Cd Nivel 03"
			'@!',;			// X3_PICTURE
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


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'30',;			// X3_ORDEM
			'B23_CDNV04',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0167,;			// X3_TITULO // //"Cd Niv 04"
			STR0167,;			// X3_TITSPA //"Cd Niv 04"
			STR0167,;			// X3_TITENG //"Cd Niv 04"
			STR0168,;			// X3_DESCRIC // //"Cd Nivel 04"
			STR0168,;			// X3_DESCSPA //"Cd Nivel 04"
			STR0168,;			// X3_DESCENG //"Cd Nivel 04"
			'@!',;			// X3_PICTURE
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


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'31',;			// X3_ORDEM
			'B23_NIVEL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0169,;			// X3_TITULO // //"Nivel"
			STR0169,;			// X3_TITSPA //"Nivel"
			STR0169,;			// X3_TITENG //"Nivel"
			STR0169,;			// X3_DESCRIC //"Nivel" //"Nivel"
			STR0169,;			// X3_DESCSPA //"Nivel"
			STR0169,;			// X3_DESCENG //"Nivel"
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'‘€',;			// X3_RESERV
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



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'32',;			// X3_ORDEM
			'B23_BANDAP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0075,;			// X3_TITULO // //"Banda Pagto."
			STR0075,;			// X3_TITSPA //"Banda Pagto."
			STR0075,;			// X3_TITENG //"Banda Pagto."
			STR0076,;			// X3_DESCRIC // //"Banda para pagamento"
			STR0076,;			// X3_DESCSPA //"Banda para pagamento"
			STR0076,;			// X3_DESCENG //"Banda para pagamento"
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
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0077,; // //"Informe o fator que sera utilizado para "
			STR0170,; // //"o calculo da Banda da CBHPM para Paga-"
			STR0171,; // //"mento. Exemplo: Para uma redução de "
			STR0080}) // //"banda de 20% coloque neste campo 80."


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'33',;			// X3_ORDEM
			'B23_BANDAR',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0081,;			// X3_TITULO // //"Banda Recto."
			STR0081,;			// X3_TITSPA //"Banda Recto."
			STR0081,;			// X3_TITENG //"Banda Recto."
			STR0082,;			// X3_DESCRIC // //"Banda para recebimento"
			STR0082,;			// X3_DESCSPA //"Banda para recebimento"
			STR0082,;			// X3_DESCENG //"Banda para recebimento"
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
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0077,; // //"Informe o fator que sera utilizado para "
			STR0172,; // //"o calculo da Banda da CBHPM para Cobran-"
			STR0173,; // //"ça. Exemplo: Para uma redução de "
			STR0080}) // //"banda de 20% coloque neste campo 80."
			
aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B24_FILIAL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial() ,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			STR0030,;		// X3_TITULO // //"Filial"
			STR0030,;	// X3_TITSPA //"Filial"
			STR0030,;		// X3_TITENG //"Filial"
			STR0084,;			// X3_DESCRIC // //"Filial do Sistema"
			STR0084,;			// X3_DESCSPA //"Filial do Sistema"
			STR0084,;			// X3_DESCENG //"Filial do Sistema"
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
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



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B24_CODIGO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			STR0174,;			// X3_TITULO // //"Codigo"
			STR0174,;			// X3_TITSPA //"Codigo"
			STR0174,;			// X3_TITENG //"Codigo"
			"Código RDA",;			// X3_DESCRIC // //"Codigo RDA"
			"Código RDA",;			// X3_DESCSPA //"Codigo RDA"
			"Código RDA",;			// X3_DESCENG //"Codigo RDA"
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



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B24_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0176,;			// X3_TITULO // //"Tab.Preco"
			STR0176,;			// X3_TITSPA //'Tab.Preco' //"Tab.Preco"
			STR0176,;			// X3_TITENG //'Tab.Preco' //"Tab.Preco"
			STR0176,;			// X3_DESCRIC //'Tab.Preco' //"Tab.Preco"
			STR0176,;			// X3_DESCSPA //'Tab.Preco' //"Tab.Preco"
			STR0176,;			// X3_DESCENG //'Tab.Preco' //"Tab.Preco"
			'@!',;			// X3_PICTURE
			'PLSVLDB24()',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			STR0177}) // //"Informe o código da Tabela de Preço"
			
			
aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 		???
			'04',;			// X3_ORDEM
			'B24_DESTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0046,;			// X3_TITULO // //"Descricao"
			STR0046,;			// X3_TITSPA //"Descricao"
			STR0046,;			// X3_TITENG //"Descricao"
			"Descrição da Tabela",;			// X3_DESCRIC // //"Descricao da unidade"
			"Descrição da Tabela",;			// X3_DESCSPA //"Descricao da unidade"
			"Descrição da Tabela",;			// X3_DESCENG //"Descricao da unidade"
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'B22->(Posicione("B22",1,xFilial("B22")+B24->(B24_CODINT+B24_TABPRE),"B22_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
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


aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B24_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0179,;			// X3_TITULO // //"Vig.Inicial"
			STR0179,;			// X3_TITSPA //"Vig.Inicial"
			STR0179,;			// X3_TITENG //"Vig.Inicial"
			STR0063,;			// X3_DESCRIC // //"Vigencia Inicial"
			STR0063,;			// X3_DESCSPA //"Vigencia Inicial"
			STR0063,;			// X3_DESCENG //"Vigencia Inicial"
			'@D',;			// X3_PICTURE
			'PlsVldB24()',;			// X3_VALID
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
			'',;			//X3_TELA
			STR0064,; // //"Indica a data para que as informações "
			STR0065,; // //"aqui cadastradas entrem em vigor. "
			STR0066,; // //"No momento da utilização destes "
			STR0067,; // //"dados o sistema checa: Data Atual >= "
			STR0068}) // //"Data De  Se SIM a operação é realizada."



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B24_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0180,;			// X3_TITULO // //"Vig.Final"
			STR0180,;			// X3_TITSPA //"Vig.Final"
			STR0180,;			// X3_TITENG //"Vig.Final"
			STR0070,;			// X3_DESCRIC // //"Vigencia Final"
			STR0070,;			// X3_DESCSPA //"Vigencia Final"
			STR0070,;			// X3_DESCENG //"Vigencia Final"
			'@D',;			// X3_PICTURE
			'PlsVldB24()',;			// X3_VALID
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
			'',;			//X3_TELA
			STR0064,; //"Indica a data para que as informações "
			STR0071,; //"aqui cadastradas não mais vigorem.  No"
			STR0072,;  //"momento da utilização destes dados o "
			STR0073,; //"sistema checa: Data Atual >= Data Até "
			STR0074}) //"Se SIM a operação é abortada."


aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B24_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0085,;			// X3_TITULO // //"Operadora"
			STR0085,;			// X3_TITSPA //"Operadora"
			STR0085,;			// X3_TITENG //"Operadora"
			STR0085,;			// X3_DESCRIC //"Operadora" //"Operadora"
			STR0085,;			// X3_DESCSPA //"Operadora"
			STR0085,;			// X3_DESCENG //"Operadora"
			'@R !.!!!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodInt',;			// X3_RELACAO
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


aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B24_CODLOC',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0181,;			// X3_TITULO // //"Codigo Local"
			STR0181,;			// X3_TITSPA //"Codigo Local"
			STR0181,;			// X3_TITENG //"Codigo Local"
			STR0182,;			// X3_DESCRIC // //"Cod.Local de Atendimento"
			STR0182,;			// X3_DESCSPA //"Cod.Local de Atendimento"
			STR0182,;			// X3_DESCENG //"Cod.Local de Atendimento"
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodLoc',;			// X3_RELACAO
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
						
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua( Len(aSX3) )
SX3->( DbSetOrder(2) )
dBSelectArea("SX3")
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
		IncProc(STR0033) // //"Atualizando Dicionário de Dados..."
	EndIf
next i

If lSX3
	cTexto := STR0034+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) // //"Foram alteradas as estruturas das seguintes tabelas : "
	cTexto += STR0035+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) // //"Sendo criados/alterados os seguintes campos: "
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

aAdd(aSIX,{	'B22',; 		// INDICE
			'1',;			// ORDEM
			'B22_FILIAL + B22_CODINT + B22_CODTAB',;			// CHAVE
			STR0183,;			// DESCRICAO // // //"Operadora + Tabela"
			STR0183,;			// DESCSPA // //"Operadora + Tabela"
			STR0183,;			// DESCENG // //"Operadora + Tabela"
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})

aAdd(aSIX,{	'B22',; 		// INDICE
			'2',;			// ORDEM
			'B22_FILIAL + B22_DESCRI',;			// CHAVE
			STR0046,;			// DESCRICAO // // //"Descricao"
			STR0046,;			// DESCSPA //'Descricao' //"Descricao"
			STR0046,;			// DESCENG //'Descricao' //"Descricao"
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})

aAdd(aSIX,{	'B23',; 		// INDICE
			'1',;			// ORDEM
			'B23_FILIAL + B23_CODINT + B23_CODTAB + B23_CODPAD + B23_CODPRO + B23_NIVEL',;			// CHAVE
			STR0184,;			// DESCRICAO  //"Operadora + Tabela + Cod. Padrao + Cod Tab Padr + Nivel"
			STR0184,;			// DESCSPA  //"Operadora + Tabela + Cod. Padrao + Cod Tab Padr + Nivel"
			STR0184,;			// DESCENG  //"Operadora + Tabela + Cod. Padrao + Cod Tab Padr + Nivel"
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})

aAdd(aSIX,{	'B23',; 		// INDICE
			'2',;			// ORDEM
			'B23_FILIAL + B23_CODINT + B23_CODTAB + B23_CDPRRA',;			// CHAVE
			STR0185,;			// DESCRICAO //"Operadora + Tabela + Cd Proc."
			STR0185,;			// DESCSPA  //"Operadora + Tabela + Cd Proc."
			STR0185,;			// DESCENG  //"Operadora + Tabela + Cd Proc."
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})

aAdd(aSIX,{	'B23',; 		// INDICE
			'3',;			// ORDEM
			'B23_FILIAL + B23_CODINT + B23_CODPAD + B23_CODPRO + B23_CODOPE + B23_CODACO',;			// CHAVE
			STR0186,;			// DESCRICAO  //"Operadora + Cod. Padrao + Cod Tab Padr + Operadora + Acom"
			STR0186,;			// DESCSPA //"Operadora + Cod. Padrao + Cod Tab Padr + Operadora + Acom"
			STR0186,;			// DESCENG //"Operadora + Cod. Padrao + Cod Tab Padr + Operadora + Acom"
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})

aAdd(aSIX,{	'B23',; 		// INDICE
			'4',;			// ORDEM
			'B23_FILIAL + B23_CODINT + B23_CODTAB + B23_CODPAD + B23_CDNV01 + B23_NIVEL',;			// CHAVE
			STR0187,;			// DESCRICAO  //"Operadora + Tabela + Cod. Padrao + Cd Niv 01 + Nivel"
			STR0187,;			// DESCSPA //"Operadora + Tabela + Cod. Padrao + Cd Niv 01 + Nivel"
			STR0187,;			// DESCENG //"Operadora + Tabela + Cod. Padrao + Cd Niv 01 + Nivel"
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})

aAdd(aSIX,{	'B23',; 		// INDICE
			'5',;			// ORDEM
			'B23_FILIAL + B23_CODINT + B23_CODTAB + B23_CODPAD + B23_CDNV02 + B23_NIVEL',;			// CHAVE
			STR0188,;			// DESCRICAO //"Operadora + Tabela + Cod. Padrao + Cd Niv 02 + Nivel"
			STR0188,;			// DESCSPA  //"Operadora + Tabela + Cod. Padrao + Cd Niv 02 + Nivel"
			STR0188,;			// DESCENG  //"Operadora + Tabela + Cod. Padrao + Cd Niv 02 + Nivel"
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})

aAdd(aSIX,{	'B23',; 		// INDICE
			'6',;			// ORDEM
			'B23_FILIAL + B23_CODINT + B23_CODTAB + B23_CODPAD + B23_CDNV03 + B23_NIVEL',;			// CHAVE
			STR0189,;			// DESCRICAO //"Operadora + Tabela + Cod. Padrao + Cd Niv 03 + Nivel"
			STR0189,;			// DESCSPA //"Operadora + Tabela + Cod. Padrao + Cd Niv 03 + Nivel"
			STR0189,;			// DESCENG //"Operadora + Tabela + Cod. Padrao + Cd Niv 03 + Nivel"
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})

aAdd(aSIX,{	'B23',; 		// INDICE
			'7',;			// ORDEM
			'B23_FILIAL + B23_CODINT + B23_CODTAB + B23_CODPAD + B23_CDNV04 + B23_NIVEL',;			// CHAVE
			STR0190,;			// DESCRICAO //"Operadora + Tabela + Cod. Padrao + Cd Niv 04 + Nivel"
			STR0190,;			// DESCSPA //"Operadora + Tabela + Cod. Padrao + Cd Niv 04 + Nivel"
			STR0190,;			// DESCENG //"Operadora + Tabela + Cod. Padrao + Cd Niv 04 + Nivel"
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})

aAdd(aSIX,{	'B24',; 		// INDICE
			'1',;			// ORDEM
			'B24_FILIAL + B24_CODIGO + B24_CODINT + B24_CODLOC + B24_TABPRE',;			// CHAVE
			STR0191,;			// DESCRICAO  //"Codigo + Operadora + Codigo Local + Cod.Tab.Preco"
			STR0191,;			// DESCSPA //"Codigo + Operadora + Codigo Local + Cod.Tab.Preco"
			STR0191,;			// DESCENG //"Codigo + Operadora + Codigo Local + Cod.Tab.Preco"
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})
				
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

cTexto += STR0038+CHR(13)+CHR(10) //"Indices atualizados  : "	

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
				cTexto += +CHR(13)+CHR(10)+(STR0207+cAlias)+CHR(13)+CHR(10) //"Alias - "
			EndIf
			
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			
			cTexto  += (STR0036 + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10)) // // //"Índice "
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc(STR0192)  //  //"Atualizando dicionário de indices..."
	EndIf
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

aAdd(aSX7,{	'B23_CODACO',; 		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BI4->BI4_DESCRI',;			// X7_REGRA
			'B23_DESACO',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BI4',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BI4")+M->B23_CODACO',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})


aAdd(aSX7,{	'B23_CODOPE',; 		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BA0->BA0_NOMINT',;			// X7_REGRA
			'B23_DESOPE',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BA0',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BA0")+M->B23_CODOPE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})


aAdd(aSX7,{	'B23_CODPLA',; 		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BI3->BI3_DESCRI',;			// X7_REGRA
			'B23_DESPLA',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BI3',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BI3")+B22->B22_CODINT+M->B23_CODPLA',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})


aAdd(aSX7,{	'B23_CODPRO',; 		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BR8->BR8_DESCRI',;			// X7_REGRA
			'B23_DESCRI',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BR8',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BR8")+M->B23_CODPAD+M->B23_CODPRO',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})


aAdd(aSX7,{	'B23_CODPRO',; 		// X7_CAMPO
			'002',;			// X7_SEQUENC
			'BR8->BR8_NIVEL',;			// X7_REGRA
			'B23_NIVEL',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})


aAdd(aSX7,{	'B23_TIPLAN',; 		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'""',;			// X7_REGRA
			'B23_CODACO',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'M->B23_TIPLAN <> "2"',;			// X7_CONDIC
			'S'})


aAdd(aSX7,{	'B23_TIPLAN',; 		// X7_CAMPO
			'002',;			// X7_SEQUENC
			'""',;			// X7_REGRA
			'B23_DESACO',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'M->B23_TIPLAN <> "2"',;			// X7_CONDIC
			'S'})


aAdd(aSX7,{	'B23_TPLAN',; 		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'""',;			// X7_REGRA
			'B23_CODOPE',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'M->B23_TPLAN <> "2"',;			// X7_CONDIC
			'S'})


aAdd(aSX7,{	'B23_TPLAN',; 		// X7_CAMPO
			'002',;			// X7_SEQUENC
			'""',;			// X7_REGRA
			'B23_DESOPE',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'M->B23_TPLAN <> "2"',;			// X7_CONDIC
			'S'})


aAdd(aSX7,{	'B23_TPLANP',; 		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'""',;			// X7_REGRA
			'B23_CODPLA',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'M->B23_TPLANP <> "2"',;			// X7_CONDIC
			'S'})

aAdd(aSX7,{	'B23_TPLANP',; 		// X7_CAMPO
			'002',;			// X7_SEQUENC
			'""',;			// X7_REGRA
			'B23_DESPLA',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'M->B23_TPLANP <> "2"',;			// X7_CONDIC
			'S'})
			
aAdd(aSX7,{	'B24_TABPRE',; 		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'B24_DESTAB',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B24")+M->B24_CODINT+M->B24_TABPRE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			
     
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
		IncProc(STR0193) //"Atualizando Gatilhos..."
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
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

SXB->(DbSetOrder(1))
If SXB->( MsSeek("BRHPLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BRHPLS"
		SXB->( RecLock("SXB", .F.) )
		SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"BRHPLS",; 		//XB_ALIAS
'1',;			// XB_TIPO
'01',;			// XB_SEQ
'RE',;			// XB_COLUNA
STR0194,;			// XB_DESCRI // // //"Tabela Padrao"
STR0194,;			// XB_DESCSPA //'Tabela Padrao' //"Tabela Padrao"
STR0194,;			// XB_DESCENG //'Tabela Padrao' //"Tabela Padrao"
'BR8',;			// XB_CONTEM
''})


aAdd(aSXB,{	"BRHPLS",; 		//XB_ALIAS
'2',;			// XB_TIPO
'01',;			// XB_SEQ
'01',;			// XB_COLUNA
STR0195,;			// XB_DESCRI // // //"Descr. Procedimento"
STR0195,;			// XB_DESCSPA //'Descr. Procedimento' //"Descr. Procedimento"
STR0195,;			// XB_DESCENG //'Descr. Procedimento' //"Descr. Procedimento"
'PLSPESPROC(M->B23_CODPAD,.T.)',;			// XB_CONTEM
''})

aAdd(aSXB,{	"BRHPLS",; 		//XB_ALIAS
'5',;			// XB_TIPO
'01',;			// XB_SEQ
'01',;			// XB_COLUNA
'',;			// XB_DESCRI
'',;			// XB_DESCSPA
'',;			// XB_DESCENG
'BR8_CODPSA',;			// XB_CONTEM
''})

SXB->(DbSetOrder(1))
If SXB->( MsSeek("B90PLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "B90PLS"
		SXB->( RecLock("SXB", .F.) )
		SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS
'1',;			// XB_TIPO
'01',;			// XB_SEQ
'DB',;			// XB_COLUNA
STR0196,;			// XB_DESCRI // // //"Tabela de Preco"
STR0196,;			// XB_DESCSPA //'Tabela de Preco' //"Tabela de Preco"
STR0196,;			// XB_DESCENG //'Tabela de Preco' //"Tabela de Preco"
'B22',;			// XB_CONTEM
''})

aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS
'2',;			// XB_TIPO
'01		',;			// XB_SEQ
'02',;			// XB_COLUNA
STR0046,;			// XB_DESCRI // // //"Descricao"
STR0046,;			// XB_DESCSPA //'Descricao' //"Descricao"
STR0046,;			// XB_DESCENG //'Descricao' //"Descricao"
'',;			// XB_CONTEM
''})

aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS
'2',;			// XB_TIPO
'02',;			// XB_SEQ
'01',;			// XB_COLUNA
STR0174,;			// XB_DESCRI // // //"Codigo"
STR0174,;			// XB_DESCSPA //'Codigo' //"Codigo"
STR0174,;			// XB_DESCENG //'Codigo' //"Codigo"
'',;			// XB_CONTEM
''})

aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS
'4',;			// XB_TIPO
'01',;			// XB_SEQ
'01',;			// XB_COLUNA
STR0174,;			// XB_DESCRI // // //"Codigo"
STR0174,;			// XB_DESCSPA //'Codigo' //"Codigo"
STR0174,;			// XB_DESCENG //'Codigo' //"Codigo"
'B22_CODTAB',;			// XB_CONTEM
''})

aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS
'4',;			// XB_TIPO
'01',;			// XB_SEQ
'02',;			// XB_COLUNA
STR0046,;			// XB_DESCRI // // //"Descricao"
STR0046,;			// XB_DESCSPA //'Descricao' //"Descricao"
STR0046,;			// XB_DESCENG //'Descricao' //"Descricao"
'B22_DESCRI',;			// XB_CONTEM
''})

aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS
'4',;			// XB_TIPO
'01',;			// XB_SEQ
'03',;			// XB_COLUNA
STR0062,;			// XB_DESCRI // // //"Vig. Inicial"
STR0062,;			// XB_DESCSPA //'Vig. Inicial' //"Vig. Inicial"
STR0062,;			// XB_DESCENG //'Vig. Inicial' //"Vig. Inicial"
'B22_DATINI',;			// XB_CONTEM
''})

aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS
'4',;			// XB_TIPO
'01',;			// XB_SEQ
'04',;			// XB_COLUNA
STR0069,;			// XB_DESCRI // // //"Vig. Final"
STR0069,;			// XB_DESCSPA //'Vig. Final' //"Vig. Final"
STR0069,;			// XB_DESCENG //'Vig. Final' //"Vig. Final"
'B22_DATFIM',;			// XB_CONTEM
''})

aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS
'4',;			// XB_TIPO
'02',;			// XB_SEQ
'01',;			// XB_COLUNA
STR0174,;			// XB_DESCRI // //'Codigo' //"Codigo"
STR0174,;			// XB_DESCSPA // //"Codigo"
STR0174,;			// XB_DESCENG //'Codigo' //"Codigo"
'B22_CODTAB',;			// XB_CONTEM
''})

aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS
'4',;			// XB_TIPO
'02',;			// XB_SEQ
'02',;			// XB_COLUNA
STR0046,;			// XB_DESCRI //"Descricao"
STR0046,;			// XB_DESCSPA //"Descricao"
STR0046,;			// XB_DESCENG //"Descricao"
'B22_DESCRI',;			// XB_CONTEM
''})

aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS
'4',;			// XB_TIPO
'02',;			// XB_SEQ
'03',;			// XB_COLUNA
STR0062,;			// XB_DESCRI // // //"Vig. Inicial"
STR0062,;			// XB_DESCSPA //'Vig. Inicial' //"Vig. Inicial"
STR0062,;			// XB_DESCENG //'Vig. Inicial' //"Vig. Inicial"
'B22_DATINI',;			// XB_CONTEM
''})

aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS
'4',;			// XB_TIPO
'03',;			// XB_SEQ
'04',;			// XB_COLUNA
STR0069,;			// XB_DESCRI // // //"Vig. Final"
STR0069,;			// XB_DESCSPA //'Vig. Final' //"Vig. Final"
STR0069,;			// XB_DESCENG //'Vig. Final' //"Vig. Final"
'B22_DATFIM',;			// XB_CONTEM
''})

aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS
'5',;			// XB_TIPO
'01',;			// XB_SEQ
'01',;			// XB_COLUNA
'',;			// XB_DESCRI
'',;			// XB_DESCSPA
'',;			// XB_DESCENG
'B22->B22_CODTAB',;			// XB_CONTEM
''})

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	
	If !MsSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	Endif
	cTexto += aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]+CHR(13)+CHR(10)
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc(STR0039) //"Atualizando dicionário de consultas..."
Next i

cTexto := STR0040+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) //"Foram alteradas/criadas as seguintes consultas: "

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

aAdd(aSX2,{	"B22",;								// Chave
			cPath,;								// Path
			"B22"+Substr(RetSqlName("BA1"),4),;// Arquivo
			STR0199,; //"Tabelas de Preços"
			STR0199,;								// Nome Espanhol //"Tabelas de Preços"
			STR0199,;								// nome ingles //"Tabelas de Preços"
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"",;								// Unico
			"N",;								// PYME
			33})								// Modulo
			
aAdd(aSX2,{	"B23",;								// Chave
			cPath,;								// Path
			"B23"+Substr(RetSqlName("BA1"),4),;	// Arquivo
			STR0200,;		 //"Itens da Tabela de Preços"
			STR0200,;								// Nome Espanhol //"Itens da Tabela de Preços"
			STR0200,;								// nome ingles //"Itens da Tabela de Preços"
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"",;								// Unico
			"N",;								// PYME
			33})								// Modulo
			
aAdd(aSX2,{	"B24",;								// Chave
			cPath,;								// Path
			"B24"+Substr(RetSqlName("BA1"),4),;	// Arquivo
			STR0201,;	// //"RDA x Local x Tabela de Preços"
			STR0201,;	// Nome Espanhol //"RDA x Local x Tabela de Preços"
			STR0201,;	// nome ingles //"RDA x Local x Tabela de Preços"
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"",;								// Unico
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
		IncProc(STR0033+aSX2[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := "As seguintes tabelas foram criadas/alteradas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) // 
EndIf

Return cTexto
