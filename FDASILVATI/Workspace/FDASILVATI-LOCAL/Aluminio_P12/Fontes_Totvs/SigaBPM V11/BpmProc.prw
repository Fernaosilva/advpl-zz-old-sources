#INCLUDE "PROTHEUS.CH"
#INCLUDE "BpmProc.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ BPM015   ³ Autor ³ Aline Correa do Vale  ³ Data ³15.05.2007  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Start de Processos cadastrados                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function BPMPROC()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oPermExec
Local oDlg
Local oPnlBtn
Local oBtnEnc
Local oPnlTree
Local OPnlProc
Local aScrRes := {}
/**/
Private oBtnExe
Private oTreeProc
Private oID
Private oVersao
Private oNome
Private oDesc
Private oResp
Private oNomeResp
Private oFtArial10B 
Private cProcID
Private cProcVer
Private cProcNome
Private cProcDesc
Private cProcResp
Private cNomeResp

If BPMVerUPD()
	aScrRes   := MsAdvSize(.F.,400)
	oPermExec := BPMPermExec():New()
	oDlg:=TDialog():New(aScrRes[7],0,aScrRes[6],aScrRes[5],STR0001,,,,,,,,,.T.,,,,,)
		oPnlBtn := BPMBarBtn():New(oDlg,"T")
		oBtnEnc := oPnlBtn:AddBtn(STR0008,STR0009,{|| oDlg:End()})		//"Sair"  "Encerrar esta operacao"
		If oPermExec:PermExecucao()
			oBtnExe := oPnlBtn:AddBtn(STR0004,STR0007,{|| BPMProcExec()})		//"Inicia o processo selecionado"
		Endif
		oPnlTree := TPanel():New(01,01,,oDlg,,,,,,10,10,.F.,.T.)
			oPnlTree:Align := CONTROL_ALIGN_LEFT
			oPnlTree:nWidth := 300
		oPnlProc := TPanel():New(01,01,,oDlg,,,,,,10,10,.F.,.T.)
			oPnlProc:Align := CONTROL_ALIGN_ALLCLIENT
		BPMProcTre(oPnlTree)
		BPMProcPrc(oPnlProc)
		TrocaProc("0","000000|000000|000|0000000000","0","000000|000000|000|0000000000")
	oDlg:Activate()
	oPermExec:Free()
Endif
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³BPMProcExec³ Autor ³ Aline Correa do Vale ³ Data ³15.05.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Start de Processos cadastrados							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do arquivo                                     ³±±
±±³          ³ExpN2: Registro do Arquivo                                  ³±±
±±³          ³ExpN3: Opcao da MBrowse                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BPMProcExec(cAlias,nReg,nOpcx)
local oprc
local obpm
local cProc   := ""
local cVersao := ""
local cGrupo  := ""
local cCargo  := ""
local nPos    := 0
local aArea   := {}

cCargo  := oTreeProc:GetCargo()
/* Grupo */
nPos    := At("|",cCargo)
cGrupo  := Substr(cCargo,1,nPos-1)
cCargo  := Substr(cCargo,nPos+1)
/* Processo */
nPos    := At("|",cCargo)
cProc   := Substr(cCargo,1,nPos-1)
cCargo  := Substr(cCargo,nPos+1)
/* Grupo */
nPos    := At("|",cCargo)
cVersao := Substr(cCargo,1,nPos-1)
/**/
If !Empty(cProc) .And. !Empty(cVersao)
	If MsgYesNo(STR0004 + " " + cProcID + "-" + cProcVer + "  " + AllTrim(cProcNome) + " ?" ,STR0010)		//"BPM - Execucao processos"
		aArea := GetArea()
		obpm := tbpm()
		oprc := obpm:newProcess(cProc,cVersao,cGrupo)
		oprc:start()
		cCargo := oprc:GetID()
		MsgAlert(STR0011 + " " + AllTrim(cCargo),STR0004)	//Processo iniciado com ID
		RestArea(aArea)
	Endif
Endif
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³BPMProcTre ³ Autor ³ Marcello             ³ Data ³21.01.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a arvore de grupos e processos						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oDlg - janela onde serao criadas as listas                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BPMProcTre(oPnlTree)
Local oAcesProc
Local oGrupos
Local cGrupo   := ""
Local cAliasIP := ""
Local cQuery   := ""
Local nProcs   := 0
Local nLenGrp  := 0
Local nGrp     := 0
Local aProcs   := {}
Local aGrupos  := {}
Local aNomeGrp := {}
Local aArea    := GetArea()

oAcesProc := BPMAcesProc():New()
aProcs    := oAcesProc:RetProcsUsr()		//processos aos quais o usuario possue acesso
oAcesProc:Free()
oGrupos   := BPMGrpProc():New()
aGrupos   := oGrupos:RetProcsGrp()			//grupo de processos
aNomeGrp  := oGrupos:RetGrupos()
oGrupos:Free()
//retirando os sub-processos da lista do usuario
cQuery := "select distinct IPJ_PRCFIL from " + RetSQLName("IPJ")
cQuery += " where IPJ_FILIAL = '" + xFilial("IPJ") + "'"
cQuery += " and D_E_L_E_T_=''"
cAliasIP := GetNextAlias()
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP,.F.,.T.)
DbSelectArea(cAliasIP)
While !((cAliasIP)->(Eof()))
	nPos := Ascan(aProcs,{|aproc| aproc[1] == (cAliasIP)->IPJ_PRCFIL})
	If nPos > 0
		aProcs[nPos,4] := 0
	Endif
	(cAliasIP)->(DbSkip())
Enddo
DbSelectArea(cAliasIP)
DbCloseArea()
//
nProcs  := 0
nLenGrp := Len(aGrupos)
For nGrp := 1 To nLenGrp
	nPos := Ascan(aProcs,{|aproc| aproc[1] == aGrupos[nGrp,2] .And. aproc[2] == aGrupos[nGrp,3] .And. aproc[4] > 0})
	If nPos == 0
		aGrupos[nGrp,5] := 0		//para eliminar dos grupos os processos que o usuario nao tem acesso
	Else
		aProcs[nPos,4] := 0			//para eleminar os processos que estao dentro de grupos
	Endif
Next
//eliminando os processos que estao nos grupos
For nGrp := Len(aProcs) To 1 Step -1
	If Empty(aProcs[nGrp,4])
		Adel(aProcs,nGrp)
		nProcs++
	Endif
Next
Asize(aProcs,Len(aProcs) - nProcs)
nProcs := 0
//eliminando dos grupos os processos que o usuario nao possui acesso
For nGrp := nLenGrp To 1 Step -1
	If Empty(aGrupos[nGrp,5])
		Adel(aGrupos,nGrp)
		nProcs++
	Endif
Next
//acrescento os processos que nao pertencem a qualquer grupo
Asize(aGrupos,nLenGrp - nProcs)
For nGrp := 1 To Len(aProcs)
	Aadd(aGrupos,{"",aProcs[nGrp,1],aProcs[nGrp,2],aProcs[nGrp,3],0,aProcs[nGrp,4]})
Next
/**/
oTreeProc:=DbTree():New(00,00,10,10,oPnlTree,,,.T.,.F.)
	oTreeProc:Align    := CONTROL_ALIGN_ALLCLIENT
	oTreeProc:nClrPane := RGB(221,221,221)
	oTreeProc:bValid   := {|a,b,c,cNew| TrocaProc(a,b,c,cNew)}
nLenGrp := Len(aGrupos)
If nLenGrp > 0
	nGrp := 1
	oTreeProc:AddTree(PadR(If(SM0->M0_CODIGO == "99","TOTVS",SM0->M0_NOME),TamSX3("IP4_NOME")[1]),,"predio","predio",,,"000000|000000|000|0000000000")
	While nGrp <= nLenGrp
		cGrupo :=  aGrupos[nGrp,1]
		If !Empty(cGrupo)
			nPos := Ascan(aNomeGrp,{|agrp| agrp[1] == cGrupo})
			oTreeProc:AddTree(PadR(If(nPos > 0,aNomeGrp[nPos,2],cGrupo),TamSX3("IP4_NOME")[1]),,"folder14","folder15",,,"000000|000000|000|0000000000")
		Endif
		While (nGrp <= nLenGrp) .And. aGrupos[nGrp,1] == cGrupo
			If !Empty(cGrupo)
				oTreeProc:AddTreeItem(PadR(aGrupos[nGrp,4],TamSX3("IP4_NOME")[1]),"","",aGrupos[nGrp,1] + "|" + aGrupos[nGrp,2] + "|" + aGrupos[nGrp,3] + "|" + Strzero(aGrupos[nGrp,6],10))
			Else
				oTreeProc:AddTreeItem(PadR(aGrupos[nGrp,4],TamSX3("IP4_NOME")[1]),"f14_pret","f14_pret",aGrupos[nGrp,1] + "|" + aGrupos[nGrp,2] + "|" + aGrupos[nGrp,3] + "|" + Strzero(aGrupos[nGrp,6],10))
			Endif
			nGrp++
		Enddo
		If !Empty(cGrupo)
			oTreeProc:EndTree()
		Endif
	Enddo
	oTreeProc:EndTree()
Endif
RestArea(aArea)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³BPMProcPrc ³ Autor ³ Marcello             ³ Data ³22.01.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a tela com os dados do processo                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Janela "pai" onde serao colocados os dados                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BPMProcPrc(oPnlProc)
cProcID   := CriaVar("IP4_PROC")
cProcVer  := CriaVar("IP4_VRPROC")
cProcNome := CriaVar("IP4_NOME")
cProcDesc := CriaVar("IP4_DESCR")
cProcResp := CriaVar("IP4_RESP")
cNomeResp := Space(30)
oFtArial10B := TFont():New("Arial",,,,.T.,,,10,.T.,,,,,,,)
/**/
//Processo/versao
TSay():New(20,10,{|| AllTrim(RetTitle("IP4_PROC"))+"/"+AllTrim(RetTitle("IP4_VRPROC"))},oPnlProc,,,,,,.T.,,,100,10,,,,,,)
@28,010 MsGet oID Var cProcID Size 005,05 Pixel Of oPnlProc Font oFtArial10B When .F.
@28,040 MsGet oVersao Var cProcVer Size 005,05 Pixel Of oPnlProc Font oFtArial10B When .F.
//Nome do processo
TSay():New(50,10,{|| AllTrim(RetTitle("IP4_NOME"))},oPnlProc,,,,,,.T.,,,100,10,,,,,,)
@58,010 MsGet oNome Var cProcNome Size 300,08 Pixel Of oPnlProc Font oFtArial10B When .F.
//Responsavel
TSay():New(80,10,{|| AllTrim(RetTitle("IP4_RESP"))},oPnlProc,,,,,,.T.,,,100,10,,,,,,)
@88,010 MsGet oResp Var cProcResp Size 030,08 Pixel Of oPnlProc Font oFtArial10B When .F.
@88,045 MsGet oNomeResp Var cNomeResp Size 265,08 Pixel Of oPnlProc Font oFtArial10B When .F.
//Descricao
TSay():New(110,10,{|| AllTrim(RetTitle("IP4_DESCR"))},oPnlProc,,,,,,.T.,,,100,10,,,,,,)
oDesc := TMultiGet():New(118,010,{|u| If(Pcount()>0, cProcDesc:=u,cProcDesc)},oPnlProc,300,50,oFtArial10B,.F.,,,,.T.,,,{|| .F.},,,.F.,,,,,.T.)
	oDesc:lWordWrap := .T.
	oDesc:cVariable := "cProcDesc"
	oDesc:cReadVar  := "cProcDesc"
	oDesc:EnableHScroll(.F.)
	oDesc:EnableVScroll(.T.)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TrocaProc  ³ Autor ³ Marcello             ³ Data ³22.01.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a tela com os dados do processo                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Janela "pai" onde serao colocados os dados                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TrocaProc(cAnterior,cCargoAnt,cCorrente,cCargoCor)
Local nReg := 0

nReg := Val(Right(cCargoCor,10))
If oBtnExe <> Nil
	oBtnExe:lActive := (nReg > 0)
Endif
IP4->(DbGoTo(nReg))
cProcID   := IP4->IP4_PROC
cProcVer  := IP4->IP4_VRPROC
cProcNome := IP4->IP4_NOME
cProcDesc := IP4->IP4_DESCR
cProcResp := IP4->IP4_RESP
cNomeResp := Space(30)
PswOrder(1)
If PswSeek(cProcResp,.T.)
	cNomeResp := AllTrim(PswRet(1)[1,2])
Endif
oID:Refresh()
oVersao:Refresh()
oNome:Refresh()
oDesc:Refresh()
oResp:Refresh()
oNomeResp:Refresh()
Return(.T.)