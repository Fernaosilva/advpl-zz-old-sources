#INCLUDE 'PROTHEUS.CH'
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )  
#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV '€€'
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'þÀ'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSEA  ³ Autor ³ TOTVS		         ³ Data ³ 03.09.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 															   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSEA()

Local aSays     := {}
Local aButtons 	:= {}
Local nOpca     := 0
Local aRecnoSM0 := {}
Local lOpen     := .F.
Local lOkEmp    := .F.
Local I         := 0
Local cSTR01    := ""
Local cSTR02    := ""
Local cSTR03    := ""
Local cSTR04    := ""
Local cSTR05    := ""          
Local cSTR06    := ""
Local cSTR07    := ""
Local cSTR08    := ""
Local cSTR09    := ""
Local cSTR10    := ""
Local cSTR11    := ""
Local cSTR12    := ""

Private nFilial
Private cMessage
Private aArqUpd	:= {}
Private aREOPEN	:= {}
Private cCadastro
Private cCompat := "UPDPLSEA"
Private cChamado:= "TQJLT2"
Private cRef    // Este mudar de acordo com o Compatibilizador
Private oMainWnd
Private cAlias  := ''
Private nModulo	:= 0

cArqEmp := "SIGAMAT.EMP"
__cInterNet 	:= Nil
__lPyme     	:= .F.

Set Dele On

#ifdef SPANISH
	cCadastro := "Compatibilizador de Diccionarios vs. Base de datos"
	
	cRef      := "Actualizacion Base de Datos"  // Este mudar de acordo com o Compatibilizador
	
	cSTR01  := "Esta rutina efectuara la compatibilizacion de los diccionarios de datos, base de datos y otros ajustes referentes a "
	cSTR02  := "la Integracción Contabil:"
	cSTR03  := "Referencia:"
	cSTR04  := "¡ATENCION!"
	cSTR05  := "¡Esta rutina debe utilizarse en modo exclusivo! "
	cSTR06  := "Compatibilizador"
	cSTR07  := "¿Desea confirmar el procesamiento del compatibilizador ?"
	cSTR08  := "Si"
	cSTR09  := "No"
	cSTR10  := "Procesando"
	cSTR11  := "Espere, procesando preparacion de los archivos"
	cSTR12  := "¡Procesamiento finalizado con exito!"
	cSTR13  := "¡Haga un backup de los diccionarios y de la Base de Datos antes de la actualizacion para eventuales fallas de actualizacion!"
#else
	#ifdef ENGLISH
		cCadastro := "Dictionaries vs. Database Compatibility Program"
		
		cRef      := "Update database" // Este mudar de acordo com o Compatibilizador
		
		cSTR01  := "This routine will make data dictionaries and database compatible and other adjustments referring to the following FNC:"
		cSTR02  := "FNC:"
		cSTR03  := "Reference:"
		cSTR04  := "ATTENTION!"
		cSTR05  := "This routine must be used in exclusive mode! "
		cSTR06  := "Compatibility Program"
		cSTR07  := "Do you confirm compatibility program processing?"
		cSTR08  := "Yes"
		cSTR09  := "No"
		cSTR10  := "Processing"
		cSTR11  := "Wait, preparing files"
		cSTR12  := "Processing successfully finished!"
		cSTR13  := "Backup dictionaries and database before the update to avoid update failures!"
	#else
		cCadastro := "Compatibilizador de Dicionários x Banco de dados"
		
		cRef      := "Melhoria nas guias de consulta"

		cSTR01 := "Esta rotina irá efetuar a compatibilização dos dicionários de dados, banco de dados e demais ajustes referentes a "
		cSTR02 := "Integração Contábil"
		cSTR03 := " "
		cSTR04 := "ATENÇÃO!!!"
		cSTR05 := "Esta rotina deve ser utilizada em modo exclusivo ! "
		cSTR06 := "Compatibilizador"
		cSTR07 := "Deseja confirmar o processamento do compatibilizador ?"
		cSTR08 := "Sim"
		cSTR09 := "Não"
		cSTR10 := "Processando"
		cSTR11 := "Aguarde, processando preparação dos arquivos"
		cSTR12 := "Processamento concluído com sucesso !"
		cSTR13 := "Faça um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"
	#endif
#endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,cSTR01) //"Esta rotina irá efetuar a compatibilização dos dicionários de dados, banco de dados e demais ajustes referentes ao chamado abaixo:"
aadd(aSays,"  Chamado: " + cChamado)
aadd(aSays,cRef)
aadd(aSays,cSTR04) //"ATENÇÃO!!!"
aadd(aSays,cSTR05) //"Esta rotina deve ser utilizada em modo exclusivo ! "
aadd(aSays,cSTR13)//"Faça um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 260, 650 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso(cSTR06, cSTR07, {cSTR08,cSTR09}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},cSTR10,cSTR11,.F.) //"Processando"###"Aguarde, processando preparação dos arquivos"
	Endif
Endif

Return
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

Local nI      := 0
Local cVar    := Nil
Local oDlg    := Nil
Local cTitulo
Local lMark   := .F.
Local oOk     := LoadBitmap( GetResources(), "CHECKED" )
Local oNo     := LoadBitmap( GetResources(), "UNCHECKED" )
Local oChk    := Nil
Local bCode   := {||.T.}
Local cSTR01  := ""
Local cSTR02  := ""
Local cSTR03  := ""
Local cSTR04  := ""
Local cSTR05  := ""
Local cSTR06  := ""
Local cSTR07  := ""
Local cSTR08  := ""
Local cSTR09  := ""
Private lChk  := .F.
Private oLbx  := Nil

#ifdef SPANISH
	cTitulo:= "Seleccione la(s) Empresa(s) que se Actualizara(n)"
	cSTR01 := "Procesando"
	cSTR02 := "Espere, procesando preparacion de los archivos"
	cSTR03 := "No existen bases por consultar"
	cSTR04 := "Ok"
	cSTR05 := "Recno"
	cSTR06 := "Cod Empresa"
	cSTR07 := "Cod Sucursal"
	cSTR08 := "Empresa / Sucursal"
	cSTR09 := "Marca/Desmarca"
#else
	#ifdef ENGLISH
		cTitulo:= "Select the Company(ies) to be Updated"
		cSTR01 := "Processing"
		cSTR02 := "Wait, preparing files"
		cSTR03 := "No database to query"
		cSTR04 := "Ok"
		cSTR05 := "Recno"
		cSTR06 := "Company Code"
		cSTR07 := "Branch Code"
		cSTR08 := "Company /Branch"
		cSTR09 := "Check/Uncheck"
	#else
		cTitulo  := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
		cSTR01 := "Processando"
		cSTR02 := "Aguarde, processando preparação dos arquivos"
		cSTR03 := "Nao existe bancos a consultar"
		cSTR04 := "Ok"
		cSTR05 := "Recno"
		cSTR06 := "Cod Empresa"
		cSTR07 := "Cod Filial"
		cSTR08 := "Empresa /Filial"
		cSTR09 := "Marca/Desmarca"
	#endif
#endif

bCode := {||oDlg:End(),Processa({|lEnd| PlsProc(@lEnd,aRecnoSM0,lOpen)},cSTR01,cSTR02,.F.)} //"Processando"###"Aguarde, processando preparação dos arquivos"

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
		Aviso( cTitulo, cSTR03, {cSTR04} ) //"Nao existe bancos a consultar"###"Ok"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,500 PIXEL
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ", cSTR05, cSTR06,cSTR07,cSTR08 ; //"Recno"###"Cod Empresa"###"Cod Filial"###"Empresa /Filial"
	SIZE 230,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
	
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
	//| Para marcar e desmarcar todos
	////////////////////////////////////////////////////////////////////
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT cSTR09 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
	
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PlsProc  º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravação dos arquivos           ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSTProc  - V.3.0                                           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSProc(lEnd,aRecnoSM0,lOpen)

Local cTexto  := ''
Local cFile   := ""
Local cMask   := ""
Local nRecno  := 0
Local nI      := 0
Local nX      := 0
Local lSel    := .T.
Local cSTR01  := ""
Local cSTR02  := ""
Local cSTR03  := ""
Local cSTR04  := ""
Local cSTR05  := ""
Local cSTR06  := ""
Local cSTR07  := ""
Local cSTR08  := ""
Local cSTR09  := ""
Local cSTR10  := ""
Local cSTR11  := ""
Local cSTR12  := ""
Local cSTR13  := ""
Local cSTR14  := ""
Local cSTR15  := ""
Local cSTR16  := ""
Local cCodigo		:= ""
#ifdef SPANISH
	cSTR01  := "Archivos Texto"
	cSTR02  := "Verificando integridad de los diccionarios"
	cSTR03  := "Empresa: "
	cSTR04  := "Analizando Archivo de Campos"
	cSTR05  := "Actualizando estructuras. Espere"
	cSTR06  := "¡Atencion!"
	cSTR07  := "Ocurrio un error desconocido durante la actualizacion de la tabla: "
	cSTR08  := "Verifique la integridad del diccionario y de la tabla."
	cSTR09  := "Continuar"
	cSTR10  := "Ocurrio un error desconocido durante la actualizacion de la estructura de la tabla: "
	cSTR11  := "Log de la actualizacion "
	cSTR12  := "No se selecciono ninguna empresa para Actualizacion"
	cSTR13  := "Actualizacion concluida."
	cSTR14  := "¡No actualizado! Actualizacion solamente para Localizacion URUGUAY"
	cSTR15  := "Analizando Archivo de Indices"
	cSTR16  := "Actualizando Archivo de disparador"
#else
	#ifdef ENGLISH
		cSTR01 := "Text Files"
		cSTR02 := "Checking dictionary integrity"
		cSTR03 := "Company: "
		cSTR04 := "Analyzing Field File"
		cSTR05 := "Updating structures. Wait"
		cSTR06 := "Attention!"
		cSTR07 := "Unknown error while updating the table: "
		cSTR08 := "Check dictionary and table integrity."
		cSTR09 := "Continue"
		cSTR10 := "Unknown error while updating structure of table: "
		cSTR11 := "Update log "
		cSTR12 := "No company selected to update"
		cSTR13 := "Update finished."
		cSTR14 := "Not updated! Update only for URUGUAY Localization"
		cSTR15 := "Analyzing Index File"
		cSTR16 := "Updating Trigger File"
	#else
		cSTR01 := "Arquivos Texto"
		cSTR02 := "Verificando integridade dos dicionários"
		cSTR03 := "Empresa: "
		cSTR04 := "Analisando Arquivo de Campos"
		cSTR05 := "Atualizando estruturas. Aguarde"
		cSTR06 := "Atenção!"
		cSTR07 := "Ocorreu um erro desconhecido durante a atualização da tabela: "
		cSTR08 := "Verifique a integridade do dicionário e da tabela."
		cSTR09 := "Continuar"
		cSTR10 := "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "
		cSTR11 := "Log da atualização "
		cSTR12 := "Não foram selecionadas nenhuma empresa para Atualização"
		cSTR13 := "Atualização concluída."
		cSTR14 := "Não atualizado! Atualização somente para Localização URUGUAI"
		cSTR15 := "Analisando Arquivo de Índices"
		cSTR16 := "Atualizando Arquivo de gatilhos"
	#endif
#endif

cMask     := cSTR01+" (*.TXT) |*.txt|" //"Arquivos Texto"

ProcRegua(1)
IncProc(cSTR02+"....") //"Verificando integridade dos dicionários"
ProcessMessage()

If lOpen
	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		SM0->(dbGoto(aRecnoSM0[nI,9]))
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		Endif
		lSel:=.T.
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		nFilial	:= FWSIZEFILIAL()
		cCodigo := SM0->M0_CODIGO
		nModulo 	 := 33 //SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += cSTR03+SM0->M0_CODIGO+" - "+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa: "
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		ProcRegua(12)
		Begin Transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza SX3                                                               |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando dicionário de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3()
						
		End Transaction
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(cSTR05+"... ["+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde"
			ProcessMessage()
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(cSTR06,cSTR07+ aArqUpd[nx] + ". "+cSTR08,{cSTR09},2) //"Atenção!"###"Ocorreu um erro desconhecido durante a atualização da tabela: "###"Verifique a integridade do dicionário e da tabela."###"Continuar"
				cTexto += cSTR10+aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		cTexto := cSTR11+CHR(13)+CHR(10)+cTexto //"Log da atualização "
		if !lSel
			cTexto+=cSTR12 //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		DEFINE FONT oFont NAME "Arial" SIZE 7,15
		DEFINE MSDIALOG oDlg TITLE cSTR13 From 0,0 to 420,680 PIXEL //"Atualização concluída."
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 330,185 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue() }
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 195,300 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 195,270 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
	EndIf
	
EndIf

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ MyOpenSM º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento abertura do SM0 modo exclusivo     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ MyOpenSM - V.3.0                                           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()

Local lOpen   := .F.
Local nLoop   := 0
Local cSTR01  := ""
Local cSTR02  := ""
Local cSTR03  := ""

#ifdef SPANISH
	cSTR01 := "Ok"
	cSTR02 := "¡Atencion !"
	cSTR03 := "¡No fue posible abrir la tabla de empresas de forma exclusiva !"
#else
	#ifdef ENGLISH
		cSTR01 := "Ok"
		cSTR02 := "Attention!"
		cSTR03 := "Unable to open the company table in exclusive mode!"
	#else
		cSTR01 := "Ok"
		cSTR02 := "Atenção !"
		cSTR03 := "Não foi possível a abertura da tabela de empresas de forma exclusiva !"
	#endif
#endif

For nLoop := 1 to 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
	If  ! Empty(Select("SM0"))
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep( 500 )
Next nLoop

If  ! lOpen
	Aviso( cSTR02, cSTR03, { cSTR01 }, 2 )
EndIf

Return(lOpen)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSX3º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLSAtuSX3                                                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX3()
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local cAlias    := ''
Local cTexto    := 'Inicio da Atualização dos Dicionários de Campos' + CRLF + CRLF
Local aArea 	:= GetArea()
Local aSX3 		:= {}                                          	
Local lAtu		:= .F.
Local cCampos	:= ""

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

DbSelectArea("SX3")
SX3->(dbSetOrder(2))
//Atualizando 
SX3->(MsSeek("BEA_TIPCON",.T.))
If SX3->(!Eof()) .And. AllTrim(SX3->X3_CBOX) != "1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento"
	
	aAdd( aSX3, { ;
		'BEA'																	, ; //X3_ARQUIVO
		NIL																		, ; //X3_ORDEM
		'BEA_TIPCON'															, ; //X3_CAMPO
		NIL																		, ; //X3_TIPO
		NIL																		, ; //X3_TAMANHO
		NIL																		, ; //X3_DECIMAL
		NIL													   					, ; //X3_TITULO
		NIL													   					, ; //X3_TITSPA
		NIL													   					, ; //X3_TITENG
		NIL										 			   					, ; //X3_DESCRIC
		NIL											 							, ; //X3_DESCSPA
		NIL				 														, ; //X3_DESCENG
		NIL												   						, ; //X3_PICTURE
		NIL																		, ; //X3_VALID
		NIL			  															, ; //X3_USADO
		NIL																		, ; //X3_RELACAO
		NIL																		, ; //X3_F3
		NIL																		, ; //X3_NIVEL
		NIL													  					, ; //X3_RESERV
		NIL																		, ; //X3_CHECK
		NIL																		, ; //X3_TRIGGER
		NIL																		, ; //X3_PROPRI
		NIL																		, ; //X3_BROWSE
		NIL																		, ; //X3_VISUAL
		NIL																		, ; //X3_CONTEXT
		NIL																		, ; //X3_OBRIGAT
		NIL																		, ; //X3_VLDUSER
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOX
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOXSPA
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOXENG
		NIL																		, ; //X3_PICTVAR
		NIL																		, ; //X3_WHEN
		NIL																		, ; //X3_INIBRW
		NIL																		, ; //X3_GRPSXG
		NIL																		, ; //X3_FOLDER
		NIL																		} ) //X3_PYME
		
	cTexto	+= "X3_CBOX do campo BEA_TIPCON foi atualizado" + CRLF
	lAtu 	:= .T.
		
Else
	lAtu 	:= .F.
EndIf

//Atualizando 
SX3->(MsSeek("BE1_TIPCON",.T.))
If SX3->(!Eof()) .And. AllTrim(SX3->X3_CBOX) != "1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento"
	
	aAdd( aSX3, { ;
		'BE1'																	, ; //X3_ARQUIVO
		NIL																		, ; //X3_ORDEM
		'BE1_TIPCON'															, ; //X3_CAMPO
		NIL																		, ; //X3_TIPO
		NIL																		, ; //X3_TAMANHO
		NIL																		, ; //X3_DECIMAL
		NIL													   					, ; //X3_TITULO
		NIL													   					, ; //X3_TITSPA
		NIL													   					, ; //X3_TITENG
		NIL										 			   					, ; //X3_DESCRIC
		NIL											 							, ; //X3_DESCSPA
		NIL				 														, ; //X3_DESCENG
		NIL												   						, ; //X3_PICTURE
		NIL																		, ; //X3_VALID
		NIL			  															, ; //X3_USADO
		NIL																		, ; //X3_RELACAO
		NIL																		, ; //X3_F3
		NIL																		, ; //X3_NIVEL
		NIL													  					, ; //X3_RESERV
		NIL																		, ; //X3_CHECK
		NIL																		, ; //X3_TRIGGER
		NIL																		, ; //X3_PROPRI
		NIL																		, ; //X3_BROWSE
		NIL																		, ; //X3_VISUAL
		NIL																		, ; //X3_CONTEXT
		NIL																		, ; //X3_OBRIGAT
		NIL																		, ; //X3_VLDUSER
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOX
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOXSPA
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOXENG
		NIL																		, ; //X3_PICTVAR
		NIL																		, ; //X3_WHEN
		NIL																		, ; //X3_INIBRW
		NIL																		, ; //X3_GRPSXG
		NIL																		, ; //X3_FOLDER
		NIL																		} ) //X3_PYME
		
	cTexto	+= "X3_CBOX do campo BE1_TIPCON foi atualizado" + CRLF
	lAtu 	:= .T.
		
Else
	lAtu 	:= .F.
EndIf

//Atualizando 
SX3->(MsSeek("BE2_TIPCON",.T.))
If SX3->(!Eof()) .And. AllTrim(SX3->X3_CBOX) != "1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento"
	
	aAdd( aSX3, { ;
		'BE2'																	, ; //X3_ARQUIVO
		NIL																		, ; //X3_ORDEM
		'BE2_TIPCON'															, ; //X3_CAMPO
		NIL																		, ; //X3_TIPO
		NIL																		, ; //X3_TAMANHO
		NIL																		, ; //X3_DECIMAL
		NIL													   					, ; //X3_TITULO
		NIL													   					, ; //X3_TITSPA
		NIL													   					, ; //X3_TITENG
		NIL										 			   					, ; //X3_DESCRIC
		NIL											 							, ; //X3_DESCSPA
		NIL				 														, ; //X3_DESCENG
		NIL												   						, ; //X3_PICTURE
		NIL																		, ; //X3_VALID
		NIL			  															, ; //X3_USADO
		NIL																		, ; //X3_RELACAO
		NIL																		, ; //X3_F3
		NIL																		, ; //X3_NIVEL
		NIL													  					, ; //X3_RESERV
		NIL																		, ; //X3_CHECK
		NIL																		, ; //X3_TRIGGER
		NIL																		, ; //X3_PROPRI
		NIL																		, ; //X3_BROWSE
		NIL																		, ; //X3_VISUAL
		NIL																		, ; //X3_CONTEXT
		NIL																		, ; //X3_OBRIGAT
		NIL																		, ; //X3_VLDUSER
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOX
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOXSPA
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOXENG
		NIL																		, ; //X3_PICTVAR
		NIL																		, ; //X3_WHEN
		NIL																		, ; //X3_INIBRW
		NIL																		, ; //X3_GRPSXG
		NIL																		, ; //X3_FOLDER
		NIL																		} ) //X3_PYME
		
	cTexto	+= "X3_CBOX do campo BE2_TIPCON foi atualizado" + CRLF
	lAtu 	:= .T.
		
Else
	lAtu 	:= .F.
EndIf

//Atualizando 
SX3->(MsSeek("BD5_TIPCON",.T.))
If SX3->(!Eof()) .And. AllTrim(SX3->X3_CBOX) != "1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento"
	
	aAdd( aSX3, { ;
		'BD5'																	, ; //X3_ARQUIVO
		NIL																		, ; //X3_ORDEM
		'BD5_TIPCON'															, ; //X3_CAMPO
		NIL																		, ; //X3_TIPO
		NIL																		, ; //X3_TAMANHO
		NIL																		, ; //X3_DECIMAL
		NIL													   					, ; //X3_TITULO
		NIL													   					, ; //X3_TITSPA
		NIL													   					, ; //X3_TITENG
		NIL										 			   					, ; //X3_DESCRIC
		NIL											 							, ; //X3_DESCSPA
		NIL				 														, ; //X3_DESCENG
		NIL												   						, ; //X3_PICTURE
		NIL																		, ; //X3_VALID
		NIL			  															, ; //X3_USADO
		NIL																		, ; //X3_RELACAO
		NIL																		, ; //X3_F3
		NIL																		, ; //X3_NIVEL
		NIL													  					, ; //X3_RESERV
		NIL																		, ; //X3_CHECK
		NIL																		, ; //X3_TRIGGER
		NIL																		, ; //X3_PROPRI
		NIL																		, ; //X3_BROWSE
		NIL																		, ; //X3_VISUAL
		NIL																		, ; //X3_CONTEXT
		NIL																		, ; //X3_OBRIGAT
		NIL																		, ; //X3_VLDUSER
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOX
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOXSPA
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOXENG
		NIL																		, ; //X3_PICTVAR
		NIL																		, ; //X3_WHEN
		NIL																		, ; //X3_INIBRW
		NIL																		, ; //X3_GRPSXG
		NIL																		, ; //X3_FOLDER
		NIL																		} ) //X3_PYME
		
	cTexto	+= "X3_CBOX do campo BD5_TIPCON foi atualizado" + CRLF
	lAtu 	:= .T.
		
Else
	lAtu 	:= .F.
EndIf

//Atualizando 
SX3->(MsSeek("BD6_TIPCON",.T.))
If SX3->(!Eof()) .And. AllTrim(SX3->X3_CBOX) != "1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento"
	
	aAdd( aSX3, { ;
		'BD6'																	, ; //X3_ARQUIVO
		NIL																		, ; //X3_ORDEM
		'BD6_TIPCON'															, ; //X3_CAMPO
		NIL																		, ; //X3_TIPO
		NIL																		, ; //X3_TAMANHO
		NIL																		, ; //X3_DECIMAL
		NIL													   					, ; //X3_TITULO
		NIL													   					, ; //X3_TITSPA
		NIL													   					, ; //X3_TITENG
		NIL										 			   					, ; //X3_DESCRIC
		NIL											 							, ; //X3_DESCSPA
		NIL				 														, ; //X3_DESCENG
		NIL												   						, ; //X3_PICTURE
		NIL																		, ; //X3_VALID
		NIL			  															, ; //X3_USADO
		NIL																		, ; //X3_RELACAO
		NIL																		, ; //X3_F3
		NIL																		, ; //X3_NIVEL
		NIL													  					, ; //X3_RESERV
		NIL																		, ; //X3_CHECK
		NIL																		, ; //X3_TRIGGER
		NIL																		, ; //X3_PROPRI
		NIL																		, ; //X3_BROWSE
		NIL																		, ; //X3_VISUAL
		NIL																		, ; //X3_CONTEXT
		NIL																		, ; //X3_OBRIGAT
		NIL																		, ; //X3_VLDUSER
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOX
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOXSPA
		'1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento'				, ; //X3_CBOXENG
		NIL																		, ; //X3_PICTVAR
		NIL																		, ; //X3_WHEN
		NIL																		, ; //X3_INIBRW
		NIL																		, ; //X3_GRPSXG
		NIL																		, ; //X3_FOLDER
		NIL																		} ) //X3_PYME
		
	cTexto	+= "X3_CBOX do campo BD6_TIPCON foi atualizado" + CRLF + CRLF
	lAtu 	:= .T.
		
Else
	lAtu 	:= .F.
EndIf

If !lAtu
	cTexto	+= "Não houveram alterações nos Dicionários de campos" + CRLF + CRLF
Endif

ProcRegua(Len(aSX3))
SX3->(dbGoTop()) // X3_CAMPO
SX3->(dbSetOrder(2)) // X3_CAMPO	
dbSelectArea("SX3")	

For nI:= 1 To Len(aSX3)
		
	If !Empty(aSX3[nI][1])
		If !dbSeek(aSX3[nI,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf
		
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

RestArea(aArea)

cTexto += 'Final da atualização dos Dicionários de Campos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto