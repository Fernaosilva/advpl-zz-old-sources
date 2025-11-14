#INCLUDE "HSPAHA47.ch"
#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA47  º Autor ³ Jose Orfeu         º Data ³ 09/12/2003  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Agenda Cirurgica                                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHA47()
 Local aCor := {{"GB4->GB4_STATUS == '0'","BR_VERDE"   }, ;
                {"GB4->GB4_STATUS == '1'","BR_AMARELO" }, ;
                {"GB4->GB4_STATUS == '2'","BR_AZUL"    }, ;
                {"GB4->GB4_STATUS == '3'","BR_PRETO"   }}

 Private aRotina := {}, cCadastro := ""
 Private lAltCir := .F., lCnfCir := .F., lCanCir := .F. // sera utilizado no X3_WHEN dos campos do arquivo GB4
 
 nOpc := 0
                        
 aRotina := {{OemToAnsi(STR0001), "axPesqui"   , 0, 1}, ;   && "Pesquisar"
             {OemToAnsi(STR0002), 'HSPAH471(2)', 0, 2}, ;   && "Visualizar"
             {OemToAnsi(STR0003), 'HSPAH471(3)', 0, 3}, ;   && "Agendar"
             {OemToAnsi(STR0004), 'HSPAH471(4)', 0, 4, 2}, ;&& "Alterar"               
             {OemToAnsi(STR0022), 'HSPAH471(7)', 0, 4, 2}, ;&& "Remarcar"               
             {OemToAnsi(STR0005), 'HSPAH471(5)', 0, 4, 2}, ;&& "Cancelar"   
             {OemToAnsi(STR0011), 'HSPAH471(6)', 0, 4, 2}, ;&& "Confirmar"             
             {OemToAnsi(STR0008), "HS_HSPA47L" , 0, 1}}     && "Legenda" 
             
 cCadastro := STR0006 //"Agenda de Cirurgias"

 DbSelectArea("GB4")
 DbSetOrder(1)
 mBrowse(06, 01, 22, 75, "GB4",,,,,,aCor)
Return(Nil)                              

Function HS_HSPA47L()
 BrwLegenda(cCadastro, STR0008, {{"BR_VERDE"  , STR0009}, ; //"Legenda"###"Cirurgia nao confirmada"
                                 {"BR_AMARELO", STR0010}, ; //"Cirurgia confirmada"
                                 {"BR_AZUL"   , STR0020}, ; //"Cirurgia Remarcada" 
                                 {"BR_PRETO"  , STR0021}})  //"Cirurgia Cancelada"
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ HSPAH471 ³ Autor ³  José Orfeu           ³ Data ³09/12/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de Tratamento da Agenda de Cirurgias                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSPAH471(nOpc)
 Local aCpoEnchoice := {}, nOpcA := 0, nOpcE := 0
 Local wVar := "", aBlqCpos := {}
 Local nCntFor := 0
 
 Private aTela := {}, aGets := {} 
 Private M->GAD_DTNASC := CToD(" "), M->GAD_SEXO := " "
 Private cGbhDtNasc := CToD(" "), cGbhSexo := ""
 Private bCampo := {|nCPO| Field(nCPO)}
 
 lAltCir := .F.
 lCnfCir := .F.
 lCanCir := .F.
 
 If nOpc == 2
  nOpcE := 2
 ElseIf nOpc == 3
  nOpcE := 3
 ElseIf nOpc == 4
  nOpcE := 4
 ElseIf nOpc == 5
  nOpcE := 4
 ElseIf nOpc == 6
  nOpcE := 4
 ElseIf nOpc == 7
  nOpcE := 4
 EndIf      
                       
 If nOpc == 6 // CONFIRMAÇÃO
  If GB4->GB4_STATUS == "1" // 1-Cirurgia Confirmada
   HS_MsgInf(STR0018, STR0013, STR0006) //"Cirurgia ja foi confirmada"###"Atencao"###"Agenda de Cirurgias"
   Return(Nil)
  ElseIf GB4->GB4_STATUS == "2" // 2-Cirurgia Remarcada
   //"Cirurgia ja foi remarcada para sala "###" no dia "###" no periodo das "###" as "###"e não pode ser confirmada"###"Atencao"###"Agenda de Cirurgias" 
   HS_MsgInf(STR0025 + GB4->GB4_SLREMA + STR0028 + DToC(GB4->GB4_DTREMA) + STR0016 + GB4->GB4_HIREMA + STR0017 + GB4->GB4_HFREMA + " " + STR0027, STR0013, STR0006) 
   Return(Nil) 
  ElseIf GB4->GB4_STATUS == "3" // 3-Cirurgia Cancelada
   HS_MsgInf(STR0026 + " " + STR0027, STR0013, STR0006) //"Cirurgia ja foi cancelada"###"e não pode ser confirmada"###"Atencao"###"Agenda de Cirurgias"
   Return(Nil)  
  EndIf                                           
  lCnfCir  := .T. // sera utilizado no X3_WHEN dos campos do arquivo GB4
  aBlqCpos := {"GB4_SALA  ", "GB4_DESSAL", "GB4_DTNASC", "GB4_SEXO  ", "GB4_IDADE ", "GB4_TIPO  ", "GB4_CODPRO", ;
               "GB4_DESPRO", "GB4_GRPANE", "GB4_NGRPAN", "GB4_CODCON", "GB4_NOMCON", "GB4_AGDOBS", "GB4_RX    ", ;
               "GB4_SANGUE", "GB4_CTI   ", "GB4_SLREMA", "GB4_DSREMA", "GB4_DTREMA", "GB4_HIREMA", "GB4_HFREMA", ;
               "GB4_STATUS", "GB4_MOTIVO"}
 ElseIf nOpc == 7 // REMARCAÇÃO
  If GB4->GB4_STATUS == "1" // 1-Cirurgia Confirmada
   HS_MsgInf(STR0018 + " " + STR0023, STR0013, STR0006) //"Cirurgia ja foi confirmada"###"e não pode ser remarcada"###"Atencao"###"Agenda de Cirurgias"
   Return(Nil)
  ElseIf GB4->GB4_STATUS == "2" // 2-Cirurgia Remarcada
   //"Cirurgia ja foi remarcada para "###" no dia "###" no periodo das "###" as "###"e não pode ser confirmada"###"Atencao"###"Agenda de Cirurgias" 
   HS_MsgInf(STR0025 + GB4->GB4_SLREMA + STR0028 + DToC(GB4->GB4_DTREMA) + STR0016 + GB4->GB4_HIREMA + STR0017 + GB4->GB4_HFREMA, STR0013, STR0006)
   Return(Nil) 
  ElseIf GB4->GB4_STATUS == "3" // 3-Cirurgia Cancelada
   HS_MsgInf(STR0026 + " " + STR0023, STR0013, STR0006) //"Cirurgia ja foi cancelada"###"e não pode ser confirmada"###"Atencao"###"Agenda de Cirurgias"
   Return(Nil)  
  EndIf
  aBlqCpos := {"GB4_REGATE", "GB4_SALA  ", "GB4_DESSAL", "GB4_DATA  ", "GB4_HORINI", "GB4_HORFIN", "GB4_DTNASC", ;
               "GB4_SEXO  ", "GB4_IDADE ", "GB4_TIPO  ", "GB4_REGGER", "GB4_NOME  ", "GB4_CODPRO", "GB4_DESPRO", ;
               "GB4_CODCRM", "GB4_NOMMED", "GB4_GRPANE", "GB4_NGRPAN", "GB4_CODCON", "GB4_NOMCON", "GB4_AGDOBS", ;
               "GB4_RX    ", "GB4_SANGUE", "GB4_CTI   ", "GB4_CRMAU1", "GB4_NOMAU1", "GB4_CRMAU2", "GB4_NOMAU2", ;
               "GB4_CRMAU3", "GB4_NOMAU3", "GB4_CRMAU4", "GB4_NOMAU4", "GB4_CRMANE", "GB4_NOMANE", "GB4_ANEST ", ;
               "GB4_DESANE", "GB4_TIPCIR", "GB4_DESTPC", "GB4_PORTCI", "GB4_DESPOR", "GB4_CODAGD", "GB4_STATUS"}
 Else  
  If nOpc == 4 // ALTERAÇÃO
   lAltCir := .T.
   If GB4->GB4_STATUS == "1" // 2-Cirurgia Confirmada
    HS_MsgInf(STR0018 + " " + STR0019, STR0013, STR0006) //"Cirurgia ja foi confirmada"###"e não pode ser alterada"###"Atencao"###"Agenda de Cirurgias"
    Return(Nil)
   ElseIf GB4->GB4_STATUS == "2" // 2-Cirurgia Remarcada
    //"Cirurgia ja foi remarcada para "###" no dia "###" no periodo das "###" as "###"e não pode ser confirmada"###"Atencao"###"Agenda de Cirurgias" 
    HS_MsgInf(STR0025 + GB4->GB4_SLREMA + STR0028 + DToC(GB4->GB4_DTREMA) + STR0016 + GB4->GB4_HIREMA + STR0017 + GB4->GB4_HFREMA + " " + STR0019, STR0013, STR0006)
    Return(Nil) 
   ElseIf GB4->GB4_STATUS == "3" // 3-Cirurgia Cancelada
    HS_MsgInf(STR0026 + " " + STR0019, STR0013, STR0006) //"Cirurgia ja foi cancelada"###"e não pode ser alterada"###"Atencao"###"Agenda de Cirurgias"
    Return(Nil)  
   EndIf
  ElseIf nOpc == 5
   lAltCir := .T.
   lCanCir := .T.
   If GB4->GB4_STATUS == "1" // 1-Cirurgia Confirmada
    HS_MsgInf(STR0018 + " " + STR0024, STR0013, STR0006) //"Cirurgia ja foi confirmada"###"e não pode ser cancelada"###"Atencao"###"Agenda de Cirurgias"
    Return(Nil)
   ElseIf GB4->GB4_STATUS == "2" // 2-Cirurgia Remarcada
    //"Cirurgia ja foi remarcada para "###" no dia "###" no periodo das "###" as "###"e não pode ser confirmada"###"Atencao"###"Agenda de Cirurgias" 
    HS_MsgInf(STR0025 + GB4->GB4_SLREMA + STR0028 + DToC(GB4->GB4_DTREMA) + STR0016 + GB4->GB4_HIREMA + STR0017 + GB4->GB4_HFREMA + " " + STR0024, STR0013, STR0006)
    Return(Nil) 
   ElseIf GB4->GB4_STATUS == "3" // 3-Cirurgia Cancelada
    HS_MsgInf(STR0026, STR0013, STR0006) //"Cirurgia ja foi cancelada"###"Atencao"###"Agenda de Cirurgias"
    Return(Nil)  
   EndIf 
  EndIf 
  IF nOpc # 2                                                                                                     
   If nOpc == 5
    aBlqCpos := {"GB4_REGATE", "GB4_DTNASC", "GB4_SEXO  ", "GB4_IDADE ", "GB4_TIPO  ", "GB4_REGGER", "GB4_CODPRO", ;
                 "GB4_CODCRM", "GB4_GRPANE", "GB4_CODCON", "GB4_AGDOBS", "GB4_RX    ", "GB4_SANGUE", "GB4_CTI   ", ;
                 "GB4_CRMAU1", "GB4_NOMAU1", "GB4_CRMAU2", "GB4_NOMAU2", "GB4_CRMAU3", "GB4_NOMAU3", "GB4_CRMAU4", ;
                 "GB4_NOMAU4", "GB4_CRMANE", "GB4_NOMANE", "GB4_ANEST ", "GB4_DESANE", "GB4_TIPCIR", "GB4_DESTPC", ;
                 "GB4_PORTCI", "GB4_DESPOR", "GB4_CODAGD", "GB4_SLREMA", "GB4_DSREMA", "GB4_DTREMA", "GB4_HIREMA", ;
                 "GB4_HFREMA", "GB4_STATUS"}
   Else
    aBlqCpos := {"GB4_REGATE", "GB4_CRMAU1", "GB4_NOMAU1", "GB4_CRMAU2", "GB4_NOMAU2", "GB4_CRMAU3", "GB4_NOMAU3", ;
                 "GB4_CRMAU4", "GB4_NOMAU4", "GB4_CRMANE", "GB4_NOMANE", "GB4_ANEST ", "GB4_DESANE", "GB4_TIPCIR", ;
                 "GB4_DESTPC", "GB4_PORTCI", "GB4_DESPOR", "GB4_SLREMA", "GB4_DSREMA", "GB4_DTREMA", "GB4_HIREMA", ;
                 "GB4_HFREMA", "GB4_STATUS", "GB4_MOTIVO"}
   EndIf                  
  EndIf                
 EndIf               

 DbSelectArea("SX3")
 DbSetOrder(1)
 DbSeek("GB4")
 While !Eof() .And. (SX3->X3_ARQUIVO == "GB4")
  If X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. aScan(aBlqCpos, SX3->X3_CAMPO) == 0
   aAdd(aCpoEnchoice, SX3->X3_CAMPO)
  Endif
  
  wVar  := "M->" + SX3->X3_CAMPO
  &wVar := CriaVar(SX3->X3_CAMPO)
  DbSkip()
 End        

 DbSelectArea("GB4")  

 If nOpc # 3 // se nao for inclusao
  For nCntFor := 1 TO FCount()
   M->&(EVAL(bCampo, nCntFor)) := FieldGet(nCntFor)
  Next
 Endif

 M->GAD_DTNASC := M->GB4_DTNASC
 cGbhDtNasc    := M->GB4_DTNASC
 M->GAD_SEXO   := M->GB4_SEXO  
 cGbhSexo      := M->GB4_SEXO  
 
 If nOpc == 7
  M->GB4_SLREMA := M->GB4_SALA
  M->GB4_DSREMA := Posicione("SX5", 1, xFilial("SX5") + "GD" + M->GB4_SALA, "X5_DESCRI")
  M->GB4_DTREMA := M->GB4_DATA
  M->GB4_HIREMA := M->GB4_HORINI
  M->GB4_HFREMA := M->GB4_HORFIN
 EndIf

 nOpcA := 0
 DEFINE MSDIALOG oDlg TITLE cCadastro From 0,0 to 29,80	of oMainWnd   
 EnChoice("GB4",, nOpcE,,,, aCpoEnchoice, {013, 000, 220, 318},, 3,,,,,, .F.)
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| IIf(HS_A47Vld(nOpc) .And. Obrigatorio(aGets, aTela), oDlg:End(), .F.), nOpcA := 1}, ;
                                                           {|| oDlg:End(), nOpcA := 0})
 If nOpca == 1
  GrvA47(nOpc)
 EndIf
Return(Nil)

Static Function GrvA47(nOpcG)
 Local nCntFor := 0
 If nOpcG # 2 // nao for consulta
  DbSelectArea("GB4")
  If nOpcG # 7
   If nOpcG # 5
    RecLock("GB4", nOpcG == 3)
    HS_GRVCPO("GB4")                            
    GB4->GB4_FILIAL := xFilial("GB4")
    GB4->GB4_CODAGD := IIf(nOpcG == 3, GetSxeNum("GB4", "GB4_CODAGD",, 5), M->GB4_CODAGD)
    GB4->GB4_STATUS := IIf(nOpcG # 6, "0", "1") // 0-Cirurgia aberta 1-Cirurgia Confirmada
    GB4->GB4_LOGARQ := SubStr(cUsuario, 07, 15) + " - " + StrZero(Day(dDataBase), 02) + "/" + StrZero(Month(dDataBase), 02) + "/" + Str(Year(dDataBase), 04) + " - " + Time() + "h"
    MsUnLock()
    ConfirmSx8()
   Else // Exclusao
    RecLock("GB4", .F.)
    GB4->GB4_STATUS := "3" // Cirurgia Cancelada
    GB4->GB4_MOTIVO := M->GB4_MOTIVO
    MsUnlock()
    WriteSx2("GB4") 
   EndIf
  Else
   RecLock("GB4", .F.)             
   GB4->GB4_SLREMA := M->GB4_SLREMA
   GB4->GB4_DTREMA := M->GB4_DTREMA
   GB4->GB4_HIREMA := M->GB4_HIREMA
   GB4->GB4_HFREMA := M->GB4_HFREMA
   GB4->GB4_STATUS := "2" // 2-Cirurgia Remarcada 
   GB4->GB4_MOTIVO := M->GB4_MOTIVO
   MsUnLock()                                    
   
   For nCntFor := 1 TO FCount()
    M->&(EVAL(bCampo, nCntFor)) := FieldGet(nCntFor)
   Next
   
   RecLock("GB4", .T.) // Gera nova cirurgia com a nova data e novos horarios
   HS_GrvCpo("GB4")                
   GB4->GB4_SALA   := M->GB4_SLREMA
   GB4->GB4_DATA   := M->GB4_DTREMA
   GB4->GB4_HORINI := M->GB4_HIREMA
   GB4->GB4_HORFIN := M->GB4_HFREMA
   GB4->GB4_SLREMA := Space(Len(GB4->GB4_SLREMA))
   GB4->GB4_DTREMA := CToD("")
   GB4->GB4_HIREMA := Space(Len(GB4->GB4_HIREMA))
   GB4->GB4_HFREMA := Space(Len(GB4->GB4_HFREMA))
   GB4->GB4_STATUS := "0" // 0-Cirurgia Aberta
   MsUnLock()
  EndIf 
 EndIf
Return(.T.)

Function HspA47Ok()
 Local cAlias := Alias()
 If     ReadVar() == "M->GB4_DTNASC"
  M->GAD_DTNASC := M->GB4_DTNASC
  cGbhDtNasc    := M->GB4_DTNASC
 ElseIf ReadVar() == "M->GB4_SEXO"
  M->GAD_SEXO := M->GB4_SEXO    
  cGbhSexo    := M->GB4_SEXO    
 ElseIf ReadVar() == "M->GB4_REGATE"
  DbSelectArea("GAD")                      
  DbSetOrder(1)
  If DbSeek(xFilial("GAD") + M->GB4_REGATE)
   M->GB4_REGGER := GAD->GAD_REGGER
   M->GB4_NOME   := GAD->GAD_NOME
   M->GB4_CODCRM := GAD->GAD_CODCRM
   M->GB4_NOMMED := Posicione("SRA", 11, XFILIAL("SRA") + M->GB4_CODCRM, "RA_NOME")
   M->GB4_CODCON := GAD->GAD_CODCON
   M->GB4_NOMCON := Posicione("GA9", 1, xFilial("GA9") + M->GB4_CODCON, "GA9_NREDUZ")
  Else
   HS_MsgInf(STR0012, STR0013, STR0006) //"Registro de atendimento invalido"###"Atencao"###"Agenda de Cirurgias"
   DbSelectArea(cAlias)
   Return(.F.)
  EndIf
  DbSelectArea(cAlias)
 EndIf
Return(.T.)

Function HS_A47Vld(nOpcV)
 Local cAlias := Alias(), nRecNo := GB4->(RecNo()), lRet := .T., nOrder := GB4->(IndexOrd())
 Local cSala := "", dData := CToD(""), cHorIni := "", cHorFin := ""
 
 If AllTrim(Str(nOpcV)) $ "3/7"
  If nOpcV == 3     
   cSala   := M->GB4_SALA
   dData   := M->GB4_DATA
   cHorIni := M->GB4_HORINI
   cHorFin := M->GB4_HORFIN
  Else
   cSala   := M->GB4_SLREMA
   dData   := M->GB4_DTREMA
   cHorIni := M->GB4_HIREMA
   cHorFin := M->GB4_HFREMA
  EndIf
  
  DbSelectArea("GB4")
  DbSetOrder(1)
  DbSeek(xFilial("GB4") + cSala + DToS(dData))
  While !Eof() .And. GB4->GB4_SALA == cSala .And. GB4->GB4_DATA == dData
   If (GB4->GB4_STATUS $ "2/3") .Or. ;   // 2-Remarcado 3-Cirurgia Cancelada
      (M->GB4_CODAGD == GB4->GB4_CODAGD .And. (cSala   # GB4->GB4_SALA   .Or. ;
                                               dData   # GB4->GB4_DATA   .Or. ;
                                               cHorIni # GB4->GB4_HORINI .Or. ;
                                               cHorFin # GB4->GB4_HORFIN))
    DbSkip()
    Loop
   EndIf
   
   If (cHorIni >= GB4->GB4_HORINI .And. cHorIni <= GB4->GB4_HORFIN) .Or. ;
      (cHorFin >= GB4->GB4_HORINI .And. cHorFin <= GB4->GB4_HORFIN) .Or. ;
      (cHorIni <  GB4->GB4_HORINI .And. cHorFin >  GB4->GB4_HORFIN)
    lRet := .F.   
    Exit
   EndIf                                        
   
   DbSkip()
  End
 EndIf        
 
 If !lRet                                   
  // "Sala "###", ja esta reservada na data "###" no periodo das "###" as "###"Atencao"###"Agenda de Cirurgias"
  HS_MsgInf(STR0014 + GB4->GB4_SALA + STR0015 + DToC(GB4->GB4_DATA) + STR0016 + GB4->GB4_HORINI + STR0017 + GB4->GB4_HORFIN, STR0013, STR0006)
 EndIf
  
 DbSetOrder(nOrder)
 DbGoTo(nRecNo)                         
 DbSelectArea(cAlias)
Return(lRet)