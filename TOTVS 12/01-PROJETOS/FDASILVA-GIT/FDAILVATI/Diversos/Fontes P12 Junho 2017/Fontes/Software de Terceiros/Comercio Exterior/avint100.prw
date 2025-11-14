#include "AVINT100.CH"
#include "AVERAGE.CH"

/*
Programa   : AvInt100.prw
Objetivo   : Reúne funções de exibição do Log Viewer
Autor      : Rodrigo Mendes Diaz
Data/Hora  : 08/02/07
Obs        : 
*/

/*
Função     : AvLinkLog
Parametros : Nenhum
Retorno    : Nenhum
Objetivos  : Exibe a tela principal do Log Viewer.
Autor      : Rodrigo Mendes Diaz
Data/Hora  : 08/02/07
Revisao    : 
Obs.       :
*/
*------------------*
Function AvLinkLog()
*------------------*
Local nInc
Local oDlg
Local bOk     := {|| oDlg:End()},;
      bCancel := {|| oDlg:End()}
Local aButtons := {}, aSemSx3 := {}, aItemBrowse := {}
Private cTitulo := STR0006//"Action Log Viewer"
Private cNomArq1 := "", cNomArq2 := ""
Private aCampos := Array(EYF->(FCount()))
Private oSelActions

//Variáveis utilizadas nos filtros
Private cInt       := CriaVar("EYF_CODINT"),;
        lInt       := .F.,;
        cAction    := CriaVar("EYF_CODAC"),;
        lAction    := .F.,;
        aStatus    := {"", STR0029, STR0030, STR0031, STR0032},;//"Ação concluída"###"Ação não concluída"###"Contratação concluída"###"Contratação não concluída"     // GFP - 20/08/2012
        cStatus    := Space(20),;
        lStatus    := .F.,;
        cDesStatus := CriaVar("EYF_STATUS"),;
        dDt1       := CToD("  /  /  "),;
        lDt1       := .F.,;
        dDt2       := CToD("  /  /  "),;
        lDt2       := .F.,;
        cUser      := CriaVar("EYF_USER"),;
        lUser      := .F.

Begin Sequence
   
   aAdd(aSemSX3, {"TRB_ALI_WT", "C", 03, 0})
   aAdd(aSemSX3, {"TRB_REC_WT", "N", 10, 0})

   If Select("Wk_Action") == 0
      cNomArq1 := E_CriaTrab("EYF", aSemSx3, "Wk_Action")
   Else
      Wk_Action->(__DbZap())
   EndIf

   //aAdd(aButtons, {"AVG_DOC_VIEW", {|| AvLkDetMan() }, STR0007, STR0008})//"Service Log Viewer"###"Srv. Log"
   aAdd(aButtons, {"bmpvisual", {|| AvLkDetMan() }, STR0007, STR0008})//"Service Log Viewer"###"Srv. Log"
   //aAdd(aButtons, {"AVG_VIEW", {|| GetActions() }, STR0009, STR0010})//"Editar Opções de Filtro"##"Filtros"
   aAdd(aButtons, {"filtro1", {|| GetActions() }, STR0009, STR0010})//"Editar Opções de Filtro"##"Filtros"
   //aAdd(aButtons, {"AVG_PREF", {|| SrvLogPrefs() }, STR0011, STR0012})//"Alterar Preferências"###"Preferências"
   aAdd(aButtons, {"SelectAll", {|| SrvLogPrefs() }, STR0011, STR0012})//"Alterar Preferências"###"Preferências"

   aEval({"EYF_CODAC", "EYF_DESAC"}, {|x| aAdd(aItemBrowse, ColBrw(x, "Wk_Action"))})
   aEval(ArrayBrowse("EYF", "Wk_Action"), {|x| aAdd(aItemBrowse, x)} )   

   DEFINE MSDIALOG oDlg TITLE cTitulo FROM DLG_LIN_INI,DLG_COL_INI;
                                        TO DLG_LIN_FIM-100,DLG_COL_FIM-100;
                                        OF oMainWnd PIXEL
        
    oSelActions := MsSelect():New("Wk_Action", , , aItemBrowse, , ,PosDlg(oDlg))
    oSelActions:bAval := {|| AvLkDetMan() }
    oSelActions:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
    
   //A função GetActions alimenta a work com base nas opções de filtro escolhidas pelo usuário.
   Activate MsDialog oDlg On Init (EnchoiceBar(oDlg,bOk,bCancel,,aButtons),GetActions()) CENTERED
   //(AvButtonBar(oDlg,bOk,,,,,,, aButtons, .F.), GetActions()) CENTERED   //*** GFP 04/08/2011 - Substituição por EnchoiceBar


End Sequence

If(File(cNomArq1+GetDBExtension()),FErase(cNomArq1+GetDBExtension()),)
If(File(cNomArq2+GetDBExtension()),FErase(cNomArq2+GetDBExtension()),)

Return Nil

/*
Função     : AvLkDetMan
Parâmetros : Nenhum
Retorno    : Nenhum
Objetivos  : Exibe os detalhes de uma ação registrada pelo log viewer
Autor      : Rodrigo Mendes Diaz
Data/Hora  : 08/02/07
Revisao    : 
Obs.       :
*/
*--------------------------*
Static Function AvLkDetMan()
*--------------------------*
Local bOk     := {|| oDlg:End()},;
      bCancel := {|| oDlg:End()}
Local oDlg
Local aOrd := SaveOrd("EYF"), aButtons := {}, aSemSx3 := {}, aItemBrowse := {}, aCposEnc := {}
Local nInc
Local oEnchoice, oMsSelect

Private cTitulo := STR0007//"Service Log Viewer"
Private aGets[0],aTela[0]

Begin Sequence
   
   If IsVazio("Wk_Action")
      MsgInfo(STR0028, STR0014)//"Nenhuma ação foi executada. Não será possível visualizar"###"Aviso"
      Break
   EndIf
   
   aAdd(aSemSX3, {"TRB_ALI_WT", "C", 03, 0})
   aAdd(aSemSX3, {"TRB_REC_WT", "N", 10, 0})
   
   If Select("Wk_Event") == 0
      cNomArq2 := E_CriaTrab("EYF", aSemSx3, "Wk_Event")
   Else
      Wk_Event->(__DbZap())
   EndIf

   EYF->(DbSetOrder(2))
   If EYF->(DbSeek(xFilial()+Wk_Action->EYF_ID))
      While EYF->(!Eof() .And. EYF_FILIAL+EYF_IDORI == xFilial()+Wk_Action->EYF_ID)
         If !Empty(EYF->EYF_CODEVE)
            Wk_Event->(DbAppend())
            AvReplace("EYF", "Wk_Event")
            Wk_Event->TRB_ALI_WT := "EYF"
            Wk_Event->TRB_REC_WT := EYF->(Recno())
         EndIf
         EYF->(DbSkip())
      EndDo
   EndIf
   Wk_Event->(DbGoTop())

   If IsVazio("Wk_Event")
      MsgInfo(STR0013, STR0014)//"Não foram executados eventos para a ação selecionada."###"Aviso"
      Break
   EndIf
   
   For nInc := 1 TO Wk_Action->(FCount())
      M->&(Wk_Action->(FieldName(nInc))) := Wk_Action->(FieldGet(nInc))
   Next nInc

   //Define botões da enchoice bar
   //aAdd(aButtons, {"AVG_SRV_VIEW", {|| LogViewer("DATA", STR0015) }, STR0015, STR0016})//"Data Log Viewer"###"Data Log"
   aAdd(aButtons, {"vernota", {|| LogViewer("DATA", STR0015) }, STR0015, STR0016})//"Data Log Viewer"###"Data Log"
   //aAdd(aButtons, {"AVG_ENV_VIEW", {|| LogViewer("ENVIRONMENT", STR0017) }, STR0017, STR0018})//"Environment Log Viewer"###"Env. Log"
   aAdd(aButtons, {"SduSeek", {|| LogViewer("ENVIRONMENT", STR0017) }, STR0017, STR0018})//"Environment Log Viewer"###"Env. Log"

   //Define campos da enchoice
   aCposEnc := {"EYF_ID", "EYF_CODAC", "EYF_DESAC", "EYF_DESSTA", "EYF_DATAI", "EYF_HORAI", "EYF_DATAF", "EYF_HORAF", "EYF_USER", "EYF_ARQXML"}
   //Define campos do browse
   aEval({"EYF_CODEVE", "EYF_CODSRV"}, {|x| aAdd(aItemBrowse, ColBrw(x, "Wk_Event"))})
   aEval(ArrayBrowse("EYF", "Wk_Event"), {|x| aAdd(aItemBrowse, x)} )
   
   
   EYF->(DbGoTo(Wk_Action->TRB_REC_WT))

   DEFINE MSDIALOG oDlg TITLE cTitulo FROM DLG_LIN_INI,DLG_COL_INI;
                                        TO DLG_LIN_FIM-150,DLG_COL_FIM-150;
                                        OF oMainWnd PIXEL

    oEnchoice := MsMGet():New("EYF", Wk_Action->TRB_REC_WT, VISUALIZAR,,,, aCposEnc, PosDlgUp(oDlg))
    oEnchoice:oBox:Align := CONTROL_ALIGN_TOP
    
    oMsSelect := MsSelect():New("Wk_Event",,, aItemBrowse,,, PosDlgDown(oDlg))
    oMsSelect:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
    
   Activate MsDialog oDlg On Init EnchoiceBar(oDlg,bOk,bCancel,,aButtons) CENTERED
   //AvButtonBar(oDlg,bOk,,,,,,, aButtons, .F.) Centered      //*** GFP 04/08/2011 - Substituição por EnchoiceBar

End Sequence

RestOrd(aOrd, .T.)

Return Nil

/*
Função     : GetActions(lNew)
Parâmetros : lNew - Indica se esta sendo executada pela primeira vez.
Retorno    : Nenhum
Objetivos  : Efetua query de filtros das ações registradas pelo Log Viewer
Autor      : Rodrigo Mendes Diaz
Data/Hora  : 08/02/07
Revisao    : 
Obs.       :
*/
*------------------------------*
Static Function GetActions(lNew)
*------------------------------*
Local aOrd := SaveOrd("EYF")
Local cQry := "", cCond := ""
Default lNew := .T.
Begin Sequence
   
   If !TelaGets() .And. !lNew
      Break
   EndIf

   Wk_Action->(__DbZap())
   
  //GFP - 20/08/2012 - Ajuste para exibição de registro rejeitados. 
   #IfDef TOP
      cQry := "Select * From " + RetSqlName("EYF") + " Where " + If(!Empty(EYF->EYF_CODEVE)," EYF_CODEVE = '" + Space(AvSx3("EYF_CODEVE", AV_TAMANHO)) + "' And ","")
      
      cQry += " EYF_IDORI = '" + Space(AvSx3("EYF_IDORI", AV_TAMANHO)) + "' And "
      
      If lInt
         cQry += " EYF_CODAC In "
         cQry += "(Select EYF_CODAC From " + RetSqlName("EYF") + " Where EYF_FILIAL = '" + xFilial("EYF") + "' And "
         cQry += " EYF_CODINT = '" + cInt + "' And D_E_L_E_T_ <> '*') And "
      EndIf
      
      If lAction
         cQry += " EYF_CODAC = '" + cAction + "' And "
      EndIf
      
      If lStatus
         cQry += " EYF_DESSTA = '" + cStatus + "' And "
      EndIf
      
      If lDt1
         If !Empty(dDt1)
            cQry += " EYF_DATAI >= '" + DtoS(dDt1) + "' And "
         EndIf
      EndIf
      
      If lDt2
         If !Empty(dDt2)
            cQry += " EYF_DATAI <= '" + DtoS(dDt2) + "' And "
         EndIf
      EndIf
      
      If lUser
         cQry += " EYF_USER = '" + cUser + "' And "
      EndIf
      
      cQry += " EYF_FILIAL = '" + xFilial("EYF") + "' And D_E_L_E_T_ <> '*' "
      
      cQry := ChangeQuery(cQry)
      dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "QRY", .F., .T.)
      TCSetField("QRY", "EYF_DATAI", "D")
      TCSetField("QRY", "EYF_DATAF", "D")
      
      QRY->(DbEval({|| Wk_Action->(DbAppend(), AvReplace("QRY", "WK_Action"), TRB_ALI_WT := "EYF", TRB_REC_WT := QRY->(R_E_C_N_O_) ) }))
      QRY->(DbCloseArea())
      DbSelectArea("EYF")
   #Else
      EYF->(DbSeek(xFilial()))
      While EYF->(!Eof() .And. xFilial() == EYF_FILIAL)
         If lDt1 .And. !Empty(dDt1)
            EYF->(DbSetOrder(1))
            EYF->(DbSeek(xFilial()+DtoS(dDt1)), .T.)
            If EYF->(Eof())
               Exit
            EndIf
         EndIf
         
         If Empty(EYF->EYF_IDORI)
            EYF->(DbSkip())
            Loop
         EndIf
         
         If lDt2 .And. !Empty(dData2) .And. DToS(EYF->EYF_DATAI) > dData2
            If lDt1 .And. !Empty(dDt1)
               Exit
            Else
               EYF->(DbSkip())
               Loop
            EndIf
         EndIf
         
         If lAction .And. EYF->EYF_CODAC <> cAction
            EYF->(DbSkip())
            Loop
         EndIf
         
         If lInt .And. EYF->EYF_CODINT <> cCodInt
            EYF->(DbSkip())
            Loop
         EndIf
         
         If lUser .And. EYF->EYF_USER <> cCodUser
            EYF->(DbSkip())
            Loop
         EndIf
         
         If lStatus .And. EYF->EYF_STATUS <> cStatus
            EYF->(DbSkip())
            Loop
         EndIf
         
         Wk_Action->(DbAppend())
         AvReplace("EYF", "Wk_Action")
         Wk_Action->TRB_ALI_WT := "EYF"
         Wk_Action->TRB_REC_WT := EYF->(Recno())

         EYF->(DbSkip())
      EndDo
   #EndIf
   Wk_Action->(DbGoTop())
   oSelActions:oBrowse:Refresh()

End Sequence
RestOrd(aOrd, .T.)

Return Nil

/*
Função     : TelaGets
Parâmetros : Nenhum
Retorno    : Nenhum
Objetivos  : Exibe tela de opções de filtros do Log Viewer
Autor      : Rodrigo Mendes Diaz
Data/Hora  : 08/02/07
Revisao    : 
Obs.       :
*/
*-------------------------*
Static Function TelaGets()
*-------------------------*
Local lRet := .F.
Local nLin := 15, nCol1 := 12, nCol2 := 66
Local aBack
Local bSave := {|x| x[2]  := &(x[1]) }
Local bRest := {|x| &(x[1]) :=  x[2] }
Local bOk     := {|| lRet := .T., _oDlg:End() }
Local bCancel := {|| _oDlg:End() }
Private oCheck1, oCheck2, oCheck3, oCheck4, oCheck5, oCheck6
Private oEdit1, oEdit2, oEdit3, oEdit4, oEdit5
Private oCbBox1
Private _oDlg

aBack := {{"cInt"      ,},;
          {"lInt"      ,},;
          {"cAction"   ,},;
          {"lAction"   ,},;
          {"cStatus"   ,},;
          {"lStatus"   ,},;
          {"cDesStatus",},;
          {"dDt1"      ,},;
          {"lDt1"      ,},;
          {"dDt2"      ,},;
          {"lDt2"      ,},;
          {"cUser"     ,},;
          {"lUser"     ,}}

aEval(aBack, bSave)

//*** GFP 04/08/2011 - Alteração de tamanho de janela e posição de itens - M11.5
DEFINE MSDIALOG _oDlg TITLE cTitulo FROM 330,289 /*330,389*/ TO /*583,687*/ 643,687 OF oMainWnd PIXEL
    
    oPanel:= TPanel():New(0, 0, "", _oDlg,, .F., .F.,,, 90, 165) //MCF - 26/08/2015 - Ajustes Tela P12.
    oPanel:Align:= CONTROL_ALIGN_ALLCLIENT
    
    @ nLin, 6 To 15*8, 195 /*145*/ Label STR0019 Of oPanel Pixel//"Opções de Filtro"
    nLin += 10
	@ nLin,nCol1 CheckBox oCheck1 Var lInt Prompt STR0020 ON CHANGE ObjChange("oCheck1") Size 048,008 PIXEL OF oPanel//"Integração"
	@ nLin,nCol2 MsGet    oEdit1  Var cInt  Size 087,009 PIXEL OF oPanel
	nLin += 15
	@ nLin,nCol1 CheckBox oCheck2 Var lAction Prompt STR0021  ON CHANGE ObjChange("oCheck2") Size 048,008 PIXEL OF oPanel//"Ação"
	@ nLin,nCol2 MsGet    oEdit2  Var cAction  Size 087,009 PIXEL OF oPanel
	nLin += 15
	@ nLin,nCol1 CheckBox oCheck3 Var lStatus Prompt STR0022 ON CHANGE ObjChange("oCheck3") Size 048,008 PIXEL OF oPanel//"Status"
	@ nLin,nCol2 ComboBox oCbBox1 Var cStatus Items aStatus Size 087,010 PIXEL OF oPanel
	nLin += 15
	@ nLin,nCol1 CheckBox oCheck4 Var lUser Prompt STR0023 ON CHANGE ObjChange("oCheck4") Size 048,008 PIXEL OF oPanel//"Usuário"
	@ nLin,nCol2 MsGet    oEdit3  Var cUser Size 087,009  PIXEL OF oPanel
	nLin += 15
	@ nLin,nCol1 CheckBox oCheck5 Var lDt1 Prompt STR0024 ON CHANGE ObjChange("oCheck5") Size 048,008 PIXEL OF oPanel//"Data Inicial"
	@ nLin,nCol2 MsGet    oEdit4  Var dDt1  Size 45,009 PIXEL OF oPanel
	nLin += 15
	@ nLin,nCol1 CheckBox oCheck6 Var lDt2 Prompt STR0025 ON CHANGE ObjChange("oCheck6") Size 048,008 PIXEL OF oPanel//"Data Final"
	@ nLin,nCol2 MsGet    oEdit5  Var dDt2  Size 45,009 PIXEL OF oPanel
	ObjChange(,.T.)

ACTIVATE MSDIALOG _oDlg On Init EnchoiceBar(_oDlg,bOk,bCancel) CENTERED
//AvButtonBar(_oDlg,bOk,bCancel) CENTERED	    //*** GFP 04/08/2011 - Substituição por EnchoiceBar

If !lRet
   aEval(aBack, bRest)
EndIf

Return lRet                                              

/*
Função     : ObjChange(cObj, lDisableAll)
Parâmetros : cObj - Nome do objeto
             lDisableAll - Desabilita todos os objetos
Retorno    : Nenhum
Objetivos  : Auxiliar na função TelaGets, controla alteração nas opções de tela
Autor      : Rodrigo Mendes Diaz
Data/Hora  : 08/02/07
Revisao    : 
Obs.       :
*/
*-------------------------------------------*
Static Function ObjChange(cObj, lDisableAll)
*-------------------------------------------*
Local aObj := {{"oCheck1", "lInt"   , "oEdit1" },;
               {"oCheck2", "lAction", "oEdit2" },;
               {"oCheck3", "lStatus", "oCbBox1"},;
               {"oCheck4", "lUser"  , "oEdit3" },;
               {"oCheck5", "lDt1"   , "oEdit4" },;
               {"oCheck6", "lDt2"   , "oEdit5" }}
Local i
Default lDisableAll := .F.

If lDisableAll
   For i := Len(aObj) To 1 Step -1
      ObjChange(aObj[i][1])
   Next
Else
   i := aScan(aObj, {|x| x[1] == cObj })
   If &(aObj[i][2])
      &(aObj[i][3] + ":Enable()" )
      &(aObj[i][3] + ":Refresh()")
      &(aObj[i][3] + ":SetFocus()")
   Else
      &(aObj[i][3] + ":Disable()")
      &(aObj[i][3] + ":Refresh()")
      &(aObj[i][1] + ":SetFocus()")
   EndIf
EndIf

Return Nil

/*
Função     : SrvLogPrefs
Parâmetros : Nenhum
Retorno    : Nenhum
Objetivos  : Exibe tela com opções de personalização de gravação de log, onde é possível definir se será gravado log do ambiente
Autor      : Rodrigo Mendes Diaz
Data/Hora  : 08/02/07
Revisao    : 
Obs.       :
*/
*-----------------------------*
Static Function SrvLogPrefs()
*-----------------------------*
Local nLin := 15, nCol := 12
Local lSystemLog := GetMv("MV_AVG0132",,.F.)
Local lRet := .F.
Local bOk := {|| lRet := .T., oDlg:End() }
Local bCancel := {|| oDlg:End() }
Local oDlg
Local oCheck1

DEFINE MSDIALOG oDlg TITLE cTitulo FROM 330,360 TO 425,730 OF oMainWnd PIXEL

    @ nLin, 6 To 45, 182 Label STR0026 Of oDlg Pixel//"Preferências"
    nLin += 10
	@ nLin,nCol CheckBox oCheck1 Var lSystemLog Prompt STR0027 Size 160,08 PIXEL OF oDlg//"Gravar log do ambiente para os serviços não completados"

ACTIVATE MSDIALOG oDlg On Init EnchoiceBar(oDlg,bOk,bCancel) CENTERED

If lRet
   SetMv("MV_AVG0132", lSystemLog)
EndIf

Return Nil

/*
Função     : LogViewer(cLog, cTitTela)
Parâmetros : cLog - Tipo de log
             cTitTela - Título da tela exibida
Retorno    : Nenhum
Objetivos  : Exibe na tela o log escolhido pelo usuário
Autor      : Rodrigo Mendes Diaz
Data/Hora  : 08/02/07
Revisao    : ER - 25/09/2009. Tratamento para que as tabelas sejam carregadas
                              individualmete.
*/
*----------------------------------------*
Static Function LogViewer(cLog, cTitTela)
*----------------------------------------*
Default cTitTela := cTitulo

   EECView(AvLkGtLog(Wk_Event->EYF_ID, cLog), cTitTela)

Return Nil

/*
Função     : EasyLinkAtu()
Parâmetros : Nenhum
Retorno    : Nenhum
Objetivos  : Faz a carga inicial nas tabelas utilizadas na integração
Autor      : Rodrigo Mendes Diaz
Data/Hora  : 11/06/07 - 11:00
Revisao    : 
Obs.       :
*/
Function EasyLinkAtu()
Local lIsExecEAI, lIsExecAUTO                   //NCF - 20/06/2014
Private oUpdAtu

If FindFunction("AvUpdate01")
   oUpdAtu := AvUpdate01():New()
EndIf

If ValType(oUpdAtu) == "O"// .AND. &("MethIsMemberOf(oUpdAtu,'TABLEDATA')") .AND. &("AttIsMemberOf(oUpdAtu,'lSimula')")
   oUpdAtu:aChamados := {{nModulo,{|o| ELinkDados(o)}}}
   oUpdAtu:Init(,.T.)
   lIsExecEAI := IsInCallStack("INTEGDEF")       //NCF - 24/06/2014
   lIsExecAUTO:= IsInCallStack("MSEXECAUTO")
   If !lIsExecEAI .And. !lIsExecAUTO
      If Len(oUpdAtu:aError) > 0
         oUpdAtu:ShowErrors(.T.)
      EndIf
   EndIf
Else
   ELinkDados()
EndIf

Return Nil

Static Function ELinkDados(o)

Local aTabelas := {"EYA","EYB","EYC","EYD","EYE"}

Local nInc, nInc2, nInc3, i // GFP - 24/08/2012
Local lParcTit := EYC->(FieldPos("EYC_CONDIC")) > 0 .And. EYE->(FieldPos("EYE_FUNCT")) > 0 //FSM - 27/08/2012

Private aIndEYA := {"EYA_FILIAL", "EYA_CODINT", "EYA_NOMINT", "EYA_COND"}
Private aIndEYB := {"EYB_FILIAL", "EYB_CODAC", "EYB_DESAC"}
Private aIndEYC := {"EYC_FILIAL", "EYC_CODEVE", "EYC_CODINT", "EYC_CODAC", "EYC_CODSRV"} //,"EYC_CONDIC"} - FSM - 27/08/2012
Private aIndEYD := {"EYD_FILIAL", "EYD_NAME", "EYD_TYPE", "EYD_SIZE", "EYD_DECIM", "EYD_PICT", "EYD_AS"}
Private aIndEYE := {"EYE_FILIAL", "EYE_CODINT", "EYE_CODSRV", "EYE_DESSRV", "EYE_ARQXML", "EYE_FUNCT"}
Private aRecEYA := {}, aRecEYB := {}, aRecEYC := {}, aRecEYD := {}, aRecEYE := {} 

If EYC->(FieldPos("EYC_CONDIC")) > 0  //FSM - 27/08/2012
    aAdd(aIndEYC,"EYC_CONDIC")
EndIf

Begin Sequence
   //FSM - 28/08/2012  - RRC - 08/02/2013 - Inclusão das integrações "003", "004" e "100"
   aAdd(aRecEYA, {EYA->(xFilial("EYA")), "001", "SIGAEEC X SIGAFIN e SIGACTB", "GetMv('MV_AVG0131',,.F.)"   })
   aAdd(aRecEYA, {EYA->(xFilial("EYA")), "002", "Integração Inttra"                 , "EECFlags('INTTRA')"  })
   //aAdd(aRecEYA, {EYA->(xFilial("EYA")), "003", "Estufagem de mercadorias","EECFLAGS('ESTUFAGEM')"})
   aAdd(aRecEYA, {EYA->(xFilial("EYA")), "004", "Integração SIGAESS x SIGAFIN", "Int101GetCond()"})
   aAdd(aRecEYA, {EYA->(xFilial("EYA")), "010", "Integração SIGAEEC/SIGAEFF x LOGIX", "AVFLAGS('EEC_LOGIX')"})
   aAdd(aRecEYA, {EYA->(xFilial("EYA")), "100", "SigaEEC x NovoEx", "EECFLAGS('NOVOEX')"})
   //aAdd(aRecEYA, {EYA->(xFilial("EYA")), "200", "Importacao por conta e Ordem", "GetMv('MV_EIC_PCO',,.F.)"})

   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "001", "Inclusao de adiantamento                 "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "002", "Exclusao de adiantamento                 "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "003", "Alteracao de adiantamento                "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "004", "Baixa de Titulo                          "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "005", "Inclusao de parcela de cambio a receber  "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "006", "Alteracao de parcela de cambio a receber "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "007", "Exclusao de parcela de cambio a receber  "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "008", "Baixa de Titulo a receber                "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "009", "Estorno de baixa de titulo a receber     "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "010", "Inclusao de parcela de cambio a pagar    "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "011", "Alteracao de parcela de cambio a pagar   "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "012", "Exclusao de parcela de cambio a pagar    "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "013", "Baixa de titulo a pagar                  "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "014", "Estorno de baixa de titulo a pagar       "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "015", "Inclusao de desp. nacional               "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "016", "Estorno de desp. nacional                "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "017", "Inclusao de cambio de desp. internacional"})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "018", "Estorno de cambio de desp. internacional "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "019", "Alteracao de desp. nacional              "})  // GFP - 13/03/2012
   //aAdd(aRecEYB, {EYB->(xFilial("EYB")), "022", "Inclusão de container e estufagem" }) //RRC - 08/02/2013 - Foi descontinuado o uso do EasyLink para estufagem   
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "020", "Inclusao de titulo a receber de serviço" }) 
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "021", "Alteracao de titulo a receber de serviço"}) 
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "022", "Exclusao de titulo a receber de serviço" }) 
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "023", "Baixa de titulo a receber de serviço"    }) 
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "024", "Estorno de titulo a receber de serviço"  }) 
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "025", "Inclusao de titulo a pagar de serviço"   }) 
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "026", "Alteracao de titulo a pagar de serviço"  }) 
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "027", "Exclusao de titulo a pagar de serviço"   }) 
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "028", "Baixa de titulo a pagar de serviço"      }) 
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "029", "Estorno de titulo a pagar de serviço"    }) 
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '050', 'Inclusão de Contrato de Financiamento    '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '051', 'Inclusão de Encargo em Contrato de Financiamento   '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '052', 'Inclusão de Invoice em Financiamento               '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '053', 'Inclusão de Liquidação de Invoice em Financiamento '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '054', 'Inclusão de Parcela do Principal em Financiamento  '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '055', 'Inclusão de Parcela de Juros em Financiamento      '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '056', 'Alteração de Contrato de Financiamento'})   
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '057', 'Alteração de Encargo em Contrato de Financiamento  '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '058', 'Alteração de Invoice em Financiamento              '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '059', 'Alteração de Liquidação de Invoice em Financiamento'})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '060', 'Alteração de Parcela do Principal em Financiamento '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '061', 'Alteração de Parcela de Juros em Financiamento     '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '062', 'Estorno de Contrato de Financiamento               '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '063', 'Estorno de Encargo em Contrato de Financiamento    '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '064', 'Estorno de Invoice em Financiamento                '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '065', 'Estorno de Liquidação de Invoice em Financiamento  '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '066', 'Estorno de Parcela do Principal em Financiamento   '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '067', 'Estorno de Parcela de Juros em Financiamento       '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '068', 'Liquidação de Parcela do Principal em Financiamento'})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '069', 'Liquidação de Parcela de Juros em Financiamento    '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '070', 'Estorno de Liquidação de Parcela de Principal      '})
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), '071', 'Estorno de Liquidação de Parcela de Juros          '})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "072", "Data de Embarque p/ Exportação                     "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "073", "Alteração da Data de Embarque p/ Exportação        "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "074", "Cancelamento da Data de Embarque                   "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "075", "Contabilização dos Contratos de Financiamento Ativos"}) 
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "076", "Liquidação de Encargo em Contrato de Financiamento  "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "077", "Estorno da Liquidacao dos Contratos de Financiamento"})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "078", "Compensação do Adiantamento                         "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "079", "Estorno da Compensação do Adiantamento              "})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "080", "Contabilização dos Contratos de Financiamento Excluidos"}) // GFP - 26/01/2012
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "090", "Estorno da Contabilização dos Contratos de Financiamento"})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "100", "Envio RE NovoEx"})

   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "082", "Alteração/Aprov. de Proforma do Pedido de Exportação"})    // NCF - 02/08/2013
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "083", "Alteração/Cancelamento do Pedido de Exportação"})          // NCF - 02/08/2013

   //AAF - 10/10/2013 - Tratamento de baixa de comissão em título a receber   
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "085", "Baixa de Comissão em Título a Receber"})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "086", "Estorno de Baixa de Comissão em Título a Receber"})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "087", "Inclusao Título receber para Comissão"})
   aAdd(aRecEYB, {EYB->(xFilial("EYB")), "088", "Estorno de Título a receber para Comissão"})
   
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), "300" ,"Geracao de Solicitacao de Booking"     })                         //NCF - 21/06/2012 - Integ. INTTRA
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), "301" ,"Recebimento de Informacoes de Booking" })  
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), "302" ,"Envio de Informacoes de SI"            }) 
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), "303" ,"Recebimento de Informacoes de SI"      }) 
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), "304" ,"Recebimento de Track and Trace"        }) 
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), "305" ,"Recebimento de BL"                     }) 
   aAdd(aRecEYB, {EYB->(xFilial('EYB')), "306" ,"Atualizacao de arquivos Inttra"        }) 
						   
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "001", "001", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "002", "002", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "003", "002", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "002", "001", "003", "001", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "004", "005", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "005", "003", ""}) 
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "006", "004", "!EECFLAGS('ALT_EASYLINK')"}) //FSM - 01/08/2012
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "002", "001", "006", "003", "!EECFLAGS('ALT_EASYLINK')"}) //FSM - 01/08/2012

   If lParcTit //FSM - 27/08/2012
      aAdd(aRecEYC, {EYC->(xFilial("EYC")), "003", "001", "006", "016", "EECFLAGS('ALT_EASYLINK')" }) //FSM - 01/08/2012
   EndIf

   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "007", "004", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "008", "006", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "009", "007", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "010", "008", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "011", "009", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "002", "001", "011", "008", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "012", "009", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "013", "010", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "014", "011", ""})

   //RMD - 14/01/15 - Inclusão de condição para execução do evento de criação de título para despesa nacional
   //aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "015", "012", ""})
   //aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "016", "013", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "015", "012", "!GetMv('MV_EEC0043',,.F.)"})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "016", "013", "!GetMv('MV_EEC0043',,.F.)"})

   //RMD - 14/01/15 - Inclusão de evento para inclusão de pedido de compras para despesa nacional   
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "002", "001", "015", "017", "GetMv('MV_EEC0043',,.F.)"})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "002", "001", "016", "018", "GetMv('MV_EEC0043',,.F.)"})

   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "017", "014", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "001", "018", "015", ""}) 
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "001", "001", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "002", "002", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "003", "002", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "002", "010", "003", "001", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "004", "005", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "005", "003", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "006", "003", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "007", "004", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "008", "006", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "009", "007", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "010", "008", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "011", "008", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "012", "009", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "013", "010", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "014", "011", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "015", "012", ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "016", "013", ""}) 
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "019", "012", ""})  // GFP - 13/03/2012          
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'050' , '050', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'051' , '051', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'052' , '052', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'053' , '053', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'054' , '054', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'055' , '055', ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), '001','010' ,'056' , '050', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'057' , '051', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'058' , '052', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'059' , '053', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'060' , '054', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'061' , '055', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'062' , '062', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'063' , '063', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'064' , '064', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'065' , '065', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'066' , '066', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'067' , '067', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'068' , '068', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'069' , '069', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'070' , '070', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'071' , '071', ""})			   
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'072' , '072', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '002','010' ,'072' , '073', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'073' , '074', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '002','010' ,'073' , '075', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '003','010' ,'073' , '072', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '004','010' ,'073' , '073', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'074' , '074', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '002','010' ,'074' , '075', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'075' , '076', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'076' , '077', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'077' , '078', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'078' , '079', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'079' , '080', ""})
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'080' , '081', ""}) // GFP - 26/01/2012
   aAdd(aRecEYC, {EYC->(xFilial('EYC')), '001','010' ,'090' , '090', ""})
			   
 //aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001", "010", "015", "012"})
   
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), '001','010' ,'082' , '082', ""}) //// NCF - 02/08/2013 - Pedido de Exportação - Aprov. Proforma
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), '001','010' ,'083' , '083', ""}) //// NCF - 02/08/2013 - Pedido de Exportação - Cancelamento
  
   //AAF - 10/10/2013 - Tratamento de baixa de comissão em título a receber
   aAdd(aRecEYC, {EYC->(xFilial("EYC")),'001','010' ,'085' , '085', ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")),'001','010' ,'086' , '086', ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")),'001','010' ,'087' , '087', ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")),'001','010' ,'088' , '088', ""})
   

   /*
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "001"       , "020"      , "003"        , ""}) //Inclusao de titulo a receber
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "001"       , "021"      , "004"        , ""}) //Exclusao de titulo a receber
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "002"       , "001"       , "021"      , "003"        , ""}) //Inclusao de titulo a receber
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "001"       , "022"      , "004"        , ""}) //Exclusao de titulo a receber
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "001"       , "023"      , "005"        , ""}) //Baixa de titulo a receber
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "001"       , "024"      , "007"        , ""}) //Estorno de titulo a receber
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "001"       , "025"      , "008"        , ""}) //Inclusao de titulo a pagar
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "001"       , "026"      , "009"        , ""}) //Exclusao de titulo a pagar
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "002"       , "001"       , "026"      , "008"        , ""}) //Inclusao de titulo a pagar
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "001"       , "027"      , "009"        , ""}) //Exclusao de titulo a pagar
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "001"       , "028"      , "010"        , ""}) //Baixa de titulo a pagar
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "001"       , "029"      , "011"        , ""}) //Estorno de titulo a pagar
   */
   aAdd(aRecEYC, {EYC->(xFilial("EYC")),'001'        ,'002'        ,"300"       , '001', ""}) //NCF - 21/06/2012 - Integ. INTTRA
   aAdd(aRecEYC, {EYC->(xFilial("EYC")),'001'        ,'002'        ,"301"       , '002', ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")),'001'        ,'002'        ,'302'       , '003', ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")),'001'        ,'002'        ,'303'       , '004', ""}) 
   aAdd(aRecEYC, {EYC->(xFilial("EYC")),'001'        ,'002'        ,'304'       , '006', ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")),'001'        ,'002'        ,'305'       , '005', ""})
   aAdd(aRecEYC, {EYC->(xFilial("EYC")),'001'        ,'002'        ,'306'       , '008', ""})
   //RRC - 13/02/2013 - Foi descontinuada a integração EasyLink da estufagem
   //aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "003"       , "022"      , "001"        , ""}) //Inclusão de container e estufagem
   //aAdd(aRecEYC, {EYC->(xFilial("EYC")), "002"       , "003"       , "022"      , "002"        , ""}) //Inclusão de container e estufagem
   
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "004"       , "020"      , "003"        , ""}) //Inclusao de titulo a receber
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "004"       , "021"      , "004"        , ""}) //Exclusao de titulo a receber
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "002"       , "004"       , "021"      , "003"        , ""}) //Inclusao de titulo a receber
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "004"       , "022"      , "004"        , ""}) //Exclusao de titulo a receber
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "004"       , "023"      , "005"        , ""}) //Baixa de titulo a receber
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "004"       , "024"      , "007"        , ""}) //Estorno de titulo a receber
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "004"       , "025"      , "008"        , ""}) //Inclusao de titulo a pagar
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "004"       , "026"      , "009"        , ""}) //Exclusao de titulo a pagar
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "002"       , "004"       , "026"      , "008"        , ""}) //Inclusao de titulo a pagar
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "004"       , "027"      , "009"        , ""}) //Exclusao de titulo a pagar
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "004"       , "028"      , "010"        , ""}) //Baixa de titulo a pagar
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "004"       , "029"      , "011"        , ""}) //Estorno de titulo a pagar
   
   aAdd(aRecEYC, {EYC->(xFilial("EYC")), "001"       , "100"       , "100"      , "100"        , ""}) //Envio RE NovoEx
      
   If !(EYC->(FieldPos("EYC_CONDIC")) > 0)  //NCF - 24/08/2012
      For i := 1 to Len(aRecEYC) 
         aDel( aRecEYC[i],Len(aRecEYC[i]) )
         aSize( aRecEYC[i],Len(aRecEYC[i])-1 )   
      Next i
   EndIf
	
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "TESTE               ", "A",          1,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "DATA_SEND           ", "C",         20,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "DATA_SELECTION      ", "C",         20,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "DATA_RECEIVE        ", "C",         20,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "DATA                ", "D",          8,          0, "@D"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "HORA                ", "C",          8,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "USER                ", "C",         60,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "USUARIO             ", "C",         60,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "FIN_SEND            ", "A",         20,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "FIN_IT              ", "A",         20,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "FIN_ELE1            ", "C",         20,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "FIN_ELE2            ", "C",         20,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "FIN_ELE3            ", "C",         20,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "SEND_FIN            ", "C",       5000,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "ERROR_FIN           ", "C",        500,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "SERVICE_STATUS      ", "L",          3,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "SRV_STATUS          ", "L",          3,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "SRV_MSG             ", "C",        500,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "CMD                 ", "C",          3,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "FIN_NUM             ", "C",          3,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "BAIXA_TITULO        ", "L",          1,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "FIN_SEQ             ", "N",         15,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "AUTMOTBX            ", "C",          3,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "AUTDTBAIXA          ", "D",          8,          0, "@D"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "AUTHIST             ", "C",         60,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "SEND                ", "C",        500,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "AUTVALREC           ", "N",         17,          2, "@E 999,999,999,999.99", ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "AUTTXMOEDA          ", "N",         11,          4, "@E 999999.9999    ", ""})   
   
   //aAdd(aRecEYD, {EYD->(xFilial("EYD")), "XML               ", "X",        100,          0, ""                     , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"PEDIDOS"              , "A",         20,          0, "@!"                   , ""}) //NCF - 21/06/2012 - Integ. INTTRA
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"EQUIPMENT"            , "A",         20,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"PACKAGES"             , "A",         20,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"TOT_EQUIP"            , "N",         20,          5, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"TOT_PACKAGE"          , "N",         20,          5, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"TOT_VOLUME"           , "N",         20,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"LINE"                 , "N",         20,          5, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"LINENUMBER"           , "N",         20,          5, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"REF_NUM"              , "A",        100,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"XML"                  , "X",        500,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"PESOBR"               , "N",         20,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"TIPO_LOC"             , "A",        100,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"TIPO_COD_LOC"         , "A",        100,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"COD_LOC"              , "A",        100,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"TIPO_DATA_LOC"        , "A",        100,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"DATA_LOC"             , "A",        100,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"REF_TIPO"             , "A",         20,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"NAVIO"                , "A",        100,          0, "@!"                   , ""})

   //RMD - 16/01/15 - Tags utilizadas na integração de pedido de compra para despesas nacionais.
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"ACAB"                , "A",        100,          0, "@!"                   , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")),"ADET"                , "A",        100,          0, "@!"                   , ""})
   
   //RRC - 13/02/2013 - Foi descontinuada a integração EasyLink da estufagem
   /*aAdd(aRecEYD, {EYD->(xFilial("EYD")), "ESTUF_SEL           ", "A",         20,          0, ""                     , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "ESTUF_IT            ", "A",         20,          0, ""                     , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "ESTUF_CPO           ", "A",         20,          0, ""                     , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "ESTUF_ID            ", "C",         20,          0, ""                     , ""})    
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "CONTNR_SEL          ", "A",         20,          0, ""                     , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "CONTNR_IT           ", "A",         20,          0, ""                     , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "CONTNR_CPO          ", "A",         20,          0, ""                     , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "CONTNR_ID           ", "A",         20,          0, ""                     , ""})
   aAdd(aRecEYD, {EYD->(xFilial("EYD")), "ESTUF_ID            ", "C",         20,          0, ""                     , ""})
   */
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "001", "Inclusao de titulo de adiantamento       "                  , "AVLINK001.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "002", "Exclusao de titulo de adiantamento       "                  , "AVLINK002.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "003", "Inclusao de titulo de receita            "                  , "AVLINK003.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "004", "Exclusao de titulo de receita            "                  , "AVLINK004.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "005", "Baixa de titulo a receber                "                  , "AVLINK005.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "006", "Baixa de titulo a receber e adiantamento "                  , "AVLINK006.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "007", "Estorno de baixa de titulo a receber     "                  , "AVLINK007.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "008", "Inclusao de titulo a pagar               "                  , "AVLINK008.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "009", "Exclusao de titulo a pagar               "                  , "AVLINK009.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "010", "Baixa de titulo a pagar                  "                  , "AVLINK010.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "011", "Estorno de baixa de titulo a pagar       "                  , "AVLINK011.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "012", "Inclusão de titulo de desp. nacional     "                  , "AVLINK012.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "013", "Exclusão de titulo de desp. nacional     "                  , "AVLINK013.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "014", "Inclusão de titulo de desp. internacional"                  , "AVLINK014.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "015", "Exclusão de titulo de desp. internacional"                  , "AVLINK015.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "016", "Alteracao de titulo de receita           "                  ,""              , 'AF200SE1Integ(4)'        }) //FSM - 01/08/2012

   //RMD - 14/01/15 - Criação de pedido de compras para despesas nacionais
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "017", "Inclusão de Pedido de desp. nacional     "                  ,"ELINK001.APH"  , ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "001", "018", "Exclusão de Pedido de desp. nacional     "                  ,"ELINK002.APH"  , ""                        })

   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "010", "001", "Inclusao de titulo de adiantamento       "                  ,""              , 'EECAF212(3)'             })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "010", "002", "Exclusao de titulo de adiantamento       "                  ,""              , 'EECAF212(5)'             })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "010", "003", "Inclusao de titulo de receita            "                  ,""              , 'EECAF210(3)'             }) // "EasyEnvEAI('EECAF210',3)"})
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "010", "004", "Exclusao de titulo de receita            "                  ,""              , 'EECAF210(5)'             }) // "EasyEnvEAI('EECAF210',5)"})
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "010", "005", "Baixa de titulo a receber                "                  ,""              , 'EECAF213(3)'             })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "010", "007", "Estorno de baixa de titulo a receber     "                  ,""              , 'EECAF221(5)'             })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "010", "008", "Inclusao de titulo a pagar               "                  ,""              , 'EECAF214(3)'             })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "010", "009", "Exclusao de titulo a pagar               "                  ,""              , 'EECAF214(5)'             })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "010", "010", "Baixa de titulo a pagar                  "                  ,""              , 'EECAF215(3)'             })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "010", "011", "Estorno de baixa de titulo a pagar       "                  ,""              , 'EECAF222(5)'             })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "010", "012", "Inclusão de titulo de desp. nacional     "                  ,""              , 'EECAF216(3)'             }) // GFP - 08/03/2012 - EasyEnvEAI('EECAF216',3)
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "010", "013", "Exclusão de titulo de desp. nacional     "                  ,""              , 'EECAF216(5)'             }) // GFP - 08/03/2012 - EasyEnvEAI('EECAF216',5)
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '050','Inclusão de Contrato de Financiamento                       ',''              , 'EECAF217(3)'             })
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '051','Inclusão de Encargo em Contrato de Financiamento            ',''              , 'EECAF218(3)'             }) //FSM - 08/02/2012
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '054','Inclusão de Parcela do Principal em Financiamento           ',''              , 'EECAF218(3)'             }) //FSM - 08/02/2012
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '055','Inclusão de Parcela de Juros em Financiamento               ',''              , 'EECAF218(3)'             }) //FSM - 08/02/2012
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '062','Estorno de Contrato de Financiamento                        ',''              , 'EECAF217(5)'             })
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '063','Estorno de Encargo em Contrato de Financiamento             ',''              , 'EECAF218(5)'             }) //FSM - 08/02/2012
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '066','Estorno de Parcela do Principal em Financiamento            ',''              , 'EECAF218(5)'             }) //FSM - 08/02/2012
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '067','Estorno de Parcela de Juros em Financiamento                ',''              , 'EECAF218(5)'             }) //FSM - 08/02/2012
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '068','Liquidação de Parcela do Principal em Financiamento         ',''              , 'EECAF226(3)'             })
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '069','Liquidação de Parcela de Juros em Financiamento             ',''              , 'EECAF226(3)'             })
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '070','Estorno de Liquidação de Parcela de Principal               ',''              , 'EECAF229(5)'             })
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '071','Estorno de Liquidação de Parcela de Juros                   ',''              , 'EECAF229(5)'             })
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '072','Baixa do CPV                                                ',''              , 'EECAF223(3)'             }) // FSM - 16/01/2012 - EasyEnvEAI("EECAF223",3)
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '073','Lançamento de variação cambial de NF                        ',''              , 'EECAF224(3)'             }) // GFP - 18/01/2012 - EasyEnvEAI("EECAF224",3)
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '074','Estorno da Baixa do CPV                                     ',''              , 'EECAF223(5)'             }) // FSM - 16/01/2012 - EasyEnvEAI("EECAF223",5)
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '075','Estorno do lançamento de variação cambial de NF             ',''              , 'EECAF224(5)'             }) // GFP - 18/01/2012 - EasyEnvEAI("EECAF224",5)
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '076','Contabilização dos contratos de Financiamento Ativos        ',''              , 'EECAF225(3)'             })
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '077','Liquidação de Encargo em Contrato de Financiamento          ',''              , 'EECAF226(3)'             })
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '078','Estorno da Liquidacao dos Contratos de Financiamento        ',''              , 'EECAF229(5)'             })
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '079','Compensação do Adiantamento                                 ',''              , 'EECAF227(3)'             })
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '080','Estorno da Compensação do Adiantamento                      ',''              , 'EECAF230(5)'             })
   aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '081','Contabilização dos contratos de Financiamento Excluidos     ',''              , 'EasyEnvEAI("EECAF228",3)'}) // GFP - 26/01/2012
   //NCF - 09/04/2014 - Tratamento de integração com fluxo alternativo de geração do Pedido
   aAdd(aRecEYE, {      xFilial("EYE") , '010', '082','Alteração/Aprov. de Proforma do Pedido de Exportação        ',''              , 'EasyEnvEAI("EECAP100",3)'})//NCF - 02/09/2013
   aAdd(aRecEYE, {      xFilial("EYE") , '010', '083','Alteração/Cancelamento do Pedido de Exportação              ',''              , 'EasyEnvEAI("EECAP100",5)'})//NCF - 02/09/2013   
   //AAF - 10/10/2013 - Tratamento de baixa de comissão em título a receber
   aAdd(aRecEYE, {      xFilial("EYE") , '010', '085','Baixa de Comissão em Título a Receber                       ',''              , 'EECAF231(3)'             })
   aAdd(aRecEYE, {      xFilial("EYE") , '010', '086','Estorno de Baixa de Comissão em Título a Receber            ',''              , 'EECAF232(5)'             })
   aAdd(aRecEYE, {      xFilial("EYE") , '010', '087','Inclusao Título a Receber referente a Comissão              ',''              , 'EECAF210(3)'             })
   aAdd(aRecEYE, {      xFilial("EYE") , '010', '088','Estorno de Título a Receber referente a Comissão            ',''              , 'EECAF210(5)'             })
   aAdd(aRecEYE, {      xFilial("EYE") , '010', '090','Estorno da Contabilização dos contratos de Financiamento    ',''              , 'EECAF225(5)'             })

   //aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '052','Inclusão de Invoice em Financiamento                        ','', 'EasyEnvEAI("ADAPTER",3)'})
   //aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '053','Inclusão de Liquidação de Invoice em Financiamento          ','', 'EasyEnvEAI("ADAPTER",3)'})
   //aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '064','Estorno de Invoice em Financiamento                         ','', 'EasyEnvEAI("ADAPTER",5)'})
   //aAdd(aRecEYE, {EYE->(xFilial('EYE')), '010', '065','Estorno de Liquidação de Invoice em Financiamento           ','', 'EasyEnvEAI("ADAPTER",5)'})
   //aAdd(aRecEYE, {EYE->(xFilial("EYE")), "010", "006", "Baixa de titulo a receber e adiantamento                   ","", "EasyEnvEAI('EECAF213',5)"})
   aAdd(aRecEYE, {EYE->(xFilial("EYE")),"002" ,"001" ,"Solicitacao de Booking"                                      , "int_bk_request.xml"  ,""    }) //NCF - 21/06/2012 - Integ. INTTRA
   aAdd(aRecEYE, {EYE->(xFilial("EYE")),"002" ,"002" ,"Recebimento de informacaoes de booking"                      , "int_bk_confirm.xml"  ,""    })  
   aAdd(aRecEYE, {EYE->(xFilial("EYE")),"002" ,"003" ,"Envio de Shipping Instructions"                              , "int_si_send.xml"     ,""    })  
   aAdd(aRecEYE, {EYE->(xFilial("EYE")),"002" ,"004" ,"Inttra Boundary Manager"                                     , "int_si_acknowled.xml",""    })  
   aAdd(aRecEYE, {EYE->(xFilial("EYE")),"002" ,"005" ,"Recebimento de BL"                                           , "int_bl_receive.xml"  ,""    })  
   aAdd(aRecEYE, {EYE->(xFilial("EYE")),"002" ,"006" ,"Recebimento de Track and Trace"                              , "int_tt_rec.xml"      ,""    })  
   aAdd(aRecEYE, {EYE->(xFilial("EYE")),"002" ,"008" ,"Inttra Boundary Manager"                                     , "int_bd_man.xml"      ,""    })  
      
   //RRC - 13/02/2013 - Foi descontinuada a integração EasyLink da estufagem
   //aAdd(aRecEYE, {EYE->(xFilial("EYE")), "003", "001", "Inclusão de registros de container       "                  , "CONTAINER_INC.XML", ""                    })
   //aAdd(aRecEYE, {EYE->(xFilial("EYE")), "003", "002", "Inclusão de registros de estufagem       "                  , "ESTUFAGEM_INC.XML", ""                    })
  
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "004", "003", "Inclusao de titulo de receita            "                  , "AVLINK003.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "004", "004", "Exclusao de titulo de receita            "                  , "AVLINK004.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "004", "005", "Baixa de titulo a receber                "                  , "AVLINK005.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "004", "007", "Estorno de baixa de titulo a receber     "                  , "AVLINK007.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "004", "008", "Inclusao de titulo a pagar               "                  , "AVLINK008.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "004", "009", "Exclusao de titulo a pagar               "                  , "AVLINK009.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "004", "010", "Baixa de titulo a pagar                  "                  , "AVLINK010.XML", ""                        })
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "004", "011", "Estorno de baixa de titulo a pagar       "                  , "AVLINK011.XML", ""                        })
                                                                                                                                                                              
   aAdd(aRecEYE, {EYE->(xFilial("EYE")), "100", "100", "Geração de novo RE - NovoEX              "                  , "novoex_novo_re.xml", ""                   })
   If !(EYE->(FieldPos("EYE_FUNCT")) > 0)  //NCF - 24/08/2012
      For i := 1 to Len(aRecEYE) 
         aDel( aRecEYE[i],Len(aRecEYE[i]) )
         aSize( aRecEYE[i],Len(aRecEYE[i])-1 )   
      Next i
   EndIf

If ValType(o) == "U"   
   For nInc := 1 To Len(aTabelas)
      /////////////////////////////////////////////////////
      //Verifica se a tabela existe e se possui registros//
      /////////////////////////////////////////////////////
      If (ChkFile(aTabelas[nInc]) .and. Select(aTabelas[nInc]) > 0) .and. !(aTabelas[nInc])->(DbSeek(xFilial()))//(aTabelas[nInc])->(RecCount()) > 0 
         //////////////////////////////
         //Não é necessário atualizar//
         //////////////////////////////
         Loop
      Else
         /////////////////////
         //Atualiza a tabela//
         /////////////////////
         DbSelectArea(aTabelas[nInc])
         For nInc2 := 1 To Len(&("aRec"+aTabelas[nInc]))
            If RecLock(aTabelas[nInc],.T.)
               For nInc3:=1 To Len(&("aInd"+aTabelas[nInc]))
                  If FieldPos(&("aInd"+aTabelas[nInc])[nInc3])>0
                     FieldPut(FieldPos(&("aInd"+aTabelas[nInc])[nInc3]),&("aRec"+aTabelas[nInc])[nInc2][nInc3])
                  EndIf
               Next
            EndIf
         Next
      EndIf
   Next
Else
  
   //FDR - 27/07/11
   o:TableStruct("EYA",aIndEYA,1)
   o:TableStruct("EYB",aIndEYB,1)
   o:TableStruct("EYC",aIndEYC,1)
   o:TableStruct("EYD",aIndEYD,1)
   o:TableStruct("EYE",aIndEYE,1)

   o:TableData("EYA",aRecEYA,,.F.)//RMD - 22/12/14 - Incluído parâmetro para que não altere os registros já existenstes.
   o:TableData("EYB",aRecEYB,,.F.)//RMD - 22/12/14 - Incluído parâmetro para que não altere os registros já existenstes.
   o:TableData("EYC",aRecEYC,,.F.)//RMD - 22/12/14 - Incluído parâmetro para que não altere os registros já existenstes.
   o:TableData("EYD",aRecEYD,,.F.)//RMD - 22/12/14 - Incluído parâmetro para que não altere os registros já existenstes.
   o:TableData("EYE",aRecEYE,,.F.)//RMD - 22/12/14 - Incluído parâmetro para que não altere os registros já existenstes.

EndIf
   
End Sequence

Return Nil
