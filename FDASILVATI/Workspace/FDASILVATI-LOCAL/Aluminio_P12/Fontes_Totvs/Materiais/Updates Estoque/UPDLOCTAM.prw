#Include "PROTHEUS.CH"
#Include "TBICONN.CH"
#Include "FILEIO.CH"
#Include "UPDLOCTAM.CH"

#DEFINE MINTAM 2
#DEFINE MAXTAM 6
#DEFINE SXGGRU "LOC"

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| PROGRAMA  | UPDLOCTAM             | AUTOR | Augusto Men | DATA | 12/08/2008 |//
//+-----------------------------------------------------------------------------+//
//| DESCRIÇÃO | Update que atualiza o tamanho do campo armazém em todos os      |//
//|           | campos e perguntas do sistema.                                  |//
//+-----------------------------------------------------------------------------+//
//| MANUTENÇÃO DESDE SUA CRIAÇÃO                                                |//
//+-----------------------------------------------------------------------------+//
//| DATA     | AUTOR                | DESCRIÇÃO                                 |//
//+-----------------------------------------------------------------------------+//
//|          |                      |                                           |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
User Function UPDLOCTAM()
Local lGravouLog := .F.
Local nPos
Local oOk := LoadBitmap(GetResources(), "LBOK")
Local oNOk := LoadBitmap(GetResources(), "LBNO")

Private __cInternet := Nil

Private cTitulo := STR0001//"Update UPDLOCTAM"
Private cAcao := STR0002//"Ajuste do tamanho do campo Armazém"
Private cArqEmp := 'SIGAMAT.EMP'
Private cApresenta := ''
Private cInforme := ''
Private cLogUpdate := ''
Private cEscEmp := STR0003//"Atenção: Para que o ajuste possa ser efetuado, NENHUM usuário pode estar utilizando o sistema!"
Private cEmpAtu := ''

Private nTela := 0
Private nAtuTotal := 0
Private nAtuParci := 0

Private oTitulo
Private oAcao

Private aEmpresas := {}

Private oMemo1
Private oMemo2
Private oMemo4

Private oDlgUpd

Private oPanel1
Private oPanel2
Private oPanel3
Private oPanel4

Private oMtTotal
Private oMtParci
Private oItemAju
Private cItemAju := ""

Private oAtuTotal
Private nAtuTotal := 0
Private nAtuParci := 0

Private oAtuParc1
Private oAtuParc2
Private oAtuParc3

Private oBtnAvanca
Private oBtnCancelar
Private nFunBtnAvanca := 0 //0=Avançar;1=Finalizar
Private nFunBtnCancelar := 0 //0=Cancelar;1=Salvar log

Private nAtual := 2
Private nNovo := nAtual
Private oNovo
Private cTipoAjuste := "1"
Private aTipoAjuste := { STR0007, STR0005, STR0004, STR0006, STR0008 }//"3=Ajustar com zeros à esquerda"//"2=Ajustar com brancos à esquerda"//"4=Preencher à esquerda"//"1=Não ajustar"//"5=Preencher à direita"
Private oTipoAjuste
Private oFillWith
Private cFillWith := Space(4)

Private aLocFields := {} //{ { "Alias", "Campo" }, ... }
Private aLocSubst := {} //{ { "Local antigo", "Local novo" }, ... }

cApresenta := STR0009 + CRLF + CRLF + ;//"O objetivo deste programa de atualização é permitir o ajuste de tamanho do campo Código de Armazém para até seis posições. Note que essa rotina não atualiza campos customizados automaticamente."
	STR0010 + CRLF//"Faça um backup dos dicionários e da base de dados antes da atualização para eventuais falhas no processo!"
cInforme := STR0011 + CRLF//"Informe o tamanho desejado e a forma de ajuste das informações já existentes."

SET DELETED ON

//Abre o arquivo de empresas de forma compartilhada
If !OpenSM0(.T.)
	Final(STR0012)//"SIGAMAT.EMP com problemas!"
EndIf
SM0->(dbGoTop())
Do While !SM0->(Eof())
	If !Empty(SM0->M0_CODIGO)
		nPos := aScan(aEmpresas, {|x| x[2] == SM0->M0_CODIGO })
		If nPos == 0
			//Empresa não encontrada; adiciona nova
			aAdd(aEmpresas, { .T., SM0->M0_CODIGO, SM0->M0_NOME, { SM0->M0_CODFIL }})
		Else
			//Empresa encontrada; adiciona apenas a filial
			aAdd(aEmpresas[nPos, 4], SM0->M0_CODFIL)
		Endif
	EndIf
	SM0->(dbSkip())
EndDo

nAtual := GetSXGTam()
nNovo := nAtual

DEFINE DIALOG oDlgUpd TITLE STR0013 FROM 0, 0 TO 22, 75 SIZE 550, 350 PIXEL//"Ajuste do campo Armazém"
@ 000,000 BITMAP oBmp RESNAME 'ProjetoAP' OF oDlgUpd SIZE 095, oDlgUpd:nBottom NOBORDER WHEN .F. PIXEL
@ 005,070 SAY oTitulo VAR cTitulo OF oDlgUpd PIXEL FONT (TFont():New('Arial',0,-13,.T.,.T.))
@ 015,070 SAY oAcao VAR cAcao OF oDlgUpd PIXEL
@ 155,140 BUTTON oBtnCancelar PROMPT STR0014 SIZE 60, 14 ACTION If(nFunBtnCancelar == 0, oDlgUpd:End(), lGravouLog := GravaLog(.T., cLogUpdate, .F.)) OF oDlgUpd PIXEL//"&Cancelar"
@ 155,210 BUTTON oBtnAvanca PROMPT STR0015 SIZE 60, 14 ACTION If(nFunBtnAvanca == 0, SelePanel(@nTela), (GravaLog(.F., cLogUpdate, lGravouLog), oDlgUpd:End())) OF oDlgUpd PIXEL//"&Avançar"
oDlgUpd:nStyle := nOR(DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE)

//oPanel1 - Bem-vindo
oPanel1 := TPanel():New(028, 072, , oDlgUpd, , , , , , 200, 120, .F., .T.)
@ 002,005 SAY STR0016 OF oPanel1 FONT (TFont():New('Arial', 0, -13, .T., .T.)) PIXEL//"Bem-vindo!"
@ 015,005 GET oMemo1 VAR cApresenta OF oPanel1 MEMO PIXEL SIZE 180,100 FONT (TFont():New('Arial',, -12, .T.)) NO BORDER
oMemo1:lReadOnly := .T.

//oPanel2 - Parâmetros
oPanel2 := TPanel():New(028, 072, , oDlgUpd, , , , , , 200, 120, .F., .T.)
@ 005,005 GET oMemo2 VAR cInforme OF oPanel2 MEMO PIXEL SIZE 180,30 FONT (TFont():New('Arial',, -12, .T.)) NO BORDER
oMemo2:lReadOnly := .T.
@ 042,010 SAY STR0017 SIZE 40,9 OF oPanel2 PIXEL//"Tamanho atual:"
@ 040,060 GET nAtual PICTURE "@E 99" WHEN .F. SIZE 40,9 OF oPanel2 PIXEL
@ 057,010 SAY STR0018 SIZE 40,9 OF oPanel2 PIXEL//"Tamanho novo:"
@ 055,060 GET oNovo VAR nNovo PICTURE "@E 99" VALID VldTamCpo(nNovo) SIZE 40,9 OF oPanel2 PIXEL
@ 072,010 SAY STR0019 OF oPanel2 PIXEL//"Tipo de ajuste:"
@ 070,060 COMBOBOX oTipoAjuste VAR cTipoAjuste ITEMS aTipoAjuste SIZE 120,9 OF oPanel2 PIXEL
@ 087,010 SAY STR0020 OF oPanel2 PIXEL//"Preencher com:"
@ 085,060 GET oFillWith VAR cFillWith PICTURE "@!" SIZE 40,9 WHEN (cTipoAjuste $ "45") OF oPanel2 PIXEL

//oPanel3 - Progresso                              
oPanel3 := TPanel():New(028, 072, , oDlgUpd, , , , , , 200, 120, .F., .T.)
@ 010,000 SAY oSay       VAR STR0021 		OF oPanel3        PIXEL FONT (TFont():New('Arial', 0, -11, .T., .T.))//"Atualizações realizadas:"
@ 050,000 SAY oItemAju   VAR cItemAju                           OF oPanel3        PIXEL FONT (TFont():New('Arial', 0, -11, .T., .T.))
@ 037,000 SAY oAtuTotal  VAR Space(40)                          OF oPanel3        PIXEL
@ 077,000 SAY oAtuParc1  VAR Space(40)                          OF oPanel3        PIXEL
@ 087,000 SAY oAtuParc2  VAR Space(40)                          OF oPanel3        PIXEL
@ 097,000 SAY oAtuParc3  VAR Space(40)                          OF oPanel3        PIXEL
@ 020,000 METER oMtTotal VAR nAtuTotal TOTAL 1000  SIZE 190, 15 OF oPanel3 UPDATE PIXEL
@ 060,000 METER oMtParci VAR nAtuParci TOTAL 1000  SIZE 190, 15 OF oPanel3 UPDATE PIXEL

oPanel4 := TPanel():New(028, 072, , oDlgUpd, , , , , , 200, 120, .F., .T.)
@ 002,005 SAY oLogUpdate VAR STR0022 OF oPanel4 FONT (TFont():New('Arial', 0, -13, .T., .T.)) PIXEL//"Atualizações realizadas:"
@ 015,005 GET oMemo4     VAR cLogUpdate OF oPanel4 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo4:lReadOnly := .T.

ACTIVATE DIALOG oDlgUpd CENTER ON INIT SelePanel(@nTela)

Return Nil

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| FUNÇÃO    | SelePanel             | AUTOR | Augusto Men | DATA | 12/02/2008 |//
//+-----------------------------------------------------------------------------+//
//| DESCRIÇÃO | Evento de mudança de panel (passo).                             |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function SelePanel(nTela)
Local lRet := .T.

//Atualiza variaveis da janela principal
oTitulo:nLeft := 120; oTitulo:Refresh()
oAcao:nLeft := 120; oAcao:Refresh()
oBmp:lVisibleControl := .T.
oPanel1:lVisibleControl := .F.
oPanel2:lVisibleControl := .F.
oPanel3:lVisibleControl := .F.
oPanel4:lVisibleControl := .F.

Do Case
	Case nTela == 0 //-- Apresentacao
		oPanel1:lVisibleControl := .T.
	Case nTela == 1 //-- Parametros
		oPanel2:lVisibleControl := .T.
		oNovo:SetFocus()
	Case nTela == 2 //-- Execução do ajuste
		//Validação
		If Len(AllTrim(cFillWith)) > nNovo - nAtual
			oPanel2:lVisibleControl := .T.
			oFillWith:SetFocus()
			MsgStop(STR0025 + AllTrim(Str(nNovo - nAtual)) + STR0023, STR0024)//" caracter(es)."//"Atenção"//"Você pode inserir até "
			lRet := .F.
		ElseIf !MsgYesNo(STR0026, STR0027)//"Tem certeza de que deseja continuar?"//"Processamento"
			oPanel2:lVisibleControl := .T.
			lRet := .F.
		Else
			cFillWith := AllTrim(cFillWith)
			cAcao := STR0028; oAcao:Refresh()//"Execução do ajuste"
			oPanel3:lVisibleControl := .T.
			oBtnCancelar:lActive := .F. //A partir deste ponto não pode mais ser cancelado
			oBtnAvanca:lActive := .F.
			AjustaTabs()
			cItemAju := STR0029; oItemAju:Refresh()//"Empresas:"
			oAtuTotal:cCaption := STR0030; oAtuTotal:Refresh()//"Ajuste finalizado!"
			oAtuParc1:cCaption := STR0031; oAtuParc1:Refresh()//"Ajuste das tabelas finalizado!"
			oAtuParc2:cCaption := ''; oAtuParc2:Refresh()
			oAtuParc3:cCaption := ''; oAtuParc3:Refresh()
			oBtnAvanca:lActive := .T.
		Endif
	Case nTela == 3
		cAcao := STR0032; oAcao:Refresh()//"Ajuste finalizado!"
		oPanel4:lVisibleControl := .T.
		oBtnCancelar:cCaption := STR0033//"&Salvar Log"
		nFunBtnCancelar := 1 //0=Cancelar;1=Salvar log
		oBtnCancelar:lActive := .T.
		oBtnAvanca:cCaption := STR0034//"&Finalizar"
		nFunBtnAvanca := 1 //0=Avançar;1=Finalizar
EndCase

If lRet
	nTela++
EndIf

Return Nil

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| FUNÇÃO    | AjustaTabs            | AUTOR | Augusto Men | DATA | 12/02/2008 |//
//+-----------------------------------------------------------------------------+//
//| DESCRIÇÃO | Função de processamento de ajuste.                              |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function AjustaTabs()

Local cTexto := ''
Local lRet := .T.
Local nI := 0
Local nEmp := 0
Local lFirst := .T.

Private nEmpAtual
Private cModulo := 'FAT'
Private nModulo := 5 //--SIGAFAT

CursorWait()
For nEmp := 1 to Len(aEmpresas)
	If aEmpresas[nEmp, 1] //Verifica se a empresa deve ser atualizada
		nEmpAtual := nEmp //Usado posteriormente
		cEmpAtu := aEmpresas[nEmp, 2]

		//Atualiza variaveis da janela principal
		nAtuTotal := 1
		oMtTotal:nTotal := 5 //5 passos

		//Abre o arquivo de empresas de forma exclusiva e alimenta array com todas as filiais que terão o ajuste processado
		If !OpenSM0(.F.)
			Final(STR0035)//"SIGAMAT.EMP em uso!"
		EndIf

		SM0->(dbGoTop())
		Do While !SM0->(Eof())
			If SM0->M0_CODIGO == SubStr(cEmpAtu, 1, 2)
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo

		If !Empty(SM0->M0_CODIGO)
			oAtuParc3:cCaption := STR0036 + AllTrim(SM0->M0_CODIGO + ' - ' + SM0->M0_NOME)//"Alterando campos da empresa: "

			MsgRun(STR0038 + AllTrim(SM0->M0_CODIGO + ' - ' + SM0->M0_NOME) + '...', STR0037, {|| CursorWait(), AbreEmpre(SM0->M0_CODIGO, SM0->M0_CODFIL, cModulo), CursorArrow()})//"Aguarde..."//"Aguarde... Iniciando empresa "

			//LOG - Seção inicial
			If lFirst
				cTexto += STR0040 + DtoC(Date()) + STR0039 + SubStr(Time(), 1, 5) + CRLF//" às "//">> Ajuste iniciado em "
				cTexto += CRLF
				cTexto += STR0041 + CRLF//"LOG da atualização do campo Armazém (UPDLOCTAM)"
				cTexto += '======================' + CRLF
				lFirst := .F.
			EndIf
			cTexto += CRLF
			cTexto += AllTrim(SM0->M0_CODIGO + ' - ' + SM0->M0_NOME) + CRLF

			oAtuTotal:cCaption := Iif(nNovo == nAtual, STR0042, ;//"Verificando integridade do SX3..."
				STR0043 + StrZero(nAtual, 2) + STR0044 + StrZero(nNovo, 2) + STR0045)//"Atualizando SX3 (de "//" para "//" posições)..."
			cTexto += Iif(nNovo == nAtual, STR0046, ;//"Verificando integridade do SX3..."
				STR0047 + StrZero(nAtual, 2) + STR0048 + StrZero(nNovo, 2) + STR0049) + CRLF//"Atualizando SX3 (de "//" para "//" posições)..."
			cTexto += UPDLOCSX3() + CRLF
			oMtTotal:Set(++nAtuTotal); SysRefresh()

			oAtuTotal:cCaption := Iif(nNovo == nAtual, STR0050, ;//"Verificando estrutura do banco de dados..."
				STR0051)//"Atualizando estrutura do banco de dados..."
			nAtuParci := 1
			oMtParci:nTotal := Len(aLocFields)
			__SetX31Mode(.F.)
			cTexto += Iif(nNovo == nAtual, STR0052, ;//"Verificando estrutura física dos arquivos:"
				STR0053) + CRLF//"Atualizando estrutura física dos arquivos:"
			For nI := 1 To Len(aLocFields)
				oMtParci:Set(++nAtuParci); SysRefresh()
				oAtuParc1:cCaption := Iif(nNovo == nAtual, STR0054 + aLocFields[nI, 1] + "...", ;//"Verificando estrutura física do arquivo "
					STR0055 + aLocFields[nI, 1] + "...")//"Atualizando estrutura física do arquivo "
				cTexto += aLocFields[nI, 1] + CRLF
				If Select(aLocFields[nI, 1]) > 0
					dbSelectArea(aLocFields[nI, 1])
					dbCloseArea()
				EndIf
				X31UpdTable(aLocFields[nI, 1])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0057, STR0056 + aLocFields[nI, 1] + ;//"Ocorreu um erro durante a atualização da tabela: "//"Atenção"
						STR0058, { STR0059 }, 2)//". Verifique a integridade do dicionário e da tabela."//"&Continuar"
					cTexto += STR0060 + aLocFields[nI, 1] + CRLF//"Ocorreu um erro durante a atualização da tabela: "
				EndIf
			Next
			oMtTotal:Set(++nAtuTotal); SysRefresh()

			If cTipoAjuste <> "1"
				oAtuTotal:cCaption := STR0061//"Atualizando conteúdo dos campos..."
				cTexto += STR0062 + CRLF//"Atualizando conteúdo dos campos..."
				cTexto += UPDLOCVal() + CRLF
			Endif
			oMtTotal:Set(++nAtuTotal); SysRefresh()
			cTexto += CRLF

			oAtuTotal:cCaption := Iif(nNovo == nAtual, STR0063, ;//"Verificando grupos de perguntas (SX1)..."
				STR0065 + StrZero(nAtual, 2) + STR0066 + StrZero(nNovo, 2) + STR0064)//" posições)..."//"Atualizando grupos de perguntas (SX1 - de "//" para "
			cTexto += Iif(nNovo == nAtual, STR0067, ;//"Verificando grupos de perguntas (SX1)..."
				STR0068 + StrZero(nAtual, 2) + STR0069 + StrZero(nNovo, 2) + STR0070) + CRLF//"Atualizando grupos de perguntas (SX1 - de "//" para "//" posições)..."
			cTexto += UPDLOCSX1() + CRLF
			oMtTotal:Set(++nAtuTotal); SysRefresh()

			If cTipoAjuste <> "1"
				oAtuTotal:cCaption := STR0071//"Atualizando parâmetros..."
				cTexto += STR0072 + CRLF//"Atualizando parâmetros..."
				cTexto += UPDLOCSX6() + CRLF
			Endif
			oMtTotal:Set(++nAtuTotal); SysRefresh()
		
			lMsHelpAuto := .F. //-- Seta variavel para forcar a exibicao dos HELPs na tela
			cFilAnt := SM0->M0_CODFIL //-- Seta para a filial atual a variavel utilizada pela funcao xFilial()

			//LOG - Secao referente a filial
			cTexto += STR0073 + AllTrim(SM0->M0_CODFIL + ' - ' + SM0->M0_FILIAL) + '.' + CRLF//"* Ajuste feito nas tabelas da filial "

			//Atualiza variaveis da janela principal
			oAtuTotal:cCaption := STR0075 + AllTrim(SM0->M0_CODIGO + ' - ' + SM0->M0_NOME) + STR0074 + AllTrim(SM0->M0_CODFIL + ' - ' + SM0->M0_FILIAL); oAtuTotal:Refresh()//" / Filial: "//"Empresa: "
			MsgRun(STR0076 + AllTrim(SM0->M0_CODIGO + '-' + SM0->M0_NOME), STR0077, {|| RpcClearEnv()})//"Aguarde... Finalizando ambiente da empresa "//"Aguarde..."
		EndIf

		cTexto += CRLF
	EndIf
Next
CursorArrow()

//Exibe o LOG do ajuste
cLogUpdate := cTexto

Return Nil

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| FUNÇÃO    | OpenSM0           | AUTOR | Sergio Silveira | DATA | 12/02/2008 |//
//+-----------------------------------------------------------------------------+//
//| DESCRIÇÃO | Efetua a abertura do SM0 exclusivo.                             |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function OpenSM0(lCompart)

Local lOpen := .F.
Local nLoop := 0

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

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| FUNÇÃO    | AbreEmpre             | AUTOR | Microsiga   | DATA | 12/02/2008 |//
//+-----------------------------------------------------------------------------+//
//| DESCRIÇÃO | Abre o environment com a empresa/filial especificado.           |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function AbreEmpre(cCodEmp, cCodFil, cModulo)

RpcSetType(3) //-- Nao consome licensas
RpcSetEnv(cCodEmp, cCodFil,,,cModulo) //-- Inicializa as variaveis genericas e abre a empresa/filial

Return Nil

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| FUNÇÃO    | GravaLog              | AUTOR | Microsiga   | DATA | 12/02/2008 |//
//+-----------------------------------------------------------------------------+//
//| DESCRIÇÃO | Grava o arquivo de log.                                         |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function GravaLog(lSalvaUsu, cTexto, lRet)

Local cFile := ''
Local cMask := STR0078//"Arquivos de Log (*.LOG) |*.log|"
Local nOcorr := 0

If !lRet
	If lSalvaUsu
		cFile := cGetFile(cMask, '')
	EndIf

	If Empty(cFile)
		cFile := 'ULOC' + Right(CriaTrab(, .F.), 4) + '.LOG'
		Do While File(cFile)
			cFile := 'ULOC' + Right(CriaTrab(, .F.), 4) + '.LOG'
		EndDo
		nOcorr := 1
	ElseIf !(Upper(Right(cFile, 4)) == '.LOG')	
		cFile += '.LOG'
		nOcorr := 2
	EndIf

	lRet := MemoWrite(cFile, cTexto)

	If nOcorr == 1
		Aviso('UPDLOCTAM', STR0079 + cFile + STR0081, {STR0080})//"Este LOG foi salvo automaticamente como "//'Ok'//" no diretório dos SXs."
	ElseIf nOcorr == 2
		Aviso('UPDLOCTAM', STR0083 + cFile + ').', {STR0082})//'Ok'//"A extenção '.LOG' foi adicionada ao arquivo, que foi salvo do diretório escolhido ("
	EndIf
Endif

Return lRet

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| FUNÇÃO    | UPDLOCSX3             | AUTOR | Augusto Men | DATA | 13/02/2008 |//
//+-----------------------------------------------------------------------------+//
//| DESCRIÇÃO | Atualiza o SX3 e os campos do banco de dados.                   |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function UPDLOCSX3()
Local nI, nCount
Local cTexto := ""
Local cOldQuery, cQuery
Local aCposPad := { "A4_LOCAL", "AA1_LOCAL", "AB8_LOCAL", "ABA_LOCAL", "ABA_LOCALD", "ADB_LOCAL", "AF8_LOCPAD", ;
	"AFI_LOCAL", "AFJ_LOCAL", "AFS_LOCAL", "AFU_LOCAL", "B1_LOCPAD", "B2_LOCAL", "B4_LOCPAD", "B6_LOCAL", "B7_LOCAL", ;
	"B8_LOCAL", "B9_LOCAL", "BC_LOCAL", "BC_LOCORIG", "BCM_TIPGUIC", "BD_LOCAL", "BD1_TIPO", "BE_LOCAL", "BF_LOCAL", ;
	"BI_LOCPAD", "BJ_LOCAL", "BK_LOCAL", "BR_LOCPAD", "BZ_LOCPAD", "C0_LOCAL", "C1_LOCAL", "C2_LOCAL", "C3_LOCAL", ;
	"C4_LOCAL", "C6_LOCAL", "C7_LOCAL", "C9_LOCAL", "CC_LOCAL", "CK_LOCAL", "CP_LOCAL", "CQ_LOCAL", "CTT_LOCAL", ;
	"CY_LOCAL", "D1_LOCAL", "D2_LOCAL", "D2_LOCDEST" , "D3_LOCAL", "D4_LOCAL", "D5_LOCAL", "D7_LOCAL", "D7_LOCDEST", "D8_LOCAL", ;
	"DA_LOCAL", "DA2_LOCALT", "DB_LOCAL", "DBN_LOCAL", "DC_LOCAL", "DC3_LOCAL", "DCF_LOCAL", "DCN_LOCAL", "DCO_LOCAL", ;
	"DCP_LOCAL", "DCQ_LOCAL", "DD_LOCAL", "DTA_LOCAL", "DUH_LOCAL", "EY5_IMLOJAC", "EY8_IMLOJAC", "GBF_ALMORIC", ;
	"GBN_CODLOCC", "GM0_CODLOCC", "GM8_LOCAGEC", "GM9_LOCAGEC", "GMA_LOCAGEC", "GMJ_LOCATEC", "H6_LOCAL", "HB2_LOCAL", ;
	"HC6_LOCAL", "I3_LOCAL", "L2_LOCAL", "LA_LOCAL", "LC_LOCAL", "LN_LOCAL", "LR_LOCAL", "N38_LOCAL", "N3B_ALMOX", ;
	"NOA_LOCAL", "NP2_LOCAL", "NP6_LOCAL", "NPA_LOCAL", "NPI_ARM", "NPK_ARM", "NPO_ARM", "NPR_ARM", "O7_LOCAL", ;
	"O9_LOCAL", "QEK_LOCORI", "QEP_LOCORI", "QPK_LOCAL", "TB2_CODALM", "TG_LOCAL", "TL_LOCAL", "TPG_LOCAL", "TT_LOCAL", ;
	"U1_LOCAL", "UB_LOCAL", "V2_LOCAL", "V3_LOCAL", "V4_LOCAL", "VOI_CODALM", "VPF_ALMOX", "VPG_ALMOX", "VV1_LOCPAD", ;
	"VVG_LOCPAD", "WN_LOCAL", "WU__POLE", "CN9_LOCENT", "DC8_LOCPAD", "HB1_LOCPAD", "LX_LOCAL" }

//--Atualiza o SXG (grupo LOC)
SXG->(dbSetOrder(1)) //XG_GRUPO
If SXG->(dbSeek(SXGGRU))
	RecLock("SXG", .F.)
Else
	RecLock("SXG", .T.)
	SXG->XG_GRUPO := SXGGRU
	SXG->XG_DESCRI := STR0084//"Código de Armazém"
	SXG->XG_PICTURE := "@!"
Endif
SXG->XG_SIZEMIN := MINTAM
SXG->XG_SIZEMAX := MAXTAM
SXG->XG_SIZE := nNovo //Novo tamanho
SXG->(MsUnlock())

//--Atualiza o grupo dos campos padrões
SX3->(dbSetOrder(2)) //X3_CAMPO
For nI := 1 To Len(aCposPad)
	If SX3->(dbSeek(aCposPad[nI]))
		RecLock("SX3")
		SX3->X3_GRPSXG := SXG->XG_GRUPO
		SX3->(MsUnlock())
	EndIf
Next

//--Atualiza os campos no SX3
cOldQuery := SX3->(dbFilter())
If !Empty(cOldQuery)
	SX3->(dbClearFilter())
Endif
cQuery := "X3_GRPSXG == '" + SXG->XG_GRUPO + "'"
SX3->(dbSetFilter({|| &cQuery }, cQuery))

nCount := 0
SX3->(dbGoTop())
SX3->(dbEval({|| nCount++ }))
oMtParci:nTotal := nCount
nAtuParci := 1

SX3->(dbSetOrder(1)) //X3_ARQUIVO+X3_ORDEM
SX3->(dbGoTop())
While !SX3->(Eof()) //Altera todos com esse X3_GRPSXG
	cTexto += AllTrim(SX3->X3_CAMPO) + CRLF
	oAtuParc1:cCaption := STR0085 + AllTrim(SX3->X3_CAMPO) + "..."//"Atualizando campo "
	oMtParci:Set(++nAtuParci); SysRefresh()

	RecLock("SX3", .F.)
	SX3->X3_TAMANHO := nNovo
	SX3->X3_PICTURE := SXG->XG_PICTURE
	SX3->(MsUnlock())

	aAdd(aLocFields, { SX3->X3_ARQUIVO, SX3->X3_CAMPO })
	SX3->(dbSkip())
End

SX3->(dbClearFilter())
If !Empty(cOldQuery)
	SX3->(dbSetFilter({|| &cOldQuery }, cOldQuery))
Endif

Return cTexto

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| FUNÇÃO    | UPDLOCVal             | AUTOR | Augusto Men | DATA | 14/02/2008 |//
//+-----------------------------------------------------------------------------+//
//| DESCRIÇÃO | Atualiza os valores dos campos de acordo com a regra.           |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function UPDLOCVal()
Local nI, nPos, nPosLoc
Local cTexto := ""
Local cOldVal, cNewVal
Local aArea

oMtParci:nTotal := Len(aLocFields)
nAtuParci := 1

For nI := 1 To Len(aLocFields)
	cTexto += AllTrim(aLocFields[nI, 2]) + CRLF
	oAtuParc1:cCaption := STR0086 + AllTrim(aLocFields[nI, 2]) + "..."//"Atualizando campo "
	oMtParci:Set(++nAtuParci); SysRefresh()

	//Verifica se o arquivo existe (ou a tabela foi criada)
	SX2->(dbSetOrder(1)) //X2_CHAVE
	SX2->(dbSeek(aLocFields[nI, 1]))
	#IFDEF TOP
	If TCCanOpen(AllTrim(SX2->X2_ARQUIVO)) //RetSQLName cria a tabela (não é desejável)
	#ELSE
	If File(AllTrim(SX2->X2_PATH) + AllTrim(SX2->X2_ARQUIVO) + GetDbExtension())
	#ENDIF
		aArea := GetArea()
		dbSelectArea(aLocFields[nI, 1])
		dbSetOrder(0) //Sem ordem
		//Varre todos os registros da tabela
		dbGoTop()
		nPos := FieldPos(aLocFields[nI, 2])
		If nPos > 0
			While !Eof()
				cOldVal := FieldGet(nPos)
				If !Empty(cOldVal)
					//Procura pelo novo valor (adiciona se não existir)
					nPosLoc := aScan(aLocSubst, {|aItem| aItem[1] == cOldVal })
					If nPosLoc == 0
						cNewVal := AjusteVal(cOldVal)
						aAdd(aLocSubst, { cOldVal, cNewVal })
					Else
						cNewVal := aLocSubst[nPosLoc, 2]
					Endif

					RecLock(aLocFields[nI, 1], .F.)
					FieldPut(nPos, cNewVal)
					MsUnlock()
				Endif
				dbSkip()
			End
		Endif
		RestArea(aArea)
	Endif
Next

Return cTexto

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| FUNÇÃO    | UPDLOCSX1             | AUTOR | Augusto Men | DATA | 14/02/2008 |//
//+-----------------------------------------------------------------------------+//
//| DESCRIÇÃO | Atualiza a tabela de perguntas (SX1).                           |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function UPDLOCSX1()
Local nI, nCount
Local cTexto := ""
Local cPerg
Local cOldQuery, cQuery
Local aPergPad := { { "DLA260", "01" }, { "DLA260", "02" }, { "DLR240", "01" }, { "DLR240", "02" }, { "DLR250", "01" }, ;
	{ "DLR250", "02" }, { "DLR260", "01" }, { "DLR260", "02" }, { "DLR270", "01" }, { "DLR270", "02" }, { "DLR280", "01" }, ;
	{ "DLR280", "02" }, { "FIR020", "08" }, { "FIR030", "01" }, { "FIR030", "02" }, { "LJR100", "04" }, { "MR425A", "07" }, ;
	{ "MR425A", "08" }, { "MR435A", "07" }, { "MR435A", "08" }, { "MT465B", "10" }, { "MT465B", "11" }, { "MT465C", "10" }, ;
	{ "MT465C", "11" }, { "MTA015", "01" }, { "MTA015", "02" }, { "MTA106", "05" }, { "MTA106", "06" }, { "MTA126", "05" }, ;
	{ "MTA126", "06" }, { "MTA127", "05" }, { "MTA127", "06" }, { "MTA160", "15" }, { "MTA160", "16" }, { "MTA170", "07" }, ;
	{ "MTA170", "08" }, { "MTA170", "17" }, { "MTA170", "18" }, { "MTA171", "07" }, { "MTA171", "08" }, { "MTA173", "08" }, ;
	{ "MTA173", "09" }, { "MTA267", "01" }, { "MTA271", "02" }, { "MTA271", "03" }, { "MTA290", "01" }, { "MTA290", "02" }, ;
	{ "MTA300", "01" }, { "MTA300", "02" }, { "MTA310", "05" }, { "MTA310", "06" }, { "MTA340", "07" }, { "MTA340", "08" }, ;
	{ "MTA650", "03" }, { "MTA650", "04" }, { "MTA651", "16" }, { "MTA651", "17" }, { "MTA65P", "05" }, { "MTA65P", "06" }, ;
	{ "MTA710", "13" }, { "MTA710", "14" }, { "MTA712", "08" }, { "MTA712", "09" }, { "MTA760", "08" }, { "MTA760", "09" }, ;
	{ "MTC015", "03" }, { "MTC015", "04" }, { "MTC030", "03" }, { "MTC050", "06" }, { "MTC050", "07" }, { "MTC060", "03" }, ;
	{ "MTC060", "04" }, { "MTC120", "03" }, { "MTC120", "04" }, { "MTR080", "10" }, { "MTR080", "11" }, { "MTR230", "04" }, ;
	{ "MTR230", "05" }, { "MTR240", "04" }, { "MTR240", "05" }, { "MTR245", "01" }, { "MTR245", "02" }, { "MTR255", "06" }, ;
	{ "MTR255", "07" }, { "MTR260", "04" }, { "MTR260", "05" }, { "MTR270", "01" }, { "MTR270", "02" }, { "MTR276", "07" }, ;
	{ "MTR276", "08" }, { "MTR280", "01" }, { "MTR280", "02" }, { "MTR285", "06" }, { "MTR285", "07" }, { "MTR290", "17" }, ;
	{ "MTR290", "18" }, { "MTR300", "19" }, { "MTR300", "20" }, { "MTR310", "01" }, { "MTR310", "02" }, { "MTR311", "01" }, ;
	{ "MTR311", "02" }, { "MTR320", "01" }, { "MTR320", "02" }, { "MTR330", "01" }, { "MTR330", "02" }, { "MTR350", "05" }, ;
	{ "MTR350", "06" }, { "MTR360", "02" }, { "MTR390", "01" }, { "MTR390", "02" }, { "MTR410", "03" }, { "MTR410", "04" }, ;
	{ "MTR420", "08" }, { "MTR425", "07" }, { "MTR425", "08" }, { "MTR435", "07" }, { "MTR435", "08" }, { "MTR440", "07" }, ;
	{ "MTR440", "08" }, { "MTR440", "16" }, { "MTR440", "17" }, { "MTR445", "05" }, { "MTR445", "06" }, { "MTR460", "03" }, ;
	{ "MTR460", "04" }, { "MTR462", "03" }, { "MTR462", "04" }, { "MTR470", "08" }, { "MTR470", "09" }, { "MTR690", "03" }, ;
	{ "MTR690", "04" }, { "MTR875", "06" }, { "MTR875", "07" }, { "MTR900", "08" }, { "MTR901", "08" }, { "MTR902", "08" }, ;
	{ "MTR910", "08" }, { "MTR911", "08" }, { "MTR924", "07" }, { "MTR935", "07" }, { "MTR935", "08" }, { "MTR952", "11" }, ;
	{ "MTR952", "12" }, { "OFC150", "01" }, { "OFR080", "17" }, { "OFR080", "18" }, { "OFR090", "10" }, { "OFR090", "11" }, ;
	{ "OFR200", "01" }, { "OFR200", "02" }, { "OFR22A", "06" }, { "OFR22A", "07" }, { "OFR23A", "04" }, { "OFR23A", "05" }, ;
	{ "OFR240", "04" }, { "OFR240", "05" }, { "OFR260", "01" }, { "OFR260", "02" }, { "OFR280", "01" }, { "OFR280", "02" }, ;
	{ "PS110A", "02" }, { "TMA595", "01" }, { "TMA595", "02" }, { "TMA780", "01" }, { "TMR350", "03" }, { "TMR350", "04" }, ;
	{ "WMA340", "01" }, { "WMA340", "02" }, { "WMA350", "01" }, { "WMA350", "02" }, ;
	{ "MTA720", "09" }, { "MTA720", "10" }, { "OPM040", "01" }, { "OPM040", "02" }, { "MTR276P9R1", "04" }, { "MTR276P9R1", "05" }, ;
	{ "AGR285", "06" }, { "AGR285", "07" }, { "HSPR66", "04" }, { "HSPR93", "01" }, { "MTR242", "03" }, { "MTR242", "04" }, ;
	{ "WMR320", "01" }, { "WMR320", "02" }, { "WMR340", "03" }, { "WMR340", "04" }, { "WMR350", "01" }, { "WMR350", "02" }, ;
	{ "WMR360", "01" }, { "WMR360", "02" }, { "MATR470","08" }, { "MATR470","09" } }

//--Atualiza o grupo dos campos padrões
SX1->(dbSetOrder(1)) //X1_GRUPO+X1_ORDEM
For nI := 1 To Len(aPergPad)
	//Monta a pesquisa (X1_GRUPO tem 10 caracteres)
	cPerg := PadR(aPergPad[nI, 1], Len(SX1->X1_GRUPO), " ") + aPergPad[nI, 2]
	If SX1->(dbSeek(cPerg)) .And. SX1->X1_GSC <> "R" //Tipo Range
		RecLock("SX1")
		SX1->X1_GRPSXG := SXG->XG_GRUPO
		SX1->(MsUnlock())
	Else
		cTexto += STR0087 + cPerg + CRLF//"Pergunta não encontrada: "
	Endif
Next

//--Atualiza os campos no SX1
cOldQuery := SX1->(dbFilter())
If !Empty(cOldQuery)
	SX1->(dbClearFilter())
Endif
cQuery := "X1_GRPSXG == '" + SXG->XG_GRUPO + "' .And. X1_GSC <> 'R'" //Tipo Range
SX1->(dbSetFilter({|| &cQuery }, cQuery))

nCount := 0
SX3->(dbGoTop())
SX3->(dbEval({|| nCount++ }))
oMtParci:nTotal := nCount
nAtuParci := 1

SX1->(dbGoTop())
While !SX1->(Eof()) //Altera todos com esse X1_GRPSXG
	If SX1->X1_TAMANHO <> nNovo
		cTexto += SX1->X1_GRUPO + SX1->X1_ORDEM + CRLF
		oAtuParc1:cCaption := STR0088 + SX1->X1_GRUPO + SX1->X1_ORDEM + "..."//"Atualizando pergunta "
		oMtParci:Set(++nAtuParci); SysRefresh()

		RecLock("SX1", .F.)
		SX1->X1_TAMANHO := nNovo
		SX1->(MsUnlock())
	Endif

	SX1->(dbSkip())
End

SX1->(dbClearFilter())
If !Empty(cOldQuery)
	SX1->(dbSetFilter({|| &cOldQuery }, cOldQuery))
Endif

Return cTexto

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| FUNÇÃO    | UPDLOCSX6             | AUTOR | Augusto Men | DATA | 18/02/2008 |//
//+-----------------------------------------------------------------------------+//
//| DESCRIÇÃO | Atualiza a tabela de parâmetros (SX6).                          |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function UPDLOCSX6()
Local nI, nJ, nPosLoc
Local cTexto := ""
Local aParams := { "MV_ALMCTL", "MV_BLQITE", "MV_CDALOC", "MV_CQ", "MV_LOCPROC", "MV_LOCVEI", "MV_LOCVEIC", ;
	"MV_LOCVEIN", "MV_LOCVEIU", "MV_NGLOCPA", "MV_RESITE", "MV_RESLOC" }

oMtParci:nTotal := Len(aParams)
nAtuParci := 1

SX6->(dbSetOrder(1)) //X6_FIL+X6_VAR
For nI := 1 To Len(aParams)
	cTexto += aParams[nI] + CRLF
	oAtuParc1:cCaption := STR0089 + aParams[nI] + "..."//"Atualizando parâmetro "
	oMtParci:Set(++nAtuParci); SysRefresh()

	For nJ := 0 To Len(aEmpresas[nEmpAtual, 4])
		//Começa em 0 para fazer também sem filial ("  ")
		If SX6->(dbSeek(Iif(nJ == 0, Space(Len(SX6->X6_FIL)), aEmpresas[nEmpAtual, 4, nJ]) + aParams[nI]))
			If !Empty(SX6->X6_CONTEUD + SX6->X6_CONTSPA + SX6->X6_CONTENG)
				RecLock("SX6", .F.)
				If !Empty(SX6->X6_CONTEUD) .And. Len(AllTrim(SX6->X6_CONTEUD)) <> nNovo
					SX6->X6_CONTEUD := AjusteVal(SX6->X6_CONTEUD)
				Endif
				If !Empty(SX6->X6_CONTSPA) .And. Len(AllTrim(SX6->X6_CONTSPA)) <> nNovo
					SX6->X6_CONTSPA := AjusteVal(SX6->X6_CONTSPA)
				Endif
				If !Empty(SX6->X6_CONTENG) .And. Len(AllTrim(SX6->X6_CONTENG)) <> nNovo
					SX6->X6_CONTENG := AjusteVal(SX6->X6_CONTENG)
				Endif
				SX6->(MsUnlock())
			Endif
		Endif			
	Next
Next

Return cTexto

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| FUNÇÃO    | Augusto Men           | AUTOR | Augusto Men | DATA | 14/02/2008 |//
//+-----------------------------------------------------------------------------+//
//| DESCRIÇÃO | Ajusta o valor do campo de armazém de acordo com o tipo.        |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function AjusteVal(cOldVal)
Local cNewVal := AllTrim(cOldVal)

If cTipoAjuste == "2" //2=Ajustar com brancos à esquerda
	cNewVal := PadL(cNewVal, nNovo, " ")
ElseIf cTipoAjuste == "3" //3=Ajustar com zeros à esquerda
	cNewVal := PadL(cNewVal, nNovo, "0")
ElseIf cTipoAjuste == "4" //4=Preencher à esquerda
	cNewVal := cFillWith + cNewVal
ElseIf cTipoAjuste == "5" //5=Preencher à direita
	cNewVal := cNewVal + cFillWith
Endif

Return cNewVal

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| FUNÇÃO    | Augusto Men           | AUTOR | Augusto Men | DATA | 14/02/2008 |//
//+-----------------------------------------------------------------------------+//
//| DESCRIÇÃO | Retorna o tamanho do campo no SXG, caso encontrado (padrão 2).  |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function GetSXGTam(nIndEmpr)
Local aArea := GetArea()
Local nSize := 2
Default nIndEmpr := 1

dbUseArea(.T.,, "SXG" + aEmpresas[nIndEmpr, 2] + "0" + GetDbExtension(), "SXG2", .T., .T.)
If Select("SXG2") > 0
	dbSelectArea("SXG2")
	dbGoTop()
	While !Eof() .And. SXG2->XG_GRUPO <> SXGGRU
		SXG2->(dbSkip())
	End

	If !Eof() //Encontrou o grupo LOC
		nSize := SXG2->XG_SIZE
	Endif
	dbCloseArea()
EndIf

RestArea(aArea)
Return nSize

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| FUNÇÃO    | Augusto Men           | AUTOR | Augusto Men | DATA | 12/02/2008 |//
//+-----------------------------------------------------------------------------+//
//| DESCRIÇÃO | Validação do tamanho do campo.                                  |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function VldTamCpo(nValue)
Local lRet := .F.

If nValue < MINTAM .Or. nValue > MAXTAM
	MsgStop(STR0090 + AllTrim(Str(MINTAM)) + STR0091 + AllTrim(Str(MAXTAM)) + ".", STR0092)//"O tamanho do campo não pode ser menor que "//" nem maior que "//"Atenção"
Elseif nValue < nAtual
	MsgStop(STR0093)//"Não é possível diminuir o tamanho do campo. Especifique um valor maior que o atual."
Else
	lRet := .T.
Endif

Return lRet
