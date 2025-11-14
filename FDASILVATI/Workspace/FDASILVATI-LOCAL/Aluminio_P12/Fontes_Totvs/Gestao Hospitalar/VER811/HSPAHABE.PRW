#INCLUDE "HSPAHABE.ch"
#include "protheus.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHABE  º Autor ³ MARCELO JOSE       º Data ³29/12/2005   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ CADASTRO DE LISTAS                                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±± 
±±ºAlterações³ L.Gustavo Caloi 28/03/06 -> Padronização da HS_MsgInf()    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHABE()

Private cCadastro := STR0001 //"Listas"
Private nOpc      := 0
Private aRotina := {{STR0002, "axPesqui", 0, 1}   ,; //"Pesquisar"
                    {STR0003, "AxVisual", 0, 2}   ,; //"Visualizar"
                    {STR0004, "HS_ABE"  , 0, 3}   ,; //"Incluir"
                    {STR0005, "axAltera", 0, 4, 2},; //"Alterar"
                    {STR0006, "HS_ABE"  , 0, 5, 1}}  //"Excluir"

dbSelectArea("GFN")
dbSetOrder(1)
mBrowse(06, 01, 22, 75, "GFN")
Return( Nil )    
/************************************* Invoca as funcoes para validacao de inclusao / exclusao  ******************/
Function HS_ABE(cAlias, nReg, nOpc)
 Local nOpcA := 0
 Private cDelFunc := "HS_VEABE()"
 If nOpc == 3
  nOpcA := axInclui("GFN",, 3,,,, "HS_VIABE()") 
 ElseIf nOpc == 5
  nOpcA := axDeleta("GFN", nReg, nOpc)
 EndIf                            
Return(nOpcA) 
/*************************************  validacao de inclusao  ****************************************************/
Function HS_VIABE()
 Local lRet := .T.

 If DBSeek(xFilial("GFN") + M->GFN_CODIGO)
  HS_MsgInf(STR0009, STR0010, STR0012) //"LISTA JA EXISTE"###"Atencao"####"Validação de inclusão"
  lRet := .F.
 EndIf
Return( lRet )  
/**************************************   validacao de exclusao   **********************************************/
Function HS_VEABE()
 Local lRet := .T., cAliasOld := Alias()
 
 dbSelectArea("GFO")
 dbSetOrder(2)
 
 If DBSeek(xFilial("GFO") + GFN->GFN_CODIGO  )
  HS_MsgInf(STR0007, STR0010, STR0013) //"Ja existe relacionamento para este registro ok... Nao podera exclui-lo."###"Atencao"###"Validação de exclusão"
  lRet := .F.
 EndIf  
  
 DbSelectArea(cAliasOld)
Return( lRet )
