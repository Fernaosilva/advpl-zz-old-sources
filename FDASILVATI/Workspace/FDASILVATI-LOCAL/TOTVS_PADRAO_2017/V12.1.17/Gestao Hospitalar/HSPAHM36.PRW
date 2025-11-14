#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM36  º Autor ³ Marcelo José       º Data ³  11/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ LANCAMENTO DA MOVIMENTACAO DO CENTRO CIRURGICO             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHM36()
 
 Local nOpcA   := 0 , nGDOpc  := GD_INSERT + GD_UPDATE + GD_DELETE
 Local nCntFor := 1 , aCpoEnc := {	"GAV_REGATE","GAV_NOME","GAV_QUARTO","GAV_LEITO"}
 Private aTela := {}, aGets   := {}, nOpcE := 0, nOpcG := 0, pForACols := 0
 Private aCGDZ	:= {}, aHGDZ   := {}, nUGDZ := 0, nLGDZ := 0, oGDZ
 M->GAV_REGATE := GAV->GAV_REGATE
 M->GAV_NOME   := GAV->GAV_NOME
 M->GAV_CODLOC := GAV->GAV_CODLOC
 M->GAV_QUARTO := GAV->GAV_QUARTO
 M->GAV_LEITO  := GAV->GAV_LEITO
 M->GAV_CODCRM := GAV->GAV_CODCRM
 Inclui := .F.
 HS_BDados("GDZ", @aHGDZ, @aCGDZ, @nUGDZ, 1, M->GAV_REGATE, "'" + M->GAV_REGATE + "' == GDZ->GDZ_REGATE" )
 nGDZ_Codcrm := aScan(aHGDZ, {| aVet | aVet[2] == "GDZ_CODCRM"})
 nGDZ_Nommed := aScan(aHGDZ, {| aVet | aVet[2] == "GDZ_NOMMED"})
 nGDZ_Codato := aScan(aHGDZ, {| aVet | aVet[2] == "GDZ_CODATO"})
 nGDZ_Desato := aScan(aHGDZ, {| aVet | aVet[2] == "GDZ_DESATO"})
 Inclui := .T.
 DbSelectArea("GAV")
 nOpcA := 0
 DEFINE MSDIALOG oDlg TITLE cCadastro From 000, 000 To 340, 640	PIXEL of oMainWnd
  EnChoice("GAV", , 1,,,,aCpoEnc, {015, 001, 80, 320},, 3,,,,,, .F.,,,.T.)
  oGDZ := MsNewGetDados():New(090, 000, 180, 320, nGDOpc,,,,,,,,,, oDlg, aHGDZ, aCGDZ)
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| nOpcA := 1, IIf(oGDZ:TudoOk() .And. Obrigatorio(aGets, aTela), oDlg:End(), nOpcA := 0)}, ;
                                                           {|| nOpcA := 0, oDlg:End()})
            
 If nOpcA == 1
  Begin Transaction 
   FS_GrvAA8()
  End Transaction
 EndIf
Return(Nil)
/*****************************************************************************************************************/
Static Function FS_GrvAA8()
 Local   cAlias    := "GDZ"
 Local   nOrd      := 1
 Local   cChave    := "M->GAV_REGATE + oGDZ:aCols[pForaCols, nGDZ_Codcrm] + oGDZ:aCols[pForaCols, nGDZ_Codato] "
 Local   oGrv      := oGDZ
 Local   nItem 				:= 0, cPref := cAlias + "->" + PrefixoCpo(cAlias)
 Local   cAliasOld := Alias(), lAchou := .F.
 Private pForaCols := 0
 
 For nItem := 1 To Len(oGrv:aCols)
  pForaCols := nItem
  DbSelectArea(cAlias)
  DbSetOrder(nOrd)
  lAchou := DbSeek(xFilial(cAlias) + &(cChave) )
  If ((!Inclui .And. !Altera) .Or. oGrv:aCols[nItem, Len(oGrv:aCols[nItem])]) .And. lAchou /* exclusao */
   RecLock(cAlias, .F., .T.)
   DbDelete()
   MsUnlock()
   WriteSx2(cAlias)
  Else                             
   If Inclui .Or. Altera
    If !oGrv:aCols[nItem, Len(oGrv:aCols[nItem])]
     RecLock(cAlias, !lAchou)
     HS_GRVCPO(cAlias, oGrv:aCols, oGrv:aHeader, nItem)
     &(cPref + "_FILIAL") := xFilial(cAlias)
     &(cPref + "_REGATE") := M->GAV_REGATE
     &(cPref + "_LOGARQ") := HS_LogArq()
     MsUnlock()                  
    Endif 
   Endif
  EndIf 
 Next
 
 DbSelectArea(cAliasOld)
Return() 
/************************************************************************************************************
Function FS_ValM33()
 Local lRet := .T., cAliasOld := Alias()
 Local nCodigoTx := 0
 nCodigoTx := aScan(aCols, {| aVet | aVet[1] == M->GDZ_CODDIE} )
 If nCodigoTx > 0
  lRet := .F.
 Else
  DbSelectarea("GDZ")
  DbSetOrder(1)
  IF DbSeek(xFilial("GDZ") + M->GAV_REGATE + M->GDZ_CODCRM + M->GDZ_CODATO )
   lRet := .F.
  Else
   oGDZ:aCols[oGDZ:oBrowse:nAt, nGDZ_Desc] := POSICIONE("SX5",1,XFILIAL("SX5")+"TE"+M->GDZ_CODDIE,"X5_DESCRI")
  EndIf
 EndIf 
 DbselectArea(cAliasOld)
Return(lRet)*/
