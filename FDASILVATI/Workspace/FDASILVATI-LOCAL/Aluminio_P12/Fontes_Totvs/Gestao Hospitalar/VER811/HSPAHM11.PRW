#include "PROTHEUS.CH"

Function HSPAHM11()                                         
 Local cFilM11 := ""
 Local aCorM11 := {{"GCY->GCY_ATENDI == '0'", "BR_VERDE"   }, ;
                   {"GCY->GCY_ATENDI == '1'", "BR_AMARELO" }, ;
                   {"GCY->GCY_ATENDI == '2'", "BR_VERMELHO"}}

 Private cCadastro := "Prontuario Eletronico"
 
 Private aRotina := {{OemtoAnsi("Pesquisar"), "axPesqui" , 0, 1}, ;
                     {OemToAnsi("Visualizar"), "HS_MntM11", 0, 2}, ;
                     {OemToAnsi("Incluir"), "HS_MntM11", 0, 3}, ;
                     {OemToAnsi("Alterar"), "HS_MntM11", 0, 4}, ;
                     {OemToAnsi("Excluir"), "HS_MntM11", 0, 5}, ;
                     {OemtoAnsi("Legenda"), "HS_LegM11", 0, 1}}

 DbSelectArea("GCY")
 mBrowse(06, 01, 22, 75, "GCY",,,,,, aCorM11,,,,,,,, cFilM11)
Return(Nil)                               

Function HS_MntM11(cAliasM11, nRegM11, nOpcM11)

 
Return(Nil)

// Legenda dos atendimentos
Function HS_LegM11()
 Local aLegM11 := {{"BR_VERDE"   , "Internação"}, ;
                   {"BR_BRANCO"  , "Ambulatorial"}, ;
                   {"BR_VERMELHO", "Pronto Atendimento"}}
                   
 BrwLegenda(cCadastro, "Legenda", aLegM11)
Return(Nil)