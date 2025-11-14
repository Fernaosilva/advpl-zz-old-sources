#INCLUDE "protheus.ch"
#INCLUDE "fata240.ch"

#DEFINE X3_NAOUSADO 	'€€€€€€€€€€€€€€€'
#DEFINE X3_USADO 	 	'€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV 		'şÀ'
#DEFINE X3_OBRIGAT		'€'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDPLS79  ºAutor  ³Totvs		         º Data ³  21/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLS79()
Local nOpca       	:= 0
Local aSays       	:= {}, aButtons := {}
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.
Private nModulo 	:= 33 // modulo SIGAPLS
Private cMessage
Private aArqUpd	  	:= {}
Private aREOPEN	  	:= {}
Private oMainWnd
Private cCadastro 	:= "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   	:= "UPDPLS79"
Private cFnc      	:= "001092"
Private cRef      	:= "Portal Beneficiario"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")
aadd(aSays,"e demais ajustes  ")
aadd(aSays," referente ao Novo Portal do Beneficiario ")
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
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcATU   ºAutor  ³Totvs		         º Data ³  21/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcATU(lEnd,aRecnoSM0,lOpen)
Local cTexto    	:= ""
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
		RpcSetEnv(  SM0->M0_CODIGO, SM0->M0_CODFIL)
		cCodigo := SM0->M0_CODIGO
		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa: " + aRecnoSM0[nI][2]+CHR(13)+CHR(10)
		
		ProcRegua(8)
		
		Begin Transaction
		
		
		IncProc("Atualizando dicionário de tabelas...")
		// Atualiza SX2
		cTexto += PLSAtuSX2()
		
		IncProc("Atualizando dicionário de campos...")
		// Atualiza SX3
		cTexto += PLSAtuSX3()
		
		IncProc("Analisando Arquivo de Folder...")
		// Atualiza SXA
		//cTexto += PLSAtuSXA()
		
		IncProc("Atualizando dicionário de índices...")
		// Atualiza SIX
		cTexto += PLSAtuSIX()
		
		//IncProc("Atualizando dicionário de consultas padrões...")
		// Atualiza SXB
		cTexto += PLSAtuSXB()
		
		IncProc("Atualizando dicionário de gatilhos...")
		// Atualiza SX7
		cTexto += PLSAtuSX7()
		
		IncProc("Atualizando dicionário de perguntas...")
		//	    	 Atualiza SX1
		cTexto += GeraSX1()
		
		IncProc("Atualizando dicionário de Parametros...")
		cTexto += GeraSX6()
		
		//IncProc("Atualizando dicionário de relacionamento...")
		// Atualiza SX9
		cTexto +=PLSAtuSX9()
		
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
			
			If aArqUpd[nx] == 'BSW'
				cTexto += PLSAtuTP()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os Menus dos Portais     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
				cTexto +=PLSMenu()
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
		DEFINE MSDIALOG oDlg TITLE "   Referência: "  From 3,0 to 340,417 PIXEL
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
	
EndIf


Return(Nil)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MyOpenSM0Ex ºAutor  ³Totvs	         º Data ³  21/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdEmp    ºAutor  ³Totvs		         º Data ³  21/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function UpdEmp(aRecnoSM0,lOpen)

Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},"Atualizando estruturas. Aguarde... [","Atenção!",.F.)}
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
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSMenu   ºAutor  ³Totvs		         º Data ³  21/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSMenu()
Local aRotina := {}				//Array com as rotinas do programa
Local aMenu1  := {}				//Array com os nomes dos Portais
Local aMenu2  := {}				//Array com os menus de cada Portal
Local aCodigo := {}				//Array com os cod. dos menus dos Portais
Local nX      := 0				//Usada em lacos For...Next
Local nY      := 0				//Usada em lacos For...Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³AutoPreenchimento da Tabela                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AI8")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deleta Registro do portal pls										   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNameTab := RETSQLNAME("AI8")
cSQL := "DELETE FROM "+cNameTab+ " WHERE AI8_PORTAL = '000010'"
TCSQLExec(cSQL)
cNameTab := RETSQLNAME("AI9")
cSQL := "DELETE FROM "+cNameTab+ " WHERE AI9_PORTAL = '000010'"
TCSQLExec(cSQL)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Menu portal pls														   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aMenu1 := {}
aadd(aMenu1,{"000010",STR0095, STR0095, STR0095 } )//"Plano de Saude - Empresa"

aMenu2 := {}
	AAdd( aMenu2, { "000010","000130",STR0008,STR0008,STR0008," ",""," ",1 } ) //"Principal"###"Principal"###"Principal"
	AAdd( aMenu2, { "000010","      ",STR0096,STR0096,STR0096				,"000130","TMSPICKUPORDER"		,"W_PPLCHACPR.APW",1 } ) //"Inf. Perda/Roubo de Cartão"###"Inf. Perda/Roubo de Cartão"###"Inf. Perda/Roubo de Cartão"
	AAdd( aMenu2, { "000010","      ",STR0097,STR0097,STR0097	,"000130","TMSFREIGHTQUOTATION"	,"W_PPLCHABOL.APW",3 } ) //"Consulta/Seg. via de Boleto"###"Consulta/Seg. via de Boleto"###"Consulta/Seg. via de Boleto"
	
	AAdd( aMenu2, { "000010","000131",STR0017,STR0017,STR0017," ",""," ",2 } ) //"Relatorios"###"Relatorios"###"Relatorios"
	AAdd( aMenu2, { "000010","      ",STR0098,STR0098,STR0098						,"000131","RHVACANCY"			,"W_PPLCHAMIR.APW",1 } ) //"Demonstrativo de I.R"###"Demonstrativo de I.R"###"Demonstrativo de I.R"
	AAdd( aMenu2, { "000010","      ",STR0099,STR0099,STR0099										,"000131","PLSXMOV"			    ,"W_PPLCHASIN.APW",2 } ) //"Sinistralidade"###"Sinistralidade"###"Sinistralidade"
	AAdd( aMenu2, { "000010","      ",STR0100,STR0100,STR0100											   						,"000131","MTSUPPLIERQUOTE"		,"W_PPLCHAUTL.APW",3 } ) //"Extrato de Utilização"###"Extrato de Utilização"###"Extrato de Utilização"

	AAdd( aMenu2, { "000010","000132",STR0014,STR0014,STR0014," ",""," ",3 } ) 								//"Manutencao de Usuario"###"Manutencao de Usuario"###"Manutencao de Usuario"
	AAdd( aMenu2, { "000010","      ",STR0015,STR0015,STR0015,"000132"	,"RHVACANCY","W_PPLSCHAAL.APW"	,1 } ) 	//"Alteracao de Senha"###"Alteracao de Senha"###"Alteracao de Senha"
	AAdd( aMenu2, { "000010","      ",STR0016,STR0016,STR0016,"000132"	,"NFEEBRA"	,"W_PPLSCHAHIS.APW"	,2 } ) 	//"Historico de Utilizacao"###"Historico de Utilizacao"###"Historico de Utilizacao"
	
	AAdd( aMenu2, { "000010","000133",STR0022,STR0022,STR0022," ",""," ",4 } )
	AAdd( aMenu2, { "000010","      ",STR0023,STR0023,STR0023,"000133"	,"PLSXMOV" ,"W_PPLSOUT.APW"	,1 } )


Begin Transaction
For nX := 1 To Len(aMenu1)
	AI9->( RecLock("AI9",.T.) )
	AI9->AI9_FILIAL := xFilial("AI9")
	AI9->AI9_PORTAL := aMenu1[nX][1]
	AI9->AI9_DESCRI := aMenu1[nX][2]
	If AI9->(FieldPos("AI9_DESC_S"))<>0
		AI9->AI9_DESC_S := aMenu1[nX][4]
	EndIf
	If AI9->(FieldPos("AI9_DESC_E"))<>0
		AI9->AI9_DESC_E := aMenu1[nX][3]
	EndIf
	AI9->( FkCommit() )
	AI9->( MsUnLock() )
Next nX

For nX := 1 To Len(aMenu2)
	AI8->( RecLock("AI8",.T.) )
	AI8->AI8_FILIAL := xFilial("AI8")
	AI8->AI8_PORTAL := aMenu2[nX][1]
	AI8->AI8_CODMNU := StrZero(nX,Len(AI8->AI8_CODMNU))
	AI8->AI8_TEXTO  := aMenu2[nX][3]
	If AI8->( FieldPos("AI8_TEXTOS") ) <> 0
		AI8->AI8_TEXTOS := aMenu2[nX][5]
	EndIf
	If AI8->(FieldPos("AI8_TEXTOE"))<>0
		AI8->AI8_TEXTOE := aMenu2[nX][4]
	EndIf
	AI8->AI8_CODPAI := ""
	AI8->AI8_WEBSRV := aMenu2[nX][7]
	AI8->AI8_ROTINA := aMenu2[nX][8]
	If !Empty(aMenu2[nX][7])
		nY := aScan(aCodigo,{|x| x[1] == aMenu2[nX][6]})
		If nY <> 0
			AI8->AI8_CODPAI := aCodigo[nY][2]
		EndIf
	Else
		AaDd(aCodigo,{aMenu2[nX][2],AI8->AI8_CODMNU})
	EndIf
	If AI8->(FieldPos("AI8_ORDEM"))<>0
		AI8->AI8_ORDEM := aMenu2[nX][9]
	EndIf
	AI8->( FkCommit() )
	AI8->( MsUnLock() )
Next nX

End Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


Return("Menu criado com Sucesso" + CHR(13) + CHR(10) )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSAtuTP  ºAutor  ³Microsiga           º Data ³  08/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuTP()
LOCAL cTexto := 'Atualizacao do campo BSW_TPPOR' + CRLF + CRLF
LOCAL cQuery := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Se nao existir este campo na base o compatibilizador ja foi executado antes
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If BA1->( FieldPos("BA1_SENHA") ) == 0
	Return ""
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Atualiza campos
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
TCSQLEXEC("UPDATE "+RetSQLName("BSW")+" SET BSW_TPPOR='1' ")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Drop indexes
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If AllTrim(TCGetDB()) <> "ORACLE"
	PLSSQLEXEC("DROP INDEX "+AllTrim(RetSqlname("BSO"))+"."+AllTrim(RetSqlname("BSO"))+"2")
	PLSSQLEXEC("DROP INDEX "+AllTrim(RetSqlname("BSO"))+"."+AllTrim(RetSqlname("BSO"))+"3")
	PLSSQLEXEC("DROP INDEX "+AllTrim(RetSqlname("BSO"))+"."+AllTrim(RetSqlname("BSO"))+"4")
Else
	PLSSQLEXEC("DROP INDEX "+RetSqlname("BSO")+"2")
	PLSSQLEXEC("DROP INDEX "+RetSqlname("BSO")+"3")
	PLSSQLEXEC("DROP INDEX "+RetSqlname("BSO")+"4")
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Drop campos do banco BSO_NOMUSR
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If AllTrim(TCGetDB()) <> "ORACLE"
	
	cQuery := "SELECT NAME FROM sysobjects where name like '%BSO_NOMUSR%'"
	
	Iif( Select('TRB')>0,TRB->( DbCloseArea() ) ,NIL )
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), 'TRB', .F., .F.)
	
	While TRB->( !Eof() )
		
		If PLSSQLEXEC("ALTER TABLE " + RetSqlname("BSO") + " DROP CONSTRAINT " + AllTrim( TRB->NAME ))	< 0
			CoNout(TcSqlError())
		EndIf
		
		TRB->( DbSkip() )
	EndDo
EndIf

If AllTrim(TCGetDB()) <> "ORACLE"
	PLSSQLEXEC("ALTER TABLE [dbo].[" + RetSqlname("BSO") + "] DROP COLUMN [BSO_NOMUSR]")
Else
	PLSSQLEXEC("ALTER TABLE " + RetSqlname("BSO") + " DROP COLUMN BSO_NOMUSR ")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Drop campos do banco BA1_CODACE
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If AllTrim(TCGetDB()) <> "ORACLE"
	
	cQuery := "SELECT NAME FROM sysobjects where name like '%BA1_CODACE%'"
	
	Iif( Select('TRB')>0,TRB->( DbCloseArea() ) ,NIL )
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), 'TRB', .F., .F.)
	
	While TRB->( !Eof() )
		
		If PLSSQLEXEC("ALTER TABLE " + RetSqlname("BA1") + " DROP CONSTRAINT " + AllTrim( TRB->NAME ))		 < 0
			CoNout(TcSqlError())
		EndIf
		
		TRB->( DbSkip() )
	EndDo
EndIf

If AllTrim(TCGetDB()) <> "ORACLE"
	PLSSQLEXEC("ALTER TABLE [dbo].[" + RetSqlname("BA1") + "] DROP COLUMN [BA1_CODACE]")
Else
	PLSSQLEXEC("ALTER TABLE " + RetSqlname("BA1") + " DROP COLUMN BA1_CODACE ")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Drop campos do banco BA1_CODACE
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If AllTrim(TCGetDB()) <> "ORACLE"
	
	cQuery := "SELECT NAME FROM sysobjects where name like '%BA1_SENHA%'"
	
	Iif( Select('TRB')>0,TRB->( DbCloseArea() ) ,NIL )
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), 'TRB', .F., .F.)
	
	While TRB->( !Eof() )
		
		If PLSSQLEXEC("ALTER TABLE " + RetSqlname("BA1") + " DROP CONSTRAINT " + AllTrim( TRB->NAME ))		 < 0
			CoNout(TcSqlError())
		EndIf
		
		TRB->( DbSkip() )
	EndDo
EndIf

If AllTrim(TCGetDB()) <> "ORACLE"
	PLSSQLEXEC("ALTER TABLE [dbo].[" + RetSqlname("BA1") + "] DROP COLUMN [BA1_SENHA]")
Else
	PLSSQLEXEC("ALTER TABLE " + RetSqlname("BA1") + " DROP COLUMN BA1_SENHA ")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Commit
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
TCSQLExec("COMMIT")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSAtuSX3 ºAutor  ³Totvs		         º Data ³  21/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX3()
Local aSX3           := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := "SX3 - Dicionário de Campos" + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)
Local cAlias         := ""
LOCAL cSeq			 := ""

SX3->( DbSetorder(02) )
If SX3->( DbSeek("BSO_NOMUSR") )
	SX3->( Reclock("SX3", .F.) )
	SX3->( dbDelete() )
	SX3->( MsUnlock() )
EndIf

If SX3->( DbSeek("BA1_CODACE") )
	SX3->( Reclock("SX3", .F.) )
	SX3->( dbDelete() )
	SX3->( MsUnlock() )
EndIf

If SX3->( DbSeek("BA1_SENHA") )
	SX3->( Reclock("SX3", .F.) )
	SX3->( dbDelete() )
	SX3->( MsUnlock() )
EndIf

cSeq := PLSRETSEQ('B40','B40_FILIAL')

aAdd(aSX3,{	'B40',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B40_FILIAL',;	// X3_CAMPO
'C',;			// X3_TIPO
FWSIZEFILIAL(),;// X3_TAMANHO
0,;				// X3_DECIMAL
'Filial',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Filial do Sistema',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'',;			// X3_PICTURE
'',;			// X3_VALID
X3_NAOUSADO,;		// X3_USADO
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
'033',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Filial",;
"                                       "})

cSeq := PLSRETSEQ('B40','B40_CODUSR',cSeq)

aAdd(aSX3,{	'B40',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B40_CODUSR',;	// X3_CAMPO
'C',;			// X3_TIPO
6,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Cód Usuário',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Cód Usuário',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'M->BSW_CODUSR',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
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
'',;			// X3_TELA
"Codigo do Usuário do portal",;
"                                       "})

cSeq := PLSRETSEQ('B40','B40_CODINT',cSeq)

aAdd(aSX3,{	'B40',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B40_CODINT',;	// X3_CAMPO
'C',;			// X3_TIPO
4,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Operadora',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Operadora',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'Vazio() .Or. PlsZero() .And. PLSVLDINT(M->B40_CODINT) .And. PLSCV("3")',;			// X3_VALID
X3_USADO,;		// X3_USADO
'Iif(inclui,PLSINTPAD(),B40->B40_CODINT)',;			// X3_RELACAO
'B89PLS',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
'',;			// X3_CHECK
'S',;			// X3_TRIGGER
'',;			// X3_PROPRI
'',;			// X3_BROWSE
'',;			// X3_VISUAL
'',;			// X3_CONTEXT
X3_OBRIGAT,;  // X3_OBRIGAT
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
"Informe Operadora de Saude ",;
"que será vinculado ao usuário do Portal",;
"                                       "})

cSeq := PLSRETSEQ('B40','B40_CODEMP',cSeq)

aAdd(aSX3,{	'B40',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B40_CODEMP',;	// X3_CAMPO
'C',;			// X3_TIPO
4,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Grupo/Empr.',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Grupo/Empr.',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'Vazio() .Or. PlsZero() .And. ExistCpo("BG9",PLSINTPAD() + M->B40_CODEMP,1) .And. PLSCV("1")',;			// X3_VALID
X3_USADO,;		// X3_USADO
'',;			// X3_RELACAO
'BXZPLS',;		// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
'',;			// X3_CHECK
'S',;			// X3_TRIGGER
'',;			// X3_PROPRI
'',;			// X3_BROWSE
'',;			// X3_VISUAL
'',;			// X3_CONTEXT
X3_OBRIGAT,;	// X3_OBRIGAT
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
"Informe a Empresa que será " ,;
"vinculado ao usuário do Portal",;
"                                       "})

cSeq := PLSRETSEQ('B40','B40_DESEMP',cSeq)

aAdd(aSX3,{	'B40',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B40_DESEMP',;	// X3_CAMPO
'C',;			// X3_TIPO
80,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Desc. Grupo',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Desc. Grupo',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'If(Inclui,"",Posicione("BG9",1,xFilial("BG9") + PLSINTPAD() +  B40->B40_CODEMP,"BG9_DESCRI"))',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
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
'Posicione("BG9",1,xFilial("BG9") + PLSINTPAD() + B40->B40_CODIGO,"BG9_DESCRI")',;			// X3_INIBRW
'',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Informe Descrição da Empresa ",;
"Vinculada ao usuario do portal",;
"                                       "})

cSeq := PLSRETSEQ('B40','B40_NUMCON',cSeq)

aAdd(aSX3,{	'B40',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B40_NUMCON',;	// X3_CAMPO
'C',;			// X3_TIPO
12,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Num.Contrato',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Num.Contrato',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'Vazio().Or.PlsZero().And.ExistCpo("BT5",PLSINTPAD()+M->(B40_CODEMP+B40_NUMCON),1) .And. PLSCV("2")',;			// X3_VALID
X3_USADO,;		// X3_USADO
'',;			// X3_RELACAO
'BA4PLS',;//B1TPLS',;		// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
'',;			// X3_CHECK
'S',;			// X3_TRIGGER
'',;			// X3_PROPRI
'',;			// X3_BROWSE
'',;			// X3_VISUAL
'',;			// X3_CONTEXT
X3_OBRIGAT,;	// X3_OBRIGAT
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
"Informe o Contrato que será ",;
"vinculado ao usuário do Portal",;
"                                       "})

cSeq := PLSRETSEQ('B40','B40_VERCON',cSeq)

aAdd(aSX3,{	'B40',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B40_VERCON',;	// X3_CAMPO
'C',;			// X3_TIPO
3,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Ver.Contrato',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Ver.Contrato',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'',;			// X3_RELACAO
'',;		// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
'',;			// X3_CHECK
'',;			// X3_TRIGGER
'',;			// X3_PROPRI
'',;			// X3_BROWSE
'V',;			// X3_VISUAL
'',;			// X3_CONTEXT
'',;	// X3_OBRIGAT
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
"Informe a Versao do Contrato que ",;
"será vinculado ao usuário do Portal",;
"                                       "})

cSeq := PLSRETSEQ('B40','B40_DESCON',cSeq)

aAdd(aSX3,{	'B40',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B40_DESCON',;	// X3_CAMPO
'C',;			// X3_TIPO
70,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Desc. Contrato',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Desc. Contrato',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'PLSRSUB(1)',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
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
'PLSRSUB(1)',;			// X3_INIBRW
'',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Descrição do Contrato",;
"                                       "})

cSeq := PLSRETSEQ('B40','B40_SUBCON',cSeq)

aAdd(aSX3,{	'B40',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B40_SUBCON',;	// X3_CAMPO
'C',;			// X3_TIPO
9,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Sub-Contrato',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Sub-Contrato',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'Vazio().Or.PlsZero().And.ExistCpo("BQC",PLSINTPAD()+M->(B40_CODEMP+B40_NUMCON+B40_VERCON+B40_SUBCON),1)',;			// X3_VALID
X3_USADO,;		// X3_USADO
'',;			// X3_RELACAO
'BA6PLS',;//'B2TPLS',;		// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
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
"Informe Sub-Contrato que será ",;
"vinculado ao usuário do Portal",;
"                                       "})

cSeq := PLSRETSEQ('B40','B40_VERSUB',cSeq)

aAdd(aSX3,{	'B40',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B40_VERSUB',;	// X3_CAMPO
'C',;			// X3_TIPO
3,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Ver.SubContr',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Ver. SubContrato',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'',;			// X3_RELACAO
'',;		// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
'',;			// X3_CHECK
'',;			// X3_TRIGGER
'',;			// X3_PROPRI
'',;			// X3_BROWSE
'V',;			// X3_VISUAL
'',;			// X3_CONTEXT
'',;	// X3_OBRIGAT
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
"Informe Versao SubContrato que ",;
"será vinculado ao usuário do Portal",;
"                                       "})

cSeq := PLSRETSEQ('B40','B40_DESSUB',cSeq)

aAdd(aSX3,{	'B40',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B40_DESSUB',;	// X3_CAMPO
'C',;			// X3_TIPO
70,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Desc. Sub-Co',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Desc. Sub-Contrato',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'PLSRSUB(2)',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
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
'PLSRSUB(2)',;			// X3_INIBRW
'',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Descrição da Empresa",;
"                                       "})


cSeq := PLSRETSEQ('B49','B49_FILIAL')

aAdd(aSX3,{	'B49',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B49_FILIAL',;	// X3_CAMPO
'C',;			// X3_TIPO
FWSIZEFILIAL(),;// X3_TAMANHO
0,;				// X3_DECIMAL
'Filial',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Filial',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'',;			// X3_PICTURE
'',;			// X3_VALID
X3_NAOUSADO,;		// X3_USADO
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
'033',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Filial",;
"                                       "})

cSeq := PLSRETSEQ('B49','B49_CODUSR',cSeq)

aAdd(aSX3,{	'B49',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B49_CODUSR',;	// X3_CAMPO
'C',;			// X3_TIPO
6,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Cód Usuário',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Cód Usuário',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'M->BSW_CODUSR',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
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
'',;			// X3_TELA
"Usuário do portal",;
"                                       "}) 


cSeq := PLSRETSEQ('B49','B49_BENEFI',cSeq)

aAdd(aSX3,{	'B49',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B49_BENEFI',;	// X3_CAMPO
'C',;			// X3_TIPO
17,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Beneficiário',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Beneficiário',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'Vazio() .Or. PlsZero() .And. ExistCpo("BA1", M->B49_BENEFI,2)',;			// X3_VALID
X3_USADO,;		// X3_USADO
'',;			// X3_RELACAO
'BB4PLS',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
'',;			// X3_CHECK
'S',;			// X3_TRIGGER
'',;			// X3_PROPRI
'',;			// X3_BROWSE
'',;			// X3_VISUAL
'',;			// X3_CONTEXT
X3_OBRIGAT,;	// X3_OBRIGAT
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
"Informe Matricula do Beneficiário que ",;
"será vinculado ao usuário do Portal  ",;
""})


cSeq := PLSRETSEQ('B49','B49_NOMBEN',cSeq)

aAdd(aSX3,{	'B49',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'B49_NOMBEN',;	// X3_CAMPO
'C',;			// X3_TIPO
70,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Nome do Beneficiário',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Nome do Beneficiário',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'If(Inclui,"",Posicione("BA1",2,xFilial("BA1") + B49->B49_BENEFI ,"BA1_NOMUSR"))',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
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
'Posicione("BA1",2,xFilial("BA1") + B49->B49_BENEFI ,"BA1_NREDUZ")',;			// X3_INIBRW
'',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Nome do Beneficiário que será  ",;
"vinculado ao usuário do Portal",;
"                                       "})

aAdd(aSX3,{	'BSW',; 		// X3_ARQUIVO
NIL,;			// X3_ORDEM
'BSW_LOGUSR',;	// X3_CAMPO
NIL,;			// X3_TIPO
20,;				// X3_TAMANHO
NIL,;				// X3_DECIMAL
NIL,;// X3_TITULO
NIL,;// X3_TITSPA
NIL,;// X3_TITENG
NIL,;// X3_DESCRIC
NIL,;// X3_DESCSPA
NIL,;// X3_DESCENG
NIL,;			// X3_PICTURE
NIL,;			// X3_VALID
NIL,;		// X3_USADO
NIL,;			// X3_RELACAO
NIL,;			// X3_F3
NIL,;				// X3_NIVEL
NIL,;		// X3_RESERV
NIL,;			// X3_CHECK
NIL,;			// X3_TRIGGER
NIL,;			// X3_PROPRI
NIL,;			// X3_BROWSE
NIL,;			// X3_VISUAL
NIL,;			// X3_CONTEXT
NIL,;			// X3_OBRIGAT
NIL,;			// X3_VLDUSER
NIL,;			// X3_CBOX
NIL,;			// X3_CBOXSPA
NIL,;			// X3_CBOXENG
NIL,;			// X3_PICTVAR
NIL,;			// X3_WHEN
NIL,;			// X3_INIBRW
NIL,;			// X3_GRPSXG
'',;			// X3_FOLDER
NIL,;			// X3_PYME
NIL,;			// X3_CONDSQL
NIL,;			// X3_CHKSQL
NIL,;			// X3_IDXSRV
NIL,;			// X3_ORTOGRA
NIL,;			// X3_IDXFLD
NIL,;			// X3_TELA
NIL,;
NIL})


aAdd(aSX3,{	'BSW',; 		// X3_ARQUIVO
NIL,;			// X3_ORDEM
'BSW_SENHA',;	// X3_CAMPO
NIL,;			// X3_TIPO
NIL,;				// X3_TAMANHO
NIL,;				// X3_DECIMAL
NIL,;// X3_TITULO
NIL,;// X3_TITSPA
NIL,;// X3_TITENG
NIL,;// X3_DESCRIC
NIL,;// X3_DESCSPA
NIL,;// X3_DESCENG
NIL,;			// X3_PICTURE
'',;			// X3_VALID
X3_NAOUSADO,;		// X3_USADO
NIL,;			// X3_RELACAO
NIL,;			// X3_F3
NIL,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
NIL,;			// X3_CHECK
NIL,;			// X3_TRIGGER
NIL,;			// X3_PROPRI
NIL,;			// X3_BROWSE
NIL,;			// X3_VISUAL
NIL,;			// X3_CONTEXT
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
NIL,;			// X3_PYME
NIL,;			// X3_CONDSQL
NIL,;			// X3_CHKSQL
NIL,;			// X3_IDXSRV
NIL,;			// X3_ORTOGRA
NIL,;			// X3_IDXFLD
NIL,;			// X3_TELA
NIL,;
NIL})


aAdd(aSX3,{	'BSW',; 		// X3_ARQUIVO
NIL,;			// X3_ORDEM
'BSW_TIPCAR',;	// X3_CAMPO
NIL,;			// X3_TIPO
NIL,;				// X3_TAMANHO
NIL,;				// X3_DECIMAL
NIL,;	// X3_TITULO
NIL,;	// X3_TITSPA
NIL,;	// X3_TITENG
NIL,;	// X3_DESCRIC
NIL,;	// X3_DESCSPA
NIL,;	// X3_DESCENG
NIL,;	// X3_PICTURE
NIL,;	// X3_VALID
NIL,;	// X3_USADO
NIL,;	// X3_RELACAO
NIL,;	// X3_F3
NIL,;	// X3_NIVEL
NIL,;		// X3_RESERV
NIL,;			// X3_CHECK
NIL,;			// X3_TRIGGER
NIL,;			// X3_PROPRI
NIL,;			// X3_BROWSE
NIL,;			// X3_VISUAL
NIL,;			// X3_CONTEXT
NIL,;			// X3_OBRIGAT
NIL,;			// X3_VLDUSER
NIL,;			// X3_CBOX
NIL,;			// X3_CBOXSPA
NIL,;			// X3_CBOXENG
NIL,;			// X3_PICTVAR
'M->BSW_TPPOR == "1"',;			// X3_WHEN
NIL,;			// X3_INIBRW
NIL,;			// X3_GRPSXG
NIL,;			// X3_FOLDER
NIL,;			// X3_PYME
NIL,;			// X3_CONDSQL
NIL,;			// X3_CHKSQL
NIL,;			// X3_IDXSRV
NIL,;			// X3_ORTOGRA
NIL,;			// X3_IDXFLD
NIL,;			// X3_TELA
NIL,;
NIL})

aAdd(aSX3,{	'BSW',; 		// X3_ARQUIVO
NIL,;			// X3_ORDEM
'BSW_BIOMET',;	// X3_CAMPO
NIL,;			// X3_TIPO
NIL,;				// X3_TAMANHO
NIL,;				// X3_DECIMAL
NIL,;	// X3_TITULO
NIL,;	// X3_TITSPA
NIL,;	// X3_TITENG
NIL,;	// X3_DESCRIC
NIL,;	// X3_DESCSPA
NIL,;	// X3_DESCENG
NIL,;	// X3_PICTURE
NIL,;	// X3_VALID
NIL,;	// X3_USADO
NIL,;	// X3_RELACAO
NIL,;	// X3_F3
NIL,;	// X3_NIVEL
NIL,;		// X3_RESERV
NIL,;			// X3_CHECK
NIL,;			// X3_TRIGGER
NIL,;			// X3_PROPRI
NIL,;			// X3_BROWSE
NIL,;			// X3_VISUAL
NIL,;			// X3_CONTEXT
NIL,;			// X3_OBRIGAT
NIL,;			// X3_VLDUSER
NIL,;			// X3_CBOX
NIL,;			// X3_CBOXSPA
NIL,;			// X3_CBOXENG
NIL,;			// X3_PICTVAR
'M->BSW_TPPOR == "1"',;			// X3_WHEN
NIL,;			// X3_INIBRW
NIL,;			// X3_GRPSXG
NIL,;			// X3_FOLDER
NIL,;			// X3_PYME
NIL,;			// X3_CONDSQL
NIL,;			// X3_CHKSQL
NIL,;			// X3_IDXSRV
NIL,;			// X3_ORTOGRA
NIL,;			// X3_IDXFLD
NIL,;			// X3_TELA
NIL,;
NIL})

aAdd(aSX3,{	'BSW',; 		// X3_ARQUIVO
NIL,;			// X3_ORDEM
'BSW_BIOMET',;	// X3_CAMPO
NIL,;			// X3_TIPO
NIL,;				// X3_TAMANHO
NIL,;				// X3_DECIMAL
NIL,;	// X3_TITULO
NIL,;	// X3_TITSPA
NIL,;	// X3_TITENG
NIL,;	// X3_DESCRIC
NIL,;	// X3_DESCSPA
NIL,;	// X3_DESCENG
NIL,;	// X3_PICTURE
NIL,;	// X3_VALID
NIL,;	// X3_USADO
NIL,;	// X3_RELACAO
NIL,;	// X3_F3
NIL,;	// X3_NIVEL
NIL,;		// X3_RESERV
NIL,;			// X3_CHECK
NIL,;			// X3_TRIGGER
NIL,;			// X3_PROPRI
NIL,;			// X3_BROWSE
NIL,;			// X3_VISUAL
NIL,;			// X3_CONTEXT
NIL,;			// X3_OBRIGAT
NIL,;			// X3_VLDUSER
NIL,;			// X3_CBOX
NIL,;			// X3_CBOXSPA
NIL,;			// X3_CBOXENG
NIL,;			// X3_PICTVAR
'M->BSW_TPPOR == "1"',;			// X3_WHEN
NIL,;			// X3_INIBRW
NIL,;			// X3_GRPSXG
NIL,;			// X3_FOLDER
NIL,;			// X3_PYME
NIL,;			// X3_CONDSQL
NIL,;			// X3_CHKSQL
NIL,;			// X3_IDXSRV
NIL,;			// X3_ORTOGRA
NIL,;			// X3_IDXFLD
NIL,;			// X3_TELA
NIL,;
NIL})

aAdd(aSX3,{	'BSW',; 		// X3_ARQUIVO
NIL,;			// X3_ORDEM
'BSW_CODUSR',;	// X3_CAMPO
NIL,;			// X3_TIPO
6,;				// X3_TAMANHO
NIL,;				// X3_DECIMAL
NIL,;// X3_TITULO
NIL,;// X3_TITSPA
NIL,;// X3_TITENG
NIL,;// X3_DESCRIC
NIL,;// X3_DESCSPA
NIL,;// X3_DESCENG
NIL,;			// X3_PICTURE
NIL,;			// X3_VALID
NIL,;		// X3_USADO
NIL,;			// X3_RELACAO
NIL,;			// X3_F3
NIL,;				// X3_NIVEL
NIL,;		// X3_RESERV
NIL,;			// X3_CHECK
NIL,;			// X3_TRIGGER
NIL,;			// X3_PROPRI
NIL,;			// X3_BROWSE
NIL,;			// X3_VISUAL
NIL,;			// X3_CONTEXT
NIL,;			// X3_OBRIGAT
NIL,;			// X3_VLDUSER
NIL,;			// X3_CBOX
NIL,;			// X3_CBOXSPA
NIL,;			// X3_CBOXENG
NIL,;			// X3_PICTVAR
NIL,;			// X3_WHEN
NIL,;			// X3_INIBRW
NIL,;			// X3_GRPSXG
'',;			// X3_FOLDER
NIL,;			// X3_PYME
NIL,;			// X3_CONDSQL
NIL,;			// X3_CHKSQL
NIL,;			// X3_IDXSRV
NIL,;			// X3_ORTOGRA
NIL,;			// X3_IDXFLD
NIL,;			// X3_TELA
NIL,;
NIL})


cSeq := PLSRETSEQ('BSW','BSW_TPPOR')

aAdd(aSX3,{	'BSW',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'BSW_TPPOR',;	// X3_CAMPO
'C',;			// X3_TIPO
1,;				// X3_TAMANHO
0,;				// X3_DECIMAL
'Tp. Portal',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Tipo Portal',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
'',;			// X3_CHECK
'',;			// X3_TRIGGER
'',;			// X3_PROPRI
'S',;			// X3_BROWSE
'V',;			// X3_VISUAL
'',;			// X3_CONTEXT
X3_OBRIGAT,;			// X3_OBRIGAT
'',;			// X3_VLDUSER
'1=Prestador;2=Empresa;3=Beneficiário',;			// X3_CBOX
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
"Informe o Tipo de portal ",;
"que o usuário possui acesso",;
"                                       "})

aAdd(aSX3,{	'BSW',; 		// X3_ARQUIVO
'05',;			// X3_ORDEM
'BSW_SENREL',;	// X3_CAMPO
'C',;			// X3_TIPO
20,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Senha Real',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Senha Real',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'PLSMREL()',; // X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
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
'',;			// X3_TELA
"Senha real",;
"                                       "})

aAdd(aSX3,{	'BSO',; 		// X3_ARQUIVO
"03",;			// X3_ORDEM
'BSO_CODINT',;	// X3_CAMPO
'C',;			// X3_TIPO
4,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Operadora',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Operadora',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'Vazio() .Or. PlsZero() .And. PLSVLDINT(M->BSO_CODINT) .And. PLSCV("4")',;			// X3_VALID
X3_USADO,;		// X3_USADO
'Iif(inclui,PLSINTPAD(),BSO->BSO_CODINT)',;			// X3_RELACAO
'B89PLS',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
'',;			// X3_CHECK
'S',;			// X3_TRIGGER
'',;			// X3_PROPRI
'',;			// X3_BROWSE
'',;			// X3_VISUAL
'',;			// X3_CONTEXT
X3_OBRIGAT,;			// X3_OBRIGAT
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
"Código da Operadora de saúde que ",;
"terá acesso no Portal Plano de Saúde.",;
"                                       "})

aAdd(aSX3,{	'BSO',; 		// X3_ARQUIVO
NIL,;			// X3_ORDEM
'BSO_CODUSR',;	// X3_CAMPO
NIL,;			// X3_TIPO
6,;				// X3_TAMANHO
NIL,;				// X3_DECIMAL
NIL,;// X3_TITULO
NIL,;// X3_TITSPA
NIL,;// X3_TITENG
NIL,;// X3_DESCRIC
NIL,;// X3_DESCSPA
NIL,;// X3_DESCENG
NIL,;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'M->BSW_CODUSR',;			// X3_RELACAO
'',;			// X3_F3
NIL,;				// X3_NIVEL
NIL,;		// X3_RESERV
NIL,;			// X3_CHECK
'',;			// X3_TRIGGER
NIL,;			// X3_PROPRI
'',;			// X3_BROWSE
'V',;			// X3_VISUAL
NIL,;			// X3_CONTEXT
NIL,;			// X3_OBRIGAT
NIL,;			// X3_VLDUSER
NIL,;			// X3_CBOX
NIL,;			// X3_CBOXSPA
NIL,;			// X3_CBOXENG
NIL,;			// X3_PICTVAR
NIL,;			// X3_WHEN
NIL,;			// X3_INIBRW
NIL,;			// X3_GRPSXG
'',;			// X3_FOLDER
NIL,;			// X3_PYME
NIL,;			// X3_CONDSQL
NIL,;			// X3_CHKSQL
NIL,;			// X3_IDXSRV
NIL,;			// X3_ORTOGRA
NIL,;			// X3_IDXFLD
NIL,;			// X3_TELA
"Código de usuário que terá acesso ",;
"á este local de atendimento desta ",; 
"RDA no Portal Plano de Saúde.",;
NIL})

aAdd(aSX3,{	'BSO',; 		// X3_ARQUIVO
NIL,;			// X3_ORDEM
'BSO_CODIGO',;	// X3_CAMPO
NIL,;			// X3_TIPO
NIL,;				// X3_TAMANHO
NIL,;				// X3_DECIMAL
NIL,;// X3_TITULO
NIL,;// X3_TITSPA
NIL,;// X3_TITENG
NIL,;// X3_DESCRIC
NIL,;// X3_DESCSPA
NIL,;// X3_DESCENG
NIL,;			// X3_PICTURE
'Vazio() .Or. PLSBAUOPE(M->BSO_CODIGO) .And. PLSCV("0")',;			// X3_VALID
X3_USADO,;		// X3_USADO
NIL,;			// X3_RELACAO
'BAUPLS',;			// X3_F3
NIL,;				// X3_NIVEL
X3_RESERV,;			// X3_RESERV
NIL,;			// X3_CHECK
'S',;			// X3_TRIGGER
NIL,;			// X3_PROPRI
'S',;			// X3_BROWSE
NIL,;			// X3_VISUAL
NIL,;			// X3_CONTEXT
X3_OBRIGAT,;	// X3_OBRIGAT
'If( Empty(M->BSO_CODIGO), .T., PlsZero("M->BSO_CODIGO") )',;			// X3_VLDUSER
NIL,;			// X3_CBOX
NIL,;			// X3_CBOXSPA
NIL,;			// X3_CBOXENG
NIL,;			// X3_PICTVAR
NIL,;			// X3_WHEN
NIL,;			// X3_INIBRW
NIL,;			// X3_GRPSXG
NIL,;			// X3_FOLDER
'S',;			// X3_PYME
NIL,;			// X3_CONDSQL
NIL,;			// X3_CHKSQL
NIL,;			// X3_IDXSRV
NIL,;			// X3_ORTOGRA
NIL,;			// X3_IDXFLD
NIL,;			// X3_TELA
"Informe o código da RDA Rede Atendimento",; 
"que será Vinculado no Portal Plano  ",;
"de Saúde",;
NIL})

aAdd(aSX3,{	'BSO',; 		// X3_ARQUIVO
'04',;			// X3_ORDEM
'BSO_NOMRDA',;	// X3_CAMPO
'C',;			// X3_TIPO
40,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Nome da Rda',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Nome da Rda',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'If(Inclui,"",BAU->(Posicione("BAU",1,xFilial("BAU") + BSO->BSO_CODIGO,"BAU_NOME")))',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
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
'BAU->(Posicione("BAU",1,xFilial("BAU")+BSO->BSO_CODIGO,"BAU_NOME"))',;			// X3_INIBRW
'',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Nome da  Rede de ATendimento ",;
"no Portal Plano de Saúde. ",;
"                                       "})


aAdd(aSX3,{	'BSO',; 		// X3_ARQUIVO
NIL,;			// X3_ORDEM
'BSO_CODLOC',;	// X3_CAMPO
NIL,;			// X3_TIPO
NIL,;				// X3_TAMANHO
NIL,;				// X3_DECIMAL
NIL,;// X3_TITULO
NIL,;// X3_TITSPA
NIL,;// X3_TITENG
NIL,;// X3_DESCRIC
NIL,;// X3_DESCSPA
NIL,;// X3_DESCENG
NIL,;			// X3_PICTURE
'Vazio() .Or. ExistCpo("BB8",M->BSO_CODIGO+PLSINTPAD()+M->BSO_CODLOC,1)',;			// X3_VALID
X3_USADO,;		// X3_USADO
'',;			// X3_RELACAO
'B4CPLS',;			// X3_F3
NIL,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
NIL,;			// X3_CHECK
'S',;			// X3_TRIGGER
NIL,;			// X3_PROPRI
NIL,;			// X3_BROWSE
'',;			// X3_VISUAL
NIL,;			// X3_CONTEXT
X3_OBRIGAT,;	// X3_OBRIGAT
'If( Empty(M->BSO_CODLOC), .T., PlsZero("M->BSO_CODLOC") )',;			// X3_VLDUSER
NIL,;			// X3_CBOX
NIL,;			// X3_CBOXSPA
NIL,;			// X3_CBOXENG
NIL,;			// X3_PICTVAR
NIL,;			// X3_WHEN
NIL,;			// X3_INIBRW
NIL,;			// X3_GRPSXG
NIL,;			// X3_FOLDER
NIL,;			// X3_PYME
NIL,;			// X3_CONDSQL
NIL,;			// X3_CHKSQL
NIL,;			// X3_IDXSRV
NIL,;			// X3_ORTOGRA
NIL,;			// X3_IDXFLD
NIL,;			// X3_TELA
"Código local de atendimento da ",;
"RDA no Portal Plano de Saúde. ",;
NIL})

aAdd(aSX3,{	'BSO',; 		// X3_ARQUIVO
'05',;			// X3_ORDEM
'BSO_DESLOC',;	// X3_CAMPO
'C',;			// X3_TIPO
40,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Desc. Local',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Desc. Local',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_USADO,;		// X3_USADO
'If(Inclui,"",BB8->(Posicione("BB8",1,xFilial("BB8")+BSO->BSO_CODIGO+PLSINTPAD()+BSO->BSO_CODLOC,"BB8_DESLOC")))',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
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
'PLSA226NLC()',;			// X3_INIBRW
'',;			// X3_GRPSXG
'',;			// X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			// X3_TELA
"Descrição do local de atendimento ",;
"desta RDA no Portal Plano de Saúde. ",;
"                                       "})

cSeq := PLSRETSEQ('BB8','BB8_LATLON')

aAdd(aSX3,{	'BB8',; 		// X3_ARQUIVO
cSeq,;			// X3_ORDEM
'BB8_LATLON',;	// X3_CAMPO
'C',;			// X3_TIPO
50,;// X3_TAMANHO
0,;				// X3_DECIMAL
'Latit. Long.',;	// X3_TITULO
'',;			// X3_TITSPA
'',;			// X3_TITENG
'Latitude / Longitude',;	// X3_DESCRIC
'',;			// X3_DESCSPA
'',;			// X3_DESCENG
'@!',;			// X3_PICTURE
'',;			// X3_VALID
X3_NAOUSADO,;		// X3_USADO
'',;			// X3_RELACAO
'',;			// X3_F3
1,;				// X3_NIVEL
X3_RESERV,;		// X3_RESERV
'',;			// X3_CHECK
'',;			// X3_TRIGGER
'',;			// X3_PROPRI
'N',;			// X3_BROWSE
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
"Latitude e Longitude do endereco",;
"                                       "})


cSeq := PLSRETSEQ('BDE','BDE_PROTOC')
AADD(aSX3,{"BDE",;  	// X3_ARQUIVO
cSeq,;// X3_ORDEM
"BDE_PROTOC",;// X3_CAMPO
"C",;// X3_TIPO
12,;// X3_TAMANHO
00,;// X3_DECIMAL
"Protocolo 	",;// X3_TITULO
"Protocolo   ",;// X3_TITSPA
"Protocolo   ",;// X3_TITENG
"Protocolo Web            ",;// X3_DESCRIC
"Protocolo Web            ",;// X3_DESCSPA
"Protocolo Web            ",;// X3_DESCENG
"@!                                           ",;// X3_PICTURE
"",;// X3_VALID
"€€€€€€€€€€€€€€ ",;// X3_USADO
"",;// X3_RELACAO
"",;// X3_F3
01,;// X3_NIVEL
"şA",;// X3_RESERV
"",;// X3_CHECK
"",;// X3_TRIGGER
"",;// X3_PROPRI
"N",;// X3_BROWSE
"V",;// X3_VISUAL
"R",;// X3_CONTEXT
"",;// X3_OBRIGAT
"",;// X3_VLDUSER
"",;// X3_CBOX
"",;// X3_CBOXSPA
"",;// X3_CBOXENG
"",;// X3_PICTVAR
"",;// X3_WHEN
"",;// X3_INIBRW
"",;// X3_GRPSXG
"",;// X3_FOLDER
"S",;// X3_PYME
"",;// X3_CONDSQL
"",;// X3_CHKSQL
"N",;// X3_IDXSRV
"N",;// X3_ORTOGRA
"N",;// X3_IDXFLD
"",;// X3_TELA
"Este campo faz referencia  ao Numero de ",;
"Protocolo Web emitido ao Beneficiario ",;
"na Rotina de Informe/Perda e ",;
"Roubo do Portal Beneficiário ",;
"                                       "})

cSeq := PLSRETSEQ('BED','BED_PROTOC')
AADD(aSX3,{"BED",;// X3_ARQUIVO
cSeq,;// X3_ORDEM
"BED_PROTOC",;// X3_CAMPO
"C",;// X3_TIPO
12,;// X3_TAMANHO
00,;// X3_DECIMAL
"Protocolo	",;// X3_TITULO
"Protocolo   ",;// X3_TITSPA
"Protocolo   ",;// X3_TITENG
"Protocolo Web            ",;// X3_DESCRIC
"Protocolo Web            ",;// X3_DESCSPA
"Protocolo Web            ",;// X3_DESCENG
"@!",;// X3_PICTURE
"",;// X3_VALID
"€€€€€€€€€€€€€€ ",;// X3_USADO
"",;// X3_RELACAO
"",;// X3_F3
01,;// X3_NIVEL
"şA",;// X3_RESERV
"",;// X3_CHECK
"",;// X3_TRIGGER
"",;// X3_PROPRI
"N",;// X3_BROWSE
"V",;// X3_VISUAL
"R",;// X3_CONTEXT
"",;// X3_OBRIGAT
"",;// X3_VLDUSER
"",;// X3_CBOX
"",;// X3_CBOXSPA
"",;// X3_CBOXENG
"",;// X3_PICTVAR
"",;// X3_WHEN
"",;// X3_INIBRW
"",;// X3_GRPSXG
"2",;// X3_FOLDER
"S",;// X3_PYME
"",;// X3_CONDSQL
"",;// X3_CHKSQL
"N",;// X3_IDXSRV
"N",;// X3_ORTOGRA
"N",;// X3_IDXFLD
"",;// X3_TELA
"Este campo faz referencia  ao Numero ",;
"de Protocolo Web emitido ao ",;
"Beneficiario na Rotina de Informe/Perda ",;
"e Roubo do Portal Beneficiário ",;
"                                       "})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua( Len(aSX3) )
SX3->( DbSetOrder(2) )
dBSelectArea("SX3")
cCampo := ""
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
		
		cCampo += aSX3[i,3]+CHR(13)+CHR(10)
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
				
				PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
				{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
				{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
			Endif
		Next j
		
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
next i

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampo
EndIf

Return(cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSAtuSIX ºAutor  ³Totvs		         º Data ³  21/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSIX()
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

SIX->( dbSetorder(01) )
If SIX->( dbSeek("BSO") )
	While !SIX->( Eof() ) .And. SIX->INDICE == 'BSO'
		If AllTrim(SIX->ORDEM) > "1"
			SIX->( Reclock("SIX", .F.) )
			SIX->( dbDelete() )
			SIX->( MsUnlock() )
		EndIf
		SIX->( dbSkip() )
	Enddo
Endif


aAdd(aSIX,{	'BSO',; 								// INDICE
			'1',;		   							// ORDEM
			'BSO_FILIAL + BSO_CODUSR + BSO_CODIGO + BSO_CODLOC + BSO_CODINT',;	// CHAVE
			"Usuario + Rda + Local + Operadora",;		// DESCRICAO
			'',;		// DESCSPA
			'',;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})
			
aAdd(aSIX,{	'B40',; 								// INDICE
			'1',;		   							// ORDEM
			'B40_FILIAL + B40_CODUSR + B40_CODINT + B40_CODEMP + B40_NUMCON + B40_VERCON + B40_SUBCON + B40_VERSUB',;	// CHAVE
			"Usuario + Empresa + Operadora + Contrato + SubContrato",;		// DESCRICAO
			'',;		// DESCSPA
			'',;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

aAdd(aSIX,{	'B49',; 								// INDICE
			'1',;		   							// ORDEM
			'B49_FILIAL + B49_CODUSR + B49_BENEFI',;	// CHAVE
			"Usuario + Beneficiário",;		// DESCRICAO
			'',;		// DESCSPA
			'',;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))

cTexto += "Indices atualizados  : "+CHR(13)+CHR(10)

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
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSAtuSX9 ºAutor  ³Totvs		         º Data ³  21/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX9()
Local cTexto    := ''
Local aSx9      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local lDelInd   := .F.

aEstrut := { 'X9_DOM'   , 'X9_IDENT'  , 'X9_CDOM'   , 'X9_EXPDOM', 'X9_EXPCDOM' ,'X9_PROPRI', ;
'X9_LIGDOM', 'X9_LIGCDOM', 'X9_CONDSQL', 'X9_USEFIL', 'X9_ENABLE' }


aAdd(aSX9,{	'BSO',; 								// DOM
'001',;		   							// IDENT
'B40',;									// CDOM
"BSO_CODUSR+BSO_CODINT",;		// EXPDOM
"B40_CODUSR+B40_CODINT",;		//EXOCDOM
"S",;									// PROPRI
"1",;									// LIGDOM
"N",;									// LIGCDOM
"",;									// CONDSQL
"S",;									// USERFIL
'S'})									// ENABLE

aAdd(aSX9,{	'BSO',; 								// DOM
'002',;		   							// IDENT
'B49',;									// CDOM
"BSO_CODUSR",;		// EXPDOM
"B49_CODUSR",;		//EXOCDOM
"S",;									// PROPRI
"1",;									// LIGDOM
"N",;									// LIGCDOM
"",;									// CONDSQL
"S",;									// USERFIL
'S'})									// ENABLE


ProcRegua(Len(aSX9))

dbSelectArea("SX9")
SX9->(DbSetOrder(2))

cTexto += "SX9 atualizados  : "+CHR(13)+CHR(10)

For i:= 1 To Len(aSX9)
	If !Empty(aSX9[i,1])
		If !MsSeek(aSX9[i,3]+aSX9[i,1])
			RecLock("SX9",.T.)
			lDelInd := .F.
		Else
			RecLock("SX9",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		
		For j:=1 To Len(aSX9[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSX9[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		
		cTexto += +CHR(13)+CHR(10)+("X9_CDOM - "+aSX9[i,1])+CHR(13)+CHR(10)
		
		If lDelInd
			#IFDEF TOP
				TcInternal(60,RetSqlName(aSX9[i,1]) + "|" + RetSqlName(aSX9[i,1]) + aSX9[i,2]) //Exclui sem precisar baixar o TOP
			#ELSE
				cDelInd += aSX9[i,1]+"/"
			#ENDIF
		Endif
		
		IncProc("Atualizando dicionário de Relacionamento...")
	EndIf
Next i

Return(cTexto+CHR(13)+CHR(10))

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

SX7->( dbSetorder(01) )
If SX7->( dbSeek("BSO_CODUSR") )
	While !SX7->( Eof() ) .and. SX7->X7_CAMPO == "BSO_CODUSR"
		SX7->( RecLock("SX7", .F.) )
		SX7->( dbDelete() )
		SX7->( MsUnlock() )
		
		SX7->( dbSkip() )
	Enddo
Endif

aAdd(aSX7,{	'BSO_CODINT' ,;		// X7_CAMPO
'001',;			// X7_SEQUENC
'""',;			// X7_REGRA
'BSO_CODIGO',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'BSO_CODINT' ,;		// X7_CAMPO
'002',;			// X7_SEQUENC
'""',;			// X7_REGRA
'BSO_CODLOC',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'BSO_CODINT' ,;		// X7_CAMPO
'003',;			// X7_SEQUENC
'""',;			// X7_REGRA
'BSO_NOMRDA',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'BSO_CODINT' ,;		// X7_CAMPO
'004',;			// X7_SEQUENC
'""',;			// X7_REGRA
'BSO_DESLOC',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'BSO_CODIGO' ,;		// X7_CAMPO
'001',;			// X7_SEQUENC
'BAU->BAU_NOME',;			// X7_REGRA
'BSO_NOMRDA',;			// X7_CDOMIN
'P',;			// X7_TIPO
'S',;			// X7_SEEK
'BAU',;			// X7_ALIAS
1,;			// X7_ORDEM
'xFilial("BAU") + M->BSO_CODIGO',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'BSO_CODIGO' ,;		// X7_CAMPO
'002',;			// X7_SEQUENC
'""',;			// X7_REGRA
'BSO_CODLOC',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'BSO_CODIGO' ,;		// X7_CAMPO
'003',;			// X7_SEQUENC
'""',;			// X7_REGRA
'BSO_DESLOC',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'BSO_CODLOC' ,;		// X7_CAMPO
'001',;			// X7_SEQUENC
'BB8->BB8_DESLOC',;			// X7_REGRA
'BSO_DESLOC',;			// X7_CDOMIN
'P',;			// X7_TIPO
'S',;			// X7_SEEK
'BB8',;			// X7_ALIAS
1,;			// X7_ORDEM
'xFilial("BB8") + M->BSO_CODIGO+PLSINTPAD()+M->BSO_CODLOC',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'B40_CODINT' ,;		// X7_CAMPO
'001',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_CODEMP',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'B40_CODINT' ,;		// X7_CAMPO
'002',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_DESEMP',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'B40_CODINT' ,;		// X7_CAMPO
'003',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_NUMCON',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'B40_CODINT' ,;		// X7_CAMPO
'004',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_VERCON',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'B40_CODINT' ,;		// X7_CAMPO
'005',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_DESCON',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'B40_CODINT' ,;		// X7_CAMPO
'006',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_SUBCON',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'B40_CODINT' ,;		// X7_CAMPO
'007',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_VERSUB',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'B40_CODINT' ,;		// X7_CAMPO
'008',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_DESSUB',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'B40_CODEMP' ,;		// X7_CAMPO
'001',;			// X7_SEQUENC
'BG9->BG9_DESCRI',;			// X7_REGRA
'B40_DESEMP',;			// X7_CDOMIN
'P',;			// X7_TIPO
'S',;			// X7_SEEK
'BG9',;			// X7_ALIAS
1,;			// X7_ORDEM
'xFilial("BG9") + PLSINTPAD() + M->B40_CODEMP',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'B40_CODEMP' ,;		// X7_CAMPO
'002',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_NUMCON',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'B40_CODEMP' ,;		// X7_CAMPO
'003',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_VERCON',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'B40_CODEMP' ,;		// X7_CAMPO
'004',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_DESCON',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'B40_CODEMP' ,;		// X7_CAMPO
'005',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_SUBCON',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'B40_CODEMP' ,;		// X7_CAMPO
'006',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_VERSUB',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'B40_CODEMP' ,;		// X7_CAMPO
'007',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_DESSUB',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'B40_NUMCON' ,;		// X7_CAMPO
'001',;			// X7_SEQUENC
'BT5->BT5_VERSAO',;			// X7_REGRA
'B40_VERCON',;			// X7_CDOMIN
'P',;			// X7_TIPO
'S',;			// X7_SEEK
'BT5',;			// X7_ALIAS
1,;			// X7_ORDEM
'xFilial("BT5") + PLSINTPAD() + cCodEmp + M->B40_NUMCON',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'B40_NUMCON' ,;		// X7_CAMPO
'002',;			// X7_SEQUENC
'BT5->BT5_NOME',;			// X7_REGRA
'B40_DESCON',;			// X7_CDOMIN
'P',;			// X7_TIPO
'S',;			// X7_SEEK
'BT5',;			// X7_ALIAS
1,;			// X7_ORDEM
'xFilial("BT5") + PLSINTPAD() + cCodEmp + M->(B40_NUMCON + B40_VERCON)',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'B40_NUMCON' ,;		// X7_CAMPO
'003',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_SUBCON',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'B40_NUMCON' ,;		// X7_CAMPO
'004',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_VERSUB',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'B40_NUMCON' ,;		// X7_CAMPO
'005',;			// X7_SEQUENC
'""',;			// X7_REGRA
'B40_DESSUB',;			// X7_CDOMIN
'P',;			// X7_TIPO
'N',;			// X7_SEEK
'',;			// X7_ALIAS
0,;			// X7_ORDEM
'',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'B40_SUBCON' ,;		// X7_CAMPO
'001',;			// X7_SEQUENC
'BQC->BQC_VERSUB',;			// X7_REGRA
'B40_VERSUB',;			// X7_CDOMIN
'P',;			// X7_TIPO
'S',;			// X7_SEEK
'BQC',;			// X7_ALIAS
1,;			// X7_ORDEM
'xFilial("BQC")+PLSINTPAD()+cCodEmp+M->(B40_NUMCON+B40_VERCON+B40_SUBCON)',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI


aAdd(aSX7,{	'B40_SUBCON' ,;		// X7_CAMPO
'002',;			// X7_SEQUENC
'BQC->BQC_DESCRI',;			// X7_REGRA
'B40_DESSUB',;			// X7_CDOMIN
'P',;			// X7_TIPO
'S',;			// X7_SEEK
'BQC',;			// X7_ALIAS
1,;			// X7_ORDEM
'xFilial("BQC")+PLSINTPAD()+cCodEmp+M->(B40_NUMCON+B40_VERCON+B40_SUBCON+B40_VERSUB)',;			// X7_CHAVE
'',;			// X7_CONDIC
'S'})			//X7_PROPRI

aAdd(aSX7,{	'B49_BENEFI' ,;		// X7_CAMPO
'001',;			// X7_SEQUENC
'BA1->BA1_NOMUSR',;			// X7_REGRA
'B49_NOMBEN',;			// X7_CDOMIN
'P',;			// X7_TIPO
'S',;			// X7_SEEK
'BG9',;			// X7_ALIAS
2,;			// X7_ORDEM
'xFilial("BA1") + M->B49_BENEFI',;			// X7_CHAVE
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
		IncProc("Atualizando Gatilhos...")
	EndIf
Next i

Return("")
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSAtuSXB ºAutor  ³Totvs		         º Data ³  21/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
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

aAdd(aSXB,{ "B4CPLS",; // Alias
			"1",;		// Tipo
			"01",;		// Sequencia
			"DB",;		// Coluna
			"Locais Atndimento",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BB8"})		// Contem

aAdd(aSXB,{ "B4CPLS",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Sequencia",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			""})		// Contem

aAdd(aSXB,{ "B4CPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Sequencia",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BB8->BB8_CODLOC"})		// Contem

aAdd(aSXB,{ "B4CPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"02",;		// Coluna
			"Codigo",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BB8->BB8_LOCAL"})		// Contem

aAdd(aSXB,{ "B4CPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"03",;		// Coluna
			"Local",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BB8->BB8_DESLOC"})		// Contem


aAdd(aSXB,{ "B4CPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"04",;		// Coluna
			"Endereco",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BB8->BB8_END"})		// Contem


aAdd(aSXB,{ "B4CPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"05",;		// Coluna
			"Numero",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BB8->BB8_NR_END"})		// Contem

aAdd(aSXB,{ "B4CPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"06",;		// Coluna
			"Complemento",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BB8->BB8_COMEND"})		// Contem

aAdd(aSXB,{ "B4CPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"07",;		// Coluna
			"Municipio",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BB8->BB8_MUN"})		// Contem


aAdd(aSXB,{ "B4CPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"08",;		// Coluna
			"Bairro",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BB8->BB8_BAIRRO"})		// Contem
			

aAdd(aSXB,{ "B4CPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"09",;		// Coluna
			"Estado",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BB8->BB8_EST"})		// Contem

aAdd(aSXB,{ "B4CPLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"10",;		// Coluna
			"Telefone",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BB8->BB8_TEL"})		// Contem


aAdd(aSXB,{ "B4CPLS",; // Alias
			"5",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BB8->BB8_CODLOC"})		// Contem

aAdd(aSXB,{ "B4CPLS",; // Alias
			"6",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"BB8->BB8_CODIGO == cCodRda .And. BB8->BB8_CODINT == PLSINTPAD()"})		// Contem
			
aAdd(aSXB,{ "BB4PLS",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			'',;		// Desc Portugues
			'',;		// Desc Espanhol
			'',;		// Desc Ingles
			"PLSPESUSER(.T.)"})	// Contem
			

aAdd(aSXB,{ "BAUPLS",; // Alias
			"6",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			'',;		// Desc Portugues
			'',;		// Desc Espanhol
			'',;		// Desc Ingles
			"BAW->(DbSeek(xFilial('BAW')+BAU->BAU_CODIGO+PLSINTPAD())) .And. PLSFilTp6('BAU') "})	// Contem
			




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

cTexto := "Foram alteradas/criadas as seguintes consultas: "+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10)

Return(cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSAtuSX2 ºAutor  ³Totvs		         º Data ³  21/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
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
SX2->( MsSeek("SE1") )
cPath := SX2->X2_PATH

aAdd(aSX2,{	"BSO",;								// Chave
NIL,;								// Path
"BSO"+Substr(RetSqlName("SE1"),4),;// Arquivo
"Usuario Portal x Prestador",; 				// Nome Portugues
"Usuario Portal x Prestador",;				// Nome Espanhol
"Usuario Portal x Prestador",;				// nome ingles
NIL,;								// Rotina
NIL,;								// Modo
NIL,;								// ModoUn
NIL,;								// ModoEmp
NIL,;									// Delet
NIL,;								// TTS
"BSO_FILIAL + BSO_CODUSR + BSO_CODIGO + BSO_CODLOC + BSO_CODINT",;// Unico
NIL,;								// PYME
33})								// Modulo

aAdd(aSX2,{	"B40",;								// Chave
cPath,;								// Path
"B40"+Substr(RetSqlName("SE1"),4),;// Arquivo
"Usuário Portal x Empresa",; 				// Nome Portugues
"",;				// Nome Espanhol
"",;				// nome ingles
"",;								// Rotina
"C",;								// Modo
"E",;								// ModoUn
"E",;								// ModoEmp
0,;									// Delet
"",;								// TTS
"B40_FILIAL + B40_CODUSR + B40_CODEMP + B40_NUMCON + B40_VERCON + B40_SUBCON + B40_VERSUB + B40_CODINT",;// Unico
"N",;								// PYME
33})								// Modulo

aAdd(aSX2,{	"B49",;								// Chave
cPath,;								// Path
"B49"+Substr(RetSqlName("SE1"),4),;// Arquivo
"Usuário Portal x Beneficiário",; 				// Nome Portugues
"",;				// Nome Espanhol
"",;				// nome ingles
"",;								// Rotina
"C",;								// Modo
"E",;								// ModoUn
"E",;								// ModoEmp
0,;									// Delet
"",;								// TTS
"B49_FILIAL + B49_CODUSR + B49_BENEFI",;// Unico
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
		IncProc("Atualizando Dicionário de Dados..."+aSX2[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := "As seguintes tabelas foram criadas/alteradas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSRETSEQ  ³ Autor ³ Totvs				³ Data ³ 04.02.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Retorna sequencia do compatibilizador						³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSRETSEQ(cAlias,cCampo,cSeq)
LOCAL cRet  := "00"
LOCAL aArea := GetArea()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se deve pegar o ultimo da tabela - posiciona no ultimo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Empty(cSeq)
	SX3->( dbSetOrder(1) )
	SX3->( MsSeek( cAlias + "ZZ",.T.) )
	SX3->( DbSkip(-1) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ pega a ultima ordem da tabela
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == cAlias
		cRet := SX3->X3_ORDEM
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Soma 1 ou retorna o posicionado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
SX3->( DbSetOrder(2) )
If  ! SX3->( MsSeek(cCampo) )
	If Empty(cSeq)
		cRet := Soma1(cRet,2)
	Else
		cRet := Soma1(cSeq,2)
	EndIf
Else
	cRet := SX3->X3_ORDEM
EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(cRet)




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX1  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica as perguntas incluindo-as caso nao existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX1()
Local aArea 			:= GetArea()
Local aRegs 			:= {}
Local i	  					:= 0
Local j     			:= 0
Local lInclui		:= .F.
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local cTexto      := ''

// Cria grupo de perguntas PLR996R
cPerg 									:= PADR("PLR580", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"22","Imprime Bloco 1	?         ","                              ","                              ","mv_chn","N",01,00,01,"C","                                                            ","mv_par22       ","Não          ","               ","               ","                                                            ","               ","Sim          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"23","Imprime Bloco 2	?         ","                              ","                              ","mv_cho","N",01,00,01,"C","                                                            ","mv_par23       ","Não          ","               ","               ","                                                            ","               ","Sim          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"24","Imprime Bloco 3	?         ","                              ","                              ","mv_chp","N",01,00,01,"C","                                                            ","mv_par24       ","Não          ","               ","               ","                                                            ","               ","Sim          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"25","Imprime Bloco 4	?         ","                              ","                              ","mv_chq","N",01,00,01,"C","                                                            ","mv_par25       ","Não          ","               ","               ","                                                            ","               ","Sim          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"26","Salva Imagem Boleto Spoll?","                              ","                              ","mv_chr","N",01,00,01,"C","                                                            ","mv_par26       ","Não          ","               ","               ","                                                            ","               ","Sim          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
	lInclui := !dbSeek(cPerg + aRegs[i,2])
	RecLock("SX1", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Endif
	Next
	MsUnlock()
	
	aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
	IF i == 1
		AADD(aHelpPor,"Informe neste parâmetro Se Deseja   ")
		AADD(aHelpPor," que seja Impresso a Primeira Pagina "   )
		AADD(aHelpPor," do Boleto Bancário-Dados do Sacado"	)
	ELSEIF i==2
		AADD(aHelpPor,"Informe neste parâmetro Se Deseja   ")
		AADD(aHelpPor," que seja Impresso a Segunda Pagina "   )
		AADD(aHelpPor," do Boleto Bancário-Recibo do Sacado "	)
	ELSEIF i==3
		AADD(aHelpPor,"Informe neste parâmetro Se Deseja   ")
		AADD(aHelpPor," que seja Impresso a Terceira Pagina "   )
		AADD(aHelpPor," do Boleto Bancário"	)
		AADD(aHelpPor," -Utilizações por Beneficiário "	)
	ELSEIF i==4
		AADD(aHelpPor,"Informe neste parâmetro Se Deseja   ")
		AADD(aHelpPor," que seja Impresso a Quarta Pagina "   )
		AADD(aHelpPor," do Boleto Bancário"	)
		AADD(aHelpPor," Imagem Incluida no Boleto"	)
	ELSEIF i==5
		AADD(aHelpPor,"Informe neste parâmetro Se Deseja   ")
		AADD(aHelpPor," que seja Salvo no Diretorio de  "   )
		AADD(aHelpPor," Spool o Relatorio em Formato"	)
		AADD(aHelpPor," JPG e HTML "	)
		
	ENDIF
	PutSX1Help("P."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)
	
	cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
	
Next


// Cria grupo de perguntas PLR022
cPerg 									:= PADR("PLR022", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Operadora ?                   ","                              ","                              ","MV_CH0","C",04,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","0001                                                        ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","B89PLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"02","Empresa?                      ","                              ","                              ","MV_CH1","C",04,00,00,"G","                                                            ","MV_PAR02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","B7APLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"03","Contrato ?                    ","                              ","                              ","MV_CH2","C",12,00,00,"G","                                                            ","MV_PAR03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","B7BPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"04","Sub-contrato ?                ","                              ","                              ","MV_CH3","C",09,00,00,"G","                                                            ","MV_PAR04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","B7CPLS"," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"05","Familia ?                     ","                              ","                              ","MV_CH4","C",06,00,00,"G","                                                            ","MV_PAR05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"06","Usuario ?                     ","                              ","                              ","MV_CH5","C",17,00,00,"G","                                                            ","MV_PAR06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","BY2PLS"," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"07","Data inicial ?                ","                              ","                              ","MV_CH6","D",08,00,00,"G","                                                            ","MV_PAR07       ","               ","               ","               ","20010101                                                    ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"08","Data final ?                  ","                              ","                              ","MV_CH7","D",08,00,00,"G","                                                            ","MV_PAR08       ","               ","               ","               ","20121101                                                    ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"09","Ano de ?                      ","                              ","                              ","MV_CH8","C",04,00,00,"G","                                                            ","MV_PAR09       ","               ","               ","               ","2001                                                        ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"10","Mes de ?                      ","                              ","                              ","MV_CH9","C",02,00,00,"G","                                                            ","MV_PAR10       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"11","Ano ate ?                     ","                              ","                              ","MV_CHA","C",04,00,00,"G","                                                            ","MV_PAR11       ","               ","               ","               ","2012                                                        ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"12","Mes ate ?                     ","                              ","                              ","MV_CHB","C",02,00,00,"G","                                                            ","MV_PAR12       ","               ","               ","               ","12                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"13","Fase ?                        ","                              ","                              ","MV_CHC","C",01,00,04,"C","                                                            ","MV_PAR13       ","1=Pronta       ","               ","               ","                                                            ","               ","2=Faturada     ","               ","               ","                                                            ","               ","3=Conferencia  ","               ","               ","                                                            ","               ","4=Todas        ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"14","Apenas co-part ?              ","                              ","                              ","MV_CHD","C",01,00,02,"C","                                                            ","MV_PAR14       ","1=Nao          ","               ","               ","                                                            ","               ","2=Sim          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","              ","                                        ","      "})

dbSelectArea("SX1")
dbSetOrder(1)

For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next  
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe a Operadora de Saude  ")
	AADD(aHelpPor," que será exibida no Relatorio "	)
  ELSEIF i==2
    AADD(aHelpPor,"Informe a Empresa  ")   
   	AADD(aHelpPor," que será exibida no Relatorio "	)
  ELSEIF i==3
    AADD(aHelpPor,"Informe o Contrato ")
   	AADD(aHelpPor," que será exibido no Relatorio "	)
  ELSEIF i==4
    AADD(aHelpPor,"Informe o Sub-Contrato ")
   	AADD(aHelpPor," que será exibido no Relatorio "	)
  ELSEIF i==5
    AADD(aHelpPor,"Informe a Familia ")
   	AADD(aHelpPor," que será exibida no Relatorio "	)
  ELSEIF i==6
    AADD(aHelpPor,"Informe o Beneficiario ")
	AADD(aHelpPor," que será exibido no Relatorio "	)    
	AADD(aHelpPor," para a Exibição do relatorio "	) 
	AADD(aHelpPor," deverá ser selecionado ou a Familia  "	) 
	AADD(aHelpPor," ou o Beneficiario   "	) 
  ELSEIF i==7
    AADD(aHelpPor,"Informe a Data Incial ")
	AADD(aHelpPor," que será exibida no Relatorio "	)    
  ELSEIF i==8
    AADD(aHelpPor,"Informe a Data Final ")
	AADD(aHelpPor," que será exibida no Relatorio "	)    
  ELSEIF i==9
    AADD(aHelpPor,"Informe o Ano Inicial ")
   	AADD(aHelpPor," que será exibido no Relatorio "	)
  ELSEIF i==10
    AADD(aHelpPor,"Informe o Mes Inicial ")
	AADD(aHelpPor," que será exibido no Relatorio "	)    
  ELSEIF i==11
    AADD(aHelpPor,"Informe o Ano Final ")
	AADD(aHelpPor," que será exibido no Relatorio "	)    
  ELSEIF i==12
    AADD(aHelpPor,"Informe o Mes Final ")
	AADD(aHelpPor," que será exibido no Relatorio "	)    
  ELSEIF i==13
	AADD(aHelpPor,"Informe a Fase  da Guia no Processamento de Contas  ")
	AADD(aHelpPor,"  a ser Exibido no Relatorio ")
  ELSEIF i==14
    AADD(aHelpPor,"Informe se Somente Co-Participação ")
	AADD(aHelpPor," deverá ser exibido no Relatorio "	)    
  ENDIF
    
    PutSX1Help("P."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
Next

RestArea(aArea)


Return('SX1: ' + cTexto  + CHR(13) + CHR(10))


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
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}

AADD(aRegs,{Space(FWSizeFilial()),"MV_PLSPEXT","C","Define quais as Fases das Guias BD6_FASE que serao","                                                  ","                                                  ","exibidos no Relatorio de Extrato de Utilização no ","                                                  ","                                                  ","Portal  do Beneficiario                           ","                                                  ","                                                  ","1/2/3/4                                                                                                                                                                                                                                                   ","1/2/3/4                                                                                                                                                                                                                                                   ","1/2/3/4                                                                                                                                                                                                                                                   ","U"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{Space(FWSizeFilial()),"MV_PLSPERO","C","Define quais os Codigos de Motivo de Emissão de   ","                                                  ","                                                  ","Cartao de Perda/Roubo BPX_MOTIVO que serão exibido","                                                  ","                                                  ","s no Portal do Beneficiario                       ","                                                  ","                                                  ","1/5                                                                                                                                                                                                                                                       ","1/5                                                                                                                                                                                                                                                       ","1/5                                                                                                                                                                                                                                                       ","U"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

dbSelectArea("SX6")
dbSetOrder(1)

For i := 1 To Len(aRegs)
	
	cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
	
	dbSetOrder(1)
	lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX6", lInclui)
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


RestArea(aArea)
Return('SX6 : ' + cTexto  + CHR(13) + CHR(10))



