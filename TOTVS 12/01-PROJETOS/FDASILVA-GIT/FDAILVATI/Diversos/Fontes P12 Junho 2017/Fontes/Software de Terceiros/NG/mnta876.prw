#include 'mnta876.ch'
#INCLUDE "PROTHEUS.CH"

#DEFINE _nVERSAO 3 //Versao do fonte
//---------------------------------------------------------------------
/*/{Protheus.doc} MNTA876
Rotina que realiza o Ajuste/Reprocessamento de Contador Próprio

@author Wexlei Silveira
@since 07/10/2015
@version P11
@return .T.
/*/
//---------------------------------------------------------------------
Function MNTA876()

Local aOpcoes := {} //Array contendo as opções que podem ser selecionadas
Local oDlg //Objeto do MsDialog da tela inicial de seleção
Local oDlgMkb //Objeto do MsDialog do Markbrowse de exportação
Local nOpcSel := 1 //Variável que armazena o número da opção selecionada, sendo:
				   //1 - Exportar histórico de contador
				   //2 - Importar histórico de contador
Local oPnlInf //Panel de rodapé para os botões
Local nOpcao := 0 //Variável que armazena o numeral que representa se foi confirmada a execução (nOpcao == 1) ou fechada a rotina (nOpcao == 0)
//Local oBtAnt, oBtPrx
Local cQryHist, cQryDbf, aDBF, cTRBMKB//, oCol

Local oProcess

//--------------------------------------------
// Guarda conteudo e declara variaveis padroes
//--------------------------------------------
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

Private cTitle //Define o cabeçalho da tela de Importação/Exportação
Private cFile := ""//Variavel que armazena o nome do arquivo carregado pelo usuario
Private cBkp := "" //Variavel que armazena o nome do arquivo de backup da STP
Private oMark // Objeto do markbrowse
Private lInverte := .F.
Private cMarca := GetMark()
Private cAliasVl
Private aRelacTbl := {}
Private aBens := {}//array com os bens, suas filiais, e descrição do erro
Private cMens := ""
Private lErro := .F.
Private cStartPath := GetPvProfString(GetEnvServer(), "StartPath", "ERROR", GetADV97())
Private cDicPath := GetPvProfString(GetEnvServer(), "StartPath", "ERROR", GetADV97())
Private oGetDBF //Objeto da GetDados do dbf carregado pelo usuário
Private cTRBBKP, cTRBDBF
Private cIdx := ""

Private oPnlSel //Objeto do TPanel da tela inicial de seleção
Private oPnlBtm //Objeto do TPanel dos botões do markbrowse e da grid
Private oPnlOK //Objeto do TPanel do botão OK do markbrowse e da grid
Private oPnlPar //Objeto do TPanel do botão de parâmetros do markbrowse e da grid
Private oPnlTop //Objeto do TPanel da busca do markbrowse e da grid
Private oPnlBusca //Objeto do TPanel dos objetos de busca do markbrowse e da grid

Private aSize := MsAdvSize(,.f.,430)
Private aErros := {}//Array do registro com erro da TRB

Private oDlgGrid //Objeto do MsDialog da Grid de importação
Private cPerg := "MNTA876"
Private aST9Bkp := {}//Array de backup da ST9
//Private aRegPaint := {}//Registros a serem pintados no caso de erro
Private lTRBBKP := .F. //Informa se a TRB de backup já foi criada
Private cInTRB1
Private cInTRB2
Private cInTRB3
Private nPosFilial, nPosCodBem, nPosDtLeitu, nPosHora, nPosPosCont, nPosAcumCon, nPosTipoLan
Private dtIni := dDataBase
Private oDtIni
Private oCheck
Private dParcial := ""
Private lParcial := .F.
Private lParcInc := .F.//Informa se foi encontrado o registro de inclusão na base, mas não no arquivo, no caso de importação parcial
Private aTemInc := {}// Informa se o bem tem Registro de inclusão, na base ou no arquivo
Private cMV_Lanex := SuperGetMv("MV_NGLANEX",.F.,"-1","")
Private lSTYIni := .F.
Private aTipolan := {}
Private cLog := ""
Private lDelARQ := .F.
Private lDelMKB := .F.
Private cDbExt := GetDbExtension()
Private cTempPath
Private cNGPath
Private aDBFSTP := {}
Private Firstrec := 0 //Recno do primeiro registro do arquivo, usado para controle do DbSkip
Private nAcumAnt := 0//Acumulado anterior (utilizado no cálculo do acumulado na função fInsSTP)
Private nContAnt := 0//Contador anterior (utilizado no cálculo do acumulado na função fInsSTP)
Private cChaveInc := ""//Chave do primeiro registro do bem (inclusão) (utilizado no cálculo do acumulado na função fInsSTP)

CriaDirNG()

cStartPath += IIF(SubStr(cStartPath, Len(cStartPath), 1) == "\","","\") + "NG"
cDicPath := IIf(Rat('\',cDicPath) == Len(cDicPath),Substring(cDicPath,1,Len(cDicPath)-1),cDicPath)
cTempPath := GetTempPath()
cNGPath := GetNGPath()

//Adiciona os campos que compõem o arquivo gerado com o histórico de contador dos bens selecionados:
AAdd(aDBFSTP, {"TP_FILIAL","C",TAMSX3("TP_FILIAL")[1],0})
AAdd(aDBFSTP, {"TP_CODBEM","C",TAMSX3("TP_CODBEM")[1],0})
AAdd(aDBFSTP, {"TP_DTLEITU","D",TAMSX3("TP_DTLEITU")[1],0})
AAdd(aDBFSTP, {"TP_HORA","C",TAMSX3("TP_HORA")[1],0})
AAdd(aDBFSTP, {"TP_POSCONT","N",TAMSX3("TP_POSCONT")[1],TAMSX3("TP_POSCONT")[2]})
AAdd(aDBFSTP, {"TP_ACUMCON","N",TAMSX3("TP_ACUMCON")[1],TAMSX3("TP_ACUMCON")[2]})
AAdd(aDBFSTP, {"TP_TIPOLAN","C",TAMSX3("TP_TIPOLAN")[1],0})
AAdd(aDBFSTP, {"DT_PARCIAL","C",8,0})

Pergunte(cPerg,.F.)

dbSelectArea("SX1")
dbSetOrder(01)
If dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01")
	MV_PAR01 := IIF(Val(Trim(X1_CNT01)) == 0, 1, Val(Trim(X1_CNT01)))
Else
	MV_PAR01 := 1//Bloquear
EndIf
If dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"02")
	MV_PAR02 := IIF(Val(Trim(X1_CNT02)) == 0, 1, Val(Trim(X1_CNT02)))
Else
	MV_PAR02 := 1//Bloquear
EndIf
/*If dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"03")
	MV_PAR03 := IIF(Val(Trim(X1_CNT03)) == 0, 3, Val(Trim(X1_CNT03)))
Else
	MV_PAR03 := 3//Perguntar
EndIf*/

("SX1")->(dbCloseArea())

aAdd(aOpcoes, "Exportar histórico de contador")
aAdd(aOpcoes, "Importar histórico de contador")

fCriaParam()//Cria os parâmetros mv_par da grid de importação e insere valores padrão

Define MsDialog oDlg From 0,0 To 200,400 Title "Ajuste/Reprocessamento de Contador Próprio" Pixel Style DS_MODALFRAME

	oPnlSel := TPanel():New(0, 0,, oDlg,,,,,, 200, 80, .F., .F.)
	oPnlData := TPanel():New(50, 130,, oPnlSel,,,,,, 70, 30, .F., .F.)
	oPnlInf := TPanel():New(200, 400,, oDlg,,,,,CLR_HGRAY, 200, 15, .F., .F.)
	oPnlInf:Align := CONTROL_ALIGN_BOTTOM
	@ 05, 05 Say OemToAnsi(STR0004) Size 180, 60 Of oPnlSel Pixel
	@ 50, 10 To 80, 120 LABEL STR0005 of oPnlSel Pixel

	TRadMenu():New(57, 15, aOpcoes, {|u| IIf (PCount() == 0, nOpcSel, nOpcSel := u)}, oPnlSel,,;
				  {|u|IIF(nOpcSel == 2, EnableArea(.F.), EnableArea(.T.))},,,,,, 105, 60,,,, .T.)

	oCheck := TCheckBox():New(03,00,OemToAnsi("Exportação parcial"),{|u|if(PCount()>0,lParcial:=u,lParcial)},;
	                          oPnlData,70,7,,{||EnableData()},,,,,,.T.,,,)

	@ 10, 00 To 30, 60 LABEL OEMTOANSI("A Partir de:") of oPnlData Pixel
	@ 18,06 MSGET oDtIni VAR dtIni SIZE 45,08 Pixel OF oPnlData Valid Naovazio() .And. VlData(nOpcSel, dtIni) HASBUTTON PICTURE '99/99/99'

//	@ nLinha,nColuna BUTTON cTexto SIZE nLargura,nAltura UNIDADE OF oObjetoRef ACTION AÇÃO
	@ 3,120 BUTTON "Anterior" SIZE 036,010 Pixel OF oPnlInf ACTION(nOpcao := 0, oDlg:End())
	@ 3,160 BUTTON "Próximo" SIZE 036,010 Pixel OF oPnlInf ACTION(nOpcao := 1, oDlg:End())

	oDtIni:Disable()

	//Inicia o wizard de Ajuste/Reprocessamento de Contador Próprio
	Activate MsDialog oDlg Centered

	If(nOpcao == 1) //Botão "Próximo"

		If(nOpcSel == 1)

			fExpHist() //Exportar histórico de contador

		ElseIf(nOpcSel == 2)

			oProcess := MsNewProcess():New({|lEnd| fImpHist(.T., @oProcess, @lEnd) },"Validando dados ","Aguarde, carregando...",.T.)
			oProcess:Activate()

		EndIf

	Else //Botão "Anterior"

		MNTA875() //Volta para a tela de opções anterior

	EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fExpHist
Exportar histórico de contador

@sample
fExpHist()

@author Wexlei Silveira
@since 13/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fExpHist()
Local aDBF := {}
cTitle := "Exportar histórico de contador"
cQryHist := "SELECT DISTINCT T9_FILIAL, T9_CODBEM, T9_NOME, T9_TIPMOD, T9_CODFAMI"+;
            "  FROM " + RetSqlName("ST9") + " JOIN "+ RetSqlName("STP") +" ON T9_FILIAL = TP_FILIAL AND T9_CODBEM = TP_CODBEM"+;
            " WHERE " + RetSqlName("ST9") + ".D_E_L_E_T_ <> '*'"+;
			"   AND (T9_SITBEM = 'A' OR T9_SITBEM = 'I')"+;
			"   AND T9_TEMCONT = 'S'"

dbSelectArea("ST9")
cTRBMKB := GetNextAlias()
//Adiciona os campos que compõem o markbrowse e que constam na query: AAdd(aDBF, {campo,tipo,tamanho,casas decimais})
AAdd(aDBF, {"OK","C",2,0})
AAdd(aDBF, {"T9_FILIAL","C",TAMSX3("T9_FILIAL")[1],0})
AAdd(aDBF, {"T9_CODBEM","C",TAMSX3("T9_CODBEM")[1],0})
AAdd(aDBF, {"T9_NOME","C",TAMSX3("T9_NOME")[1],0})
AAdd(aDBF, {"T9_TIPMOD","C",TAMSX3("T9_TIPMOD")[1],0})
AAdd(aDBF, {"T9_CODFAMI","C",TAMSX3("T9_CODFAMI")[1],0})
("ST9")->(dbCloseArea())

cTRBMKB := CriaTrab(aDBF)
dbUseArea(.T.,,cTRBMKB,(cTRBMKB),.F.)
SqlToTrb(cQryHist,aDBF,(cTRBMKB))

cInTRBa1 := CriaTrab(Nil, .F.)
cInTRBa2 := CriaTrab(Nil, .F.)
cInTRBa3 := CriaTrab(Nil, .F.)
cInTRBa4 := CriaTrab(Nil, .F.)
cInTRBa5 := CriaTrab(Nil, .F.)
cInTRBa6 := CriaTrab(Nil, .F.)
IndRegua((cTRBMKB),cInTRBa1,"T9_CODBEM",,,"Selecionando Registros...")
IndRegua((cTRBMKB),cInTRBa2,"T9_FILIAL",,,"Selecionando Registros...")
IndRegua((cTRBMKB),cInTRBa3,"T9_FILIAL + T9_CODBEM",,,"Selecionando Registros...")
IndRegua((cTRBMKB),cInTRBa4,"T9_TIPMOD",,,"Selecionando Registros...")
IndRegua((cTRBMKB),cInTRBa5,"T9_CODFAMI",,,"Selecionando Registros...")
IndRegua((cTRBMKB),cInTRBa6,"T9_FILIAL + T9_CODBEM + T9_TIPMOD + T9_CODFAMI",,,"Selecionando Registros...")
dbClearIndex()
dbSetIndex(cInTRBa1 + OrdBagExt())
dbSetIndex(cInTRBa2 + OrdBagExt())
dbSetIndex(cInTRBa3 + OrdBagExt())
dbSetIndex(cInTRBa4 + OrdBagExt())
dbSetIndex(cInTRBa5 + OrdBagExt())
dbSetIndex(cInTRBa6 + OrdBagExt())

fCriaMkb()

If !lDelMKB
	lDelMKB := fDelTTab("cTRBMKB")
EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} EnableArea
Habilita ou desabilita os componentes da seleção de data da popup inicial

@sample
EnableArea(lEnable)

@param lEnable: booleano que indica se habilita ou desabilita
@author Wexlei Silveira
@since 21/07/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function EnableArea(lEnable)

	If(lEnable)
		oCheck:Enable()
		If lParcial
			oDtIni:Enable()
		EndIf
	Else
		oCheck:Disable()
		oDtIni:Disable()
	EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} EnableData
Habilita ou desabilita os componentes da seleção de data da popup inicial

@sample
EnableArea(lEnable)

@param lEnable: booleano que indica se habilita ou desabilita
@author Wexlei Silveira
@since 21/07/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function EnableData()

	If oDtIni != NIL
		If lParcial
			oDtIni:Enable()
		Else
			oDtIni:Disable()
		EndIf
	EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} VlData
Valida se a data é maior que a data base

@sample
VlData(dData)

@param dData: Data a ser validada
@param nOpcSel: Opção selecionada na tela inicial
@author Wexlei Silveira
@since 21/07/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function VlData(nOpcSel, dData)

lRet := .F.

	If(nOpcSel == 1 .And. (dData > dDataBase))
		lRet := .F.
		MsgStop("Selecione uma data igual ou menor que a data atual.","Atenção")
	Else
		lRet := .T.
	EndIf

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fImpHist
Importar histórico de contador

@sample
fImpHist()

@author Wexlei Silveira
@since 13/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fImpHist(lAccess, oProcess, lEnd)

Local lRet := .T.
Local cMsg := ""
Local bRecBKP := .F.
Local lRepFile := .F.

If(cFile == "")
	cFile := cGetFile("Arquivos de Banco de dados (*" + cDbExt + ") |*" + cDbExt + "|", "Abrir",, cNGPath, .T.,, .T., .F.)
	cTitle := "Importar histórico de contador"
EndIf

If(cFile != "")

	If(lAccess)
		If !fLoadArq(cFile,@oProcess,@lEnd) //Carrega o arquivo na TRB
			cFile := ""
			lRet := fImpHist(.T., @oProcess, @lEnd)
		EndIf
	EndIf

	If lRet

		If !fCriaGrid(@oProcess,@lEnd) //Exibe a grid com os registros do arquivo
			NGMSGMEMO("Reprocessamento de contador próprio", "Processo cancelado pelo usuário.")
			If !Empty(cBkp)
				If File(cStartPath + "\backup\" + cBkp) .And. (FErase(cStartPath + "\backup\" + cBkp) != 0)//Deleta o arquivo de backup
					("TRBBKP")->(dbCloseArea())
					FErase(cStartPath + "\backup\" + cBkp)
				EndIf
			EndIf
			If !lDelARQ
				lDelARQ := fDelTTab("TRBARQ")
			EndIf
			Return .F.
		EndIf

		aErros := {}

		oProcess:SetRegua1(4)

		oProcess:IncRegua1("Carregando dados...")
		fAtuTRB(@oProcess,@lEnd)//Atualiza a TRB com os dados alterados pelo usuário, e preenche o array aBens
		aSort(aBens)

		If(lAccess)
			oProcess:IncRegua1("Efetuando backup...")
			cBkp := fBkpTab("STP", "TP_CODBEM", @oProcess, @lEnd)//Cria backup da STP (e retorna o nome e a extensão do arquivo criado)
		EndIf

		oProcess:IncRegua1("Validando dados...")
		If !fIniValid(@oProcess,@lEnd)//Validações de relacionamento
			oProcess:IncRegua1("Importando histórico de contador...")
			nAcumAnt := 0
			fImpSTP(@oProcess,@lEnd) //Deleta o registro da STP, valida e executa a importação
		Else
			bRecBKP := .T.
		EndIf

		If lErro
			If bRecBKP
				fRecBkp()// Recupera o backup da STP dos bens com erro
				cMens += If(fDelRDbf(), "", CRLF + Replicate('-',15) + CRLF +;
				"Não foi possível alterar o arquivo ou gerar um backup, por isso, os bens que foram inseridos na base ainda continuam no arquivo." +;
				CRLF)
			EndIf
			cMsg := fAddMsg()
			cLog := cMsg + cMens
			NGMSGMEMO("Reprocessamento de contador próprio", cLog)//Exibe log dos erros encontrados
			cMens := ""
			lErro := .F.
			fImpHist(.F., @oProcess, @lEnd)
		Else
			If File(cStartPath + "\backup\" + cBkp) .And. (FErase(cStartPath + "\backup\" + cBkp) != 0)//Deleta o arquivo de backup
				("TRBBKP")->(dbCloseArea())
				If File(cStartPath + "\backup\" + cBkp) .And. (FErase(cStartPath + "\backup\" + cBkp) != 0)//da pasta NG/backup
					MsgStop("Erro ao tentar remover o arquivo de backup.","Atenção")
				EndIf
			EndIf

			MsgInfo(STR0006 + CRLF + STR0007)//Importação executada com sucesso
			lRet := .T.
			lRepFile := .T.
		EndIf

		If lEnd
			NGMSGMEMO("Processo abortado.")
			If File(cStartPath + "\backup\" + cBkp)
				FErase(cStartPath + "\backup\" + cBkp)//Deleta o arquivo de backup da pasta NG/backup
			EndIf
			lRet := .T.
		EndIf
	EndIf
Else
	lRet := .F.
EndIf

If lRet

	If !lDelARQ
		lDelARQ := fDelTTab("TRBARQ")
	EndIf

	If lRepFile
		If GetClientIP() <> "127.0.0.1" //Se o IP for diferente do localhost, o usuário está executando remotamente
			If !File("\\" + GetSrvInfo()[1] + Right(cNGPath, Len(cNGPath)-2) + "\processados\" + GetFileName(cFile))
				If(__CopyFile(cFile, "\\" + GetSrvInfo()[1] + Right(cNGPath, Len(cNGPath)-2) + "\processados\" + GetFileName(cFile)))
					FErase(cFile)
				EndIf
			EndIf
		Else
			If !File(cDicPath + "\ng\processados\" + GetFileName(cFile))
				If(CpyT2S(cFile, cDicPath + "\ng\processados\"))
					FErase(cFile)
				EndIf
			EndIf
		EndIf
	EndIf

EndIf

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fCriaMkb
Cria o markbrowse para exibir a exportação

@sample
fCriaMkb()

@author Wexlei Silveira
@since 15/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fCriaMkb()

Local nComboIdx, cPesquisa := Space(30)
Local aTRB := {}, aIdx := {}

AAdd(aTRB, {"OK","C",""})
AAdd(aTRB, {"T9_FILIAL","C","Filial"})
AAdd(aTRB, {"T9_CODBEM","C","Código do Bem"})
AAdd(aTRB, {"T9_NOME","C","Nome"})
AAdd(aTRB, {"T9_TIPMOD","C","Tipo Modelo"})
AAdd(aTRB, {"T9_CODFAMI","C","Família"})

aAdd(aIdx, "Bem")
aAdd(aIdx, "Filial")
aAdd(aIdx, "Filial + Bem")
aAdd(aIdx, "Tipo Modelo")
aAdd(aIdx, "Família")
aAdd(aIdx, "Filial + Bem + Tipo Modelo + Família")

cIdx := aIdx[1]

DbSelectArea(cTRBMKB)
Dbgotop()

DEFINE MSDIALOG oDlgMkb TITLE OemToAnsi(cTitle) From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd COLOR CLR_BLACK,CLR_WHITE PIXEL

oMark := MsSelect():NEW((cTRBMKB),"OK",,aTRB,@lInverte,@cMarca,,,,oDlgMkb)
oMark:bMark := {|| fMark(cMarca,lInverte,(cTRBMKB)->(Recno())) .And. oMark:oBROWSE:REFRESH(.T.)}
oMark:oBrowse:lHASMARK := .T.
oMark:oBrowse:lCANALLMARK := .F.
oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

oPnlTop := TPanel():New(1, 1,, oDlgMkb,,,,,CLR_HGRAY, 400, 12, .F., .F.)
oPnlTop:Align := CONTROL_ALIGN_TOP
oPnlBusca := TPanel():New(1, 1,, oPnlTop,,,,,CLR_HGRAY, 300, 12, .F., .F.)
oPnlBusca:Align := CONTROL_ALIGN_LEFT
nComboIdx := TComboBox():New(1, 2,{| u | If(PCount() > 0, cIdx := u, cIdx)}, aIdx, 90, 10, oPnlBusca,,,,,,.T.,,,,,,,,,"cIdx")
@01,95 Get cPesquisa Size 120,8 Picture "@X XXXXXXXXXXXXXXXXXXXXXXXXXXXXX" Pixel Of oPnlBusca
@01,220 BUTTON "Pesquisar" SIZE 036,010 Pixel OF oPnlBusca ACTION(fBusca(cIdx, cPesquisa))

oPnlBtm := TPanel():New(200, 400,, oDlgMkb,,,,,CLR_HGRAY, 200, 12, .F., .F.)
oPnlBtm:Align := CONTROL_ALIGN_BOTTOM
oPnlOK := TPanel():New(200, 400,, oPnlBtm,,,,,CLR_HGRAY, 80, 12, .F., .F.)
oPnlOK:Align := CONTROL_ALIGN_RIGHT
@ 1,1 BUTTON "Cancelar" SIZE 036,010 Pixel OF oPnlOK ACTION(oDlgMkb:End())
@ 1,40 BUTTON "OK" SIZE 036,010 Pixel OF oPnlOK ACTION(fGeraArq())

Activate MsDialog oDlgMkb Centered

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fMark
Efetua a marcação do registro

@sample
fMark(cMarca,lInverte,nRegs)

@author Wexlei Silveira
@since 15/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fMark(cMarca,lInverte,nRegs)

Local aArea := GetArea()

DbSelectArea(cTRBMKB)
Dbgotop()
While !EoF()
	RecLock((cTRBMKB),.F.)
	If nRegs == (cTRBMKB)->(Recno())
		If IsMark("OK",cMarca,lInverte)
			(cTRBMKB)->OK := cMarca
			AAdd(aBens, (cTRBMKB)->T9_CODBEM)
		Else
			(cTRBMKB)->OK := "  "
			ADel(aBens, AScan(aBens,{|cBem| cBem == (cTRBMKB)->T9_CODBEM}))
			ASize(aBens, Len(aBens)-1)
		EndIf
	Endif
	Dbskip()
	(cTRBMKB)->(MSUnlock())
End

RestArea(aArea)

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fBusca
Efetua a busca do registro

@sample
fBusca(cIndex, cPesquisa)

@param cIndex: Indice de pesquisa do arquivo
@param cPesquisa: valor a ser pesquisado no arquivo
@author Wexlei Silveira
@since 15/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fBusca(cIndex, cPesquisa)

If(Empty(Trim(cPesquisa)))

	MsgStop("O campo de pesquisa está vazio.")

Else

	dbSelectArea(cTRBMKB)

	If(cIndex == "Bem")
		dbSetOrder(01)
	ElseIf(cIndex == "Filial")
		dbSetOrder(02)
	ElseIf(cIndex == "Filial + Bem")
		dbSetOrder(03)
	ElseIf(cIndex == "Tipo Modelo")
		dbSetOrder(04)
	ElseIf(cIndex == "Família")
		dbSetOrder(05)
	ElseIf(cIndex == "Filial + Bem + Tipo Modelo + Família")
		dbSetOrder(06)
	EndIf

	dbSeek(Upper(cPesquisa), .T.)

EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} GetNGPath
Retorna o caminho completo da pasta NG

@sample
GetNGPath()

@author Wexlei Silveira
@since 26/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function GetNGPath()

Local cRootPath := GetPvProfString(GetEnvServer(), "RootPath", "ERROR", GetADV97()) + cStartPath

If GetClientIP() <> "127.0.0.1" //Se o IP for diferente do localhost, o usuário está executando remotamente
	cRootPath := "\\" + GetSrvInfo()[1] + Right(cRootPath, Len(cRootPath)-2)
EndIf

Return cRootPath
//---------------------------------------------------------------------
/*/{Protheus.doc} GetFileName
Retorna o nome do arquivo do endereço especificado

@sample
GetFileName(cPath)

@param: cPath: string com o caminho completo do arquivo
@author Wexlei Silveira
@since 04/02/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function GetFileName(cPath)

Local cFile := Right(cPath, Len(cPath)-RAt("\",cPath))

Return cFile
//---------------------------------------------------------------------
/*/{Protheus.doc} CriaDirNG
Cria as pastas NG, NG\Backup e NG\Processados

@sample
CriaDirNG()

@author Wexlei Silveira
@since 18/02/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function CriaDirNG()

Local nRet := MakeDir(cDicPath + "\ng")
Local lRet

If !(nRet == 0 .Or. nRet == 5) //criou ou ja existe
	MsgError("Não foi possível criar o diretório. Erro: " + cValToChar(FError()))
	lRet := .F.
Else
	conout("NG - pasta " + cDicPath + "\ng" + " existe")
	nRet := MakeDir(cDicPath + "\ng" + "\backup")
	If !(nRet == 0 .Or. nRet == 5) //criou ou ja existe
		MsgError("Não foi possível criar o diretório. Erro: " + cValToChar(FError()))
		lRet := .F.
	Else
		conout("NG - pasta " + cDicPath + "\ng" + "\backup" + " existe")
		lRet := .T.
	EndIf

	nRet := MakeDir(cDicPath + "\ng" + "\processados")
	If !(nRet == 0 .Or. nRet == 5) //criou ou ja existe
		MsgError("Não foi possível criar o diretório. Erro: " + cValToChar(FError()))
		lRet := .F.
	Else
		conout("NG - pasta " + cDicPath + "\ng" + "\processados" + " existe")
		lRet := .T.
	EndIf
EndIf

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fGeraArq
Cria o arquivo dbf/dtc com base nos bens selecionados e salva no diretório
padrão.

@sample
fGeraArq()

@author Wexlei Silveira
@since 15/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fGeraArq()

Local cArqDot := "NG876" + RetSqlName("STP") + cValToChar(Year(Date())) + cValToChar(Month(Date())) +;
				 StrZero(Day(Date()),2) + StrTran(Time(),":","")
Local nLoop, cBens//, nDir := 0 // Nome do arquivo (Padrão: NG876STPX00YYYYMMDDHHMMSS.dbf)
Local cFile

	If Len(aBens) == 0
		MsgStop("Selecione um ou mais registros para gerar o arquivo.","Atenção")
		Return .F.
	EndIf

	Define MsDialog oDlg From 0,0 To 100,285 Title "Nome do arquivo" Pixel Style DS_MODALFRAME
	@06,05 Say "Nome do arquivo:" Pixel Of oDlg
	@05,50 Get cArqDot Size 80,10 Picture "@X XXXXXXXXXXXXXXXXXXXXXXXXXX" Pixel Of oDlg
	oPnlOK := TPanel():New(100, 260,, oDlg,,,,,CLR_HGRAY, 200, 15, .F., .F.)
	oPnlOK:Align := CONTROL_ALIGN_BOTTOM
	@ 1,60 BUTTON "OK" SIZE 036,010 Pixel OF oPnlOK ACTION(oDlg:End())
	Activate MsDialog oDlg Centered

	cArqDot := StrTran(cArqDot, "\", "_", 1,)//Substitui caracteres inválidos para nomeação de arquivo
	cArqDot := StrTran(cArqDot, "/", "_", 1,)
	cArqDot := StrTran(cArqDot, ":", "_", 1,)
	cArqDot := StrTran(cArqDot, "*", "_", 1,)
	cArqDot := StrTran(cArqDot, "?", "_", 1,)
	cArqDot := StrTran(cArqDot, '"', "_", 1,)
	cArqDot := StrTran(cArqDot, "<", "_", 1,)
	cArqDot := StrTran(cArqDot, ">", "_", 1,)
	cArqDot := StrTran(cArqDot, "|", "_", 1,)

	cArqDot := RTrim(cArqDot) + cDbExt

	cBens := ""

	For nLoop := 1 to Len(aBens)//Converte o array de bens marcados numa string sequencial
		cBens += "'"+AllTrim(aBens[nLoop])+"'" //separado por vírgula para se adequar ao comando SELECT
		cBens += If(nLoop < Len(aBens), ", ", "")
	Next nLoop

	cQryDbf := "SELECT STP.TP_FILIAL, STP.TP_CODBEM, STP.TP_DTLEITU, STP.TP_HORA, STP.TP_POSCONT, STP.TP_ACUMCON, STP.TP_TIPOLAN, "
	cQryDbf	+= "'" + IIF(lParcial == .T., DToS(dtIni), "") + "' AS DT_PARCIAL"
	cQryDbf	+= "  FROM " + RetSqlName("STP")+" STP JOIN "+RetSQLName("ST9")+" ST9 "
	cQryDbf	+= "    ON STP.TP_FILIAL||STP.TP_CODBEM = ST9.T9_FILIAL||ST9.T9_CODBEM"
	cQryDbf	+= " WHERE STP.D_E_L_E_T_ <> '*'"
	cQryDbf	+= "   AND ST9.D_E_L_E_T_ <> '*'"
	cQryDbf	+= "   AND TP_CODBEM IN ("+ cBens +")"
	If lParcial
		cQryDbf	+= "   AND STP.TP_DTLEITU >= '"+ DToS(dtIni) + "'"
	EndIf
	cQryDbf	+=	" ORDER BY TP_CODBEM, TP_DTLEITU, TP_HORA, TP_FILIAL ASC"

	cTRBDBF := GetNextAlias()

	cTRBDBF := CriaTrab(aDBFSTP)
	dbUseArea(.T.,,cTRBDBF,(cTRBDBF),.F.)
	SqlToTrb(cQryDbf,aDBFSTP,cTRBDBF)

	If (cTRBDBF)->(RecCount()) == 0
		MsgStop("Não foram encontrados registros de contador " + IIF(lParcial, "no período ","") + "para o(s) bem(ns) selecionado(s).", "Atenção")
		Return .F.
	EndIf

	(cTRBDBF)->(dbCloseArea())

	If !CpyS2T(cDicPath + "\" + cTRBDBF + cDbExt, cTempPath)
		MsgStop("Erro [1] ao copiar arquivo " + cTRBDBF + cDbExt + " para pasta " + cTempPath, "Atenção")
		conout("Erro [1] ao copiar arquivo " + cTRBDBF + cDbExt + " para pasta " + cTempPath)
		conout(FERROR())
		Return .F.
	Else
		conout("NG - arquivo " + cTRBDBF + cDbExt + " copiado com sucesso para a pasta " + cTempPath)
	EndIf

	If(FRename(cTempPath + cTRBDBF + cDbExt, cTempPath + cArqDot) != 0)
		MsgStop("Erro [2] ao renomear arquivo " + cTempPath + cTRBDBF + cDbExt + " para " + cTempPath + cArqDot + ".", "Atenção")
		Conout("Erro [2] ao renomear arquivo " + cTempPath + cTRBDBF + cDbExt + " para " + cTempPath + cArqDot + ".")
		conout(FERROR())
		Return .F.
	Else
		conout("NG - arquivo " + cTempPath + cTRBDBF + cDbExt + " renomeado com sucesso para " + cTempPath + cArqDot)
	EndIf

	Sleep(1000)//Tempo necessário para garantir a cópia do arquivo do temp para a pasta NG.
	If !CpyT2S(cTempPath + cArqDot, cDicPath + "\NG")
		MsgStop("Erro [3] ao copiar arquivo " + cTempPath + cTRBDBF + cDbExt + " para pasta " + "\NG","Atenção")
		Conout("Erro [3] ao copiar arquivo " + cTempPath + cTRBDBF + cDbExt + " para pasta " + "\NG")
		conout(FERROR())
		Return .F.
	Else
		conout("NG - arquivo " + cTempPath + cTRBDBF + cDbExt + " copiado com sucesso para a pasta NG")
	EndIf

	If(FErase(cDicPath + "\" + cTRBDBF + cDbExt) != 0)
		MsgStop("Erro [4] ao excluir arquivo " + cTRBDBF + cDbExt, "Atenção")
		Conout("Erro [4] ao excluir arquivo " + cTRBDBF + cDbExt)
		conout(FERROR())
		Return .F.
	Else
		conout("NG - arquivo "+ cTRBDBF + cDbExt+" excluído com sucesso")
	EndIf

	If(FErase(cTempPath + cArqDot) != 0)
		MsgStop("Erro [4] ao excluir arquivo " + cTempPath + cArqDot, "Atenção")
		Conout("Erro [4] ao excluir arquivo " + cTempPath + cArqDot)
		conout(FERROR())
		Return .F.
	Else
		conout("NG - arquivo " + cTempPath + cArqDot + " excluído com sucesso")
	EndIf

	conout("Arquivo gerado com sucesso em: " + cNGPath + "\" + cArqDot)
	MsgInfo("Arquivo gerado com sucesso em: " + cNGPath + "\" + cArqDot)

	fDelTTab(cTRBDBF)

	oDlgMkb:End()

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fBkpTab
Cria um arquivo de backup para a tabela

@sample
fBkpTab(cTable, cBem)

@param cTable - Nome da tabela a ser copiada - Obrigatorio
@param cBem - Nome do campo com o código do bem - Obrigatorio

@author Wexlei Silveira
@since 26/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fBkpTab(cTable, cBem, oProcess,lEnd)

Local cNameBKP := RetSqlName(cTable) + "_" + cValToChar(Year(Date())) + cValToChar(Month(Date())) + cValToChar(Day(Date())) +;
                  StrTran(Time(),":","") + "_backup" + cDbExt
Local cBens := ""
Local nLoop
Local cQry := ""

If(cTable == "")
	Return "ERROR"
EndIf

oProcess:SetRegua2(Len(aBens))
For nLoop := 1 to Len(aBens)//Converte o array de bens marcados numa string sequencial
	oProcess:IncRegua2("Efetuando backup do bem " + Trim(aBens[nLoop,1]) + "...")
	cBens += "'" + AllTrim(aBens[nLoop,1]) + "'" //separado por vírgula para se adequar ao comando SELECT
	cBens += If(nLoop < Len(aBens), ", ", "")
Next nLoop

cQry := "SELECT * FROM " + RetSqlName(cTable) + " WHERE " + cBem + " IN ("+ cBens +") AND D_E_L_E_T_ <> '*'"

dbSelectArea(cTable)
cTRBBKP := GetNextAlias()
dbGoTop()

cTRBBKP := CriaTrab(DBStruct())
dbUseArea(.T.,,cTRBBKP,(cTRBBKP),.F.)
SqlToTrb(cQry,DBStruct(),cTRBBKP)
(cTRBBKP)->(dbCloseArea())

If(!CpyS2T(cDicPath + "\" + cTRBBKP + cDbExt, cTempPath))
	MsgStop("Erro ao criar arquivo de backup.","Atenção")//Cria arquivo de backup no temp
	conout(FERROR())
	Return "ERROR"
ElseIf(FErase(cDicPath + "\" + cTRBBKP + cDbExt) != 0)//exclui arquivo na pasta do dicionario
	MsgStop("Erro ao excluir arquivo.","Atenção")
	Return "ERROR"
ElseIf !CpyT2S( cTempPath + cTRBBKP + cDbExt, cDicPath + "\NG\backup")
	MsgStop("Erro ao criar arquivo de backup.","Atenção")//Copia arquivo de backup no temp para a pasta backup
	conout(FERROR())
	Return "ERROR"
ElseIf(FErase(cTempPath + cTRBBKP + cDbExt) != 0)//exclui arquivo de backup no temp
	MsgStop("Erro ao excluir arquivo.","Atenção")
	Return "ERROR"
ElseIf(FRename(cDicPath + "\NG\backup\" + cTRBBKP + cDbExt, cDicPath + "\NG\backup\" + cNameBKP) != 0)
	MsgStop("Erro ao renomear arquivo.","Atenção")//Renomeia arquivo de backup
	Return "ERROR"
EndIf

fDelTTab(cTRBBKP)

Return cNameBKP
//---------------------------------------------------------------------
/*/{Protheus.doc} fLoadArq
Carrega o arquivo selecionado pelo usuário

@sample
fLoadArq(cFile)

@param cFile: caminho do arquivo selecionado pelo usuário
@author Wexlei Silveira
@since 26/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fLoadArq(cFile,oProcess,lEnd)

If !Lower(cStartPath) $ Lower(cFile)
	MsgStop("O arquivo de importação deve estar no diretório do dicionário.")
	Return .F.
EndIf

dbUseArea(.T., "DBFCDX", "\" + Right(Lower(cFile), Len(cFile) - RAt(Lower(cDicPath), Lower(cFile))), "TRBARQ", .T., .F.)

cInTRB1 := CriaTrab(Nil, .F.)
cInTRB2 := CriaTrab(Nil, .F.)
cInTRB3 := CriaTrab(Nil, .F.)
IndRegua(("TRBARQ"),cInTRB1,"TP_CODBEM",,,"Selecionando Registros...")
IndRegua(("TRBARQ"),cInTRB2,"TP_CODBEM + DTOS(TP_DTLEITU) + TP_HORA + TP_FILIAL",,,"Selecionando Registros...")
IndRegua(("TRBARQ"),cInTRB3,"TP_FILIAL + TP_CODBEM + DTOS(TP_DTLEITU) + TP_HORA",,,"Selecionando Registros...")
dbClearIndex()
dbSetIndex(cInTRB1 + OrdBagExt())
dbSetIndex(cInTRB2 + OrdBagExt())
dbSetIndex(cInTRB3 + OrdBagExt())

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fIniValid
Executa as validações iniciais dos bens

@sample
fIniValid()

@author Wexlei Silveira
@since 17/11/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fIniValid(oProcess,lEnd)

Local nX
Local cErro := ""

oProcess:SetRegua2(Len(aBens))
For nX := 1 To Len(aBens)

	oProcess:IncRegua2("Validando bem " + Trim(aBens[nX,1]))

	cErro := fValidTpI(aBens[nX,1])//validacao inicial (tipo inclusao)
	aBens[nX, 3] += cErro + If(!Empty(cErro), CRLF, "")//Marca o registro com erro
	cErro := MNT876VLT(aBens[nX,1])//valida relacionamentos
	aBens[nX, 3] += cErro + If(!Empty(cErro), CRLF, "")//Marca o registro com erro

	cErro := fValidHis(aBens[nX,1])//validacao inicial (em relacao as filiais)
	aBens[nX, 3] += cErro + If(!Empty(cErro), CRLF, "")//Marca o registro com erro

	If!Empty(aBens[nX, 3])
		lErro := .T.
	EndIf
Next nX

Return lErro
//---------------------------------------------------------------------
/*/{Protheus.doc} fAtuTRB
Atualiza a TRB com os dados alterados pelo usuário e insere no array aBens

@sample
fAtuTRB()

@author Wexlei Silveira
@since 02/12/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fAtuTRB(oProcess,lEnd)

Local nX

dbSelectArea("TRBARQ")
("TRBARQ")->(dbGoTop())
While ("TRBARQ")->(!EoF())
	RecLock(("TRBARQ"),.F.)
	DBDelete()
	("TRBARQ")->(MsUnLock())
	dbSkip()
EndDo

For nX := 1 To Len(oGetDBF:aCols)
	If !oGetDBF:aCols[nX][Len(oGetDBF:aCols[nX])]
		RecLock(("TRBARQ"), .T.)
		("TRBARQ")->TP_FILIAL := oGetDBF:aCols[nX][nPosFilial]
		("TRBARQ")->TP_CODBEM := oGetDBF:aCols[nX][nPosCodBem]
		("TRBARQ")->TP_DTLEITU := oGetDBF:aCols[nX][nPosDtLeitu]
		("TRBARQ")->TP_HORA := oGetDBF:aCols[nX][nPosHora]
		("TRBARQ")->TP_POSCONT := oGetDBF:aCols[nX][nPosPosCont]
		("TRBARQ")->TP_ACUMCON := oGetDBF:aCols[nX][nPosAcumCon]
		("TRBARQ")->TP_TIPOLAN := oGetDBF:aCols[nX][nPosTipoLan]
		("TRBARQ")->DT_PARCIAL := dParcial
		("TRBARQ")->(MSUnlock())
	EndIf
Next nX

dbSetOrder(01)
("TRBARQ")->(dbGoTop())

Firstrec := ("TRBARQ")->(Recno())

aBens := {}

aAdd(aBens,{("TRBARQ")->TP_CODBEM, {("TRBARQ")->TP_FILIAL}, ""})

//carrega bens
oProcess:SetRegua2(Len(aBens))
While ("TRBARQ")->(!EoF())
	oProcess:IncRegua2("Carregando bem " + Trim(("TRBARQ")->TP_CODBEM) + "...")
	If ("TRBARQ")->TP_CODBEM == aBens[Len(aBens),1]
		If AScan(aBens[Len(aBens),2], {|x| x == ("TRBARQ")->TP_FILIAL }) == 0
			aAdd(aBens[Len(aBens),2], ("TRBARQ")->TP_FILIAL)
		EndIf
	Else
		aAdd(aBens,{("TRBARQ")->TP_CODBEM, {("TRBARQ")->TP_FILIAL}, ""})
	EndIf
	("TRBARQ")->(dbSkip())
EndDo

aSort(aBens)

fST9Bkp(aBens)//Realiza backup da ST9

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fImpSTP
Deleta o registro da STP, executa as validações específicas dos bens e executa a importação

@sample
fImpSTP()

@author Wexlei Silveira
@since 17/11/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fImpSTP(oProcess,lEnd)

Local nX := 0
Local nY := 0
Local aAbast := {}
Local aCont := {}
Local aQuebra := {}
Local aVirada := {}
Local aAutonomia := {}
Local ctime
Local nPosConA := -1
Local lBemTr := .F.
Local cChave := ""

oProcess:SetRegua2(Len(aBens))
For nX := 1 To Len(aBens)

	//IncProc("Validando bem " + Trim(aBens[nX,1]))
	oProcess:IncRegua2("Validando bem " + Trim(aBens[nX,1]))

	lBemTr := .F.
	dbSelectArea("ST9")
	dbSetOrder(16)
	dbSeek(aBens[nX, 1], .T.)
	While !EoF() .And. ST9->T9_CODBEM == aBens[nX, 1]
		If(ST9->T9_CODBEM == aBens[nX, 1] .And. ST9->T9_SITBEM == "T")
			lBemTr := .T.
		EndIF
	ST9->(DbSkip())
	End
	("ST9")->(dbCloseArea())

	fDelSTP(nX)//Estando tudo ok, exclui registro do bem na STP da base

	nPosConA := -1
	If cMV_Lanex $ "A"//No caso de bloqueio de contador, repassa contador de abastecimento para os contadores subsequentes
		dbSelectArea("TRBARQ")
		dbSetOrder(01)
		dbSeek(aBens[nX, 1], .T.)
		While ("TRBARQ")->(!EoF()) .And. ("TRBARQ")->TP_CODBEM == aBens[nX,1] .And. !lErro

			If ("TRBARQ")->TP_TIPOLAN $ "AQV"
				nPosConA := ("TRBARQ")->TP_POSCONT
			ElseIf !(("TRBARQ")->TP_TIPOLAN $ "IQV") .And. nPosConA != -1
		 	   RecLock(("TRBARQ"),.F.)
		 	   ("TRBARQ")->TP_POSCONT := nPosConA
		 	   ("TRBARQ")->(MSUnlock())
			EndIf

		("TRBARQ")->(dbSkip())
		End
	EndIf

	//agora valida os registros novos com as premissas básicas
	dbSelectArea("TRBARQ")
	dbSetOrder(01)
	dbSeek(aBens[nX, 1], .T.)//Inicia as validações
	cChave := ("TRBARQ")->TP_CODBEM + DTOS(("TRBARQ")->TP_DTLEITU) + ("TRBARQ")->TP_HORA + ("TRBARQ")->TP_FILIAL
	dbSetOrder(02)
	dbSeek(cChave, .T.)
	While ("TRBARQ")->(!EoF()) .And. ("TRBARQ")->TP_CODBEM == aBens[nX,1]// .And. !lErro

		ctime := time()
		conout("Processamento do registro: Bem: " + cValToChar(("TRBARQ")->TP_CODBEM) + " |Data: " + cValToChar(("TRBARQ")->TP_DTLEITU))
		conout(" |Hora: " + cValToChar(("TRBARQ")->TP_HORA) + " |Poscont: " + cValToChar(("TRBARQ")->TP_POSCONT))
		conout("Hora inicio: " + time())

		If nY > 0
			If ("TRBARQ")->TP_FILIAL == aCont[nY,2] .And. ("TRBARQ")->TP_CODBEM == aCont[nY,1] .And.;
		 	   (("TRBARQ")->TP_TIPOLAN == "C" .Or. (("TRBARQ")->TP_TIPOLAN == "A")) .And.;
		 	   (("TRBARQ")->TP_DTLEITU > aCont[nY,5] .Or. (("TRBARQ")->TP_DTLEITU == aCont[nY,5] .And.;
		 	   ("TRBARQ")->TP_HORA > aCont[nY,6])) .And. ("TRBARQ")->TP_POSCONT < aCont[nY,3]
				aBens[nX, 3] += "Posição " + cValToChar(("TRBARQ")->TP_POSCONT) + " do contador, da data: " + cValToChar(("TRBARQ")->TP_DTLEITU) +;
								" e hora: " + cValToChar(("TRBARQ")->TP_HORA) + " é menor que a posição anterior: " + cValToChar(aCont[nY,3]) +;
								"." + CRLF//Marca o registro com erro
				lErro := .T.
				aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
				cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
				cValToChar(("TRBARQ")->TP_TIPOLAN))
				("TRBARQ")->(dbSkip())
				Loop
			EndIf

			If lBemTr .And. (("TRBARQ")->TP_CODBEM == aCont[nY,1] .And. ("TRBARQ")->TP_DTLEITU == aCont[nY,5] .And.;
			   ("TRBARQ")->TP_HORA == aCont[nY,6] .And. ("TRBARQ")->TP_POSCONT != aCont[nY,3])
				aBens[nX, 3] += "Posição " + cValToChar(("TRBARQ")->TP_POSCONT) + " do contador, da data: " + cValToChar(("TRBARQ")->TP_DTLEITU) +;
								" e hora: " + cValToChar(("TRBARQ")->TP_HORA) + " é diferente da posição anterior: " + cValToChar(aCont[nY,3]) +;
								" do bem transferido." + CRLF//Marca o registro com erro
				lErro := .T.
				aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
				cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
				cValToChar(("TRBARQ")->TP_TIPOLAN))
				("TRBARQ")->(dbSkip())
				Loop
			EndIf
		EndIf

		aAdd(aCont, {("TRBARQ")->TP_CODBEM, ("TRBARQ")->TP_FILIAL, ("TRBARQ")->TP_POSCONT, ("TRBARQ")->TP_TIPOLAN, ("TRBARQ")->TP_DTLEITU,;
		             ("TRBARQ")->TP_HORA})
		nY := nY + 1

		If (("TRBARQ")->TP_POSCONT) <= 0
			aBens[nX, 3] += "Posição do contador menor ou igual a zero." + CRLF//Marca o registro com erro
			lErro := .T.
			aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
			cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
			cValToChar(("TRBARQ")->TP_TIPOLAN))
			("TRBARQ")->(dbSkip())
			Loop
		EndIf
		If Empty(("TRBARQ")->TP_DTLEITU)
			aBens[nX, 3] += "Campo Data Leitura é obrigatório." + CRLF//Marca o registro com erro
			lErro := .T.
			aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
			cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
			cValToChar(("TRBARQ")->TP_TIPOLAN))
			("TRBARQ")->(dbSkip())
			Loop
		EndIf
		If Empty(("TRBARQ")->TP_HORA)
			aBens[nX, 3] += "Campo Hora é obrigatório." + CRLF//Marca o registro com erro
			lErro := .T.
			aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
			cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
			cValToChar(("TRBARQ")->TP_TIPOLAN))
			("TRBARQ")->(dbSkip())
			Loop
		EndIf
		If Empty(("TRBARQ")->TP_POSCONT)
			aBens[nX, 3] += "Campo Contador é obrigatório." + CRLF//Marca o registro com erro
			lErro := .T.
			aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
			cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
			cValToChar(("TRBARQ")->TP_TIPOLAN))
			("TRBARQ")->(dbSkip())
			Loop
		EndIf

		If(("TRBARQ")->TP_TIPOLAN == "C" .Or. ("TRBARQ")->TP_TIPOLAN == "A" .Or. ("TRBARQ")->TP_TIPOLAN == "P")

			If ("TRBARQ")->TP_TIPOLAN == "A"
				aAbast := fVlAbast(("TRBARQ")->TP_FILIAL,("TRBARQ")->TP_CODBEM,DtoS(("TRBARQ")->TP_DTLEITU),("TRBARQ")->TP_HORA)
				// A variavel aAbast quando retorna do NGUTIL04  na função NGVALABAST pode não retornar um array,
				//dependendo a versão do fonte NGUTIL04
				lRetAba := IIf(Valtype(aAbast) == "L" , aAbast, aAbast[1])
				If !lRetAba
					aBens[nX, 3] += IIF(Valtype(aAbast) == "L", "Já existe um lançamento com essas características",aAbast[2]) + CRLF
					lErro := .T.
					aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
					cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
					cValToChar(("TRBARQ")->TP_TIPOLAN))
					("TRBARQ")->(dbSkip())
	    			Loop
	    		EndIf
			Endif
			If !CHKPOSLIM(("TRBARQ")->TP_CODBEM,("TRBARQ")->TP_POSCONT,1,("TRBARQ")->TP_FILIAL)
				aBens[nX, 3] += "Contador informado e maior do que o Limite do Contador" + CRLF//Marca o registro com erro
				lErro := .T.
				aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
				cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
				cValToChar(("TRBARQ")->TP_TIPOLAN))
				("TRBARQ")->(dbSkip())
	    		Loop
			Endif
			If(MV_PAR02 == 1)//1 = Bloquear
				aAutonomia := NGCHKHISTO(("TRBARQ")->TP_CODBEM,("TRBARQ")->TP_DTLEITU,("TRBARQ")->TP_POSCONT,("TRBARQ")->TP_HORA,1,,.F.,;
					       ("TRBARQ")->TP_FILIAL)
				If !aAutonomia[1]
					aBens[nX, 3] += aAutonomia[2] + CRLF/*"Erro de histórico do contador " + cValToChar(("TRBARQ")->TP_POSCONT) + " da data: " +;
									cValToChar(("TRBARQ")->TP_DTLEITU) + " e hora: " + cValToChar(("TRBARQ")->TP_HORA) +;
									"." + CRLF*///Marca o registro com erro
					lErro := .T.
					aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
					cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
					cValToChar(("TRBARQ")->TP_TIPOLAN))
					("TRBARQ")->(dbSkip())
					Loop
				Endif
			ElseIf(MV_PAR02 == 2)//Liberar
				If !NGCHKHISTO(("TRBARQ")->TP_CODBEM,("TRBARQ")->TP_DTLEITU,("TRBARQ")->TP_POSCONT,("TRBARQ")->TP_HORA,1,,.F.,;
					       ("TRBARQ")->TP_FILIAL)[1]
					aBens[nX, 3] += "Erro de histórico do contador: Data Leitura: " + cValToChar(("TRBARQ")->TP_DTLEITU) +;
									" Posição contador: " + cValToChar(("TRBARQ")->TP_POSCONT) + " Hora: " + cValToChar(("TRBARQ")->TP_HORA) +;
									 ". Este erro foi ignorado." + CRLF//Marca o registro com erro
				Endif
			ElseIf(MV_PAR02 == 3)//3 = Perguntar
				If !NGCHKHISTO(("TRBARQ")->TP_CODBEM,("TRBARQ")->TP_DTLEITU,("TRBARQ")->TP_POSCONT,("TRBARQ")->TP_HORA,1,,.T.,;
				               ("TRBARQ")->TP_FILIAL)
					aBens[nX, 3] += "Erro de histórico do contador: Data Leitura: " + cValToChar(("TRBARQ")->TP_DTLEITU) + " Posição contador: " +;
									cValToChar(("TRBARQ")->TP_POSCONT) + " Hora: " + cValToChar(("TRBARQ")->TP_HORA) + CRLF
					lErro := .T.//Marca o registro com erro
					aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
					cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
					cValToChar(("TRBARQ")->TP_TIPOLAN))
					("TRBARQ")->(dbSkip())
					Loop
				Endif
			EndIf
			If(MV_PAR01 == 1)//1 = Bloquear
				If !NGVALIVARD(("TRBARQ")->TP_CODBEM,("TRBARQ")->TP_POSCONT,("TRBARQ")->TP_DTLEITU,("TRBARQ")->TP_HORA,1,.F.,,;
				               ("TRBARQ")->TP_FILIAL)[1]
					aBens[nX, 3] += "Erro de variação dia do contador " + cValToChar(("TRBARQ")->TP_POSCONT) + " da data: " +;
									cValToChar(("TRBARQ")->TP_DTLEITU) + " e hora: " + cValToChar(("TRBARQ")->TP_HORA) +;
									"." + CRLF//Marca o registro com erro
					lErro := .T.
					aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
					cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
					cValToChar(("TRBARQ")->TP_TIPOLAN))
					("TRBARQ")->(dbSkip())
					Loop
				Endif
			ElseIf(MV_PAR01 == 2)//Liberar
				If !NGVALIVARD(("TRBARQ")->TP_CODBEM,("TRBARQ")->TP_POSCONT,("TRBARQ")->TP_DTLEITU,("TRBARQ")->TP_HORA,1,.F.,,;
				               ("TRBARQ")->TP_FILIAL)[1]
					aBens[nX, 3] += "Erro de variação dia do contador " + cValToChar(("TRBARQ")->TP_POSCONT) + " da data: " +;
					                 cValToChar(("TRBARQ")->TP_DTLEITU) + " e hora: " + cValToChar(("TRBARQ")->TP_HORA) +;
					                 ". Este erro foi ignorado." + CRLF//Marca o registro com erro, mas não impede de inserir.
				Endif
			ElseIf(MV_PAR01 == 3)//3 = Perguntar
				If !NGVALIVARD(("TRBARQ")->TP_CODBEM,("TRBARQ")->TP_POSCONT,("TRBARQ")->TP_DTLEITU,("TRBARQ")->TP_HORA,1,.T.,,;
				               ("TRBARQ")->TP_FILIAL)
					aBens[nX, 3] += "Erro de variação dia do contador " + cValToChar(("TRBARQ")->TP_POSCONT) + " da data: " +;
									cValToChar(("TRBARQ")->TP_DTLEITU) + " e hora: " + cValToChar(("TRBARQ")->TP_HORA) +;
									"." + CRLF//Marca o registro com erro
					lErro := .T.
					aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
					cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
					cValToChar(("TRBARQ")->TP_TIPOLAN))
					("TRBARQ")->(dbSkip())
					Loop
				Endif
			EndIf
		EndIf

		If(("TRBARQ")->TP_TIPOLAN == "V")

			aVirada := NGCHKVIRAD(("TRBARQ")->TP_CODBEM,("TRBARQ")->TP_DTLEITU,("TRBARQ")->TP_POSCONT,("TRBARQ")->TP_HORA,1,;
			                      ("TRBARQ")->TP_FILIAL, .F., .T.)
			If !aVirada[1]
				aBens[nX, 3] += AllTrim(("TRBARQ")->TP_CODBEM) + ":" + CRLF +;//Marca o registro com erro.
				                aVirada[2] + CRLF
				lErro := .T.
				aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
				cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
				cValToChar(("TRBARQ")->TP_TIPOLAN))
				("TRBARQ")->(dbSkip())
			EndIf

		EndIf

		If ("TRBARQ")->TP_TIPOLAN == "Q"

			If !Empty(("TRBARQ")->TP_DTLEITU) .And. !Empty(("TRBARQ")->TP_POSCONT) .And. !Empty(("TRBARQ")->TP_HORA)
			   //Valida as informacoes da quebra do contador 1
			   aQuebra := NG840VEINF(("TRBARQ")->TP_CODBEM,DToC(("TRBARQ")->TP_DTLEITU),("TRBARQ")->TP_HORA,1,.F.,("TRBARQ")->TP_FILIAL, .T.)
			   If !aQuebra[1]
					aBens[nX, 3] += "Erro na quebra de contador do bem " + cValToChar(("TRBARQ")->TP_CODBEM) + " com data " +;
					                cValToChar(("TRBARQ")->TP_DTLEITU) + " e hora " + cValToChar(("TRBARQ")->TP_HORA) + ": " +;
					                aQuebra[2] + CRLF//Inconsistência na quebra do contador.
					lErro := .T.
					aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
					cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
					cValToChar(("TRBARQ")->TP_TIPOLAN))
					("TRBARQ")->(dbSkip())
					Loop
			   EndIf
			EndIf

		EndIf

		If !lErro
			fInsSTP()//Insere os bens que não tem inconsistência
		EndIf

		("TRBARQ")->(dbSkip())

		If !lErro
			conout("Hora fim: " + time() + " Total: " + ElapTime(cValToChar(ctime), cValToChar(time())))
		EndIf

	EndDo

	If Empty(aBens[nX, 3]) .Or. (!Empty(aBens[nX, 3]) .And. AT("ignorado.", aBens[nX, 3]) != 0)
		fUpdRel()//Atualiza as tabelas relacionadas
	EndIf
Next nX

Return lErro
//---------------------------------------------------------------------
/*/{Protheus.doc} fDelSTP
Exclui os registros da STP antes de validar

@sample
fDelSTP(nPos)

@param nPos: Posição do bem no array
@author Wexlei Silveira
@since 17/11/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fDelSTP(nPos)

Local nY

For nY := 1 To Len(aBens[nPos,2]) //percorre cada filial em que o bem esteve
	dbSelectArea("STP")
	dbSetOrder(05)
	dbSeek(aBens[nPos,2,nY] + aBens[nPos,1] + dParcial, .T.)
	While !EoF() .And. Empty(aBens[nPos, 3])
		If STP->TP_CODBEM != aBens[nPos,1]
			Exit
		EndIf
		If STP->TP_TIPOLAN != "I"
			NGDELETAREG("STP")
		ElseIf !Empty(aTemInc) .And. aScan(aTemInc[Len(aTemInc)], aBens[nPos,1]) > 0
			If aTemInc[aScan(aTemInc[Len(aTemInc)], STP->TP_CODBEM),2] == "A"
				NGDELETAREG("STP")
			EndIf
		EndIf
		dbSkip()
	EndDo
	("STP")->(dbCloseArea())
Next nY

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fInsSTP
Insere os registros validados na STP

@sample
fInsSTP()

@author Wexlei Silveira
@since 17/11/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fInsSTP()

Local nVarDia := 0
Local nAcumCon := 0


If ("TRBARQ")->TP_TIPOLAN == "I"
	If cChaveInc == (("TRBARQ")->TP_FILIAL + ("TRBARQ")->TP_CODBEM + DTOS(("TRBARQ")->TP_DTLEITU) + ("TRBARQ")->TP_HORA) //Primeiro registro de inclusão do bem
		nAcumCon := ("TRBARQ")->TP_ACUMCON
	Else//Inclusão de transferência, repete o acumulado anterior
		nAcumCon := nAcumAnt
	EndIf
ElseIf ("TRBARQ")->TP_TIPOLAN $ "QV"

	nAcumCon := nAcumAnt

Else

	nAcumCon := (("TRBARQ")->TP_POSCONT - nContAnt) + nAcumAnt

EndIf

nVarDia := NGVARIADT(("TRBARQ")->TP_CODBEM, ("TRBARQ")->TP_DTLEITU, 1, nAcumCon, .T., .T., ("TRBARQ")->TP_FILIAL)

If(("TRBARQ")->TP_TIPOLAN == "Q")//Grava registro de quebra do contador

	NGGRAVAHIS(("TRBARQ")->TP_CODBEM,("TRBARQ")->TP_POSCONT,nVarDia,("TRBARQ")->TP_DTLEITU,;
			   nAcumCon,ST9->T9_VIRADAS,("TRBARQ")->TP_HORA,1,("TRBARQ")->TP_TIPOLAN)

	("ST9")->(dbCloseArea())

ElseIf (("TRBARQ")->TP_TIPOLAN == "I")//Grava registro de Inclusão

	NGGRAVAHIS(("TRBARQ")->TP_CODBEM,("TRBARQ")->TP_POSCONT,nVarDia,("TRBARQ")->TP_DTLEITU,nAcumCon,0,;
	           ("TRBARQ")->TP_HORA,1,"I",("TRBARQ")->TP_FILIAL)
Else
	NGTRETCON(("TRBARQ")->TP_CODBEM,("TRBARQ")->TP_DTLEITU,("TRBARQ")->TP_POSCONT,("TRBARQ")->TP_HORA,1,,.T.,;
	          ("TRBARQ")->TP_TIPOLAN,("TRBARQ")->TP_FILIAL)
EndIf

dbSelectArea("STP")
dbSetOrder(05)
If dbSeek(("TRBARQ")->TP_FILIAL+("TRBARQ")->TP_CODBEM+DToS(("TRBARQ")->TP_DTLEITU)+("TRBARQ")->TP_HORA)
	nAcumAnt := ("STP")->TP_ACUMCON
	nContAnt := ("STP")->TP_POSCONT
Else
	nAcumAnt := nAcumCon
	nContAnt := ("TRBARQ")->TP_POSCONT
EndIf

DbSelectArea("ST9")
DbSetOrder(1)
If DbSeek(("TRBARQ")->TP_FILIAL+("TRBARQ")->TP_CODBEM)

	RecLock("ST9",.F.)
	ST9->T9_POSCONT := ("TRBARQ")->TP_POSCONT
	If ("TRBARQ")->TP_DTLEITU > ST9->T9_DTULTAC
		ST9->T9_DTULTAC := ("TRBARQ")->TP_DTLEITU
	EndIf
	ST9->T9_CONTACU := nAcumCon
	ST9->(MsUnlock())
EndIf

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdRel
Atualiza as tabelas relacionadas

@sample
fUpdRel()

@author Wexlei Silveira
@since 17/11/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fUpdRel()

Local nY

For nY := 1 To Len(aRelacTbl)
	dbSelectArea(aRelacTbl[nY,1])
	dbGoTo(aRelacTbl[nY,2])
	If !EoF()
		RecLock(aRelacTbl[nY,1],.F.)
		&((aRelacTbl[nY,1])+"->"+(aRelacTbl[nY,3])) := (aRelacTbl[nY,4])
		(aRelacTbl[nY,1])->(MsUnLock())
	EndIf
Next nY

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fAddMsg
Compoe mensagem de erro com quebra de linha das validacoes do bem

@sample
fAddMsg()

@author Wexlei Silveira
@since 11/11/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fAddMsg()

Local cMens := "", nI

For nI := 1 To Len(aBens)
	If !Empty(aBens[nI, 3])
		cMens += RTrim(cValToChar(aBens[nI, 1])) + If(RTrim(cValToChar(aBens[nI, 2])) != "", " / " +;
				 RTrim(cValToChar(aBens[nI, 2])), "") + ":" + CRLF + aBens[nI, 3] + CRLF
	EndIf
Next nI

Return cMens
//---------------------------------------------------------------------
/*/{Protheus.doc} fRecBkp
Carrega o arquivo de backup da STP para restaurar os dados do bem com inconsistencia

@sample
fRecBkp()

@author Wexlei Silveira
@since 11/11/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fRecBkp()

Local nI, nX, nY

For nX := 1 to Len(aBens)//Exclui registro do bem que já foi inserido na STP da base
	For nY := 1 To Len(aBens[nX,2]) //percorre cada filial em que o bem esteve
		dbSelectArea("STP")
		dbSetOrder(02)
		dbSeek(aBens[nX,2,nY] + aBens[nX,1])
		While dbSeek(aBens[nX,2,nY]+aBens[nX,1]) .And. Empty(aBens[nX, 3])
			NGDELETAREG("STP")
			dbSkip()
		EndDo
		("STP")->(dbCloseArea())
	Next nY
Next nX

If(!lTRBBKP)
	dbUseArea(.T., "DBFCDX", cStartPath + "\backup\" + cBkp, "TRBBKP", .T., .F.)
	lTRBBKP := .T.
EndIf

Dbselectarea("TRBBKP")
Dbgotop()
While ("TRBBKP")->(!EoF())
	dbSelectArea("STP")
	dbSetOrder(05)
	If !dbSeek(("TRBBKP")->TP_FILIAL+("TRBBKP")->TP_CODBEM+DToS(("TRBBKP")->TP_DTLEITU)+("TRBBKP")->TP_HORA)
		RecLock('STP', .T.)
		STP->TP_FILIAL := ("TRBBKP")->TP_FILIAL
		STP->TP_ORDEM := ("TRBBKP")->TP_ORDEM
		STP->TP_PLANO := ("TRBBKP")->TP_PLANO
		STP->TP_CODBEM := ("TRBBKP")->TP_CODBEM
		STP->TP_SERVICO := ("TRBBKP")->TP_SERVICO
		STP->TP_SEQUENC := ("TRBBKP")->TP_SEQUENC
		STP->TP_DTORIGI := ("TRBBKP")->TP_DTORIGI
		STP->TP_POSCONT := ("TRBBKP")->TP_POSCONT
		STP->TP_DTREAL := ("TRBBKP")->TP_DTREAL
		STP->TP_DTLEITU := ("TRBBKP")->TP_DTLEITU
		STP->TP_SITUACA := ("TRBBKP")->TP_SITUACA
		STP->TP_TERMINO := ("TRBBKP")->TP_TERMINO
		STP->TP_USUCANC := ("TRBBKP")->TP_USUCANC
		STP->TP_USULEI := ("TRBBKP")->TP_USULEI
		STP->TP_DTULTAC := ("TRBBKP")->TP_DTULTAC
		STP->TP_COULTAC := ("TRBBKP")->TP_COULTAC
		STP->TP_CCUSTO := ("TRBBKP")->TP_CCUSTO
		STP->TP_CENTRAB := ("TRBBKP")->TP_CENTRAB
		STP->TP_VARDIA := ("TRBBKP")->TP_VARDIA
		STP->TP_TEMCONT := ("TRBBKP")->TP_TEMCONT
		STP->TP_ACUMCON := ("TRBBKP")->TP_ACUMCON
		STP->TP_VIRACON := ("TRBBKP")->TP_VIRACON
		STP->TP_TIPOLAN := ("TRBBKP")->TP_TIPOLAN
		STP->TP_HORA := ("TRBBKP")->TP_HORA
		STP->(MsUnLock())
	EndIf
	("STP")->(dbCloseArea())
	("TRBBKP")->(dbSkip())
End

For nX := 1 to Len(aBens)//Recupera os dados da ST9
	For nI := 1 to Len(aBens[nX, 2])//Percorre as Filiais do bem
		For nY := 1 to Len(aST9Bkp)//Percorre o array de backup da ST9
			If aBens[nX, 1] == aST9Bkp[nY, 1] .And. aBens[nX, 2, nI] == aST9Bkp[nY, 2]//Procura Bem+Filial com erro
				DbSelectArea("ST9")
				Set Filter To
				DbSetOrder(1)
				If dbseek(NGTrocaFili("ST9",aST9Bkp[nY, 2]) + aST9Bkp[nY, 1])//Filial + Cód. Bem
					RecLock('ST9', .F.)
					ST9->T9_POSCONT := aST9Bkp[nY,3]
					ST9->T9_DTULTAC := aST9Bkp[nY,4]
					ST9->T9_CONTACU := aST9Bkp[nY,5]
					ST9->T9_VIRADAS := aST9Bkp[nY,6]
					ST9->(MsUnLock())
				EndIf
				("ST9")->(dbCloseArea())
			EndIf
		Next nY
	Next nI
Next nX

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fValidTpI
Valida se há registro do tipo 'Inclusão' para o bem

@sample
fValidTpI(cBem)

@author Felipe Nathan Welter, Wexlei Silveira
@since 01/11/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fValidTpI(cBem)

Local cMens := ""
Local aInc := {}
Local nX := 0
Local nY := 0
Local aCont := {}
Local aAreaTQ2
Local aAreaTRB

If !Empty(aTemInc) .And. aScan(aTemInc[Len(aTemInc)], cBem) > 0
	ADel(aTemInc, aScan(aTemInc[Len(aTemInc)], cBem))
	ASize(aTemInc, Len(aTemInc)-1)
EndIf

	dbSelectArea("TRBARQ")
	dbSetOrder(01)
	dbSeek(cBem,.T.)
	cChaveInc := ("TRBARQ")->TP_FILIAL + ("TRBARQ")->TP_CODBEM + DTOS(("TRBARQ")->TP_DTLEITU) + ("TRBARQ")->TP_HORA//Chave do primeiro registro

	//testa o primeiro registro (por data e hora), precisa ser inclusão
	If ("TRBARQ")->TP_CODBEM == cBem .And. ("TRBARQ")->TP_TIPOLAN != "I"//Se não encontrar o registro de inclusão no arquivo
		If Trim(("TRBARQ")->DT_PARCIAL) != ""//Se este arquivo for uma importação parcial
			dbSelectArea("STP")
			dbSetOrder(08)
			If !dbSeek(cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + "I",.T.)
				aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
				cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
				cValToChar(("TRBARQ")->TP_TIPOLAN))
				lParcInc := .F.
			Else
				lParcInc := .T.
			EndIf
			("STP")->(dbCloseArea())
		Else
			cMens := "O primeiro registro para este bem precisa ser do tipo 'Inclusão'. "
		EndIf
	EndIf

	dbSelectArea("STP")
	dbSetOrder(05)
	If dbSeek(cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU)+cValToChar(("TRBARQ")->TP_HORA))
		dbSkip(-1)
		If !(("TRBARQ")->TP_TIPOLAN $ "QV") .And. Empty(cMens) .And. ("TRBARQ")->TP_FILIAL == STP->TP_FILIAL .And. STP->TP_CODBEM == ("TRBARQ")->TP_CODBEM .And. STP->TP_POSCONT > ("TRBARQ")->TP_POSCONT
			aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
			cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
			cValToChar(("TRBARQ")->TP_TIPOLAN))
			cMens	+= "Posição " + cValToChar(("TRBARQ")->TP_POSCONT) + " do contador, da data: " + cValToChar(("TRBARQ")->TP_DTLEITU) +;
			" e hora: " + cValToChar(("TRBARQ")->TP_HORA) + " é menor que a posição anterior: " + cValToChar(STP->TP_POSCONT) + "." + CRLF
		EndIf
	EndIf
	("STP")->(dbCloseArea())

	If Empty(cMens)
		//primeiro verifica se há alguma filial com mais de um registro de inclusão
		While ("TRBARQ")->TP_CODBEM == cBem
			If ("TRBARQ")->TP_TIPOLAN == "I"
				If AScan(aInc,{|x| x == ("TRBARQ")->TP_FILIAL}) == 0
					aAdd(aInc, ("TRBARQ")->TP_FILIAL)
				Else
					aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
					cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
					cValToChar(("TRBARQ")->TP_TIPOLAN))
					cMens := "Mais de um registro de inclusão encontrado para a filial "+("TRBARQ")->TP_FILIAL+". "
				EndIf
			EndIf
			("TRBARQ")->(dbSkip())
		EndDo

		If Empty(aInc)
			If lParcial == .T.//Se a importação for parcial, procura na STP o registro de inclusão do bem
				dbSelectArea("STP")
				dbSetOrder(08)
				If !dbSeek(xFilial("STP") + cValToChar(cBem) + "I",.T.)
					aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
					cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
					cValToChar(("TRBARQ")->TP_TIPOLAN))
				Else
					aAdd(aTemInc,{cBem, "B"})
				EndIf
				("STP")->(dbCloseArea())
			Else
				cMens := "Nenhum registro de inclusão foi encontrado para o bem " + AllTrim(cBem) + " no arquivo de importação. "
			EndIf
		Else
			aAdd(aTemInc,{cBem, "A"})
		EndIf
	EndIf

	If Empty(cMens) .And. NGSX2MODO("ST9") == "E"//verifica quais as filias pelas quais o bem ja passou e verifica se falta alguma

		dbSelectArea("TQ2")
		dbSetOrder(01)
		dbGoTop()
		While !EoF() .And. Empty(cMens) .And. TQ2->TQ2_CODBEM == cBem

			aAreaTQ2 := GetArea("TQ2")
			dbSelectArea("TRBARQ")
			dbSetOrder(02)

			If dbSeek(cBem + DToS(TQ2->TQ2_DATATR) + TQ2->TQ2_HORATR + TQ2->TQ2_FILDES)//Se encontrar o registro transferência
				If ("TRBARQ")->TP_TIPOLAN != "I" .And. AScan(aInc,{|x| x == TQ2->TQ2_FILDES}) == 0//Se o lançamento não for do tipo inclusão

					aAreaTRB := GetArea("TRBARQ")
					dbSelectArea("STP")
					dbSetOrder(08)
					If dbSeek(("TRBARQ")->TP_FILIAL + cBem + "I") .And. STP->TP_DTLEITU == ("TRBARQ")->TP_DTLEITU

						aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
						cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
						cValToChar(("TRBARQ")->TP_TIPOLAN))
						cMens := "O registro com data " + cValToChar(IIF(ValType(TQ2->TQ2_DATATR) != "D", STOD(TQ2->TQ2_DATATR), TQ2->TQ2_DATATR)) + " e hora " + cValToChar(TQ2->TQ2_HORATR) + " refere-se ao registro de inclusão do bem transferido para a filial " + AllTrim(TQ2->TQ2_FILDES) + ". O tipo de lançamento atual está incorreto. "

					Endif
					RestArea(aAreaTRB)
					("STP")->(dbCloseArea())

				EndIf
			Else
				aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
				cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
				cValToChar(("TRBARQ")->TP_TIPOLAN))
				cMens := "Não foi encontrado registro do tipo 'Inclusão' para a filial " + TQ2->TQ2_FILDES + ". "
			EndIf
/*
			//testa filial de origem
			("TRBARQ")->(dbSeek(cBem+(cAliasVl)->DATA+(cAliasVl)->HORA))
			aDtInc := fGetDtInc(cBem, ("TRBARQ")->TP_FILIAL)//Data de inclusão do bem: 1 data de compra | 2 data de leitura da inclusão na STP

			If AScan(aInc,{|x| x == (cAliasVl)->TQ2_FILORI}) == 0 .And. (aDtInc[1] >= dParcial .And. lParcial)
				aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
				cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
				cValToChar(("TRBARQ")->TP_TIPOLAN))
				cMens := "Não foi encontrado registro do tipo 'Inclusão' para a filial " + (cAliasVl)->TQ2_FILORI + ". "
			//testa filial de destino
			ElseIf AScan(aInc,{|x| x == (cAliasVl)->TQ2_FILDES}) == 0 .And.;
				   (((cAliasVl)->DATA >= dParcial .Or. (aDtInc[1] >= dParcial .And. lParcial)) .And.;
				   ("TRBARQ")->TP_FILIAL == (cAliasVl)->TQ2_FILDES .And. aDtInc[1] != aDtInc[2])
				aAdd(aErros, cValToChar((cAliasVl)->TQ2_FILDES) + cValToChar(("TRBARQ")->TP_CODBEM) + (cAliasVl)->DATA +;
				cValToChar((cAliasVl)->HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) + "C")//;
				//cValToChar(("TRBARQ")->TP_TIPOLAN))
				cMens := "O registro com data " + cValToChar(SToD((cAliasVl)->DATA)) + " refere-se ao registro de inclusão do bem transferido para a filial " + AllTrim((cAliasVl)->TQ2_FILDES) + ". O tipo de lançamento atual está incorreto. "
				//cMens := "Não foi encontrado registro do tipo 'Inclusão' para a filial destino " + (cAliasVl)->TQ2_FILDES + " do componente transferido na data: " + cValToChar(SToD((cAliasVl)->DATA)) +". "
			EndIf*/
			RestArea(aAreaTQ2)
			dbSkip()
		EndDo

		("TQ2")->(dbCloseArea())
	EndIf

Return cMens
//---------------------------------------------------------------------
/*/{Protheus.doc} fValidHis
Valida os registros da STP a serem importados com base na filial correta da TQ2

@sample
fValidHis(cBem)

@author Felipe Nathan Welter, Wexlei Silveira
@since 14/11/15
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fValidHis(cBem)

Local cMens := ""
Local aTQ2 := {}
Local cFilTQ2 := ''
Local cFilOTQ2 := ''
Local nX
Local aArea
Local cDtHrO
Local cErro := ""

	//primeiro armazena as datas limite de transferencias
	cAliasVl := GetNextAlias()
	cQry := "SELECT TQ2_FILIAL FILIAL, TQ2_FILORI, TQ2_FILDES, TQ2_CODBEM BEM, TQ2_DATATR DATA, TQ2_HORATR HORA"
	cQry += "  FROM " + RetSQLName("TQ2")
	cQry += " WHERE TQ2_CODBEM = " + ValToSQL(cBem)
	cQry += "   AND D_E_L_E_T_ <> '*'"
	cQry += " ORDER BY TQ2_DATATR+TQ2_HORATR ASC"

	dbUseArea(.T., "TOPCONN", TcGenQry(,, cQry), cAliasVl, .F., .T.)

	dbSelectArea(cAliasVl)
	dbGoTop()
	While !EoF()
		aAdd(aTQ2,{(cAliasVl)->TQ2_FILORI, (cAliasVl)->TQ2_FILDES, (cAliasVl)->DATA, (cAliasVl)->HORA})
		(cAliasVl)->(dbSkip())
	EndDo

	(cAliasVl)->(dbCloseArea())

	//ordena as transferencias cronologicamente
	aSort(aTQ2,,,{|x,y| x[3]+x[4] <= y[3]+y[4]})

	If Len(aTQ2) > 0

		cFilTQ2 := aTQ2[1,1]

		dbSelectArea("TRBARQ")
		dbSeek(cBem,.T.)

		//agora verifica se os STP's importados estão dentro das filiais corretas
		While !("TRBARQ")->(EoF()) .And. ("TRBARQ")->TP_CODBEM == cBem

			//primeiro verifica a filial em que deve estar o registro da STP
			For nX := 1 To Len(aTQ2)
				If(DTOS(("TRBARQ")->TP_DTLEITU)+("TRBARQ")->TP_HORA > aTQ2[nX,3]+aTQ2[nX,4])
					cFilTQ2 := aTQ2[nX,2]
				ElseIf(DTOS(("TRBARQ")->TP_DTLEITU)+("TRBARQ")->TP_HORA == aTQ2[nX,3]+aTQ2[nX,4])

					cFilTQ2 := aTQ2[nX,2]
					cFilOTQ2 := aTQ2[nX,1]
					cDtHrO = DTOS(("TRBARQ")->TP_DTLEITU)+("TRBARQ")->TP_HORA
					cErro := ""

					aArea := GetArea()
					dbSelectArea("TRBARQ")
					dbSetOrder(2)
					dbSeek(cBem+cDtHrO,.T.)

					While !("TRBARQ")->(EoF()) .And. ("TRBARQ")->TP_CODBEM == cBem .And. DToS(("TRBARQ")->TP_DTLEITU)+("TRBARQ")->TP_HORA == cDtHrO

						If ("TRBARQ")->TP_FILIAL == cFilTQ2
							cErro+= "a"
						ElseIf ("TRBARQ")->TP_FILIAL == cFilOTQ2
							cErro+= "b"
						Else
							cErro := ""
							Exit
						EndIf

						DBSkip()

					EndDo

					RestArea(aArea)

					If!(Len(cErro) == 2 .And. "a" $ cErro .And. "b" $ cErro)
						aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
						cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
						cValToChar(("TRBARQ")->TP_TIPOLAN))
						cMens := "O código da filial do registro " + cBem + " data " + DTOC(("TRBARQ")->TP_DTLEITU) + " " + ("TRBARQ")->TP_HORA + " da filial " +;
						         ("TRBARQ")->TP_FILIAL + " está incorreto, ou falta um registro de transferência da outra filial"
					EndIf
					Exit//Sai do for, pois já encontrou uma inconsistência de transferência de bem
				EndIf
			Next nX

			//Agora verifica se não está na filial correta
			If ("TRBARQ")->TP_FILIAL != cFilTQ2 .And. Empty(cErro)
					aAdd(aErros, cValToChar(("TRBARQ")->TP_FILIAL) + cValToChar(("TRBARQ")->TP_CODBEM) + DToS(("TRBARQ")->TP_DTLEITU) +;
					cValToChar(("TRBARQ")->TP_HORA) + cValToChar(("TRBARQ")->TP_POSCONT) + cValToChar(("TRBARQ")->TP_ACUMCON) +;
					cValToChar(("TRBARQ")->TP_TIPOLAN))
					cMens := "Registro " + DTOC(("TRBARQ")->TP_DTLEITU) + " " + ("TRBARQ")->TP_HORA + " da filial " + ("TRBARQ")->TP_FILIAL +;
							 " deve estar na filial " + cFilTQ2 + " conforme consta na tabela de histórico TQ2."
			EndIf

			("TRBARQ")->(dbSkip())
		EndDo
	EndIf

Return cMens
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT876VLT
Valida relacionamento do bem entre as tabelas relevantes para o processo

@author Wexlei Silveira
@since 29/10/2015
@version P11
@return cLista ou caractere vazio ("")
/*/
//---------------------------------------------------------------------
Function MNT876VLT(cBem)

Local aTabelas := {}
Local nI := 0
Local cLista := ""

aAdd(aTabelas, {"TQN", "TPN", "ST9", "STJ", "STS", "STW", "STY", "STZ",; //Tabelas que deverão ser verificadas
				"TPW", "TQ2", "TQA", "TQB", "TR9", "TTI", "TUZ", "HTJ", "TTF"})

dbSelectArea("TRBARQ")
dbSetOrder(1)
If dbSeek(cBem)
	For nI := 1 To Len(aTabelas[1])
		If AliasInDic(aTabelas[1][nI])
			cLista += fValTab(aTabelas[1][nI], cBem)
		EndIf
	Next nI
EndIf

If !Empty(cLista)
	Return cLista
EndIf

Return ""
//---------------------------------------------------------------------
/*/{Protheus.doc} fValTab
Verifica se o bem possui algum registro inserido na tabela

@param cTabela: tabela a ser verificada
@param cBem: bem a ser pesquisado na tabela
@author Wexlei Silveira
@since 29/10/2015
@version P11
@return cRet: Mensagem de erro, se houver
/*/
//---------------------------------------------------------------------
Static Function fValTab(cTabela, cBem)

//Local cQry
Local aCampos := {}
Local aAnd := {}
Local cRet := ""

If(cTabela == "TQ2") .And. NGSX2MODO("ST9") == "E"
	Aadd(aCampos, {"TQ2_FILIAL", "TQ2_CODBEM", "TQ2_DATATR DATA", "TQ2_HORATR HORA"})
	Aadd(aAnd, {"TQ2_POSCON > 0"})
	cRet := fVlQry(aCampos, "TQ2", cBem, aAnd, "TQ2_POSCON")
ElseIf(cTabela == "HTJ")
	Aadd(aCampos, {"HTJ_FILIAL", "HTJ_CODBEM", "HTJ_DTORIG DATA", "HTJ_HRCO1 HORA"})
	Aadd(aAnd, {"HTJ_POSCON > 0"})
	cRet := fVlQry(aCampos, "HTJ", cBem, aAnd, "HTJ_POSCON")
/*	aCampos[1][4] := "HTJ_HRCO2 HORA"
	cRet := fVlQry(aCampos, "HTJ", cBem, aAnd, "HTJ_POSCON")*/
ElseIf(cTabela == "ST9")
	dbSelectArea("ST9")
	dbSetOrder(1)
	If dbSeek(("TRBARQ")->TP_FILIAL + cBem)

		dbSelectArea("TRBARQ")
		dbSetOrder(3)
		//Pesquisa na TRB a existência do registro de histórico do contador
		If !dbSeek(ST9->T9_FILIAL + ST9->T9_CODBEM /*+ DtoS(ST9->T9_DTULTAC)*/)
			dbGoTop()
			cRet := "O registro " + cBem + " da tabela " + cTabela + " não foi localizado no arquivo de importação." + CRLF
		EndIf
		dbSelectArea("TRBARQ")
		dbSetOrder(2)
	EndIf
	("ST9")->(dbCloseArea())
ElseIf(cTabela == "STJ")
	Aadd(aCampos, {"TJ_FILIAL", "TJ_CODBEM", "TJ_TERMINO", "TJ_DTMRFIM DATA", "TJ_HOMRFIM HORA", "TJ_DTORIGI DATA2", "TJ_HORACO1 HORA2"})
	Aadd(aAnd, {"TJ_POSCONT > 0", "TJ_SITUACA = 'L'", "(TJ_PLANO IN('000000', '000001') OR (TJ_PLANO NOT IN('000000', '000001') AND TJ_DTMRFIM <> '' AND TJ_HOMRFIM <> ''))"/*, "TJ_HOMRFIM <> ''"*/})
	cRet := fVlQry(aCampos, "STJ", cBem, aAnd, "TJ_POSCONT")
/*	aCampos[1][4] := "TJ_HORACO2 HORA"
	cRet := fVlQry(aCampos, "STJ", cBem, aAnd, "TJ_POSCONT")*/
ElseIf(cTabela == "STS")
	Aadd(aCampos, {"TS_FILIAL", "TS_CODBEM", "TS_DTORIGI DATA", "TS_HOPPINI HORA"})
	Aadd(aAnd, {"TS_POSCONT > 0", "TS_SITUACA = 'L'"})
	cRet := fVlQry(aCampos, "STS", cBem, aAnd, "TS_POSCONT")
ElseIf(cTabela == "STW")
	Aadd(aCampos, {"TW_FILIAL", "TW_CODBEM", "TW_DTORIGI DATA", "TW_HORAC1 HORA"})
	Aadd(aAnd, {"TW_POSCONT > 0"})
	cRet := fVlQry(aCampos, "STW", cBem, aAnd, "TW_POSCONT")
/*	aCampos[1][4] := "TW_HORAC2 HORA"
	cRet := fVlQry(aCampos, "STW", cBem, )*/
ElseIf(cTabela == "STY")
	lSTYIni := .T.
	Aadd(aCampos, {"TY_FILIAL", "TY_CODBEM", "TY_DATAINI DATA", "TY_HORAINI HORA"})
	cRet := fVlQry(aCampos, "STY", cBem, aAnd, "TY_POSINI1")
	lSTYIni := .F.
	Aadd(aCampos, {"TY_FILIAL", "TY_CODBEM", "TY_DATAFIM DATA", "TY_HORAFIM HORA"})
	cRet := fVlQry(aCampos, "STY", cBem, aAnd, "TY_POSFIM1")
ElseIf(cTabela == "STZ")
	Aadd(aCampos, {"TZ_FILIAL", "TZ_BEMPAI", "TZ_DATAMOV DATA", "TZ_HORAENT HORA", "TZ_DATASAI DATA2", "TZ_HORASAI HORA2"})
	cRet := fVlQry(aCampos, "STZ", cBem,, "TZ_POSCONT")
/*	aCampos[1][4] := "TZ_HORACO2 HORA"
	cRet := fVlQry(aCampos, "STZ", cBem,)*/
ElseIf(cTabela == "TPN")
	Aadd(aCampos, {"TPN_FILIAL", "TPN_CODBEM", "TPN_DTINIC DATA", "TPN_HRINIC HORA"})
	Aadd(aAnd, {"TPN_POSCON > 0"})
	cRet := fVlQry(aCampos, "TPN", cBem, aAnd, "TPN_POSCON")
ElseIf(cTabela == "TPW")
	Aadd(aCampos, {"TPW_FILIAL", "TPW_CODBEM", "TPW_DTORIG DATA", "TPW_HORA HORA"})
	Aadd(aAnd, {"TPW_POSCON > 0"})
	cRet := fVlQry(aCampos, "TPW", cBem, aAnd, "TPW_POSCON")
ElseIf(cTabela == "TQA")
	Aadd(aCampos, {"TQA_FILIAL", "TQA_CODBEM", "TQA_DTORIG DATA", "TQA_HORAC1 HORA"})
	Aadd(aAnd, {"TQA_RETORN = 'S'", "TQA_POSCON > 0"})
	cRet := fVlQry(aCampos, "TQA", cBem, aAnd, "TQA_POSCON")
ElseIf(cTabela == "TQB")
	Aadd(aCampos, {"TQB_FILIAL", "TQB_CODBEM", "TQB_DTABER DATA", "TQB_HOABER HORA"})
	Aadd(aAnd, {"TQB_POSCON > 0"})
	cRet := fVlQry(aCampos, "TQB", cBem, aAnd, "TQB_POSCON")
ElseIf(cTabela == "TQN")
	Aadd(aCampos, {"TQN_FILIAL", "TQN_FROTA", "TQN_DTABAS DATA", "TQN_HRABAS HORA"})
	Aadd(aAnd, {"TQN_HODOM > 0"})
	cRet := fVlQry(aCampos, "TQN", cBem, aAnd, "TQN_HODOM")
ElseIf(cTabela == "TR9")
	Aadd(aCampos, {"TR9_FILIAL", "TR9_FROTA", "TR9_DTDIGI DATA", "TR9_HRDIGI HORA"})
	Aadd(aAnd, {"TR9_KMATU > 0"})
	cRet := fVlQry(aCampos, "TR9", cBem, aAnd, "TR9_KMATU")
ElseIf(cTabela == "TTI")
	Aadd(aCampos, {"TTI_FILIAL", "TTI_CODVEI", "TTI_DTENT DATA", "TTI_HRENT HORA"})
	cRet := fVlQry(aCampos, "TTI", cBem,,"TTI_POS1EN")
ElseIf(cTabela == "TUZ")
	Aadd(aCampos, {"TUZ_FILIAL", "TUZ_CODBEM", "TUZ_DATAIN DATA", "TUZ_HORAIN HORA"})
	Aadd(aAnd, {"TUZ_POSCON > 0"})
	cRet := fVlQry(aCampos, "TUZ", cBem, aAnd, "TUZ_POSCON")
ElseIf(cTabela == "TTF")
	Aadd(aCampos, {"TTF_FILIAL", "TTF_CODBEM", "TTF_DATA DATA", "TTF_HORA HORA"})
	cRet := fVlQry(aCampos, "TTF", cBem, aAnd, "TTF_POSCON")
EndIf

Return cRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fVlQry
Cria uma query que verifica a existência do registro de histórico do
contador da TRB

@sample
fVlQry(aCampos, cTabela, cBem, aAnd)

@param aCampos: array de campos do select. Com excessão da filial e do bem, todos os campos devem vir com apelido [Obrigatório]
@param cTabela: nome da tabela do select [Obrigatório]
@param cBem: código do bem a ser filtrado [Obrigatório]
@param aAnd: array com os filtros (AND) do select [não Obrigatório]
@param cField: nome do campo de Posição do contador [Obrigatório]
@author Wexlei Silveira
@since 30/10/2015
@version P11
@return cMens: Mensagem de erro, se houver
/*/
//---------------------------------------------------------------------
Static Function fVlQry(aCampos, cTabela, cBem, aAnd, cField)

Local cQry
Local Ni
Local cMens := ""
Local cFiliArq := ""
Local cDtHr := ""
Local dData := SToD("  /  /    ")
Local aBemCod := {"CODBEM", "_FROTA", "CODVEI", "BEMPAI"}
Local lSTZ := .F.
Local lVlReg := .F.
Local cTzTemCont := ""

Default aAnd := {}

If !NGCADICBASE(aCampos[1][2], "A", cTabela, .F.)
	Return ""
EndIf

cAliasVl := GetNextAlias()

cQry := "SELECT R_E_C_N_O_, "
cQry += If(cTabela == "TQ2", "TQ2_FILORI, TQ2_FILDES, ", "")
cQry += If(cTabela == "STZ", "TZ_TIPOMOV, TZ_TEMCONT, ", "")
For Ni := 1 to Len(aCampos[1])
	cQry += aCampos[1][Ni]//Adiciona os campos que serão trazidos no SELECT
	If(Right(aCampos[1][Ni], 6) == "FILIAL")
		cQry += " FILIAL"
	ElseIf AScan(aBemCod, Right(aCampos[1][Ni], 6)) != 0
		cQry += " BEM"
	EndIf
	If(Ni < Len(aCampos[1]), cQry += ", ", "")//Adiciona a vírgula entre os campos, exceto no último
	Next Ni
	cQry += ", " + cField + " POSCON"
	cQry += "  FROM " + RetSQLName(cTabela)
	cQry += " WHERE " + aCampos[1][2] + " = " + ValToSQL(cBem)
	If(!Empty(aAnd))
		For Ni := 1 to Len(aAnd[1])
			cQry += "   AND " + aAnd[1][Ni]
		Next Ni
	EndIf
	cQry += "   AND D_E_L_E_T_ <> '*'"

	dbUseArea(.T., "TOPCONN", TcGenQry(,, cQry), cAliasVl, .F., .T.)

	dbSelectArea(cAliasVl)
	dbGoTop()

	If (cAliasVl)->(!EoF())

		While(cAliasVl)->(!EoF())//Pesquisa na TRB a existência do registro de histórico do contador

		dbSelectArea("TRBARQ")
		dbSetOrder(2)
		//dbSeek(cBem)

		If cTabela == "TQ2" .And. ("TRBARQ")->TP_TIPOLAN == "C"//Bem transferido desta filial, pega a filial de origem
			cFiliArq := (cAliasVl)->TQ2_FILORI
		ElseIf cTabela == "TQ2" .And. ("TRBARQ")->TP_TIPOLAN == "I"//Bem transferido para esta filial, pega a filial destino
			cFiliArq := (cAliasVl)->TQ2_FILDES
		Else
			cFiliArq := (cAliasVl)->FILIAL//Não sendo transferência, pega a filial do registro
		EndIf

		If(cTabela == "STJ")
			If ((cAliasVl)->TJ_TERMINO == "S")
				cDtHr := (cAliasVl)->DATA + (cAliasVl)->HORA// TJ_DTMRFIM + TJ_HOMRFIM
				dData := (cAliasVl)->DATA
			Else
				cDtHr := (cAliasVl)->DATA2 + (cAliasVl)->HORA2//TJ_DTORIGI + TJ_HORACO1
				dData := (cAliasVl)->DATA2
			EndIf
		Else
			cDtHr := (cAliasVl)->DATA + (cAliasVl)->HORA
			dData := (cAliasVl)->DATA
		EndIf

		If(cTabela == "STZ") .And. lSTZ
			dbSkip(-1)
			lSTZ := .F.
			If ((cAliasVl)->TZ_TIPOMOV == "S")
				cDtHr := (cAliasVl)->DATA2 + (cAliasVl)->HORA2//TZ_DATASAI +TZ_HORASAI
				lVlReg := .T.
			Else
				dbSkip()
			EndIf
		Else
			lVlReg := .F.
		EndIf

		If lSTYIni//Decrementa a hora inicial da STY em 1 porque ela é gravada assim na STP
			cDtHr := (cAliasVl)->DATA + MTOH(HTOM((cAliasVl)->HORA)-1)
		EndIf

		If ValType(dData) != "D"
			dData := SToD(dData)
		EndIf

		If cTabela == "STZ"
			cTzTemCont := (cAliasVl)->TZ_TEMCONT
		EndIf

		If ((dbSeek((cAliasVl)->BEM + cDtHr + cFiliArq) .And. ((cTabela == "TQN" .And. ("TRBARQ")->TP_TIPOLAN == "A") .Or.;
		   cTabela != "TQN") .Or. (dData < SToD(dParcial))) .Or. dData >= dDataBase) .Or. (cTzTemCont == "S")
			If(cTabela == "TQ2")
				If((cAliasVl)->TQ2_FILORI == ("TRBARQ")->TP_FILIAL .Or. (cAliasVl)->TQ2_FILDES == ("TRBARQ")->TP_FILIAL)
					aAdd(aRelacTbl,{cTabela,(cAliasVl)->R_E_C_N_O_, cField, IIF(lParcial .And.  (cAliasVl)->DATA < dParcial, (cAliasVl)->POSCON, ("TRBARQ")->TP_POSCONT)})
				EndIf
			Else
				aAdd(aRelacTbl,{cTabela,(cAliasVl)->R_E_C_N_O_, cField, IIF(lParcial .And.  (cAliasVl)->DATA < dParcial, (cAliasVl)->POSCON, ("TRBARQ")->TP_POSCONT)})
			EndIf
		ElseIf (!Empty(AllTrim(Substr(cDtHr,9,5))) .And. !Empty(AllTrim(Substr(cDtHr,1,8))))
			/*Adiciona ao TRB o registro que não foi encontrado somente se data E hora estiverem preenchidos na tabela relacionada*/
			If fAddReg((cAliasVl)->BEM, cValToChar(Substr(cDtHr,1,8)), Substr(cDtHr,9,5), (cAliasVl)->POSCON,;
					IIF(cTabela == "TQN", "A", IIF(cTabela == "STY","P","C")))
				cMens += "O registro " + (cAliasVl)->BEM + " com a data " + DToC(SToD(Substr(cDtHr,1,8))) + " " + Substr(cDtHr,9,5) +;
						 " da tabela " + cTabela + IIF(cTabela == "TQN", " do tipo Abastecimento", "") +;
						 " não foi localizado no arquivo de importação. Este registro foi adicionado automaticamente ao arquivo." + CRLF
			ElseIf dbSeek((cAliasVl)->BEM + cDtHr + cFiliArq) .And. ("TRBARQ")->TP_TIPOLAN != (IIF(cTabela == "TQN", "A", IIF(cTabela == "STY","P","C")))
				cMens += "O registro " + (cAliasVl)->BEM + " com a data " + DToC(SToD(Substr(cDtHr,1,8))) + " " + Substr(cDtHr,9,5) +;
						 " da tabela " + cTabela + IIF(cTabela == "TQN", " do tipo Abastecimento", "") +;
						 " foi localizado no arquivo de importação com um tipo incorreto de lançamento." + CRLF
			EndIf
		EndIf

		lSTZ := (cTabela == "STZ") .And. !lVlReg
		dbSelectArea(cAliasVl)
		dbSkip()
	End
EndIf
(cAliasVl)->(dbCloseArea())

Return cMens
//---------------------------------------------------------------------
/*/{Protheus.doc} fAddReg
Adiciona ao TRB o registro que não foi encontrado

@sample
fAddReg()

@param cBem: Código do Bem  do registro [Obrigatório]
@param cData: Data de leitura do registro [Obrigatório]
@param cHora: Hora do registro [Obrigatório]
@param fPoscon: Posição do contador do registro [Obrigatório]
@param cTipolan: Tipo de lançamento do registro [Obrigatório]
@author Wexlei Silveira
@since 02/03/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fAddReg(cBem, cData, cHora, fPoscon, cTipolan)

Local lRet := .F.
Local aArea := GetArea()
Local cCodFil := NgFilTPN(cBem, SToD(cData), cHora, NGSEEK("ST9", cBem, 1, "T9_PLACA" ))[1]

If !(cTipolan == "I" .And. lParcInc == .T.)
	dbSelectArea("TRBARQ")
	dBSetOrder(02)
	If !dbSeek(cBem+cData+cHora)
		RecLock(("TRBARQ"), .T.)
		("TRBARQ")->TP_FILIAL 	:= cCodFil
		("TRBARQ")->TP_CODBEM 	:= cBem
		("TRBARQ")->TP_DTLEITU 	:= SToD(cData)
		("TRBARQ")->TP_HORA 	:= cHora
		("TRBARQ")->TP_POSCONT 	:= fPoscon
		("TRBARQ")->TP_ACUMCON 	:= 0
		("TRBARQ")->TP_TIPOLAN 	:= cTipolan
		("TRBARQ")->DT_PARCIAL  := dParcial
		MSUnlock("TRBARQ")
		lRet := .T.
		aAdd(aErros, cCodFil + cBem + cValToChar(cData) + cHora + cValToChar(fPoscon) + cValToChar(0) + cTipolan)
	ElseIf ("TRBARQ")->TP_TIPOLAN != cTipolan
		aAdd(aErros, cCodFil + cBem + cValToChar(cData) + cHora + cValToChar(fPoscon) + cValToChar(("TRBARQ")->TP_ACUMCON) + ("TRBARQ")->TP_TIPOLAN)
		aAdd(aTipolan, {cCodFil + cBem + cValToChar(cData) + cHora + cValToChar(fPoscon) + cValToChar(("TRBARQ")->TP_ACUMCON) + ("TRBARQ")->TP_TIPOLAN, cTipolan})
	EndIf

EndIf

RestArea(aArea)

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fDelRDbf
Cria backup do arquivo selecionado pelo usuário e deleta arquivo do
diretório temporário

@sample
fDelRDbf()

@author Wexlei Silveira
@since 14/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fDelRDbf()

If File(cTempPath+ cBkp) .And. (FErase(cTempPath+ cBkp) != 0)//Deleta o arquivo de backup
	MsgStop("Erro ao atualizar arquivo de backup.","Atenção")		 //do diretório temporário
	Return .F.
EndIf

If !File(cStartPath + "\backup\" + cBkp)
	If(!CpyS2T(cStartPath + "\" + GetFileName(cFile), cTempPath))
		MsgStop("Erro ao criar arquivo de backup.","Atenção")
		conout(FERROR())
		Return .F.
	ElseIf(FRename(cTempPath+ GetFileName(cFile), cTempPath+ cBkp) != 0)
		Return .F.
	ElseIf !CpyT2S(cTempPath+ cBkp, cStartPath+"\backup")
		MsgStop("Erro ao criar arquivo de backup.","Atenção")
		conout(FERROR())
		Return .F.
	EndIf
EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT876When

@sample
MNT876When()

@author Felipe Nathan Welter
@since 23/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Function MNT876When()

Local lWhen := .F.
Local cField := ReadVar()
Local nI

If "TP_ACUMCON" $ cField

	If aCols[n,7] == "I"

		aCols2 := {}
		AEval(aCols, {|x| IIf(x[7] == "I" .And. x[2] == aCols[n,nPosCodBem],aAdd(aCols2,aClone(x)),Nil)})
		If Len(aCols2) > 0
			ASort(aCols2, , , {|x,y|DTOS(x[3])+x[4] < DTOS(y[3])+y[4]})
			If Len(aCols2) == 1 .Or. DTOS(aCols[n,nPosDtLeitu])+aCols[n,nPosHora] == DTOS(aCols2[1,nPosDtLeitu])+aCols2[1,nPosHora]
				lWhen := .T.
			ElseIf Len(aCols2) > 1
				For nI := 1 To Len(aCols2)
					If DTOS(aCols[n,nPosDtLeitu])+aCols[n,nPosHora] == DTOS(aCols2[nI,nPosDtLeitu])+aCols2[nI,nPosHora]
						lWhen := .T.
					EndIf
				Next nI
			EndIf
		EndIf
	EndIf
EndIf

Return lWhen
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT876BTL
Bloqueia campos por tipo de lançamento conforme parâmetro MV_NGLANEX

Quando houver Abastecimento posterior:
Não permite alterar Quebra e Virada;
Quando não houver Abastecimento posterior:
Permite alterar Quebra e Virada;

@sample
MNT876BTL()

@author Wexlei Silveira
@since 11/10/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Function MNT876BTL()

Local lRet := .T.
Local nPosQVLan := aScan(aCols,{|x| Trim(Upper(x[nPosTipoLan])) $ "QV"+AllTrim(cMV_Lanex)},n+1,Len(aCols))//Posição do próximo registro do tipo Q, V ou contido no MV_NGLANEX

If "A" $ Alltrim(SuperGetMv("MV_NGLANEX",.F.,"-1"))
	lRet := !((aCols[n][nPosTipoLan] $ "QV" .And. nPosQVLan > 0 .And. !aCols[nPosQVLan][Len(aCols[nPosQVLan])]) .Or. (aCols[n,nPosTipoLan] $ "CP")) .And.;
			  (aCols[n][nPosTipoLan] $ AllTrim(cMV_Lanex) .And. (nPosQVLan == 0 .Or. !aCols[nPosQVLan][nPosTipoLan] $ cMV_Lanex))
EndIf

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fCriaGrid
Cria o MsGetDados para executar a importação

@sample
fCriaGrid()

@author Wexlei Silveira
@since 15/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fCriaGrid(oProcess,lEnd)

Local aHeader := {}
Local aCols := {}
Local aAlterCols := {"TP_FILIAL","CODBEM","DTLEITU","HORA","TP_POSCONT","TP_ACUMCON","TP_TIPOLAN"}//Vetor com os campos que poderão ser alterados
Local LRet := .F.
Local bfDeleta := {|| fDelOk()}

oProcess:SetRegua2(Len(aBens))

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("TP_FILIAL")
aAdd(aHeader, {Trim( X3_TITULO ),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL, "MNT876VGrd()",;
               X3_USADO,X3_TIPO,X3_F3, X3_CONTEXT, X3_CBOX, X3_RELACAO, "MNT876BTL()" })
dbSeek("TP_CODBEM")
aAdd(aHeader, {Trim( X3_TITULO ),"CODBEM",X3_PICTURE,X3_TAMANHO,X3_DECIMAL, "MNT876VGrd()",;
               X3_USADO,X3_TIPO,'ST9VIS', X3_CONTEXT, X3_CBOX, X3_RELACAO, "MNT876BTL()" })
dbSeek("TP_DTLEITU")
aAdd(aHeader, {Trim( X3_TITULO ),"DTLEITU",X3_PICTURE,X3_TAMANHO,X3_DECIMAL, "MNT876VGrd()",;
               X3_USADO,X3_TIPO,X3_F3, X3_CONTEXT, X3_CBOX, X3_RELACAO, "MNT876BTL()" })
dbSeek("TP_HORA")
aAdd(aHeader, {Trim( X3_TITULO ),"HORA"  ,X3_PICTURE,X3_TAMANHO,X3_DECIMAL, "MNT876VGrd()",;
               X3_USADO,X3_TIPO,X3_F3, X3_CONTEXT, X3_CBOX, X3_RELACAO, "MNT876BTL()" })
dbSeek("TP_POSCONT")
aAdd(aHeader, {Trim( X3_TITULO ),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL, "MNT876VGrd()",;
               X3_USADO,X3_TIPO,X3_F3, X3_CONTEXT, X3_CBOX, X3_RELACAO, "MNT876BTL()" })
dbSeek("TP_ACUMCON")
aAdd(aHeader, {Trim( X3_TITULO ),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL, "MNT876VGrd()",;
               X3_USADO,X3_TIPO,X3_F3, X3_CONTEXT, X3_CBOX, X3_RELACAO,  'MNT876When() .And. MNT876BTL()' })
dbSeek("TP_TIPOLAN")
aAdd(aHeader, {Trim( X3_TITULO ),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL, "MNT876VGrd()",;
               X3_USADO,X3_TIPO,X3_F3, X3_CONTEXT, X3_CBOX, X3_RELACAO, "MNT876BTL()" })
("TRBARQ")->(dbGoTop())
lParcial := IIF(Trim(("TRBARQ")->DT_PARCIAL) == "", .F., .T.)//Registros do arquivo são uma importação parcial
dParcial := IIF(Empty(("TRBARQ")->DT_PARCIAL),"", ("TRBARQ")->DT_PARCIAL)//Data da importação parcial

While ("TRBARQ")->(!EoF())
	oProcess:IncRegua2("Carregando bem " + Trim(("TRBARQ")->TP_CODBEM))
	aAdd(aCols, {("TRBARQ")->TP_FILIAL, ("TRBARQ")->TP_CODBEM, ("TRBARQ")->TP_DTLEITU, ("TRBARQ")->TP_HORA, ("TRBARQ")->TP_POSCONT,;
	             ("TRBARQ")->TP_ACUMCON, ("TRBARQ")->TP_TIPOLAN, .F.})

	("TRBARQ")->(dbSkip())
EndDo

nPosFilial := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TP_FILIAL"})
nPosCodBem := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "CODBEM"})
nPosDtLeitu := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "DTLEITU"})
nPosHora := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "HORA"})
nPosPosCont := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TP_POSCONT"})
nPosAcumCon := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TP_ACUMCON"})
nPosTipoLan := aSCAN(aHeader,{|x| Trim(Upper(x[2])) == "TP_TIPOLAN"})
DEFINE MSDIALOG oDlgGrid TITLE OemToAnsi(cTitle) From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd COLOR CLR_BLACK,CLR_WHITE PIXEL
oGetDBF := MsNewGetDados():New(0, 1, aSize[6] - 80, aSize[5], GD_INSERT + GD_UPDATE + GD_DELETE, {|| MNT876LIN()}, {|| MNT876TD()}, '',;
           aAlterCols, 0, 9999, 'AllwaysTrue()', '', bfDeleta, oDlg1, aHeader, aCols)

oGetDBF:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oGetDBF:oBrowse:lUseDefaultColors := .F.
oGetDBF:oBrowse:SetBlkBackColor({ || f876ACor(aHeader, aCols)})
oGetDBF:oBrowse:Refresh()

oPnlBtm := TPanel():New(200, 400,, oDlgGrid,,,,,CLR_HGRAY, 200, 12, .F., .F.)
oPnlBtm:Align := CONTROL_ALIGN_BOTTOM
oPnlOK := TPanel():New(200, 400,, oPnlBtm,,,,,CLR_HGRAY, 80, 12, .F., .F.)
oPnlOK:Align := CONTROL_ALIGN_RIGHT
oPnlPar := TPanel():New(200, 400,, oPnlBtm,,,,,CLR_HGRAY, 90, 12, .F., .F.)
oPnlPar:Align := CONTROL_ALIGN_LEFT
@ 1,1 BUTTON "Cancelar" SIZE 036,010 Pixel OF oPnlOK ACTION(LRet := .F., fCancel())
@ 1,40 BUTTON "OK" SIZE 036,010 Pixel OF oPnlOK ACTION(LRet := .T., oDlgGrid:End())
@ 1,1 BUTTON "Parâmetros" SIZE 036,010 Pixel OF oPnlPar ACTION(fParam())
@ 1,40 BUTTON "Visualizar Log" SIZE 040,010 Pixel OF oPnlPar ACTION(fViewLog())

Activate MsDialog oDlgGrid Centered

Return LRet
//---------------------------------------------------------------------
/*/{Protheus.doc} f876ACor
Pinta as linhas da TRB que foram adicionadas ou que contém erro.

@author Wexlei Silveira, Felipe Nathan Welter
@since 10/01/2016
/*/
//---------------------------------------------------------------------
Static Function f876ACor(aHeader, aCols)

Local cColor := CLR_WHITE
Local nLoop
Local nPos := 0

If !Empty(aErros)
	For nLoop := 1 to Len(aErros)
		If(aErros[nLoop] == cValToChar(oGetDBF:aCols[oGetDBF:nAt][nPosFilial]) +;
		cValToChar(oGetDBF:aCols[oGetDBF:nAt][nPosCodBem]) + DToS(oGetDBF:aCols[oGetDBF:nAt][nPosDtLeitu]) +;
		cValToChar(oGetDBF:aCols[oGetDBF:nAt][nPosHora]) + cValToChar(oGetDBF:aCols[oGetDBF:nAt][nPosPosCont]) +;
		cValToChar(oGetDBF:aCols[oGetDBF:nAt][nPosAcumCon]) + cValToChar(oGetDBF:aCols[oGetDBF:nAt][nPosTipoLan]))
			nPos := IIF(Empty(aTipolan),0,aScan(aTipolan[1],aErros[nLoop]))
			If nPos > 0 .And. cMV_Lanex $ aTipolan[nPos,2]
				dbSelectArea(("TRBARQ"))
				If(dbseek(cValToChar(oGetDBF:aCols[oGetDBF:nAt][nPosCodBem]) + DToS(oGetDBF:aCols[oGetDBF:nAt][nPosDtLeitu]) +;
				          cValToChar(oGetDBF:aCols[oGetDBF:nAt][nPosHora])))
					RecLock(("TRBARQ"), .F.)
					("TRBARQ")->TP_TIPOLAN := aTipolan[nPos,2]
					cColor := CLR_YELLOW
					oGetDBF:aCols[oGetDBF:nAt][nPosTipoLan] := aTipolan[nPos,2]
					cColor := CLR_YELLOW
					MSUnlock("TRBARQ")
					aDel(aTipolan,nPos)
					aSize(aTipolan, Len(aTipolan)-1)
				EndIf
			EndIf
			cColor := CLR_YELLOW
		EndIf
	Next nLoop
EndIf

Return cColor
//---------------------------------------------------------------------
/*/{Protheus.doc} fViewLog
Exibe o Log de inconsistências.

@author Wexlei Silveira
@since 08/05/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fViewLog()

	NGMSGMEMO("Reprocessamento de contador próprio", cLog)

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fCancel
Restaura o backup da STP e ST9 quando o usuário cancelar a operação.

@author Wexlei Silveira
@since 01/03/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fCancel()

If !Empty(cBkp)//Verifica se foi criado um arquivo de backup
	fRecBkp()
EndIf

oDlgGrid:End()

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fDelOk
Bloqueia a exclusão de registros de Quebra e Virada.

@author Wexlei Silveira
@since 06/04/2017
/*/
//---------------------------------------------------------------------
Static Function fDelOk()

Local lRet := .T.
Local nPosAbast := aScan(aCols,{|x| Trim(Upper(x[nPosTipoLan])) $ "QV"+AllTrim(cMV_Lanex)},n+1,Len(aCols))

	If Len(aCols) > 0
		If aCols[n][nPosTipoLan] $ "QV"
			If aCols[n][nPosTipoLan] = "V"
				MsgStop("Não é possível excluir registros do tipo Virada.")
				lRet := .F.
			ElseIf nPosAbast > 0 .And. !aCols[nPosAbast][Len(aCols[nPosAbast])]
				MsgStop("Não é possível alterar este registro, pois existem registros de Abastecimento, Quebra ou Virada posterior.")
				lRet := .F.//Generalizar a mensagem para abranger outros tipos de contador quando estes forem implementados.
			EndIf
		ElseIf aCols[n][nPosTipoLan] $ AllTrim(cMV_Lanex)
			MsgStop("O parâmetro MV_NGLANEX impede exclusão de registros de Abastecimento.")
			lRet := .F.//Generalizar a mensagem para abranger outros tipos de contador quando estes forem implementados.
		EndIf
	EndIf

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT876VGrd
Validação por campo da grid

@sample
MNT876VGrd()

@author Felipe Nathan Welter, Wexlei Silveira
@since 15/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Function MNT876VGrd()

Local lRet := .T.
Local cField := ReadVar()

If "TP_FILIAL" $ cField
ElseIf "CODBEM" $ cField
	ExistCPO("ST9", M->CODBEM)
ElseIf "DTLEITU" $ cField
	If Empty(M->DTLEITU)
		ShowHelpDlg("ATENCAO", {"Campo Data inválido."}, 1, {"Informe uma data válida para o campo."}, 1)
		Return .F.
	Else
		Return NGCPDIAATU(M->DTLEITU, "<=", .T., .T., .T.)
	EndIf
ElseIf "HORA" $ cField
	Return NGVALHORA(M->HORA, .T.)
ElseIf "TP_POSCONT" $ cField
	If M->TP_POSCONT < 0
		ShowHelpDlg("ATENCAO", {"Campo Contador menor que zero."}, 1, {"Informe um valor para o campo Contador maior que zero."}, 1)
		Return .F.
	EndIf
ElseIf "TP_ACUMCON" $ cField
	If M->TP_ACUMCON < 0
		ShowHelpDlg("ATENCAO", {"Campo Ac. Contador menor que zero."}, 1, {"Informe um valor para o campo Ac. Contador maior que zero."}, 1)
		Return .F.
	EndIf
ElseIf "TP_TIPOLAN" $ cField
EndIf

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT876LIN
Validação por linhas do arquivo carregado pelo usuário

@sample
MNT876LIN()

@author Wexlei Silveira
@since 23/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MNT876LIN()

Local cErro := ""

If Empty(oGetDBF:aCols[oGetDBF:nAt][nPosFilial]) .And. NGSX2MODO("STP") = 'E'
	ShowHelpDlg("ATENCAO", {"Campo Filial vazio."}, 1, {"Informe um valor para o campo Filial."}, 1)
	Return .F.
ElseIf Empty(oGetDBF:aCols[oGetDBF:nAt][nPosCodBem])
	ShowHelpDlg("ATENCAO", {"Campo Bem vazio."}, 1, {"Informe um valor para o campo Bem."}, 1)
	Return .F.
ElseIf Empty(oGetDBF:aCols[oGetDBF:nAt][nPosDtLeitu])
	ShowHelpDlg("ATENCAO", {"Campo Data Leitura vazio."}, 1, {"Informe um valor para o campo Data Leitura."}, 1)
	Return .F.
ElseIf Empty(oGetDBF:aCols[oGetDBF:nAt][nPosHora])
	ShowHelpDlg("ATENCAO", {"Campo Hora Lançamento vazio."}, 1, {"Informe um valor para o campo Hora Lançamento."}, 1)
	Return .F.
ElseIf Empty(oGetDBF:aCols[oGetDBF:nAt][nPosPosCont])
	ShowHelpDlg("ATENCAO", {"Campo Contador vazio."}, 1, {"Informe um valor para o campo Contador."}, 1)
	Return .F.
ElseIf Empty(oGetDBF:aCols[oGetDBF:nAt][nPosTipoLan])
	ShowHelpDlg("ATENCAO", {"Campo Tipo Lançamento vazio."}, 1, {"Informe um valor para o campo Tipo Lançamento."}, 1)
	Return .F.
EndIf

//cErro := fValidHis(oGetDBF:aCols[oGetDBF:nAt][nPosCodBem])//validacao inicial (em relacao as filiais)
If !Empty(cErro)
	MsgStop(cErro)
	Return .F.
EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} MNT876TD
Validação do arquivo carregado pelo usuário (TUDOOK)

@sample
MNT876TD()

@author Wexlei Silveira
@since 23/10/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MNT876TD()

cErro := fValidTpI(oGetDBF:aCols[oGetDBF:nAt][nPosCodBem])//validacao inicial (tipo inclusao)

If !Empty(cErro)
	MsgStop(cErro)
	Return .F.
EndIf

cErro := MNT876VLT(oGetDBF:aCols[oGetDBF:nAt][nPosCodBem])//valida relacionamentos

If !Empty(cErro)
	MsgStop(cErro)
	Return .F.
EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fParam
Popup de parâmetros da grid de importação

Para adicionar uma nova aba de opções, siga as instruções nos comentários
da função e adicione o parâmetro MV_PAR da SX1 na função fCriaParam() nos
mesmos moldes dos parâmetros já existentes lá. Na função principal
(MNTA876) também é necessário inicializar o MV_PAR criado para o parâmetro
da nova aba. Já há um bloco lá para isso.

@sample
fParam()

@author Wexlei Silveira
@since 09/12/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fParam()

Local oDlgPP, oPnlTop, oPnlCenter, oPnlBottom
//Local oComboRg
Local aOpt := {}//, aRegras := {"Variação Dia"}
//Local cRegra := ""
Local nOptVD := IIf(MV_PAR01 == 0, 1, MV_PAR01)//Adicione uma nova variável para armazenar a opção escolhida
Local nOptCT := IIf(MV_PAR02 == 0, 1, MV_PAR02)//quando for adicionar uma nova aba.
//Local nOptES := IIf(MV_PAR03 == 0, 3, MV_PAR03)
Local lOK := .F.
Local aTFolder := {"Variação dia","Contador"/*, "Eixo Suspenso"*/}//Adicione o título da nova aba aqui

aAdd(aOpt, {"Bloquear", "Liberar", "Perguntar"})//Adicione as opções de usuário aqui
//aAdd(aOpt, {"Nunca suspender", "Sempre suspender", "Perguntar"})//Opções especiais de eixo suspenso

Define MsDialog oDlgPP From 0,0 To 200,420 Title "Parâmetros" Pixel Style DS_MODALFRAME

	oPnlTop := TPanel():New(0, 0,, oDlgPP,,,,,, 200, 20, .F., .F.)
	oPnlCenter := TPanel():New(20, 0,, oDlgPP,,,,,, 200, 100, .F., .F.)
	oPnlBottom := TPanel():New(200, 400,, oDlgPP,,,,,CLR_HGRAY, 200, 15, .F., .F.)
	oPnlTop:Align := CONTROL_ALIGN_TOP
	oPnlBottom:Align := CONTROL_ALIGN_BOTTOM
	oPnlCenter:Align := CONTROL_ALIGN_ALLCLIENT

	oTFolder := TFolder():New(0,0,aTFolder,,oPnlCenter,,,,.T.,,200,100)
	oTFolder:Align := CONTROL_ALIGN_ALLCLIENT

	@ 05, 05 Say OemToAnsi(STR0008) Size 180, 60 Of oPnlTop Pixel

	/*Para adicionar uma nova aba de opções, copie o bloco abaixo (da aba Variação dia, por exemplo);
	  Necessário mudar no bloco:
	  -> O título da aba;
	  -> a posição no array aDIALOGS;
	  -> a variável nOpt.
	*/

	/*Aba Variação dia*/
	@ 15, 05 Say OemToAnsi(STR0009) Size 110, 65 Of oTFolder:aDIALOGS[1] Pixel
	@ 15, 125 To 45, 180 LABEL "" of oTFolder:aDIALOGS[1] Pixel
	TRadMenu():New(16, 130, aOpt[1], {|u| IIf (PCount() == 0, nOptVD, nOptVD := u)}, oTFolder:aDIALOGS[1],,,,,,,, 50, 60,,,, .T.)

	/*Aba Contador*/
	@ 15, 05 Say OemToAnsi(STR0010) Size 110, 65 Of oTFolder:aDIALOGS[2] Pixel
	@ 15, 125 To 45, 180 LABEL "" of oTFolder:aDIALOGS[2] Pixel
	TRadMenu():New(16, 130, aOpt[1], {|u| IIf (PCount() == 0, nOptCT, nOptCT := u)}, oTFolder:aDIALOGS[2],,,,,,,, 50, 60,,,, .T.)

	/*Aba Eixo Suspenso*/
/*	@ 15, 05 Say OemToAnsi("Quando o sistema processar algum registro que possua eixo suspenso, deve:") Size 110, 65 Of oTFolder:aDIALOGS[3] Pixel
	@ 15, 125 To 45, 185 LABEL "" of oTFolder:aDIALOGS[3] Pixel
	TRadMenu():New(16, 130, aOpt[2], {|u| IIf (PCount() == 0, nOptES, nOptES := u)}, oTFolder:aDIALOGS[3],,,,,,,, 55, 60,,,, .T.)*/

	/*Barra inferior com os botões OK/Cancelar*/
	@ 3,120 BUTTON "OK" SIZE 036,010 Pixel OF oPnlBottom ACTION(lOK := .T., oDlgPP:End())
	@ 3,160 BUTTON "Cancelar" SIZE 036,010 Pixel OF oPnlBottom ACTION(lOK := .F., oDlgPP:End())

	Activate MsDialog oDlgPP Centered

	If(lOK)//adicione um bloco de If para inserir na SX1 a opção selecionada na nova aba:
		dbSelectArea("SX1")
		dbSetOrder(01)
		If dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01")
			RecLock("SX1",.F.)
			SX1->X1_CNT01 := cValToChar(nOptVD)// 1 = Bloquear, 2 = Liberar, 3 = Perguntar
			SX1->(MsUnLock())
		EndIf
		If dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"02")
			RecLock("SX1",.F.)
			SX1->X1_CNT02 := cValToChar(nOptCT)// 1 = Bloquear, 2 = Liberar, 3 = Perguntar
			SX1->(MsUnLock())
		EndIf
/*		If dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"03")
			RecLock("SX1",.F.)
			SX1->X1_CNT03 := cValToChar(nOptES)// 1 = Não suspender, 2 = Suspender todos, 3 = Perguntar
			SX1->(MsUnLock())
		EndIf*/
		("SX1")->(dbCloseArea())
		MV_PAR01 := nOptVD//Adicione aqui o MV_PAR criado para manter a opção escolhida ao longo da utilização da rotina.
		MV_PAR02 := nOptCT
//		MV_PAR03 := nOptES
	EndIf

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fCriaParam
Cria os parâmetros mv_par da grid de importação

@sample
fCriaParam()

@author Wexlei Silveira
@since 10/12/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fCriaParam()

	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01")//Variação dia
		RecLock("SX1",.T.)
		SX1->X1_GRUPO	:= "MNTA876"
		SX1->X1_ORDEM	:= "01"
		SX1->X1_PERGUNT := "VariacaoDia"
		SX1->X1_PERSPA  := "VariacaoDia"
		SX1->X1_PERENG  := "VariacaoDia"
		SX1->X1_VARIAVL := "mv_ch1"
		SX1->X1_TIPO	:= "N"
		SX1->X1_TAMANHO := 1
		SX1->X1_GSC	    := "C"
		SX1->X1_VALID	:= ""
		SX1->X1_VAR01	:= "mv_par01"
		SX1->X1_PYME	:= "N"
		SX1->X1_F3		:= ""
		SX1->(MsUnLock())
	EndIf

	If !dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"02")//Contador
		RecLock("SX1",.T.)
		SX1->X1_GRUPO	:= "MNTA876"
		SX1->X1_ORDEM	:= "02"
		SX1->X1_PERGUNT := "Contador"
		SX1->X1_PERSPA  := "Contador"
		SX1->X1_PERENG  := "Contador"
		SX1->X1_VARIAVL := "mv_ch2"
		SX1->X1_TIPO	:= "N"
		SX1->X1_TAMANHO := 1
		SX1->X1_GSC	    := "C"
		SX1->X1_VALID	:= ""
		SX1->X1_VAR01	:= "mv_par02"
		SX1->X1_PYME	:= "N"
		SX1->X1_F3		:= ""
		SX1->(MsUnLock())
	EndIf
/*
	If !dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"03")//Eixo Suspenso
		RecLock("SX1",.T.)
		SX1->X1_GRUPO	:= "MNTA876"
		SX1->X1_ORDEM	:= "03"
		SX1->X1_PERGUNT := "Eixo Suspenso"
		SX1->X1_PERSPA  := "Eixo Suspenso"
		SX1->X1_PERENG  := "Eixo Suspenso"
		SX1->X1_VARIAVL := "mv_ch3"
		SX1->X1_TIPO	:= "N"
		SX1->X1_TAMANHO := 1
		SX1->X1_GSC	    := "C"
		SX1->X1_VALID	:= ""
		SX1->X1_VAR01	:= "mv_par03"
		SX1->X1_PYME	:= "N"
		SX1->X1_F3		:= ""
		SX1->(MsUnLock())
	EndIf
*/
	("SX1")->(dbCloseArea())

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fVlAbast
Valida se há um registro de abastecimento quando TIPOLAN do bem for "A"

@sample
fVlAbast()

@param cFilAb: Código da Filial
@param cFrota: Código do bem
@param cDtAbas: Data
@param cHrAbas: Hora
@author Wexlei Silveira
@since 14/12/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fVlAbast(cFilAb, cFrota, cDtAbas, cHrAbas)

Local cQry, aRet := {.T.,""}

	cAliasVl := GetNextAlias()

	cQry := "SELECT * FROM " + RetSQLName("TQN")
	cQry += " WHERE TQN_FILIAL = '" + cFilAb + "'"
	cQry += "   AND TQN_FROTA = '" + cFrota + "'"
	cQry += "   AND TQN_DTABAS = '" + cDtAbas + "'"
	cQry += "   AND TQN_HRABAS = '" + cHrAbas + "'"
	cQry += "   AND D_E_L_E_T_ <> '*'"

	dbUseArea(.T., "TOPCONN", TcGenQry(,, cQry), cAliasVl, .F., .T.)

	dbSelectArea(cAliasVl)
	dbGoTop()
	/*Verifica se há registro na TQN para o abastecimento*/
	If (cAliasVl)->(!EoF())
		SetAltera()
		aRet := NGVALABAST((cAliasVl)->TQN_POSTO,(cAliasVl)->TQN_LOJA,(cAliasVl)->TQN_TANQUE,(cAliasVl)->TQN_BOMBA,;
		                   SToD((cAliasVl)->TQN_DTABAS),((cAliasVl)->TQN_HRABAS),.F.,.F., .F.)
	Else
		aRet := {.F.,"Não foi encontrado abastecimento no dia: " + cDtAbas + " e hora: " + cHrAbas}
	EndIf

/*Verifica a aferição da bomba*/
If(SuperGetMv("MV_NGMNTAF",.F.,"2") == "1")//Verifica parametro que indica se deve validar com afericao
	dbSelectArea("TQL")
	dbSetOrder(1)
	If dbSeek(xFilial("TQL")+(cAliasVl)->TQN_POSTO+(cAliasVl)->TQN_LOJA+(cAliasVl)->TQN_TANQUE+(cAliasVl)->TQN_BOMBA+DTOS((cAliasVl)->TQN_DTABAS))
		While !EoF() .And. ;
			  TQL->TQL_FILIAL + TQL->TQL_POSTO+TQL->TQL_LOJA + TQL->TQL_TANQUE + TQL->TQL_BOMBA+DTOS(TQL->TQL_DTCOLE) == xFilial("TQL") +;
			  (cAliasVl)->TQN_POSTO + (cAliasVl)->TQN_LOJA + (cAliasVl)->TQN_TANQUE + (cAliasVl)->TQN_BOMBA + DTOS((cAliasVl)->TQN_DTABAS)
			If (cAliasVl)->TQN_HRABAS > TQL->TQL_HRINIC .And. Empty(TQL->TQL_HRFIM)
				lTemAfer := .T.
			Elseif (cAliasVl)->TQN_HRABAS > TQL->TQL_HRINIC .And. !Empty(TQL->TQL_HRFIM) .And. (cAliasVl)->TQN_HRABAS < TQL->TQL_HRFIM
				lTemAfer := .T.
			Endif
			TQL->(dbSkip())
		End
	EndIf
	("TQL")->(dbCloseArea())
	If !lTemAfer .And. TQF->TQF_TIPPOS == "2" // Se for igual a Posto Interno.
		aRet := {.F.,"Tanque/Bomba não possui aferição para data e hora do abastecimento: " + cDtAbas + " "+ cHrAbas}
	EndIf
EndIf

If AliasInDic("TTV") .And. (cAliasVl)->TQN_HRABAS != "  :  " .And. !Empty((cAliasVl)->TQN_DTABAS) .And.;
   !Empty((cAliasVl)->TQN_TANQUE) .And. !Empty((cAliasVl)->TQN_BOMBA)
	DbSelectArea("TQF")
	DbSetOrder(1)
	DbSeek(xFilial("TQF")+(cAliasVl)->TQN_POSTO+(cAliasVl)->TQN_LOJA)
	If TQF->TQF_TIPPOS == '2'
		dbSelectArea("TTV")
		dbSetOrder(1)
		If dbSeek(xFilial("TTV")+(cAliasVl)->TQN_POSTO+(cAliasVl)->TQN_LOJA+(cAliasVl)->TQN_TANQUE+(cAliasVl)->TQN_BOMBA)
			If !(TTV->TTV_DATA < SToD((cAliasVl)->TQN_DTABAS) .Or. (TTV->TTV_DATA == SToD((cAliasVl)->TQN_DTABAS) .And.;
			   TTV->TTV_HORA < (cAliasVl)->TQN_HRABAS))
				aRet := {.F.,"Não existe histórico do Contador da Bomba inferior a data " + cValToChar(SToD((cAliasVl)->TQN_DTABAS)) +;
				        " e hora " + (cAliasVl)->TQN_HRABAS + " informada."}
			EndIf
		EndIf
		("TTV")->(dbCloseArea())

		/*Verifica historico de contador da Bomba*/
/*		If NGVDHBomba((cAliasVl)->TQN_POSTO,(cAliasVl)->TQN_LOJA,(cAliasVl)->TQN_TANQUE,(cAliasVl)->TQN_BOMBA,SToD((cAliasVl)->TQN_DTABAS),;
		              (cAliasVl)->TQN_HRABAS,"2")
			aRet := {.F.,"Já existe uma aferição superior a data " + cValToChar(SToD((cAliasVl)->TQN_DTABAS)) + " e hora " +;
			        (cAliasVl)->TQN_HRABAS + " informada."}
		EndIf*/
	EndIf
	("TQF")->(dbCloseArea())
EndIf

(cAliasVl)->(dbCloseArea())

Return aRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fST9Bkp
Realiza o backup de campos da ST9 em um array

@sample
fST9Bkp()

@param aBens: Array contendo o Código do Bem e sua filial
@author Wexlei Silveira
@since 19/01/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fST9Bkp(aBens)

Local nLoop, nFilial

If Empty(aST9Bkp)
	Dbselectarea("ST9")
	Set Filter To
	Dbsetorder(1)
	For nLoop := 1 to Len(aBens)
		For nFilial := 1 to Len(aBens[nLoop, 2])
			If dbseek(NGTrocaFili("ST9",aBens[nLoop, 2, nFilial]) + aBens[nLoop, 1])//Filial + Cód. Bem
				Aadd(aST9Bkp, {aBens[nLoop, 1], aBens[nLoop, 2, nFilial], ST9->T9_POSCONT, ST9->T9_DTULTAC, ST9->T9_CONTACU, ST9->T9_VIRADAS})
				RecLock('ST9', .F.)
				ST9->T9_POSCONT := 0
				ST9->T9_CONTACU := 0
				ST9->T9_DTULTAC := SToD('')
				ST9->T9_VIRADAS := 0
				ST9->(MsUnLock())
			EndIf
		Next nFilial
	Next nLoop
	("ST9")->(dbCloseArea())
EndIf
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fGetDtInc
Retorna a data de inclusão do bem, de acordo com o campo T9_DTCOMPR
e a data de leitura da inclusão do bem na STP para a filial.

@sample
fGetDtInc(cCodBem)

@param cCodBem: Bem a ser pesquisado
@param: cFil: Filial para verificação da STP
@author Wexlei Silveira
@since 08/06/2017
@version 1.0
@return dInc (char)
/*/
//---------------------------------------------------------------------
Static Function fGetDtInc(cCodBem, cFil)

Local aArea := GetArea()
Local aDtInc := {}

dbSelectArea("ST9")
dbSetOrder(16)
If dbSeek(cCodBem)
	aAdd(aDtInc, DToS(ST9->T9_DTCOMPR))
EndIf

dbSelectArea("STP")
dbSetOrder(08)
If dbSeek(cFil + cCodBem + "I")
	aAdd(aDtInc, DToS(STP->TP_DTLEITU))
EndIf

RestArea(aArea)

Return aDtInc
//---------------------------------------------------------------------
/*/{Protheus.doc} fDelTTab
Deleta as tabelas temporárias

@sample
fDelTTab(cTRB)

@param cTRB: Nome do Alias
@author Wexlei Silveira
@since 17/05/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fDelTTab(cTRB)

If(cTRB == "TRBARQ")

	DbselectArea("TRBARQ")
	Use
	FErase("TRBARQ" + cDbExt)
	FErase(cInTRB1 + OrdBagExt())
	FErase(cInTRB2 + OrdBagExt())
	FErase(cInTRB3 + OrdBagExt())

ElseIf(cTRB == "cTRBMKB")

	DbselectArea(cTRBMKB)
	Use
	FErase(cTRBMKB + cDbExt)
	FErase(cInTRBa1 + OrdBagExt())
	FErase(cInTRBa2 + OrdBagExt())
	FErase(cInTRBa3 + OrdBagExt())
	FErase(cInTRBa4 + OrdBagExt())
	FErase(cInTRBa5 + OrdBagExt())
	FErase(cInTRBa6 + OrdBagExt())

EndIf

Return .T.