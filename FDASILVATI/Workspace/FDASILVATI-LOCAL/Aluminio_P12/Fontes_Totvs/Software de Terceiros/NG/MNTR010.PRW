#Include "MNTR010.ch"
#Include "Protheus.ch"

#Define _nVersao 4 //Versão do fonte

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTR010  ³ Autor ³ Elisangela Costa      ³ Data ³26/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio para listar manutencoes a vencer dentro do       ³±±
±±³          ³ periodo                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTR010()
    
    Local aNGBEGINPRM := NGBEGINPRM( _nVersao )
    
    Local cString    := "STF"
    Local cDesc1     := STR0001 //"Relatório de manutenções a vencer dentro do período selecionado"
    Local cDesc2     := STR0002 //"nos parâmetros."
    Local cDesc3     := ""
    Local wnrel      := "MNTR010"
    
    // Verifica se foi executado update de características (Item 18)
    Local lUPDMNT99  := NGCADICBASE( 'TB_CONDOP', 'A', 'STB', .F. )
    
    Private aReturn  := {STR0003, 1,STR0004, 1, 2, 1, "",1 }  //"Zebrado"###"Administração"
    Private nLastKey := 0
    Private cPerg    := "MNT010"
    Private Titulo   := STR0005 //"Manutenções a Vencer no Período"
    Private Tamanho  := "M"
    Private nomeprog := "MNTR010"
    
    /*---------------------------------------------------------------
    Vetor utilizado para armazenar retorno da função MNT045TRB,
    criada de acordo com o item 18 (RoadMap 2013/14)
    ---------------------------------------------------------------*/
    Private vFilTRB
    
    If lUPDMNT99
        vFilTRB := MNT045TRB()
        SetKey(VK_F4, {|| MNT045FIL( vFilTRB[2] )})
    EndIf
    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Variaveis utilizadas para qarametros!                        ³
    //³ mv_par01     De Bem                                          ³
    //³ mv_par02     Ate Bem                                         ³
    //³ mv_par03     De Servico                                      ³
    //³ mv_par04     Ate Servico                                     ³
    //³ mv_par05     De Data                                         ³
    //³ mv_par06     Ate Data                                        ³
    //³ mv_par07     Considera (Todas, Somente sem Os)               ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    
    dbSelectArea("SX1")
    dbSetOrder(01)
    If !dbSeek("MNT010"+Space(4)+"01")
        RecLock("SX1",.T.)
        SX1->X1_GRUPO   := "MNT010"
        SX1->X1_ORDEM   := "01"
        SX1->X1_PERGUNT := "De Bem ?"
        SX1->X1_PERSPA  := "¿De Bien ?"
        SX1->X1_PERENG  := "From Asset?"
        SX1->X1_VARIAVL := "mv_ch1"
        SX1->X1_TIPO    := "C"
        SX1->X1_TAMANHO := 16
        SX1->X1_GSC     := "G"
        SX1->X1_VALID   := "If(Empty(Mv_Par01),.T., ExistCpo('ST9',Mv_Par01))"
        SX1->X1_VAR01   := "mv_par01"
        SX1->X1_PYME    := "N"
        SX1->X1_F3      := "ST9"
        MsUnLock("SX1")
    EndIf
    
    If !dbSeek("MNT010"+Space(4)+"02")
        RecLock("SX1",.T.)
        SX1->X1_GRUPO   := "MNT010"
        SX1->X1_ORDEM   := "02"
        SX1->X1_PERGUNT := "Ate Bem ?"
        SX1->X1_PERSPA  := "¿A Bien ?"
        SX1->X1_PERENG  := "To Asset?"
        SX1->X1_VARIAVL := "mv_ch2"
        SX1->X1_TIPO    := "C"
        SX1->X1_TAMANHO := 16
        SX1->X1_GSC     := "G"
        SX1->X1_VALID   := "If(atecodigo('ST9',Mv_Par01,Mv_Par02),.T.,.F.)"
        SX1->X1_VAR01   := "mv_par02"
        SX1->X1_PYME    := "N"
        SX1->X1_F3      := "ST9"
        SX1->X1_CNT01   := "ZZZZZZZZZZZZZZZZ"
        MsUnLock("SX1")
    EndIf
    
    If !dbSeek("MNT010"+Space(4)+"03")
        RecLock("SX1",.T.)
        SX1->X1_GRUPO   := "MNT010"
        SX1->X1_ORDEM   := "03"
        SX1->X1_PERGUNT := "De Servico ?"
        SX1->X1_PERSPA  := "¿De Servicio ?"
        SX1->X1_PERENG  := "From Service?"
        SX1->X1_VARIAVL := "mv_ch3"
        SX1->X1_TIPO    := "C"
        SX1->X1_TAMANHO := 6
        SX1->X1_GSC     := "G"
        SX1->X1_VALID   := "if(empty(mv_par03),.t.,existcpo('ST4',mv_par03))"
        SX1->X1_VAR01   := "mv_par03"
        SX1->X1_PYME    := "N"
        SX1->X1_F3      := "ST4"
        MsUnLock("SX1")
    EndIf
    
    If !dbSeek("MNT010"+Space(4)+"04")
        RecLock("SX1",.T.)
        SX1->X1_GRUPO   := "MNT010"
        SX1->X1_ORDEM   := "04"
        SX1->X1_PERGUNT := "Ate Servico ?"
        SX1->X1_PERSPA  := "¿A Servicio ?"
        SX1->X1_PERENG  := "To Service?"
        SX1->X1_VARIAVL := "mv_ch4"
        SX1->X1_TIPO    := "C"
        SX1->X1_TAMANHO := 6
        SX1->X1_GSC     := "G"
        SX1->X1_VALID   := "if(atecodigo('ST4',mv_par03,mv_par04,6),.t.,.f.)"
        SX1->X1_VAR01   := "mv_par04"
        SX1->X1_PYME    := "N"
        SX1->X1_F3      := "ST4"
        SX1->X1_CNT01   := "ZZZZZZ"
        MsUnLock("SX1")
    EndIf
    
    If !dbSeek("MNT010"+Space(4)+"05")
        RecLock("SX1",.T.)
        SX1->X1_GRUPO   := "MNT010"
        SX1->X1_ORDEM   := "05"
        SX1->X1_PERGUNT := "De Data ?"
        SX1->X1_PERSPA  := "¿De Fecha ?"
        SX1->X1_PERENG  := "From Date?"
        SX1->X1_VARIAVL := "mv_ch5"
        SX1->X1_TIPO    := "D"
        SX1->X1_TAMANHO := 8
        SX1->X1_GSC     := "G"
        SX1->X1_VALID   := "NAOVAZIO()"
        SX1->X1_VAR01   := "mv_par05"
        SX1->X1_PYME    := "N"
        SX1->X1_F3      := ""
        SX1->X1_CNT01   := DTOC(dDataBase)
        MsUnLock("SX1")
    EndIf
    
    If !dbSeek("MNT010"+Space(4)+"06")
        RecLock("SX1",.T.)
        SX1->X1_GRUPO   := "MNT010"
        SX1->X1_ORDEM   := "06"
        SX1->X1_PERGUNT := "Ate Data ?"
        SX1->X1_PERSPA  := "¿A Fecha ?"
        SX1->X1_PERENG  := "To Date?"
        SX1->X1_VARIAVL := "mv_ch6"
        SX1->X1_TIPO    := "D"
        SX1->X1_TAMANHO := 8
        SX1->X1_GSC     := "G"
        SX1->X1_VALID   := "(mv_par06 >= mv_par05)"
        SX1->X1_VAR01   := "mv_par06"
        SX1->X1_PYME    := "N"
        SX1->X1_F3      := ""
        SX1->X1_CNT01   := DTOC(dDataBase)
        MsUnLock("SX1")
    EndIf
    
    If !dbSeek("MNT010"+Space(4)+"07")
        RecLock("SX1",.T.)
        SX1->X1_GRUPO   := "MNT010"
        SX1->X1_ORDEM   := "07"
        SX1->X1_PERGUNT := "Considerar ?"
        SX1->X1_PERSPA  := "¿Considerar ?"
        SX1->X1_PERENG  := "Consider ?"
        SX1->X1_VARIAVL := "mv_ch7"
        SX1->X1_TIPO    := "N"
        SX1->X1_TAMANHO := 01
        SX1->X1_PRESEL  := 1
        SX1->X1_GSC     := "C"
        SX1->X1_VALID   := "naovazio()"
        SX1->X1_DEF01   := "Todas"
        SX1->X1_DEFSPA1 := "Todas"
        SX1->X1_DEFENG1 := "All"
        SX1->X1_DEF02   := "Somente sem OS"
        SX1->X1_DEFSPA2 := "Solamente sin OS"
        SX1->X1_DEFENG2 := "Only without SO"
        SX1->X1_VAR01   := "mv_par07"
        SX1->X1_PYME    := "N"
        MsUnLock("SX1")
    EndIf
    
    Pergunte(cPerg,.F.)
    
    wnrel := SetPrint( cString, wnrel, cPerg, titulo, cDesc1, cDesc2, cDesc3, .F., "" )
    
    SetKey(VK_F4, {|| })
    
    If nLastKey = 27
        Set Filter To
        dbSelectArea("STF")
        IIf(lUPDMNT99, MNT045TRB( .T., vFilTRB[1], vFilTRB[2]), Nil)
        Return
    Endif
    
    Titulo := STR0015 + DToC(MV_PAR05) + STR0016 + DToC(MV_PAR06) //"Manutenções a Vencer no Período de "###" á "
    
    SetDefault(aReturn,cString)
    RptStatus({|lEnd| RFR010Imp(@lEnd,wnRel,titulo,tamanho)},titulo)
    
    dbSelectArea("STF")
    
    IIf(lUPDMNT99, MNT045TRB( .T., vFilTRB[1], vFilTRB[2]), Nil)
    
    /*----------------------------------------------------------------
     Devolve a condicao original do arquivo principal
    ----------------------------------------------------------------*/
    RetIndex("STF")
    Set Filter To
    Set device to Screen
    
    If aReturn[5] == 1
        Set Printer To
        dbCommitAll()
        OurSpool(wnrel)
    EndIf
    
    MS_FLUSH()
    
    NGRETURNPRM(aNGBEGINPRM)
    
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³RFR010Imp ³ Autor ³ Elisangela Costa      ³ Data ³ 26/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chamada do Relat¢rio                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RFR010Imp(lEND,WNREL,TITULO,TAMANHO)
    
    Local xx
    Local cRODATXT  := ""
    Local nCNTIMPR  := 0
    Local nMULT     := 1
    Local lImpRel   := .F.
    
    // Verifica se foi executado update de características (Item 18)
    Local lUPDMNT99 := NGCADICBASE( 'TB_CONDOP', 'A', 'STB', .F. )
    
    Private li := 80 ,m_pag := 1
    
    nTIPO  := IIf( aReturn[4] == 1, 15, 18 )
    CABEC1 := STR0017 //"Bem              Descrição                      Serviço Descrição                      Seq. Dt.Ult.Manut. Dt.Próx.Manut. Ordem Serv."
    CABEC2 := " "
    
    cCondicao := 'STF->TF_SERVICO >= MV_PAR03 .And. STF->TF_SERVICO <= MV_PAR04'
    
    /*/
    1         2         3         4         5         6         7         8         9         0         1         2         3
    0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
    *************************************************************************************************************************************
    Bem              Descrição                      Serviço Descrição                      Seq. Dt.Ult.Manut. Dt.Próx.Manut. Ordem Serv.
    *************************************************************************************************************************************
    
    xxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx xxxxxx  xxxxxxxxxxxxxxxxcxxxxxxxxxxxxx xxx  99/99/9999    99/99/9999     xxxxxx
    
    */
    dbSelectArea("STF")
    dbSetOrder(01)
    dbSeek(xFilial("STF") + MV_PAR01, .T.)
        
    SetRegua(LastRec())
    
    While !Eof() .And. STF->TF_FILIAL == xFilial("STF") .And.;
            STF->TF_CODBEM <= MV_PAR02
        
        cCODBEMSTF := STF->TF_CODBEM
        lPRIIMPB   := .T.
        
        If lUPDMNT99
            If MNT045STB( STF->TF_CODBEM, vFilTRB[2] )
                dbSkip()
                Loop
            EndIf
        EndIf
        
        While !Eof() .And. STF->TF_FILIAL == xFilial("STF") .And.;
                STF->TF_CODBEM == cCODBEMSTF
            
            IncRegua()
            
            If &(cCondicao)
                
                vOSABER := NGPROCOSAB( ,"B",STF->TF_CODBEM,STF->TF_SERVICO,STF->TF_SEQRELA)
                If MV_PAR07 == 2
                    If !vOSABER[1]
                        dbSelectArea("STF")
                        dbSkip()
                        Loop
                    EndIf
                EndIf
                
                dDataProx := NGXPROXMAN(STF->TF_CODBEM)
                
                If dDataProx >= MV_PAR05 .And. dDataProx <= MV_PAR06
                    If STF->TF_ATIVO == "N"
                        dbSelectArea("STF")
                        dbSkip()
                        Loop
                    EndIf
                    
                    If STF->TF_PERIODO == "E"
                        dbSelectArea("STF")
                        dbSkip()
                        Loop
                    EndIf
                    
                    lImpRel := .T.
                    
                    NGSOMALI(58)
                    If lPRIIMPB
                        lPRIIMPB := .F.
                        @LI,000 Psay STF->TF_CODBEM  Picture "@!"
                        @LI,017 Psay NGSEEK('ST9',STF->TF_CODBEM,1,'Substr(T9_NOME,1,30)')  Picture "@!"
                    EndIf
                    
                    @LI,048 Psay STF->TF_SERVICO  Picture "@!"
                    @LI,056 Psay NGSEEK('ST4',STF->TF_SERVICO,1,'Substr(T4_NOME,1,30)')  Picture "@!"
                    @LI,087 Psay STF->TF_SEQRELA Picture "@!"
                    @LI,092 Psay STF->TF_DTULTMA Picture "99/99/9999"
                    @LI,106 Psay dDataProx Picture "99/99/9999"
                    @LI,121 Psay vOSABER[2] Picture "@!"
                EndIf
            EndIf
            dbSelectArea("STF")
            dbSkip()
        EndDo
    EndDo
    
    If lImpRel
        Roda(nCntImpr,cRodaTxt,Tamanho)
    Else
        MsgInfo(STR0019, STR0018)
        Return .F.
    EndIf
    
Return .T.