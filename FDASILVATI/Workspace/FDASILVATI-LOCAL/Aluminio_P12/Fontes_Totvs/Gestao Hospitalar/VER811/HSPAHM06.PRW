#INCLUDE "hspahm06.ch"
#include "protheus.CH"
#include "colors.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM06  º Autor ³ José Orfeu         º Data ³  05/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Lancamento de Despesas (Postos)                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSPAHM06()
 Local cIDMaq := HS_NUMID(2, "C:\") // Retorna o Numero de Serie do Volume do Drive C
 Local cCCuInt := HS_RetCCM(cIdMaq) // Retorna o Centro de Custo que a Maquina esta localizada
 Local cMV_LocCont := AllTrim(GetMV("MV_LOCCONT"))
 Local aCores := {{"GAD->GAD_DATALT == CToD(' ')", 'BR_VERDE'}, ;
                  {"GAD->GAD_DATALT <> CToD(' ')", 'BR_AZUL' }}  
 
 Private aRotina := {{OemtoAnsi(STR0001), 'axPesqui'     , 0, 1}, ; //"Pesquisar"
                     {OemtoAnsi(STR0002), 'HS_LDesp("P")', 0, 2}, ; //"Selecionar"
                     {OemtoAnsi(STR0003), 'HS_LegM06()'  , 0, 1}} //"Legenda"

 Private cCadastro := OemToAnsi(STR0004) //"Lancamento de Despesas - Posto de Enfermagem"

 DbSelectArea("GAD")    
 If !Empty(AllTrim(cCCuInt))                                                               
  If cMV_LocCont == "0"
   HS_AtvFilt("GAD", 'GAD->GAD_DATFAT == CToD(" ") .And. GAD->GAD_DATFEC == CToD(" ") .And. GAD->GAD_STATUS $ "01" .And. GAD->GAD_ATENDI # "6" .And. GAD->GAD_CCUINT $ "' + cCCuInt + '" .And. GAD->GAD_TPALTA # "99"')
  Else
   HS_AtvFilt("GAD", 'GAD->GAD_DATFAT == CToD(" ") .And. GAD->GAD_DATFEC == CToD(" ") .And. GAD->GAD_STATUS == "0" .And. GAD->GAD_ATENDI # "6" .And. GAD->GAD_CCUINT $ "' + cCCuInt + '" .And. GAD->GAD_TPALTA # "99"')
  EndIf 
 Else                  
  If cMV_LocCont == "0"
   HS_AtvFilt("GAD", 'GAD->GAD_DATFAT == CToD(" ") .And. GAD->GAD_DATFEC == CToD(" ") .And. GAD->GAD_STATUS $ "01" .And. GAD->GAD_ATENDI # "6" .And. GAD->GAD_TPALTA # "99"')
  Else                                                                                                                                          
   HS_AtvFilt("GAD", 'GAD->GAD_DATFAT == CToD(" ") .And. GAD->GAD_DATFEC == CToD(" ") .And. GAD->GAD_STATUS == "0" .And. GAD->GAD_ATENDI # "6" .And. GAD->GAD_TPALTA # "99"')
  EndIf 
 EndIf 
 
 mBrowse(06, 01, 22, 75, "GAD",,,,,, aCores)
 
 HS_DtvFilt("GAD")
Return(Nil)

Function HS_VldCb(cOrigem)
 Local cPrefCB := IIf(cOrigem == "P", "GAK_", "GBK_")
 Local cAliasOld := Alias(), lRet := .T.

 If SubStr(&("M->" + cPrefCB + "CODBAR"), 1, 3) == "170"
  HS_MsgInf(STR0005, STR0006, STR0004) //"UCC-128: Identificador de Aplicação (AI) inválido"###"Atenção"###"Lancamento de Despesas - Posto de Enfermagem"
  DbSelectArea(cAliasOld)
  Return(.F.)
 ENDIF

 If SubStr(&("M->" + cPrefCB + "CODBAR"), 1, 3) == "010"
  &("M->" + cPrefCB + "CODBAR") := SubStr(&("M->" + cPrefCB + "CODBAR"), 4, 13)
 Else
  &("M->" + cPrefCB + "CODBAR") := SubStr(&("M->" + cPrefCB + "CODBAR"), 1, 13)
 EndIf
          
 If HS_SeekRet("SB1", "M->" + cPrefCB + "CODBAR", 5, .F.)
  &("M->" + cPrefCB + "CODMAT") := SB1->B1_COD
 Else
  If HS_SeekRet("GAP", "M->" + cPrefCB + "CODBAR", 1, .F.)
   If HS_SeekRet("SB1", "GAP->GAP_CODIGO", 1, .F.)
    &("M->" + cPrefCB + "CODMAT") := SB1->B1_COD
   Else        
    HS_MsgInf(STR0007, STR0006, STR0004) //"Produto cadastrado no código de barras secundario não existe no cadastro"###"Atenção"###"Lancamento de Despesas - Posto de Enfermagem"
    DbSelectArea(cAliasOld)
    Return(.F.)
   EndIf 
  Else 
   HS_MsgInf(STR0008, STR0006, STR0004) //"Código de Barras não encontrado"###"Atenção"###"Lancamento de Despesas - Posto de Enfermagem"
   DbSelectArea(cAliasOld)
   Return(.F.)
  Endif
 Endif                 
 
 lRet := HS_VldMM(&("M->" + cPrefCB + "CODMAT"), GAD->GAD_REGATE, cOrigem)
 
 DbSelectArea(cAliasOld)
Return(lRet)

Function HS_ValNSol(cGak_Solici, cGak_CodMat, nGak_QtdMat)
 Local lRet := .T., cAliasOld := Alias()
 Local aArea := HS_SavArea({{"GAJ", 0, 0}})
            
 If !Empty(cGak_Solici)
  DbSelectArea("GAJ")
  DbSetOrder(1)
  DbSeek(xFilial("GAJ") + cGak_Solici + PadR(cGak_CodMat, Len(GAJ->GAJ_PROSOL)))
  If !Found()
   HS_MsgInf(STR0009, STR0006, STR0004) //"Solicitação não encontrada"###"Atenção"###"Lancamento de Despesas - Posto de Enfermagem"
   lRet := .F.
  ElseIf nGak_QtdMat > (GAJ->GAJ_QTDATE - GAJ->GAJ_ATEPOS)
   HS_MsgInf(STR0010, STR0006, STR0004) //"Quantidade > que o saldo disponivel"###"Atenção"###"Lancamento de Despesas - Posto de Enfermagem"
   lRet := .F.
  EndIf                     
 EndIf 
 
 HS_ResArea(aArea)
 DbSelectArea(cAliasOld)
Return(lRet)

Function HS_LegM06()
 BrwLegenda(cCadastro, STR0003, {{"BR_VERDE", STR0011}, ; //"Legenda"###"Paciente Internado"
                                   {"BR_AZUL" , STR0012 }}) //"Paciente Com Alta"
Return(.T.)