#INCLUDE "HSPAHABJ.ch"
#include "protheus.CH"
#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHABJ  º Autor ³ DANIEL PEIXOTO     º Data ³  28/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Salas de Atendimento                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±  
±±ºAlterações³ L.Gustavo Caloi 28/03/06 -> Padronização da HS_MsgInf()    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function HSPAHABJ()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private cCadastro := STR0001 //"Cadastro de Sala de Atendimento"

Private aRotina := { {STR0002,"AxPesqui",0,1} ,; //"Pesquisar"
             {STR0003,"AxVisual",0,2} ,; //"Visualizar"
             {STR0004,"HS_ABJ",0,3} ,; //"Incluir"
             {STR0005,"AxAltera",0,4} ,; //"Alterar"
             {STR0006,"HS_ABJ",0,5} } //"Excluir"

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

Private cString := "GF3"

dbSelectArea("GF3")
dbSetOrder(1)


dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return

/************************************* validacao de inclusao ****************************************************/
Function HS_ABJ(cAlias, nReg, nOpc)
 Local nOpcA := 0
 
 If nOpc == 3
  nOpcA := axInclui("GF3",, 3,,,, "HS_VIABJ()") 
 ElseIf nOpc == 5 .AND. HS_VEABJ()
  nOpcA := axDeleta("GF3", nReg, nOpc)
 EndIf                            
 
Return(nOpcA)

/*************************************  validacao de inclusao  ****************************************************/
Function HS_VIABJ()
 Local lRet := .T.

 If DBSeek(xFilial("GF3") + M->GF3_CODIGO)
  HS_MsgInf(STR0007, STR0008, STR0010) //"Codigo ja existente..."###"Atencao"###"Validação de Inclusão"
  lRet := .F.
 EndIf
Return( lRet )  

/*************************************  validacao de exclusao  ****************************************************/
Function HS_VEABJ()
 Local lRet := .T.
 Local cAliasOld:= Alias() 
 
 M->GF3_CODIGO := GF3->GF3_CODIGO
 
 DbSelectArea("GM6")
 DbSetOrder(4)
 If DBSeek( xFilial("GM6") + GF3->GF3_CODIGO )
   HS_MsgInf(STR0009, STR0008, STR0010) //"Este Codigo esta sendo usado pela Disponibilidade Ambulatorial(GM6).Impossivel Exclui-lo!"###"Atencao"###"Validação de Exclusão"
   lRet := .F.
 EndIf
 
 DbSelectArea(cAliasOld)
   
Return( lRet )  
