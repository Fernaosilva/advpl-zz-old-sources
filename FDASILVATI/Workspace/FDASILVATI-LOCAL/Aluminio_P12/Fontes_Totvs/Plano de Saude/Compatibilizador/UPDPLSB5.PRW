#INCLUDE "PROTHEUS.CH"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ UPDPLSB5()≥ Autor ≥ Microsiga             ≥ Data ≥ 18.06.11 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Atualizacao das tabelas		    				           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Nenhum                                                      ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
User Function UPDPLSB5()
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Inicializa variaveis                                                       |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0   := {}
Local lOpen       := .F.
Private nModulo   := 33 // modulo SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd  := NIL
Private cCadastro := "Compatibilizador de Dicion·rios x Banco de dados"
Private cCompat   := "UPDPLSB5"
Private cFnc      := "00000022745/2011"
Private cRef      := "Ressarcimento ao SUS"
Set Dele On
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Monta texto para janela de processamento                                   ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
aadd(aSays,"Esta rotina ir· efetuar a compatibilizaÁ„o dos dicion·rios e banco de dados,") //"Esta rotina ir· efetuar a compatibilizaÁ„o dos dicion·rios e banco de dados,"
aadd(aSays,"e demais ajustes referentes a FNC abaixo:")  //"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc) //"   FNC: "
aadd(aSays,"   ReferÍncia: " + cRef) //"   ReferÍncia: "
aadd(aSays," ")
aadd(aSays, "AtenÁ„o: efetuar backup dos dicion·rios e do banco de dados previamente ") //"AtenÁ„o: efetuar backup dos dicion·rios e do banco de dados previamente "
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Monta botoes para janela de processamento                                  ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Exibe janela de processamento                                              ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
FormBatch( cCadastro, aSays, aButtons,, 230 )
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Processa calculo                                                           ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If  nOpca == 1
	If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?", {"Sim","N„o"}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###
		Processa({||UpdEmp(aRecnoSM0,lOpen)},"Processando","Aguarde , processando preparaÁ„o dos arquivos",.F.) //"Processando"###"Aguarde , processando preparaÁ„o dos arquivos"
	Endif
Endif
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Fim do programa                                                            |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Return()
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ProcATU   ≥ Autor ≥                       ≥ Data ≥  /  /    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao dos arquivos           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function ProcATU(lEnd,aRecnoSM0,lOpen)
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""


ProcRegua(1)
IncProc("Verificando integridade dos dicion·rios....") //"Verificando integridade dos dicion·rios...."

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
		nModulo := 33 // modulo Plano de Saude
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa: " + aRecnoSM0[nI][2]+CHR(13)+CHR(10) // //
		
		ProcRegua(8)
		
		Begin Transaction
		
		IncProc("Atualizando dicion·rio de tabelas...")
		cTexto += PlsAtuSX2()
		
		IncProc("Atualizando dicion·rio de tabelas...")
		cTexto += PlsAtuSIX()
		
		IncProc("Atualizando dicion·rio de campos...")
		cTexto += PlsAtuSX3()

		
		IncProc("Analisando par‚metros.")
		cTexto += GeraSx6()
		
		IncProc("Atualizando parametros...")
		cTexto += PlsAtuSXA()

		IncProc("Atualizando parametros...")
		cTexto += PlsAtuSX7()

		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	    //≥ Atualiza SXB                                                               |
	    //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	    IncProc("Atualizando Arquivo de consultas...")
	    cTexto += PlsAtuSXB() 
			                						
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc("AtualizaÁ„o concluÌda." +"["+aArqUpd[nx]+"]")
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " + aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela." ,{"Continuar"},2)  //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto := "Log da atualizacao " + CHR(13) + CHR(10) + cTexto // //"Log da atualizacao "
		
		If !lSel
			cTexto+= "N„o foram selecionadas nenhuma empresa para AtualizaÁ„o"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE "   FNC: "+" ["+cFnc+"]"+ "   ReferÍncia: "  From 3,0 to 340,417 PIXEL // //"   FNC: "###"   ReferÍncia: "
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
	
EndIf

Return(Nil)

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥MyOpenSM0Ex≥ Autor ≥Sergio Silveira       ≥ Data ≥07/01/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Efetua a abertura do SM0 exclusivo                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao FIS                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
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
	Aviso( "Compatibilizador de Dicion·rios x Banco de dados", "AtenÁ„o: N„o foi possÌvel abrir o arquivo de empresas!", { "Ok" }, 2 ) //"Compatibilizador de Dicion·rios x Banco de dados"###"AtenÁ„o: N„o foi possÌvel abrir o arquivo de empresas!"###"Ok"
EndIf

Return( lOpen )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ UpdEmp   ≥ Autor ≥ Luciano Aparecido     ≥ Data ≥ 15.05.07 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Trata Empresa. Verifica as Empresas para Atualizar         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao PLS                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static function  UpdEmp(aRecnoSM0,lOpen)
Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := "Escolha a(s) Empresa(s) que ser·(„o) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},"Atualizando estruturas. Aguarde... ","AtenÁ„o!",.F.)}  //"Atualizando estruturas. Aguarde... [" //"AtenÁ„o!"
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
		Aviso( cTitulo, "N„o existe bancos a consultar", {"Ok"} ) // //"N„o existe bancos a consultar"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ","Grupo Emp","DescriÁ„o","CÛdigo","Empresa","Unidade","Filial","DescriÁ„o","Recno" ; //"Grupo Emp"###"DescriÁ„o"###"CÛdigo"###"Empresa"###"Unidade"###"Filial"###"DescriÁ„o"###"Recno"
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
	//| Para marcar e desmarcar todos existem duas opÁoes, acompanhe...
	////////////////////////////////////////////////////////////////////
	
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥PlsAtuSXI ∫Autor  ≥Microsiga           ∫ Data ≥  08/04/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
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

AADD(aSIX,{"B0R","1","B0R_FILIAL+B0R_CODOPE+B0R_NUMPRO+B0R_OFICIO+B0R_CODIGO                                                                                                          ","Filial+Operadora+Numero Processo+Oficio+Codigo                        ","Filial+Operadora+Numero Processo+Oficio+Codigo                        ","Filial+Operadora+Numero Processo+Oficio+Codigo                        "," ","","          ","S"})
AADD(aSIX,{"B0R","2","B0R_FILIAL+B0R_IDANS+B0R_MESPRO+B0R_ANOPRO+B0R_NUMPRO+B0R_OFICIO+B0R_CODIGO                                                                                     ","Filial+Ident.ANS+Mes Processo+Ano Processo+Num. Processo+Oficio+Codigo","Filial+Ident.ANS+Mes Processo+Ano Processo+Num. Processo+Oficio+Codigo","Filial+Ident.ANS+Mes Processo+Ano Processo+Num. Processo+Oficio+Codigo"," ","","          ","S"})
AADD(aSIX,{"B0W","1","B0W_FILIAL+B0W_OPEMOV+B0W_CODIGO+B0W_SEQUEN                                                                                                                     ","Filial+Operadora+Codigo+Sequencia                                     ","Filial+Operadora+Codigo+Sequencia                                     ","Filial+Operadora+Codigo+Sequencia                                     "," ","","          ","S"})
AADD(aSIX,{"B0O","1","B0O_FILIAL+B0O_IDANS+DTOS(B0O_DTXML)+B0O_HRXML+B0O_STATUS                                                                                                       ","Filial+Ident. ANS+Data XML+Hora XML+Status                            ","Filial+Ident. ANS+Data XML+Hora XML+Status                            ","Filial+Ident. ANS+Data XML+Hora XML+Status                            "," ","","          ","S"})
AADD(aSIX,{"B0O","2","B0O_FILIAL+B0O_ANOPRO+B0O_MESPRO+B0O_IDANS+B0O_STATUS                                                                                                           ","Filial+Ano Processo+Mes Processo+Ident. ANS+Status                    ","Filial+Ano Processo+Mes Processo+Ident. ANS+Status                    ","Filial+Ano Processo+Mes Processo+Ident. ANS+Status                    "," ","","          ","S"})

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))

cTexto += "Indices atualizados  : "+CHR(13)+CHR(10) //"Indices atualizados  : " STR0001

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
				cTexto += +CHR(13)+CHR(10)+( "Alias - "+cAlias )+CHR(13)+CHR(10) //"Alias - " STR0002
			EndIf
			
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			
			cTexto  += ("Õndice " + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10)) //"Õndice " STR0003
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif
		Else
			MsUnLock()
		Endif
		IncProc("Atualizando dicion·rio de indices...") //"Atualizando dicion·rio de indices..." STR0004
	EndIf
Next i

Return(cTexto+CHR(13)+CHR(10))

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥PlsAtuSX2 ∫Autor  ≥Microsiga           ∫ Data ≥  08/04/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function PLSAtuSX2()
LOCAL cPath
LOCAL aSX2		:= {}
LOCAL aEstrut	:= {}
LOCAL i			:= 0
LOCAL j			:= 0
LOCAL lSX2		:= .F.
LOCAL cTexto	:= ''
LOCAL cAlias	:= ''
LOCAL cEmpr		:= ''

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

DbSelectarea("SX2")
SX2->( DbSetOrder(1) )
SX2->( MsSeek("BAU") )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
AADD(aSX2,{"B0R","                                        ","B0R"+cEmpr,"ATENDIMENTO RESSARCIMENTO SUS ","ATENDIMENTO RESSARCIMENTO SUS ","ATENDIMENTO RESSARCIMENTO SUS ","                                        ","C","C","C",0,' ','B0R_FILIAL+B0R_CODOPE+B0R_NUMPRO+B0R_OFICIO+B0R_CODIGO                                                                                                                                                                                                    '," ", 33,"                                                                                                                                                                                                                                                              "})
AADD(aSX2,{"B0W","                                        ","B0W"+cEmpr,"PROCEDIMENTO RESSARCIMENTO SUS","PROCEDIMENTO RESSARCIMENTO SUS","PROCEDIMENTO RESSARCIMENTO SUS","                                        ","C","C","C",0,' ','B0W_FILIAL+B0W_OPEMOV+B0W_CODIGO+B0W_SEQUEN                                                                                                                                                                                                               '," ", 33,"                                                                                                                                                                                                                                                              "})
AADD(aSX2,{"B0O","                                        ","B0O"+cEmpr,"ANDAMENTO ARQUIVO SUS IMPORTAD","ANDAMENTO ARQUIVO SUS IMPORTAD","ANDAMENTO ARQUIVO SUS IMPORTAD","                                        ","C","C","C",0,' ','B0O_FILIAL+B0O_IDANS+DTOS(B0O_DTXML)+B0O_HRXML+B0O_STATUS                                                                                                                                                                                                 '," ", 33,"                                                                                                                                                                                                                                                              "})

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
		IncProc("Arquivo: "+aSX2[i,1]+")")   //"Arquivo: " STR0005
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := "As seguintes tabelas foram criadas/alteradas no SX2 : " +CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) // "As seguintes tabelas foram criadas/alteradas no SX2 : " STR0006
EndIf

Return cTexto

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥PlsAtuSX3 ∫Autor  ≥Microsiga           ∫ Data ≥  08/04/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function PlsAtuSX3()
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Inicializa variaveis                                                       |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Local aSX3           := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := "SX3 - Dicion·rio de Campos" + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)  //"SX3 - Dicion·rio de Campos"
Local cAlias         := ""

// Cria campo na tabela B0R -
AADD(aSX3,{"B0R","01","B0R_FILIAL","C",   FWSizeFilial(), 0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal","Branch of the System","@!",""						,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","      ", 1,"˛¿"," "," "," ","S"," "," "," ","","","","","","","","033","1"," ","","","","","","","Filial do Sistema"})
AADD(aSX3,{"B0R","02","B0R_CODOPE","C",   4, 0,"Operadora","Operadora","Operator","Operadora","Operadora","Operator","@!",""													,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","PLSINTPAD(RETCODUSR())","      ", 1,"ÄÄ"," "," "," "," ","V"," "," ","","","","","","","","   ","1","S","","","N","N","","","CÛdigo da Operadora"})
AADD(aSX3,{"B0R","03","B0R_IDANS" ,"C",  14, 0,"Ident. ANS.","Ident. ANS.","Ident. ANS.","Identificador ANS","Identificador ANS","Identificador ANS","@!",""					,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","A","R","Ä","","","","","","","","   ","1"," ","","","","N","N","","Identificador da ANS"})
AADD(aSX3,{"B0R","04","B0R_OFICIO","C",   6, 0,"Num. Oficio","Num. Oficio","Num. Oficio","Numero do Oficio","Numero do Oficio","Numero do Oficio","@!",""						,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","A","R"," ","","","","","","","","   ","1"," ","","","","N","N","","Numero do Oficio"})
AADD(aSX3,{"B0R","05","B0R_NUMPRO","C",  12, 0,"Num.Processo","Num.Processo","Num.Processo","Numero do Processo","Numero do Processo","Numero do Processo","@!",""			,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","A","R","Ä","","","","","","","","   ","1"," ","","","","N","N","","Numero do Processo"})
AADD(aSX3,{"B0R","06","B0R_CODIGO","C",   8, 0,"Atendimento","Atendimento","Atendimento","Codigo do Atendimento","Codigo do Atendimento","Codigo do Atendimento","@!",""		,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V","R","Ä","","","","","","","","   ","2"," ","","","N","N","N","","Codigo do Atendimento"})
AADD(aSX3,{"B0R","07","B0R_STATUS","C",   1, 0,"Status","Status","Status","Status Transferencia","Status Transferencia","Status Transferencia","@!",""						,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V","R"," ","","1=Autorizada;2=Atendimento Incompleto;3=Cancelado;4=Gerado Processamento de Contas","","","","","","   ","1"," ","","","","N","N","","Status de Transferencia"})
AADD(aSX3,{"B0R","08","B0R_CODCCO","C",  12, 0,"Cod. CCO","Cod. CCO","Cod. CCO","Codigo CCO","Codigo CCO","Codigo CCO","@!",""												,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"ÜÄ"," "," "," ","S","A","R"," ","","","","","","","","   ","2","N","","","N","N","N","","CÛdigo CCO do benefici·rio"})
AADD(aSX3,{"B0R","09","B0R_MESPRO","C",   2, 0,"Mes Processo","Mes Processo","Mes Processo","Mes do Processo","Mes do Processo","Mes do Processo","@!",""						,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","A","R"," ","","","","","","","","   ","1"," ","","","","N","N","","Mes do Processo"})
AADD(aSX3,{"B0R","10","B0R_ANOPRO","C",   4, 0,"Ano Processo","Ano Processo","Ano Processo","Ano do Processo","Ano do Processo","Ano do Processo","@!",""						,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","A","R"," ","","","","","","","","   ","1"," ","","","","N","N","","Ano do Processo"})
AADD(aSX3,{"B0R","11","B0R_DATPRO","D",   8, 0,"Dt.Processo","Dt.Processo","Dt.Processo","Data do Processo","Data do Processo","Data do Processo","@D","dtos(M->B0R_DATPRO) <= dtos(Date())","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"ÑÄ"," "," "," ","N","A","R","Ä","","","","","","","","   ","1"," ","","","","N","N","","Data do Processo"})
AADD(aSX3,{"B0R","12","B0R_HORPRO","C",   4, 0,"Hr. Processo","Hr. Processo","Hr. Processo","Hora do Processo","Hora do Processo","Hora do Processo","@R !!:!!","Empty(M->B0R_HORPRO) .OR. PLSVLDHOR(M->B0R_HORPRO)","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"ÑÄ"," "," "," ","N","A","R"," ","","","","","","","","   ","1","S","","","N","N","N","","Hora do Processo"})
AADD(aSX3,{"B0R","13","B0R_TIPADM","C",   2, 0,"Tp Admiss„o","Tp Admision","Tp Admission","Tipo de Admiss„o","Tipo de Admision","Type of Admission","@C","BDR->(ExistCpo('BDR',PLSINTPAD()+M->B0R_TIPADM,1))","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","GetNewPar('MV_PLSTPAD','6')","BTAPLS", 1,"˛A"," ","S"," "," "," "," "," ","","","","","","","","   ","1","S","","","N","N","","","Tipo de Admissao"})
AADD(aSX3,{"B0R","14","B0R_DATEVE","D",   8, 0,"Dt. Evento","Dt. Evento","Dt. Evento","Data do Evento","Data do Evento","Data do Evento","@D",""								,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ","","      ", 1,"˛¿"," "," "," ","S","A","R","Ä","","","","","","","","   ","1"," ","","","","N","N","","Data do Evento"})
AADD(aSX3,{"B0R","15","B0R_VALOR ","N",  17, 2,"Vlr. Servico","Vlr. Servico","Vlr. Servico","Valor do Ressarcimento","Valor do Ressarcimento","Valor do Ressarcimento","@E 999,999,999.99","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","A","R","Ä","","","","","","","","   ","1"," ","","","","N","N","","","Valor atendimento para ressarcimento"})
AADD(aSX3,{"B0R","16","B0R_OPEUSR","C",   4, 0,"Oper. Usr","Oper.Usuario","User operat.","Operadora do Usuario","Operadora del Usuario","User operator","@R !.!!!","If(Empty(M->B0R_OPEUSR),.T.,PLSVLDINT(M->B0R_OPEUSR))","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","PLSINTPAD(RETCODUSR())","B89PLS", 1,"ÉÄ"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","Operadora do usuario"})
AADD(aSX3,{"B0R","17","B0R_CGC   ","C",  14, 0,"CNPJ/CPF Prf","CNPJ/CPF Prf","CNPJ/CPF Prf","CNPJ do Prestador do Serv","CNPJ do Prestador do Serv","CNPJ do Prestador do Serv","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","      ", 1,"˛¿"," "," "," ","N","A","R","Ä","","","","","","","","   ","1"," ","","","","N","N","","CNPJ do Prestador do ServiÁo"})
AADD(aSX3,{"B0R","18","B0R_AIHAPA","C",  13, 0,"AIH/APAC N.","AIH/APAC N.","AIH/APAC N.","Numero da AIH/APAC","Numero da AIH/APAC","Numero da AIH/APAC","@!",""				,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","N","A","R"," ","","","","","","","","   ","1"," ","","","","N","N","","Numero da AIH/APAC"})
AADD(aSX3,{"B0R","19","B0R_OPERDA","C",   4, 0,"Operad. RDA","Operad. RDA","RDA Operator","Operadora RDA","Operadora RDA","RDA Operator","@R !.!!!","If(Empty(M->B0R_OPERDA),.T.,PLSA092VR2())","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(Inclui,PLSINTPAD(),B0R->B0R_OPERDA)","B89PLS", 1,"ÉÄ"," "," "," "," ","V"," "," ","","","","","","","","   ","1","S","","","N","N","","","Operadora da Rede de Atendimento"})
AADD(aSX3,{"B0R","20","B0R_CODRDA","C",   6, 0,"Cod. Prest.","Cod. Prest.","Provid. Code","Codigo do prestador","Codigo del prestador","Provider code","@!","PLS550VLD(GetNewPar('MV_RDASUS','000001'))","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","GetNewPar('MV_RDASUS','000001')"," ", 1,"ÅÄ"," ","S"," "," "," "," "," ","","","","","","","","   ","1","S","","","S","N","","","CÛdigo da Rede de Atendimento"})
AADD(aSX3,{"B0R","21","B0R_NOMRDA","C",  40, 0,"Nome RDA","Nombre RDA","RDA name","Nome da RDA","Nombre RDA","RDA name","@!",""																,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(Inclui,Posicione('BAU',1,xFilial('BAU')+GetMV('MV_RDASUS'),'BAU_NOME'),B0R->B0R_NOMRDA)","      ", 1,"ÑÄ"," "," "," ","S","V"," "," ","","","","","","","","   ","1","S","","","N","N","","","Nome da Rede de Atendimento"})
AADD(aSX3,{"B0R","22","B0R_LOCATE","C",   6, 0,"Local","Local","Local","Local de Atendimento","Local de Atendimento","Local de Atendimento","@R !!!.!!!",""					,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(Inclui,Posicione('BB8',1,xFilial('BAU')+GetMV('MV_RDASUS'),'BB8_CODLOC+BB8_LOCAL'),B0R->B0R_LOCATE)","B0RBB8", 1,"ÑÄ"," "," "," "," ","A","R"," ","","","","","","","","   ","1","S","","","N","N","","","Local de Atendimento "})
AADD(aSX3,{"B0R","23","B0R_DESLOC","C",  40, 0,"Desc. Local","Desc. Local","Loc. descr.","Descricao local","Descripcion del Local","Location description","@!",""				,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(Inclui,Posicione('BB8',1,xFilial('BAU')+GetMV('MV_RDASUS'),'BB8_DESLOC'),B0R->B0R_DESLOC)","      ", 1,"ÑÄ"," "," "," "," ","V","R"," ","","","","","","","","   ","1","S","","","N","N","","","DescriÁ„o do Local de Atendimento"})
AADD(aSX3,{"B0R","24","B0R_CODLOC","C",   3, 0,"Local","Local","Location","Localidade","Localidad","Location","@R !!!.!!!",""													,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","If(Inclui,Posicione('BB8',1,xFilial('BAU')+GetMV('MV_RDASUS'),'BB8_CODLOC'),B0R->B0R_LOCATE)","B0RBB8", 1,"ÄÄ"," "," "," "," ","A","R"," ","","","","","","","","   ","1","S","","","N","N","","","CÛdigo do Local de Atendimento"})
AADD(aSX3,{"B0R","25","B0R_CODESP","C",   3, 0,"Especialidad","Especialidad","Specializat.","Especialidade","Especialidad","Specialization","@!","PLS550ESP()"				,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","", 1,"ÑÄ"," "," "," "," "," ","R"," ","","","","","","","","   ","1","S","","","S","N","","","CÛdigo da Especialidade"})
AADD(aSX3,{"B0R","26","B0R_DESESP","C",  40, 0,"Desc. Espec.","Desc. Espec.","Spec. descr.","Descricao Especialidade","Descripcion Especialidad","Spec. description","@!",""	,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"ÑÄ"," "," "," "," ","V","R"," ","","","","","","","","   ","1","S","","","N","N","","","DescriÁ„o da Especialidade"})
AADD(aSX3,{"B0R","27","B0R_TIPPRE","C",   3, 0,"Tipo da RDA","Tipo de RDA","RDA type","Tipo da RDA","Tipo de RDA","RDA type","@!","If(Empty(M->B0R_TIPPRE),.T.,BAG->(ExistCpo('BAG')))","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(Inclui,Posicione('BAU',1,xFilial('BAU')+GetMV('MV_RDASUS'),'BAU_TIPPRE'),B0R->B0R_TIPPRE)","B42PLS", 1,"ÑÄ"," "," "," "," ","V"," "," ","","","","","","PLSA550WHE()","","   ","1","S","","","N","N","","","Tipo da Rede de Atendimento"})
AADD(aSX3,{"B0R","30","B0R_SIGLA ","C",   7, 0,"Sigla C.R.","Sigla C.R.","SMB acronym","Conselho Sol","Consejo Sol","Requester's SMB","@!","ExistCpo('SX5','B7'+M->B0R_SIGLA,1)","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","GETMV('MV_PLSIGLA')","B7    ", 1,"ˇ¿"," "," "," "," ","A","R"," ","","","","","","","","   ","2","S","","","N","N","","","Sigla do Conselho do Solicitante"})
AADD(aSX3,{"B0R","34","B0R_USUARI","C",	  17, 0,"Matric. Usr.","Matric. Usr.","User Regist.","Matric. Usr.","Matric. Usr.","User Regist.",'@!',""								,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V"," "," ","","","","","","","","   ","1","S","","","N","N","","","Matricula do Usu·rio"})
AADD(aSX3,{"B0R","35","B0R_CODEMP","C",   4, 0,"Grp/Empresa","Grp/Empresa","Grp/Company","Grupo/Empresa","Grupo/Empresa","Group/Company","@!",""								,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","CÛdigo do grupo empresa"})
AADD(aSX3,{"B0R","36","B0R_MATRIC","C",   6, 0,"MatrÌcula","Matricula","Registration","Matricula","Matricula","Registration","@!",""											,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","MatrÌcula"})
AADD(aSX3,{"B0R","37","B0R_TIPREG","C",   2, 0,"Tipo de Reg.","Tipo de Reg.","Record Type","Tipo Registro","Tipo Registro","Record Type","@!",""								,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","Tipo de Registro"})
AADD(aSX3,{"B0R","38","B0R_CPFUSR","C",  11, 0,"CPF Usu·rio","CPF Usuario","User CPF","CPF Usuario","CPF Usuario","User CPF","@!",""											,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","CPF do Usu·rio"})
AADD(aSX3,{"B0R","39","B0R_IDUSR ","C",  11, 0,"Iden Usu·rio","Iden Usuari","User Iden","Identidade Usuario","Identidad Usuario","User Identity","@!",""						,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","S","N","","","Identidade do Usuario"})
AADD(aSX3,{"B0R","40","B0R_DATNAS","D",   8, 0,"Dt.Nasc.Usr.","Fc.Nac.Usr.","Dt.Birth.Usr","Data Nascimento Usuario","Fecha Nacimiento Usuario","Date of Birth User","@D",""	,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","Data de Nascimento do Usuario"})
AADD(aSX3,{"B0R","41","B0R_DIGITO","C",   1, 0,"DÌgito","Digito","Digit","Digito","Digito","Digit","@!",""																	,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","Digito Verificador"})
AADD(aSX3,{"B0R","42","B0R_CONEMP","C",  12, 0,"Cont.Empresa","Cont.Empresa","Company Cont","Contrato Empresa","Contrato Empresa","Company Contract","@!",""					,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","CÛdigo Contrato Empresa"})
AADD(aSX3,{"B0R","43","B0R_VERCON","C",   3, 0,"Vers„o Emp.","Vers. Empr.","Version Com","Versao Empresa","Version Empresa","Version Company","@!",""							,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","Vers„o do Contrato Empresa"})
AADD(aSX3,{"B0R","44","B0R_SUBCON","C",   9, 0,"SubContrato","Subcontrato","Subcontract","SubContrato","Subcontrato","Subcontract","@!",""									,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","CÛdigo do Sub-Contrato"})
AADD(aSX3,{"B0R","45","B0R_VERSUB","C",   3, 0,"Vers„o Subc.","Vers. Subc.","Sub-c. vers.","Versao Subcontrato","Version Subcontrato","Sub-contract version","@!",""			,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","Vers„o do Sub-Contrato"})
AADD(aSX3,{"B0R","46","B0R_MATVID","C",   8, 0,"Matric.Vida","Matric.Vida","Ins.P.Reg.","Matricula Vida","Matricula Vida","Insured Person Regist.","@!",""							,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","S","N","","","Matricula da Vida"})
AADD(aSX3,{"B0R","47","B0R_MATUSA","C",   1, 0,"Matr.Usada","Matr.Usada","Reg.Used","Matricula Usada no Movto","Matricula Usada en Mov.","Regist.Used for Reason","@!",""		,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," "," ","V"," "," ","","1=Matricula Principal;2=Matricula Antiga","1=Matricula Principal;2=Matricula Antigua","1=Main Registration;2=Old Registration","","","","   ","2","S","","","N","N","","","Matricula Usada no Movimento"})
AADD(aSX3,{"B0R","48","B0R_CODLDP","C",   4, 0,"Cd.Local Dig","Cd.Local Dig","Typ.Loc.Code","Codigo Local Digitacao","Codigo Local Digitacion","Typing location code","@!",""	,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","      ", 1,"ÄÄ"," "," "," "," ","V"," "," ","","","","","","","","   ","1","S","","","N","N","","","CÛdigo do Local da DigitaÁ„o"})
AADD(aSX3,{"B0R","49","B0R_CODPEG","C",   8, 0,"Cd.PEG","Cd.PEG","PEG Code","Codigo PEG","Codigo PEG","PEG Code","@!",""														,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","      ", 1,"ÄÄ"," "," "," "," ","V"," "," ","","","","","","","","   ","1","S","","","N","N","","","Codigo da PEG"})
AADD(aSX3,{"B0R","50","B0R_NUMERO","C",   8, 0,"N˙mero Guia","Numero form.","Form number","Numero da Movimentacao","Numero de Movimiento","Movement number","@!",""			,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","      ", 1,"ÄÄ"," "," "," ","S","V"," "," ","","","","","","","","   ","1","S","","","N","N","","","Numero da MovimentaÁ„o"})
AADD(aSX3,{"B0R","51","B0R_DTALTA","D",   8, 0,"Data Saida","Fch.Salida","Exit date","Data Saida","Fecha de Salida","Exit date","@D","( dtos(M->B0R_DTALTA) >= dtos(M->B0R_DATPRO) ) .And. ( dtos(M->B0R_DTALTA) <= dtos(dDataBase) )","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛A"," ","S"," ","S"," "," "," ","","","","","","","","   ","2","S","","","N","N","","","Data da Alta"})
AADD(aSX3,{"B0R","52","B0R_MESPAG","C",   2, 0,"MÍs Pagto","Mes de Pago","Month Pymt","Mes de Pagamento","Mes de Pago","Month Payment","@!",""										,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","MÍs de Pagamento"})
AADD(aSX3,{"B0R","53","B0R_ANOPAG","C",   4, 0,"Ano Pagto","Ano Pago","Payment year","Ano de Pagamento","Ano Pago","Payment year","@!",""											,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","Ano de Pagamento"})
AADD(aSX3,{"B0R","54","B0R_QTDEVE","N",   3, 0,"Qtd Eventos","Cant Eventos","Nbr.ofEvents","Qtd de Eventos","Ctd Eventos","Number of events","999",""							,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","1","      ", 1,"˛¿"," "," "," ","S","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","Quantidade de Eventos"})
AADD(aSX3,{"B0R","55","B0R_TIPGUI","C",   2, 0,"Tipo de Guia","Tipo de Guia","Form type","Tipo de Guia","Tipo de Guia","Form type","@!",""									,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","      ", 1,"ÄÄ"," "," "," "," ","V"," "," ","","","","","","","","   ","2","S","","","N","N","","","Tipo de Guia"})
AADD(aSX3,{"B0R","56","B0R_REGINT","C",   1, 0,"Regime Inter","Regimen Int.","Hospit. sys.","Regime InternaÁ„o","Regimen Internacion","Hospitalization system","@!","Pertence('123')","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛A"," "," "," ","N","A","R"," ","","1=Hospitalar;2=Hospital-Dia;3=Domiciliar","1=Hospitalar;2=Hospital-Dia;3=Domiciliar","1=Hospital;2=Day hospital;3=Home","","","","   ","2","N","","","N","N","","","Regime InternaÁ„o "})
AADD(aSX3,{"B0R","57","B0R_DTDIG1","D",   8, 0,"Dt.Digitacao","Fecha digit.","Typing date","Data digitacao","Fecha digitacion","Typing date","@D",""							,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","dDataBase","      ", 1,"ÑÄ"," "," "," ","N","V","R"," ","","","","","","","","   ","1","N","","","N","N","N","","Data de Digitacao"})
AADD(aSX3,{"B0R","58","B0R_ARQIMP","C",  55, 0,"Arq.Imp XML","Arch.Imp.XML","XML I. File","Arquivo ImportaÁ„o XML","Archivo importacion XML","XML Import File","@!",""		,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V","R"," ","","","","","","","","   ","1","S","","","N","N","","","Arquivo ImportaÁ„o do XML"})
AADD(aSX3,{"B0R","59","B0R_NOMUSR","C",  70, 0,"Nome Usuario","Nomb Usuario","User name","Nome Usuario","Nomb Usuario","User name","@!",""										,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V"," "," ","","","","","","","","034","1","S","","","S","N","N","","Nome do Usu·rio"})

// Cria campo na tabela B0W
AADD(aSX3,{"B0W","01","B0W_FILIAL","C",   FWSizeFilial(), 0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal","Branch","",""										,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","      ", 1			   			,"ÄÄ"," "," "," "," ","V"," "," ","","","","","","","","033"," ","S","","","N","N","","","Filial do Sistema"})
//AADD(aSX3,{"B0W","02","B0W_IMGSTA","C",   7, 0,"Img Status","Img Status","†","Image Status","Imagen Estatus","Image Status","@BMP",""											,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(Inclui,'DISABLE',If(B0W->B0W_STATUS=='1','ENABLE','DISABLE'))","      ", 1,"ÑÄ"," "," "," "," ","V","V"," ","","","","","","","","   "," ","S","","","N","N","","","Imagem do Status"})
AADD(aSX3,{"B0W","02","B0W_IMGSTA","C",   7, 0,"           ","           ","           ","Image Status","Imagen Estatus","Image Status","@BMP",""								,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(EMPTY(B0W->B0W_CODPRO),'DISABLE','ENABLE')","      ", 1,"ÑÄ"," "," "," "," ","V","V"," ","","","","","","","","   "," ","S","","","N","N","","","Imagem do Status"})
AADD(aSX3,{"B0W","03","B0W_CODIGO","C",   8, 0,"Atendimento","Atendimento","Atendimento","Codigo do Atendimento","Codigo do Atendimento","Codigo do Atendimento","@!",""		,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1			   			,"ÄÄ"," "," "," ","N","V"," "," ","","","","","","","","   "," ","S","","","N","N","","","CÛdigo do Atendimento"})
AADD(aSX3,{"B0W","04","B0W_SEQUEN","C",   3, 0,"Sequencia","Secuencia","Sequence","Sequencia","Secuencia","Sequence","@!",""													,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","PLS552SEQ()","      ", 1  			,"ÑÄ"," "," "," "," ","V"," "," ","","","","","","","","   "," ","S","","","N","N","","","SequÍncia do Procedimento"})
AADD(aSX3,{"B0W","05","B0W_CDPADP","C",   2, 0,"Tab.Pd.TUNEP","Tab.Pd.TUNEP","Tab.Pd.TUNEP","Codigo Tipo Padrao TUNEP","Codigo Tipo Padrao TUNEP","Codigo Tipo Padrao TUNEP","@!","BR4->(ExistCpo('BR4',M->B0W_CDPADP,1))","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","GetNewPar('MV_TABSSUS','10')","B41PLS", 1,"ÑÄ"," "," "," ","S","V"," ","Ä","","","","","","","","   "," "," ","","","","","","","CÛdigo Tipo Padr„o da TUNEP"})
AADD(aSX3,{"B0W","06","B0W_TUNEP ","C",  16, 0,"Cod. Tunep","Cod. Tunep","Cod. Tunep","Codigo Tabela TUNEP","Codigo Tabela TUNEP","Codigo Tabela TUNEP","@!",""				,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†",""," ", 1				   			,"ÑÄ"," "," "," ","S","V"," ","Ä","","","","","","","","   "," "," ","","","","","","","CÛdigo da Tabela da TUNEP"})
AADD(aSX3,{"B0W","07","B0W_DSTUNE","C",  50, 0,"Desc. TUNEP","Desc. TUNEP","Desc. TUNEP","Descricao Codigo TUNEP","Descricao Codigo TUNEP","Descricao Codigo TUNEP","@!",""	,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(Inclui,'',Posicione('BR8',1,xFilial('BR8')+B0W->B0W_CDPADP+B0W->B0W_TUNEP ,'BR8_DESCRI'))","      ", 1,"ÑÄ"," "," "," ","S","V","V"," ","","","","","","","Posicione('BR8',1,xFilial('BR8')+B0W->B0W_CDPADP+B0W->B0W_TUNEP,'BR8_DESCRI')","   "," ","S","","","N","N","","","DescriÁ„o da Tabela da TUNEP"})
AADD(aSX3,{"B0W","08","B0W_CODPAD","C",   2, 0,"Cod. Tab. Pd","Cod. Tab. Es","St .Tb. Code","Cod Tabela Padrao","Cd Tb","Standard Table Code","@!",""							,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","GETMV('MV_PLSTBPD')","B41PLS", 1	,"ÑÄ"," "," "," ","S","V"," "," ","","","","","","","","   "," ","S","","","N","N","","","CÛdigo Tabela Padr„o"})
AADD(aSX3,{"B0W","09","B0W_CODPRO","C",  16, 0,"Cod. Proc.","Cod. Proc.","Proc. code","Codigo Procedimento","Codigo Procedimiento","Procedure code","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","B0WBR8", 1											,"ÑÄ"," ","S"," ","S","V"," "," ","","","","","","","","   "," ","S","","","N","N","","","CÛdigo do Procedimento"})
AADD(aSX3,{"B0W","10","B0W_DESPRO","C",  50, 0,"Desc. Proc.","Desc. Proc.","Proc. Descr.","Descricao","Descripcion","Description","@!",""										,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(Inclui,'',Posicione('BR8',1,xFilial('BR8')+B0W->B0W_CODPAD+B0W->B0W_CODPRO,'BR8_DESCRI'))","      ", 1,"ÑÄ"," "," "," ","S","V","V"," ","","","","","","","Posicione('BR8',1,xFilial('BR8')+B0W->B0W_CODTAB+B0W->B0W_CODPRO,'BR8_DESCRI')","   "," ","S","","","N","N","","","DescriÁ„o do Procedimento"})
AADD(aSX3,{"B0W","11","B0W_QTDPRO","N",   7, 2,"Qtd","Cant.","Qty.","Quantidade","Cant.","Qty.","9999.99",""			  														,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","1","      ", 1						,"ÑÄ"," "," "," ","S","V"," ","Ä","","","","","","","","   "," ","S","","","N","N","","","Quantidade de Procedimento"})
AADD(aSX3,{"B0W","12","B0W_VLRAPR","N",  17, 2,"Vlr.Apres.","Vlr. Pres.","Pres. Vl.","Vlr Apresentado Pagamento","Vlr Presentado Pago","Value for Payment","@E 999,999,999.99","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1					,"ÑÄ"," "," "," "," ","V"," ","Ä","","","","","","","","   "," ","S","","","N","N","","","Valor Apresentado Pagamento"})
AADD(aSX3,{"B0W","13","B0W_DATPRO","D",   8, 0,"Data Proced.","Fch. Proced.","Proced. date","Data Procedimento","Fecha Evento","Event date","@D",""							,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(Inclui,M->B0R_DATEVE,B0W->B0W_DATPRO)","      ", 1,"ÑÄ"," "," "," ","S","V","R"," ","","","","","","","","   "," ","S","","","N","N","N","","","Data do Procedimento"})
AADD(aSX3,{"B0W","14","B0W_STATUS","C",   1, 0,"Status","Estatus","Status","Status","Estatus","Status","@!",""																,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'1'","      ", 1					,"ÑÄ"," "," "," ","N","V"," "," ","","1=Autorizada;2=Atendimento Incompleto;3=Cancelado;4=Gerado Processamento de Contas","","","","","","   "," ","S","","","N","N","N","","","Status do Atendimento"})
AADD(aSX3,{"B0W","15","B0W_CODLDP","C",   4, 0,"Cd Lc Dig PG","Cd Lc Dig PG","PG Tp Lc Cd","Codigo Local Dig PEG","Codigo Local Dig PEG","PEG Typ.Local Code","@!",""			,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1						,"ÄÄ"," "," "," "," ","V"," "," ","","","","","","","","   "," ","S","","","N","N","","","CÛdigo Local DigitaÁ„o da PEG"})
AADD(aSX3,{"B0W","16","B0W_CODPEG","C",   8, 0,"Codigo PEG","Codigo PEG","PEG code","Codigo PEG","Codigo PEG","PEG code","@!",""												,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1						,"ÄÄ"," "," "," "," ","V"," "," ","","","","","","","","   "," ","S","","","N","N","","","CÛdigo da PEG"})
AADD(aSX3,{"B0W","17","B0W_NUMERO","C",   8, 0,"Numero Guia","N∫ Form.","Form Nbr.","Numero Guia","Numero Formulario","Form Number","@!",""									,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1						,"ÄÄ"," "," "," "," ","V"," "," ","","","","","","","","   "," ","S","","","N","N","","","Numero da Guia"})
AADD(aSX3,{"B0W","18","B0W_OPEMOV","C",   4, 0,"Operadora","Operadora","Operator","Operadora","Operadora","Operator","@!",""													,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1						,"˛A"," "," "," ","S","V"," "," ","","","","","","","","   "," ","S","","","N","N","","","CÛdigo da Operadora"})
AADD(aSX3,{"B0W","19","B0W_DESINC","C", 250, 0,"Desc Increm.","Desc Increm.","Desc Increm.","DescriÁ„o Incremento","DescriÁ„o Incremento","DescriÁ„o Incremento","@!",""		,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1						,"˛¿"," "," "," ","N","V","R"," ","","","","","","","","   "," "," ","","","","N","N","","DescriÁ„o do Incremento do Procedimento XML"})

// Cria campo na tabela B0O
AADD(aSX3,{"B0O","01","B0O_FILIAL","C",  FWSizeFilial(), 0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal","Branch of the System","@!",""							,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","      ", 1,"˛¿"," "," "," ","N","V","R"," ","","","","","","","","   ","1"," ","","","","N","N","","Filial do Sistema"})
AADD(aSX3,{"B0O","02","B0O_IDANS" ,"C",  14, 0,"Ident. ANS.","Ident. ANS.","Ident. ANS.","Identificador ANS","Identificador ANS","Identificador ANS","@!",""					,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V","R"," ","","","","","","","","   ","1"," ","","","","N","N","","Identificador ANS do XML"})
AADD(aSX3,{"B0O","03","B0O_MESPRO","C",   2, 0,"Mes Processo","Mes Processo","Mes Processo","Mes do Processo","Mes do Processo","Mes do Processo","@!",""		   				,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V","R"," ","","","","","","","","   ","1"," ","","","","N","N","","MÍs do Processamento"})
AADD(aSX3,{"B0O","04","B0O_ANOPRO","C",   4, 0,"Ano Processo","Ano Processo","Ano Processo","Ano do Processo","Ano do Processo","Ano do Processo","@!",""		   				,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V","R"," ","","","","","","","","   ","1"," ","","","","N","N","","Ano do Processamento"})
AADD(aSX3,{"B0O","05","B0O_QTDPRO","N",   7, 2,"Qtd Atend.","Qtd Atend.","Qtd Atend.","Qtde. Atendimento","Qtde. Atendimento","Qtde. Atendimento","9999.99",""				,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V","R"," ","","","","","","","","   ","1"," ","","","","N","N","","Quantidade de Processos"})
AADD(aSX3,{"B0O","06","B0O_STATUS","C",   1, 0,"Status","Status","Status","Status do Processo","Status do Processo","Status do Processo","",""			   					,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V","R"," ","","1=Nao Iniciado;2=Parcialmente Transferido;3=Totalmente Transferido","","","","","","   ","1"," ","","","","N","N","","Status do Processo"})
AADD(aSX3,{"B0O","07","B0O_DTXML" ,"D",   8, 0,"Data XML","Data XML","Data XML","Data do XML","Data do XML","Data do XML","@D",""								 				,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V","R"," ","","","","","","","","   ","1"," ","","","","N","N","","Data do XML"})
AADD(aSX3,{"B0O","08","B0O_HRXML" ,"C",   4, 0,"Hora XML","Hora XML","Hora XML","Hora do XML","Hora do XML","Hora do XML","@R !!:!!",""					  					,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","      ", 1,"˛¿"," "," "," ","S","V","R"," ","","","","","","","","   ","1"," ","","","","N","N","","Hora do XML"})

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza SX3                                                               |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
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
				cHelp1 := Iif(Len(aSX3[i]) > 42,aSX3[i,43],"")
				cHelp2 := Iif(Len(aSX3[i]) > 43,aSX3[i,44],"")
				cHelp3 := Iif(Len(aSX3[i]) > 44,aSX3[i,45],"")
				cHelp4 := Iif(Len(aSX3[i]) > 45,aSX3[i,46],"")
				cHelp5 := Iif(Len(aSX3[i]) > 46,aSX3[i,47],"")
				cHelp6 := Iif(Len(aSX3[i]) > 47,aSX3[i,48],"")
				cCampo := aSX3[i,3]
				
				PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
				{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
				{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
			Endif
		Next j
		
		SX3->( dbCommit() )
		SX3->( MsUnLock() )
		IncProc("Atualizando Dicion·rio de Dados...")
	EndIf
next i

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)  //
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10)  //
EndIf

Return(cTexto)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥PlsAtuSXB  ≥ Autor ≥Luciano Aparecido     ≥ Data ≥25/10/2007≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ 															  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao 												  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function PlsAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''
Local cAlias         := ''

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

AADD(aSXB,{"B0RBB8","1","01","DB","Locais Atendimentos ","Locais Atendimentos ","Locais Atendimentos ",'BB8                                                                                                                                                                                                                                                       ',''})
AADD(aSXB,{"B0RBB8","2","01","01","Codigo + Operadora  ","Codigo + Operadora  ","Code + Operator + Pl",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"B0RBB8","4","01","01","Codigo Local        ","Codigo Local        ","Place Code          ",'BB8_CODLOC                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"B0RBB8","4","01","02","Desc. Local         ","Desc. Local         ","Loc. Descr.         ",'BB8_DESLOC                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"B0RBB8","4","01","03","Endereco            ","Direccion           ","Address             ",'BB8_END                                                                                                                                                                                                                                                   ',''})
AADD(aSXB,{"B0RBB8","4","01","04","Numero              ","Numero              ","Number              ",'BB8_NR_END                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"B0RBB8","4","01","05","Complemento         ","Complemento         ","Complement          ",'BB8_COMEND                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"B0RBB8","4","01","06","Municipio           ","Municipio           ","City                ",'BB8_MUN                                                                                                                                                                                                                                                   ',''})
AADD(aSXB,{"B0RBB8","4","01","07","Bairro              ","Barrio              ","District            ",'BB8_BAIRRO                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"B0RBB8","4","01","08","Estado              ","Estado              ","State               ",'BB8_EST                                                                                                                                                                                                                                                   ',''})
AADD(aSXB,{"B0RBB8","4","01","09","Telefone            ","Telefono            ","Telephone           ",'BB8_TEL                                                                                                                                                                                                                                                   ',''})
AADD(aSXB,{"B0RBB8","5","01","  ","                    ","                    ","                    ",'BB8->(BB8_CODLOC+BB8_LOCAL)                                                                                                                                                                                                                               ',''})
AADD(aSXB,{"B0RBB8","6","01","  ","                    ","                    ","                    ",'BB8->(BB8_CODIGO) == M->B0R_CODRDA                                                                                                                                                                                                                        ',''})
AADD(aSXB,{"B0WBR8","1","01","RE","Tabela Padrao       ","Tabela Padrao       ","Tabela Padrao       ",'BR8                                                                                                                                                                                                                                                       ',''})
AADD(aSXB,{"B0WBR8","2","01","01","Descr. Procedimento ","Descr. Procedimento ","Descr. Procedimento ",'PLSPESPROC(M->B0W_CODPAD,.F.)                                                                                                                                                                                                                             ',''})
AADD(aSXB,{"B0WBR8","5","01","  ","                    ","                    ","                    ",'BR8_CODPSA                                                                                                                                                                                                                                                ',''})

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	If  !Empty(aSXB[i][1])
		If  SXB->(dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]))
			SXB->(RecLock("SXB",.F.))
		Else
			SXB->(RecLock("SXB",.T.))
		Endif
		
		lSXB	:= .T.
		If !(aSXB[i,1]$cAlias)
			cAlias += aSXB[i,1]+"/"
		EndIf

		For j:=1 To Len(aSXB[i])
			If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
			EndIf
		Next j

		dbCommit()
		SXB->(MsUnLock())
		IncProc("Atualizando Dicionario de Dados...("+aSXB[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSXB
	cTexto := 'Consultas criadas para as seguintes tabelas '+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX6  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX6()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.


aRegs  := {}

AADD(aRegs,{Space(FWSizeFilial()),"MV_TABSSUS","C","Codigo do Tipo de Tabela de Saude referente a Tabe","                                                  ","                                                  ","la da TUNEP utilizada para valorizar os procedimen_","                                                  ","                                                  ","tos de ressarcimento ao SUS.                     ","                                                  ","                                                  ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{Space(FWSizeFilial()),"MV_CDTUNEP","C","Codigo da Operadora+Tabela Dinamica de Eventos re_","                                                  ","                                                  ","ferente a tabela da TUNEP utilizada para valorizar ","                                                  ","                                                  ","os procedimentos do ressarcimento ao SUS.        ","                                                  ","                                                  ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{Space(FWSizeFilial()),"MV_RDASUS ","C","Codigo da RDA correspondente a ANS para onde as   ","                                                  ","                                                  ","guias deverao ser geradas no Processamento de Contas e conse","                                                  ","                                                  ","quentemente o pagamento da mesma.                ","                                                  ","                                                  ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{Space(FWSizeFilial()),"MV_CDLCSUS","C","Codigo do Local Padrao de digitacao para as Guias ","                                                  ","                                                  ","oriundas do processo de Ressarcimento ao SUS.      ","                                                  ","                                                  ","                                                 ","                                                  ","                                                  ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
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
			If !lInclui .AND. AllTrim(Field(j)) == "X6_CONTEUD"
		 		Loop
		    Else
		    	FieldPut(j,aRegs[i,j])
		    EndIf
		Endif
  	Next
	MsUnlock()
Next i

aRegs  := {}



RestArea(aArea)
Return('SX6 : ' + cTexto  + CHR(13) + CHR(10)) 



/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥PlsAtuSX7 ∫Autor  ≥Microsiga           ∫ Data ≥  08/04/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function PlsAtuSX7()
Local cTexto    := Space(0)
Local lSX7      := .F.
Local aSX7      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}

AADD(aSX7,{"B0R_CODRDA","001","BAU->BAU_TIPPRE                                                                                     ","B0R_TIPPRE","P","N","   ", 0,"                                                                                                    ","                                        ","S"})

ProcRegua(Len(aSX7))

dbSelectArea("SX7")
SX7->(DbSetOrder(1))

cTexto += "Indices atualizados  : "+CHR(13)+CHR(10) //"Indices atualizados  : " STR0001

For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i,1])
		If  SX7->(dbSeek(aSX7[i,1]+aSX7[i,2]))
			SX7->(RecLock("SX7",.F.))
		Else
			SX7->(RecLock("SX7",.T.))
		Endif
		
		lSX7 := .T.
		If !(aSX7[i,1]$cAlias)
			cAlias += aSX7[i,1]+"/"
		EndIf

		For j:=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSX7[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j

		dbCommit()
		SX7->(MsUnLock())
		IncProc("Atualizando Parametros do Sistema...("+aSX7[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSX7
	cTexto := 'Os seguintes parametros foram criados: '+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥PlsAtuSXA ∫Autor  ≥Microsiga           ∫ Data ≥  08/04/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function PlsAtuSXA()
Local cTexto    := Space(0)
Local lSXA      := .F.
Local aSXA      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''

aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}

AADD(aSXA,{"B0R","1","Ressarcimento                 ","                              ","                              ",'S'})
AADD(aSXA,{"B0R","2","Atendimentos                  ","                              ","                              ",'S'})

ProcRegua(Len(aSXA))

dbSelectArea("SXA")
SXA->(DbSetOrder(1))

cTexto += "Indices atualizados  : "+CHR(13)+CHR(10) //"Indices atualizados  : " STR0001

For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i,1])
		If  SXA->(dbSeek(aSXA[i,1]+aSXA[i,2]))
			SXA->(RecLock("SXA",.F.))
		Else
			SXA->(RecLock("SXA",.T.))
		Endif
		
		lSXA	:= .T.
		If !(aSXA[i,1]$cAlias)
			cAlias += aSXA[i,1]+"/"
		EndIf

		For j:=1 To Len(aSXA[i])
			If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXA[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXA[i,j])
			EndIf
		Next j

		dbCommit()
		SXA->(MsUnLock())
		IncProc("Atualizando Parametros do Sistema...("+aSXA[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSXA
	cTexto := 'Os seguintes parametros foram criados: '+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)
