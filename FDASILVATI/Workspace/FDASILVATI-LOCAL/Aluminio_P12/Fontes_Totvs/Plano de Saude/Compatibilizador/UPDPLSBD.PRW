#INCLUDE "protheus.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE 'APWEBEX.CH' 
#DEFINE X3_NAOUSADO 	'€€€€€€€€€€€€€€€'
#DEFINE X3_USADO 	 	'€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV 	'þÀ'
#DEFINE X3_RESERV1 	'ÿÀ'
#DEFINE X3_OBRIGAT	'€'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSBD()³ Autor ³ Microsiga             ³ Data ³ 20.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas		    				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSBD()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0   := {}
Local lOpen       := .F.
Private nModulo   := 33 // modulo SIGAHSP
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd  := NIL
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados" //
Private cCompat   := "UPDPLSBD"
Private cFnc      := "THKQMH"
Private cRef      := "Especialidade x Profissional"
Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,") //
aadd(aSays,"e demais ajustes referentes no chamado abaixo:")  //"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   Chamado: " + cFnc) //"   FNC: "
aadd(aSays,"   Referência: " + cRef) //
aadd(aSays," ")
aadd(aSays, "Atenção: efetuar backup dos dicionários e do banco de dados previamente ") //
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
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|" // //
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....") //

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
		nModulo := 33 // modulo SIGAHSP
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa: " + aRecnoSM0[nI][2]+CHR(13)+CHR(10) // //
		
		ProcRegua(8)
		
		Begin Transaction
		
			IncProc("Atualizando dicionário de tabelas...") //
			cTexto += PlsAtuSX2()

			IncProc("Atualizando dicionário de tabelas...") //
			cTexto += PlsAtuSIX()
		                   
			IncProc("Atualizando dicionário de campos...")  //
			cTexto += PlsAtuSX3()

	        IncProc("Atualizando dicionário de consultas padrões...")
		    cTexto += PLSAtuSXB()		

			IncProc("Atualizando dicionário de gatilhos...")
			cTexto += PLSAtuSX7()
			
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc("Atualização concluída." +"["+aArqUpd[nx]+"]") //
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " + aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela." ,{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " +aArqUpd[nx] +CHR(13)+CHR(10) //
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto // //
		
		If !lSel
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização" // //
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE "Chamado: "+" ["+cFnc+"]"+ "Referência: "  From 3,0 to 340,417 PIXEL // //"   FNC: "###"   Referência: "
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
	Aviso( "Compatibilizador de Dicionários x Banco de dados", "Atenção: Não foi possível abrir o arquivo de empresas!", { "Ok" }, 2 ) //######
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
Local cTitulo  := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},"Atualizando estruturas. Aguarde... ","Atenção!",.F.)}  //[" //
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
		Aviso( cTitulo, "Não existe bancos a consultar", {"Ok"} ) // //
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ","Grupo Emp","Descrição","Código","Empresa","Unidade","Filial","Descrição","Recno" ; //#####################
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
	
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ; //
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSXI ºAutor  ³Microsiga           º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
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
                                          
aAdd(aSIX,{	'BQ1',; 								// INDICE
			'1',;		   							// ORDEM
			'BQ1_FILIAL + BQ1_CODIGO + BQ1_CODESP ',;// CHAVE
			"Operadora + Profissional + Especialidade ",;	   		// DESCRICAO
			"",;									// DESCSPA
			"",;									// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BD5',; 								// INDICE
			'G',;		   							// ORDEM
			'BD5_FILIAL + BD5_NRLBOR ',;// CHAVE
			"Operadora + LiberaÇÃo Origem ",;	   		// DESCRICAO
			"",;									// DESCSPA
			"",;									// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'BE4',; 								// INDICE
			'F',;		   							// ORDEM
			'BE4_FILIAL + BE4_GUIINT',;// CHAVE
			"Operadora + SolicitaÇÃo InternaÇÃo ",;	   		// DESCRICAO
			"",;									// DESCSPA
			"",;									// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

cTexto += "Indices atualizados  : "	+CHR(13)+CHR(10) //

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
				cTexto += +CHR(13)+CHR(10)+( "Alias - "+cAlias )+CHR(13)+CHR(10) //
			EndIf
			
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			
			cTexto  += ("Índice " + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10)) //
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc("Atualizando dicionário de indices...") //
	EndIf
Next i

Return(cTexto+CHR(13)+CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSX2 ºAutor  ³Microsiga           º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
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

aAdd( aSX2, {'BQ1',;
			cPath,;
			'BQ1'+Substr(RetSqlName("BA1"),4),;
			'Especialidade x Profissional',;
			"",;				// Nome Espanhol
			"",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"E",;								// ModoUn
			"E",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"BQ1_FILIAL+BQ1_CODINT+BQ1_CODIGO+BQ1_CODESP",;// Unico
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
		IncProc("Atualizando arquivo ("+aSX2[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := "As seguintes tabelas foram criadas/alteradas no SX2 : " +CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) // 
EndIf

Return cTexto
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

aAdd(aSXB,{ "BQ1PLS",; 		// Alias
			"1",;			// Tipo
			"01",;			// Sequencia
			"DB",;			// Coluna
			"Especialidade",;	// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"BAQ"})			// Contem

aAdd(aSXB,{ "BQ1PLS",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Operadora+Codigo",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			''})		// Contem

aAdd(aSXB,{ "BQ1PLS",; // Alias
			"2",;		// Tipo
			"02",;		// Sequencia
			"02",;		// Coluna
			"Descricao",; // Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			''})		// Contem

aAdd(aSXB,{ "BQ1PLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Operadora",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BAQ->BAQ_CODINT"})		// Contem       

aAdd(aSXB,{ "BQ1PLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"02",;		// Coluna
			"Codigo",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'BAQ->BAQ_CODESP' } )		// Contem

aAdd(aSXB,{ "BQ1PLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"03",;		// Coluna
			"Descricao",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'BAQ->BAQ_DESCRI'})		// Contem

aAdd(aSXB,{ "BQ1PLS",; // Alias
			"4",;		// Tipo
			"02",;		// Sequencia
			"04",;		// Coluna
			"Operadora",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BAQ->BAQ_CODINT"})		// Contem

aAdd(aSXB,{ "BQ1PLS",; // Alias
			"4",;		// Tipo
			"02",;		// Sequencia
			"05",;		// Coluna
			"Codigo",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BAQ->BAQ_CODESP"})	// Contem

aAdd(aSXB,{ "BQ1PLS",; // Alias
			"4",;		// Tipo
			"02",;		// Sequencia
			"06",;		// Coluna
			"Descricao           ",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BAQ->BAQ_DESCRI"})	// Contem

aAdd(aSXB,{ "BQ1PLS",; // Alias
			"5",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BAQ->BAQ_CODESP"})	// Contem
////////////////////////////////////////////////////////////////////////////////////////////
aAdd(aSXB,{ "BQ1PL1",; 		// Alias
			"1",;			// Tipo
			"01",;			// Sequencia
			"DB",;			// Coluna
			"Especialidade",;	// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"BQ1"})			// Contem

aAdd(aSXB,{ "BQ1PL1",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Codigo",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			''})		// Contem

aAdd(aSXB,{ "BQ1PL1",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Codigo",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'BQ1->BQ1_CODESP' } )		// Contem

aAdd(aSXB,{ "BQ1PL1",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"02",;		// Coluna
			"Descricao",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'BQ1->BQ1_DESCRI'})		// Contem

aAdd(aSXB,{ "BQ1PL1",; // Alias
			"5",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BQ1->BQ1_CODESP"})	// Contem


aAdd(aSXB,{ "BQ1PL1",; // Alias
			"6",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"@#PlsFilEsp()"})	// Contem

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
	IncProc("Atualizando dicionário de consultas...")
Next i

cTexto := "Foram alteradas/criadas as seguintes consultas: "+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) //

Return(cTexto)			

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSAtuSX7 ºAutor  ³Totvs		         º Data ³  21/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX7()
Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC", "X7_PROPRI"}

aAdd(aSX7,{	'BQ1_CODESP' ,;		// X7_CAMPO
			'001',;				// X7_SEQUENC
			'BAQ->BAQ_DESCRI',;	// X7_REGRA
			'BQ1_DESCRI',;		// X7_CDOMIN
			'P',;				// X7_TIPO
			'S',;				// X7_SEEK
			'BAQ',;				// X7_ALIAS
			1,;					// X7_ORDEM
			'xFilial("BAQ")+M->BQ1_CODINT+M->BQ1_CODESP',;// X7_CHAVE
			'',;				// X7_CONDIC
			'S'})				//X7_PROPRI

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
		IncProc("Atualizando Gatilhos...")
	EndIf
Next i

Return("")
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSX3 ºAutor  ³Microsiga           º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()
Local aSX3           := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := "SX3 - Dicionário de Campos" + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)  //
Local cAlias         := "" 

aAdd(aSX3,{	'BQ1',; 		// X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'BQ1_FILIAL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Filial',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Filial do sistema',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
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
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Filial do sistema",;
			"                                       "})

aAdd(aSX3,{	'BQ1',; 		// X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'BQ1_CODINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			4,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Operadora',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Operadora padrão',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'PlsintPad()',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'S',;			// X3_OBRIGAT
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
			'',;			// X3_TELA
			"Informe a operadora padrão corresponden",;
			"te"})

aAdd(aSX3,{	'BQ1',; 		// X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'BQ1_CODIGO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cód. Prof.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Código do Profissional',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'BB0->BB0_CODIGO',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'N',;			// X3_OBRIGAT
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
			'',;			// X3_TELA
			"Informe o código do profissional corres",;
			"pondente"})

aAdd(aSX3,{	'BQ1',; 		// X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'BQ1_CODESP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cód. Esp.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Código da especialidade',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'p960VldEsp()',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PLS',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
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
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade corres",;
			"pondente"})

aAdd(aSX3,{	'BQ1',; 		// X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'BQ1_DESCRI',;	// X3_CAMPO
			'C',;			// X3_TIPO
			50,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Descrição',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Descrição da especialidade',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;	// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;		// X3_USADO
			'',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Descrição da especialidade",;
			"                                       "})

SX3->(DbSetOrder(2))	
SX3->(MsSeek("BE1_REGSOL"))
cOrdem := Soma1(SX3->X3_ORDEM)

aAdd(aSX3,{	'BE1',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BE1_ESPSOL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Sol.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do solicitante',;// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BQ1",M->BE1_CDPFSO+M->BE1_ESPSOL)',;// X3_VALID
			X3_USADO,;	// X3_USADO
			'If(Inclui,"",BEA->BEA_ESPSOL)',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			0,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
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
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do ",;
			"solicitante"})

aAdd(aSX3,{	'BEA',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BEA_ESPSOL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Sol.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do solicitante',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BQ1",M->BEA_CDPFSO+M->BEA_ESPSOL)',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do so",;
			"licitante"})

aAdd(aSX3,{	'BE2',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BE2_ESPSOL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Sol.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do solicitante',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do so",;
			"licitante"})

SX3->(DbSetOrder(2))	
SX3->(MsSeek("BD5_REGSOL"))
cOrdem := Soma1(SX3->X3_ORDEM)

aAdd(aSX3,{	'BD5',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BD5_ESPSOL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Sol.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do solicitante',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BQ1",M->BD5_CDPFSO+M->BD5_ESPSOL)',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do so",;
			"licitante"})

aAdd(aSX3,{	'BD6',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BD6_ESPSOL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Sol.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Espec.Sol.',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do so",;
			"licitante"})

aAdd(aSX3,{	'BD7',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BD7_ESPSOL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Sol.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do solicitante',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do so",;
			"licitante"})
                             
SX3->(DbSetOrder(2))	
SX3->(MsSeek("BE1_REGEXE"))
cOrdem := Soma1(SX3->X3_ORDEM)

aAdd(aSX3,{	'BE1',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BE1_ESPEXE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Exe.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do executante',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BQ1",M->BE1_CDPFRE+M->BE1_ESPEXE)',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'If(Inclui,"",BEA->BEA_ESPEXE)',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			0,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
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
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do exe",;
			"cutante"})

aAdd(aSX3,{	'BEA',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BEA_ESPEXE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Exe.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do executante.',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BQ1",M->BEA_CDPFSO+M->BEA_ESPEXE)',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do exe",;
			"cutante"})

aAdd(aSX3,{	'BE2',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BE2_ESPEXE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Exe.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do executante',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do exe",;
			"cutante"})

SX3->(DbSetOrder(2))	
SX3->(MsSeek("BD5_REGSOL"))
cOrdem := Soma1(SX3->X3_ORDEM)

aAdd(aSX3,{	'BD5',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BD5_ESPEXE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Exe.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do executante',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BQ1",M->BD5_CDPFRE+M->BD5_ESPEXE)',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do exe",;
			"cutante"})

aAdd(aSX3,{	'BD6',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BD6_ESPEXE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Exe.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do executante',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do exe",;
			"cutante"})

aAdd(aSX3,{	'BD7',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BD7_ESPEXE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Exe.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do executante',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do executante",;
			"                                       "})

SX3->(DbSetOrder(2))	
SX3->(MsSeek("BE4_REGSOL"))
cOrdem := Soma1(SX3->X3_ORDEM)

aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BE4_ESPSOL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Sol.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do solicitante',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BQ1",M->BE4_CDPFSO+M->BE4_ESPSOL)',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do so",;
			"licitante"})

aAdd(aSX3,{	'BEJ',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BEJ_ESPSOL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Sol.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do solicitante',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do so",;
			"licitante"})

SX3->(DbSetOrder(2))	
SX3->(MsSeek("BE4_REGEXE"))
cOrdem := Soma1(SX3->X3_ORDEM)

aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BE4_ESPEXE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Exe.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do executante',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BQ1",M->BE4_CDPFRE+M->BE4_ESPEXE)',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do exe",;
			"cutante"})

aAdd(aSX3,{	'BEJ',; 		// X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BEJ_ESPEXE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			3,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Espec.Exe.',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Especialidade do executante',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;			// X3_RELACAO
			'BQ1PL1',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'S',;			// X3_PROPRI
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
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe o código da especialidade do exe",;
			"cutante"})

aAdd(aSX3,{	'BD7',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BD7_CDPFPR',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cd.Prf.Exe.',;		// X3_TITULO
			NIL,;		// X3_TITSPA
			NIL,;		// X3_TITENG
			'Cód. profissional executante',;		// X3_DESCRIC
			NIL,;		// X3_DESCSPA
			NIL,;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;	// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			1,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			'S',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			'N',;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			'Informe o código do profissional exe',;
			'cutante'})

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
		
		SX3->( dbCommit() )
		SX3->( MsUnLock() )
		IncProc("Atualizando Dicionário de Dados...")  //
	EndIf
next i

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)  //
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10)  //
EndIf

Return(cTexto)