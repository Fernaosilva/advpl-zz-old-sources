#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM08  º Autor ³ José Orfeu         º Data ³  23/04/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atendimento de Prescricao Eletronica                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHM08()
 Local cFiltro := ""
 Local cIDMaq  := HS_NUMID(2, "C:\") // Retorna o Numero de Serie do Volume do Drive C
 Local cCCuInt := HS_RetCCM(cIdMaq) // Retorna o Centro de Custo que a Maquina esta localizada 
 Local aCores  := {{"GAV->GAV_TIPO=='3'",'BR_VERDE'   }, ;	   
                   {"GAV->GAV_TIPO=='2'",'BR_AMARELO' }, ;	
                   {"GAV->GAV_TIPO=='1'",'BR_AZUL'    }, ;
                   {"GAV->GAV_TIPO=='4'",'BR_VERMELHO'}, ;
                   {"GAV->GAV_TIPO=='0'",'BR_CINZA'   }}
                      
 Private cCadastro := "Atendimento de Prescricao Eletronica"
 Private aMemos    := {{"GBQ_OBSMEM", "GBQ_OBSERV"}}
 Private aRotina   := {{OemtoAnsi("Pesquisar" ), "axPesqui" , 0, 1   }, ;
                       {OemToAnsi("Visualizar"), 'HS_M08(2)', 0, 2   }, ;
                       {OemToAnsi("Atender"   ), 'HS_M08(4)', 0, 4, 2}, ;
                       {OemToAnsi("Imprimir"  ), 'HS_ImpPE()', 0, 5, 1}}
                     
 DbSelectArea("GAV")
 DbSetOrder(1)      
 cFiltro := "GAV->GAV_REGATE # 'DESATI' .And. GAV->GAV_REGATE # '" + Replicate("Z", Len(GAV->GAV_REGATE)) + "' .And. "

 If !Empty(AllTrim(cCCUInt))
  cFiltro  += "!EMPTY(GAV->GAV_REGATE) .AND. GAV_CODCCU $ '" + cCCuInt + "'"
 Else
  cFiltro  += "!EMPTY(GAV->GAV_REGATE)"
 EndIf 
                                                      
 HS_AtvFilt("GAV", cFiltro)

 mBrowse(006, 001, 022, 075, "GAV",,,,,, aCores)
 
 HS_DtvFilt("GAV")
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ HS_M08 ³ Autor ³ José Orfeu           ³ Data ³ 23/04/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de Tratamento Do Atendimento da Prescricao Eletronica±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_M08(nOpc)
 Local nOpcA := 0, oDlg
 Private aTela := {}, aGets := {}, aHeader := {}, aCols := {}, nUsado := 0
 Private cRegAte := "", oGDGbq
 Private nGbq_OriMMP := 0, nGbq_CodTes := 0, nGbq_CodMMP := 0
 Private nGbq_DesMMP := 0, nGbq_DatPre := 0
 Private cGbq_OriMMP := "0", M->GAI_ALMORI := "", M->GAI_REQUIS := "1", M->GAJ_CODTES := ""
  
 cRegAte := GAV->GAV_REGATE
 
 DbSelectArea("GBQ")
          
 HS_BDados("GBQ", @aHeader, @aCols, @nUsado, 1, GAV->GAV_REGATE, "'" + GAV->GAV_REGATE + "' == GBQ->GBQ_REGATE")
 
 DbSelectArea("GAD")
 DbSetOrder(1)
 DbSeek(xFilial("GAD") + cRegAte)
 
 DbSelectArea("GBQ")
 
 nGbq_OriMMP := aScan(aHeader, {| aVet | aVet[2] == "GBQ_ORIMMP"})
 nGbq_DatPre := aScan(aHeader, {| aVet | aVet[2] == "GBQ_DATPRE"})
 nGbq_CodTes := aScan(aHeader, {| aVet | aVet[2] == "GBQ_CODTES"})
 nGbq_CodMMP := aScan(aHeader, {| aVet | aVet[2] == "GBQ_CODMMP"})
 nGbq_DesMMP := aScan(aHeader, {| aVet | aVet[2] == "GBQ_DESMMP"})
 nGbq_Observ := aScan(aHeader, {| aVet | aVet[2] == "GBQ_OBSERV"})

 nOpcA := 0
 DEFINE MSDIALOG oDlg TITLE cCadastro From 009, 000 To 038, 080	Of oMainWnd
  EnChoice("GAI", RecNo(), 2,,,,,{014, 001, 108, 315},, 2,,,, oDlg,, .F.)
  oGDGbq := MsGetDados():New(108, 001, 218, 315, 3,,, "", .T.,,,,,)
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| nOpcA := 1, IIf(oGDGbq:TudoOk(), oDlg:End(), nOpcA := 0)}, ;
                                                           {|| nOpcA := 0, oDlg:End()})
                                                                
 If nOpcA == 1 .And. nOpc # 2
  GrvHsM08()
 EndIf
Return(Nil)

Static Function GrvHsM08()
 Local nCol := 0, lAchou := .F., nCHead := 0, cCampo := ""

 For nCol := 1 to len(aCols)
  DbSelectArea("GBQ")
  lAchou := DbSeek(xFilial("GBQ") + cRegAte + Dtos(aCols[nCol, nGbq_DatPre]) + aCols[nCol, nGbq_OriMMP] + aCols[nCol, nGbq_CodMMP])
  If aCols[nCol, Len(aCols[nCol])] .And. lAchou // exclusao
   RecLock("GBQ", .F., .T.)
   Dbdelete()
   MsUnlock()
   WriteSx2("GBQ")
  Else
   If !aCols[nCol, len(aCols[nCol])]
    RecLock("GBQ", !lAchou)
    For nCHead := 1 To Len(aHeader)
     cCampo := "M->" + aHeader[nCHead, 2]
     &(cCampo) := aCols[nCol, nCHead]
    Next
     
    HS_GRVCPO("GBQ")   
    MsUnLock()
                     
    RecLock("GBQ", .F.)
     GBQ->GBQ_FILIAL := xFilial("GBQ")
     GBQ->GBQ_REGATE := cRegAte
     GBQ->GBQ_CODCRM := cCrmPre
     GBQ->GBQ_NOMMED := Posicione("SRA", 11, xFilial("SRA") + PadR(AllTrim(cCrmPre), Len(SRA->RA_CODIGO)), "RA_NOME")
     GBQ->GBQ_LOGARQ := HS_LogArq()
    MsUnlock()                  
   Endif 
  Endif
 Next   
Return(.T.)