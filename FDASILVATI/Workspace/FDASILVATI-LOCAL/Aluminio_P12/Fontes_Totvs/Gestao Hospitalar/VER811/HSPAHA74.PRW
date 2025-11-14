#INCLUDE "HSPAHA74.ch"
#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA74  º Autor ³ José Orfeu         º Data ³  18/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ CADASTRO DE TIPOS DE AGENDAMENTOS                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHA74()
 Private cTab      := "YZ"
 Private cAlias    := "SX5"
 Private cCadastro := STR0001 //"Tipos de Agendamentos"
 Private nOpc      := 0
 Private aRotina   := {{OemToAnsi(STR0002), "axPesqui"   , 0, 1}, ;    && Pesquisar //"Pesquisar"
                       {OemToAnsi(STR0003), 'HSAHA741(2)', 0, 2}, ;    && Visualizar //"Visualizar"
                       {OemToAnsi(STR0004), 'HSAHA741(3)', 0, 3}, ;    && Incluir //"Incluir"
                       {OemToAnsi(STR0005), 'HSAHA741(4)', 0, 4, 2}, ; && Alterar //"Alterar"
                       {OemToAnsi(STR0006), 'HSAHA741(5)', 0, 5, 1}}   && Excluir //"Excluir"

 dbSelectArea(cAlias)
 dbSetOrder(1)
 mBrowse(06, 01, 22, 75, "SX5",,,,,,,,,,,,,, "X5_TABELA = '"+cTab+"'")
 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ HSPAHA741³ Autor ³  José Orfeu           ³ Data ³18/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de Inclusao/Alteracao/Visualizacao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSAHA741(nOpc)

 cSayCpo1 := STR0007 //"Tipo da Despesa"
 cSayCpo2 := STR0008 //"Descricao"

 HS_TelSx5('HS_Exc74()','HS_Check74()',nOpc)

Return

Function HS_Check74()
 if DbSeek(xFilial("SX5")+"YZ"+M->X5_CHAVE)
  HS_MsgInf(STR0009, STR0012, STR0001) //"Ja existe este Tipo de Agendamento. Favor cadastrar outro Tipo!"###"Atencao"###"Tipos de Agendamentos"
  return .f.
 Endif
Return(.T.)
                                                                                                     
// Funcao de Exclusao
Function HS_Exc74()
 Local lRet := .T.
 DbSelectArea("GC2")
 DbSetOrder(4)
 If DbSeek(xFilial("GC2") + M->X5_CHAVE)
   HS_MsgInf(STR0010, STR0012, STR0001)     //"Esse tipo de agendamento ja foi utilizado na Agenda Ambulatorial. Impossivel Exclui-lo!"###"Atencao"###"Tipos de Agendamentos"
   lRet := .F.
 Endif

 DbSelectArea("GC3")
 DbSetOrder(2)
 if DbSeek(xFilial("GC2") + M->X5_CHAVE)
  HS_MsgInf(STR0011, STR0012, STR0001)     //"Esse tipo de agendamento ja foi na amarração Convenio X Tipo Agd. Impossivel Exclui-lo!"###"Atencao"###"Tipos de Agendamentos"
  lRet := .F.
 Endif      
 
 DbSelectArea(cAlias)
 If lRet
  nOpca := 1
  oDlg:End()          
 EndIf 
Return(lRet)