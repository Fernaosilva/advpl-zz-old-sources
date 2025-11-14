#INCLUDE "protheus.ch"
#INCLUDE "UPDGHPAD.ch"
                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS9X()³ Autor ³ Microsiga             ³ Data ³ 14.07.10 ³±±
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

User Function UPDPLS9X()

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
Private cCadastro := STR0001 // "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS9X"
Private cFnc      := "00000010302/11"
Private cRef      := "Integração Prontuario Eletronico X Atendimento Plano de Saude"
Set Dele On      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)  //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0004 + cRef)  //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0005)   //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
	If  Aviso(STR0006, STR0007, {"Sim","Não"}) == 1
          Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0008,STR0009,.F.)//"Processando", "Aguarde , processando preparação dos arquivos"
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
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""


ProcRegua(1)
IncProc(STR0010)//"Verificando integridade dos dicionários...."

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
		cTexto += STR0025  +aRecnoSM0[nI][2]+CHR(13)+CHR(10)//"Grupo Empresa: "
		
		ProcRegua(8)
		
		Begin Transaction
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os parametros.        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IncProc("Atualiza os parametros.")		
		ProcessMessage()
		cTexto += GeraSX6() 
	
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Atualiza SXA                                                               |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IncProc("Atualizando dicionário de folders...")
	    ProcessMessage()
	    cTexto += HSPAtuSXA()	
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += GERASX3() 
		
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0016 +"["+aArqUpd[nx]+"]")
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0017,STR0019 + aArqUpd[nx] + STR0018 ,{STR0030},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " //". Verifique a integridade do dicionario e da tabela."  // "Continuar"
				cTexto += STR0019 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto	:= STR0020 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao "
		
		If !lSel
			cTexto+= STR0026//"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0021+" ["+cFnc+"]"+ STR0022  From 3,0 to 340,417 PIXEL  //"Atualizador   Atualizacao concluida."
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
	Aviso( STR0017, STR0023, { "Ok" }, 2 ) //Atenção , "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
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

Static function  UpdEmp(aRecnoSM0,lOpen)

Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := STR0027  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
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
		Aviso( cTitulo, STR0028, {"Ok"} ) //"Nao existe bancos a consultar"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
	SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
	
	oLbx:SetArray( aRecnoSM0)
	oLbx:bLine := {|| {Iif(	aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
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
	
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0029 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX6  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX6()
Local aSX6    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local lSX6	  := .F.
Local cTexto  := ''
Local cAlias  := ''
aEstrut 	  := { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}

DbSelectarea("SX6")
SX6->( DbSetOrder(1) )
If !MsSeek(xFilial("SX6")+"MV_INTPEGH")
	lSX6 := .T.
	aAdd(aSX6,{ "  ",;			// Filial
		"MV_INTPEGH",;				// Var
		"L",;							// Tipo
		"PLS-Informar se sera utilizada integraçãdo do  "  ,;// Desc Portugues
		"",;							// Desc Espanhol
		"",;							// Desc Ingles
		"Prontuario Eletronico do Gestão Hospitalar"      ,;// Desc1 Portugues 
		"",;							// Desc1 Espanhol
		"",;							// Desc1 Ingles
		"",;	                   // Desc2 Portugues
		"",;							// Desc2 Espanhol
		"",;							// Desc2 Ingles
		"",;							// Conteudo Portugues
		"",;							// Conteudo Espanhol
		"",;							// Conteudo Ingles
		"S" })							// Proprietario

		cTexto += 'Foi criado o parâmetro MV_INTPEGH com sucesso' + CHR(13) + CHR(10)
EndIf

If lSX6 == .F.
	cTexto += 'MV_INTPEGH já existe!' + CHR(13) + CHR(10)
EndIf	

If !MsSeek(xFilial("SX6")+"MV_EMPRHSP")
	lSX6 := .T.
	aAdd(aSX6,{ "  ",;			// Filial
		"MV_EMPRHSP",;				// Var
		"C",;							// Tipo
		"PLS-Informar a empresa de trabalho do GH (Integr)",;// Desc Portugues
		"",;							// Desc Espanhol
		"",;							// Desc Ingles
		"",;							// Desc1 Portugues
		"",;							// Desc1 Espanhol
		"",;							// Desc1 Ingles
		"",;							// Desc2 Portugues
		"",;							// Desc2 Espanhol
		"",;							// Desc2 Ingles
		"",;							// Conteudo Portugues
		"",;							// Conteudo Espanhol
		"",;							// Conteudo Ingles
		"S" })							// Proprietario

		cTexto += 'Foi criado o parâmetro MV_EMPRHSP com sucesso' + CHR(13) + CHR(10)
EndIf

If lSX6 == .F.
	cTexto += 'MV_EMPRHSP já existe!' + CHR(13) + CHR(10)
EndIf

If !MsSeek(xFilial("SX6")+"MV_FILIHSP")
	lSX6 := .T.
	aAdd(aSX6,{ "  ",;			// Filial
		"MV_FILIHSP",;				// Var
		"C",;							// Tipo
		"PLS-Informar a filial de trabalho do GH (Integr)",;// Desc Portugues
		"",;							// Desc Espanhol
		"",;							// Desc Ingles
		"",;							// Desc1 Portugues
		"",;							// Desc1 Espanhol
		"",;							// Desc1 Ingles
		"",;							// Desc2 Portugues
		"",;							// Desc2 Espanhol
		"",;							// Desc2 Ingles
		"",;							// Conteudo Portugues
		"",;							// Conteudo Espanhol
		"",;							// Conteudo Ingles
		"S" })							// Proprietario

		cTexto += 'Foi criado o parâmetro MV_FILIHSP com sucesso' + CHR(13) + CHR(10)
EndIf

If lSX6 == .F.
	cTexto += 'MV_FILIHSP já existe!' + CHR(13) + CHR(10)
EndIf

For i := 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		lSX6 := .T.
		If !(aSX6[i,2]$cAlias)
			cAlias += aSX6[i,2]+"/"
		EndIf
		
		If !MsSeek(aSX6[i,1]+aSX6[i,2])
			RecLock("SX6",.T.)
		Else
			RecLock("SX6",.F.)
		EndIf
		
		For j:=1 To Len(aSX6[i])
			If FieldPos(aEstrut[j])>0 .And. aSX6[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
			EndIf
		Next j
		
		dbCommit()
		MsUnLock()
	EndIf
Next i

Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³HSPAtuSXA ³ Autor ³ Saude				    ³ Data ³ 11/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function HSPAtuSXA()
LOCAL aSXA           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSXA	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"} 
aAdd(aSXA,{	"GA9",; //XA_ALIAS
      '4',; //XA_ORDEM
      'Integração',; //XA_DESCRIC
      '',; //XA_DESCSPA
      '',; //XA_DESCENG
      ''}) //XA_PROPRI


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
			cAlias += aSXA[i,1]+CHR(13)+CHR(10)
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
	cTexto := 'As seguintes tabelas foram criadas/atualizadas no SXA : '+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX3  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX3()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aHelp	 := {}
Local aHelpE	:= {}
Local aHelpI	:= {}
Local cHelp  := ''
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}

AADD(aRegs,{"GA9","74","GA9_CRMVIR","C",06,00,"CRM Virtual ","CRM Virtual ","CRM Virtual ","Cod CRM Virtual Integraca","Cod CRM Virtual Integraca","Cod CRM Virtual Integraca","@!                                           ","Vazio() .OR. HS_SEEKRET('GBJ', 'M->GA9_CRMVIR', 1, .F., '', '')                                                                 ","€€€€€€€€€€€€€€ ","                                                                                                                                ","MED   ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","4","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA9","75","GA9_LOCATP","C",02,00,"Loc Atend Pl","Loc Atend Pl","Loc Atend Pl","Local de Atendimento Pls ","Local de Atendimento Pls ","Local de Atendimento Pls ","@!                                           ","Vazio() .OR. HS_SEEKRET('GCS', 'M->GA9_LOCATP', 1, .F., '', '')                                                                 ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GCS   ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","4","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GA9","76","GA9_CONPLA","C",02,00,"Loc Cons Pls","Loc Cons Pls","Loc Cons Pls","Cod Local Consultorio Pls","Cod Local Consultorio Pls","Cod Local Consultorio Pls","@!                                           ","Vazio() .OR. HS_SEEKRET('GCS', 'M->GA9_CONPLA', 1, .F., '', '')                                                                 ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GCS   ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","4","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

AADD(aRegs,{"GA9","77","GA9_CLIPAD","C",06,00,"Clinica Padr","Clinica Padr","Clinica Padr","Clinica Padrao Integr Pls","Clinica Padrao Integr Pls","Clinica Padrao Integr Pls","@!                                           ","Vazio() .OR. HS_SEEKRET('GCW', 'M->GA9_CLIPAD', 1, .F., 'GA9_DESCLI', 'GCW_DESCLI')                                             ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GCW   ",01,"€€"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","4","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GA9","78","GA9_DESCLI","C",30,00,"Descricao   ","Descripcion ","Description ","Descricao da clinica     ","Descripcion de la clinica","Clinic description       ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadr('GCW', 1, GA9->GA9_CLIPAD, 'GCW_DESCLI')                                                                             ","      ",01,"þÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GCW', 1, GA9->GA9_CLIPAD, 'GCW_DESCLI')                             ","   ","4","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

AADD(aRegs,{"GA9","79","GA9_ORIPAD","C",06,00,"Origem Padr ","Origem Padr ","Origem Padr ","Origem Padrao Integr Pls ","Origem Padrao Integr Pls ","Origem Padrao Integr Pls ","@!                                           ","Vazio() .OR. HS_SEEKRET('GD0', 'M->GA9_ORIPAD', 1, .F., 'GA9_DORIPA', 'GD0_DORIPA')                                             ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GD0   ",01,"€€"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","4","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GA9","80","GA9_DORIPA","C",30,00,"Descricao   ","Descripcion ","Description ","Descricao origem padrao  ","Descricao origem padrao  ","Patient orig. description","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadr('GD0', 1, GA9->GA9_ORIPAD, 'GD0_DORIPA')                                                                             ","      ",01,"þÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GD0', 1, GA9->GA9_ORIPAD, 'GD0_DORIPA')                             ","   ","4","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

AADD(aRegs,{"GA9","81","GA9_CARPAD","C",06,00,"Carater Padr","Carater Padr","Carater Padr","Carater Padrao Integr Pls","Carater Padrao Integr Pls","Carater Padrao Integr Pls","@!                                           ","Vazio() .OR. HS_SEEKRET('GD1', 'M->GA9_CARPAD', 1, .F., 'GA9_DCARAT', 'GD1_DCARAT')                                             ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GD1   ",01,"€€"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","4","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GA9","82","GA9_DCARAT","C",30,00,"Descricao   ","Descripcion ","Description ","Descricao carater atend. ","Descripcion carac. atenc.","Service type description ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadr('GD1', 1, GA9->GA9_CARPAD, 'GD1_DCARAT')                                                                             ","      ",01,"þÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GD1', 1, GA9->GA9_CARPAD, 'GD1_DCARAT')                             ","   ","4","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

AADD(aRegs,{"GA9","83","GA9_CDGPLA","C",06,00,"Guia Pad Pls","Guia Pad Pls","Guia Pad Pls","Guia Padrao do Atend Pls ","Guia Padrao do Atend Pls ","Guia Padrao do Atend Pls ","@!                                           ","Vazio() .OR. HS_SEEKRET('GCU', 'M->GA9_CDGPLA', 1, .F., '', '')                                                                 ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GCU   ",01,"€€"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","4","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

AADD(aRegs,{"GCY","B7","GCY_CDATPL","C",12,00,"Cod Ate Pls ","Cod Ate Pls ","Cod Ate Pls ","Cod Atendimento no Pls   ","Cod Atendimento no Pls   ","Cod Atendimento no Pls   ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

AADD(aRegs,{"BBD","70","BBD_ATEHSP","C",06,00,"Nr Atend HSP","Nr Atend HSP","Nr Atend HSP","Numero de Atendimento HSP","Numero de Atendimento HSP","Numero de Atendimento HSP","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})



dbSelectArea("SX3")                                        
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(2)
 lInclui := !DbSeek(aRegs[i, 3])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX3", lInclui)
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
   Endif
  Next
 MsUnlock()
Next i 

//HELP - "GA9_CRMVIR"
aHelp := { " Informe o codigo CRM do profissional ",;
           " Virtual para integração do Plano de",;
           " Saude com o Prontuario Eletronico. "}
                     
cHelp := "GA9_CRMVIR"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "GA9_LOCATP"
aHelp := { " Informe o codigo do Local de  ",;
           " atendimento do Plano de Saude para",;
           " integracao com o Gestao Hospitalar. "}
                     
cHelp := "GA9_LOCATP"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "GA9_CDGPLA"
aHelp := { " Informe o codigo do Tipo de Guia ",;
           " padrao para atendimento realizado no ",;
           " Plano de Saude. (Integracao GH e PLS)"}
                     
cHelp := "GA9_CDGPLA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "GA9_CONPLA"
aHelp := { " Informe o codigo do Local do  ",;
           " consultorio para atendimentos realizados ",;
           " no Plano de Saude.(Integracao GH e PLS)"}
                     
cHelp := "GA9_CONPLA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "GA9_CLIPAD"
aHelp := { " Informe o codigo da Clinica  ",;
           " padrão para gerar o atendimento ",;
           " no Gestão Hospitalar."}
                     
cHelp := "GA9_CLIPAD"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)     

//HELP - "GA9_ORIPAD"
aHelp := { " Informe o codigo da Origem do paciente",;
           " padrão para gerar o atendimento no ",;
           " Gestão Hospitalar."}
                     
cHelp := "GA9_ORIPAD"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "GA9_CARPAD"
aHelp := { " Informe o codigo do Carater do paciente",;
           " padrão para gerar o atendimento no ",;
           " Gestão Hospitalar."}
                     
cHelp := "GA9_CARPAD"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)   

//HELP - "GCY_CDATPL"
aHelp := { " Codigo do atendimento no Plano de Saude."}
                     
cHelp := "GCY_CDATPL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)     

//HELP - "BBD_ATEHSP"
aHelp := { " Codigo do atendimento no Gestão ",;
           " Hospitalar."}
                     
cHelp := "BBD_ATEHSP"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)   

//HELP - "BI3_HSPPLA"
aHelp := { " Codigo do Plano no Gestao Hospitalar."}
                     
cHelp := "BI3_HSPPLA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 


RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))
