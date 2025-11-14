#INCLUDE "HSPAHM13.ch"
#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM13  º Autor ³ José Roberto       º Data ³  21/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Interconsultas                                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHM13()
 Private lInCrmAnt := .F. // Sera utilizado no X3_WHEN dos campos GBP_CRMANT e GBP_CRMATU
 
 DbSelectArea("GBP")
 DbSetOrder(1)
 AxCadastro("GBP", STR0001, "FS_DelCrm()", "FS_AltCrm()") //"Interconsultas"
Return(Nil)

/////////////////////////
Function FS_AltCrm()
 Local cPgtMed := "", lRet := .F.
 
 If M->GBP_ALTATE == "0" .And. M->GBP_ALTSEX == "0" .And. M->GBP_ALTPRO == "0"
  HS_MsgInf(STR0004,STR0003,STR0001) //"Selecione onde deseja alterar CRM. Atendimento, Exames ou Procedimentos"###"Atenção"
  Return(lRet)
 EndIf                     
                   
 DbSelectArea("GAD")
 DbSetOrder(1)
 DbSeek(xFilial("GAD") + M->GBP_REGATE)
 
 cPgtMed := HS_PgtMed(M->GBP_CRMATU, GAD->GAD_CODCON, GAD->GAD_CODPLA,, .F.)
  
 If Empty(AllTrim(cPgtMed))
  HS_MsgInf(STR0002, STR0003,STR0001) //"Convênio com Tipo de Pagamento Médico Inválido! Impossível gerar Interconsultas!"###"Atenção"###"Interconsultas"
  Return(lRet)
 Endif
   
 Begin Transaction
  If M->GBP_ALTATE == "1" // Troca CRM do atendimento
   DbSelectArea("GAD")
   RecLock("GAD", .F.)              
    GAD->GAD_CODESP := M->GBP_ESPATU
    GAD->GAD_CODCRM := M->GBP_CRMATU
   MsUnLock()
  EndIf
  
  If M->GBP_ALTSEX == "1" // Troca CRM das solicitações dos exames
   DbSelectArea("GBX")
   DbSetOrder(2)
   DbSeek(xFilial("GBX") + M->GBP_REGATE)
   While !Eof() .And. GBX->GBX_REGATE == M->GBP_REGATE
    If GBX->GBX_CODCRM == M->GBP_CRMANT
     // Altera CRM do cabeçalho da solicitação
     RecLock("GBX", .F.)              
      GBX->GBX_CODESP := M->GBP_ESPATU
      GBX->GBX_CODCRM := M->GBP_CRMATU
     MsUnLock()
     
     // Altera CRM dos itens da solicitação nas despesas de procedimentos
     DbSelectArea("GBY")
     DbSetOrder(1)
     DbSeek(xFilial("GBY") + GBX->GBX_SOLICI)
     While !Eof() .And. GBY->GBY_SOLICI == GBX->GBX_SOLICI
      DbSelectArea("GAO")
      DbSetOrder(5)      
      
      If DbSeek(xFilial("GAO") + GBY->GBY_SEQDES + GBX->GBX_REGATE + PadR(AllTrim(GBY->GBY_PROSOL), Len(GAO->GAO_CODPRO)))
       If (GAO->GAO_CODCRM == M->GBP_CRMANT .Or. Empty(GAO->GAO_CODCRM))
        cPgtMed := HS_PgtMed(M->GBP_CRMATU, GAD->GAD_CODCON, GAD->GAD_CODPLA, GAO->GAO_DATDES, .F.,;
        																						GAO->GAO_CODPRO, GAO->GAO_TIPATM, GAO->GAO_CODESP)
       
        RecLock("GAO", .F.)
         GAO->GAO_CODCRM := M->GBP_CRMATU
         GAO->GAO_NOMMED := Posicione("SRA", 11, xFilial("SRA") + M->GBP_CRMATU, "RA_NOME")
         GAO->GAO_PGTMED := cPgtMed
        MsUnLock()
       EndIf 
      EndIf
      
      DbSelectArea("GBO")
      DbSetOrder(5)      
      
      If DbSeek(xFilial("GBO") + GBY->GBY_SEQDES + GBX->GBX_REGATE + PadR(AllTrim(GBY->GBY_PROSOL), Len(GBO->GBO_CODPRO)))
       If (GBO->GBO_CODCRM == M->GBP_CRMANT .Or. Empty(GBO->GBO_CODCRM))
        RecLock("GBO", .F.)
         GBO->GBO_CODCRM := M->GBP_CRMATU
         GBO->GBO_NOMMED := Posicione("SRA", 11, xFilial("SRA") + M->GBP_CRMATU, "RA_NOME")
         GBO->GBO_PGTMED := cPgtMed
        MsUnLock()
       EndIf 
      EndIf
      
      DbSelectArea("GBY")
      DbSkip()
     End 
    EndIf              
    
    DbSelectArea("GBX")
    DbSkip()
   End
  EndIf
   
  If M->GBP_ALTPRO == "1" // Altera CRM dos procedimento lançados na caonta do paciente
   DbSelectArea("GAO")
   DBSetOrder(1)
   DbSeek(xFilial("GAO") + M->GBP_REGATE)
   While !Eof() .and. M->GBP_REGATE == GAO->GAO_REGATE
    If (GAO->GAO_CODCRM == M->GBP_CRMANT .Or. Empty(GAO->GAO_CODCRM))
     DbSelectArea("GAO")
     RecLock("GAO",.f.)
      GAO->GAO_CODCRM := M->GBP_CRMATU
      GAO->GAO_NOMMED := Posicione("SRA", 11, xFilial("SRA") + M->GBP_CRMATU, "RA_NOME")
      GAO->GAO_PGTMED := cPgtMed
     MsUnlock()
    Endif
    DbSkip()
   Enddo
   
   DbSelectArea("GBO")
   DBSetOrder(1)
   DbSeek(xFilial("GBO") + M->GBP_REGATE)
   While !Eof() .and. M->GBP_REGATE == GBO->GBO_REGATE
    If (GBO->GBO_CODCRM == M->GBP_CRMANT .Or. Empty(GBO->GBO_CODCRM))
     DbSelectArea("GBO")
     RecLock("GBO",.f.)                                                                 
      GBO->GBO_CODCRM := M->GBP_CRMATU
      GBO->GBO_NOMMED := Posicione("SRA", 11, xFilial("SRA") + M->GBP_CRMATU, "RA_NOME")
      GBO->GBO_PGTMED := cPgtMed
     MsUnlock() 
    Endif
    DbSkip()
   Enddo
  EndIf      

  lRet := .T.
  
 End Transaction 
Return(lRet)

Function HS_VldM13(nVld)
 Local cAliasOld := Alias(), lRet := .F.
 If nVld == 1 // Registro de Atendimento
  DbSelectArea("GAD")
  DbSetorder(1)
  lRet := DbSeek(xFilial("GAD") + M->GBP_REGATE)
  If lRet                
   M->GBP_NOME   := GAD->GAD_NOME
   M->GBP_DATATE := GAD->GAD_DATATE
   M->GBP_HORATE := GAD->GAD_HORATE
   M->GBP_ESPATE := GAD->GAD_CODESP
   M->GBP_DESATE := Posicione("SX5", 1, xFilial("SX5") + "EM" + M->GBP_ESPATE, "X5_DESCRI")
   M->GBP_CRMATE := GAD->GAD_CODCRM
   M->GBP_MEDATE := Posicione("SRA", 11, xFilial("SRA") + M->GBP_CRMATE, "RA_NOME")
  Else
   HS_MsgInf(STR0005, STR0003, STR0001)  //"Registro de atendimento invalido"###"Atenção"###"Interconsultas"
  EndIf
  DbSelectArea(cAliasOld)
 ElseIf nVld == 2 // Especialidade Anterior
  DbSelectArea("SX5")
  DbSetOrder(1)
  lRet := DbSeek(xFilial("SX5") + "EM" + M->GBP_ESPANT)
  If lRet
   M->GBP_DESANT := SX5->X5_DESCRI
  Else                            
   HS_MsgInf(STR0006, STR0003, STR0001) //"Especialidade invalida"###"Atenção"###"Atenção"###"Interconsultas"
  EndIf 
 ElseIf nVld == 3 // CRM Medico Anterior
  DbSelectArea("SRA")
  DbSetOrder(11)
  If DbSeek(xFilial("SRA") + M->GBP_CRMANT)
   DbSelectArea("GBJ")
   DbSetOrder(1)
   lRet := DbSeek(xFilial("GBJ") + M->GBP_CRMANT)
   If lRet                                    
    M->GBP_MEDANT := SRA->RA_NOME
   Else
    HS_MsgInf(STR0007, STR0003, STR0001)  //"CRM invalido. (GBJ)"###"Atenção"###"Interconsultas"
   EndIf 
  Else
   HS_MsgInf(STR0008, STR0003, STR0001)  //"CRM invalido. (SRA)"###"Atenção"###"Interconsultas"
  EndIf
 ElseIf nVld == 4 // Especialidade Atual
  DbSelectArea("SX5")
  DbSetOrder(1)
  lRet := DbSeek(xFilial("SX5") + "EM" + M->GBP_ESPATU)
  If lRet
   M->GBP_DESATU := SX5->X5_DESCRI
  Else                            
   HS_MsgInf(STR0006, STR0003, STR0001) //"Especialidade invalida"###"Atenção"###"Interconsultas"
  EndIf 
 ElseIf nVld == 5 // CRM Medico Atual
  DbSelectArea("SRA")
  DbSetOrder(11)
  If DbSeek(xFilial("SRA") + M->GBP_CRMATU)
   DbSelectArea("GBJ")
   DbSetOrder(1)
   lRet := DbSeek(xFilial("GBJ") + M->GBP_CRMATU)
   If lRet                                    
    M->GBP_MEDATU := SRA->RA_NOME
   Else
    HS_MsgInf(STR0007, STR0003, STR0001)  //"CRM invalido. (GBJ)"###"Atenção"###"Interconsultas"
   EndIf 
  Else
   HS_MsgInf(STR0008, STR0003, STR0001)  //"CRM invalido. (SRA)"###"Atenção"###"Interconsultas"
  EndIf
 EndIf 
Return(lRet)

Function HS_InM13(nCpo)
 If nCpo == 1
  lInCrmAnt := .T.
 Else 
  lInCrmAnt := .F.
 EndIf 
Return(.T.)

Function FS_DelCrm()
 HS_MsgInf(STR0009, STR0003, STR0001) //"Nao e permitido excluir interconsultas"###"Atenção"###"Interconsultas"
Return(.F.)