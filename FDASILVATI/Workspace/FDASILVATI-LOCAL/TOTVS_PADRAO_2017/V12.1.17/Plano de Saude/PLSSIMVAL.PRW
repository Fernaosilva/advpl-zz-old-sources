
#include "PLSMGER.CH"
#include "PROTHEUS.CH"
#include "TOPCONN.CH"       	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSSIMVAL  ³ Autor ³ Michele Tatagiba     ³ Data ³ 24.11.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Simulacao de um valor do procedimento                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus 7.10                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSSIMVAL()
    
LOCAL oBtnBaca
LOCAL oRegAtd
LOCAL aRegAtd := {"1-Internacao","2-Ambulatorial"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados para a Tabela de Procedimento                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCodInt    := PLSINTPAD(RETCODUSR())
PRIVATE cNomInt    := Space(40)
PRIVATE cCodPro    := Space(16)
PRIVATE cNomPro    := Space(60)
PRIVATE cCodRDA    := Space(06)
PRIVATE cNomRDA    := Space(40)
PRIVATE cEspec     := Space(03)
PRIVATE cNomEsp    := Space(40)   
PRIVATE cSubEsp    := Space(03)
PRIVATE cCodLoc    := Space(03)
PRIVATE cNomLoc    := Space(40)
PRIVATE cUsuario   := Space(16)
PRIVATE cNomUsr    := Space(40)
PRIVATE cRegAtd    := Space(01)
PRIVATE cCodTab    := Space(03)
PRIVATE cCodPad    := Space(02)
PRIVATE aRetTab    := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define fontes utilizadas somente nesta funcao...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oFontNum
PRIVATE oFontAutor                                    
PRIVATE oFontTit

DEFINE FONT oFontNum NAME "Arial" SIZE 000,-016 BOLD
DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-019 BOLD
DEFINE FONT oFontTit NAME "Arial" SIZE 000,-011 BOLD
   
PRIVATE oDlg
PRIVATE oSay           
PRIVATE oFolder          
PRIVATE aButtons := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra Resumo da Autorizacao...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE "Orcamento do Procedimento" FROM 009,000 TO 038,074 OF GetWndDefault()

@ 017,003 FOLDER oFolder SIZE 289,197 OF oDlg PIXEL PROMPTS	"Orcamento do Procedimento"
         
@ 010,005 SAY oSay PROMPT "Operadora  "           SIZE 100,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,065 MSGET cCodInt                           SIZE 020,010 OF oFolder:aDialogs[1] PIXEL VALID cNomInt := Posicione("BA0",1,xFilial("BA0")+cCodInt,"BA0_NOMINT") F3 "B89"

@ 010,130 SAY oSay PROMPT "Nome Operadora"        SIZE 100,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,190 MSGET cNomInt                           SIZE 090,010 OF oFolder:aDialogs[1] PIXEL WHEN .F.

@ 028,005 SAY oSay PROMPT "Matricula   "          SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 027,065 MSGET cUsuario                          SIZE 065,010 OF oFolder:aDialogs[1] PIXEL VALID cNomUsr := Posicione("BA1",2,xFilial("BA1")+cUsuario,"BA1_NOMUSR") F3 "BTS" PICTURE "@R !!!!.!!!!.!!!!!!-!!"

@ 028,130 SAY oSay PROMPT "Nome do Usuario"       SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 027,190 MSGET cNomUsr                           SIZE 090,010 OF oFolder:aDialogs[1] PIXEL WHEN .F.

@ 046,005 SAY oSay PROMPT "Cod. Procedimento   "  SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 045,065 MSGET cCodPro                           SIZE 050,010 OF oFolder:aDialogs[1] PIXEL VALID cNomPro := Posicione("BR8",3,xFilial("BR8")+cCodPro,"BR8_DESCRI") F3 "BTF"

@ 046,130 SAY oSay PROMPT "Desc. Procedimento  "  SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 045,190 MSGET cNomPro                           SIZE 090,010 OF oFolder:aDialogs[1] PIXEL WHEN .F.

@ 064,005 SAY oSay PROMPT "Regime de Atendimento"    SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 063,075 COMBOBOX oRegAtd Var cRegAtd ITEMS aRegAtd SIZE 070,010 OF oFolder:aDialogs[1] PIXEL COLOR CLR_HBLUE

@ 082,005 SAY oSay PROMPT "Codigo RDA  "          SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 082,065 MSGET cCodRDA                           SIZE 020,010 OF oFolder:aDialogs[1] PIXEL VALID cNomRDA := Posicione("BAU",1,xFilial("BAU")+cCodRDA,"BAU_NOME") F3 "BAU"

@ 082,130 SAY oSay PROMPT "Desc. RDA "            SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 082,190 MSGET cNomRda                           SIZE 090,010 OF oFolder:aDialogs[1] PIXEL WHEN .F.

@ 100,005 SAY oSay PROMPT "Cod.Localidade"        SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 099,065 MSGET cCodLoc                           SIZE 020,010 OF oFolder:aDialogs[1] PIXEL VALID cNomLoc := Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC") F3 "BTE"

@ 100,130 SAY oSay PROMPT "Desc.Localidade"       SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 099,190 MSGET cNomLoc                           SIZE 090,010 OF oFolder:aDialogs[1] PIXEL WHEN .F.

@ 118,005 SAY oSay PROMPT "Especialidade  "       SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 117,065 MSGET cEspec                            SIZE 020,010 OF oFolder:aDialogs[1] PIXEL VALID cNomEsp := Posicione("BAQ",1,xFilial("BAQ")+cCodInt+cEspec,"BAQ_DESCRI") F3 "BYJ"

@ 118,130 SAY oSay PROMPT "Desc.Especialidade "   SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 117,190 MSGET cNomEsp                           SIZE 090,010 OF oFolder:aDialogs[1] PIXEL WHEN .F.

aadd(aButtons,{"RECALC",{|| PLSSIMCAL() },"Calcular o Valor do Procedimento - <F6>"})
SetKey(VK_F6,{|| PLSSIMCAL() })

ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval({|| EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},.F.,aButtons) })

Return


Static Function PLSSIMCAL()

LOCAL aCalcEve := {}
LOCAL aCalcPF  := {}
LOCAL nInd     := 1
LOCAL nVlrTot  := 0
LOCAL nVlrPF   := 0
LOCAL nVlrBPF  := 0
LOCAL cCodPla  := ""
LOCAL cVerPla  := ""
LOCAL cCodPad  := ""
LOCAL lOk      := .T.
LOCAL cMsg     := ""
          
If !Empty(cUsuario)
   BA3->(DBSetOrder(1))
   If BA3->(DBSeek(xFilial("BA3")+Subs(cUsuario,1,14)))
      cCodPla := BA3->BA3_CODPLA
      cVerPla := BA3->BA3_VERSAO
   Else
      MsgInfo("Matricula nao encontrada.")
      Return
   Endif
Endif

BR8->(DBSetOrder(3))
If BR8->(DBSeek(xFilial("BR8")+cCodPro))
   cCodPad := BR8->BR8_CODPAD
Else     
   MsgInfo("Procedimento nao encontrado.")
   Return
Endif

aCalcEve := PLSCALCEVE("",cCodPad,cCodPro,cCodPla,cVerPla,Str(Month(dDataBase),2),Str(Year(dDataBase),4),cCodInt,cCodRDA,cEspec,"",cCodLoc,"",1,dDataBase,{},{},{},0,"","")

If Len(aCalcEve) <> 0
   While nInd <= Len(aCalcEve[1]) .And. lOk
       If ! Empty(aCalcEve[1,nInd,4])
          lOk  := .F.
          cMsg := aCalcEve[1,nInd,4]
       Endif
       nInd ++
   Enddo
   
   If lOk
      nVlrTot := aCalcEve[2]
   
      aCalcPF := PLSCALCCOP(cCodTab,cCodPad,cCodPro,cCodPla,cVerPla,Str(Month(dDataBase),2),Str(Year(dDataBase),4),cCodInt,cCodRDA,cEspec,"",cCodLoc,"",1,dDataBase,{},{},{},0,"","",.F.,cUsuario,cRegAtd,nVlrTot)
     
      If aCalcPF[1]
         If aCalcPF[4] == "2"
            nVlrBPF := nVlrTot 
         Else
            nVlrBPF := aCalcPF[6]
         Endif                  
          
         If     aCalcPF[5] > 0
                nVlrPF  := ((nVlrTot*aCalcPF[5])/100)
         ElseIf aCalcPF[6] > 0                                
                nVlrPF  := aCalcPF[6]
         Endif
                 
         If aCalcPF[7] > 0
            nVlrPF := ((nVlrPF*aCalcPF[7])/100)+nVlrPF
         Endif                      
          
         If nVlrPF == 0
            nVlrBPF := 0
         Endif   
      Endif
   Else
      MsgInfo(cMsg)
   Endif
Endif

@ 140,005 SAY oSay PROMPT "Valor Total Procedimento     "        SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HRED
@ 139,105 MSGET nVlrTot                                          SIZE 050,005 OF oFolder:aDialogs[1] PIXEL PICTURE "@E 99,999,999.99" When .F.

@ 155,005 SAY oSay PROMPT "Valor Base Participacao Financeira"   SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HRED
@ 154,105 MSGET nVlrBPF                                          SIZE 050,005 OF oFolder:aDialogs[1] PIXEL PICTURE "@E 99,999,999.99" When .F.

@ 170,005 SAY oSay PROMPT "Valor Participacao Financeira     "   SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HRED
@ 169,105 MSGET nVlrPF                                           SIZE 050,005 OF oFolder:aDialogs[1] PIXEL PICTURE "@E 99,999,999.99" When .F.

oSay:Refresh()

Return

Static Function PLSRETPAD()
BR8->(DBSetOrder(1))
If BR8->(DBSeek(xFilial("BR8")+cCodPro))
   cCodPad := BR8->BR8_CODPAD
Endif

Return
