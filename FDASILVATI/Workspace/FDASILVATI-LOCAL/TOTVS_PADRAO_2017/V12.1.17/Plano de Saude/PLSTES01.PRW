
#include "PLSMGER.CH"
#include "PROTHEUS.CH"
#include "TOPCONN.CH"       	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSTES01   ³ Autor ³ Michele Tatagiba     ³ Data ³ 17.09.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Tela de teste para o valor do procedimento                    ³±±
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
Function PLSTES01()          
    
Local oBtnBaca

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados para a Tabela de Procedimento                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCodInt    := '0024'
PRIVATE cNomInt    := Space(40)
PRIVATE cCodTab    := '001'
PRIVATE cCodPad    := '01'
PRIVATE cCodPro    := Space(16)
PRIVATE cNomPro    := Space(60)
PRIVATE cMes       := Space(02)
PRIVATE cAno       := Space(04)
PRIVATE cCodRDA    := Space(06)
PRIVATE cNomRDA    := Space(40)
PRIVATE cEspec     := Space(03)
PRIVATE cNomEsp    := Space(40)   
PRIVATE cSubEsp    := Space(03)
PRIVATE cCodLoc    := Space(03)
PRIVATE cNomLoc    := Space(40)
PRIVATE nQtd       := 1
PRIVATE dDatPro    := dDataBase            
PRIVATE cCodPla    := Space(04)
PRIVATE cVerPla    := Space(03)
PRIVATE cCodProPri := Space(16)
PRIVATE cPacote    := Space(06)
PRIVATE cCodFil    := Space(03)
PRIVATE cNomFil    := Space(40)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados para o Medicamento                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCodTabPre := Space(06)
PRIVATE cDesTabPre := Space(40)
PRIVATE cCodMed    := Space(05)
PRIVATE cDesCodMed := Space(40)
PRIVATE cCodApr    := Space(04)
PRIVATE cDesCodApr := Space(40)
PRIVATE cCodLab    := Space(03)
PRIVATE cDesCodLab := Space(40)
PRIVATE nQtdMed    := 1
PRIVATE aMedicam   := {}
PRIVATE aDadMED    := {}
PRIVATE aMaterial  := {}
PRIVATE oBrowMed

aadd(aDadMED,{"","","","","","","","",0})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados para o Material                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cTabMat    := Space(03)
PRIVATE cCodMat    := Space(06)
PRIVATE cDesMat    := Space(40)
PRIVATE aDadMAT    := {}
PRIVATE aMaterial  := {}    
PRIVATE nQtdMat    := 1
PRIVATE oBrowMat

aadd(aDadMAT,{"","","",""})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados para a Diaria                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCodDia    := Space(03)
PRIVATE cDesDia    := Space(40)
PRIVATE nQtdDia    := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados para a Taxa                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCodTaxa   := Space(03)
PRIVATE cDesTaxa   := Space(40)
PRIVATE nQtdTaxa   := 1
PRIVATE aDadTaxa   := {}
PRIVATE aTaxas     := {}
PRIVATE oBrowTaxa

aadd(aDadTaxa,{"","",""})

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
DEFINE MSDIALOG oDlg TITLE "Simulacao da Valorizacao de um Procedimento" FROM 009,000 TO 034,070 OF GetWndDefault()

@ 017,003 FOLDER oFolder SIZE 270,169 OF oDlg PIXEL PROMPTS	"Informacoes Gerais","Procedimentos","Materiais","Medicamentos","Diarias","Taxas","Resultado"
         
@ 010,005 SAY oSay PROMPT "Operadora  "           SIZE 100,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,055 MSGET cCodInt                           SIZE 020,010 OF oFolder:aDialogs[1] PIXEL VALID cNomInt := Posicione("BA0",1,xFilial("BA0")+cCodInt,"BA0_NOMINT") F3 "B89"

@ 010,100 SAY oSay PROMPT "Nome Operadora"        SIZE 100,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,160 MSGET cNomInt                           SIZE 100,010 OF oFolder:aDialogs[1] PIXEL WHEN .F.

@ 029,005 SAY oSay PROMPT "Mes   "                SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 028,055 MSGET cMes                              SIZE 020,005 OF oFolder:aDialogs[1] PIXEL
                                       
@ 029,100 SAY oSay PROMPT "Ano   "                SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 028,160 MSGET cAno                              SIZE 020,010 OF oFolder:aDialogs[1] PIXEL

@ 047,005 SAY oSay PROMPT "Codigo RDA  "          SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 046,055 MSGET cCodRDA                           SIZE 020,010 OF oFolder:aDialogs[1] PIXEL VALID cNomRDA := Posicione("BAU",1,xFilial("BAU")+cCodRDA,"BAU_NOME") F3 "BAU"

@ 065,005 SAY oSay PROMPT "Desc. RDA "            SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 064,055 MSGET cNomRda                           SIZE 100,010 OF oFolder:aDialogs[1] PIXEL WHEN .F.

@ 083,005 SAY oSay PROMPT "Cod.Localidade"        SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 082,055 MSGET cCodLoc                           SIZE 020,010 OF oFolder:aDialogs[1] PIXEL VALID cNomLoc := Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC") F3 "BTE"

@ 083,100 SAY oSay PROMPT "Desc.Localidade"       SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 082,160 MSGET cNomLoc                           SIZE 100,010 OF oFolder:aDialogs[1] PIXEL WHEN .F.

@ 101,005 SAY oSay PROMPT "Especialidade  "       SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 100,055 MSGET cEspec                            SIZE 020,010 OF oFolder:aDialogs[1] PIXEL VALID cNomEsp := Posicione("BAQ",1,xFilial("BAQ")+cCodInt+cEspec,"BAQ_DESCRI") F3 "BYJ"

@ 101,100 SAY oSay PROMPT "Desc.Especialidade "   SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 100,160 MSGET cNomEsp                           SIZE 100,010 OF oFolder:aDialogs[1] PIXEL WHEN .F.

@ 119,005 SAY oSay PROMPT "Quantidade  "          SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 118,055 MSGET nQtd                              SIZE 020,010 OF oFolder:aDialogs[1] PIXEL PICTURE "99"

@ 119,100 SAY oSay PROMPT "Data do Evento"        SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 118,160 MSGET dDatPro                           SIZE 050,010 OF oFolder:aDialogs[1] PIXEL PICTURE "@D"

@ 137,005 SAY oSay PROMPT "Cod.Plano     "        SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 136,055 MSGET cCodPla                           SIZE 030,010 OF oFolder:aDialogs[1] PIXEL

@ 137,100 SAY oSay PROMPT "Versao Plano  "        SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 136,160 MSGET cVerPla                           SIZE 030,010 OF oFolder:aDialogs[1] PIXEL

@ 010,005 SAY oSay PROMPT "Cod.Tabela "           SIZE 120,010 OF oFolder:aDialogs[2] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,055 MSGET cCodTab                           SIZE 020,010 OF oFolder:aDialogs[2] PIXEL

@ 010,100 SAY oSay PROMPT "Cod.Tipo Tabela "      SIZE 120,010 OF oFolder:aDialogs[2] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,160 MSGET cCodPad                           SIZE 020,010 OF oFolder:aDialogs[2] PIXEL

@ 029,005 SAY oSay PROMPT "Cod. Procedimento   "  SIZE 220,010 OF oFolder:aDialogs[2] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 028,095 MSGET cCodPro                           SIZE 050,010 OF oFolder:aDialogs[2] PIXEL VALID cNomPro := Posicione("BA8",1,xFilial("BA8")+cCodInt+cCodTab+cCodPad+cCodPro,"BA8_DESCRI") F3 "BTF"

@ 047,005 SAY oSay PROMPT "Desc. Procedimento  "  SIZE 220,010 OF oFolder:aDialogs[2] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 046,095 MSGET cNomPro                           SIZE 100,010 OF oFolder:aDialogs[2] PIXEL WHEN .F.

@ 065,005 SAY oSay PROMPT "Cod. Procedimento Principal "   SIZE 220,010 OF oFolder:aDialogs[2] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 064,095 MSGET cCodProPri                                 SIZE 060,010 OF oFolder:aDialogs[2] PIXEL VALID cPacote := Posicione("BLD",2,xFilial("BLD")+cCodInt+cCodProPri,"BLD_CODPAC")

@ 065,115 SAY oSay PROMPT "Cod. Pacote "          SIZE 220,010 OF oFolder:aDialogs[2] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 064,160 MSGET cPacote                           SIZE 040,010 OF oFolder:aDialogs[2] PIXEL WHEN .F.

@ 083,005 SAY oSay PROMPT "Cod. Filme          "  SIZE 220,010 OF oFolder:aDialogs[2] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 082,055 MSGET cCodFil                           SIZE 020,010 OF oFolder:aDialogs[2] PIXEL VALID cNomFil := Posicione("BP8",1,xFilial("BP8")+cCodInt+cCodFil,"BP8_DESCRI")

@ 083,100 SAY oSay PROMPT "Desc. Filme         "  SIZE 220,010 OF oFolder:aDialogs[2] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 082,160 MSGET cNomFil                           SIZE 100,010 OF oFolder:aDialogs[2] PIXEL WHEN .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Materiais                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
@ 010,005 SAY oSay PROMPT "Tab. Material      "    SIZE 100,010 OF oFolder:aDialogs[3] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,070 MSGET cTabMat                            SIZE 030,010 OF oFolder:aDialogs[3] PIXEL

@ 010,105 SAY oSay PROMPT "Cod. Material      "    SIZE 100,010 OF oFolder:aDialogs[3] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,165 MSGET cCodMat                            SIZE 030,010 OF oFolder:aDialogs[3] PIXEL VALID cDesMat := Posicione("BS6",1,xFilial("BS6")+cCodInt+cCodTab+cCodMat,"BS6_MADESC")

@ 029,005 SAY oSay PROMPT "Desc. Material  "       SIZE 100,010 OF oFolder:aDialogs[3] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 028,070 MSGET cDesMat                            SIZE 080,010 OF oFolder:aDialogs[3] PIXEL WHEN .F.

@ 029,105 SAY oSay PROMPT "Quantidade      "       SIZE 100,010 OF oFolder:aDialogs[3] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 028,165 MSGET nQtdMat                            SIZE 020,010 OF oFolder:aDialogs[3] PIXEL 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Browse de Materiais                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SButton():New(045, 005, 4, {|| PLSINCMAT() },oFolder:aDialogs[3],.T.)
SButton():New(045, 040, 3, {|| PLSEXCMAT() },oFolder:aDialogs[3],.T.)

oBrowMat := TcBrowse():New( 070, 005, 260, 080,,,, oFolder:aDialogs[3],,,,,,,,,,,, .F.,, .T.,, .F., )

oBrowMat:AddColumn(TcColumn():New("Tab. Material",nil,;
         nil,nil,nil,nil,040,.F.,.F.,nil,nil,nil,.F.,nil))
         oBrowMat:ACOLUMNS[1]:BDATA     := { || aDadMAT[oBrowMat:nAt,1] }

oBrowMat:AddColumn(TcColumn():New("Cod. Material",nil,;
         nil,nil,nil,nil,040,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowMat:ACOLUMNS[2]:BDATA     := { || aDadMAT[oBrowMat:nAt,2] }
         
oBrowMat:AddColumn(TcColumn():New("Desc. Material",nil,;
         nil,nil,nil,nil,090,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowMat:ACOLUMNS[3]:BDATA     := { || aDadMAT[oBrowMat:nAt,3] }
         
oBrowMat:AddColumn(TcColumn():New("Quantidade",nil,;
         nil,nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowMat:ACOLUMNS[4]:BDATA     := { || aDadMAT[oBrowMat:nAt,4] }
         
oBrowMat:SetArray(aDadMAT)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Medicamentos                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
@ 010,005 SAY oSay PROMPT "Cod.Tabela de Preco  "  SIZE 100,010 OF oFolder:aDialogs[4] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,070 MSGET cCodTabPre                         SIZE 030,010 OF oFolder:aDialogs[4] PIXEL VALID cDesTabPre := Posicione("BS5",1,xFilial("BS5")+cCodInt+cCodTabPre,"BS5_DESCRI") F3 "BS5"

@ 010,105 SAY oSay PROMPT "Desc. Tab.Preco "       SIZE 100,010 OF oFolder:aDialogs[4] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,165 MSGET cDesTabPre                         SIZE 080,010 OF oFolder:aDialogs[4] PIXEL WHEN .F.

@ 029,005 SAY oSay PROMPT "Cod. Medicamento   "    SIZE 220,010 OF oFolder:aDialogs[4] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 028,070 MSGET cCodMed                            SIZE 030,005 OF oFolder:aDialogs[4] PIXEL VALID cDesCodMed := Posicione("BS3",1,xFilial("BS3")+cCodInt+cCodTabPre+cCodMed,"BS3_MEDESC") F3 "BS3"
                                       
@ 029,105 SAY oSay PROMPT "Desc. Medicamento  "    SIZE 220,010 OF oFolder:aDialogs[4] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 028,165 MSGET cDesCodMed                         SIZE 080,010 OF oFolder:aDialogs[4] PIXEL WHEN .F.

@ 047,005 SAY oSay PROMPT "Cod. Apresentacao  "    SIZE 220,010 OF oFolder:aDialogs[4] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 046,070 MSGET cCodApr                            SIZE 030,005 OF oFolder:aDialogs[4] PIXEL VALID cDesCodApr := Posicione("BS1",1,xFilial("BS1")+cCodInt+cCodTabPre+cCodApr,"BS1_APDESC") F3 "BS1"
                                       
@ 047,105 SAY oSay PROMPT "Desc. Apresentacao "    SIZE 220,010 OF oFolder:aDialogs[4] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 046,165 MSGET cDesCodApr                         SIZE 080,010 OF oFolder:aDialogs[4] PIXEL WHEN .F.

@ 065,005 SAY oSay PROMPT "Cod. Laboratorio   "    SIZE 220,010 OF oFolder:aDialogs[4] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 064,070 MSGET cCodLab                            SIZE 030,005 OF oFolder:aDialogs[4] PIXEL VALID cDesCodLab := Posicione("BS2",1,xFilial("BS2")+cCodInt+cCodTabPre+cCodLab,"BS2_LADESC") F3 "BS2"
                                                                                                                                                                         
@ 065,105 SAY oSay PROMPT "Desc. Laboratorio  "    SIZE 220,010 OF oFolder:aDialogs[4] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 064,165 MSGET cDesCodLab                         SIZE 080,010 OF oFolder:aDialogs[4] PIXEL WHEN .F.

@ 083,005 SAY oSay PROMPT "Quantidade      "       SIZE 100,010 OF oFolder:aDialogs[4] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 082,070 MSGET nQtdMed                            SIZE 020,010 OF oFolder:aDialogs[4] PIXEL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Browse de Medicamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SButton():New(078, 105, 4, {|| PLSINCMED() },oFolder:aDialogs[4],.T.)
SButton():New(078, 140, 3, {|| PLSEXCMED() },oFolder:aDialogs[4],.T.)

oBrowMed := TcBrowse():New( 095, 005, 260, 050,,,, oFolder:aDialogs[4],,,,,,,,,,,, .F.,, .T.,, .F., )

oBrowMed:AddColumn(TcColumn():New("Tab. Preco",nil,;
         nil,nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowMed:ACOLUMNS[1]:BDATA     := { || aDadMED[oBrowMed:nAt,1] }
         
oBrowMed:AddColumn(TcColumn():New("Desc. Tabela Preco",nil,;
         nil,nil,nil,nil,060,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowMed:ACOLUMNS[2]:BDATA     := { || aDadMED[oBrowMed:nAt,2] }
         
oBrowMed:AddColumn(TcColumn():New("Cod. Medic.",nil,;
         nil,nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowMed:ACOLUMNS[3]:BDATA     := { || aDadMED[oBrowMed:nAt,3] }
         
oBrowMed:AddColumn(TcColumn():New("Desc. Medicamento",nil,;
         nil,nil,nil,nil,060,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowMed:ACOLUMNS[4]:BDATA     := { || aDadMED[oBrowMed:nAt,4] } 
         
oBrowMed:AddColumn(TcColumn():New("Cod. Apres.",nil,;
         nil,nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowMed:ACOLUMNS[5]:BDATA     := { || aDadMED[oBrowMed:nAt,5] }
         
oBrowMed:AddColumn(TcColumn():New("Desc. Apresentacao",nil,;
         nil,nil,nil,nil,060,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowMed:ACOLUMNS[6]:BDATA     := { || aDadMED[oBrowMed:nAt,6] }
         
oBrowMed:AddColumn(TcColumn():New("Cod. Labor.",nil,;
         nil,nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowMed:ACOLUMNS[7]:BDATA     := { || aDadMED[oBrowMed:nAt,7] }
         
oBrowMed:AddColumn(TcColumn():New("Desc. Laboratorio",nil,;
         nil,nil,nil,nil,060,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowMed:ACOLUMNS[8]:BDATA     := { || aDadMED[oBrowMed:nAt,8] } 
         
oBrowMed:AddColumn(TcColumn():New("Quantidade",nil,;
         nil,nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowMed:ACOLUMNS[9]:BDATA     := { || aDadMED[oBrowMed:nAt,9] } 
         
oBrowMed:SetArray(aDadMED)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta campos de diarias                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 010,005 SAY oSay PROMPT "Cod.Diaria "           SIZE 100,010 OF oFolder:aDialogs[5] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,055 MSGET cCodDia                           SIZE 020,010 OF oFolder:aDialogs[5] PIXEL VALID cDesDia := Posicione("BP9",1,xFilial("BP9")+cCodInt+cCodDia,"BP9_DESCRI") F3 "BP9"

@ 010,100 SAY oSay PROMPT "Desc. Diaria     "     SIZE 100,010 OF oFolder:aDialogs[5] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,160 MSGET cDesDia                           SIZE 100,010 OF oFolder:aDialogs[5] PIXEL WHEN .F.

@ 029,005 SAY oSay PROMPT "Quantidade "           SIZE 220,010 OF oFolder:aDialogs[5] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 028,055 MSGET nQtdDia                           SIZE 020,005 OF oFolder:aDialogs[5] PIXEL PICTURE "99"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta campos de Taxas                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 010,005 SAY oSay PROMPT "Cod. Taxa  "           SIZE 100,010 OF oFolder:aDialogs[6] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,055 MSGET cCodTaxa                          SIZE 020,010 OF oFolder:aDialogs[6] PIXEL VALID cDesTaxa := Posicione("BLP",1,xFilial("BLP")+cCodInt+cCodTaxa,"BLP_DESTAX") F3 "BP7"

@ 010,100 SAY oSay PROMPT "Desc. Taxa    "        SIZE 100,010 OF oFolder:aDialogs[6] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 009,160 MSGET cDesTaxa                          SIZE 100,010 OF oFolder:aDialogs[6] PIXEL WHEN .F.

@ 029,005 SAY oSay PROMPT "Quantidade "           SIZE 220,010 OF oFolder:aDialogs[6] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 028,055 MSGET nQtdTaxa                          SIZE 020,005 OF oFolder:aDialogs[6] PIXEL PICTURE "99"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Browse de Medicamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SButton():New(045, 005, 4, {|| PLSINCTAX() },oFolder:aDialogs[6],.T.)
SButton():New(045, 040, 3, {|| PLSEXCTAX() },oFolder:aDialogs[6],.T.)

oBrowTaxa := TcBrowse():New( 070, 005, 260, 080,,,, oFolder:aDialogs[6],,,,,,,,,,,, .F.,, .T.,, .F., )

oBrowTaxa:AddColumn(TcColumn():New("Cod. Taxa",nil,;
         nil,nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowTaxa:ACOLUMNS[1]:BDATA     := { || aDadTaxa[oBrowTaxa:nAt,1] }
         
oBrowTaxa:AddColumn(TcColumn():New("Desc. Taxa",nil,;
         nil,nil,nil,nil,080,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowTaxa:ACOLUMNS[2]:BDATA     := { || aDadTaxa[oBrowTaxa:nAt,2] }
         
oBrowTaxa:AddColumn(TcColumn():New("Quantidade",nil,;
         nil,nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowTaxa:ACOLUMNS[3]:BDATA     := { || aDadTaxa[oBrowTaxa:nAt,3] }
         
oBrowTaxa:SetArray(aDadTaxa)

aadd(aButtons,{"RECALC",{|| PLSTESCAL() },"Calcular o Valor do Procedimento - <F6>"})
SetKey(VK_F6,{|| PLSTESCAL() })

ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval({|| EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},.F.,aButtons) })

Return


Function PLSTESCAL()

LOCAL aCalcEve := {}
LOCAL nInd     := 1
LOCAL nVlrTot  := 0
LOCAL oBrowRes
LOCAL aDadRes  := {}
LOCAL nCont

aadd(aDadRes,{"","",.T.,"",0,"",0})

aCalcEve := PLSCALCEVE(cCodTab,cCodPad,cCodPro,cCodPla,cVerPla,cMes,cAno,cCodInt,cCodRDA,cEspec,cSubEsp,cCodLoc,cCodFil,nQtd,dDatPro,aMedicam,aMaterial,aTaxas,nQtdDia,cCodDia,cPacote)

If Len(aCalcEve) <> 0
   aDadRes := {}
Endif
           
For nInd := 1 To Len(aCalcEve[1])
    nCont := 1
    For nCont := 1 To Len(aCalcEve[1,nInd,5])
        aadd(aDadRes,{aCalcEve[1,nInd,1], aCalcEve[1,nInd,2], aCalcEve[1,nInd,3],;
                       aCalcEve[1,nInd,4], aCalcEve[1,nInd,5,nCont,1], aCalcEve[1,nInd,5,nCont,2],;
                       Posicione("SX2",1,aCalcEve[1,nInd,5,nCont,2],"X2_NOME"),;
                       aCalcEve[1,nInd,5,nCont,3] })
        nVlrTot += aCalcEve[1,nInd,5,nCont,1]
    Next
Next
                                                                                      
oBrowRes := TcBrowse():New( 005, 005, 260, 120,,,, oFolder:aDialogs[7],,,,,,,,,,,, .F.,, .T.,, .F., )

oBrowRes:AddColumn(TcColumn():New("Uni.Med. de Valor",nil,;
         nil,nil,nil,nil,055,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowRes:ACOLUMNS[1]:BDATA     := { || aDadRes[oBrowRes:nAt,1] }
oBrowRes:AddColumn(TcColumn():New("Un.Medida",nil,;
         nil,nil,nil,nil,040,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowRes:ACOLUMNS[2]:BDATA     := { || aDadRes[oBrowRes:nAt,2] }
oBrowRes:AddColumn(TcColumn():New("Houve Erro?",nil,;
         nil,nil,nil,nil,040,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowRes:ACOLUMNS[3]:BDATA     := { || aDadRes[oBrowRes:nAt,3] }
oBrowRes:AddColumn(TcColumn():New("Mensagem",nil,;
         nil,nil,nil,nil,090,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowRes:ACOLUMNS[4]:BDATA     := { || aDadRes[oBrowRes:nAt,4] }
oBrowRes:AddColumn(TcColumn():New("Valor",nil,;
         nil,nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowRes:ACOLUMNS[5]:BDATA     := { || Transform(aDadRes[oBrowRes:nAt,5],"@E 99,999,999.99") }
oBrowRes:AddColumn(TcColumn():New("Alias",nil,;
         nil,nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowRes:ACOLUMNS[6]:BDATA     := { || aDadRes[oBrowRes:nAt,6] }         
oBrowRes:AddColumn(TcColumn():New("Desc.Alias",nil,;
         nil,nil,nil,nil,100,.F.,.F.,nil,nil,nil,.F.,nil))
         oBrowRes:ACOLUMNS[7]:BDATA     := { || aDadRes[oBrowRes:nAt,7] }
oBrowRes:AddColumn(TcColumn():New("N. do Auxiliar",nil,;
         nil,nil,nil,nil,040,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowRes:ACOLUMNS[8]:BDATA     := { || aDadRes[oBrowRes:nAt,8] }

oBrowRes:SetArray(aDadRes)
oBrowRes:Refresh() 
oBrowRes:SetFocus()

@ 135,005 SAY oSay PROMPT "Valor Total:    "        SIZE 220,010 OF oFolder:aDialogs[7] PIXEL FONT oFontTit COLOR CLR_HBLUE
@ 135,055 MSGET nVlrTot                             SIZE 050,005 OF oFolder:aDialogs[7] PIXEL PICTURE "@E 99,999,999.99" When .F.

Return



Static Function PLSINCMED()

If Empty(cCodTabPre) .Or. Empty(cCodMed) .Or. Empty(cCodApr) .Or. Empty(cCodLab)
   MsgInfo("Alguns campos nao foram preenchidos.")
   Return
Endif

If aScan(aDadMED,{|x| x[1] == cCodTabPre .And. x[3] == cCodMed .And. x[5] == cCodApr .And. x[7] == cCodLab}) <> 0
   MsgInfo("Esse registro ja existe.")
   Return
Endif

If Empty(aDadMED[1,1])
   aDadMED[1,1] := cCodTabPre
   aDadMED[1,2] := cDesTabPre
   aDadMED[1,3] := cCodMed
   aDadMED[1,4] := cDesCodMed
   aDadMED[1,5] := cCodApr
   aDadMED[1,6] := cDesCodApr
   aDadMED[1,7] := cCodLab
   aDadMED[1,8] := cDesCodLab
   aDadMED[1,9] := nQtdMed
Else
   aadd(aDadMED,{cCodTabPre,cDesTabPre,cCodMed,cDesCodMed,cCodApr,cDesCodApr,cCodLab,cDesCodLab,nQtdMed})
Endif

aadd(aMedicam,{cCodTabPre,cCodMed,cCodApr,cCodLab,nQtdMed})
       
oBrowMed:SetArray(aDadMED)
oBrowMed:Refresh()
oBrowMed:SetFocus()
         
cCodTabPre := Space(06)
cDesTabPre := Space(40)
cCodMed    := Space(05)
cDesCodMed := Space(40)
cCodApr    := Space(04)
cDesCodApr := Space(40)
cCodLab    := Space(03)
cDesSeqLab := Space(40)
nQtdMed    := 1

Return


Static Function PLSEXCMED()
    
LOCAL aCopia  := aClone(aDadMED)
LOCAL nLin    := oBrowMed:nAt
LOCAL nQtdLin := Len(aDadMED)
LOCAL nInd    := 1

If aDadMED[1,1] == ""
   Return
Endif

aDadMED := {}
For nInd := 1 To Len(aCopia)
    If nLin <> nInd
       aadd(aDadMED,aCopia[nInd])
    Endif
Next                

aCopia := {}
aCopia := aClone(aMedicam)

aMedicam := {}
For nInd := 1 To Len(aCopia)
    If nLin <> nInd
       aadd(aMedicam,aCopia[nInd])
    Endif
Next
                
If nLin == 1        
   oBrowMed:nAt := 1
   If Len(aDadMED) == 0
      aadd(aDadMED,{"","","","","","","","",0})
   Endif
Else
   oBrowMed:nAt := nLin - 1
Endif

oBrowMed:SetArray(aDadMED)
oBrowMed:Refresh()
oBrowMed:SetFocus()

Return



Static Function PLSINCMAT()

If Empty(cCodMat) .Or. Empty(nQtdMat)
   MsgInfo("Alguns campos nao foram preenchidos.")
   Return
Endif

If aScan(aDadMAT,{|x| x[1] == cCodMat}) <> 0
   MsgInfo("Esse registro ja existe.")
   Return
Endif

If Empty(aDadMAT[1,1])
   aDadMAT[1,1] := cTabMat
   aDadMAT[1,2] := cCodMat
   aDadMAT[1,3] := cDesMat
   aDadMAT[1,4] := nQtdMat
Else
   aadd(aDadMAT,{cTabMat,cCodMat,cDesMat,nQtdMat})
Endif

aadd(aMaterial,{cTabMat,cCodMat,nQtdMat})
       
oBrowMat:SetArray(aDadMAT)
oBrowMat:Refresh()
oBrowMat:SetFocus()
                       
cTabMat    := Space(03)
cCodMat    := Space(06)
cDesMat    := Space(40)
nQtdMat    := 1

Return


Static Function PLSEXCMAT()
    
LOCAL aCopia  := aClone(aDadMAT)
LOCAL nLin    := oBrowMat:nAt
LOCAL nQtdLin := Len(aDadMAT)
LOCAL nInd    := 1

If aDadMAT[1,1] == ""
   Return
Endif

aDadMAT := {}
For nInd := 1 To Len(aCopia)
    If nLin <> nInd
       aadd(aDadMAT,aCopia[nInd])
    Endif
Next                

aCopia := {}
aCopia := aClone(aMaterial)

aMaterial := {}
For nInd := 1 To Len(aCopia)
    If nLin <> nInd
       aadd(aMaterial,aCopia[nInd])
    Endif
Next
                
If nLin == 1        
   oBrowMat:nAt := 1
   If Len(aDadMAT) == 0
      aadd(aDadMAT,{"","","",""})
   Endif
Else
   oBrowMat:nAt := nLin - 1
Endif

oBrowMat:SetArray(aDadMAT)
oBrowMat:Refresh()
oBrowMat:SetFocus()

Return


Static Function PLSINCTAX()

If Empty(cCodTaxa) .Or. Empty(nQtdTaxa)
   MsgInfo("Alguns campos nao foram preenchidos.")
   Return
Endif

If aScan(aDadTaxa,{|x| x[1] == cCodTaxa}) <> 0
   MsgInfo("Esse registro ja existe.")
   Return
Endif

If Empty(aDadTaxa[1,1])
   aDadTaxa[1,1] := cCodTaxa
   aDadTaxa[1,2] := cDesTaxa
   aDadTaxa[1,3] := nQtdTaxa
Else
   aadd(aDadTaxa,{cCodTaxa,cDesTaxa,nQtdTaxa})
Endif

aadd(aTaxas,{cCodTaxa,nQtdTaxa})
       
oBrowTaxa:SetArray(aDadTaxa)
oBrowTaxa:Refresh()
oBrowTaxa:SetFocus()
         
cCodTaxa    := Space(03)
cDesTaxa    := Space(40)
nQtdTaxa    := 1

Return

Static Function PLSEXCTAX()
    
LOCAL aCopia  := aClone(aDadTaxa)
LOCAL nLin    := oBrowTaxa:nAt
LOCAL nQtdLin := Len(aDadTaxa)
LOCAL nInd    := 1 

If aDadTaxa[1,1] == ""
   Return
Endif

aDadTaxa := {}
For nInd := 1 To Len(aCopia)
    If nLin <> nInd
       aadd(aDadTaxa,aCopia[nInd])
    Endif
Next                

aCopia := {}
aCopia := aClone(aTaxas)

aTaxas := {}
For nInd := 1 To Len(aCopia)
    If nLin <> nInd
       aadd(aTaxas,aCopia[nInd])
    Endif
Next
                
If nLin == 1
   oBrowTaxa:nAt := 1
   If Len(aDadTaxa) == 0
      aadd(aDadTaxa,{"","",""})
   Endif
Else
   oBrowTaxa:nAt := nLin - 1
Endif

oBrowTaxa:SetArray(aDadTaxa)
oBrowTaxa:Refresh()
oBrowTaxa:SetFocus()

Return


Function PLSTESFil(cCodInt,cCodEsp)
DEFAULT cCodEsp := BAQ->(BAQ_CODINT+BAQ_CODESP)
        
BBF->(DBSetOrder(1))
lRet := BBF->(DBSeek(xFilial("BBF")+cCodRDA+cCodInt+cCodEsp))


Return(lRet)
