#INCLUDE 'PROTHEUS.CH'
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³UPDPLSSA3 º Autor ³ Microsiga          º Data ³  13/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de update dos dicionários para compatibilização     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDPLS   - V.3.0                                           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSAB()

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

Private nFilial := 2	//FWSIZEFILIAL()
Private cMessage
Private aArqUpd	:= {}
Private aREOPEN	:= {}
Private cCadastro
Private cCompat := "UPDPLSA3"
Private cFNC   := ""
Private cRef      // Este mudar de acordo com o Compatibilizador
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
		
		cRef      := "Atualização Base de Dados" // Este mudar de acordo com o Compatibilizador
		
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
aadd(aSays,"   "+cSTR02+" - Chamado THIROQ " ) //"FNC:"
aadd(aSays,"   "+cSTR03+"   Integração contábil - adequação de campos e índices " ) //"Referência:"
aadd(aSays," ")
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
FormBatch( cCadastro, aSays, aButtons,, 250, 880 )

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
		//³ Atualiza SX2 e SX3                                                               |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando dicionário de Tabela...")
		ProcessMessage()
		cTexto += PlsAtuSX2()

		IncProc("Atualizando dicionário de Folders...")
		ProcessMessage()
		cTexto += PlsAtuSXA()

		IncProc("Atualizando dicionário de Campos...")
		ProcessMessage()
		cTexto += PlsAtuSX3()

		IncProc("Atualizando dicionário de Parâmetros...")
		ProcessMessage()
		cTexto += PlsAtuSx6()

		IncProc("Atualizando dicionário de Gatilhos...")
		ProcessMessage()
		cTexto += PlsAtuSx7()

		IncProc("Atualizando dicionário de Indices...")
		ProcessMessage()
		cTexto += PlsAtuSIX()

		
		IncProc("Atualizando consulta padrão...")
		ProcessMessage()
		cTexto += PlsAtusxb()  
		
		IncProc("Atualizando Tabela YR...")
		ProcessMessage()
		cTexto += Plsupdsx5()

		IncProc("Atualizando dicionário de Help...")
		ProcessMessage()
		cTexto += PlsAtuHlp()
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
±±º Programa ³ PLSAtuSX2 º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLSAtuSX2 -                                                ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()
Local aSX2      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local cAlias    := ''
Local cTexto    := 'Inicio da Atualizacao do SX2' + CRLF + CRLF
Local cPath     := ''
Local cEmpr     := ''

aEstrut := { 'X2_CHAVE', 'X2_PATH', 'X2_ARQUIVO', 'X2_NOME'  , 'X2_NOMESPA', 'X2_NOMEENG', ;
'X2_DELET', 'X2_MODO', 'X2_TTS'    , 'X2_ROTINA', 'X2_PYME'   , 'X2_UNICO'  }

dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

aAdd( aSX2, { ;
'BAV'																	, ; //X2_CHAVE
cPath																	, ; //X2_PATH
'BAV'+cEmpr																, ; //X2_ARQUIVO
'CTB PLS - Comissoes '											, ; //X2_NOME
'CTB PLS - Comissoes'											, ; //X2_NOMESPA
'CTB PLS - Comissoes'											, ; //X2_NOMEENG
0																		, ; //X2_DELET
'C'																		, ; //X2_MODO
''																		, ; //X2_TTS
''																		, ; //X2_ROTINA
''																		, ; //X2_PYME
'BAV_FILIAL+BAV_TPBENE+BAV_MODCOB+BAV_REGPLN+BAV_TPPLN+BAV_PATROC+BAV_SEGMEN+BAV_CODPLA'} ) //X2_UNICO

aAdd( aSX2, { ;
'BAZ'																	, ; //X2_CHAVE
cPath																	, ; //X2_PATH
'BAZ'+cEmpr																, ; //X2_ARQUIVO
'CTB PLS - Faturamento'											, ; //X2_NOME
'CTB PLS - Faturamento'											, ; //X2_NOMESPA
'CTB PLS - Faturamento'											, ; //X2_NOMEENG
0																		, ; //X2_DELET
'C'																		, ; //X2_MODO
''																		, ; //X2_TTS
''																		, ; //X2_ROTINA
''																		, ; //X2_PYME
'BAZ_FILIAL+BAZ_TPBENE+BAZ_TPFATU+BAZ_TPUNIM+BAZ_TPATO+BAZ_REGPLN+BAZ_TPPLN+BAZ_PATROC+BAZ_SEGMEN+BAZ_CODPLA+BAZ_GRUOPE' } ) //X2_UNICO


aAdd( aSX2, { ;
'BB5'																	, ; //X2_CHAVE
cPath																	, ; //X2_PATH
'BB5'+cEmpr																, ; //X2_ARQUIVO
'CTB PLS - Lcto Deb/Crd'											, ; //X2_NOME
'CTB PLS - Lcto Deb/Crd'											, ; //X2_NOMESPA
'CTB PLS - Lcto Deb/Crd'											, ; //X2_NOMEENG
0																		, ; //X2_DELET
'C'																		, ; //X2_MODO
''																		, ; //X2_TTS
''																		, ; //X2_ROTINA
''																		, ; //X2_PYME
'BB5_FILIAL+BB5_CODLAN+BB5_TIPPRE+BB5_COPCRE+BB5_CONREG' } ) //X2_UNICO

aAdd( aSX2, { ;
'B0H'																	, ; //X2_CHAVE
cPath																	, ; //X2_PATH
'B0H'+cEmpr																, ; //X2_ARQUIVO
'CTB PLS - Cred Custo  '											, ; //X2_NOME
'CTB PLS - Cred Custo  '											, ; //X2_NOMESPA
'CTB PLS - Cred Custo  '											, ; //X2_NOMEENG
0																		, ; //X2_DELET
'C'																		, ; //X2_MODO
''																		, ; //X2_TTS
''																		, ; //X2_ROTINA
''																		, ; //X2_PYME
'B0H_FILIAL+B0H_TPBENE+B0H_TIPPRE+B0H_TPPRES+B0H_CODPRO+B0H_GRUOPE' } ) //X2_UNICO

aAdd( aSX2, { ;
'BBH'																	, ; //X2_CHAVE
cPath																	, ; //X2_PATH
'BBH'+cEmpr																, ; //X2_ARQUIVO
'CTB PLS - Deb Custo  '											, ; //X2_NOME
'CTB PLS - Deb Custo  '											, ; //X2_NOMESPA
'CTB PLS - Deb Custo  '											, ; //X2_NOMEENG
0																		, ; //X2_DELET
'C'																		, ; //X2_MODO
''																		, ; //X2_TTS
''																		, ; //X2_ROTINA
''																		, ; //X2_PYME
'BBH_FILIAL+BBH_TPBENE+BBH_TPUNIM+BBH_TPPRES+BBH_MODCOB+BBH_TPATO+BBH_REGPLN+BBH_TPPLN+BBH_PATROC+BBH_SEGMEN+BBH_CODPRO+BBH_GRUOPE' } ) //X2_UNICO


aAdd( aSX2, { ;
'BMK'																	, ; //X2_CHAVE
cPath																	, ; //X2_PATH
'BMK'+cEmpr																, ; //X2_ARQUIVO
'Hist Calc Guias Fat Canc'											, ; //X2_NOME
'Hist Calc Guias Fat Canc'											, ; //X2_NOMESPA
'Hist Calc Guias Fat Canc'											, ; //X2_NOMEENG
0																		, ; //X2_DELET
'C'																		, ; //X2_MODO
''																		, ; //X2_TTS
''																		, ; //X2_ROTINA
''																		, ; //X2_PYME
'' } ) //X2_UNICO

aAdd( aSX2, { ;
'BMO'																	, ; //X2_CHAVE
cPath																	, ; //X2_PATH
'BMO'+cEmpr																, ; //X2_ARQUIVO
'Hist Guias Fat Canc'											, ; //X2_NOME
'Hist Guias Fat Canc'											, ; //X2_NOMESPA
'Hist Guias Fat Canc'											, ; //X2_NOMEENG
0																		, ; //X2_DELET
'C'																		, ; //X2_MODO
''																		, ; //X2_TTS
''																		, ; //X2_ROTINA
''																		, ; //X2_PYME
'' } ) //X2_UNICO

aAdd( aSX2, { ;
'BB1'																	, ; //X2_CHAVE
cPath																	, ; //X2_PATH
'BB1'+cEmpr																, ; //X2_ARQUIVO
'Log Contábil Incorreto'												, ; //X2_NOME
'LOG CONTABLE INCORRECTO'												, ; //X2_NOMESPA
'INCORRECT ACCT LOG'													, ; //X2_NOMEENG
0																		, ; //X2_DELET
'C'																		, ; //X2_MODO
''																		, ; //X2_TTS
''																		, ; //X2_ROTINA
''																		, ; //X2_PYME
'' } ) //X2_UNICO


aAdd( aSX2, { ;
'BAD'																	, ; //X2_CHAVE
cPath																	, ; //X2_PATH
'BAD'+cEmpr																, ; //X2_ARQUIVO
'Log Contábil Correto'													, ; //X2_NOME
'LOG CONTABLE CORRECTO'													, ; //X2_NOMESPA
'CORRECT ACCT LOG'														, ; //X2_NOMEENG
0																		, ; //X2_DELET
'C'																		, ; //X2_MODO
''																		, ; //X2_TTS
''																		, ; //X2_ROTINA
''																		, ; //X2_PYME
'' } ) //X2_UNICO


//
// Atualizando dicionário
//
//oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( 'SX2' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )
	
	If !SX2->( dbSeek( aSX2[nI][1] ) ) .or. SX2->X2_UNICO <> aSX2[nI][12]
		
		If !( aSX2[nI][1] $ cAlias ) .and. !Found()
			cAlias += aSX2[nI][1] + '/'
			cTexto += 'Atualizando dicionário de tabelas: ' + aSX2[nI][1] + CRLF
			RecLock( 'SX2', .T. )
		Else
			RecLock( 'SX2', .F. )		
		EndIf

		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If AllTrim( aEstrut[nJ] ) == 'X2_ARQUIVO'
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  '0' )
				ElseIf !Empty(aSX2[nI][nJ])
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		MsUnLock()
		
	EndIf
	
Next nI

cTexto += CRLF + 'Final da Atualizacao do SX2' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSXAº Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXA - Folders       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLSAtuSXA -                                                ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXA()
Local aSXA      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local cAlias    := ''
Local cTexto    := 'Inicio da Atualizacao do SXA' + CRLF + CRLF

aEstrut := { 'XA_ALIAS','XA_ORDEM','XA_DESCRIC','XA_DESCSPA','XA_DESCENG','XA_PROPRI' }

dbSelectArea( 'SXA' )
SX2->( dbSetOrder( 1 ) )

aAdd( aSXA, {	;
'BAZ' 							, ; //XA_ALIAS
'1' 							, ; //XA_ORDEM
'Combinação'					, ; //XA_DESCRIC
'Combinação'					, ; //XA_DESCSPA
'Combinação'					, ; //XA_DESCENG
'S'								} ) //XA_PROPRI

aAdd( aSXA, {	;
'BAZ' 							, ; //XA_ALIAS
'2' 							, ; //XA_ORDEM
'Contas Débito'					, ; //XA_DESCRIC
'Contas Débito'					, ; //XA_DESCSPA
'Contas Débito'					, ; //XA_DESCENG
'S'								} ) //XA_PROPRI

aAdd( aSXA, {	;
'BAZ' 							, ; //XA_ALIAS
'3' 							, ; //XA_ORDEM
'Contas Crédito'				, ; //XA_DESCRIC
'Contas Crédito'				, ; //XA_DESCSPA
'Contas Crédito'				, ; //XA_DESCENG
'S'								} ) //XA_PROPRI


//
// Atualizando dicionário
//
//oProcess:SetRegua2( Len( aSXA ) )

dbSelectArea( 'SXA' )
dbSetOrder( 1 )
For nI := 1 To Len( aSXA )
	
	If !SXA->( dbSeek( aSXA[nI][1]+ aSXA[nI][2] ) ) .or. SXA->XA_DESCRIC <> aSXA[nI][3]
		
		If !( aSXA[nI][1]+'-'+aSXA[nI][2] $ cAlias ) .and. !Found()
			cAlias += aSXA[nI][1]+'-'+aSXA[nI][2] + '/'
			RecLock( 'SXA', .T. )
		Else
			RecLock( 'SXA', .F. )		
		EndIf
		cTexto += 'Atualizando dicionário de folders: ' + aSXA[nI][1] + '/' + aSXA[nI][2] +CRLF

		For nJ := 1 To Len( aSXA[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If !Empty(aSXA[nI][nJ])
					FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		SXA->(MsUnLock())
		
	EndIf
	
Next nI

cTexto += CRLF + 'Final da Atualizacao do SXA' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³PLSAtuSX3 º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLsAtuSX3                                                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX3()
Local aSX3      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )
Local cAlias    := ''
Local cAliasAtu := ''
Local lChumbs	:= .T.
Local cTexto    := 'Inicio da Atualizacao do SX3' + CRLF + CRLF
Local cOrdem    := ""
Local cConfMsg	:= ""
aEstrut := { 'X3_ARQUIVO', 'X3_ORDEM'  , 'X3_CAMPO'  , 'X3_TIPO'   , 'X3_TAMANHO', 'X3_DECIMAL', ;
'X3_TITULO' , 'X3_TITSPA' , 'X3_TITENG' , 'X3_DESCRIC', 'X3_DESCSPA', 'X3_DESCENG', ;
'X3_PICTURE', 'X3_VALID'  , 'X3_USADO'  , 'X3_RELACAO', 'X3_F3'     , 'X3_NIVEL'  , ;
'X3_RESERV' , 'X3_CHECK'  , 'X3_TRIGGER', 'X3_PROPRI' , 'X3_BROWSE' , 'X3_VISUAL' , ;
'X3_CONTEXT', 'X3_OBRIGAT', 'X3_VLDUSER', 'X3_CBOX'   , 'X3_CBOXSPA', 'X3_CBOXENG', ;
'X3_PICTVAR', 'X3_WHEN'   , 'X3_INIBRW' , 'X3_GRPSXG' , 'X3_FOLDER' , 'X3_PYME'   }

cConfMsg	:= 'Deseja que o sistema pergunte todas as alterações de conteúdo de campos?'+CHR(10)+CHR(13)
cConfMsg	+= 'Clique "NÃO" para processar automaticamente.'
If ApMsgNoYes( cConfMsg, 'Atenção' )
	lChumbs	:= .F.
EndIf


SX3->(DbSetOrder(1))
SX3->(MsSeek("BBB"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BBB"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
AADD(aSX3,{;
						"BBB"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBB_CODPLA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						4           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cód Plano",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Código do Plano",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"BI7PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME



SX3->(DbSetOrder(1))
SX3->(MsSeek("BD4"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD4"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"BD4"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD4_PERPRO" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						4           ,;        //X3_DECIMAL
						"Per.Provisão",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Percentual Provisão",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"                                          ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME
SX3->(DbSetOrder(1))
SX3->(MsSeek("BD5"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD5"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"BD5"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD5_LA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Ident.Contab",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Identificador Contábil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("BD6"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD6"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"BD6"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD6_LA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Ident.Contab",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Identificador Contábil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BD6"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD6_LAPRO" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Id.Ctb.Prov",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Identif.Contábil Prov.",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BD6"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD6_DTPRO" ,;      //X3_CAMPO
						"D"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Dd.Ctb.Prov",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Data Contábil Prov.",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@D                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("BD7"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD7"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"BD7"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD7_LA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Ident.Contab",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Identificador Contábil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BD7"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD7_LAPRV" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Id.Ctb.Prov",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Identif.Contábil Prov.",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BD7"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD7_DTPRO" ,;      //X3_CAMPO
						"D"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Dt.Contábil",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Data Contábil      ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BD7"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD7_VLPRV" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						16           ,;     //X3_TAMANHO
						4           ,;        //X3_DECIMAL
						"Vlr Provisao",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Valor Provisao Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@E 99,999,999,999.9999",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BD7"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD7_DTPRV" ,;      //X3_CAMPO
						"D"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Dt.Ctb.Prov",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Data Contábil Prov.",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@D                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BD7"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD7_LAREV" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Id.Ctb.Rev.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Id.Contábil Reversão  ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BD7"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD7_DTREV" ,;      //X3_CAMPO
						"D"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Dt.Cont.Rev",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Data Contábil Rever",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@D                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BD7"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD7_COMPCT" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						6           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Comp.Contabil",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Competencia Contábil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"                                          ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME
cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BD7"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BD7_PERPRO" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						4           ,;        //X3_DECIMAL
						"Per.Provisão",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Percentual Provisão",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"                                          ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME
SX3->(DbSetOrder(1))
SX3->(MsSeek("BF0"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BF0"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"BF0"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BF0_TPUNIM" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cód Grp Ct",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cód Grp Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('SX5','YR'+M->BF0_TPUNIM)",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"YR",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


SX3->(DbSetOrder(1))
SX3->(MsSeek("BFQ"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BFQ"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"BFQ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BFQ_BACPF" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						5           ,;     //X3_TAMANHO
						2           ,;        //X3_DECIMAL
						"Base ACP PF",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Base Ato Coop Princ S/PF",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BFQ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BFQ_BACAF" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						5           ,;     //X3_TAMANHO
						2           ,;        //X3_DECIMAL
						"Base ACA PF",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Base Ato Coop Aux S/PF",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BFQ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BFQ_BANCF" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						5           ,;     //X3_TAMANHO
						2           ,;        //X3_DECIMAL
						"Base ANC PF",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Base Ato Nao Coop S/PF",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BFQ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BFQ_BACPJ" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						5           ,;     //X3_TAMANHO
						2           ,;        //X3_DECIMAL
						"Base ACP PJ",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Base Ato Coop Princ S/PJ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BFQ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BFQ_BACAJ" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						5           ,;     //X3_TAMANHO
						2           ,;        //X3_DECIMAL
						"Base ACA PJ",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Base Ato Coop Aux S/PJ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BFQ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BFQ_BANCJ" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						5           ,;     //X3_TAMANHO
						2           ,;        //X3_DECIMAL
						"Base ANC PJ",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Base Ato Nao Coop S/PJ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


SX3->(DbSetOrder(1))
SX3->(MsSeek("BI3"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BI3"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
AADD(aSX3,{;
					"BI3"        ,;       //X3_ARQUIVO
					cOrdem         ,;       //X3_ORDEM
					"BI3_TPBEN" ,;      //X3_CAMPO
					"C"          ,;      //X3_TIPO
					1           ,;     //X3_TAMANHO
					0           ,;        //X3_DECIMAL
					"Tipo Benefic",;                   //X3_TITULO
					"    ",;                    //X3_TITSPA
					"      ",;                     //X3_TITENG
					"Tipo Beneficiario",;        //X3_DESCRIC
					"                ",;         //X3_DESCSPA
					"     ",;                     //X3_DESCENG
					"@!                                           ",;  //X3_PICTURE
					"Pertence('1234')",;  //X3_VALID
					"€€€€€€€€€€€€€ ",;         //X3_USADO
					"             ",;          //X3_RELACAO
					"",;               //X3_F3
					0,;                     //X3_NIVEL
					"şÀ",;                   //X3_RESERV
					" ",;                   //X3_CHECK
					" ",;                   //X3_TRIGGER
					"S",;                  // X3_PROPRI
					"S",;                  // X3_BROWSE
					" ",;                 // X3_VISUAL
					" ",;                  //X3_CONTEXT
					" ",;                  //X3_OBRIGAT
					" ",;                 //X3_VLDUSER
					"1=B-Benef.Exposto;2=ENB-Exp.N.Benef;3=BNE-Benf.N.Exp.;4=PS-Preste.Servicos",;                 //X3_CBOX
					"",;                 //X3_CBOXSPA
					"",;                // X3_CBOXENG
					" ",;                //X3_PICTVAR
					" ",;                //X3_WHEN
					" ",;                //X3_INIBRW
					"",;             //X3_GRPSXG
					"3",;              //X3_FOLDER
					" "})              //X3_PYME


SX3->(DbSetOrder(1))
SX3->(MsSeek("BM1"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BM1"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
aAdd(aSX3,{"BM1",;		   	// X3_ARQUIVO
						cOrdem,;		// X3_ORDEM
						"BM1_LAFAT",;	// X3_CAMPO
						"C",;			// X3_TIPO
						1,;			// X3_TAMANHO
						0,;			// X3_DECIMAL
						"Lanc Fat",;// X3_TITULO
						"",;// X3_TITSPA
						"",;// X3_TITENG
						"Flag Antec Fatur",;// X3_DESCRIC
						"",;// X3_DESCSPA
						"",;// X3_DESCENG
						"",;  	 		// X3_PICTURE
						"",;   	   		// X3_VALID
						"€€€€€€€€€€€€€€",;		// X3_USADO
						"0",;   			// X3_RELACAO
						"",;			// X3_F3
						0,; 		// X3_NIVEL
						"şÀ",;		// X3_RESERV
						"",;  			// X3_CHECK
						"",; 			// X3_TRIGGER
						"S",;			// X3_PROPRI
						"N",;			// X3_BROWSE
						"V",;			// X3_VISUAL
						"R",;			// X3_CONTEXT
						"",;  			// X3_OBRIGAT
						"",;   			// X3_VLDUSER
						"",;	// X3_CBOX
						"",;	// X3_CBOXSPA
						"",;	// X3_CBOXENG
						"",;  			// X3_PICTVAR
						"",;  			// X3_WHEN
						"",;  			// X3_INIBRW
						"",;  			// X3_GRPSXG
						"",;  			// X3_FOLDER
						""})  			// X3_PYME
						
cOrdem := Soma1(cOrdem,2)

aAdd(aSX3,{"BM1",;		   	// X3_ARQUIVO
						cOrdem,;		// X3_ORDEM
						"BM1_LAPRO",;	// X3_CAMPO
						"C",;			// X3_TIPO
						1,;			// X3_TAMANHO
						0,;			// X3_DECIMAL
						"Lanc Prov",;// X3_TITULO
						"",;// X3_TITSPA
						"",;// X3_TITENG
						"Lancamento Provisao",;// X3_DESCRIC
						"",;// X3_DESCSPA
						"",;// X3_DESCENG
						"",;  	 		// X3_PICTURE
						"",;   	   		// X3_VALID
						"€€€€€€€€€€€€€€",;		// X3_USADO
						"0",;   			// X3_RELACAO
						"",;			// X3_F3
						0,; 		// X3_NIVEL
						"şÀ",;		// X3_RESERV
						"",;  			// X3_CHECK
						"",; 			// X3_TRIGGER
						"S",;			// X3_PROPRI
						"N",;			// X3_BROWSE
						"V",;			// X3_VISUAL
						"R",;			// X3_CONTEXT
						"",;  			// X3_OBRIGAT
						"",;   			// X3_VLDUSER
						"",;	// X3_CBOX
						"",;	// X3_CBOXSPA
						"",;	// X3_CBOXENG
						"",;  			// X3_PICTVAR
						"",;  			// X3_WHEN
						"",;  			// X3_INIBRW
						"",;  			// X3_GRPSXG
						"",;  			// X3_FOLDER
						""})  			// X3_PYME

cOrdem := Soma1(cOrdem,2)
aAdd(aSX3,{"BM1",;		   	// X3_ARQUIVO
						cOrdem,;		// X3_ORDEM
						"BM1_VLACP",;	// X3_CAMPO
						"N",;			// X3_TIPO
						17,;			// X3_TAMANHO
						2,;			// X3_DECIMAL
						"Valor ACP",;// X3_TITULO
						"",;// X3_TITSPA
						"",;// X3_TITENG
						"Valor ACP",;// X3_DESCRIC
						"",;// X3_DESCSPA
						"",;// X3_DESCENG
						"@E 99,999,999,999,999.99",;  	 		// X3_PICTURE
						"",;   	   		// X3_VALID
						"€€€€€€€€€€€€€€",;		// X3_USADO
						"0",;   			// X3_RELACAO
						"",;			// X3_F3
						0,; 		// X3_NIVEL
						"şÀ",;		// X3_RESERV
						"",;  			// X3_CHECK
						"",; 			// X3_TRIGGER
						"S",;			// X3_PROPRI
						"N",;			// X3_BROWSE
						"V",;			// X3_VISUAL
						"R",;			// X3_CONTEXT
						"",;  			// X3_OBRIGAT
						"",;   			// X3_VLDUSER
						"",;	// X3_CBOX
						"",;	// X3_CBOXSPA
						"",;	// X3_CBOXENG
						"",;  			// X3_PICTVAR
						"",;  			// X3_WHEN
						"",;  			// X3_INIBRW
						"",;  			// X3_GRPSXG
						"",;  			// X3_FOLDER
						""})  			// X3_PYME


cOrdem := Soma1(cOrdem,2)
aAdd(aSX3,{"BM1",;		   	// X3_ARQUIVO
						cOrdem,;		// X3_ORDEM
						"BM1_VLACA",;	// X3_CAMPO
						"N",;			// X3_TIPO
						17,;			// X3_TAMANHO
						2,;			// X3_DECIMAL
						"Valor ACA",;// X3_TITULO
						"",;// X3_TITSPA
						"",;// X3_TITENG
						"Valor ACA",;// X3_DESCRIC
						"",;// X3_DESCSPA
						"",;// X3_DESCENG
						"@E 99,999,999,999,999.99",;  	 		// X3_PICTURE
						"",;   	   		// X3_VALID
						"€€€€€€€€€€€€€€",;		// X3_USADO
						"0",;   			// X3_RELACAO
						"",;			// X3_F3
						0,; 		// X3_NIVEL
						"şÀ",;		// X3_RESERV
						"",;  			// X3_CHECK
						"",; 			// X3_TRIGGER
						"S",;			// X3_PROPRI
						"N",;			// X3_BROWSE
						"V",;			// X3_VISUAL
						"R",;			// X3_CONTEXT
						"",;  			// X3_OBRIGAT
						"",;   			// X3_VLDUSER
						"",;	// X3_CBOX
						"",;	// X3_CBOXSPA
						"",;	// X3_CBOXENG
						"",;  			// X3_PICTVAR
						"",;  			// X3_WHEN
						"",;  			// X3_INIBRW
						"",;  			// X3_GRPSXG
						"",;  			// X3_FOLDER
						""})  			// X3_PYME

cOrdem := Soma1(cOrdem,2)
aAdd(aSX3,{"BM1",;		   	// X3_ARQUIVO
						cOrdem,;		// X3_ORDEM
						"BM1_VLANC",;	// X3_CAMPO
						"N",;			// X3_TIPO
						17,;			// X3_TAMANHO
						2,;			// X3_DECIMAL
						"Valor ANC",;// X3_TITULO
						"",;// X3_TITSPA
						"",;// X3_TITENG
						"Valor ANC",;// X3_DESCRIC
						"",;// X3_DESCSPA
						"",;// X3_DESCENG
						"@E 99,999,999,999,999.99",;  	 		// X3_PICTURE
						"",;   	   		// X3_VALID
						"€€€€€€€€€€€€€€",;		// X3_USADO
						"0",;   			// X3_RELACAO
						"",;			// X3_F3
						0,; 		// X3_NIVEL
						"şÀ",;		// X3_RESERV
						"",;  			// X3_CHECK
						"",; 			// X3_TRIGGER
						"S",;			// X3_PROPRI
						"N",;			// X3_BROWSE
						"V",;			// X3_VISUAL
						"R",;			// X3_CONTEXT
						"",;  			// X3_OBRIGAT
						"",;   			// X3_VLDUSER
						"",;	// X3_CBOX
						"",;	// X3_CBOXSPA
						"",;	// X3_CBOXENG
						"",;  			// X3_PICTVAR
						"",;  			// X3_WHEN
						"",;  			// X3_INIBRW
						"",;  			// X3_GRPSXG
						"",;  			// X3_FOLDER
						""})  			// X3_PYME

cOrdem := Soma1(cOrdem,2)
aAdd(aSX3,{"BM1",;		   	// X3_ARQUIVO
						cOrdem,;		// X3_ORDEM
						"BM1_DCONTA",;	// X3_CAMPO
						"D",;			// X3_TIPO
						8,;			// X3_TAMANHO
						0,;			// X3_DECIMAL
						"Data Contab",;// X3_TITULO
						"",;// X3_TITSPA
						"",;// X3_TITENG
						"Data da contabilizacao",;// X3_DESCRIC
						"",;// X3_DESCSPA
						"",;// X3_DESCENG
						"@D",;  	 		// X3_PICTURE
						"",;   	   		// X3_VALID
						"€€€€€€€€€€€€€€",;		// X3_USADO
						"0",;   			// X3_RELACAO
						"",;			// X3_F3
						0,; 		// X3_NIVEL
						"€€",;		// X3_RESERV
						"",;  			// X3_CHECK
						"",; 			// X3_TRIGGER
						"S",;			// X3_PROPRI
						"N",;			// X3_BROWSE
						"V",;			// X3_VISUAL
						"R",;			// X3_CONTEXT
						"",;  			// X3_OBRIGAT
						"",;   			// X3_VLDUSER
						"",;	// X3_CBOX
						"",;	// X3_CBOXSPA
						"",;	// X3_CBOXENG
						"",;  			// X3_PICTVAR
						"",;  			// X3_WHEN
						"",;  			// X3_INIBRW
						"",;  			// X3_GRPSXG
						"",;  			// X3_FOLDER
						""})  			// X3_PYME
						

SX3->(DbSetOrder(1))
SX3->(MsSeek("BMN"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BMN"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
aAdd(aSX3,{"BMN",;		   	// X3_ARQUIVO
						cOrdem,;		// X3_ORDEM
						"BMN_LAFAT",;	// X3_CAMPO
						"C",;			// X3_TIPO
						1,;			// X3_TAMANHO
						0,;			// X3_DECIMAL
						"Lanc Fat",;// X3_TITULO
						"",;// X3_TITSPA
						"",;// X3_TITENG
						"Flag Antec Fatur",;// X3_DESCRIC
						"",;// X3_DESCSPA
						"",;// X3_DESCENG
						"",;  	 		// X3_PICTURE
						"",;   	   		// X3_VALID
						"€€€€€€€€€€€€€€",;		// X3_USADO
						"0",;   			// X3_RELACAO
						"",;			// X3_F3
						0,; 		// X3_NIVEL
						"şÀ",;		// X3_RESERV
						"",;  			// X3_CHECK
						"",; 			// X3_TRIGGER
						"S",;			// X3_PROPRI
						"N",;			// X3_BROWSE
						"V",;			// X3_VISUAL
						"R",;			// X3_CONTEXT
						"",;  			// X3_OBRIGAT
						"",;   			// X3_VLDUSER
						"",;	// X3_CBOX
						"",;	// X3_CBOXSPA
						"",;	// X3_CBOXENG
						"",;  			// X3_PICTVAR
						"",;  			// X3_WHEN
						"",;  			// X3_INIBRW
						"",;  			// X3_GRPSXG
						"",;  			// X3_FOLDER
						""})  			// X3_PYME
						
cOrdem := Soma1(cOrdem,2)

aAdd(aSX3,{"BMN",;		   	// X3_ARQUIVO
						cOrdem,;		// X3_ORDEM
						"BMN_LAPRO",;	// X3_CAMPO
						"C",;			// X3_TIPO
						1,;			// X3_TAMANHO
						0,;			// X3_DECIMAL
						"Lanc Prov",;// X3_TITULO
						"",;// X3_TITSPA
						"",;// X3_TITENG
						"Lancamento Provisao",;// X3_DESCRIC
						"",;// X3_DESCSPA
						"",;// X3_DESCENG
						"",;  	 		// X3_PICTURE
						"",;   	   		// X3_VALID
						"€€€€€€€€€€€€€€",;		// X3_USADO
						"0",;   			// X3_RELACAO
						"",;			// X3_F3
						0,; 		// X3_NIVEL
						"şÀ",;		// X3_RESERV
						"",;  			// X3_CHECK
						"",; 			// X3_TRIGGER
						"S",;			// X3_PROPRI
						"N",;			// X3_BROWSE
						"V",;			// X3_VISUAL
						"R",;			// X3_CONTEXT
						"",;  			// X3_OBRIGAT
						"",;   			// X3_VLDUSER
						"",;	// X3_CBOX
						"",;	// X3_CBOXSPA
						"",;	// X3_CBOXENG
						"",;  			// X3_PICTVAR
						"",;  			// X3_WHEN
						"",;  			// X3_INIBRW
						"",;  			// X3_GRPSXG
						"",;  			// X3_FOLDER
						""})  			// X3_PYME

cOrdem := Soma1(cOrdem,2)
aAdd(aSX3,{"BMN",;		   	// X3_ARQUIVO
						cOrdem,;		// X3_ORDEM
						"BMN_VLACP",;	// X3_CAMPO
						"N",;			// X3_TIPO
						17,;			// X3_TAMANHO
						2,;			// X3_DECIMAL
						"Valor ACP",;// X3_TITULO
						"",;// X3_TITSPA
						"",;// X3_TITENG
						"Valor ACP",;// X3_DESCRIC
						"",;// X3_DESCSPA
						"",;// X3_DESCENG
						"@E 99,999,999,999,999.99",;  	 		// X3_PICTURE
						"",;   	   		// X3_VALID
						"€€€€€€€€€€€€€€",;		// X3_USADO
						"0",;   			// X3_RELACAO
						"",;			// X3_F3
						0,; 		// X3_NIVEL
						"şÀ",;		// X3_RESERV
						"",;  			// X3_CHECK
						"",; 			// X3_TRIGGER
						"S",;			// X3_PROPRI
						"N",;			// X3_BROWSE
						"V",;			// X3_VISUAL
						"R",;			// X3_CONTEXT
						"",;  			// X3_OBRIGAT
						"",;   			// X3_VLDUSER
						"",;	// X3_CBOX
						"",;	// X3_CBOXSPA
						"",;	// X3_CBOXENG
						"",;  			// X3_PICTVAR
						"",;  			// X3_WHEN
						"",;  			// X3_INIBRW
						"",;  			// X3_GRPSXG
						"",;  			// X3_FOLDER
						""})  			// X3_PYME


cOrdem := Soma1(cOrdem,2)
aAdd(aSX3,{"BMN",;		   	// X3_ARQUIVO
						cOrdem,;		// X3_ORDEM
						"BMN_VLACA",;	// X3_CAMPO
						"N",;			// X3_TIPO
						17,;			// X3_TAMANHO
						2,;			// X3_DECIMAL
						"Valor ACA",;// X3_TITULO
						"",;// X3_TITSPA
						"",;// X3_TITENG
						"Valor ACA",;// X3_DESCRIC
						"",;// X3_DESCSPA
						"",;// X3_DESCENG
						"@E 99,999,999,999,999.99",;  	 		// X3_PICTURE
						"",;   	   		// X3_VALID
						"€€€€€€€€€€€€€€",;		// X3_USADO
						"0",;   			// X3_RELACAO
						"",;			// X3_F3
						0,; 		// X3_NIVEL
						"şÀ",;		// X3_RESERV
						"",;  			// X3_CHECK
						"",; 			// X3_TRIGGER
						"S",;			// X3_PROPRI
						"N",;			// X3_BROWSE
						"V",;			// X3_VISUAL
						"R",;			// X3_CONTEXT
						"",;  			// X3_OBRIGAT
						"",;   			// X3_VLDUSER
						"",;	// X3_CBOX
						"",;	// X3_CBOXSPA
						"",;	// X3_CBOXENG
						"",;  			// X3_PICTVAR
						"",;  			// X3_WHEN
						"",;  			// X3_INIBRW
						"",;  			// X3_GRPSXG
						"",;  			// X3_FOLDER
						""})  			// X3_PYME

cOrdem := Soma1(cOrdem,2)
aAdd(aSX3,{"BMN",;		   	// X3_ARQUIVO
						cOrdem,;		// X3_ORDEM
						"BMN_VLANC",;	// X3_CAMPO
						"N",;			// X3_TIPO
						17,;			// X3_TAMANHO
						2,;			// X3_DECIMAL
						"Valor ANC",;// X3_TITULO
						"",;// X3_TITSPA
						"",;// X3_TITENG
						"Valor ANC",;// X3_DESCRIC
						"",;// X3_DESCSPA
						"",;// X3_DESCENG
						"@E 99,999,999,999,999.99",;  	 		// X3_PICTURE
						"",;   	   		// X3_VALID
						"€€€€€€€€€€€€€€",;		// X3_USADO
						"0",;   			// X3_RELACAO
						"",;			// X3_F3
						0,; 		// X3_NIVEL
						"şÀ",;		// X3_RESERV
						"",;  			// X3_CHECK
						"",; 			// X3_TRIGGER
						"S",;			// X3_PROPRI
						"N",;			// X3_BROWSE
						"V",;			// X3_VISUAL
						"R",;			// X3_CONTEXT
						"",;  			// X3_OBRIGAT
						"",;   			// X3_VLDUSER
						"",;	// X3_CBOX
						"",;	// X3_CBOXSPA
						"",;	// X3_CBOXENG
						"",;  			// X3_PICTVAR
						"",;  			// X3_WHEN
						"",;  			// X3_INIBRW
						"",;  			// X3_GRPSXG
						"",;  			// X3_FOLDER
						""})  			// X3_PYME


cOrdem := Soma1(cOrdem,2)
aAdd(aSX3,{"BMN",;		   	// X3_ARQUIVO
						cOrdem,;		// X3_ORDEM
						"BMN_DCONTA",;	// X3_CAMPO
						"D",;			// X3_TIPO
						8,;			// X3_TAMANHO
						0,;			// X3_DECIMAL
						"Data Contab",;// X3_TITULO
						"",;// X3_TITSPA
						"",;// X3_TITENG
						"Data da contabilizacao",;// X3_DESCRIC
						"",;// X3_DESCSPA
						"",;// X3_DESCENG
						"@D",;  	 		// X3_PICTURE
						"",;   	   		// X3_VALID
						"€€€€€€€€€€€€€€",;		// X3_USADO
						"0",;   			// X3_RELACAO
						"",;			// X3_F3
						0,; 		// X3_NIVEL
						"€€",;		// X3_RESERV
						"",;  			// X3_CHECK
						"",; 			// X3_TRIGGER
						"S",;			// X3_PROPRI
						"N",;			// X3_BROWSE
						"V",;			// X3_VISUAL
						"R",;			// X3_CONTEXT
						"",;  			// X3_OBRIGAT
						"",;   			// X3_VLDUSER
						"",;	// X3_CBOX
						"",;	// X3_CBOXSPA
						"",;	// X3_CBOXENG
						"",;  			// X3_PICTVAR
						"",;  			// X3_WHEN
						"",;  			// X3_INIBRW
						"",;  			// X3_GRPSXG
						"",;  			// X3_FOLDER
						""})  			// X3_PYME
						


SX3->(DbSetOrder(1))
SX3->(MsSeek("BSQ"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BSQ"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

aAdd( aSX3, { ;
							'BSQ'																	, ; //X3_ARQUIVO
							cOrdem																	, ; //X3_ORDEM
							'BSQ_CONTA'															, ; //X3_CAMPO
							'C'																		, ; //X3_TIPO
							20																		, ; //X3_TAMANHO
							0																		, ; //X3_DECIMAL
							'Conta Contab'															, ; //X3_TITULO
							''															, ; //X3_TITSPA
							''															, ; //X3_TITENG
							'Conta Contábil'														, ; //X3_DESCRIC
							''														, ; //X3_DESCSPA
							''														, ; //X3_DESCENG
							'@!'																	, ; //X3_PICTURE
							"ExistCpo('CT1').or.Vazio()"	, ; //X3_VALID
							'€€€€€€€€€€€€€ '					, ; //X3_USADO
							''																		, ; //X3_RELACAO
							'CT1'																		, ; //X3_F3
							1																		, ; //X3_NIVEL
							'şÀ'														, ; //X3_RESERV
							''																		, ;//X3_CHECK
							''																		, ;//X3_TRIGGER
							'S'																		, ; //X3_PROPRI
							'S'																		, ; //X3_BROWSE
							'A'																		, ; //X3_VISUAL
							'R'																		, ; //X3_CONTEXT
							''																		, ; //X3_OBRIGAT
							''														, ; //X3_VLDUSER
							''												, ; //X3_CBOX
							''												, ; //X3_CBOXSPA
							''												, ; //X3_CBOXENG
							''																		, ; //X3_PICTVAR
							''																		, ; //X3_WHEN
							''																		, ; //X3_INIBRW
							'003'																	, ; //X3_GRPSXG
							''																		, ; //X3_FOLDER
							''																		} ) //X3_PYME
							
						

SX3->(MsSeek("BAV"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAV"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"BAV"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAV_FILIAL" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						nFilial           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Filial",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Filial do Sistema",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şA",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"033",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAV"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAV_TPBENE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo Benefic",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo do Beneficiario",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('1234')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=BE-Benef.Exp.;2=ENB-Exp.N.Benef.;3=BNE-Ben.N.Exp.;4=PS-Pr.Servicos",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAV"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAV_MODCOB" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Mod.Cobranca",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Modalidade de Cobrança",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('12')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=PP/CO;2=Demais",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAV"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAV_REGPLN" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Pln.Regulam?",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Plano Regulamentado?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('01')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"0=Não;1=Sim",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAV"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAV_TPPLN" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo Plano?",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo de Plano?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('123')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=Individual/familiar;2=Coletivo Empresarial;3=Coletivo Adesao",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAV"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAV_PATROC" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Patrocínio?",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Plano com Patrocinio?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('01')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"0=Não;1=Sim",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAV"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAV_SEGMEN" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						3           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Segmentacao",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Segmentacao do Plano?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"PlsZero() .and. ExistCpo('BI6',M->BAV_SEGMEN,1)",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"B52PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAV"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAV_DESSEG" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Segmen",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Descrição da Segmentacao",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',POSICIONE('BI6',1,XFILIAL('BI6')+BAV->BAV_SEGMEN,'BI6_DESCRI'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('BI6',1,xFilial('BI6')+BAV->BAV_SEGMEN,'BI6_DESCRI')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAV"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAV_CODPLA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						4           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cód Plano",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Código do Plano",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"BI7PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME
                 

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAV"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAV_CONTA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cta Deb Ger",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cta Deb na geracao",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAV"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAV_DESCTA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BAV->BAV_CONTA,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BAV->BAV_CONTA,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME
						
						
cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAV"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAV_CTAENC" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cta Deb Canc",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Conta Cancelamento",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME						

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAV"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAV_DESENC" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BAV->BAV_CTAENC,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BAV->BAV_CTAENC,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME
						

SX3->(MsSeek("BAZ"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAZ"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_FILIAL" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						nFilial           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Filial",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Filial do Sistema",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şA",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"033",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_TPBENE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo Benefic",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo do Beneficiario",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('1234')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=BE-Benef.Exp.;2=ENB-Exp.N.Benef.;3=BNE-Ben.N.Exp.;4=PS-Pr.Servicos",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_TPFATU" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo Faturam",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo do Faturamento",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('12345')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=Custo Operacional;2=Mensalidade PP;3=Mensalidade CO;4=Compra de Procedimento;5=Co-Participacao",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_TPUNIM" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cód Grp Ct",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cód Grp Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Vazio() .or. ExistCpo('SX5','YR'+M->BAZ_TPUNIM)",;  //X3_VALID
						"€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"YR",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"!M->BAZ_TPFATU$'23'",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_DESUNM" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						30           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc Grp Ct",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Descrição Grp Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI, '',POSICIONE('SX5',1,xFilial('SX5')+'YR'+BAZ->BAZ_TPUNIM,'X5_DESCRI'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"POSICIONE('SX5',1,xFilial('SX5')+'YR'+BAZ->BAZ_TPUNIM,'X5_DESCRI')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_TPATO" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo de Ato",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo de Ato",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('012')",;  //X3_VALID
						"€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=Ato Coop Princip;0=Ato Coop Auxiliar;2=Ato Nao Coop",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_REGPLN" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Pln.Regulam?",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Plano Regulamentado?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('01')",;  //X3_VALID
						"€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"0=Não;1=Sim",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_TPPLN" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo Plano?",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo de Plano?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('123')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=Individual/familiar;2=Coletivo Empresarial;3=Coletivo Adesao",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_PATROC" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Patrocínio?",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Plano com Patrocinio?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('01')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"0=Não;1=Sim",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_SEGMEN" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						3           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Segmentacao",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Segmentacao do Plano?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"PlsZero() .and. ExistCpo('BI6',M->BAZ_SEGMEN,1)",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"B52PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_DESSEG" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Segmen",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Descrição da Segmentacao",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',POSICIONE('BI6',1,XFILIAL('BI6')+BAZ->BAZ_SEGMEN,'BI6_DESCRI'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('BI6',1,xFilial('BI6')+BAZ->BAZ_SEGMEN,'BI6_DESCRI')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_GRUOPE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Grupo Operad",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Grupo de Operadora",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('BA2') .OR. VAZIO()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"BA2PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_DESGRP" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.GrpOpe",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Descrição Grupo Operadora",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',POSICIONE('BA2',1,XFILIAL('BA2')+BAZ->BAZ_GRUOPE,'BA2_DESCRI'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"IIF(INCLUI,'',POSICIONE('BA2',1,XFILIAL('BA2')+BAZ->BAZ_GRUOPE,'BA2_DESCRI'))",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_CODPLA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						4           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cód Plano",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Código do Plano",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"BI7PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_CTADB1" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Ct.Db.MesFat",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cta Deb Mes Fat",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"2",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_DCTDB1" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CTADB1,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CTADB1,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"2",;              //X3_FOLDER
						" "})              //X3_PYME
						
cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_CANDB1" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Can.Db.MesFa",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Can Deb Mes Fat",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"2",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_DCNDB1" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CANDB1,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CANDB1,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"2",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_CTADB2" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Ct.Db.MesPos",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cta Deb Mes Pos",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"2",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_DCTDB2" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CTADB2,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CTADB2,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"2",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_CANDB2" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Can.Db.MesPo",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Can Deb Mes Pos",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"2",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_DCNDB2" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CANDB2,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CANDB2,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"2",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_CTACR1" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Ct.Cr.MesFat",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cta Crd Mes Fat",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"3",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_DCTCR1" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CTACR1,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CTACR1,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"3",;              //X3_FOLDER
						" "})              //X3_PYME
						
cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_CANCR1" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Can.Cr.MesFa",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Can Crd Mes Fat",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"3",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_DCNCR1" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CANCR1,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CANCR1,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"3",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_CTACR2" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Ct.Cr.MesPos",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cta Crd Mes Pos",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"3",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_DCTCR2" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CTACR2,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CTACR2,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"3",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_CANCR2" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Can.Cr.MesPo",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Can Crd Mes Pos",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"3",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAZ_DCNCR2" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CANCR2,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BAZ->BAZ_CANCR2,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"3",;              //X3_FOLDER
						" "})              //X3_PYME


SX3->(MsSeek("BB5"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BB5"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"BB5"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB5_FILIAL" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						nFilial           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Filial",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Filial do Sistema",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şA",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"033",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB5"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB5_CODLAN" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						03           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cód Lancto",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Código Lancamento",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('BBB')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"BBBPLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB5"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB5_DESLAN" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Lancto",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Lancamento",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIf(INCLUI,'',Posicione('BBB',1,xFilial('BBB')+BB5->BB5_CODLAN,'BBB_DESCRI'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('BBB',1,xFilial('BBB')+BB5->BB5_CODLAN,'BBB_DESCRI')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB5"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB5_TIPPRE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						3           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Classe RDA",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Classe do Prestador",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('BAG')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"B42PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB5"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB5_DESPRE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.RDA",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Prestador",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIf(INCLUI,'',Posicione('BAG',1,xFilial('BAG')+BB5->BB5_TIPPRE,'BAG_DESCRI'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('BAG',1,xFilial('BAG')+BB5->BB5_TIPPRE,'BAG_DESCRI')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB5"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB5_COPCRE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tp Prestador",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo do Prestador",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('1234')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=Cooperado;2=Credenciado;3=Funcionario;4=Nao cooperado",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB5"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB5_CONREG" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						10           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"No.Con.Reg.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Num.Cons.Regional",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB5"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB5_CCRED" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cta Cont Cre",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB5"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB5_DCCRED" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BB5->BB5_CCRED,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BB5->BB5_CCRED,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB5"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB5_CDEB" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cta Cont Deb",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB5"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB5_DCDEB" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BB5->BB5_CDEB,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BB5->BB5_CDEB,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME



SX3->(MsSeek("B0H"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B0H"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"B0H"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B0H_FILIAL" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						nFilial           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Filial",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Filial do Sistema",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şA",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"033",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"B0H"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B0H_TPBENE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo Benefic",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo do Beneficiario",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('1234')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=BE-Benef.Exp.;2=ENB-Exp.N.Benef.;3=BNE-Ben.N.Exp.;4=PS-Pr.Servicos",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"B0H"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B0H_TIPPRE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						3           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Classe RDA",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Classe do Prestador",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('BAG')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"B42PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"B0H"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B0H_DESPRE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Des.Cl.Rda",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Cl.Prestador",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIf(INCLUI,'',Posicione('BAG',1,xFilial('BAG')+B0H->B0H_TIPPRE,'BAG_DESCRI'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('BAG',1,xFilial('BAG')+B0H->B0H_TIPPRE,'BAG_DESCRI')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"B0H"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B0H_TPPRES" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo Prestad",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo de Prestador",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('0123456') .and. NaoVazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"0=Nulo;1=Proprio/Assal.;2=Cooperados;3=Nao Cooperados;4=Rede Propria;5=Rede Conven.;6=Intercambio                               ",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"B0H"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B0H_GRUOPE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Grupo Operad",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Grupo de Operadora",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('BA2') .OR. VAZIO()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"BA2PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"B0H"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B0H_DESGRP" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.GrpOpe",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Descrição Grupo Operadora",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',POSICIONE('BA2',1,XFILIAL('BA2')+B0H->B0H_GRUOPE,'BA2_DESCRI'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"IIF(INCLUI,'',POSICIONE('BA2',1,XFILIAL('BA2')+B0H->B0H_GRUOPE,'BA2_DESCRI'))",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"B0H"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B0H_CONTA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Conta Contab",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"B0H"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B0H_DESCTA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+B0H->B0H_CONTA,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+B0H->B0H_CONTA,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem:= Soma1(cOrdem)

AADD(aSX3,{;
						"B0H"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B0H_CODPRO" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						4           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cod Produto",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Codigo do Produto",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('BI3',PlsIntPad()+M->B0H_CODPRO,1).OR.VAZIO()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"BI7PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


/*SX3->(MsSeek("BBH"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BBH"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
*/	
cOrdem:= '01'
//EndIf

AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_FILIAL" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						nFilial           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Filial",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Filial do Sistema",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"YR",;               //X3_F3
						0,;                     //X3_NIVEL
						"şA",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"033",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_TPBENE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo Benefic",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo do Beneficiario",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('1234')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=BE-Benef.Exp.;2=ENB-Exp.N.Benef.;3=BNE-Ben.N.Exp.;4=PS-Pr.Servicos",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_TPUNIM" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cód Grp Ct",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cód Grp Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Vazio() .or. ExistCpo('SX5','YR'+M->BBH_TPUNIM)",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"YR",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_DESUNM" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						30           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc Grp Ct",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Descrição Grp Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"IIF(INCLUI, '',POSICIONE('SX5',1,xFilial('SX5')+'YR'+BBH->BBH_TPUNIM,'X5_DESCRI'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"POSICIONE('SX5',1,xFilial('SX5')+'YR'+BBH->BBH_TPUNIM,'X5_DESCRI')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_TPPRES" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo Prestad",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo de Prestador",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('0123456') .and. NaoVazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"0=Nulo;1=Proprio/Assal.;2=Cooperados;3=Nao Cooperados;4=Rede Propria;5=Rede Conven.;6=Intercambio                               ",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_MODCOB" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Mod.Cobranca",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Modalidade de Cobrança",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('12')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=PP/CO;2=Demais",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_TPATO" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo de Ato",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo de Ato",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('012')",;  //X3_VALID
						"€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=Ato Coop Princip;0=Ato Coop Auxiliar;2=Ato Nao Coop",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_REGPLN" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Pln.Regulam?",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Plano Regulamentado?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('01')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"0=Não;1=Sim",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_TPPLN" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo Plano?",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo de Plano?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('123')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=Individual/familiar;2=Coletivo Empresarial;3=Coletivo Adesao",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_PATROC" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Patrocínio?",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Plano com Patrocinio?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Pertence('01')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"€",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"0=Não;1=Sim",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_SEGMEN" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						3           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Segmentacao",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Segmentacao do Plano?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"PlsZero() .and. ExistCpo('BI6',M->BBH_SEGMEN,1)",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"B52PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_DESSEG" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Segmen",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Descrição da Segmentacao",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',POSICIONE('BI6',1,XFILIAL('BI6')+BBH->BBH_SEGMEN,'BI6_DESCRI'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('BI6',1,xFilial('BI6')+BBH->BBH_SEGMEN,'BI6_DESCRI')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_CODPRO" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						4           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cod Produto",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Codigo do Produto",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('BI3',PlsIntPad()+M->BBH_CODPRO,1).OR.VAZIO()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"BI7PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_GRUOPE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Grupo Operad",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Grupo de Operadora",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('BA2') .OR. VAZIO()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"BA2PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_DESGRP" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.GrpOpe",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Descrição Grupo Operadora",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',POSICIONE('BA2',1,XFILIAL('BA2')+BBH->BBH_GRUOPE,'BA2_DESCRI'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"IIF(INCLUI,'',POSICIONE('BA2',1,XFILIAL('BA2')+BBH->BBH_GRUOPE,'BA2_DESCRI'))",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME




cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_CONTA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Conta Contab",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_DESCTA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BBH->BBH_CONTA,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BBH->BBH_CONTA,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_CGLOSA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cta Ctb Glos",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cta Contabil Glosa",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_DESGLO" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BBH->BBH_CGLOSA,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BBH->BBH_CGLOSA,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_CCOCRD" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cta CoPar Cr",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cta Ctb Co-Part Cred",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_DESCOC" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BBH->BBH_CCOCRD,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BBH->BBH_CCOCRD,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_CCODEB" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cta CoPar Db",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cta Ctb Co-Part Debito",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_DESCOD" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BBH->BBH_CCODEB,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BBH->BBH_CCODEB,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_CREEMB" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Conta Reemb",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cta Ctb Reembolso",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_DREEMB" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BBH->BBH_CREEMB,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BBH->BBH_CREEMB,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_CGLREE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cta Glo Reem",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cta Glosa Reembolso",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						"S",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BBH"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBH_DGLREE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BBH->BBH_CGLREE,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BBH->BBH_CGLREE,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME


If SX3->(dbSeek("BAD",.F.))
	While !SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAD"
		RecLock('SX3',.F.)
		SX3->(dbDelete())
		SX3->(msUnlock())
		SX3->(dbSkip())
	EndDo
EndIf
cOrdem:= '01'
AADD(aSX3,{;
						"BAD"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAD_FILIAL" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						nFilial           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Filial",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Filial do Sistema",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şA",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"033",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAD"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAD_DATA" ,;      //X3_CAMPO
						"D"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Data",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Data",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@D                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAD"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAD_HORA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						10           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Hora",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Hora",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAD"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAD_LOG" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						254           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Log",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Log",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BAD"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BAD_LOG1" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						254           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Log",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Log",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME

If SX3->(dbSeek("BB1",.F.))
	While !SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BB1"
		RecLock('SX3',.F.)
		SX3->(dbDelete())
		SX3->(msUnlock())
		SX3->(dbSkip())
	EndDo
EndIf
cOrdem:= '01'
AADD(aSX3,{;
						"BB1"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB1_FILIAL" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						nFilial           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Filial",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Filial do Sistema",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şA",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"033",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB1"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB1_DATA" ,;      //X3_CAMPO
						"D"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Data",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Data",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@D                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB1"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB1_HORA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						10           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Hora",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Hora",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB1"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB1_LOG" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						254           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Log",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Log",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BB1"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BB1_LOG1" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						254           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Log",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Log",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME


SX3->(MsSeek("BMK"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BMK"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"BMK"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BMK_FILIAL" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						nFilial           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Filial",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Filial do Sistema",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şA",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;                 //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"033",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BMK"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BMK_RELBMO" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						15           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Rel. BMO",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Relação BMO",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BMK"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BMK_CODSEQ" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cód.Seq",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cód.Sequência",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BMK"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BMK_CODTIP" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						3           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cód.Tipo",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cód.Tipo Lancto",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BMK"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BMK_TIPPF" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cód.Tipo PF",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cód.Tipo PF",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME


cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BMK"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BMK_ATOCOO" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo Ato",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cód.Tipo Ato",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BMK"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BMK_VALOR" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						17           ,;     //X3_TAMANHO
						2           ,;        //X3_DECIMAL
						"Valor Partic",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Valor Particpação",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@E 99,999,999,999,999.99",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME

SX3->(MsSeek("BT6"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BT6"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"BT6"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BT6_CONTA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cód.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Conta Contábil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"ExistCpo('CT1').or.Vazio()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"CT1",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"003",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(cOrdem,2)
AADD(aSX3,{;
						"BT6"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BT6_DESCCT" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						60           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc.Conta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Desc.Conta Contabil",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"IIF(INCLUI,'',Posicione('CT1',1,xFilial('CT1')+BT6->BT6_CONTA,'CT1_DESC01'))",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						"",;                   //X3_CHECK
						"",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"V",;                  //X3_CONTEXT
						"",;                  //X3_OBRIGAT
						"",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						"",;                //X3_PICTVAR
						"",;                //X3_WHEN
						"Posicione('CT1',1,xFilial('CT1')+BT6->BT6_CONTA,'CT1_DESC01')",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						" "})              //X3_PYME
						



// Arquivo BMO
//X3_ARQUIVO, X3_ORDEM, X3_CAMPO, X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO, X3_TITSPA, X3_TITENG, X3_DESCRIC, X3_DESCSPA, X3_DESCENG, X3_PICTURE, X3_VALID, X3_USADO, X3_RELACAO, X3_F3, X3_NIVEL, X3_RESERV, X3_CHECK, X3_TRIGGER, X3_PROPRI, X3_BROWSE, X3_VISUAL, X3_CONTEXT, X3_OBRIGAT, X3_VLDUSER, X3_CBOX, X3_CBOXSPA, X3_CBOXENG, X3_PICTVAR, X3_WHEN, X3_INIBRW, X3_GRPSXG, X3_FOLDER, X3_PYME
aAdd( aSX3, {"BMO","01","BMO_FILIAL","C",nFilial,0,"Filial","Sucursal","Branch","Filial","Sucursal","Branch","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","","","","","","","","","","","","","",""})
aAdd( aSX3, {"BMO","02","BMO_CODOPE","C",4,0,"Operadora","Operadora","Operator","Operadora","Operadora","Operator","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","","","","","","","","","","","","","5",""})
aAdd( aSX3, {"BMO","03","BMO_CODLDP","C",4,0,"Cd Local Dig","Cd.Lugar Dig","Typ.Loc.Code","Codigo Local Digitacao","Codigo Lugar Digitacion","Typing location code","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","","","","","","","","","","","","","5",""})
aAdd( aSX3, {"BMO","04","BMO_CODPEG","C",8,0,"Codigo PEG","Cd.PEG","PEG code","Codigo PEG","Codigo PEG","PEG code","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","","","","","","","","","","","","","5",""})
aAdd( aSX3, {"BMO","05","BMO_NUMERO","C",8,0,"Numero","Numero","Number","Numero da Movimentacao","Numero del Movimiento","Movement number","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","S","","","","","","","","","","","","5",""})
aAdd( aSX3, {"BMO","06","BMO_SEQUEN","C",3,0,"Evento","Evento","Event","Evento","Evento","Event","@!","","€€€€€€€€€€€€€€ ","PLSA720IPD()","",0,"şÀ","","","","","V","","","","","","","","","","","5",""})
aAdd( aSX3, {"BMO","07","BMO_CODPAD","C",2,0,"Cd Tp Tabela","Cd.Tp.Tabla","TableTpCode","Cod Tipo Tabela","Cod Tipo Tabla","Table type code","@!","ExistCpo('BR4',M->BD6_CODPAD)","€€€€€€€€€€€€€€ ","GETMV('MV_PLSTBPD')","B41PLS",0,"€","","","","","","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","08","BMO_CODPRO","C",16,0,"Cod. Proc.","Cd.Proc.","Proced. code","Cod Proc.","Cod Proc.","Procedure code","@!","PLSMUDCOD('BD6') .AND. PLSA720VPR() .And.PLSA720GAT().And.PLSGATNIV(M->BD6_CODPAD,M->BD6_CODPRO,'BD6')","€€€€€€€€€€€€€€ ","","BBIPLS",0,"€","","S","","","","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","17","BMO_OPEUSR","C",4,0,"Oper. Usr.","Oper. Usr.","User oper.","Oper. Usr.","Oper. Usr.","User operator","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","","","","","","","","","","","","3",""})
aAdd( aSX3, {"BMO","19","BMO_CODEMP","C",4,0,"Empresa","Empresa","Company","Empresa","Empresa","Company","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","","","","","","","","","","","","","3",""})
aAdd( aSX3, {"BMO","20","BMO_MATRIC","C",6,0,"Matricula","Matricula","Registration","matricula","matricula","Registration","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","","","","","","","","","","","","","3",""})
aAdd( aSX3, {"BMO","21","BMO_TIPREG","C",2,0,"Tipo Reg.","Tipo Reg.","Record Type","Tipo Registro","Tipo Registro","Record Type","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","","","","","","","","","","","","","3",""})
aAdd( aSX3, {"BMO","22","BMO_CONEMP","C",12,0,"Cont Empresa","Cont Empresa","Comp.Cntrct.","Cont Empresa","Cont Empresa","Company contract","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","","","","","","","","","","","","3",""})
aAdd( aSX3, {"BMO","23","BMO_FASE","C",1,0,"Fase","Fase","Stage","Status","Estatus","Status","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","","V","","","","1=Digitacao;2=Conferencia;3=Pronta;4=Faturada","1=Digitacion;2=Verificacion;3=Lista;4=Facturada","1=Typing;2=Check;3=Ready;4=Billed","","","","","5",""})
aAdd( aSX3, {"BMO","24","BMO_SITUAC","C",1,0,"Situacao","Situacion","Status","Situacao","Situacion","Status","@!","","€€€€€€€€€€€€€€€","'1'","",0,"€€","","","","","V","","","","1=Ativo;2=Cancelado;3=Bloqueado","1=Activo;2=Anulado;3=Bloqueado","1=Active;2=Cancelled;3=Blocked","","","","","5",""})
aAdd( aSX3, {"BMO","25","BMO_MESPAG","C",2,0,"Mes Pagto","Mes Pago","PaymentMonth","Mes Pagto","Mes de Pago","Payment month","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","S","V","","","","","","","","","","","5",""})
aAdd( aSX3, {"BMO","26","BMO_ANOPAG","C",4,0,"Ano Pagto","Ano Pago","Payment year","Ano Pagto","Ano de Pago","Payment year","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","S","V","","","","","","","","","","","5",""})
aAdd( aSX3, {"BMO","27","BMO_OPERDA","C",4,0,"Oper RDA","Oper. RDA","RDA Operator","Operadora RDA","Operadora RDA","RDA operator","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","","","","","","","","","","","","","2",""})
aAdd( aSX3, {"BMO","28","BMO_CODRDA","C",6,0,"Codigo RDA","Codigo RDA","RDA code","Codigo RDA","Codigo RDA","RDA code","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","","","","","","","","","","","","","2",""})
aAdd( aSX3, {"BMO","31","BMO_DIGITO","C",1,0,"Digito","Digito","Digit","Digito","Digito","Digit","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","3",""})
aAdd( aSX3, {"BMO","32","BMO_VERCON","C",3,0,"Versao Contr","Version Cont","Contr. Vers.","Versao Contrato","Version Contrato","Contract version","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","3",""})
aAdd( aSX3, {"BMO","33","BMO_SUBCON","C",9,0,"SubContrato","Subcontrato","Sub-contract","Subcontrato","Subcontrato","Sub-contract","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","3",""})
aAdd( aSX3, {"BMO","34","BMO_VERSUB","C",3,0,"Versao SubCo","Version Sub.","Sb-cntr.Vrsn","Versao SubContrato","Version Subcontrato","Sub-contract version","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","3",""})
aAdd( aSX3, {"BMO","35","BMO_TIPGUI","C",2,0,"Tipo de Guia","Tp. Formular","Form type","Tipo de Guia","Tipo de Formulario","Form type","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","","","","","","","","","","","","","5",""})
aAdd( aSX3, {"BMO","36","BMO_MATANT","C",17,0,"Matr Antiga","Matr.Antigua","Old reg.","Matricula Antiga","Matricula Antigua","Old registration","@!","","€€€€€€€€€€€€€€€","","",0,"€€","","","","","V","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","37","BMO_CODPLA","C",4,0,"Cod Produto","Cd.Producto","Product Code","Codigo Produto","Codigo Producto","Product Code","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","3",""})
aAdd( aSX3, {"BMO","39","BMO_ORIMOV","C",1,0,"Origem Movto","Origen Movt.","Movem.Origin","Origem do Movimento","Origen del Movimiento","Movement origin","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","1=Guias de Consultas/Servicos;2=Guia de Internacao;3=Outros","1=Formulario de Consultas/Servicios;2=Formulario de Internacion;3=Otros","1=Attendance/Services Form;2=Hospitalization Form;3=Other","","","","","5",""})
aAdd( aSX3, {"BMO","40","BMO_MODCOB","C",1,0,"Mod.Cobranca","Mod.Cobranza","Collect.Mode","Modalidade de Cobranca","Modalidad de Cobranza","Collection mode","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","1=Pre-Pagamento;2=Demais Modalidades;9=Nao Definida","1=Pago Previo;2=Demas Modalidades;9=No Definida","1=Pre-paid;2=Other modes;9=Not defined","","","","","3",""})
aAdd( aSX3, {"BMO","41","BMO_GUIACO","C",1,0,"Guia Comp.","Guia Comp.","Form bought","Guia Comprada?","¿Guia Comprada?","Form bought","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","","","","","1=Sim;0=Nao","1=Si;0=No","1=Yes;0=No","","","","","1",""})
aAdd( aSX3, {"BMO","43","BMO_OPEORI","C",4,0,"Oper.Origem","Oper. Origen","Origin Oper.","Operadora","Operadora","Operator","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","3",""})
aAdd( aSX3, {"BMO","44","BMO_CODATO","C",1,0,"Cod.Ato.Med.","Cd.Acto.Med.","Med.Deed.Cd.","Codigo do Ato Profissional","Codigo del acto Profissional","Medical deed code","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","","","","","1=Ato Cooperativo Principal;2=Ato Cooperativo Acessorio;3=Ato Nao Cooperativo","1=Acto Cooperativo Principal;2=Acto Cooperativo Adicional;3=Acto No Cooperativo","1=Main cooperative deed;2=Accessory cooperative deed;3=Non-cooperative deed","","","","","1",""})
aAdd( aSX3, {"BMO","45","BMO_BLOPAG","C",1,0,"Bloq.Pagto?","¿Bloq.Pago?","Block pymnt.","Bloqueia Pagamento?","¿Bloquea Pago?","Block payment","@!","PLSA720BPG()","€€€€€€€€€€€€€€ ","'0'","",0,"şÀ","","S","","N","","","","","1=Sim;0=Nao","1=Si;0=No","1=Yes;0=No","","","","","1",""})
aAdd( aSX3, {"BMO","46","BMO_OPEFAT","C",4,0,"Oper. Fatura","Oper. Fact.","Inv.Operator","Operadora da Fatura","Operadora de la Factura","Invoice operator","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","S","","","","","","","","","","","","5",""})
aAdd( aSX3, {"BMO","47","BMO_NUMFAT","C",12,0,"Num. Fatura","Num.Factura","Inv. number","Numero da Fatura","Numero de la Factura","Invoice number","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","S","","","","","","","","","","","","5",""})
aAdd( aSX3, {"BMO","48","BMO_STAFAT","C",1,0,"Status Fat.","Estatus Fact","Inv. status","Status da fatura de Cobr.","Estatus de Factura de Cob","Collect. invoice status","@!","","€€€€€€€€€€€€€€ ","'1'","",0,"şÀ","","","","S","","","","","1=Aberto;0=Faturado","1=Abierto;0=Facturado","1=Sent;2=Received","","","","","5",""})
aAdd( aSX3, {"BMO","49","BMO_NUMSE1","C",13,0,"Num.Tit.Fat.","Num.Tit.Fact","Num.Bil.Tit.","Numero Tit. Rec. Cobranca","Numero Tit.Rec.Cobranza","Tit.Number Charge Rec.","@!","","€€€€€€€€€€€€€€ ","","",0,"úÀ","","","","S","","","","","","","","","","","","5",""})
aAdd( aSX3, {"BMO","50","BMO_LA","C",1,0,"Flag CTB","Ident.Asient","Entry ident.","Flag CTB","Identificador de LA","Entry identifier","@!","","€€€€„€€€€€€€€€€","","",0,"‚À","","","","N","","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","51","BMO_RELBMK","C",15,0,"Relacao BMK","Relacao BMK","Relacao BMK","Relacao BMK","Relacao BMK","Relacao BMK","@!","","€€€€€€€€€€€€€€ ","","",1,"şÀ","","","S","S","V","R","","","","","","","","","","1","N"})
aAdd( aSX3, {"BMO","52","BMO_PREFIX","C",3,0,"Prefixo","Prefixo","Prefix","Prefixo","Prefixo","Prefixo","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","R","","","","","","","","","","1","N"})
aAdd( aSX3, {"BMO","53","BMO_NUMTIT","C",9,0,"Titulo","Titulo","Titulo","Titulo","Titulo","Titulo","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","R","","","","","","","","","","1","N"})
aAdd( aSX3, {"BMO","54","BMO_PARCEL","C",1,0,"Parcela","Parcela","Parcela","Parcela","Parcela","Parcela","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","R","","","","","","","","","","1","N"})
aAdd( aSX3, {"BMO","55","BMO_TIPTIT","C",3,0,"Tipo Titulo","Tipo Titulo","Tipo Titulo","Tipo Titulo","Tipo Titulo","Tipo Titulo","@!","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","R","","","","","","","","","","1","N"})

aAdd( aSX3, {"BMO","09","BMO_VLRGLO","N",17,2,"Valor Glosas","Vlr.Glosas","Disallow.Amn","Valor Glosas","Valor Glosas","Disallowance amount","@E 999,999,999.9999","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","10","BMO_VLRPAG","N",17,2,"Valor Pagto","Vlr.Pago","Pymnt.Amount","Valor PAGTO","Valor PAGO","PAYMENT amount","@E 999,999,999.9999","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","N","V","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","11","BMO_VLTXPG","N",17,2,"Vlr. Tax. Pg","Vlr.Tasa Pg.","Val.Tax Py.","Valor Taxa Adm. Pagto","Valor Tasa Adm. Pago","Value Adm. Tax. Payt","@E 999,999,999.9999","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","12","BMO_VLRBPF","N",17,2,"Vlr Base PF","Vlr.Base PF","FP baseAmnt.","Valor Base PF","Valor Base PF","Financ. partic. base amnt","@E 999,999,999.9999","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","13","BMO_VLRPF","N",17,2,"Valor Co-Par","Vlr.Co-Par","Co-part.Amnt","Valor Co-Participacao","Valor Coparticipacion","Co-participation amount","@E 999,999,999.9999","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","14","BMO_PERCOP","N",6,2,"% Co-Part.","% Copart.","Co-Partic. %","% Co-Participacao","% Coparticipacion","Co-participation %","@E 999,999,999.9999","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","15","BMO_VLRTAD","N",17,2,"Vlr.Taxa.Adm","Vlr.Tasa.Adm","Adm.Fee Amnt","Valor Taxa Administracao","Valor Tasa Administracion","Admin. fee amount","@E 999,999,999.9999","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","16","BMO_PERTAD","N",6,2,"% Taxa Adm.","% Tasa Adm.","Admin. fee %","% Taxa Administracao","% Tasa Administracion","Admin. fee %","@E 999,999,999.9999","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","18","BMO_VLRTPF","N",17,2,"Vlr.Total PF","Vlr.Total PF","FPTotalAmnt.","Valor Total PF","Valor Total PF","Financ. partic.total amnt","@E 999,999,999.9999","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","38","BMO_VLPGMA","N",17,2,"Valor Pagto","Valor Pago","Pymnt. Amnt.","Valor Pagamento","Valor Pago","Payment amount","@E 999,999,999.9999","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","42","BMO_VALOR","N",17,2,"Valor Compra","Valor Compra","PurchaseAmnt","Valor da Compra","Valor de la Compra","Purchase amount","@E 999,999,999.9999","","€€€€€€€€€€€€€€ ","If(Inclui,0,BEA->BEA_VALOR)","",0,"şÀ","","","","","V","","","","","","","","","","","1",""})

aAdd( aSX3, {"BMO","29","BMO_DATPRO","D",8,0,"Data Proced.","Fch.Proced.","Proced. Date","Data Procedimento","Fecha Procedimiento","Procedure date","@D","PlMonQtPer(M->BD6_SEQUEN,M->BD6_CODPAD,M->BD6_CODPRO,M->BD6_QTDPRO,.t.,NIL,M->BD6_DATPRO,.t.)","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","","","","","","","","","","","","1",""})
aAdd( aSX3, {"BMO","30","BMO_DATCOB","D",8,0,"Dt Proc. Cob","Fch.Proc.Cob","Coll.Proc.Dt","Data Proced. Cobranca","Fecha Procedim.Cobranza","Collection proccess. date","@D","","€€€€€€€€€€€€€€ ","","",0,"şÀ","","","","","V","","","","","","","","","","","1",""})



//
// Atualizando dicionário
//
//aSort( aSX3,,, { |x,y| x[1]+x[2]+x[3] < y[1]+y[2]+y[3] } )

//oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( 'SX3' )
dbSetOrder( 2 )
cAliasAtu := ''

For nI := 1 To Len( aSX3 )
	
	SX3->( dbSetOrder( 2 ) )
	
	If !SX3->( dbSeek( PadR( aSX3[nI][3], nTamSeek ) ) )
		
		If !( aSX3[nI][1] $ cAlias )
			cAlias += aSX3[nI][1] + '/'
			aAdd( aArqUpd, aSX3[nI][1] )
		EndIf
		
		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][1] <> cAliasAtu )
			cSeqAtu   := '00'
			cAliasAtu := aSX3[nI][1]
			
			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + 'ZZ', .T. ) )
			dbSkip( -1 )
			
			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := X3_ORDEM
			EndIf
		EndIf
		
		cSeqAtu := Soma1( cSeqAtu )
		
		RecLock( 'SX3', .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == 2    // Ordem
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )
				
			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
				
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		
		cTexto += 'Criado o campo ' + aSX3[nI][3] + CRLF
		
	Else
		
		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )
			
			//
			// Se o campo estiver diferente da estrutura
			//
			If aEstrut[nJ] == SX3->( FieldName( nJ ) ) .AND. ;
				PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), ' ', '' ), 250 ) <> ;
				PadR( StrTran( AllToChar( aSX3[nI][nJ] )           , ' ', '' ), 250 ) .AND. ;
				AllTrim( SX3->( FieldName( nJ ) ) ) <> 'X3_ORDEM' .AND. aSX3[nI][nJ] <> NIL			//AllTrim( AllToChar( aSX3[nI][nJ]) ) # ''
				
				If lChumbs
						cTexto += 'Alterado o campo ' + aSX3[nI][3] + CRLF
						cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + ' de [' + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF
						cTexto += '            para [' + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF
						
						RecLock( 'SX3', .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
						dbCommit()
						MsUnLock()		
				
				Else
					If ApMsgNoYes( 'O campo ' + aSX3[nI][3] + ' está com o ' + SX3->( FieldName( nJ ) ) + ;
						' com o conteúdo' + CRLF + ;
						'[' + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
						'que será substituido pelo NOVO conteúdo' + CRLF + ;
						'[' + RTrim( AllToChar( aSX3[nI][nJ] ) ) + ']' + CRLF + ;
						'Deseja substituir ? ', 'Confirmar substituição de conteúdo' )
						
						cTexto += 'Alterado o campo ' + aSX3[nI][3] + CRLF
						cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + ' de [' + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF
						cTexto += '            para [' + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF
						
						RecLock( 'SX3', .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
						dbCommit()
						MsUnLock()
						
					EndIf
				EndIf
				If !( aSX3[nI][1] $ cAlias )
					cAlias += aSX3[nI][1] + '/'
					aAdd( aArqUpd, aSX3[nI][1] )
				EndIf						
							
			EndIf			

		Next
		
	EndIf
	
	//oProcess:IncRegua2( 'Atualizando Campos de Tabelas (SX3)...' )
	
Next nI

cTexto += CRLF + 'Final da Atualizacao do SX3' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSIX º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSIX                                                   ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSIX()
Local cTexto    := 'Inicio da Atualizacao do SIX' + CRLF + CRLF
Local lDelInd   := .F.
Local aSIX      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local lAlt      := .F.

aEstrut := { 'INDICE' , 'ORDEM' , 'CHAVE', 'DESCRICAO', 'DESCSPA'  , ;
'DESCENG', 'PROPRI', 'F3'   , 'NICKNAME' , 'SHOWPESQ' }

aAdd( aSIX, { ;
				'BD6'																	, ; //INDICE
				'M'																		, ; //ORDEM
				'BD6_FILIAL+BD6_STAFAT+BD6_OPEFAT+BD6_NUMFAT+BD6_PREFIX+BD6_NUMTIT+BD6_PARCEL+BD6_TIPTIT+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG', ; //CHAVE
				'Status Fat+Operadora+Lote Fat+Título+Beneficiário'														, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				'BD6CONT'																, ; //NICKNAME
				'S'																		} ) //SHOWPESQ


aAdd( aSIX, { ;
				'BBH'																	, ; //INDICE
				'1'																		, ; //ORDEM
				'BBH_FILIAL+BBH_TPBENE+BBH_TPUNIM+BBH_TPPRES+BBH_MODCOB+BBH_TPATO+BBH_REGPLN+BBH_TPPLN+BBH_PATROC+BBH_SEGMEN+BBH_CODPRO+BBH_GRUOPE', ; //CHAVE
				'Benef+Tp.Proc+TpPrest+Mod.Cob+TpAto+Regulam+TpPln+Patroc+Segmento+Produto+Grp.Oper'												, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																, ; //NICKNAME
				'S'																		} ) //SHOWPESQ


aAdd( aSIX, { ;
				'B0H'																	, ; //INDICE
				'1'																		, ; //ORDEM
				'B0H_FILIAL+B0H_TPBENE+B0H_TIPPRE+B0H_TPPRES+B0H_CODPRO+B0H_GRUOPE', ; //CHAVE
				'Tp.Beneficia+Classe RDA+Tp.Prestador+Grupo Operad'														, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																, ; //NICKNAME
				'S'																		} ) //SHOWPESQ



aAdd( aSIX, { ;
				'BB5'																	, ; //INDICE
				'1'																		, ; //ORDEM
				'BB5_FILIAL+BB5_CODLAN+BB5_TIPPRE+BB5_COPCRE+BB5_CONREG', ; //CHAVE
				'Cod.Lancto+Classe RDA+Tp Prestador'														, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																, ; //NICKNAME
				'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
				'BAZ'																	, ; //INDICE
				'1'																		, ; //ORDEM
				'BAZ_FILIAL+BAZ_TPBENE+BAZ_TPFATU+BAZ_TPUNIM+BAZ_TPATO+BAZ_REGPLN+BAZ_TPPLN+BAZ_PATROC+BAZ_SEGMEN+BAZ_CODPLA+BAZ_GRUOPE', ; //CHAVE
				'Tp Ben+Tp.Fatur+Tp.Prc.Ctb+Tp Ato+Pln.Reg+Tp Plano+Patroc+Segm+GrpOpe'														, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																, ; //NICKNAME
				'S'																		} ) //SHOWPESQ


aAdd( aSIX, { ;
				'BAV'																	, ; //INDICE
				'1'																		, ; //ORDEM
				'BAV_FILIAL+BAV_TPBENE+BAV_MODCOB+BAV_REGPLN+BAV_TPPLN+BAV_PATROC+BAV_SEGMEN+BAV_CODPLA', ; //CHAVE
				'Benef+Mod.Cob+Regulam+TpPln+Patroc+Seg'														, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																, ; //NICKNAME
				'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
				'BMK'																	, ; //INDICE
				'1'																		, ; //ORDEM
				'BMK_FILIAL+BMK_RELBMO+BMK_CODSEQ', ; //CHAVE
				'Relacao BMO + Sequencia'														, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																, ; //NICKNAME
				'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
				'BMO'																	, ; //INDICE
				'1'																		, ; //ORDEM
				'BMO_FILIAL+BMO_STAFAT+BMO_OPEFAT+BMO_NUMFAT+BMO_PREFIX+BMO_NUMTIT+BMO_PARCEL+BMO_TIPTIT+BMO_OPEUSR+BMO_CODEMP+BMO_MATRIC+BMO_TIPREG', ; //CHAVE
				'Status Fat+Lote Fat+Num Titulo+Op.Usu+Grp.Emp.+Matricula'				, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				'BMOCONT'																, ; //NICKNAME
				'S'																		} ) //SHOWPESQ


aAdd( aSIX, { ;
				'BB1'																	, ; //INDICE
				'1'																		, ; //ORDEM
				'BB1_FILIAL+DTOS(BB1_DATA)+BB1_HORA', ; //CHAVE
				'Data+Hora'				, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																, ; //NICKNAME
				'S'																		} ) //SHOWPESQ


aAdd( aSIX, { ;
				'BAD'																	, ; //INDICE
				'1'																		, ; //ORDEM
				'BAD_FILIAL+DTOS(BAD_DATA)+BAD_HORA', ; //CHAVE
				'Data+Hora'				, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																, ; //NICKNAME
				'S'																		} ) //SHOWPESQ

//Criado para melhorar a performece do browse na rotina de atendimento. Filtro sem idx.
aAdd( aSIX, {	'BEA'																	, ; //INDICE
				'N'																		, ; //ORDEM
				'BEA_FILIAL+BEA_TIPO+BEA_ORIGEM', ; //CHAVE
				'Tipo + Origem'				, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																, ; //NICKNAME
				'N'																		} ) //SHOWPESQ


//
// Atualizando dicionário
//
//oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( 'SIX' )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )
	
	lAlt := .F.
	
	// Trata separadamento BD6 e BMO que já podem estar com o índice criado
	If AllTrim(aSIX[nI][1]) $ 'BD6/BMO'
		SIX->( dbSeek( aSIX[nI][1] ))
		While !SIX->(Eof()) .and. SIX->INDICE == aSIX[nI][1]
			If AllTrim(SIX->NICKNAME) == AllTrim(aSIX[nI][1])+'CONT'
				lAlt	:= .T.
				RecLock('SIX', .F.)
				Exit
			EndIf
			SIX->(dbSkip())
		EndDo
		If !lAlt
			RecLock( 'SIX', .T. )
			lDelInd := .F.
			cTexto += 'Índice criado ' + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF
		EndIf
		
	ElseIf !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		RecLock( 'SIX', .T. )
		lDelInd := .F.
		cTexto += 'Índice criado ' + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF
		
	Else
		lAlt := .T.
		RecLock( 'SIX', .F. )
		
	EndIf
	
	If StrTran( Upper( AllTrim( CHAVE )       ), ' ', '') <> ;
		StrTran( Upper( AllTrim( aSIX[nI][3] ) ), ' ', '' )
		aAdd( aArqUpd, aSIX[nI][1] )
		
		If lAlt
			lDelInd := .T.  // Se for alteracao precisa apagar o indice do banco
			cTexto += 'Índice alterado ' + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF
		EndIf
		
		For nJ := 1 To Len( aSIX[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
			EndIf
		Next nJ
		
		If lDelInd
			TcInternal( 60, RetSqlName( aSIX[nI][1] ) + '|' + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] ) // Exclui sem precisar baixar o TOP
		EndIf
		
	EndIf
	
	MsUnLock()
	
	//	oProcess:IncRegua2( 'Atualizando índices...' )
	
Next nI

cTexto += CRLF + 'Final da Atualizacao do SIX' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuHlp º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlp - V.3.0                                           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuHlp()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}
Local cTexto    := 'Inicio da Atualizacao ds Helps de Campos' + CRLF + CRLF


//oProcess:IncRegua2(  'Atualizando Helps de Campos ...' )

//

//
aHlpPor := {'Conta contabil para contabilização'}
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PBSQ_CONTA', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Conta contabil para contabilização' + CRLF

aHlpPor := {'Código do Grupo Contábil'}
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PBF0_TPUNIM', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Código do Grupo Contábil' + CRLF

aHlpPor := {'Tipo de Beneficiario para combinações contábeis'}
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PBI3_TPBEN', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Tipo de Beneficiario para combinações contábeis' + CRLF

aHlpPor := {'Flag para Lancamento de Faturamento'}
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PBM1_LAFAT', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBMN_LAFAT', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Flag para Lancamento de Faturamento' + CRLF

aHlpPor := {'Lancamento de Provisão de Faturamento'}
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PBM1_LAPRO', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBMN_LAPRO', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Lancamento de Provisão de Faturamento' + CRLF


aHlpPor := {'Valor do ato cooperativo principal'}
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PBM1_VLACP', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBMN_VLACP', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Valor do ato cooperativo principal' + CRLF

aHlpPor := {'Valor do ato cooperativo auxiliar'}
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PBM1_VLACA', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBMN_VLACA', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Valor do ato cooperativo auxiliar' + CRLF

aHlpPor := {'Valor do Ato não cooperativo' }
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PBM1_VLANC', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBMN_VLANC', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Valor do Ato não cooperativo' + CRLF

aHlpPor:={}
aadd(aHlpPor ,'Tipo de Beneficiario-')
aadd(aHlpPor ,'de acordo com o campo BI3_TPBENE')
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PBBH_TPBENE', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PB0H_TPBENE', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAZ_TPBENE', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAV_TPBENE', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Tipo de beneficiário' + CRLF

aHlpPor:={}
aadd(aHlpPor ,'Classificação de procedimentos conforme ')
aadd(aHlpPor ,'plano de contas')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_TPUNIM', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAZ_TPUNIM', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Classificação procedimentos' + CRLF

aHlpPor:={}
aadd(aHlpPor ,'Tipo de Prestador ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_TPPRES', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PB0H_TPPRES', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Tipo de Prestador' + CRLF
           
aHlpPor:={}
aadd(aHlpPor ,'Modalidade de cobrança ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_MODCOB', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAV_MODCOB', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Modalidade de cobrança' + CRLF


aHlpPor:={}
aadd(aHlpPor ,'Tipo de Ato : Ato Coop.Principal,  ')
aadd(aHlpPor ,'Ato Coop.Auxiliar ou Ato Não Cooperativo. ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_TPATO ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAZ_TPATO ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Tipo de Ato' + CRLF      
           
aHlpPor:={}
aadd(aHlpPor ,'Plano Regulamentado?      ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_REGPLN ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAV_REGPLN ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAZ_REGPLN ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Plano Regulamentado' + CRLF      

aHlpPor:={}
aadd(aHlpPor ,'Define o Tipo Plano?       ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_TPPLN  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAV_TPPLN  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAZ_TPPLN  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Tipo de Plano' + CRLF      
           
aHlpPor:={}
aadd(aHlpPor ,'Define se o plano tem Patrocinio?       ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_PATROC  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAV_PATROC  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAZ_PATROC  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Patrocinio' + CRLF     

aHlpPor:={}
aadd(aHlpPor ,'Define a segmentação do plano')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_SEGMEN  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAV_SEGMEN  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAZ_SEGMEN  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Segmentação do Plano' + CRLF      
           
aHlpPor:={}
aadd(aHlpPor ,'Define os grupos de operadoras')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_GRUOPE  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PB0H_GRUOPE  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAZ_GRUOPE  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Grupo de Operadora' + CRLF      

aHlpPor:={}
aadd(aHlpPor ,'Conta Contabil para contabilização ')
aadd(aHlpPor ,'dos custos ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_CONTA  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Conta Contabil' + CRLF      
           
aHlpPor:={}
aadd(aHlpPor ,'Codigo do produto saúde ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_CODPRO  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PB0H_CODPRO  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Produto Saude' + CRLF      
                        
aHlpPor:={}
aadd(aHlpPor ,'Conta Contabil para contabilização ')
aadd(aHlpPor ,'de glosas ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_CGLOSA  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Conta Contabil glosas' + CRLF      

aHlpPor:={}
aadd(aHlpPor ,'Conta Contabil a credito para ')
aadd(aHlpPor ,'contabilização de coparticipação')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_CCOCRD  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Conta Contabil coparticipação' + CRLF      
cTexto += CRLF + 'Final da Atualizacao dos Helps de Campos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

aHlpPor:={}
aadd(aHlpPor ,'Conta Contabil a debito para ')
aadd(aHlpPor ,'contabilização de coparticipação')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_CCODEB  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Conta Contabil coparticipação' + CRLF      
cTexto += CRLF + 'Final da Atualizacao dos Helps de Campos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF
           
aHlpPor:={}
aadd(aHlpPor ,'Conta Contabil para ')
aadd(aHlpPor ,'contabilização de reembolso')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_CREEMB  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Conta Contabil reembolso' + CRLF      

aHlpPor:={}
aadd(aHlpPor ,'Conta Contabil para contabilizar')
aadd(aHlpPor ,'glosa de reembolso')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBBH_CGLREE  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Conta Contabil glosa reembolso' + CRLF      


aHlpPor:={}
aadd(aHlpPor ,'Definir Classe do Prestador      ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PB0H_TIPPRE  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Classe do prestador' + CRLF      

aHlpPor:={}
aadd(aHlpPor ,'Definir Classe do Prestador      ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PB0H_TIPPRE  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBB5_TIPPRE  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Classe do prestador' + CRLF      
 
aHlpPor:={}
aadd(aHlpPor ,'Informar a conta contábil')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PB0H_CONTA   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAV_CONTA   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Conta contabil' + CRLF  

           
aHlpPor:={}
aadd(aHlpPor ,'Informar a conta contábil ')
aadd(aHlpPor ,'de cancelamento ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBAV_CTAENC   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Conta contabil cancelamento' + CRLF  

aHlpPor:={}
aadd(aHlpPor ,'Informar o Tipo de Faturamento ')
aadd(aHlpPor ,'1=Custo Operacional;2=Mensalidade PP;')
aadd(aHlpPor ,'3=Mensalidade CO;4=Compra de Procedimento;')
aadd(aHlpPor ,'5=Co-Participacao')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBAZ_TPFATU   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Tipo do Faturamento      ' + CRLF  


aHlpPor:={}
aadd(aHlpPor ,'Informar o Cod. do Plano ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBAZ_CODPLA   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
PutHelp( 'PBAV_CODPLA   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Codigo do Plano      ' + CRLF  

aHlpPor:={}
aadd(aHlpPor ,'Informar a conta contabil a debito')
aadd(aHlpPor ,'para mensalidade do mes')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBAZ_CTADB1   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Cta Deb Mes Fat               ' + CRLF  

 
aHlpPor:={}
aadd(aHlpPor ,'Informar a conta contabil a debito')
aadd(aHlpPor ,'para cancelamento mensalidade do mes ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBAZ_CANDB1   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Can Deb Mes Fat  ' + CRLF  


aHlpPor:={}
aadd(aHlpPor ,'Informar a conta contabil a debito')
aadd(aHlpPor ,'para mensalidade fat antecipados  ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBAZ_CTADB2   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Cta Deb Mes Pos  ' + CRLF  


aHlpPor:={}
aadd(aHlpPor ,'Informar a conta contabil a debito')
aadd(aHlpPor ,'para canc. mensalidade fat. antecipado')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBAZ_CANDB2   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Can Deb Mes Pos  ' + CRLF  


aHlpPor:={}
aadd(aHlpPor ,'Informar a conta contabil a credito')
aadd(aHlpPor ,'para mensalidade do mes  ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBAZ_CTACR1   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Cta Crd Mes Fat ' + CRLF  


aHlpPor:={}
aadd(aHlpPor ,'Informar a conta contabil a credito')
aadd(aHlpPor ,'para canc. mensalidade do mes')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBAZ_CANCR1   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Can Crd Mes Fat            ' + CRLF  


aHlpPor:={}
aadd(aHlpPor ,'Informar a conta contabil a credito')
aadd(aHlpPor ,'para mensalidade fat antecipados  ')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBAZ_CTACR2   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Cta Crd Mes Pos  ' + CRLF  


aHlpPor:={}
aadd(aHlpPor ,'Informar a conta contabil a credito')
aadd(aHlpPor ,'para canc. mensalidade fat. antecipado')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBAZ_CANCR2   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Can Crd Mes Pos  ' + CRLF  


aHlpPor:={}
aadd(aHlpPor ,'Informar o codigo de lançamento')
aadd(aHlpPor ,'debito/credito')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBB5_CODLAN   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Codigo Lancamento         ' + CRLF  


aHlpPor:={}
aadd(aHlpPor ,'Informar o Tipo da Unidade de ')
aadd(aHlpPor ,'Atendimento: 1=Cooperado;2=Cred')
aadd(aHlpPor ,'enciado;3=Funcionario;4=Nao cooperado') 
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBB5_COPCRE   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Tipo Prestador         ' + CRLF  

 
aHlpPor:={}
aadd(aHlpPor ,'Informar o Numero do Conselho ')
aadd(aHlpPor ,'Regional')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBB5_CONREG   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Num.Cons.Regional                 ' + CRLF  


aHlpPor:={}
aadd(aHlpPor ,'Informar a Conta contabil ')
aadd(aHlpPor ,'a credito')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBB5_CCRED    ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Conta contabil Credito                ' + CRLF  

aHlpPor:={}
aadd(aHlpPor ,'Informar a Conta contabil ')
aadd(aHlpPor ,'a debito')
aHlpEng := {}
aHlpSpa := {}
PutHelp( 'PBB5_CDEB      ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Conta contabil debito               ' + CRLF  

    
cTexto += CRLF + 'Final da Atualizacao dos Helps de Campos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF


Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSXB  ³ Autor ³Luciano Aparecido     ³ Data ³25/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PLSAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

SXB->( dbSetorder(01) )
If !SXB->( dbSeek("BZ9PLS") )
			aAdd(aSXB,{	"BZ9PLS",;					// ALIAS
			"1",;						// TIPO
			"01",;						// SEQUENCIA
			"RE",;						// COLUNA
			"Tp Rede Atendimento",;	     	// DESCRICAO
			"",;			// DESCRICAO SPA
			"",;				// DESCRICAL ENG
			"BAU",;						// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BZ9PLS",;					// ALIAS
			"2",;						// TIPO
			"01",;						// SEQUENCIA
			"01",;						// COLUNA
			"Codigo",;    	// DESCRICAO
			"",;	    // DESCRICAO SPA
			"",;			// DESCRICAL ENG
			"PLSTIPPRE(@MV_PAR11)",;						// CONTEUDO
			''})			// CONTEUDO WEB

	aAdd(aSXB,{	"BZ9PLS",;					// ALIAS
			"5",;						// TIPO
			"01",;						// SEQUENCIA
			"01",;						// COLUNA
			"",;    	// DESCRICAO
			"",;	    // DESCRICAO SPA
			"",;			// DESCRICAL ENG
			"xx",;						// CONTEUDO
			''})			// CONTEUDO WEB		
	
Endif

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	RecLock("SXB",.T.)
	
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc("Atualizando consultas padroes...")
Next i

cTexto := "A consulta BZ9PLS foi criada com sucesso..."+CHR(13)+CHR(10)

Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX6 ³ Autor ³ TOTVS Plano de Saude ³ Data ³ 16/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX6                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PlsAtuSX6()

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

cTexto += CRLF + 'Início da Atualizacao do SX6' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

aEstrut := { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}

DbSelectarea("SX6")
SX6->( DbSetOrder(1) )

aAdd(aSX6,{ Space(nFilial),;							// Filial
				"MV_PLCBD7",;					// Var
				"C",;							// Tipo
				"Indica se deve contabilizar guias pela tabela BD7 "  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				"Opções: 1- Sim; 2 -Não=Contabiliza pela BD6."  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"1",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario


aAdd(aSX6,{ Space(nFilial),;							// Filial
				"MV_PLCT01",;					// Var
				"C",;							// Tipo
				"Classe de procedimentos para consulta"  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'000001'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario


/*
aAdd(aSX6,{ Space(nFilial),;							// Filial
				"MV_PLCT02",;					// Var
				"C",;							// Tipo
				"Classe de procedimentos para exames/terapias"  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'000002'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario

aAdd(aSX6,{ Space(nFilial),;							// Filial
				"MV_PLCT03",;					// Var
				"C",;							// Tipo
				"Classe de procedimentos demais despesas"  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'000004'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario
*/
aAdd(aSX6,{ Space(nFilial),;							// Filial
				"MV_PLCT04",;					// Var
				"C",;							// Tipo
				"Código do prestador para SUS"  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'SUS'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario

aAdd(aSX6,{ Space(nFilial),;							// Filial
				"MV_PLCT05",;					// Var
				"C",;							// Tipo
				"Código tipo de plano individual/familiar"  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'1'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario

aAdd(aSX6,{ Space(nFilial),;							// Filial
				"MV_PLCT06",;					// Var
				"C",;							// Tipo
				"Codigo de proc.consulta com tab.proc."  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'01010014'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario

aAdd(aSX6,{ "  ",;								// Filial
				"MV_PLCT07",;					// Var
				"C",;							// Tipo
				"Código dos opcionais que serão contabilizados por conta contábil."  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'0015'",;						// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario
aAdd(aSX6,{ Space(nFilial),;							// Filial
				"MV_PLCT11",;					// Var
				"C",;							// Tipo
				"Classe de procedimentos para HM"  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'000004'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario

aAdd(aSX6,{ Space(nFilial),;							// Filial
				"MV_PLCT12",;					// Var
				"C",;							// Tipo
				"Local digitação guias de intercâmbio"  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'0004/0012'",;					// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario

aAdd(aSX6,{ Space(nFilial),;							// Filial
				"MV_PLCT13",;					// Var
				"C",;							// Tipo
				"Conta para tx adm em contabilização unica"  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'3311810100001'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario

aAdd(aSX6,{ "  ",;							// Filial
				"MV_PLCT14",;					// Var
				"C",;							// Tipo
				"Código do prestador para operadoras"  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'OPE'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario

aAdd(aSX6,{ "  ",;							// Filial
				"MV_PLCT15",;					// Var
				"C",;							// Tipo
				"Código dos Lançamentos de Faturamento de Custo Operacional."  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'104/127/134/137/138/139/140/141/142/143/144/145'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario


aAdd(aSX6,{ "  ",;							// Filial
				"MV_PLCT16",;					// Var
				"C",;							// Tipo
				"Código dos Lançamentos de Faturamento de Co-participação."  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'116/121/124/147/148/149/150/151/152/153/154/155'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario


aAdd(aSX6,{ "  ",;							// Filial
				"MV_PLCT17",;					// Var
				"C",;							// Tipo
				"Código dos Lançamentos de Faturamento de Taxa Administrativa sobre Custo Operacional."  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'117/156/157/158/159/160/161/162/163/164/165/166/167'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario


aAdd(aSX6,{ "  ",;							// Filial
				"MV_PLCT18",;					// Var
				"C",;							// Tipo
				"Código dos Lançamentos de Faturamento de Taxa Administrativa sobre Co-participação."  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'168/169/170/171/172/173/174/175/176/177'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario


aAdd(aSX6,{ "  ",;							// Filial
				"MV_PLSCTGR",;					// Var
				"C",;							// Tipo
				"Indica o código do grupo gerencial que será considerado para a integração contábil."  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				""  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"'0001'",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario

dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		lSX6 := .T.
		If !(aSX6[i,2]$cAlias)
			cAlias += aSX6[i,2]+CRLF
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

If lSX6
	cTexto := 'Parâmetros que devem ser incluídos ou alterados. Verifique a configuração e funcionalidade : '+CRLF+cAlias+CHR(13)+CHR(10) //'Parâmetros que devem ser incluídos ou alterados. Verifique a configuração e funcionalidade : '
EndIf

cTexto += CRLF + 'Final da Atualizacao do SX6' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX7 ³ Autor ³ TOTVS Plano de Saude  ³ Data ³ 04/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX7                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PlsAtuSX7()

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX7	 := .F.
Local cTexto := ''
Local cAlias := ''

cTexto += CRLF + 'Início da Atualização do SX7' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

aEstrut := { "X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE",;
"X7_CONDIC","X7_PROPRI"}

aAdd(aSX7,{ 	"BBH_CCOCRD",;		// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BBH_DESCOC",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"xFilial('CT1')+M->BBH_CCOCRD",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BBH_CCODEB",;		// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BBH_DESCOD",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"xFilial('CT1')+M->BBH_CCODEB",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BBH_CGLOSA",;		// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BBH_DESGLO",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"xFilial('CT1')+M->BBH_CGLOSA",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BBH_CONTA",;		// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BBH_DESCTA",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"xFilial('CT1')+M->BBH_CONTA",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BBH_GRUOPE",;		// Campo
				"001",;				// Sequencia
				"BA2->BA2_DESCRI"  ,;	// Regra
				"BBH_DESGRP",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"BA2",;				// Alias
				1,;				// Ordem
				"XFILIAL('BA2')+M->BBH_GRUOPE",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BBH_SEGMEN",;				// Campo
				"001",;				// Sequencia
				"BI6->BI6_DESCRI"  ,;	// Regra
				"BBH_DESSEG",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"BI6",;				// Alias
				1,;				// Ordem
				"XFILIAL('BI6')+M->BBH_SEGMEN",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BBH_TPUNIM",;				// Campo
				"001",;				// Sequencia
				"SX5->X5_DESCRI"  ,;	// Regra
				"BBH_DESUNM",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"SX5",;				// Alias
				1,;				// Ordem
				"XFILIAL('SX5')+'YR'+M->BBH_TPUNIM",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BBH_CREEMB",;		// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BBH_DREEMB",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"xFilial('CT1')+M->BBH_CREEMB",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario


aAdd(aSX7,{ 	"BBH_CGLREE",;		// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BBH_DGLREE",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"xFilial('CT1')+M->BBH_CGLREE",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario


aAdd(aSX7,{ 	"B0H_CONTA",;				// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"B0H_DESCTA",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"XFILIAL('CT1')+M->B0H_CONTA",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"B0H_GRUOPE",;				// Campo
				"001",;				// Sequencia
				"BA2->BA2_DESCRI"  ,;	// Regra
				"B0H_DESGRP",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"BA2",;				// Alias
				1,;				// Ordem
				"XFILIAL('BA2')+M->B0H_GRUOPE",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"B0H_TIPPRE",;				// Campo
				"001",;				// Sequencia
				"BAG->BAG_DESCRI"  ,;	// Regra
				"B0H_DESPRE",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"BAG",;				// Alias
				1,;				// Ordem
				"XFILIAL('BAG')+M->B0H_TIPPRE",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BB5_CCRED",;				// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BB5_DCCRED",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"xFilial('CT1')+M->BB5_CCRED",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BB5_CDEB",;				// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BB5_DCDEB",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"xFilial('CT1')+M->BB5_CDEB",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BB5_CODLAN",;				// Campo
				"001",;				// Sequencia
				"BBB->BBB_DESCRI"  ,;	// Regra
				"BB5_DESLAN",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"BBB",;				// Alias
				1,;				// Ordem
				"XFILIAL('BBB')+M->BB5_CODLAN",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BB5_TIPPRE",;				// Campo
				"001",;				// Sequencia
				"BAG->BAG_DESCRI"  ,;	// Regra
				"BB5_DESPRE",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"BAG",;				// Alias
				1,;				// Ordem
				"XFILIAL('BAG')+M->BB5_TIPPRE",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BAZ_CANCR1",;				// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BAZ_DCNCR1",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"XFILIAL('CT1')+M->BAZ_CANCR1",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BAZ_CANCR2",;				// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BAZ_DCNCR2",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"XFILIAL('CT1')+M->BAZ_CANCR2",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BAZ_CANDB1",;				// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BAZ_DCNDB1",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"XFILIAL('CT1')+M->BAZ_CANDB1",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BAZ_CANDB2",;				// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BAZ_DCNDB2",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"XFILIAL('CT1')+M->BAZ_CANDB2",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BAZ_CTACR1",;				// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BAZ_DCTCR1",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"XFILIAL('CT1')+M->BAZ_CTACR1",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BAZ_CTACR2",;				// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BAZ_DCTCR2",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"XFILIAL('CT1')+M->BAZ_CTACR2",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BAZ_CTADB1",;				// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BAZ_DCTDB1",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"XFILIAL('CT1')+M->BAZ_CTADB1",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BAZ_CTADB2",;				// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BAZ_DCTDB2",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"XFILIAL('CT1')+M->BAZ_CTADB2",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BAZ_GRUOPE",;				// Campo
				"001",;				// Sequencia
				"BA2->BA2_DESCRI"  ,;	// Regra
				"BAZ_DESGRP",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"BA2",;				// Alias
				1,;				// Ordem
				"XFILIAL('BA2')+M->BAZ_GRUOPE",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BAZ_SEGMEN",;				// Campo
				"001",;				// Sequencia
				"BI6->BI6_DESCRI"  ,;	// Regra
				"BAZ_DESSEG",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"BI6",;				// Alias
				1,;				// Ordem
				"XFILIAL('BI6')+M->BAZ_SEGMEN",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BAZ_TPUNIM",;				// Campo
				"001",;				// Sequencia
				"SX5->X5_DESCRI"  ,;	// Regra
				"BAZ_DESUNM",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"SX5",;				// Alias
				1,;				// Ordem
				"XFILIAL('SX5')+'YR'+M->BAZ_TPUNIM",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BAV_CONTA",;				// Campo
				"001",;				// Sequencia
				"CT1->CT1_DESC01"  ,;	// Regra
				"BAV_DESCTA",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"CT1",;				// Alias
				1,;				// Ordem
				"XFILIAL('CT1')+M->BAV_CONTA",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

aAdd(aSX7,{ 	"BAV_SEGMEN",;				// Campo
				"001",;				// Sequencia
				"BI6->BI6_DESCRI"  ,;	// Regra
				"BAV_DESSEG",;				// Contra Domínio
				"P",;				// Tipo
				"S"  ,;				// Posiciona?
				"BI6",;				// Alias
				1,;				// Ordem
				"XFILIAL('BI6')+M->BAV_SEGMEN",;				// Chave
				"",;				// Condição
				"S" })				// Proprietario

DbSelectarea("SX7")
SX7->( DbSetOrder(1) )
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][2])
		lSX7 := .T.
		If !(aSX7[i,2]$cAlias)
			cAlias += aSX7[i,1]+CRLF
		EndIf
		If SX7->(dbSeek(aSX7[i,1]+Space(Len(SX7->X7_CAMPO)-Len(aSX7[i,1]))+aSX7[i,2],.F.))
			While !SX7->(EoF()) .and. SX7->(X7_CAMPO+X7_SEQUENC) == aSX7[i,1]+Space(Len(SX7->X7_CAMPO)-Len(aSX7[i,1]))+aSX7[i,2]
				RecLock("SX7",.F.)
				SX7->(dbDelete())
				SX7->(MsUnlock())
				SX7->(dbSkip())
			EndDo
		EndIf
		RecLock("SX7",.T.)
		For j:=1 To Len(aSX7[i])
			If FieldPos(aEstrut[j])>0 .And. aSX7[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
	EndIf
Next i

If lSX7
	cTexto := 'Gatilhos que foram incluídos ou alterados. Verifique a configuração e funcionalidade : '+CRLF+cAlias+CHR(13)+CHR(10)
EndIf

cTexto += CRLF + 'Final da Atualizacao do SX7' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto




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
±±ºPrograma  ³PLSUPDBD7 ºAutor  ³Microsiga           º Data ³  08/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PLSUPDSX5()

Local cTexto    := 'Inicio da Atualizacao da tabela YR' + CRLF + CRLF

Local aSX5	:= {}
Local nVez	:= 0

SX5->(dbSetOrder(1))
If SX5->(dbSeek(xFilial('SX5')+'00YR'+Space(Len(SX5->X5_CHAVE)-2),.F.))
	RecLock('SX5',.F.)
	SX5->(dbDelete())
	SX5->(MsUnlock())
	RecLock('SX5',.T.)
	SX5->X5_FILIAL	:= xFilial('SX5')
	SX5->X5_TABELA	:= '00'
	SX5->X5_CHAVE	:= 'YR'
	SX5->X5_DESCRI	:= 'Grupo de Procedimento Contábil'
	SX5->X5_DESCSPA	:= 'Grupo de Procedimento Contábil'
	SX5->X5_DESCENG	:= 'Grupo de Procedimento Contábil'
	SX5->(MsUnlock())
EndIf

If SX5->(dbSeek(xFilial('SX5')+'YR',.F.))
	While !SX5->(Eof()) .and. SX5->X5_FILIAL == xFilial('SX5') .and. AllTrim(SX5->X5_TABELA) == 'YR'
		RecLock('SX5',.F.)
		SX5->(dbDelete())
		SX5->(MsUnlock())
		SX5->(dbSkip())
	EndDo
EndIf


If !SX5->(dbSeek(xFilial('SX5')+'09'+Space(Len(SX5->X5_CHAVE)-2)+'PLS',.F.))
	RecLock('SX5',.T.)
	SX5->X5_FILIAL	:= xFilial('SX5')
	SX5->X5_TABELA	:= '09'
	SX5->X5_CHAVE	:= 'PLS'
	SX5->X5_DESCRI	:= '8830'
	SX5->X5_DESCSPA	:= '8830'
	SX5->X5_DESCENG	:= '8830'
	SX5->(MsUnlock())
EndIf

aAdd( aSX5, {'01','Consulta'} )
aAdd( aSX5, {'02','Exames Grupo I'} )
aAdd( aSX5, {'03','Exames Grupo II'} )
aAdd( aSX5, {'04','Terapias Grupo I'} )
aAdd( aSX5, {'05','Terapias Grupo II'} )
aAdd( aSX5, {'06','internações - Honorário Médico'} )
aAdd( aSX5, {'07','Internações - Exames'} )
aAdd( aSX5, {'08','Internações - Terapias'} )
aAdd( aSX5, {'09','Internações - Materiais Médicos'} )
aAdd( aSX5, {'10','Internações - Medicamentos'} )
aAdd( aSX5, {'11','Internações - Outras Despesas'} )
aAdd( aSX5, {'12','Outros Atendimentos Ambulatoriais'} )
aAdd( aSX5, {'13','Demais Despesas Assistenciais'} )

For nVez := 1 to Len(aSX5)
	RecLock('SX5',.T.)
	SX5->X5_FILIAL	:= xFilial('SX5')
	SX5->X5_TABELA	:= 'YR'
	SX5->X5_CHAVE	:= aSX5[nVez,1]
	SX5->X5_DESCRI	:= aSX5[nVez,2]
	SX5->X5_DESCSPA	:= aSX5[nVez,2]
	SX5->X5_DESCENG	:= aSX5[nVez,2]
	SX5->(MsUnlock())
Next

cTexto += CRLF + 'Final da Atualizacao da tabela YR' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto




