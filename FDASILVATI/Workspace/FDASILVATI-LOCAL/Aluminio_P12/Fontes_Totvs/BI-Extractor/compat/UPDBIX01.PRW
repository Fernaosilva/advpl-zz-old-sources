#INCLUDE "UPDBI_01.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} UPDBIX01
Compatibilizador

@author      BI TEAM
@version     P11 
@since       07/02/2011
/*/
//-------------------------------------------------------------------------------------
Main Function UPDBIX01()
	Local nOpca			:= 0
	Local aSays			:= {}
	Local aButtons 		:= {}
	Local aRecnoSM0		:= {}
	Local lOpen			:= .F.
	Local lOkEmp		:= .F.
	Local I

	Private cMessage
	Private aREOPEN		:= {}
	Private oMainWnd
	Private cCadastro	:= STR0001 //"Compatibilizador de Atualizações"
	Private cCompat		:= "UPDBIX01"
	Private cRef		:= STR0003 //"Atualização dos dicionários"
	
	__cInternet			:= ""
	
	Set Dele On
	
	//Monta texto para janela de processamento
	aadd(aSays,STR0004) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
	aadd(aSays,STR0007 + cRef)  //"   Referência: "
	aadd(aSays,STR0008)  //"Atenção:"
	aadd(aSays,STR0009) //"   - Esta rotina deve ser utilizada em modo exclusivo "
	aadd(aSays,STR0010)  //"   - Efetuar backup dos dicionários e do banco de dados previamente "
	
	//Monta botoes para janela de processamento
	aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
	aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
	
	//Exibe janela de processamento
	FormBatch( cCadastro, aSays, aButtons,, 250 )

	//Processa calculo
	If  nOpca == 1
		If  Aviso(STR0011, STR0012, {STR0013,STR0014}) == 1  //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
			
			Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0015,STR0016,.F.) //"Processando"###"Aguarde, preparando arquivos"
			For I := 1 To Len(aRecnoSM0)
				If aRecnoSM0[I,1]
					lOkEmp:=.T.
					Exit
				Endif
			Next
			if lOkEmp
				Final(STR0017)  //"Processamento concluido com sucesso !"
			Endif
			
		Endif
	Endif

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} UpdEmp
Verifica as Empresas para Atualizar

@protected
@author      BI TEAM
@version     P11 
@since       07/02/2011
/*/
//-------------------------------------------------------------------------------------	
static function  UpdEmp(aRecnoSM0,lOpen)
	
	Local cVar    := Nil
	Local oDlg    := Nil
	Local lMark   := .F.
	Local oOk     := LoadBitmap( GetResources(), "CHECKED" )
	Local oNo     := LoadBitmap( GetResources(), "UNCHECKED" )
	Local oChk    := Nil
	Local bCode   := {||.T.}

	Private lChk  := .F.
	Private oLbx  := Nil

	bCode := {||oDlg:End(),Processa({|lEnd| BIXProc(@lEnd,aRecnoSM0,lOpen)},STR0015,STR0016,.F.)} //"Processando"###"Aguarde, processando preparação dos arquivos"
	
	If ( lOpen := MyOpenSm0Ex() )
		
		dbSelectArea("SM0")

		//Carrega o vetor conforme a condicao
		dbGotop()
		
		While !Eof()
			If Ascan(aRecnoSM0,{ |x| x[3] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
				Aadd(aRecnoSM0,{lMark,Recno(),M0_CODIGO,M0_CODFIL,M0_NOME+"/ "+M0_FILIAL})
			EndIf
			dbSkip()
		EndDo
		
		//Monta a tela para usuario visualizar consulta
		If Len( aRecnoSM0 ) == 0
			Aviso( STR0011, STR0059, {STR0052} ) //"Não existem bancos a consultar"###"Ok"
			Return
		Endif
		
		DEFINE MSDIALOG oDlg TITLE STR0056 FROM 0,0 TO 240,500 PIXEL //###"Escolha as Empresas que serão Atualizadas"
		@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
		" ", STR0061, STR0039,STR0060,STR0032 ; //"Recno"###"Cod Empresa"###"Cod Filial"###"Empresa /Filial"
		SIZE 230,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
		
		oLbx:SetArray( aRecnoSM0)
		oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
		aRecnoSM0[oLbx:nAt,2],;
		aRecnoSM0[oLbx:nAt,3],;
		aRecnoSM0[oLbx:nAt,4],;
		aRecnoSM0[oLbx:nAt,5]}}
		
		//Para marcar e desmarcar todos
		@ 110,10 CHECKBOX oChk VAR lChk PROMPT STR0037 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
		ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
		
		DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTER
		
	Endif
	
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXProc
Funcao de processamento da gravacao dos arquivos

@protected
@author      BI TEAM
@version     P11 
@since       07/02/2011
/*/
//-------------------------------------------------------------------------------------	
Static Function BIXProc(lEnd,aRecnoSM0,lOpen)

	Local cTexto    := ""
	Local cTexto1   := ""
	Local cFile     := ""
	Local cMask     := STR0041 +  " (*.TXT) |*.txt|" //"Arquivos Texto (*.TXT) |*.txt|"
	Local nRecno    := 0
	Local nI        := 0
	Local nX        := 0
	Local lSel      := .T.
	Local nQtdSX3   := 1     // quantidade de campos    a serem atualizados
	Local dDatIni   := date()
	Local cTime     := time()
	
	//Inicializa regua de processamento
	ProcRegua(1)
	IncProc(STR0018) //"Verificando integridade dos dicionários...."

	//Inicializa regua de processamento
	nQtd := Len(aRecnoSM0) * 13
	ProcRegua(nQtd)

	//Processa cada empresa
	If lOpen
		lSel := .F.
		For nI := 1 To Len(aRecnoSM0)
			If ! aRecnoSM0[nI,1]
				loop
			Endif    
			
			lSel := .T.  
			
			//Prepara ambiente
			IncProc(STR0020)  //"Preparando ambiente..."
			SM0->(dbGoto(aRecnoSM0[nI,2]))
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			lMsFinalAuto := .F.
			cTexto += Replicate("=",120) + CHR(13) + CHR(10) //"="
			cTexto += STR0021 + SM0->M0_CODIGO + " " + SM0->M0_NOME + CHR(13) + CHR(10) //"Empresa : "
			cTexto += " " + CHR(13) + CHR(10)

			//Atualiza SX1                                                               |
			IncProc(STR0062) //"Atualizando SX1 - Dicionário de Pergunte..."
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0063 + CHR(13) + CHR(10) //"SX2 - Dicionário de Pergunte"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIXAtuSX1()
			
			//Atualiza SX2                                                               |
			IncProc(STR0042) //"Atualizando SX2 - Dicionário de Arquivos..."
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0053 + CHR(13) + CHR(10) //"SX2 - Dicionário de Arquivos"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIXAtuSX2()

			//Atualiza SX3
			IncProc(STR0045)  //"Atualizando SX3 - Dicionário de Campos..."
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0046 + CHR(13) + CHR(10) //"SX3 - Dicionário de Campos"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIXAtuSX3()
			
			//Atualiza SXB
			IncProc(STR0049)  //"Atualizando SXB - Dicionário de Consultas..."
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0050 + CHR(13) + CHR(10) //"SXB - Dicionário de Consultas"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIXAtuSXB()

			//Atualiza SIX
			IncProc(STR0043) //"Atualizando SIX - Dicionário de Índices..."
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0044 + CHR(13) + CHR(10) //"SIX - Dicionário de Índices"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIXAtuSIX()

			//Fecha ambiente
			IncProc(STR0029)  //"Fechando ambiente..."
			RpcClearEnv()
			
			If !( lOpen := MyOpenSm0Ex() )
				Exit
			EndIf
		Next
		
		if lOpen
			if !lSel
				cTexto+=STR0057 //"Não foi selecionada nenhuma empresa para Atualização"
			Endif

			//Finaliza log e exibe resultado do processamento
			cTexto1 := STR0030                                   + CHR(13) + CHR(10)  //"Log da atualizacao "
			cTexto1 += Replicate("-",120)                        + CHR(13) + CHR(10)
			cTexto1 +=  STR0031  + cCompat                       + CHR(13) + CHR(10)  //"Compatibilizador: "
			cTexto1 +=  STR0033  + cRef                          + CHR(13) + CHR(10)  //"Referência......: "
			cTexto1 +=  STR0034  + dtoc(dDatIni) + "  " + cTime  + CHR(13) + CHR(10)  //"Início..........: "
			cTexto1 +=  STR0035  + dtoc(date())  + "  " + time() + CHR(13) + CHR(10)  //"Fim.............: "
			cTexto  :=  cTexto1 + cTexto
			cTexto  += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto  += STR0036                                 + CHR(13) + CHR(10) //"Fim do processamento"
			
			__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto) //".LOG"
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 7,15   //6,15 //"Mono AS"
			DEFINE MSDIALOG oDlg TITLE STR0038 From 0,0 to 420,680 PIXEL //"Processamento concluído"
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 330,185 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 195,270 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL
			DEFINE SBUTTON  FROM 195,300 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
			ACTIVATE MSDIALOG oDlg CENTER
			
		Endif
	Endif

Return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXAtuSIX
Alteração SIX 

@protected
@author      BI TEAM
@version     P11 
@since       07/02/2011
/*/
//-------------------------------------------------------------------------------------
Static Function BIXAtuSIX()

	Local cTexto    := ''
	Local aSix      := {}
	Local aEstrut   := {}
	Local i         := 0
	Local j         := 0
	
	//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
	aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

	aSix := UPBISIX01()

	dbSelectArea("SIX")
	SIX->(DbSetOrder(1))

	For i:= 1 To Len(aSIX)
		If !Empty(aSIX[i,1])
			If  ! SIX->(MsSeek(aSIX[i,1]+aSIX[i,2]))
				SIX->(RecLock("SIX",.T.))
			Else
				SIX->(RecLock("SIX",.F.))
			EndIf
			
			If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))	
				cTexto += STR0055 + " " + UPPER(Alltrim(aSIX[i,3])) + CHR(13) + CHR(10) //'Foi incluído o indice"'
			
				For j:=1 To Len(aSIX[i])
					If FieldPos(aEstrut[j])>0
						FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
					EndIf
				Next

				SIX->(MsUnLock())
			EndIf
		EndIf
	Next

Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXAtuSX2
Alteração SX2 

@protected
@author      BI TEAM
@version     P11 
@since       07/02/2011
/*/
//-------------------------------------------------------------------------------------
Static Function BIXAtuSX2()
	Local aSX2   := {}
	Local aEstrut:= {}
	Local i      := 0
	Local j      := 0
	Local cTexto := ''
	Local cAlt   := ''

	aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO",;
					"X2_DELET","X2_TTS","X2_UNICO","X2_PYME", "X2_MODOUN", "X2_MODOEMP" }

	aSX2 := UPBIX201()

	dbSelectArea("SX2")
	SX2->(DbSetOrder(1))
	
	For i := 1 To Len(aSX2)
		If !Empty(aSX2[i][1])
			If !SX2->(MsSeek(aSX2[i][1]))

				aSX2[i,3] := SubStr(aSX2[i,3],1,3) + Substr(RetSqlName("SB1"),4,3)
			
				cTexto += STR0002 + " " + aSX2[i][1] + CHR(13) + CHR(10)  //'Foi incluída a tabela
			
				SX2->(RecLock("SX2",.T.))
				
				For j := 1 To Len(aSX2[i])
					If  FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
						FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
					EndIf
				Next
				
				SX2->(MsUnLock())
				
			Else 
			
				aSX2[i,3] := SubStr(aSX2[i,3],1,3) + Substr(RetSqlName("SB1"),4,3)
			
				SX2->(MsSeek(aSX2[i][1])) 			
				SX2->(RecLock("SX2", .F.))  
				
				cAlt := ""

				For j := 1 To Len(aSX2[i])                           
					If  FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
						If SX2->&(aEstrut[j]) != aSX2[i,j]
							FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
							If AllTrim(aEstrut[j]) != "X2_TTS" .AND. AllTrim(aEstrut[j]) != "X2_ROTINA"
								cAlt += aEstrut[j] + ","
							EndIf
						EndIf
					EndIf
				Next

				If cAlt != ""
					cTexto += STR0064 + cAlt + STR0065 + aSX2[i][1] + STR0066 + CHR(13) + CHR(10)  //'Os campos + da tabela + foram alterados.
				Else
					cTexto += ""
				EndIf
				
				SX2->(MsUnLock()) 

			EndIf   
			
		EndIf
	Next

Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXAtuSX3
Alteração SX3 

@protected
@author      BI TEAM
@version     P11 
@since       07/02/2011
/*/
//-------------------------------------------------------------------------------------
Static Function BIXAtuSX3()

	Local aSX3           := {}
	Local aEstrut        := {}
	Local i              := 0
	Local j              := 0
	Local lSX3	         := .F.
	Local lAlteraSX3     := .F.
	Local cTexto         := ''

	aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
					"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
					"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
					"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

	aSX3 := UPBIX3011()
	aEval( UPBIX3012(), {|x| aAdd( aSX3, x )} )
	aEval( UPBIX3013(), {|x| aAdd( aSX3, x )} )
	aEval( UPBIX3014(), {|x| aAdd( aSX3, x )} )
	aEval( UPBIX3015(), {|x| aAdd( aSX3, x )} )
	aEval( UPBIX3016(), {|x| aAdd( aSX3, x )} )
	aEval( UPBIX3017(), {|x| aAdd( aSX3, x )} )

	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	
	For i := 1 To Len(aSX3)
		If !Empty(aSX3[i][1])	
			cTexto += STR0054 + " " + aSX3[i,3] + CHR(13) + CHR(10) //'Foi incluído o campo "'
		
			If  ! SX3->(dbSeek(aSX3[i,3]))
				SX3->(RecLock("SX3",.T.))
				lAlteraSX3 := .F.
			Else
				SX3->(RecLock("SX3",.F.))
				lAlteraSX3 := .T.
			EndIf

			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL .And.;
					((lAlteraSX3 .and. !(AllTrim(aEstrut[j]) $ "X3_ORDEM|X3_VLDUSER|X3_FOLDER|X3_WHEN")) .or. !lAlteraSX3)

					if ("_FILIAL_" $ (aSX3[i,3] + "_")) .and. (AllTrim(aEstrut[j]) == "X3_TAMANHO")
						aSX3[i,j] := fwSizeFilial()
					endif
					
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next

			SX3->(MsUnLock())

			IncProc (STR0058)
		EndIf
	Next

Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXAtuSXB
Alteração SXB 

@protected
@author      BI TEAM
@version     P11 
@since       07/02/2011
/*/
//-------------------------------------------------------------------------------------
Static Function BIXAtuSXB()
	Local aSXB   := {}
	Local aEstrut:= {}
	Local i      := 0
	Local j      := 0
	Local cTexto := ''
 
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

	aSXB := UPBIXB01()

	dbSelectArea("SXB")
	SXB->( dbSetorder(1) )

	For i := 1 To Len(aSXB)
		If !Empty(aSXB[i][1])
			If !SXB->(MsSeek(aSXB[i][1] + aSXB[i][2] + aSXB[i][3] + aSXB[i][4]))
				cTexto += STR0054 + " " + aSXB[i][1] + " " + aSXB[i][2] + " " + aSXB[i][3] + " " + aSXB[i][4] + CHR(13) + CHR(10)  //'Foi incluído o campo

				SXB->(RecLock("SXB",.T.))

				For j := 1 To Len(aSXB[i])
					If  FieldPos(aEstrut[j])>0 .And. aSXB[i,j] != NIL
						FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
					EndIf
				Next

				SXB->(MsUnLock())

			EndIf
		EndIf
	Next

Return cTexto


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXAtuSX1
Alteração SX1

@protected
@author      BI TEAM
@version     P11 
@since       07/02/2011
/*/
//-------------------------------------------------------------------------------------
Static Function BIXAtuSX1()
	Local aSX1   := {}
	Local aEstrut:= {}
	Local i      := 0
	Local j      := 0
	Local cTexto := ''

	aEstrut:= { "X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO",;
			 	"X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1",;
			 	"X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03",;
			 	"X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04",;
			 	"X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP",;
			 	"X1_PICTURE","X1_IDFIL" }

	aSX1 := UPBIX101()
	
	dbSelectArea("SX1")
	SX1->( dbSetorder(1) )

	For i := 1 To Len(aSX1)
		If !Empty(aSX1[i][1])
			If !SX1->(MsSeek(aSX1[i][1] + aSX1[i][2]))
				cTexto += STR0054 + " " + aSX1[i][1] + " " + aSX1[i][2] + CHR(13) + CHR(10)  //'Foi incluído o campo

				SX1->(RecLock("SX1",.T.))

				For j := 1 To Len(aSX1[i])
					If  FieldPos(aEstrut[j])>0 .And. aSX1[i,j] != NIL
						FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
					EndIf
				Next

				SX1->(MsUnLock())

			EndIf
		EndIf
	Next
	
Return cTexto


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0Ex
Efetua a abertura do SM0 exclusivo

@protected
@author      BI TEAM
@version     P11 
@since       07/02/2011
/*/
//-------------------------------------------------------------------------------------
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
	Next
	
	If !lOpen
		Aviso( STR0023, STR0040, { STR0052 }, 2 )  //###"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"###"Ok"
	EndIf
	
Return lOpen