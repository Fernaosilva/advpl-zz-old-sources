#INCLUDE "HSPAHAA6.ch"
#include "protheus.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHAA6  º Autor ³ José Orfeu         º Data ³  07/12/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Carater do atendimento                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION HSPAHAA6()
 Private cCadastro := STR0001 //"Cadastro de carater do atendimento"
 Private aRotina := {{STR0002 , "AxPesqui", 0, 1},; //"Pesquisar"
                     {STR0003, "AxVisual", 0, 2},; //"Visualizar"
                     {STR0004   , "HS_AA6"  , 0, 3},; //"Incluir"
                     {STR0005   , "axAltera", 0, 4},; //"Alterar"
                     {STR0006   , "HS_AA6"  , 0, 5}} //"Excluir"

 DbSelectArea("GD1")
 DbSetOrder(1)

 mBrowse( 6,1,22,75, "GD1")
Return(Nil)

Function HS_VEAA6()
 Local lRet := .T., cAliasOld := Alias()
 
 DbSelectArea("GCY")
 DbSetOrder(6)
 
 If !(lRet := !DBSeek(xFilial("GCY") + GD1->GD1_CARATE))
  Help(" ", 1, "HAA6RELGCY",, STR0007, 1) //"Registro encontrado no atendimento e não pode ser excluido"
 EndIf  
  
 DbSelectArea(cAliasOld)
Return( lRet )

Function HS_AA6(cAlias, nReg, nOpc)
 Local nOpcA := 0
 
 Private cDelFunc := "HS_VEAA6()"

 If nOpc == 3
  nOpcA := axInclui("GD1",, nOpc,,,, /*Função para validar  a inclusao*/) 
 ElseIf nOpc == 5
  nOpcA := axDeleta("GD1", nReg, nOpc)
 EndIf                            
Return(nOpcA)