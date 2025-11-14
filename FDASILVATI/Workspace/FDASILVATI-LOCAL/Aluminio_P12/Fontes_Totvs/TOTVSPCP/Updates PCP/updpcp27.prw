#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FILEIO.CH' 
#INCLUDE 'UPDPCP27.CH'
#DEFINE PULALINHA CHR(13)+CHR(10)

//-------------------------------------------------------------------
/*/{Protheus.doc} UPDPCP27
Update para acertar o campo B1_BASE2 com os conjuntos relacionados ao produto.

@author Ricardo Prandi
@since 23/09/2014
@version P11
/*/
//-------------------------------------------------------------------
User Function updpcp27()

Local lGravouLog := .F.
Local nTela	   := 0
Local nTamEmp	   := 0
Local nTamUni	   := 0
Local nTamFil	   := 0
Local oOk        := LoadBitmap( GetResources(), "LBOK" )
Local oNOk       := LoadBitmap( GetResources(), "LBNO" )
Local oList	   := NIL
Local cAux		   := ""
Local cTeste     := ""

Private __cInterNet:= Nil
Private aEmpresas  := {}

Private cTitulo    := STR0001 //"Atualização dos conjuntos relacionados ao produto" 
Private cAcao      := STR0002 //"Grava os conjuntos relacionados ao produto no campo B1_BASE2" 
Private cArqEmp    := 'SIGAMAT.EMP'
Private cApresenta := ''
Private cTerAceite := ''
Private cLogUpdate := ''


Private lConcordo  := .F.

Private nAtuTotal  := 0
Private nAtuParci  := 0

Private oTitulo
Private oAcao

Private oEmpAtu
Private oSelEmp

Private oMemo1
Private oMemo2
Private oMemo4

Private oDlgUpd

Private oPanel1
Private oPanel2
Private oPanel3
Private oPanel4
Private oPanel5

Private oMtTotal
Private oMtParci

Private oAtuTotal

Private oApresenta

Private oTerAceite
Private oChkAceite

Private oBtnAvanca
Private oBtnCancelar
Private oBtnMark

cApresenta := STR0004 + PULALINHA //"Este programa destina-se às empresas que utilizam o conceito de configurador de produto do PCP e desejam relacionar os conjutos aos produtos criados automaticamente."

cTerAceite := STR0003 + PULALINHA //"Antes de iniciar o processamento, leia integralmente o termo a seguir. Somente depois de aceitá-lo o processo poderá ser iniciado."                                                                                                                                                                                                                                                                                                                                                                                
//cTerAceite += PULALINHA
cTerAceite += Replicate("-",65) +PULALINHA
cTerAceite += PULALINHA
cTerAceite += STR0005 +PULALINHA //"Este programa tem como objetivo relacionar os conjuntos utilizados na criação do produto no campo B1_BASE2."
cTerAceite += PULALINHA
cTerAceite += STR0006 +PULALINHA //"Os registros serão atualizados automaticamente, e após o processamento o sistema não irá permitir excluir itens de conjuntos que já foram utilizados para a criação de produtos."
cTerAceite += PULALINHA
cTerAceite += STR0007 +PULALINHA //"Eventuais falhas durante o processamento serão registradas em um arquivo de log para visualização ao término desta rotina."
cTerAceite += PULALINHA
cTerAceite += STR0008 +PULALINHA //"IMPORTANTE:"
cTerAceite += PULALINHA
cTerAceite += STR0009 +PULALINHA //"As informações processadas nesse programa são:"
cTerAceite += PULALINHA

cTerAceite += STR0010 +PULALINHA //"- Operaçãos do roteiro"
cTerAceite += STR0011 +PULALINHA //"- Recursos alternativos da operação"

//Abre o arquivo de Empresas de forma compartilhada 
If !OpenSM0(.T.)
	Final(STR0012) //"SIGAMAT.EMP com problemas"
EndIf     
SM0->(dbGotop())
While !SM0->(EOF())
	If !SM0->(Deleted())
		cAux    := If(Empty(SM0->M0_LEIAUTE),"FF",SM0->M0_LEIAUTE)
		nTamEmp := 0
		nTamUni := 0
		nTamFil := 0
		While !Empty(cAux)
			If Substr(cAux,1,1) == "E"
				nTamEmp++
			ElseIf Substr(cAux,1,1) == "U"
				nTamUni++
			ElseIf Substr(cAux,1,1) == "F"
				nTamFil++
			EndIf
			cAux := Substr(cAux,2)
		End
		aAdd(aEmpresas, {.F.,SM0->M0_CODIGO,Substr(SM0->M0_CODFIL,1,nTamEmp),Substr(SM0->M0_CODFIL,1+nTamEmp,nTamUni),Substr(SM0->M0_CODFIL,1+nTamEmp+nTamUni,nTamFil),SM0->M0_FILIAL})
	EndIf
	SM0->(dbSkip())
End

DEFINE DIALOG oDlgUpd TITLE STR0013 FROM 0, 0 TO 22, 75 SIZE 550, 400 PIXEL //"SIGAPCP - Atualização recursos alternativos"
@ 000,000 BITMAP oBmp RESNAME 'Login' OF oDlgUpd SIZE 095, oDlgUpd:nBottom NOBORDER WHEN .F. PIXEL
@ 005,070 SAY oTitulo VAR cTitulo OF oDlgUpd PIXEL FONT (TFont():New('Arial',0,-13,.T.,.T.))
@ 015,070 SAY oAcao VAR cAcao OF oDlgUpd PIXEL
@ 185,140 BUTTON oBtnCancelar PROMPT STR0014 SIZE 60,14 ACTION If(oBtnCancelar:cCaption == STR0014,oDlgUpd:End(),GravaLog(.T.,cLogUpdate,@lGravouLog)) OF oDlgUpd PIXEL //"Cancelar"
@ 185,210 BUTTON oBtnAvanca   PROMPT STR0015  SIZE 60,14 ACTION If(oBtnAvanca:cCaption  == STR0016,(GravaLog(.F.,cLogUpdate,lGravouLog),oDlgUpd:End()),SelePanel(@nTela)) OF oDlgUpd PIXEL //"Avançar"//'&Finalizar'
oDlgUpd:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )

oPanel1 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 150, .F.,.T. )
@ 002,005 SAY oApresenta VAR STR0017 OF oPanel1 FONT (TFont():New('Arial',0,-13,.T.,.T.)) PIXEL //"Bem-Vindo!"
@ 015,005 GET oMemo1     VAR cApresenta  OF oPanel1 MEMO PIXEL SIZE 180,100 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo1:lReadOnly := .T.

oPanel2 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 150, .F.,.T. )
@ 002,005 SAY oTerAceite VAR STR0018 OF oPanel2 FONT (TFont():New('Arial',0,-13,.T.,.T.)) PIXEL //"Atenção:"
@ 015,005 GET oMemo2     VAR cTerAceite  OF oPanel2 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
@ 107,107 CheckBox oChkAceite VAR lConcordo PROMPT STR0019 SIZE 80,10 Of oPanel2 PIXEL //"Sim, li e aceito o termo acima."
oMemo2:lReadOnly   := .T.
oChkAceite:bChange := {|| Concordo(lConcordo)}

oPanel3 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 150, .F.,.T. )

oList := TWBrowse():New( 05, 05, 190, 110,,{"",STR0020,STR0021,STR0022,STR0023,STR0024},,oPanel3,,,,,,,,,,,,.F.,,.T.,,.F.,,,)//"Descrição"//"Empresa"//"Filial"//"Grupo"//"Unidade"
oList:SetArray(aEmpresas)
oList:bLine := {|| {If(aEmpresas[oList:nAT,1],oOk,oNOK),aEmpresas[oList:nAt,2],aEmpresas[oList:nAT,3],aEmpresas[oList:nAT,4],aEmpresas[oList:nAT,5],aEmpresas[oList:nAT,6]}}
oList:bLDblClick := {|| aEmpresas[oList:nAt,1] := !aEmpresas[oList:nAt,1]}

oTButMarDe := TButton():New(00,00, ,oList,{|| MarcaTodos(oList)},8,10,,,.F.,.T.,.F.,,.F.,,,.F.)
                            
oPanel4 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 150, .F.,.T. )
@ 010,000 SAY oSay       VAR STR0025 OF oPanel4 PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))//"Atualizações Realizadas:"
@ 037,000 SAY oAtuTotal  VAR Space(40) OF oPanel4 PIXEL
@ 020,000 METER oMtTotal VAR nAtuTotal TOTAL 1000 SIZE 190, 15 OF oPanel4 UPDATE PIXEL

oPanel5 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 150, .F.,.T. )
@ 002,005 SAY oLogUpdate VAR STR0025 OF oPanel5 FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Atualizações Realizadas:"
@ 015,005 GET oMemo4     VAR cLogUpdate  OF oPanel5 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo4:lReadOnly   := .T.

ACTIVATE DIALOG oDlgUpd CENTER ON INIT SelePanel(@nTela)

Return Nil

/*------------------------------------------------------------------------//
//Programa:	SelePanel 
//Autor:		Ricardo Prandi         
//Data:		23/09/2014
//Descricao:	Controla a atualizacao das interfaces visuais 
//Parametros:	nTela - Numero da tela
//------------------------------------------------------------------------*/
Static Function SelePanel(nTela)
Local lRet := .T.

//Atualiza variaveis da janela principal
oTitulo:nLeft           := 120 
oTitulo:Refresh()
oAcao:nLeft             := 120 
oAcao:Refresh()
oBmp:lVisibleControl    := .T.
oPanel1:lVisibleControl := .F.
oPanel2:lVisibleControl := .F.
oPanel3:lVisibleControl := .F.
oPanel4:lVisibleControl := .F.
oPanel5:lVisibleControl := .F.

Do Case
	Case nTela == 0 //-- Apresentacao
		oPanel1:lVisibleControl := .T.
	Case nTela == 1 //-- Termo de aceite
		oPanel2:lVisibleControl := .T.
		oBtnAvanca:lActive      := .F.
	Case nTela == 2 //-- Selecao da empresa
		oPanel3:lVisibleControl := .T.
		cAcao                   := STR0026 //Selecione as filiais para atualização" 
		oAcao:Refresh() 
	Case nTela == 3 //-- Execucao do ajuste
	   If (aScan(aEmpresas,{|x| x[1]}) > 0)
			cAcao                   := STR0027 //"Execução da atualização"
			oAcao:Refresh() 
			oPanel4:lVisibleControl := .T.
			oBtnCancelar:lActive    := .F. //-- A partir deste ponto nao pode mais ser cancelado
			oBtnAvanca:lActive      := .F.
			AjustaTabs()
			oAtuTotal:cCaption      := STR0029 //"Atualização finalizada"
			oAtuTotal:Refresh()
			oBtnAvanca:lActive      := .T.
		Else
			lRet := .F.
			oPanel3:lVisibleControl := .T.
			Alert(STR0031) //"Selecione as filiais a serem processadas"
		EndIf
	Case nTela == 4
		cAcao                   := STR0029; oAcao:Refresh() //"Atualização finalizada!"
		oPanel5:lVisibleControl := .T.
		oBtnCancelar:cCaption   := STR0032 //"&Salvar Log"
		oBtnCancelar:lActive    := .T.
		oBtnAvanca:cCaption     := STR0033 //"&Finalizar"
EndCase

If lRet
	nTela ++
EndIf

Return Nil

/*------------------------------------------------------------------------//
//Programa:	OpenSM0 
//Autor:		Ricardo Prandi         
//Data:		23/09/2014
//Descricao:	Efetua a abertura do SM0 exclusivo 
//Parametros:	lCompart - Indica se é compartilhado
//------------------------------------------------------------------------*/
Static Function OpenSM0(lCompart)
Local lOpen      := .F.
Local nLoop      := 0

If Select('SM0') > 0
	dbSelectArea('SM0')
	dbCloseArea()
EndIf

For nLoop := 1 To 20
	dbUseArea(.T.,, 'SIGAMAT.EMP', 'SM0', lCompart, lCompart )
	If Select('SM0') > 0
		lOpen := .T.
		dbSetIndex('SIGAMAT.IND')
		Exit
	EndIf
	Sleep(500)
Next nLoop

Return lOpen

/*------------------------------------------------------------------------//
//Programa:	AbreEmpre 
//Autor:		Ricardo Prandi         
//Data:		23/09/2014
//Descricao:	Funcao que abre conexao para a empresa selecionada
//Parametros:	cCodEmp: Codigo da empresa								 
//			 	cCodFil: Codigo da filial								  
//			 	cModulo: Modulo
//------------------------------------------------------------------------*/
Static Function AbreEmpre(cCodEmp, cCodFil, cModulo)

RpcSetType(3) //-- Nao consome licensas
RpcSetEnv(cCodEmp, cCodFil,,,cModulo) //-- Inicializa as variaveis genericas e abre a empresa/filial

Return Nil

/*------------------------------------------------------------------------//
//Programa:	Concordo 
//Autor:		Ricardo Prandi         
//Data:		23/09/2014
//Descricao:	Funcao para controlar a marcacao do checkbox
//Parametros:	lConcordo: indica se o checkbox esta marcado ou nao	
//------------------------------------------------------------------------*/
Static Function Concordo(lConcordo)

If lConcordo
	oBtnAvanca:lActive := .T.
Else
	oBtnAvanca:lActive := .F.
EndIf

Return Nil

/*-------------------------------------------------------------------------/
//Programa:	GravaLog
//Autor:		Ricardo Prandi
//Data:		23/09/2014
//Descricao:	Funcao para gerar o arquivo de log do update. 
//Parametros:	lSalvaUsu: indica se abre dialog para o usuario digitar                        
//				cTexto:    texto a ser gravado no arquivo
//				lRet:      indica se o log ja foi gerado pelo usuario		           
//------------------------------------------------------------------------*/
Static Function GravaLog(lSalvaUsu, cTexto, lRet)
Local cFile  := ''
Local cMask	 := STR0045 //"Arquivos de Log (*.LOG) |*.log|"
Local nOcorr := 0 

If !lRet
	If lSalvaUsu
		cFile := cGetFile(cMask, '')
	EndIf	
	If Empty(cFile)
		cFile := 'PCP'+Right(CriaTrab(,.F.), 3)+'.LOG'
		Do While File(cFile)
			cFile := 'PCP'+Right(CriaTrab(,.F.), 3)+'.LOG'
		EndDo
		nOcorr := 1
	ElseIf !(Upper(Right(cFile, 3))=='.LOG')	
		cFile += '.LOG'
		nOcorr := 2
	EndIf
	
	lRet := MemoWrite(cFile, cTexto)
	
	If nOcorr == 1
		Aviso('UPDPCP22', STR0046 +cFile +STR0047, {'Ok'}) //" no diretorio dos SXs."//"Este LOG foi salvo automaticamente como "
	ElseIf nOcorr == 2
		Aviso('UPDPCP22',STR0048 +cFile +').', {'Ok'}) //"A extencao '.LOG' foi adicionada ao arquivo, que foi salvo do diretorio escolhido ("
	EndIf
EndIf	

Return Nil

/*-------------------------------------------------------------------------/
//Programa:	MarcaTodos
//Autor:		Ricardo Prandi
//Data:		23/09/2014
//Descricao:	Funcao para marcar todas as opções do browse. 
//Parametros:	oBrowse: objeto instanciado do browse                        
//------------------------------------------------------------------------*/
Static Function MarcaTodos(oBrowse)

If aScan(oBrowse:aArray, {|x| !x[1] }) > 0
	aEval(@oBrowse:aArray, {|x| x[1] := .T.})
Else
	aEval(@oBrowse:aArray, {|x| x[1] := .F.})
EndIf

oBrowse:Refresh()

Return NIL

/*------------------------------------------------------------------------//
//Programa:	AjustaTabs 
//Autor:		Ricardo Prandi         
//Data:		24/09/2014
//Descricao:	Funcao principal do UPD	
//------------------------------------------------------------------------*/
Static Function AjustaTabs()
Local nX         := 0
Local nEmp       := 0
Local nIniEmp	   := 0
Local aCalend    := {}
Local aErros     := {}
Local cRoteiro   := ""
Local cErro	   := ""
Local cGrupo 	   := ""
Local cCodFil    := ""
Local cCodEmp	   := ""
Local lVer117    := .F.
Local cAliasTop  := "GRAVABASE"
Local cQuery	   := ' '
local cBase2	   := ''

Private cModulo     := 'PCP'
Private lMsFinalAut := .F.
Private nModulo     := 10 //-- SIGAPCP
Private oMemoLog	:= NIL

nAtuTotal       := 0
oMtTotal:nTotal := 0

aEval(aEmpresas,{|x| If(x[1],oMtTotal:nTotal++,NIL)})

cLogUpdate += STR0034 +DtoC(Date()) +STR0035 +SubStr(Time(), 1, 5) +PULALINHA //", as "//">> Atualização iniciada em "
cLogUpdate += PULALINHA
cLogUpdate += STR0036  +PULALINHA //"LOG da atualização dos conjuntos relacionados aos produtos" 
cLogUpdate += '======================'+PULALINHA

For nEmp := 1 to Len(aEmpresas)
	//-- Verifica se a filial deve ser atualizada
	If aEmpresas[nEmp,1]
		cCodFil := aEmpresas[nEmp,3]+aEmpresas[nEmp,4]+aEmpresas[nEmp,5]
		
		MsgRun(STR0038 + ' ' + AllTrim(cCodFil +' - ' +aEmpresas[nEmp,6]) +'...',STR0039,{|| CursorWait(), AbreEmpre(aEmpresas[nEmp,2], cCodFil, cModulo) ,CursorArrow()})//"Aguarde"//"Iniciando ambiente para a filial "
		
		If cCodEmp != aEmpresas[nEmp,2]
			//-- Desloga e loga para atualizar compartilhamento de tabelas
			RpcClearEnv()
			AbreEmpre(aEmpresas[nEmp,2],cCodFil,cModulo)
			
			cCodEmp:= aEmpresas[nEmp,2]					
		EndIf				
		
		cLogUpdate += PULALINHA
		cLogUpdate += STR0040 +AllTrim(cCodFil +' - ' +aEmpresas[nEmp,6]) +":"//"Ocorrências registradas na filial "
		cLogUpdate += PULALINHA
		cLogUpdate += PULALINHA

		lMsFinalAuto := .F.
		lMsHelpAuto  := .F.
		
		cErros := ""	
		
		//Atualiza variaveis da janela principal
		oAtuTotal:cCaption := STR0022 + ":" + AllTrim(cCodFil +' - ' + aEmpresas[nEmp,6]) //"Filial " 
		oAtuTotal:Refresh() 
		
       oAtuTotal:cCaption := STR0042; SysRefresh() //"Processando atualização dos produtos..."
       
       lAtualizou := .F.
       
       #IFDEF TOP
			cQuery := " SELECT DISTINCT SB1.B1_BASE, " +;
		 	                          " SB1.B1_COD " +;
		               " FROM " + RetSqlName("SB1") + " SB1 " +;
		              " WHERE SB1.B1_FILIAL  = '" + xFilial("SB1") + "' " +;
		                " AND SB1.D_E_L_E_T_ = ' ' " +;
		                " AND SB1.B1_BASE   <> ' ' " +;
		                " AND SB1.B1_BASE2   = ' ' "
			cQuery := ChangeQuery(cQuery)
			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTop,.T.,.T.)
	
			While !Eof()
				lAtualizou := .T.
				
				nIndIni := LEN(AllTrim((cAliasTop)->B1_BASE)) + 1
				cBase2 := ''
				
				dbSelectArea("SBQ")
				dbSetOrder(1)
				
				dbSeek(xFilial("SBQ")+(cAliasTop)->B1_BASE)
				
				While !Eof() .And. AllTrim(BQ_FILIAL+BQ_BASE) == AllTrim(xFilial("SBQ")+(cAliasTop)->B1_BASE)
					cBase2  += BQ_CONJUNT + SubStr((cAliasTop)->B1_COD,nIndIni,BQ_TAMANHO)
					nIndIni += BQ_TAMANHO					
					dbSkip()
				End
				
				SBQ->(dbCloseArea())
				
				dbSelectArea("SB1")
				dbSetOrder(1)
				dbSeek(xFilial("SB1")+(cAliasTop)->B1_COD)
				
				RecLock("SB1",.F.)
				Replace B1_BASE2 With cBase2
				MsUnlock()
				
				SB1->(dbCloseArea())
				
				dbSelectArea(cAliasTop)
				dbSkip()
			End
		#ENDIF
	EndIf               
	
	if lAtualizou
	   cLogUpdate += STR0049 +PULALINHA //Atualização efetuada com sucesso!
    Else 
	   cLogUpdate += STR0050 +PULALINHA //Não existem registros para serem atualizados!
	EndIf
	
	cLogUpdate += PULALINHA
	
	oMtTotal:Set(++nAtuTotal); SysRefresh()	
	MsgRun(STR0038 + ' ' + AllTrim(cCodFil +' - ' +aEmpresas[nEmp,6]),STR0044,{|| RpcClearEnv()})//"Aguarde..."//"Finalizando ambiente da filial "

Next nEmp

Return Nil





