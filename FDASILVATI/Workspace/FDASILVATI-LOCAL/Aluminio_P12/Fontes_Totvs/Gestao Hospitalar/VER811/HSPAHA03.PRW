#INCLUDE "HSPAHA03.ch"
#include "protheus.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHSPAHA03  บ Autor ณ Jos้ Orfeu         บ Data ณ  22/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ CADASTRO DE GRUPOS DE RECEITAS                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ 
ฑฑบAltera็๕esณ L.Gustavo Caloi 28/03/06 -> Padroniza็ใo da HS_MsgInf()    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HSPAHA03()
 Private cCadastro := STR0006 //"Grupos de receitas"
 Private aRotina := {{OemToAnsi(STR0001), "axPesqui" , 0, 1}, ; //"Pesquisar"
                     {OemToAnsi(STR0002), "HS_MntA03", 0, 2}, ; //"Visualizar"
                     {OemToAnsi(STR0003), "HS_MntA03", 0, 3}, ; //"Incluir"
                     {OemToAnsi(STR0004), "HS_MntA03", 0, 4}, ; //"Alterar"
                     {OemToAnsi(STR0005), "HS_MntA03", 0, 5}}   //"Excluir"

 DbSelectArea("GAW")
 DbSetOrder(1)
 mBrowse(06, 01, 22, 75, "GAW")
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ HSPAH031 ณ Autor ณ  Manoel             ณ Data ณ 22/11/2001 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Funcao de Tratamento do Cadastro de Grupos de Despesas     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_MntA03(cAliasA03, nRegA03, nOpcA03)
 Local nOpcDlg := 0, oDlgGaw, oEncGaw
 
 Private aGets := {}, aTela := {}
 
 RegToMemory("GAW", aRotina[nOpcA03, 4] == 3)
 
 DEFINE MSDIALOG oDlgGaw TITLE cCadastro From 09, 00 To 28, 80 Of oMainWnd
  oEncGaw := MsMGet():New(cAliasA03, nRegA03, nOpcA03,,,,, {015, 001, 070, 315},,,,,, oDlgGaw)
  oEncGaw:oBox:Align := CONTROL_ALIGN_ALLCLIENT
 ACTIVATE MSDIALOG oDlgGaw ON INIT EnchoiceBar(oDlgGaw, {|| nOpcDlg := 1, IIf(Obrigatorio(aGets, aTela), oDlgGaw:End(), nOpcDlg := 0)}, ;
                                                        {|| nOpcDlg := 0, oDlgGaw:End()})

 If nOpcDlg == 1
  FS_GrvA03(nOpcA03)
 EndIf
Return(Nil)

//////////////////////////
Static Function FS_GrvA03(nOpcA03)
 If aRotina[nOpcA03, 4] <> 2 // se nao for consulta
  DbSelectArea("GAW")  
  
  If aRotina[nOpcA03, 4] <> 3
   DbSeek(xFilial("GAW") + M->GAW_CODGDE)
  EndIf 
  
  If aRotina[nOpcA03, 4] <> 5
   RecLock("GAW", aRotina[nOpcA03, 4] == 3)
    HS_GrvCpo("GAW")
    GAW->GAW_LOGARQ := HS_LogArq()
   MsUnLock()
  Else  // exclusao
   DbSelectArea("GA7")
   DbSetorder(9)//GA7/9
   If DbSeek(xFilial("GA7") + M->GAW_CODGDE)
    HS_MsgInf(STR0007, STR0008, STR0006) //"Existe esse grupo de despesa no cadastro de Procedimento. Impossivel Exclui-lo!"###"Atencao"###"Grupos de receitas"
   Else 
    RecLock("GAW", .F., .T.)
     DbDelete()
    MsUnlock()
    WriteSx2("GAW") 
   Endif
  EndIf 
	Endif
Return(.T.)