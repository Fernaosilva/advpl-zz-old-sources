#INCLUDE "MNTR835.ch"
#Include "Protheus.ch"  

#DEFINE _nVERSAO 03 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTR835  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³ 11/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de OS Liberadas em Aberto                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MNTR835()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTR835() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guarda conteudo e declara variaveis padroes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

Local oReport
Local aArea := GetArea()
Private cARQ1, aVETINR := {}
Private cF3CTTSI3 := If(CtbInUse(), "CTT", "SI3")
Private nSizeSI3 := If((TAMSX3("I3_CUSTO")[1]) < 1,9,(TAMSX3("I3_CUSTO")[1]))   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // De  Centro de Custo                          ³
//³ mv_par02     // Ate Centro de Custo                          ³
//³ mv_par03     // De  Centro de Trab.                          ³
//³ mv_par04     // Ate Centro de Trab.                          ³
//³ mv_par05     // De  Familia de Bens                          ³
//³ mv_par06     // Ate Familia de Bens                          ³
//³ mv_par07     // De  Bem                                      ³
//³ mv_par08     // Ate Bem                                      ³
//³ mv_par09     // De  Servico                                  ³
//³ mv_par10     // Ate Servico                                  ³
//³ mv_par11     // De  Dt.Man.Pr.I.                             ³
//³ mv_par12     // Ate Dt.Man.Pr.F.                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

 
dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek("MNT83R    "+"01")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT83R    "
   SX1->X1_ORDEM   := "01"
   SX1->X1_PERGUNT := "De  Centro de Custo ?"
   SX1->X1_PERSPA  := "De Centro de costo?"
   SX1->X1_PERENG  :=  "From cost center?    "
   SX1->X1_VARIAVL := "MV_CH1"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 9
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(empty(mv_par01),.t.,ExistCpo('SI3',mv_par01))"
   SX1->X1_VAR01   := "MV_PAR01"
   SX1->X1_F3      := "CTT"  
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01   := ""
   SX1->X1_GRPSXG  := "004"
   SX1->(MsUnLock())
EndIf

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek("MNT83R    "+"02")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT83R    "
   SX1->X1_ORDEM   := "02"
   SX1->X1_PERGUNT := "Ate Centro de Custo ?"
   SX1->X1_PERSPA  := "¿A Centro de Costo ?"
   SX1->X1_PERENG  := "To cost center?      "
   SX1->X1_VARIAVL := "MV_CH2"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 9
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(atecodigo('SI3',mv_par01,mv_par02,9),.t.,.f.)"
   SX1->X1_VAR01   := "MV_PAR02"
   SX1->X1_F3      := "CTT"
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01   := "ZZZZZZZZZ"
   SX1->X1_GRPSXG  := "004"
   SX1->(MsUnLock())
EndIf

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek("MNT83R    "+"03")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT83R    "
   SX1->X1_ORDEM   := "03"
   SX1->X1_PERGUNT := "De  Centro de Trab. ?"
   SX1->X1_PERSPA  := "¿De  Centro de Trab. ?"
   SX1->X1_PERENG  := "From work center?    "
   SX1->X1_VARIAVL := "MV_CH3"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 6
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(empty(mv_par03),.t.,ExistCpo('SHB',mv_par03))"
   SX1->X1_VAR01   := "MV_PAR03"
   SX1->X1_F3      := "SHB"  
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01   := ""
   SX1->(MsUnLock())
EndIf

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek("MNT83R    "+"04")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT83R    "
   SX1->X1_ORDEM   := "04"
   SX1->X1_PERGUNT := "Ate Centro de Trab. ?"
   SX1->X1_PERSPA  := "¿A Centro de Trab. ?"
   SX1->X1_PERENG  := "To work center?      "
   SX1->X1_VARIAVL := "MV_CH4"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 6
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(atecodigo('SHB',mv_par03,mv_par04,6),.t.,.f.)"
   SX1->X1_VAR01   := "MV_PAR04"
   SX1->X1_F3      := "SHB"
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01   := "ZZZZZZ"
   SX1->(MsUnLock())
EndIf

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek("MNT83R    "+"05")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT83R    "
   SX1->X1_ORDEM   := "05"
   SX1->X1_PERGUNT := "De  Familia de Bens ?"
   SX1->X1_PERSPA  := "¿De  Familia de Bienes ?"
   SX1->X1_PERENG  :=  "From asset family?   "
   SX1->X1_VARIAVL := "MV_CH5"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 6
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(empty(mv_par05),.t.,ExistCpo('ST6',mv_par05))"
   SX1->X1_VAR01   := "MV_PAR05"
   SX1->X1_F3      := "ST6"  
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01   := ""
   SX1->(MsUnLock())
EndIf

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek("MNT83R    "+"06")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT83R    "
   SX1->X1_ORDEM   := "06"
   SX1->X1_PERGUNT := "Ate Familia de Bens ?"
   SX1->X1_PERSPA  := "¿A Familia de Bienes ?"
   SX1->X1_PERENG  := "To asset family?     "
   SX1->X1_VARIAVL := "MV_CH6"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 6
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(atecodigo('ST6',mv_par05,mv_par06,6),.t.,.f.)"
   SX1->X1_VAR01   := "MV_PAR06"
   SX1->X1_F3      := "ST6"
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01   := "ZZZZZZ"
   SX1->(MsUnLock())
EndIf

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek("MNT83R    "+"07")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT83R    "
   SX1->X1_ORDEM   := "07"
   SX1->X1_PERGUNT := "De  Bem ?"
   SX1->X1_PERSPA  := "¿De  Bien ?"
   SX1->X1_PERENG  := "From asset?"
   SX1->X1_VARIAVL := "MV_CH7"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 16
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(Empty(Mv_Par07),.T., ExistCpo('ST9',Mv_Par07))"
   SX1->X1_VAR01   := "MV_PAR07"
   SX1->X1_F3      := "ST9"  
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01   := ""
   SX1->(MsUnLock())
EndIf

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek("MNT83R    "+"08")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT83R    "
   SX1->X1_ORDEM   := "08"
   SX1->X1_PERGUNT := "Ate Bem ?"
   SX1->X1_PERSPA  := "¿A Bien ?"
   SX1->X1_PERENG  := "To asset?"
   SX1->X1_VARIAVL := "MV_CH8"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 16
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(atecodigo('ST9',Mv_Par07,Mv_Par08),.T.,.F.)"
   SX1->X1_VAR01   := "MV_PAR08"
   SX1->X1_F3      := "ST9"
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01   := "ZZZZZZZZZZZZZZZZ"
   SX1->(MsUnLock())
EndIf

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek("MNT83R    "+"09")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT83R    "
   SX1->X1_ORDEM   := "09"
   SX1->X1_PERGUNT := "De  Servico ?"
   SX1->X1_PERSPA  := "¿De  Servicio?"
   SX1->X1_PERENG  := "From service?"
   SX1->X1_VARIAVL := "MV_CH9"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 6
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(empty(mv_par09),.t.,ExistCpo('ST4',mv_par09))"
   SX1->X1_VAR01   := "MV_PAR09"
   SX1->X1_F3      := "ST4"  
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01   := ""
   SX1->(MsUnLock())
EndIf

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek("MNT83R    "+"10")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT83R    "
   SX1->X1_ORDEM   := "10"
   SX1->X1_PERGUNT := "Ate Servico ?"
   SX1->X1_PERSPA  := "¿A Servicio ?"
   SX1->X1_PERENG  := "To service?  "
   SX1->X1_VARIAVL := "MV_CHA"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 6
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(atecodigo('ST4',mv_par09,mv_par10,6),.t.,.f.)"
   SX1->X1_VAR01   := "MV_PAR10"
   SX1->X1_F3      := "ST4"
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01   := "ZZZZZZ"
   SX1->(MsUnLock())
EndIf

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek("MNT83R    "+"11")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT83R    "
   SX1->X1_ORDEM   := "11"
   SX1->X1_PERGUNT := "De Dt.Man.Pr.I. ?"
   SX1->X1_PERSPA  := "¿De Fc.Man.Pr.I.?"
   SX1->X1_PERENG  := "FrmMain.Dt.Pr.F.?"
   SX1->X1_VARIAVL := "MV_CHB"
   SX1->X1_TIPO    := "D"
   SX1->X1_TAMANHO := 08
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "NAOVAZIO()"
   SX1->X1_VAR01   := "MV_PAR11"
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01 := DTOC(dDataBase)
   MsUnLock("SX1")
EndIf

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek("MNT83R    "+"12")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT83R    "
   SX1->X1_ORDEM   := "12"
   SX1->X1_PERGUNT := "Ate Dt.Man.Pr.F. ?"
   SX1->X1_PERSPA  := "¿A Fc.Man.Pr.F.?"
   SX1->X1_PERENG  := "To Main.Dt.Pr.F.?"
   SX1->X1_VARIAVL := "MV_CHC"
   SX1->X1_TIPO    := "D"
   SX1->X1_TAMANHO := 08
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "MNTR835DT()"
   SX1->X1_VAR01   := "mv_par12"
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01 := DTOC(dDataBase)
   MsUnLock("SX1")
EndIf 

If FindFunction("TRepInUse") .And. TRepInUse()
   //-- Interface de impressao
   oReport := ReportDef()
	oReport:SetPortrait()
   oReport:PrintDialog()
Else
   MNTR835R3()
EndIf

RestArea(aArea)  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna conteudo de variaveis padroes       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ReportDef ³ Autor ³ Ricardo Dal Ponte     ³ Data ³11/05/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Define as secoes impressas no relatorio                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef() 
Local oReport 
Local oSection1 
Local oSection2 
Local oCell  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oReport := TReport():New("MNTR835",OemToAnsi(STR0013),"MNT83R",{|oReport| ReportPrint(oReport)},STR0014) //"OS Liberadas em Aberto"###"Destina-se a imprimir as OS Liberadas e em Aberto no sistema."

Pergunte(oReport:uParam,.F.) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                                                       
oSection1 := TRSection():New(oReport,STR0015,{"TRB", cF3CTTSI3,"STD"}) //"Centro de Custo/Área"
oCell := TRCell():New(oSection1,"TRB->CCUSTO"  ,"TRB",STR0016,"@!" ,nSizeSI3, /*lPixel*/,/*{|| code-block de impressao }*/) //"Centro Custo"
oCell := TRCell():New(oSection1,"TRB->NCUSTO"  ,"TRB",STR0017,"@!" ,30,/*lPixel*/,/*{|| code-block de impressao }*/) //"Descrição"
oCell := TRCell():New(oSection1,""	            ,""   ,"","@!"	,2   ,/*lPixel*/,/*{|| code-block de impressao }*/)
oCell := TRCell():New(oSection1,"TRB->CODAREA" ,"TRB",STR0018,"@!",06, /*lPixel*/,/*{|| code-block de impressao }*/) //"Codigo Área"
oCell := TRCell():New(oSection1,"TRB->NOMAREA" ,"TRB",STR0017,"@!" ,30,/*lPixel*/,/*{|| code-block de impressao }*/) //"Descrição"
If cF3CTTSI3 = "CTT"
   TRPosition():New(oSection1,"CTT",1,{|| xFilial("CTT")+TRB->CCUSTO})
EndIf
If cF3CTTSI3 = "SI3"
   TRPosition():New(oSection1,"SI3",1,{|| xFilial("SI3")+TRB->CCUSTO})
EndIf
TRPosition():New(oSection1,"STD",1,{|| xFilial("STD")+TRB->CODAREA})


oSection2 := TRSection():New(oReport, STR0019,{"TRB","ST4","ST9","ST6"}) //"Ordem de Servico"
TRCell():New(oSection2,""	            ,""   ,""         ,"@!"	,5   ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"TRB->ORDEM"   ,"TRB",STR0020,"@!" ,6, /*lPixel*/,/*{|| code-block de impressao }*/) //"Ordem"
TRCell():New(oSection2,"TRB->DTORIGI" ,"TRB",STR0021,"99/99/9999" ,10, /*lPixel*/,/*{|| code-block de impressao }*/) //"Data da OS."
TRCell():New(oSection2,"TRB->PLANO"   ,"TRB",STR0022,"@!" ,6, /*lPixel*/,/*{|| code-block de impressao }*/) //"Plano"
TRCell():New(oSection2,"TRB->SEQRELA" ,"TRB",STR0023,"@!" ,6, /*lPixel*/,/*{|| code-block de impressao }*/) //"Seq."
TRCell():New(oSection2,"TRB->SERVICO" ,"TRB",STR0024,"@!" ,6, /*lPixel*/,/*{|| code-block de impressao }*/) //"Serviço"
TRCell():New(oSection2,"TRB->NOMSERV" ,"TRB",STR0025,"@!" ,25, /*lPixel*/,/*{|| code-block de impressao }*/) //"Descricao do Servico"
TRCell():New(oSection2,"TRB->DTMPINI" ,"TRB",STR0026,"99/99/9999" ,10, /*lPixel*/,/*{|| code-block de impressao }*/) //"Data Inicio"
TRCell():New(oSection2,"TRB->DTMPFIM" ,"TRB",STR0027,"99/99/9999" ,10, /*lPixel*/,/*{|| code-block de impressao }*/) //"Data Fim"
TRCell():New(oSection2,"TRB->NOMBEM" 	,"TRB",STR0028,"@!" 	,25  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Bem"
TRCell():New(oSection2,"TRB->NOMFAMI" 	,"TRB",STR0029,"@!" 	,25  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Familia"

TRPosition():New(oSection2,"ST4",1,{|| xFilial("ST4")+TRB->SERVICO})
TRPosition():New(oSection2,"ST9",1,{|| xFilial("ST9")+TRB->CODBEM})
TRPosition():New(oSection2,"ST6",1,{|| xFilial("ST6")+TRB->CODFAMI})
Return oReport 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ReportPrint³ Autor ³ Ricardo Dal Ponte     ³ Data ³11/05/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada do Relat¢rio                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMNT                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport)

Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(2)
Local cCUSTO, cAREA

Private cOBS

Processa({|lEND| MNTR835TRB()},STR0030) //"Processando Arquivo..."

dbSelectArea("TRB")
dbsetOrder(1)
dbGOTOP()

oReport:CTitle := STR0013  + " - " + STR0031 + ": " + DTOC(MV_PAR11) + " " + STR0032 + ": " + DTOC(MV_PAR12) //"OS Liberadas em Aberto"###"de"###"ate"
oReport:SetMeter(RecCount())
While !Eof() .And. !oReport:Cancel()
		
	oReport:IncMeter()
		
	//QUEBRA POR CENTRO DE CUSTO
	If cCUSTO <> TRB->CCUSTO
		cCUSTO := TRB->CCUSTO
		cAREA  := TRB->CODAREA
			
      oSection2:Finish()

      oSection1:Init()
      oSection1:PrintLine()
      oSection1:Finish()

	   oSection2:Init()
	EndIf 
		
	//QUEBRA POR CENTRO DE CUSTO
	If cAREA <> TRB->CODAREA
		cAREA := TRB->CODAREA
			
      oSection2:Finish()

      oSection1:Init()
      oSection1:PrintLine()
      oSection1:Finish()

	   oSection2:Init()
	EndIf 

	//IMPRESSAO DO DETALHE DA OS
   oSection2:PrintLine()
   
   dbSKIP()
End

oSection2:Finish()

NGDELETRB("TRB",cARQ1)            
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MNTR835TRBºAutor  ³ Ricardo Dal Ponte  º Data ³  11/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ GERACAO DE ARQUIVO TEMPORARIO                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function MNTR835TRB()
Local aDBF, cIndR001
            
//criacao arquivo temporario
//----------------------------------------
aDBF := {{"CODBEM"  ,"C",16,0},;
         {"NOMBEM"  ,"C",40,0},;
         {"CCUSTO"  ,"C",nSizeSI3,0},;
         {"NCUSTO"  ,"C",40,0},;
         {"CODAREA" ,"C",06,0},;
         {"NOMAREA" ,"C",40,0},;
         {"CODFAMI" ,"C",06,0},;
         {"NOMFAMI" ,"C",40,0},;
         {"ORDEM"   ,"C",06,0},;
         {"PLANO"   ,"C",06,0},;
         {"DTORIGI" ,"D",08,0},;
         {"SEQRELA" ,"C",06,0},;
         {"SERVICO" ,"C",06,0},;
         {"NOMSERV" ,"C",30,0},;
         {"SITUACA" ,"C",1,0},;
         {"CSITUAC" ,"C",9,0},;
         {"DTMPINI" ,"D",8,0},;
         {"DTMPFIM" ,"D",8,0}}

cARQ1 := CriaTrab(aDBF)
dbUseArea(.T.,,cARQ1,"TRB",.f.)  
cIndR001 := CriaTrab(Nil, .F.)

IndRegua("TRB",cIndR001,"CCUSTO+CODAREA+ORDEM+PLANO+SEQRELA",,,STR0033) //"Selecionando Registros..."
            
dbClearIndex()
dbSetIndex(cIndR001+ OrdBagExt())
//----------------------------------------

//GERACAO PARA ARQUIVO DE ORDEM DE SERVICO TABELA STJ
DbSelectArea("STJ")

SET FILTER TO STJ->TJ_FILIAL = xFILIAL("STJ") .And. ;
              STJ->TJ_TERMINO  = "N"      .And. STJ->TJ_SITUACA  = "L"      .And. ;
              STJ->TJ_CCUSTO  >= MV_PAR01 .And. STJ->TJ_CCUSTO  <= MV_PAR02 .And. ;
              STJ->TJ_CODBEM  >= MV_PAR07 .And. STJ->TJ_CODBEM  <= MV_PAR08 .And. ;
              STJ->TJ_SERVICO >= MV_PAR09 .And. STJ->TJ_SERVICO <= MV_PAR10 .And. ;
              STJ->TJ_DTMPINI >= MV_PAR11 .And. STJ->TJ_DTMPFIM <= MV_PAR12

DbGotop()

ProcRegua(RecCount())

While !Eof()
	IncProc()
	DbSelectArea("TRB")
	DbSetOrder(01)
	
	DbSelectArea("ST9")
	DbSetOrder(01)
	
	If Dbseek(xFilial("ST9")+STJ->TJ_CODBEM)
		If ST9->T9_CENTRAB  < MV_PAR03 .Or. ST9->T9_CENTRAB  > MV_PAR04
			DbSelectArea("STJ")
			dbSkip()
			Loop
		EndIf

		If ST9->T9_CODFAMI  < MV_PAR05 .Or. ST9->T9_CODFAMI  > MV_PAR06
			DbSelectArea("STJ")
			dbSkip()
			Loop
		EndIf
	Else
		DbSelectArea("STJ")
		dbSkip()
		Loop
	EndIf

	RecLock("TRB",.T.)

	TRB->CODBEM := STJ->TJ_CODBEM 
    TRB->NOMBEM := ""
	TRB->CCUSTO := STJ->TJ_CCUSTO
	TRB->NCUSTO := ""
	TRB->CODAREA := STJ->TJ_CODAREA
	TRB->NOMAREA := ""
	TRB->ORDEM   := STJ->TJ_ORDEM
	TRB->PLANO   := STJ->TJ_PLANO
	TRB->DTORIGI := STJ->TJ_DTORIGI
	TRB->SEQRELA := STJ->TJ_SEQRELA
	TRB->SERVICO := STJ->TJ_SERVICO
	TRB->NOMSERV := ""

	TRB->SITUACA  := STJ->TJ_SITUACA
   If TRB->SITUACA  = "C"
   	TRB->CSITUAC  := STR0034 //"Cancelada"
   ElseIf TRB->SITUACA  = "L"
   	TRB->CSITUAC  := STR0035 //"Liberada"
   ElseIf TRB->SITUACA  = "P"
   	TRB->CSITUAC  := STR0036 //"Pendente"
   EndIf

	TRB->DTMPINI  := STJ->TJ_DTMPINI
	TRB->DTMPFIM  := STJ->TJ_DTMPFIM
	
	TRB->(MsUnlock())

	DbSelectArea("STJ")
	DbSkip()
End

DbSelectArea("STJ")
Set Filter To
//GRAVA DETALHES DO ARQUIVO TEMPORARIO
DbSelectArea("TRB")
DbGotop()

ProcRegua(RecCount())

While !Eof()
	IncProc()
	//LEITURA DO NOME DO BEM
	DbSelectArea("ST9")
	DbSetOrder(01)
	
	If Dbseek(xFilial("ST9")+TRB->CODBEM)
		TRB->NOMBEM := ST9->T9_NOME
		TRB->CODFAMI := ST9->T9_CODFAMI
	EndIf

	//LEITURA DO CENTRO DE CUSTO
   If cF3CTTSI3 = "CTT"
    	DbSelectArea("CTT")
   	DbSetOrder(1)
	
	   If Dbseek(xFilial("CTT")+TRB->CCUSTO)
		   TRB->NCUSTO := CTT->CTT_DESC01
   	EndIf
   EndIf

   If cF3CTTSI3 = "SI3"
    	DbSelectArea("SI3")
   	DbSetOrder(1)
	
	   If Dbseek(xFilial("SI3")+TRB->CCUSTO)
		   TRB->NCUSTO := SI3->I3_DESC
   	EndIf
	Endif

	//LEITURA DO NOME DO SERVICO
	DbSelectArea("ST4")
	DbSetOrder(01)
	
	If Dbseek(xFilial("ST4")+TRB->SERVICO)
		TRB->NOMSERV := Substr(ST4->T4_NOME,1,30)
	EndIf
	
	//LEITURA DO NOME DO AREA
	DbSelectArea("STD")
	DbSetOrder(01)
	
	If Dbseek(xFilial("STD")+TRB->CODAREA)
		TRB->NOMAREA := Substr(STD->TD_NOME,1,30)
	EndIf

	//LEITURA DO NOME DA FAMILIA
	DbSelectArea("ST6")
	DbSetOrder(01)
	
	If Dbseek(xFilial("ST6")+TRB->CODFAMI)
		TRB->NOMFAMI := Substr(ST6->T6_NOME,1,30)
	EndIf


	DbSelectArea("TRB")
	DbSkip()
End
Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTR835R3 ³ Autor ³ Ricardo Dal Ponte     ³ Data ³11/05/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MNTR835R3()
Local WNREL      := "MNTR835"
Local LIMITE     := 132
Local cDESC1     := STR0013 //"OS Liberadas em Aberto"
Local cDESC2     := STR0014 //"Destina-se a imprimir as OS Liberadas e em Aberto no sistema."
Local cDESC3     := ""
Local cSTRING    := ""

Private NOMEPROG := "MNTR835"
Private TAMANHO  := "M"
Private aRETURN  := {STR0037,1,STR0038,1,2,1,"",1} //"Zebrado"###"Administracao"
Private TITULO   := cDESC1
Private CPERG    := "MNT83R"              

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(CPERG,.F.)

WNREL := SetPrint(cSTRING,WNREL,CPERG,TITULO,cDESC1,cDESC2,cDESC3,.F.,"")

If nLASTKEY = 27
   Set Filter To
   Return
EndIf
SetDefault(aRETURN,cSTRING)
RptStatus({|lEND| R835Emp(@lEND,WNREL,TITULO,TAMANHO)},TITULO)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R835Emp  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³11/05/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relat¢rio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTR835                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R835Emp(lEND,WNREL,TITULO,TAMANHO)
Local cRODATXT := ""
Local nCNTIMPR := 0
Local cCUSTO, cTRABALHO, cFAMILIA, cBEM, cIRREGU

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private li := 80 ,m_pag := 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se deve comprimir ou nao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTIPO := IIF(aRETURN[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Cabecalhos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private CABEC1 := STR0039 //"Centro Custo      Descricao                                Area             Descricao"
Private CABEC2 := STR0040 //"   Ordem  Data da OS.  Plano    Seq.   Serviço Descricao            Data Inicio Data Fim   Nome do Bem           Familia do Bem"

Processa({|lEND| MNTR835TRB()},STR0030) //"Processando Arquivo..."

dbSelectArea("TRB")
dbSetOrder(1)
dbGoTop()

ProcRegua(LastRec())

cCUSTO   := ""
cAREA    := ""

While !Eof()
		
   IncProc()
   
	//QUEBRA POR CENTRO DE CUSTO
	If cCUSTO <> TRB->CCUSTO
		cCUSTO   := TRB->CCUSTO
		cAREA    := TRB->CODAREA

      NgSomali(58)
		@ Li,000 Psay Substr(TRB->CCUSTO,1,16) Picture "@!"
		@ Li,018 Psay Substr(TRB->NCUSTO,1,30) Picture "@!"
		@ Li,059 Psay Substr(TRB->CODAREA,1,16) Picture "@!"
		@ Li,076 Psay Substr(TRB->NOMAREA,1,20) Picture "@!"
      NgSomali(58)
	EndIf 

	//QUEBRA POR AREA
	If cAREA <> TRB->CODAREA
		cAREA    := TRB->CODAREA

      NgSomali(58)
		@ Li,000 Psay Substr(TRB->CCUSTO,1,16) Picture "@!"
		@ Li,018 Psay Substr(TRB->NCUSTO,1,30) Picture "@!"
		@ Li,059 Psay Substr(TRB->CODAREA,1,16) Picture "@!"
		@ Li,076 Psay Substr(TRB->NOMAREA,1,20) Picture "@!"
      NgSomali(58)
	EndIf 

   @ Li,003 Psay TRB->ORDEM  Picture "@!"
   @ Li,010 Psay DTOC(TRB->DTORIGI) Picture "99/99/9999"
   @ Li,023 Psay TRB->PLANO Picture "@!"
   @ Li,031 Psay TRB->SEQRELA Picture "@!"
   @ Li,039 Psay TRB->SERVICO Picture "@!"
   @ Li,047 Psay SUBSTR(TRB->NOMSERV,1,20) Picture "@!"
   @ Li,068 Psay DTOC(TRB->DTMPINI) Picture "99/99/9999"
   @ Li,080 Psay DTOC(TRB->DTMPFIM) Picture "99/99/9999"
   @ Li,091 Psay SUBSTR(TRB->NOMBEM,1,21) Picture "@!"
   @ Li,113 Psay SUBSTR(TRB->NOMFAMI,1,20) Picture "@!"

   NgSomali(58)
   
   dbSelectArea("TRB")
   dbSKIP()
End

RODA(nCNTIMPR,cRODATXT,TAMANHO)

If aRETURN[5] = 1
   Set Printer To
   DbCommitAll()
   OurSpool(WNREL)
EndIf
MS_FLUSH()

NGDELETRB("TRB",cARQ1)            
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNTR835DT ³ Autor ³Ricardo Dal Ponte      ³ Data ³ 11/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o parametro ate data                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR835                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function MNTR835DT()
If  MV_PAR04 < MV_PAR03
    MsgStop(STR0041) //"Data final não pode ser inferior à data inicial!"
    Return .F.  
EndIf
Return .T.