#INCLUDE "PROTHEUS.CH"
#include 'UPDPLSBC.CH'

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )    
#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'þÀ'


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSBC()³ Autor ³ Microsiga             ³ Data ³ 11.05.10 ³±±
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

User Function UPDPLSGHON()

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
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLSGHON"
Private cChamado  := "TPCTQ8"
Private cRef      := "Guias Honorários - Portal Prestador V3.01.00"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,") 
aadd(aSays, "e demais ajustes referentes ao chamado abaixo:") 
aadd(aSays,"   Chamado: " + cChamado)
aadd(aSays,"Pacote 2 - Tiss 3.1 ("+ cRef + ")")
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
If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?", {"Sim","Não"}) == 1  //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},"Processando","Aguarde , processando preparação dos arquivos",.F.)  //"Processando"###"Aguarde , processando preparação dos arquivos"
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
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|" //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""

PRIVATE _Filial


ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")  //"Verificando integridade dos dicionários...."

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
		cTexto += "Empresa: " + aRecnoSM0[nI][2]+CHR(13)+CHR(10)  //"Empresa: "
		_Filial := aRecnoSM0[nI][5]+aRecnoSM0[nI][6]+space(len(aRecnoSM0[nI][7]))
		DBSELECTAREA("BEA")				
		ProcRegua(8)
		
		Begin Transaction

			

			IncProc(STR0016 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ...")  
			// Atualiza SX3
			cTexto += FSAtuSX2()			
						
			IncProc("Atualizando dicionário de campos...")   //"Atualizando dicionário de campos..."
			// Atualiza SX3
			cTexto += FSAtuSX3()//PlsAtuSX3()
	                           
			IncProc("Atualizando indices...")
			ProcessMessage()
			cTexto += FSAtuSIX( )
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX7         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( STR0024 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de gatilhos"
			//cTexto += FSAtuSX7( )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SXB         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( STR0025 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de consultas padrão"
			//cTexto += FSAtuSXB( )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os helps                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( STR0026 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Helps de Campo"
			cTexto += FSAtuHlp( )

		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc("Atualização concluída." +"["+aArqUpd[nx]+"]")  //"Atualização concluída."
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " + aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela." ,{"Continuar"},2)   //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os Campos Guia                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
				
		If  MsgYesNo("Deseja carregar as configurações das Guias do Portal ?" + CHR(13)+CHR(10) +;
						"Os dados importados se referem à versão 3.01.00 da TISS." + CHR(13)+CHR(10) +;
					   "Efetue um backup das tabelas BTP, B7A, B7B, B7C e BCL antes de continuar.","Compatibilizador") 
			IncProc( "Importando configurações do portal" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Helps de Campo"
			LoadGTISS()
		EndIf
		
		//RpcClearEnv()
		
	Next nI
	
	If lOpen
		
		cTexto 	:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto  //"Log da atualizacao "
		
		If !lSel
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"  //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE "Chamado"+" ["+cChamado+"]"  From 3,0 to 340,417 PIXEL  //"   FNC: "###"   Referência: "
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
	Aviso( "Compatibilizador de Dicionários x Banco de dados", "Atenção: Não foi possível abrir o arquivo de empresas!", { "Ok" }, 2 ) //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: Não foi possível abrir o arquivo de empresas!"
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
Local cTitulo  := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) 
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},"Atualizando estruturas. Aguarde... [","Atenção!",.F.)}  //"Atualizando estruturas. Aguarde... ["###"Atenção!"
Local nI :=0
Local aRecSM0 :={}
LOCAL cSeq := ""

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
		Aviso( cTitulo, "Não existe bancos a consultar", {"Ok"} ) //"Não existe bancos a consultar"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ","Grupo Emp","Descrição","Código","Empresa","Unidade","Filial","Descrição","Recno" ;  //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"###"Recno"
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
	
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ;  //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX2 º Autor ³ TOTVS Protheus     º Data ³  04/06/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX2   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX2( )
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0
Local cTexto         := "SX2 - Tabelas" + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10) //"SX3 - Dicionário de Campos"

cTexto  += STR0028 + " SX2" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela B7C
//
aAdd( aSX2, { ;
	'B7C'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'B7C'+cEmpr																, ; //X2_ARQUIVO
	'GRUPOS DE CAMPOS'														, ; //X2_NOME
	'GRUPOS DE CAMPOS'														, ; //X2_NOMESPA
	'GRUPOS DE CAMPOS'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

aAdd( aSX2, { ;
	'B4B'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'B4B'+cEmpr																, ; //X2_ARQUIVO
	'PARTICIPACOES DE GUIAS'														, ; //X2_NOME
	'PARTICIPACOES DE GUIAS'														, ; //X2_NOMESPA
	'PARTICIPACOES DE GUIAS'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Atualizando dicionário
//
//oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	//oProcess:IncRegua2( "Atualizando Arquivos (SX2)..." )

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += "Foi incluída a tabela " + aSX2[nI][1] + CRLF
		EndIf

		RecLock( "SX2", .T. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
				Else
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

	Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
				cTexto += "Foi alterada chave unica da tabela " + aSX2[nI][1] + CRLF
			Else
				cTexto += "Foi criada   chave unica da tabela " + aSX2[nI][1] + CRLF
			EndIf
		EndIf

	EndIf

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return (cTexto)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX3 º Autor ³ TOTVS Protheus     º Data ³  04/06/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX3(  )
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
Local nI        := 0
Local nJ        := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )
Local cTexto  := "Inicio da Atualizacao" + " SX3" + CRLF + CRLF


aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}


//
// Tabela B7B
//
aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'B7B_CSS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Classe CSS'															, ; //X3_TITULO
	'Classe CSS'															, ; //X3_TITSPA
	'Classe CSS'															, ; //X3_TITENG
	'Classe CSS'															, ; //X3_DESCRIC
	'Classe CSS'															, ; //X3_DESCSPA
	'Classe CSS'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'' } ) 																		//X3_HELP

cOrdem := "00"
cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_FILIAL',;								   				// X3_CAMPO
			'C',;														// X3_TIPO
			FWSizeFilial() ,;							   				// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Filial',;													// X3_TITULO // //'Filial'
			'Filial',;		   							   				// X3_TITSPA //'Filial'
			'Filial',;									   				// X3_TITENG //'Filial'
			'Filial do Sistema',;						   				// X3_DESCRIC // //'Filial do Sistema'
			'Filial do Sistema',;						   				// X3_DESCSPA //'Filial do Sistema'
			'Filial do Sistema',;		   				   				// X3_DESCENG //'Filial do Sistema'
			'@!',;										   				// X3_PICTURE
			'',;										   				// X3_VALID
			'€€€€€€€€€€€€€€€',;							   				// X3_USADO
			'',;		   								   				// X3_RELACAO
			'',;										   				// X3_F3
			1,;															// X3_NIVEL
			"þA",;										   				// X3_RESERV
			'',;										   				// X3_CHECK
			'',;		   								   				// X3_TRIGGER
			'',;		   												// X3_PROPRI
			'N',;										   				// X3_BROWSE
			'',;										   				// X3_VISUAL
			'',;		   								   				// X3_CONTEXT
			'',;		   								   				// X3_OBRIGAT
			'',;														// X3_VLDUSER
			'',;														// X3_CBOX
			'',;										   				// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;		   								   				// X3_PICTVAR
			'',;		   												// X3_WHEN
			'',;		   								   				// X3_INIBRW
			'033',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			''})		   								   				// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_SEQUEN',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Sequencial',;		   											// X3_TITULO // //'Filial'
			'Sequencial',;													// X3_TITSPA //'Filial'
			'Sequencial',;													// X3_TITENG //'Filial'
			'Sequencial',;												// X3_DESCRIC // //'Filial do Sistema'
			'Sequencial',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Sequencial',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'P09LSEQCRI()',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_OPEMOV',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Operadora',;		   											// X3_TITULO // //'Filial'
			'Operadora',;													// X3_TITSPA //'Filial'
			'Operadora',;													// X3_TITENG //'Filial'
			'Operadora',;												// X3_DESCRIC // //'Filial do Sistema'
			'Operadora',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Operadora',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'If(Empty(M->B4B_OPEMOV),.T.,BA0->(ExistCpo("BA0",M->B4B_OPEMOV,1)))',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'PlsintPad()',;		   												// X3_RELACAO
			'B89PLS',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_ANOAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ano Autori',;		   											// X3_TITULO // //'Filial'
			'Ano Autori',;													// X3_TITSPA //'Filial'
			'Ano Autori',;													// X3_TITENG //'Filial'
			'Ano Autori',;												// X3_DESCRIC // //'Filial do Sistema'
			'Ano Autori',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Ano Autori',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_MESAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Mes Autori',;		   											// X3_TITULO // //'Filial'
			'Mes Autori',;													// X3_TITSPA //'Filial'
			'Mes Autori',;													// X3_TITENG //'Filial'
			'Mes Autori',;												// X3_DESCRIC // //'Filial do Sistema'
			'Mes Autori',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Mes Autori',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_NUMAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro Autori',;		   											// X3_TITULO // //'Filial'
			'Nro Autori',;													// X3_TITSPA //'Filial'
			'Nro Autori',;													// X3_TITENG //'Filial'
			'Nro Autori',;												// X3_DESCRIC // //'Filial do Sistema'
			'Nro Autori',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Nro Autori',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_GRAUPA',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Grau Part.',;		   											// X3_TITULO // //'Filial'
			'Grau Part.',;													// X3_TITSPA //'Filial'
			'Grau Part.',;													// X3_TITENG //'Filial'
			'Grau Part.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Grau Part.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Grau Part.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'Vazio() .Or. (BWT->(ExistCpo("BWT",M->B4B_OPEMOV+M->B4B_GRAUPA,1) .AND. PLSA090PRO()))',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'BGDPLS',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_SICONS',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			7,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Sigla Cons.',;		   											// X3_TITULO // //'Filial'
			'Sigla Cons.',;													// X3_TITSPA //'Filial'
			'Sigla Cons.',;													// X3_TITENG //'Filial'
			'Sigla Cons.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Sigla Cons.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Sigla Cons.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'If(Empty(M->B4B_SICONS),.T.,ExistCpo("BAH",M->B4B_SICONS))                                                                        ',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'GETMV("MV_PLSIGLA")                                                                                   ',;		   												// X3_RELACAO
			'B53PLS',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_NUCONS',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			15,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Num. Cons.',;		   											// X3_TITULO // //'Filial'
			'Num. Cons.',;													// X3_TITSPA //'Filial'
			'Num. Cons.',;													// X3_TITENG //'Filial'
			'Num. Cons.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Num. Cons.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Num. Cons.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'If(Empty(M->B4B_NUCONS),.T.,PLSA090SOL())                                                                                       ',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'BTYPLS',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_UFCONS',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'UF Cons.',;		   											// X3_TITULO // //'Filial'
			'UF Cons.',;													// X3_TITSPA //'Filial'
			'UF Cons.',;													// X3_TITENG //'Filial'
			'UF Cons.',;												// X3_DESCRIC // //'Filial do Sistema'
			'UF Cons.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'UF Cons.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'If(Empty(M->B4B_UFCONS),.T.,SX5->(ExistCpo("SX5","12"+M->B4B_UFCONS,1)))                                                        ',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'GETMV("MV_PLSESPD")                                                                                  ',;		   												// X3_RELACAO
			'12',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_NOMPRF',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			50,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nome Prof.',;		   											// X3_TITULO // //'Filial'
			'Nome Prof.',;													// X3_TITSPA //'Filial'
			'Nome Prof.',;													// X3_TITENG //'Filial'
			'Nome Prof.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Nome Prof.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Nome Prof.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_CODESP',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			6,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'CBO',;		   											// X3_TITULO // //'Filial'
			'CBO',;													// X3_TITSPA //'Filial'
			'CBO',;													// X3_TITENG //'Filial'
			'CBO',;												// X3_DESCRIC // //'Filial do Sistema'
			'CBO',;		   										// X3_DESCSPA //'Filial do Sistema'
			'CBO',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'vazio() .or. ( pbVldCbo() )',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'BQ1PL1',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_CDPFPR',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			6,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cd.Prf.Sau',;		   											// X3_TITULO // //'Filial'
			'Cd.Prf.Sau',;													// X3_TITSPA //'Filial'
			'Cd.Prf.Sau',;													// X3_TITENG //'Filial'
			'Cd.Prf.Sau',;												// X3_DESCRIC // //'Filial do Sistema'
			'Cd.Prf.Sau',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Cd.Prf.Sau',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP
			
cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4B_CGC',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			18,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'CPF/CNPJ',;		   											// X3_TITULO // //'Filial'
			'CPF/CNPJ',;													// X3_TITSPA //'Filial'
			'CPF/CNPJ',;													// X3_TITENG //'Filial'
			'CPF/CNPJ',;												// X3_DESCRIC // //'Filial do Sistema'
			'CPF/CNPJ',;		   										// X3_DESCSPA //'Filial do Sistema'
			'CPF/CNPJ',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

//CORRIGINDO AS ORDENS DOS CAMPOS PARA FACILITAR VISUALMENTE O OPERADOR DO SISTEMA 
cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			"01",;														// X3_ORDEM
			'B0D_REGANS',;		   										// X3_CAMPO
			nil,;														// X3_TIPO
			nil,;															// X3_TAMANHO
			nil,;															// X3_DECIMAL
			nil,;		   											// X3_TITULO // //'Filial'
			nil,;													// X3_TITSPA //'Filial'
			nil,;													// X3_TITENG //'Filial'
			nil,;												// X3_DESCRIC // //'Filial do Sistema'
			nil,;		   										// X3_DESCSPA //'Filial do Sistema'
			nil,;		   										// X3_DESCENG //'Filial do Sistema'
			nil,;														// X3_PICTURE
			nil,;		// X3_VALID
			nil,;		  									// X3_USADO
			nil,;		   												// X3_RELACAO
			nil,;														// X3_F3
			nil,;		   													// X3_NIVEL
			nil,;		   												// X3_RESERV
			nil,;														// X3_CHECK
			nil,;		   												// X3_TRIGGER
			nil,;		   												// X3_PROPRI
			nil,;														// X3_BROWSE
			nil,;		   												// X3_VISUAL
			nil,;														// X3_CONTEXT
			nil,;														// X3_OBRIGAT
			nil,;		   												// X3_VLDUSER
			nil,;		   												// X3_CBOX
			nil,;		   												// X3_CBOXSPA
			nil,;														// X3_CBOXENG
			nil,;														// X3_PICTVAR
			nil,;														// X3_WHEN
			nil,;														// X3_INIBRW
			nil,;		   												// X3_GRPSXG
			nil,;		   												// X3_FOLDER
			nil,;		   												// X3_PYME
			{}})													// X3_HELP

AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			'03',;														// X3_ORDEM
			'B0D_NUMSOL',;		   										// X3_CAMPO
			nil,;														// X3_TIPO
			nil,;															// X3_TAMANHO
			nil,;															// X3_DECIMAL
			nil,;		   											// X3_TITULO // //'Filial'
			nil,;													// X3_TITSPA //'Filial'
			nil,;													// X3_TITENG //'Filial'
			nil,;												// X3_DESCRIC // //'Filial do Sistema'
			nil,;		   										// X3_DESCSPA //'Filial do Sistema'
			nil,;		   										// X3_DESCENG //'Filial do Sistema'
			nil,;														// X3_PICTURE
			nil,;		// X3_VALID
			nil,;		  									// X3_USADO
			nil,;		   												// X3_RELACAO
			nil,;														// X3_F3
			nil,;		   													// X3_NIVEL
			nil,;		   												// X3_RESERV
			nil,;														// X3_CHECK
			nil,;		   												// X3_TRIGGER
			nil,;		   												// X3_PROPRI
			nil,;														// X3_BROWSE
			nil,;		   												// X3_VISUAL
			nil,;														// X3_CONTEXT
			nil,;														// X3_OBRIGAT
			nil,;		   												// X3_VLDUSER
			nil,;		   												// X3_CBOX
			nil,;		   												// X3_CBOXSPA
			nil,;														// X3_CBOXENG
			nil,;														// X3_PICTVAR
			nil,;														// X3_WHEN
			nil,;														// X3_INIBRW
			nil,;		   												// X3_GRPSXG
			nil,;		   												// X3_FOLDER
			nil,;		   												// X3_PYME
			{}})													// X3_HELP

AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			"06",;														// X3_ORDEM
			'B0D_NUMCAR',;		   										// X3_CAMPO
			nil,;														// X3_TIPO
			nil,;															// X3_TAMANHO
			nil,;															// X3_DECIMAL
			nil,;		   											// X3_TITULO // //'Filial'
			nil,;													// X3_TITSPA //'Filial'
			nil,;													// X3_TITENG //'Filial'
			nil,;												// X3_DESCRIC // //'Filial do Sistema'
			nil,;		   										// X3_DESCSPA //'Filial do Sistema'
			nil,;		   										// X3_DESCENG //'Filial do Sistema'
			nil,;														// X3_PICTURE
			nil,;		// X3_VALID
			nil,;		  									// X3_USADO
			nil,;		   												// X3_RELACAO
			nil,;														// X3_F3
			nil,;		   													// X3_NIVEL
			nil,;		   												// X3_RESERV
			nil,;														// X3_CHECK
			nil,;		   												// X3_TRIGGER
			nil,;		   												// X3_PROPRI
			nil,;														// X3_BROWSE
			nil,;		   												// X3_VISUAL
			nil,;														// X3_CONTEXT
			nil,;														// X3_OBRIGAT
			nil,;		   												// X3_VLDUSER
			nil,;		   												// X3_CBOX
			nil,;		   												// X3_CBOXSPA
			nil,;														// X3_CBOXENG
			nil,;														// X3_PICTVAR
			nil,;														// X3_WHEN
			nil,;														// X3_INIBRW
			nil,;		   												// X3_GRPSXG
			nil,;		   												// X3_FOLDER
			nil,;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			'08',;														// X3_ORDEM
			'B0D_ATENRN',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Atend.RN',;		   											// X3_TITULO // //'Filial'
			'Atend.RN',;													// X3_TITSPA //'Filial'
			'Atend.RN',;													// X3_TITENG //'Filial'
			'Atend.RN',;												// X3_DESCRIC // //'Filial do Sistema'
			'Atend.RN',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Atend.RN',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'"0"',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1=Sim;2=Nao',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			"09",;														// X3_ORDEM
			'B0D_CODRDA',;		   										// X3_CAMPO
			nil,;														// X3_TIPO
			nil,;															// X3_TAMANHO
			nil,;															// X3_DECIMAL
			nil,;		   											// X3_TITULO // //'Filial'
			nil,;													// X3_TITSPA //'Filial'
			nil,;													// X3_TITENG //'Filial'
			nil,;												// X3_DESCRIC // //'Filial do Sistema'
			nil,;		   										// X3_DESCSPA //'Filial do Sistema'
			nil,;		   										// X3_DESCENG //'Filial do Sistema'
			nil,;														// X3_PICTURE
			nil,;		// X3_VALID
			nil,;		  									// X3_USADO
			nil,;		   												// X3_RELACAO
			nil,;														// X3_F3
			nil,;		   													// X3_NIVEL
			nil,;		   												// X3_RESERV
			nil,;														// X3_CHECK
			nil,;		   												// X3_TRIGGER
			nil,;		   												// X3_PROPRI
			nil,;														// X3_BROWSE
			nil,;		   												// X3_VISUAL
			nil,;														// X3_CONTEXT
			nil,;														// X3_OBRIGAT
			nil,;		   												// X3_VLDUSER
			nil,;		   												// X3_CBOX
			nil,;		   												// X3_CBOXSPA
			nil,;														// X3_CBOXENG
			nil,;														// X3_PICTVAR
			nil,;														// X3_WHEN
			nil,;														// X3_INIBRW
			nil,;		   												// X3_GRPSXG
			nil,;		   												// X3_FOLDER
			nil,;		   												// X3_PYME
			{}})													// X3_HELP

AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			"10",;														// X3_ORDEM
			'B0D_NOMCON',;		   										// X3_CAMPO
			nil,;														// X3_TIPO
			nil,;															// X3_TAMANHO
			nil,;															// X3_DECIMAL
			nil,;		   											// X3_TITULO // //'Filial'
			nil,;													// X3_TITSPA //'Filial'
			nil,;													// X3_TITENG //'Filial'
			nil,;												// X3_DESCRIC // //'Filial do Sistema'
			nil,;		   										// X3_DESCSPA //'Filial do Sistema'
			nil,;		   										// X3_DESCENG //'Filial do Sistema'
			nil,;														// X3_PICTURE
			nil,;		// X3_VALID
			nil,;		  									// X3_USADO
			nil,;		   												// X3_RELACAO
			nil,;														// X3_F3
			nil,;		   													// X3_NIVEL
			nil,;		   												// X3_RESERV
			nil,;														// X3_CHECK
			nil,;		   												// X3_TRIGGER
			nil,;		   												// X3_PROPRI
			nil,;														// X3_BROWSE
			nil,;		   												// X3_VISUAL
			nil,;														// X3_CONTEXT
			nil,;														// X3_OBRIGAT
			nil,;		   												// X3_VLDUSER
			nil,;		   												// X3_CBOX
			nil,;		   												// X3_CBOXSPA
			nil,;														// X3_CBOXENG
			nil,;														// X3_PICTVAR
			nil,;														// X3_WHEN
			nil,;														// X3_INIBRW
			nil,;		   												// X3_GRPSXG
			nil,;		   												// X3_FOLDER
			nil,;		   												// X3_PYME
			{}})													// X3_HELP

AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			"11",;														// X3_ORDEM
			'B0D_CNES',;		   										// X3_CAMPO
			nil,;														// X3_TIPO
			nil,;															// X3_TAMANHO
			nil,;															// X3_DECIMAL
			nil,;		   											// X3_TITULO // //'Filial'
			nil,;													// X3_TITSPA //'Filial'
			nil,;													// X3_TITENG //'Filial'
			nil,;												// X3_DESCRIC // //'Filial do Sistema'
			nil,;		   										// X3_DESCSPA //'Filial do Sistema'
			nil,;		   										// X3_DESCENG //'Filial do Sistema'
			nil,;														// X3_PICTURE
			nil,;		// X3_VALID
			nil,;		  									// X3_USADO
			nil,;		   												// X3_RELACAO
			nil,;														// X3_F3
			nil,;		   													// X3_NIVEL
			nil,;		   												// X3_RESERV
			nil,;														// X3_CHECK
			nil,;		   												// X3_TRIGGER
			nil,;		   												// X3_PROPRI
			nil,;														// X3_BROWSE
			nil,;		   												// X3_VISUAL
			nil,;														// X3_CONTEXT
			nil,;														// X3_OBRIGAT
			nil,;		   												// X3_VLDUSER
			nil,;		   												// X3_CBOX
			nil,;		   												// X3_CBOXSPA
			nil,;														// X3_CBOXENG
			nil,;														// X3_PICTVAR
			nil,;														// X3_WHEN
			nil,;														// X3_INIBRW
			nil,;		   												// X3_GRPSXG
			nil,;		   												// X3_FOLDER
			nil,;		   												// X3_PYME
			{}})													// X3_HELP

AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			"12",;														// X3_ORDEM
			'B0D_RDAEXE',;		   										// X3_CAMPO
			nil,;														// X3_TIPO
			nil,;															// X3_TAMANHO
			nil,;															// X3_DECIMAL
			nil,;		   											// X3_TITULO // //'Filial'
			nil,;													// X3_TITSPA //'Filial'
			nil,;													// X3_TITENG //'Filial'
			nil,;												// X3_DESCRIC // //'Filial do Sistema'
			nil,;		   										// X3_DESCSPA //'Filial do Sistema'
			nil,;		   										// X3_DESCENG //'Filial do Sistema'
			nil,;														// X3_PICTURE
			nil,;		// X3_VALID
			nil,;		  									// X3_USADO
			nil,;		   												// X3_RELACAO
			nil,;														// X3_F3
			nil,;		   													// X3_NIVEL
			nil,;		   												// X3_RESERV
			nil,;														// X3_CHECK
			nil,;		   												// X3_TRIGGER
			nil,;		   												// X3_PROPRI
			nil,;														// X3_BROWSE
			nil,;		   												// X3_VISUAL
			nil,;														// X3_CONTEXT
			nil,;														// X3_OBRIGAT
			nil,;		   												// X3_VLDUSER
			nil,;		   												// X3_CBOX
			nil,;		   												// X3_CBOXSPA
			nil,;														// X3_CBOXENG
			nil,;														// X3_PICTVAR
			nil,;														// X3_WHEN
			nil,;														// X3_INIBRW
			nil,;		   												// X3_GRPSXG
			nil,;		   												// X3_FOLDER
			nil,;		   												// X3_PYME
			{}})													// X3_HELP

AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			"13",;														// X3_ORDEM
			'B0D_NRDAEX',;		   										// X3_CAMPO
			nil,;														// X3_TIPO
			nil,;															// X3_TAMANHO
			nil,;															// X3_DECIMAL
			nil,;		   											// X3_TITULO // //'Filial'
			nil,;													// X3_TITSPA //'Filial'
			nil,;													// X3_TITENG //'Filial'
			nil,;												// X3_DESCRIC // //'Filial do Sistema'
			nil,;		   										// X3_DESCSPA //'Filial do Sistema'
			nil,;		   										// X3_DESCENG //'Filial do Sistema'
			nil,;														// X3_PICTURE
			nil,;		// X3_VALID
			nil,;		  									// X3_USADO
			nil,;		   												// X3_RELACAO
			nil,;														// X3_F3
			nil,;		   													// X3_NIVEL
			nil,;		   												// X3_RESERV
			nil,;														// X3_CHECK
			nil,;		   												// X3_TRIGGER
			nil,;		   												// X3_PROPRI
			nil,;														// X3_BROWSE
			nil,;		   												// X3_VISUAL
			nil,;														// X3_CONTEXT
			nil,;														// X3_OBRIGAT
			nil,;		   												// X3_VLDUSER
			nil,;		   												// X3_CBOX
			nil,;		   												// X3_CBOXSPA
			nil,;														// X3_CBOXENG
			nil,;														// X3_PICTVAR
			nil,;														// X3_WHEN
			nil,;														// X3_INIBRW
			nil,;		   												// X3_GRPSXG
			nil,;		   												// X3_FOLDER
			nil,;		   												// X3_PYME
			{}})													// X3_HELP

AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			"14",;														// X3_ORDEM
			'B0D_CNESEX',;		   										// X3_CAMPO
			nil,;														// X3_TIPO
			nil,;															// X3_TAMANHO
			nil,;															// X3_DECIMAL
			nil,;		   											// X3_TITULO // //'Filial'
			nil,;													// X3_TITSPA //'Filial'
			nil,;													// X3_TITENG //'Filial'
			nil,;												// X3_DESCRIC // //'Filial do Sistema'
			nil,;		   										// X3_DESCSPA //'Filial do Sistema'
			nil,;		   										// X3_DESCENG //'Filial do Sistema'
			nil,;														// X3_PICTURE
			nil,;		// X3_VALID
			nil,;		  									// X3_USADO
			nil,;		   												// X3_RELACAO
			nil,;														// X3_F3
			nil,;		   													// X3_NIVEL
			nil,;		   												// X3_RESERV
			nil,;														// X3_CHECK
			nil,;		   												// X3_TRIGGER
			nil,;		   												// X3_PROPRI
			nil,;														// X3_BROWSE
			nil,;		   												// X3_VISUAL
			nil,;														// X3_CONTEXT
			nil,;														// X3_OBRIGAT
			nil,;		   												// X3_VLDUSER
			nil,;		   												// X3_CBOX
			nil,;		   												// X3_CBOXSPA
			nil,;														// X3_CBOXENG
			nil,;														// X3_PICTVAR
			nil,;														// X3_WHEN
			nil,;														// X3_INIBRW
			nil,;		   												// X3_GRPSXG
			nil,;		   												// X3_FOLDER
			nil,;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			'15',;														// X3_ORDEM
			'B0D_DTFTIN',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ini. Fat',;		   											// X3_TITULO // //'Filial'
			'Ini. Fat',;													// X3_TITSPA //'Filial'
			'Ini. Fat',;													// X3_TITENG //'Filial'
			'Ini. Fat',;												// X3_DESCRIC // //'Filial do Sistema'
			'Ini. Fat',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Ini. Fat',;		   										// X3_DESCENG //'Filial do Sistema'
			'@D',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			'16',;														// X3_ORDEM
			'B0D_DTFTFN',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Final Fat',;		   											// X3_TITULO // //'Filial'
			'Final Fat',;													// X3_TITSPA //'Filial'
			'Final Fat',;													// X3_TITENG //'Filial'
			'Final Fat',;												// X3_DESCRIC // //'Filial do Sistema'
			'Final Fat',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Final Fat',;		   										// X3_DESCENG //'Filial do Sistema'
			'@D',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			"37",;														// X3_ORDEM
			'B0D_OBSERV',;		   										// X3_CAMPO
			nil,;														// X3_TIPO
			nil,;															// X3_TAMANHO
			nil,;															// X3_DECIMAL
			nil,;		   											// X3_TITULO // //'Filial'
			nil,;													// X3_TITSPA //'Filial'
			nil,;													// X3_TITENG //'Filial'
			nil,;												// X3_DESCRIC // //'Filial do Sistema'
			nil,;		   										// X3_DESCSPA //'Filial do Sistema'
			nil,;		   										// X3_DESCENG //'Filial do Sistema'
			nil,;														// X3_PICTURE
			nil,;		// X3_VALID
			nil,;		  									// X3_USADO
			nil,;		   												// X3_RELACAO
			nil,;														// X3_F3
			nil,;		   													// X3_NIVEL
			nil,;		   												// X3_RESERV
			nil,;														// X3_CHECK
			nil,;		   												// X3_TRIGGER
			nil,;		   												// X3_PROPRI
			nil,;														// X3_BROWSE
			nil,;		   												// X3_VISUAL
			nil,;														// X3_CONTEXT
			nil,;														// X3_OBRIGAT
			nil,;		   												// X3_VLDUSER
			nil,;		   												// X3_CBOX
			nil,;		   												// X3_CBOXSPA
			nil,;														// X3_CBOXENG
			nil,;														// X3_PICTVAR
			nil,;														// X3_WHEN
			nil,;														// X3_INIBRW
			nil,;		   												// X3_GRPSXG
			nil,;		   												// X3_FOLDER
			nil,;		   												// X3_PYME
			{}})													// X3_HELP

AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			"38",;														// X3_ORDEM
			'B0D_VALTOT',;		   										// X3_CAMPO
			nil,;														// X3_TIPO
			nil,;															// X3_TAMANHO
			nil,;															// X3_DECIMAL
			nil,;		   											// X3_TITULO // //'Filial'
			nil,;													// X3_TITSPA //'Filial'
			nil,;													// X3_TITENG //'Filial'
			nil,;												// X3_DESCRIC // //'Filial do Sistema'
			nil,;		   										// X3_DESCSPA //'Filial do Sistema'
			nil,;		   										// X3_DESCENG //'Filial do Sistema'
			nil,;														// X3_PICTURE
			nil,;		// X3_VALID
			nil,;		  									// X3_USADO
			nil,;		   												// X3_RELACAO
			nil,;														// X3_F3
			nil,;		   													// X3_NIVEL
			nil,;		   												// X3_RESERV
			nil,;														// X3_CHECK
			nil,;		   												// X3_TRIGGER
			nil,;		   												// X3_PROPRI
			nil,;														// X3_BROWSE
			nil,;		   												// X3_VISUAL
			nil,;														// X3_CONTEXT
			nil,;														// X3_OBRIGAT
			nil,;		   												// X3_VLDUSER
			nil,;		   												// X3_CBOX
			nil,;		   												// X3_CBOXSPA
			nil,;														// X3_CBOXENG
			nil,;														// X3_PICTVAR
			nil,;														// X3_WHEN
			nil,;														// X3_INIBRW
			nil,;		   												// X3_GRPSXG
			nil,;		   												// X3_FOLDER
			nil,;		   												// X3_PYME
			{}})													// X3_HELP

AADD(aSX3,{	'B0D',; 	   												//X3_ARQUIVO 
			"39",;														// X3_ORDEM
			'B0D_DATGUI',;		   										// X3_CAMPO
			nil,;														// X3_TIPO
			nil,;															// X3_TAMANHO
			nil,;															// X3_DECIMAL
			nil,;		   											// X3_TITULO // //'Filial'
			nil,;													// X3_TITSPA //'Filial'
			nil,;													// X3_TITENG //'Filial'
			nil,;												// X3_DESCRIC // //'Filial do Sistema'
			nil,;		   										// X3_DESCSPA //'Filial do Sistema'
			nil,;		   										// X3_DESCENG //'Filial do Sistema'
			nil,;														// X3_PICTURE
			nil,;		// X3_VALID
			nil,;		  									// X3_USADO
			nil,;		   												// X3_RELACAO
			nil,;														// X3_F3
			nil,;		   													// X3_NIVEL
			nil,;		   												// X3_RESERV
			nil,;														// X3_CHECK
			nil,;		   												// X3_TRIGGER
			nil,;		   												// X3_PROPRI
			nil,;														// X3_BROWSE
			nil,;		   												// X3_VISUAL
			nil,;														// X3_CONTEXT
			nil,;														// X3_OBRIGAT
			nil,;		   												// X3_VLDUSER
			nil,;		   												// X3_CBOX
			nil,;		   												// X3_CBOXSPA
			nil,;														// X3_CBOXENG
			nil,;														// X3_PICTVAR
			nil,;														// X3_WHEN
			nil,;														// X3_INIBRW
			nil,;		   												// X3_GRPSXG
			nil,;		   												// X3_FOLDER
			nil,;		   												// X3_PYME
			{}})													// X3_HELP

//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } )

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

//oProcess:SetRegua2( Len( aSX3 ) )

ProcRegua(Len(aSX3))
SX3->(dbGoTop()) // X3_CAMPO
SX3->(dbSetOrder(2)) // X3_CAMPO	
dbSelectArea("SX3")	
cCampos := ''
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
			AADD(aArqUpd,aSX3[nI,1])
		EndIf
		
		cCampos += aSX3[nI,3]+CHR(13)+CHR(10)
		
		For nJ:=1 To Len(aSX3[nI])
		    If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
				     If Len(aSX3[nI]) == nJ .And. aSX3[nI,nJ] != Nil .And. aSX3[nI,nJ] == .T.
				          dbDelete()
				     EndIf
				EndIf
			Else
			 PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)
			EndIf	
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
Next nI

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)   
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) 
EndIf
 
cTexto += 'Final da Atualizacao dos Dicionários de Campos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return (cTexto)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSIX º Autor ³ TOTVS Protheus     º Data ³  04/06/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSIX(  )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0
Local cTexto  := STR0028 + " SIX" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }


//
aAdd( aSIX, { ;
	'B4B'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B4B_FILIAL+B4B_OPEMOV+B4B_ANOAUT+B4B_MESAUT+B4B_NUMAUT+B4B_SEQUEN'			, ; //CHAVE
	'Operadora + Ano + Mes + Numero + Sequencial'			, ; //DESCRICAO
	'Operadora + Ano + Mes + Numero + Sequencial'			, ; //DESCSPA
	'Operadora + Ano + Mes + Numero + Sequencial'			, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Atualizando dicionário
//
//oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += STR0037 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Indice criado "
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += STR0038 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Chave do índice alterado "
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
		Else
			cTexto += STR0039 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Indice alterado " 
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()

	dbCommit()

	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
	EndIf

	//oProcess:IncRegua2( STR0040 ) //"Atualizando índices..."

Next nI

cTexto += CRLF + STR0036 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return (cTexto)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX7 º Autor ³ TOTVS Protheus     º Data ³  04/06/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX7( )
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )
Local cTexto  := STR0028 + " SX7" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }


//
// Atualizando dicionário
//
//oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0041 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF //"Foi incluído o gatilho "
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0042 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF //"Foi alterado o gatilho "
		EndIf

		RecLock( "SX7", .F. )
	EndIf

	For nJ := 1 To Len( aSX7[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()

	//oProcess:IncRegua2( STR0043 )

Next nI

cTexto += CRLF + STR0036 + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return (cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSXB º Autor ³ TOTVS Protheus     º Data ³  04/06/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Consultas Pad ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSXB   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSXB( )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local nI        := 0
Local nJ        := 0
Local cTexto  	:= STR0028 + " SXB" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

                    
AADD(aSXB,{'B4BPLA',;
			'1',;
			'01',;
			'RE',;
			'Profissionais',;
			'',;
			'',;
			'BB0'}) 
//        
// Atualizando dicionário
//
//oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				cTexto += STR0044 + aSXB[nI][1] + CRLF //"Foi incluída a consulta padrão "
			EndIf

			RecLock( "SXB", .T. )

			For nJ := 1 To Len( aSXB[nI] )
				If !Empty( FieldName( FieldPos( aEstrut[nJ] ) ) )
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				EndIf
			Next nJ

			dbCommit()
			MsUnLock()

		Else

			//
			// Verifica todos os campos
			//
			For nJ := 1 To Len( aSXB[nI] )

				RecLock( "SXB", .F. )
				FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				dbCommit()
				MsUnLock()

				If !( aSXB[nI][1] $ cAlias )
					cAlias += aSXB[nI][1] + "/"
					cTexto += STR0045 + aSXB[nI][1] + CRLF //"Foi Alterada a consulta padrao "
				EndIf

			Next

		EndIf

	EndIf

	//oProcess:IncRegua2( STR0046 ) //"Atualizando Consultas Padroes (SXB)..."

Next nI

cTexto += CRLF + STR0036 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return (cTexto)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuHlp º Autor ³ TOTVS Protheus     º Data ³  04/06/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

DEFAULT cTexto  := STR0028 + " " + "Helps de Campos" + CRLF + CRLF //"Inicio da Atualizacao"

//oProcess:IncRegua2( STR0047 ) //"Atualizando Helps de Campos ..."

//
// Helps Tabela B7B
//
aHlpPor := {}
aAdd( aHlpPor, 'Informa a classe CSS do campo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_CSS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_CSS" + CRLF


//
// Helps Tabela B4B
//

/*
-B4B_OPEMOV
-B4B_GRAUPA
-B4B_SICONS
-B4B_NUCONS
-B4B_UFCONS
-B4B_CODESP
*/
aHlpPor := {}
aAdd( aHlpPor, 'Informe a Operadora' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB4B_OPEMOV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B4B_OPEMOV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o grau de participação ' )
aAdd( aHlpPor, 'do profissional executante. ' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB4B_GRAUPA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B4B_GRAUPA" + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o conselho ' )
aAdd( aHlpPor, 'do profissional executante. ' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB4B_SICONS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B4B_SICONS" + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o numero no conselho ' )
aAdd( aHlpPor, 'profissional do executante. ' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB4B_NUCONS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B4B_NUCONS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a UF do conselho ' )
aAdd( aHlpPor, 'profissional do executante. ' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB4B_UFCONS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B4B_UFCONS" + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a especialidade ou o CBO do ' )
aAdd( aHlpPor, 'profissional do executante. ' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB4B_CODESP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B4B_CODESP" + CRLF



cTexto += CRLF + "Final da Atualizacao" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ LoadGTISSº Autor ³Everton M. Fernandesº Data ³  13/02/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Carrega a configuração das guias do Portal                 ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LoadGTISS()
LOCAL nI		:= {}

LOCAL aB7B		:= {}
LOCAL aB7C		:= {}
LOCAL aBCL		:= {}
LOCAL aBTP		:= {}

Local aTabelas :={aB7B,aB7C,aBCL,aBTP}

Aadd(aBCL,{{"BCL_FILIAL","  "},{"BCL_CODOPE","0001"},{"BCL_TIPGUI","06"},{"BCL_DESCRI","GUIA DE HONORARIOS            "},{"BCL_TISVER","3.01.00"},{"BCL_PORGRV","fProcFormHon(FrmGuia); return false;                                  "},{"BCL_PORIMP","fImpGuia()                                                            "},{"BCL_PORLOA","HOINLoad()                                                            "},{"BCL_PORVOL","window.location='W_PPLCHAHOIN.APW'                                    "},{"BCL_PORTIT","Guia de Honorarios                                                                                  "},{"BCL_PORIMG","                    "}})

Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         5},{"B7B_DESCRI","NUM GUIA OPERADORA  "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cGuiaOpe            "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        20},{"B7B_TIPO","T"},{"B7B_GRUPO","001"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        40},{"B7B_DESCRI","ASS EXECUTANTE      "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cAssExe             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         0},{"B7B_TIPO","T"},{"B7B_GRUPO","010"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         1},{"B7B_DESCRI","REGISTRO ANS        "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_REGANS                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cRegAns             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.T.},{"B7B_TAMANH",         6},{"B7B_TIPO","T"},{"B7B_GRUPO","001"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         2},{"B7B_DESCRI","NUMERO GUIA PRESTADO"},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->(B0D_CODOPE+'.'+B0D_ANOAUT+'.'+B0D_MESAUT+'.'+B0D_NUMAUT)                                                                                                                                          "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumeHoId           "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        21},{"B7B_TIPO","T"},{"B7B_GRUPO","001"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'9999.9999.99-99999999')                                            "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","fChamHoID(cNumeHoId.value,'5','');                                                                                                                    "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","TextoInputOB                                      "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         6},{"B7B_DESCRI","NUMERO CARTEIRINHA  "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_NUMCAR                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumeCart           "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.T.},{"B7B_TAMANH",        20},{"B7B_TIPO","T"},{"B7B_GRUPO","002"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         7},{"B7B_DESCRI","NOME                "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_NOME                                                                                                                                                                                           "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomeUsu            "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.T.},{"B7B_TAMANH",        70},{"B7B_TIPO","T"},{"B7B_GRUPO","002"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        11},{"B7B_DESCRI","CODIGO CNES         "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","TRANSFORM(B0D->B0D_CNES, PESQPICT('BB8','BB8_CNES'))                                                                                                                                                    "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCnesAut            "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        16},{"B7B_TIPO","T"},{"B7B_GRUPO","003"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        13},{"B7B_DESCRI","NOME CONTRATADO     "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_NRDAEX                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomeRdaExe         "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.T.},{"B7B_TAMANH",         1},{"B7B_TIPO","C"},{"B7B_GRUPO","004"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","HttpSession->RDAVIEW                                                                                "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","manutString(event); vwaitAjaxHon(event,'S'); return false;                                          "},{"B7B_CHANGE","fExecut(this.value);                                                                                                                                  "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        14},{"B7B_DESCRI","CNES PRESTADOR      "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","TRANSFORM(B0D->B0D_CNESEX, PESQPICT('BB8','BB8_CNES'))                                                                                                                                                  "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCnesExe            "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        16},{"B7B_TIPO","T"},{"B7B_GRUPO","004"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        32},{"B7B_DESCRI","NOME EXECUTANTE     "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_NOMEXE                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomExe             "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        30},{"B7B_TIPO","C"},{"B7B_GRUPO","009"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","HttpSession->PROSAUD                                                                                "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","manutString(event); vwaitAjaxHon(event,'S'); return false;                                          "},{"B7B_CHANGE","fProfSauHon(this.value,'S');                                                                                                                          "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","TextoInputOB                                      "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        33},{"B7B_DESCRI","CON REGIONAL        "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_SICONS                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodSigExe          "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         7},{"B7B_TIPO","T"},{"B7B_GRUPO","009"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        34},{"B7B_DESCRI","NUMERO CR           "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_NUCONS                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumCrExe           "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        15},{"B7B_TIPO","T"},{"B7B_GRUPO","009"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        35},{"B7B_DESCRI","UF                  "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_UFCONS                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cEstSigExe          "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         6},{"B7B_TIPO","T"},{"B7B_GRUPO","009"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        39},{"B7B_DESCRI","DATA EMISSAO        "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_DATGUI                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDtEmissao          "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         0},{"B7B_TIPO","T"},{"B7B_GRUPO","010"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","<%=Date()%>                                                                                                                                                                                             "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        17},{"B7B_DESCRI","DATA PROCEDIMENTO   "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_DATPRO                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDtExe              "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","<%=date()%>                                                                                                                                                                                             "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'99/99/9999');                                                      "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","TextoInputOB                                      "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        18},{"B7B_DESCRI","HORA INICIAL        "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_HORINI                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cHorIniSExe         "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         5},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","validaCmp(this, 'hora','Horario invalido');                                                                                                           "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'99:99');                                                           "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        19},{"B7B_DESCRI","HORA FINAL          "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_HORFIM                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cHorFimSExe         "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         5},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","validaCmp(this, 'hora','Horario invalido');                                                                                                           "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'99:99');                                                           "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        23},{"B7B_DESCRI","QTDE                "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_QTDPRO                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cQtdSExe            "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         3},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","1                                                                                                                                                                                                       "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'999');                                                             "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","TextoInputOB                                      "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        24},{"B7B_DESCRI","VIA DE ACESSO       "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_VIACES                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cViaSExe            "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cViaSExe&cVldGen=61&F3CmpDes=cViaSExe&Busca=61','jF3','yes')                                                                                     "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'999');                                                             "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        25},{"B7B_DESCRI","TECNICA UTILIZADA   "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_TECUTI                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cTecSExe            "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cTecSExe&cVldGen=48&F3CmpDes=cTecSExe&Busca=48','jF3','yes')                                                                                     "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'999');                                                             "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        26},{"B7B_DESCRI","FATOR RED/ACRESC    "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_REDACR                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nRedAcreSExe        "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         6},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return FormatMoeda(this, event, '.', ',');                                                          "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        30},{"B7B_DESCRI","GRAU PART           "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","BWT->BWT_CODEDI                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cGrPar              "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_GRUPO","009"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cGrPar&cVldGen=35&F3CmpDes=cGrPar&Busca=35','jF3','yes')                                                                                         "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'999');                                                             "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","TextoInputOB                                      "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        27},{"B7B_DESCRI","VALOR UNITARIO      "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","ROUND(B0E->B0E_VALOR, 2)                                                                                                                                                                                "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nVlrUniSExe         "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         9},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","fCalcVal(this.value,cQtdSExe.value,nVlrTotSExe)                                                                                                       "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return FormatMoeda(this, event, '.', ',');                                                          "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        28},{"B7B_DESCRI","VALOR TOTAL         "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","ROUND(B0E->B0E_VALTOT, 2)                                                                                                                                                                               "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nVlrTotSExe         "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         9},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        38},{"B7B_DESCRI","VALOR TOTAL HONORARI"},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","ROUND(B0E->B0E_VALTOT, 2)                                                                                                                                                                               "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nVlrTotHor          "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        29},{"B7B_TIPO","T"},{"B7B_GRUPO","010"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","0,00                                                                                                                                                                                                    "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        12},{"B7B_DESCRI","CODIGO CONTRATADO   "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BAU"},{"B7B_CAMPO","PSCGCRDA()                                                                                                                                                                                              "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCnpjCpfExe         "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        42},{"B7B_TIPO","T"},{"B7B_GRUPO","004"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         9},{"B7B_DESCRI","CODIGO NA OPERADORA "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB8"},{"B7B_CAMPO","BB8->BB8_CODLOC                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCnpjCpfAut         "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.T.},{"B7B_TAMANH",        40},{"B7B_TIPO","T"},{"B7B_GRUPO","003"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        10},{"B7B_DESCRI","NOME LOCAL ATEND    "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB8"},{"B7B_CAMPO","BB8->BB8_DESLOC                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomeRdaAut         "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        40},{"B7B_TIPO","T"},{"B7B_GRUPO","003"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         3},{"B7B_DESCRI","NUMERO GUIA INTERNAC"},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->(BE4_CODOPE+'.'+BE4_ANOINT+'.'+BE4_MESINT+'.'+BE4_NUMINT)                                                                                                                                          "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cGuiaInter          "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.T.},{"B7B_TAMANH",        35},{"B7B_TIPO","T"},{"B7B_GRUPO","001"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'9999.9999.99-99999999')                                            "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","fChamHoID(cGuiaInter.value,'3','L');                                                                                                                  "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         4},{"B7B_DESCRI","SENHA               "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_SENHA                                                                                                                                                                                          "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cSenha              "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        20},{"B7B_TIPO","T"},{"B7B_GRUPO","001"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         8},{"B7B_DESCRI","ATENDIMENTO RN      "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","IIF(BE4->BE4_ATERNA=='1','S','N')                                                                                                                                                                       "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cAtendRN            "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         1},{"B7B_TIPO","C"},{"B7B_GRUPO","002"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","1=Sim;2=Nao                                                                                         "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        36},{"B7B_DESCRI","CODIGO CBO          "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","POSICIONE('BAQ',1,XFILIAL('BAQ')+BE4->(BE4_OPEMOV+BE4_CODESP),'BAQ_CBOS')                                                                                                                               "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCbosExe            "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         8},{"B7B_TIPO","T"},{"B7B_GRUPO","009"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cCbosExe&cVldGen=24&F3CmpDes=cCbosExe&Busca=24','jF3','yes')                                                                                     "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'999999');                                                          "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","TextoInputOB                                      "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        15},{"B7B_DESCRI","DATA INICIO FATURAME"},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_DTINIF                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDataIniFat         "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_GRUPO","005"},{"B7B_VALID","validaCmp(this, 'data','Data invalido')                                                                                                               "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'99/99/9999');                                                      "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        16},{"B7B_DESCRI","DATA FIM FATURAMENTO"},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_DTFIMF                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDadaFimFat         "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_GRUPO","005"},{"B7B_VALID","validaCmp(this, 'data','Data invalido')                                                                                                               "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'99/99/9999');                                                      "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        20},{"B7B_DESCRI","TABELA              "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR4"},{"B7B_CAMPO","BR4->BR4_CODPAD                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodPadSExe         "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","<%=HttpSession->cCodPad%>                                                                                                                                                                               "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'999');                                                             "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","TextoInputOB                                      "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        21},{"B7B_DESCRI","COD PROCEDIMENTO    "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->BR8_CODPSA                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodProSExe         "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","fChkCodProHon('cCodPadSExe','cCodProSExe','cDesProSExe','0,1,2,3,4,6,7,8')                                                                            "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BR8P&F3Nome=cCodProSExe&F3CmpDes=cCodProSExe,cDesProSExe&cVldGen='+cCodPadSExe.value,'jF3','yes');                                                          "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'9999999999');                                                      "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","TextoInputOB                                      "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        22},{"B7B_DESCRI","DESC PROCEDIMENTO   "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->BR8_DESCRI                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cDesProSExe         "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        60},{"B7B_TIPO","T"},{"B7B_GRUPO","007"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        29},{"B7B_DESCRI","SEQ. REF            "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nSeqRef             "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",         3},{"B7B_TIPO","T"},{"B7B_GRUPO","009"},{"B7B_VALID","this.value = strZero(this, event,3);                                                                                                                  "},{"B7B_INIPAD","001                                                                                                                                                                                                     "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'999');                                                             "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","TextoInputOB                                      "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        31},{"B7B_DESCRI","COD. OPERAD./CPF    "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","                                                                                                                                                                                                        "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCpfExe             "},{"B7B_EDITAR",.F.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",        20},{"B7B_TIPO","T"},{"B7B_GRUPO","009"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        37},{"B7B_DESCRI","OBS/JUSTIFICATIVA   "},{"B7B_IMPRIM","S"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_OBSERV                                                                                                                                                                                         "},{"B7B_CONDIC","                                                                                                                                                                                                        "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cObs                "},{"B7B_EDITAR",.T.},{"B7B_OBRIGA",.F.},{"B7B_TAMANH",       200},{"B7B_TIPO","M"},{"B7B_GRUPO","010"},{"B7B_VALID","                                                                                                                                                      "},{"B7B_INIPAD","                                                                                                                                                                                                        "},{"B7B_F3","                                                                                                                                                                                                        "},{"B7B_CBOX","                                                                                                    "},{"B7B_KEYPRE","                                                                                                    "},{"B7B_KEYDOW","                                                                                                    "},{"B7B_CHANGE","                                                                                                                                                      "},{"B7B_ACTION","                                                                                                                                                      "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","                                                                                                                                                                                                        "},{"B7B_CSS","                                                  "},{"B7B_MAXLEN",         0}})

Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","06"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","001"},{"B7C_DESCRI","Dados da Guia                                                                                       "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadGui      "},{"B7C_FUNSAV","                                                                           "},{"B7C_TISVER","3.01.00"}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","06"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","002"},{"B7C_DESCRI","Dados do Beneficiario                                                                               "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadBen      "},{"B7C_FUNSAV","                                                                           "},{"B7C_TISVER","3.01.00"}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","06"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","003"},{"B7C_DESCRI","Dados do Contratado (Onde foi executado)                                                            "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadExe      "},{"B7C_FUNSAV","                                                                           "},{"B7C_TISVER","3.01.00"}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","06"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","004"},{"B7C_DESCRI","Dados do Contratado Executante                                                                      "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadConExe   "},{"B7C_FUNSAV","                                                                           "},{"B7C_TISVER","3.01.00"}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","06"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","005"},{"B7C_DESCRI","Dados da Internacao                                                                                 "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadInt      "},{"B7C_FUNSAV","                                                                           "},{"B7C_TISVER","3.01.00"}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","06"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","006"},{"B7C_DESCRI","Procedimentos Realizados                                                                            "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadExeSer   "},{"B7C_FUNSAV","                                                                           "},{"B7C_TISVER","3.01.00"}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","06"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","008"},{"B7C_DESCRI","Identificacao do(s) Profissional(is) Executante(s)                                                  "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadIndExe   "},{"B7C_FUNSAV","                                                                           "},{"B7C_TISVER","3.01.00"}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","06"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","010"},{"B7C_DESCRI","Assinaturas e Observacoes                                                                           "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpObsAss      "},{"B7C_FUNSAV","                                                                           "},{"B7C_TISVER","3.01.00"}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","06"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","007"},{"B7C_DESCRI","Procedimentos Realizados                                                                            "},{"B7C_TIPO","G"},{"B7C_GRUPAI","006"},{"B7C_LINOK","fMontItensHon('I','TabExeSer')                                             "},{"B7C_NOMGRI","TabExeSer           "},{"B7C_VARGRU","GrpExeSer      "},{"B7C_FUNSAV","fMontItensHon('A','TabExeSer')                                             "},{"B7C_TISVER","3.01.00"}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","06"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","009"},{"B7C_DESCRI","Identificacao do(s) Profissional(is) Executante(s)                                                  "},{"B7C_TIPO","G"},{"B7C_GRUPAI","008"},{"B7C_LINOK","fVldExecHon(0,'TabExe',3)                                                  "},{"B7C_NOMGRI","TabExe              "},{"B7C_VARGRU","GrpIndExe      "},{"B7C_FUNSAV","fVldExecHon(TabExe_RECNO.value,'TabExe',4)                                 "},{"B7C_TISVER","3.01.00"}})

Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","00"},{"BTP_TAMCOD",         5},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","01"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","02"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","03"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","04"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","05"},{"BTP_TAMCOD",        10},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","06"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","07"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","08"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","09"},{"BTP_TAMCOD",        16},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BRW"},{"BTP_CHVTAB","BRW_CODROL                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","10"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","11"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","12"},{"BTP_TAMCOD",        10},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","13"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","14"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","15"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","16"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","17"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","18"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","19"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","20"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","21"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","22"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","23"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BDR"},{"BTP_CHVTAB","BDR_CODTAD                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","24"},{"BTP_TAMCOD",         6},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BAQ"},{"BTP_CHVTAB","BAQ_CBOS                                                    "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","25"},{"BTP_TAMCOD",         2},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR4"},{"BTP_CHVTAB","BR4_CODPAD                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","26"},{"BTP_TAMCOD",         7},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BAH"},{"BTP_CHVTAB","BAH_CODIGO                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","27"},{"BTP_TAMCOD",         2},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BLR"},{"BTP_CHVTAB","BLR_CODLAN                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","28"},{"BTP_TAMCOD",         4},{"BTP_TIPVIN","0"},{"BTP_ALIAS","B04"},{"BTP_CHVTAB","B04_CODIGO                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","29"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","30"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","31"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","32"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","B09"},{"BTP_CHVTAB","B09_FADENT                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","33"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","34"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","35"},{"BTP_TAMCOD",         2},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BWT"},{"BTP_CHVTAB","BWT_CODPAR                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","36"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BEA"},{"BTP_CHVTAB","BEA_INDACI                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","37"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BLR"},{"BTP_CHVTAB","BLR_CODLAN                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","38"},{"BTP_TAMCOD",         4},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BCT"},{"BTP_CHVTAB","BCT_CODGLO                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","39"},{"BTP_TAMCOD",         2},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BIY"},{"BTP_CHVTAB","BIY_CODSAI                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","40"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","41"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BQR"},{"BTP_CHVTAB","BQR_TIPINT                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","42"},{"BTP_TAMCOD",         4},{"BTP_TIPVIN","0"},{"BTP_ALIAS","B04"},{"BTP_CHVTAB","B04_CODIGO                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","43"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","44"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","45"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","46"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","47"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","48"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","B0E"},{"BTP_CHVTAB","B0E_TECUTI                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","49"},{"BTP_TAMCOD",         2},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BI4"},{"BTP_CHVTAB","BI4_CODACO                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","50"},{"BTP_TAMCOD",         2},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","51"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","52"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","53"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","54"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","55"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","56"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","57"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BQR"},{"BTP_CHVTAB","BQR_TIPINT                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","58"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","59"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","60"},{"BTP_TAMCOD",         3},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BD3"},{"BTP_CHVTAB","BD3_CODIGO                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","61"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BGR"},{"BTP_CHVTAB","BGR_VIATIS                                                  "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","62"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","63"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","64"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","87"},{"BTP_TAMCOD",         1},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","88"},{"BTP_TAMCOD",       nil},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","89"},{"BTP_TAMCOD",       nil},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","90"},{"BTP_TAMCOD",       nil},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","91"},{"BTP_TAMCOD",       nil},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","92"},{"BTP_TAMCOD",       nil},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","93"},{"BTP_TAMCOD",       nil},{"BTP_TIPVIN","0"},{"BTP_ALIAS","   "},{"BTP_CHVTAB","                                                            "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","94"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","95"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","96"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","97"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","98"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})
Aadd(aBTP,{{"BTP_FILIAL","  "},{"BTP_CODTAB","99"},{"BTP_TAMCOD",         8},{"BTP_TIPVIN","0"},{"BTP_ALIAS","BR8"},{"BTP_CHVTAB","BR8_CODPAD+BR8_CODPSA                                       "}})





	For nI:=1 to Len(aTabelas) 
		If Len(aTabelas[nI]) > 0
		    cAlias := substr(aTabelas[nI][1][1][1],1,3)  
		    SX2->(DbSetOrder(1))
		    If SX2->(MsSeek(cAlias))
			    DbSelectArea(cAlias)
			    DbSetOrder(1)
			    //If  !MsSeek(xFilial(cAlias))        
					PlsLoadAlias(cAlias,aTabelas[nI])
				//Endif
			Endif
		Endif
	Next nI

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³PlsLoadAliasº Autor ³Everton M. Fernandesº Data ³13/02/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Carrega os dados de forma genérica                         ³±±
±±º          ³ Copiado do PLSLOAD                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsLoadAlias(cAlias,aTrab)

LOCAL nY		:= 0
LOCAL nX		:= 0
LOCAL cFil		:= xFilial(cAlias)//PLSRETDAD( aTrab[1],cAlias+"_FILIAL","" )
LOCAL cTipGui	:= PLSRETDAD( aTrab[1],cAlias+"_TIPGUI","" )
LOCAL cVerTis	:= PLSRETDAD( aTrab[1],cAlias+"_TISVER","" )
LOCAL cCodOpe	:= ""
LOCAL cChave	:= ""
LOCAL cCampo	:= ""
LOCAL cCodTab	:= ""
LOCAL cGrupai	:= ""
LOCAL cB7AAlias := ""
LOCAL cAliPai	:= ""

LOCAL lInclui	:= .T.

If !Empty(AllTrim(cFil+cTipGui)) .OR. cAlias =='BTP'
	
	DbSelectArea(cAlias)    

	ProcRegua(Len(aTrab))
		
	For nX := 1 to Len(aTrab)
		
		cFil	:= xFilial(cAlias)//PLSRETDAD( aTrab[nX],cAlias+"_FILIAL","" )
		cTipGui	:= PLSRETDAD( aTrab[nX],cAlias+"_TIPGUI","" )
		cVerTis	:= PLSRETDAD( aTrab[nX],cAlias+"_TISVER","" )
		
		Do Case
			Case cAlias == "BCL"
				cFil := _Filial
				cCodOpe := PlsIntPad()
				cChave := cFil+cCodOpe+cTipGui
			Case cAlias == "B7A"
				cB7AAlias		:= PadR( PLSRETDAD( aTrab[nX],"B7A_ALIAS" ,"" ),posicione("SX3",2,"B7A_ALIAS ","X3_TAMANHO") )
				cAliPai		:= PadR( PLSRETDAD( aTrab[nX],"B7A_ALIPAI","" ),posicione("SX3",2,"B7A_ALIPAI","X3_TAMANHO") )
				//
				cChave := cFil+cTipGui+cVerTis+cB7AAlias+cAliPai
				B7A->( DbSetOrder(2) )
			Case cAlias == "B7B"
				cOrdem		:= PLSRETDAD( aTrab[nX],cAlias+"_ORDEM","" )
				cChave := cFil+cTipGui+cVerTis+alltrim(str(cOrdem))
				B7B->( DbSetOrder(2) )
			Case cAlias == "B7C"
				cGrupai	:= PadR(PLSRETDAD( aTrab[nX],"B7C_GRUPAI","" ),posicione("SX3",2,"B7C_GRUPAI","X3_TAMANHO") )
				cOrdem		:= PLSRETDAD( aTrab[nX],"B7C_ORDEM","" )
				cChave := cFil+cTipGui+cVerTis+cGrupai+cOrdem
				B7C->( DbSetOrder(1) )
			Case cAlias == "BTP"
				cCodTab	:= PLSRETDAD( aTrab[nX],"BTP_CODTAB","" )
				cChave 	:= cFil+cCodTab
				BTP->( DbSetOrder(1) )
		EndCase
		
		lInclui := !&(cAlias)->(DbSeek(cChave))
		
		RecLock(cAlias,lInclui)
		
		IncProc(Alltrim(X2Nome(cAlias))+"...")
		
		If cAlias == "BCL"
				cCampo := PLSRETDAD( aTrab[nX],"BCL_PORGRV","" )
				FieldPut(FieldPos("BCL_PORGRV"),cCampo)

				cCampo := PLSRETDAD( aTrab[nX],"BCL_PORIMP","" )
				FieldPut(FieldPos("BCL_PORIMP"),cCampo)
				
				cCampo := PLSRETDAD( aTrab[nX],"BCL_PORLOA","" )
				FieldPut(FieldPos("BCL_PORLOA"),cCampo)
				
				cCampo := PLSRETDAD( aTrab[nX],"BCL_PORVOL","" )
				FieldPut(FieldPos("BCL_PORVOL"),cCampo)
				
				cCampo := PLSRETDAD( aTrab[nX],"BCL_PORTIT","" )
				FieldPut(FieldPos("BCL_PORTIT"),cCampo)
				
				cCampo := PLSRETDAD( aTrab[nX],"BCL_PORIMG","" )
				FieldPut(FieldPos("BCL_PORIMG"),cCampo)
				
				cCampo := PLSRETDAD( aTrab[nX],"BCL_TISVER","" )
				FieldPut(FieldPos("BCL_TISVER"),cCampo)

				cCampo := PLSRETDAD( aTrab[nX],"BCL_DESCRI","" )
				FieldPut(FieldPos("BCL_DESCRI"),cCampo)
		
		Else
			
			For nY := 1 to Len(aTrab[nX])
		
				If !("_FILIAL" $ aTrab[nX][nY][1])
					If ValType(aTrab[nX][nY][2])<>"U"
						FieldPut(FieldPos(aTrab[nX][nY][1]),aTrab[nX][nY][2])
					EndIf
			   	Else
					FieldPut(FieldPos(aTrab[nX][nY][1]),xFilial(cAlias))
				Endif

			Next nY
			
		EndIf
	
		MsUnlock()
	
	Next nX
EndIf


Return

function Pl446Stru()
PlsLoadR({"BTP"})
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³TESTBTP Autor ³Everton M. Fernandesº Data ³13/02/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Carrega os dados de forma genérica                         ³±±
±±º          ³ Copiado do PLSLOAD                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TESTBTP   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION TESTBTP()
LOCAL aErro 	:= {}
LOCAL cTexto 	:= {}
LOCAL nLen		:= 0
LOCAL nI		:= 0

DbSelectArea("BTP")
BTP->(DbSetOrder(1))

DbSelectArea("BTQ")
BTQ->(DbSetOrder(1))

msgInfo("Esta função irá validar se o tamanho do código da BTP bate com o tamanho dos termos.")

If BTP->(DbSeek(xFilial("BTP") ))
	While !BTP->(Eof()) .AND. xFilial("BTP") == BTP->BTP_FILIAL
		If BTQ->(DbSeek(xFilial("BTQ")+BTP->BTP_CODTAB))
			While !BTQ->(Eof()) .AND. xFilial("BTQ")+BTP->BTP_CODTAB == BTP->BTP_FILIAL+BTQ->BTQ_CODTAB
				If (Len(Alltrim(BTQ->BTQ_CDTERM)) != BTP->BTP_TAMCOD )
					aAdd(aErro,{BTP->BTP_CODTAB,BTP->BTP_TAMCOD,Len(Alltrim(BTQ->BTQ_CDTERM)) })
					Exit
				EndIf
				BTP->(DbSkip())
			EndDo
		EndIf
		BTP->(DbSkip())
	EndDo
	nLen := len(aErro)
	If nLen > 0
		cTexto := "Erros encontrados:" + CHR(13)+CHR(10)
		For nI := 1 to nLen
			cTexto += "Tabela: " + aErro[nI,1] + "; Tamanho BTP:" + AllTrim(str(aErro[nI,2])) + "; Tamanho Correto:" + AllTrim(str(aErro[nI,3])) + CHR(13)+CHR(10)
		Next nI
	Else
		cTexto := "Nenhuma inconsistência encontrada!"
	EndIf
	
	msgAlert(cTexto)
	
EndIf 


Return