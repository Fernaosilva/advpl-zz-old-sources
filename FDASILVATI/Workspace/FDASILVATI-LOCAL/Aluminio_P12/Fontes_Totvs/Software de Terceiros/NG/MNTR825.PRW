#INCLUDE "MNTR825.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 2 //Versão do fonte

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTR825  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³ 09/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de Bens enviados para Terceiros                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MNTR825()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTR825()

    Local aNGBEGINPRM  := NGBEGINPRM(_nVERSAO)
    
    Local oReport
    Local aArea := GetArea()
    
    // Verifica se foi executado update de características (Item 18)
    Local lUPDMNT99 := NGCADICBASE( 'TB_CONDOP', 'A', 'STB', .F. )
    
    Private cARQ1, aVETINR := {}
    Private cF3CTTSI3   := IIf( CtbInUse(), "CTT", "SI3")
    Private nSizeSI3    := IIf( TAMSX3("I3_CUSTO")[1] < 1, 9, TAMSX3("I3_CUSTO")[1])
    Private cR825BEM    := ""
    
    /*---------------------------------------------------------------
    Vetor utilizado para armazenar retorno da função MNTTRBSTB,
    criada de acordo com o item 18 (RoadMap 2013/14)
    ---------------------------------------------------------------*/
    Private vFilTRB
    
    If lUPDMNT99
        vFilTRB := MNT045TRB()
        SetKey(VK_F4, {|| MNT045FIL( vFilTRB[2] )})
    EndIf
    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Variaveis utilizadas para parametros                         ³
    //³ mv_par01     // De  Bem                                      ³
    //³ mv_par02     // Ate Bem                                      ³
    //³ mv_par03     // De  Data                                     ³
    //³ mv_par04     // Ate Data                                     ³
    //³ mv_par05     // Listar OS (1=Abertas                         ³
    //³                            2=Finalizadas                     ³
    //³                            3=Ambas                           ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    
    dbSelectArea("SX1")
    dbSetOrder(01)
    If !dbSeek("MNT85R    " + "01")
        RecLock("SX1",.T.)
        SX1->X1_GRUPO   := "MNT85R   "
        SX1->X1_ORDEM   := "01"
        SX1->X1_PERGUNT := "De  Bem ?"
        SX1->X1_PERSPA  := "De bien?"
        SX1->X1_PERENG  := "From asset?"
        SX1->X1_VARIAVL := "MV_CH1"
        SX1->X1_TIPO    := "C"
        SX1->X1_TAMANHO := 16
        SX1->X1_GSC     := "G"
        SX1->X1_VALID   := "If(Empty(Mv_Par01),.T., ExistCpo('ST9',Mv_Par01))"
        SX1->X1_VAR01   := "MV_PAR01"
        SX1->X1_F3      := "ST9"
        SX1->X1_PYME    := "N"
        SX1->X1_CNT01   := ""
        SX1->(MsUnLock())
    EndIf
    
    If !dbSeek("MNT85R    " + "02")
        RecLock("SX1",.T.)
        SX1->X1_GRUPO   := "MNT85R   "
        SX1->X1_ORDEM   := "02"
        SX1->X1_PERGUNT := "Ate Bem ?"
        SX1->X1_PERSPA  := "¿A bien?"
        SX1->X1_PERENG  := "To asset?"
        SX1->X1_VARIAVL := "MV_CH2"
        SX1->X1_TIPO    := "C"
        SX1->X1_TAMANHO := 16
        SX1->X1_GSC     := "G"
        SX1->X1_VALID   := "If(atecodigo('ST9',Mv_Par01,Mv_Par02),.T.,.F.)"
        SX1->X1_VAR01   := "MV_PAR02"
        SX1->X1_F3      := "ST9"
        SX1->X1_PYME    := "N"
        SX1->X1_CNT01   := "ZZZZZZZZZZZZZZZZ"
        SX1->(MsUnLock())
    EndIf
    
    If !dbSeek("MNT85R    " + "03")
        RecLock("SX1",.T.)
        SX1->X1_GRUPO   := "MNT85R   "
        SX1->X1_ORDEM   := "03"
        SX1->X1_PERGUNT := "De  Data ?"
        SX1->X1_PERSPA  := "De fecha?"
        SX1->X1_PERENG  := "From date?"
        SX1->X1_VARIAVL := "MV_CH3"
        SX1->X1_TIPO    := "D"
        SX1->X1_TAMANHO := 08
        SX1->X1_GSC     := "G"
        SX1->X1_VALID   := "NAOVAZIO()"
        SX1->X1_VAR01   := "MV_PAR03"
        SX1->X1_PYME    := "N"
        SX1->X1_CNT01 := DTOC(dDataBase)
        MsUnLock("SX1")
    EndIf

    If !dbSeek("MNT85R    " + "04")
        RecLock("SX1",.T.)
        SX1->X1_GRUPO   := "MNT85R   "
        SX1->X1_ORDEM   := "04"
        SX1->X1_PERGUNT := "Ate Data ?"
        SX1->X1_PERSPA  := "¿A fecha?"
        SX1->X1_PERENG  := "To date?"
        SX1->X1_VARIAVL := "MV_CH4"
        SX1->X1_TIPO    := "D"
        SX1->X1_TAMANHO := 08
        SX1->X1_GSC     := "G"
        SX1->X1_VALID   := "MNTR825DT()"
        SX1->X1_VAR01   := "mv_par04"
        SX1->X1_PYME    := "N"
        SX1->X1_CNT01 := DTOC(dDataBase)
        MsUnLock("SX1")
    EndIf
    
    If !dbSeek("MNT85R    " + "05")
        RecLock("SX1",.T.)
        SX1->X1_GRUPO   := "MNT85R   "
        SX1->X1_ORDEM   := "05"
        SX1->X1_PERGUNT := "Listar OS ?"
        SX1->X1_PERSPA  := "¿Listar OS?"
        SX1->X1_PERENG  := "List SO?"
        SX1->X1_VARIAVL := "MV_CH5"
        SX1->X1_TIPO    := "N"
        SX1->X1_TAMANHO := 01
        SX1->X1_GSC     := "C"
        SX1->X1_VALID   := "Naovazio()"
        SX1->X1_DEF01   := "Abertas"
        SX1->X1_DEFSPA1 := "Pend. "
        SX1->X1_DEFENG1 := "Open   "
        SX1->X1_DEF02   := "Finalizadas"
        SX1->X1_DEFSPA2 := "Finalizadas"
        SX1->X1_DEFENG2 := "Finished   "
        SX1->X1_DEF03   := "Ambas"
        SX1->X1_DEFSPA3 := "Ambas"
        SX1->X1_DEFENG3 := "Both"
        SX1->X1_VAR01   := "MV_PAR05"
        SX1->X1_PRESEL  := 3
        SX1->(MsUnLock())
    EndIf
    
    If FindFunction("TRepInUse") .And. TRepInUse()
        //-- Interface de impressao
        oReport := ReportDef()
        oReport:SetPortrait()
        oReport:PrintDialog()
    Else
        MNTR825R3()
    EndIf
    
    RestArea(aArea)
    
    NGRETURNPRM(aNGBEGINPRM)
    
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ReportDef ³ Autor ³ Ricardo Dal Ponte     ³ Data ³09/05/07  ³±±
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
    
    oReport := TReport():New("MNTR825",OemToAnsi(STR0009),"MNT85R",{|oReport| ReportPrint(oReport)},STR0010+" "+STR0011) //"Bens enviados para Terceiros"###"Destina-se a imprimir as ocorrências dos Bens enviados para Terceiros "###"nas Ordem de Serviço."
    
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
    
    oSection1 := TRSection():New(oReport,STR0012,{"TRB", "ST9", cF3CTTSI3}) //"Bem"
    oCell := TRCell():New(oSection1,"TRB->CODBEM"	,"TRB" ,STR0012    ,"@!" 	,16   ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Bem"
    oCell := TRCell():New(oSection1,"TRB->NOMBEM" 	,"TRB" ,STR0013  ,"@!" 	,40  ,/*lPixel*/,/*{|| code-block de impressao }*/) //"Descrição"
    oCell := TRCell():New(oSection1,""	            ,""   ,""      ,"@!"	,2   ,/*lPixel*/,/*{|| code-block de impressao }*/)
    oCell := TRCell():New(oSection1,"TRB->CCUSTO"  ,"TRB",STR0014	,"@!" ,nSizeSI3, /*lPixel*/,/*{|| code-block de impressao }*/) //"C.Custo"
    oCell := TRCell():New(oSection1,"TRB->NCUSTO"  ,"TRB",STR0013	,"@!" ,30,/*lPixel*/,/*{|| code-block de impressao }*/) //"Descrição"
    oCell := TRCell():New(oSection1,""	            ,""   ,""      ,"@!"	,2   ,/*lPixel*/,/*{|| code-block de impressao }*/)
    oCell := TRCell():New(oSection1,"cR825BEM"     ,"",STR0015,"@!" ,12, /*lPixel*/,{||cR825BEM}) //"Em Terceiro?"
    TRPosition():New(oSection1,"ST9",1,{|| xFilial("ST9")+TRB->CODBEM})
    
    If cF3CTTSI3 = "CTT"
        TRPosition():New(oSection1,"CTT",1,{|| xFilial("CTT")+TRB->CCUSTO})
    EndIf
    
    If cF3CTTSI3 = "SI3"
        TRPosition():New(oSection1,"SI3",1,{|| xFilial("SI3")+TRB->CCUSTO})
    EndIf
    
    oSection2 := TRSection():New(oReport, STR0016,{"TRB","ST4"}) //"Ordem de Servico"
    TRCell():New(oSection2,""	            ,""   ,""         ,"@!"	,5   ,/*lPixel*/,/*{|| code-block de impressao }*/)
    TRCell():New(oSection2,"TRB->ORDEM"   ,"TRB",STR0017	   ,"@!" ,6, /*lPixel*/,/*{|| code-block de impressao }*/) //"Ordem"
    TRCell():New(oSection2,""	            ,""   ,""         ,"@!"	,1   ,/*lPixel*/,/*{|| code-block de impressao }*/)
    TRCell():New(oSection2,"TRB->DTORIGI" ,"TRB",STR0018,"99/99/9999" ,10, /*lPixel*/,/*{|| code-block de impressao }*/) //"Dt.Origi."
    TRCell():New(oSection2,"TRB->PLANO"   ,"TRB",STR0019	   ,"@!" ,6, /*lPixel*/,/*{|| code-block de impressao }*/) //"Plano"
    TRCell():New(oSection2,"TRB->SEQRELA" ,"TRB",STR0020     ,"@!" ,6, /*lPixel*/,/*{|| code-block de impressao }*/) //"Seq."
    TRCell():New(oSection2,"TRB->SERVICO" ,"TRB",STR0021   ,"@!" ,6, /*lPixel*/,/*{|| code-block de impressao }*/) //"Servic"
    TRCell():New(oSection2,""	            ,""   ,""         ,"@!"	,1   ,/*lPixel*/,/*{|| code-block de impressao }*/)
    TRCell():New(oSection2,"TRB->NOMSERV" ,"TRB",STR0022   ,"@!" ,30, /*lPixel*/,/*{|| code-block de impressao }*/) //"Descricao do Servico"
    TRCell():New(oSection2,""	            ,""   ,""         ,"@!"	,1   ,/*lPixel*/,/*{|| code-block de impressao }*/)
    TRCell():New(oSection2,"TRB->DTMPINI" ,"TRB",STR0023,"99/99/9999" ,10, /*lPixel*/,/*{|| code-block de impressao }*/) //"Dt.Man.Ini"
    TRCell():New(oSection2,"TRB->DTMPFIM" ,"TRB",STR0024,"99/99/9999" ,10, /*lPixel*/,/*{|| code-block de impressao }*/) //"Dt.Man.Fim"
    TRCell():New(oSection2,"TRB->CSITUAC" ,"TRB",STR0025 ,"@!" ,09, /*lPixel*/,/*{|| code-block de impressao }*/) //"Situacao"
    TRCell():New(oSection2,""	            ,""   ,""         ,"@!"	,1   ,/*lPixel*/,/*{|| code-block de impressao }*/)
    TRCell():New(oSection2,"TRB->CTERMIN" ,"TRB",STR0026  ,"@!" ,07, /*lPixel*/,/*{|| code-block de impressao }*/) //"Termino"
    TRPosition():New(oSection2,"ST4",1,{|| xFilial("ST4")+TRB->SERVICO})
    
Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ReportPrint³ Autor ³ Ricardo Dal Ponte     ³ Data ³09/05/07  ³±±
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
	Local cCUSTO, cBEM
	Local lGera := .T.
    
	// Verifica se foi executado update de características (Item 18)
	Local lUPDMNT99 := NGCADICBASE( 'TB_CONDOP', 'A', 'STB', .F. )
    
	Private cOBS
    
	Processa({|lEND| MNTR825TRB()},STR0027) //"Processando Arquivo..."
    
	dbSelectArea("TRB")
	dbSetOrder(1)
	dbGoTop()
    
	If EoF()
		MsgInfo(STR0042, STR0043) //"Não existem dados para montar o relatório!"###"ATENÇÃO"
		lGera := .F.
	Else
    
		cR825BEM := ""
	    
		oReport:CTitle := STR0009  + " - " + STR0028 + ": " + DTOC(MV_PAR03) + " " + STR0029 + ": " + DTOC(MV_PAR04) //"Bens enviados para Terceiros"###"de"###"ate"
		oReport:SetMeter(RecCount())
		While !Eof() .And. !oReport:Cancel()
	        
			If lUPDMNT99
				If MNT045STB( TRB->CODBEM, vFilTRB[2] )
					dbSkip()
					Loop
				EndIf
			EndIf
	        
			oReport:IncMeter()
	        
	        //QUEBRA POR BEM
			If cBEM <> TRB->CODBEM
				cBEM    := TRB->CODBEM
	            
				R825BEM()
	            
				oSection2:Finish()
	            
				oSection1:Init()
				oSection1:PrintLine()
				oSection1:Finish()
	            
				oSection2:Init()
			EndIf
	        
	        //IMPRESSAO DO DETALHE DO OS
			oSection2:PrintLine()
	        
			dbSelectArea("TRB")
			dbSkip()
		EndDo
	    
		oSection2:Finish()
	EndIf
    
	NGDELETRB("TRB",cARQ1)
    
Return lGera

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MNTR825TRBºAutor  ³ Ricardo Dal Ponte  º Data ³  09/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ GERACAO DE ARQUIVO TEMPORARIO                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function MNTR825TRB()

    Local aDBF, cIndR001
    
    //criacao arquivo temporario
    //----------------------------------------
    aDBF := {{"CODBEM"  ,"C",16,0},;
        {"NOMBEM"  ,"C",40,0},;
        {"CCUSTO"  ,"C",nSizeSI3,0},;
        {"NCUSTO"  ,"C",40,0},;
        {"CTERCE"  ,"C",12,0},;
        {"ORDEM"   ,"C",06,0},;
        {"PLANO"   ,"C",06,0},;
        {"DTORIGI" ,"D",08,0},;
        {"SEQRELA" ,"C",06,0},;
        {"SERVICO" ,"C",06,0},;
        {"NOMSERV" ,"C",30,0},;
        {"SITUACA" ,"C",1,0},;
        {"CSITUAC" ,"C",9,0},;
        {"DTMPINI" ,"D",8,0},;
        {"DTMPFIM" ,"D",8,0},;
        {"TERMINO" ,"C",1,0},;
        {"CTERMIN" ,"C",7,0}}
    
    cARQ1 := CriaTrab(aDBF)
    dbUseArea(.T.,,cARQ1,"TRB",.f.)
    cIndR001 := CriaTrab(Nil, .F.)
    
    IndRegua("TRB",cIndR001,"CODBEM+ORDEM+PLANO+SEQRELA",,,STR0030) //"Selecionando Registros..."
    
    dbClearIndex()
    dbSetIndex(cIndR001+ OrdBagExt())
    //----------------------------------------
    
    If MV_PAR05 = 1
        cSITUACA  := " STJ->TJ_TERMINO = 'N'"
        cSITUACA2 := " STS->TS_TERMINO = 'N'"
    ElseIf MV_PAR05 = 2
        cSITUACA  := " STJ->TJ_TERMINO = 'S'"
        cSITUACA2 := " STS->TS_TERMINO = 'S'"
    ElseIf MV_PAR05 = 3
        cSITUACA  := " (STJ->TJ_TERMINO = 'S' .Or. STJ->TJ_TERMINO = 'N')"
        cSITUACA2 := " (STS->TS_TERMINO = 'S' .Or. STS->TS_TERMINO = 'N')"
    EndIf
    
    //GERACAO PARA ARQUIVO DE ORDEM DE SERVICO TABELA STJ
    dbSelectArea("STJ")
    
    SET FILTER TO STJ->TJ_FILIAL = xFILIAL("STJ") .And. STJ->TJ_TIPOOS = "B" .And.;
        STJ->TJ_CODBEM >= MV_PAR01 .And. STJ->TJ_CODBEM <= MV_PAR02 .And.;
        (STJ->TJ_DTORIGI >= MV_PAR03 .And. STJ->TJ_DTORIGI <= MV_PAR04) .And.;
        STJ->TJ_TERCEIR = "2" .And. &(cSITUACA)
    
    dbGoTop()
    
    ProcRegua(RecCount())
    
    While !Eof()
        IncProc()
        dbSelectArea("TRB")
        dbSetOrder(01)
        
        If !dbSeek(STJ->TJ_CODBEM+STJ->TJ_IRREGU)
            TRB->(DbAppend())
            TRB->CODBEM := STJ->TJ_CODBEM
            TRB->NOMBEM := ""
            TRB->CCUSTO := ""
            TRB->NCUSTO := ""
            
            TRB->ORDEM    := STJ->TJ_ORDEM
            TRB->PLANO    := STJ->TJ_PLANO
            TRB->DTORIGI  := STJ->TJ_DTORIGI
            TRB->SEQRELA  := STJ->TJ_SEQRELA
            TRB->SERVICO  := STJ->TJ_SERVICO
            TRB->NOMSERV  := ""
            
            TRB->SITUACA  := STJ->TJ_SITUACA
            If TRB->SITUACA  = "C"
                TRB->CSITUAC  := STR0031 //"Cancelada"
            ElseIf TRB->SITUACA  = "L"
                TRB->CSITUAC  := STR0032 //"Liberada"
            ElseIf TRB->SITUACA  = "P"
                TRB->CSITUAC  := STR0033 //"Pendente"
            EndIf
            
            TRB->TERMINO  := STJ->TJ_TERMINO
            If TRB->TERMINO  = "S"
                TRB->CTERMIN := STR0034 //"Sim"
            Else
                TRB->CTERMIN := STR0035 //"Nao"
            EndIf
        EndIf
        
        TRB->DTMPINI  := STJ->TJ_DTMPINI
        TRB->DTMPFIM  := STJ->TJ_DTMPFIM
        
        dbSelectArea("STJ")
        dbSkip()
    EndDo
    
    dbSelectArea("STJ")
    Set Filter To
    
    //GERACAO PARA ARQUIVO DE HISTORICO DA ORDEM DE SERVICO TABELA STS
    dbSelectArea("STS")
    
    SET FILTER TO STS->TS_FILIAL = xFILIAL("STS") .And. STS->TS_TIPOOS = "B" .And.;
        STS->TS_CODBEM >= MV_PAR01 .And. STS->TS_CODBEM <= MV_PAR02 .And.;
        (STS->TS_DTORIGI >= MV_PAR03 .And. STS->TS_DTORIGI <= MV_PAR04) .And.;
        STS->TS_TERCEIR = "2" .And. &(cSITUACA2)
    
    dbGoTop()
    
    ProcRegua(RecCount())
    
    While !Eof()
        IncProc()
        dbSelectArea("TRB")
        dbSetOrder(01)
        
        If !dbSeek(STS->TS_CODBEM+STS->TS_IRREGU)
            TRB->(DbAppend())
            TRB->CODBEM := STS->TS_CODBEM
            TRB->NOMBEM := ""
            TRB->CCUSTO := ""
            TRB->NCUSTO := ""
            
            TRB->ORDEM    := STS->TS_ORDEM
            TRB->PLANO    := STS->TS_PLANO
            TRB->DTORIGI  := STS->TS_DTORIGI
            TRB->SEQRELA  := STS->TS_SEQRELA
            TRB->SERVICO  := STS->TS_SERVICO
            TRB->NOMSERV  := ""
            
            TRB->SITUACA  := STS->TS_SITUACA
            If TRB->SITUACA  = "C"
                TRB->CSITUAC  := STR0031 //"Cancelada"
            ElseIf TRB->SITUACA  = "L"
                TRB->CSITUAC  := STR0032 //"Liberada"
            ElseIf TRB->SITUACA  = "P"
                TRB->CSITUAC  := STR0033 //"Pendente"
            EndIf
            
            TRB->TERMINO  := STS->TS_TERMINO
            If TRB->TERMINO  = "S"
                TRB->CTERMIN := STR0034 //"Sim"
            Else
                TRB->CTERMIN := STR0035 //"Nao"
            EndIf
        EndIf
        
        TRB->DTMPINI  := STS->TS_DTMPINI
        TRB->DTMPFIM  := STS->TS_DTMPFIM
        
        
        dbSelectArea("STS")
        dbSkip()
    EndDo
    
    dbSelectArea("STS")
    Set Filter To
    
    //GRAVA DETALHES DO ARQUIVO TEMPORARIO
    dbSelectArea("TRB")
    dbGoTop()
    
    ProcRegua(RecCount())
    
    While !Eof()
        IncProc()
        //LEITURA DO NOME DO BEM
        dbSelectArea("ST9")
        dbSetOrder(01)
        
        If dbSeek(xFilial("ST9")+TRB->CODBEM)
            TRB->NOMBEM := ST9->T9_NOME
            TRB->CCUSTO := ST9->T9_CCUSTO
        EndIf
        
        //LEITURA DO CENTRO DE CUSTO
        If cF3CTTSI3 = "CTT"
            dbSelectArea("CTT")
            dbSetOrder(1)
            
            If dbSeek(xFilial("CTT")+TRB->CCUSTO)
                TRB->NCUSTO := CTT->CTT_DESC01
            EndIf
        EndIf
        
        If cF3CTTSI3 = "SI3"
            dbSelectArea("SI3")
            dbSetOrder(1)
            
            If dbSeek(xFilial("SI3")+TRB->CCUSTO)
                TRB->NCUSTO := SI3->I3_DESC
            EndIf
        Endif
        
        //LEITURA DO NOME DO SERVICO
        dbSelectArea("ST4")
        dbSetOrder(01)
        
        If dbSeek(xFilial("ST4")+TRB->SERVICO)
            TRB->NOMSERV := Substr(ST4->T4_NOME,1,30)
        EndIf
        
        dbSelectArea("TRB")
        dbSkip()
    EndDo
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTR825R3 ³ Autor ³ Ricardo Dal Ponte     ³ Data ³09/05/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MNTR825R3()

    Local WNREL      := "MNTR825"
    Local LIMITE     := 132
    Local cDESC1     := STR0009 //"Bens enviados para Terceiros"
    Local cDESC2     := STR0036 //"Destina-se a imprimir as ocorrencias de Bens enviados para terceiros"
    Local cDESC3     := STR0011 //"nas Ordem de Serviço."
    Local cSTRING    := ""
    
    // Verifica se foi executado update de características (Item 18)
    Local lUPDMNT99 := NGCADICBASE( 'TB_CONDOP', 'A', 'STB', .F. )
    
    Private NOMEPROG := "MNTR825"
    Private TAMANHO  := "M"
    Private aRETURN  := { STR0037, 1, STR0038, 1, 2, 1, "", 1 } //"Zebrado"###"Administracao"
    Private TITULO   := cDESC1
    Private CPERG    := "MNT85R"
    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Envia controle para a funcao SETPRINT                        ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    Pergunte(CPERG,.F.)
    
    WNREL := SetPrint(cSTRING,WNREL,CPERG,TITULO,cDESC1,cDESC2,cDESC3,.F.,"")
    
    SetKey(VK_F4, {|| })
    
    If nLASTKEY = 27
        Set Filter To
        IIf(lUPDMNT99, MNT045TRB( .T., vFilTRB[1], vFilTRB[2]), Nil)
        Return
    EndIf
    
    SetDefault(aRETURN,cSTRING)
    RptStatus({|lEND| R825Emp(@lEND,WNREL,TITULO,TAMANHO)},TITULO)
    
    IIf(lUPDMNT99, MNT045TRB( .T., vFilTRB[1], vFilTRB[2]), Nil)
    
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R825Emp  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³09/05/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relat¢rio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTR825                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R825Emp(lEND,WNREL,TITULO,TAMANHO)

	Local cRODATXT := ""
	Local nCNTIMPR := 0
	Local cCUSTO, cTRABALHO, cFAMILIA, cBEM, cIRREGU
	Local lGera := .T.
    
	// Verifica se foi executado update de características (Item 18)
	Local lUPDMNT99 := NGCADICBASE( 'TB_CONDOP', 'A', 'STB', .F. )
    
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
    
	Private CABEC1 := STR0039 //"Bem               Descricao                                C.Custo          Descricao                           Em Terceiro?"
	Private CABEC2 := STR0040 //"     Ordem  Dt.Origi.  Plano  Seq.   Servic Descricao do Servico           Dt.Man.Ini Dt.Man.Fim Situacao  Termino"
    
	Processa({|lEND| MNTR825TRB()},STR0027) //"Processando Arquivo..."
    
	dbSelectArea("TRB")
	dbSetOrder(1)
	dbGoTop()
    
	If EoF()
		MsgInfo(STR0042, STR0043) //"Não existem dados para montar o relatório!"###"ATENÇÃO"
		lGera := .F.
	EndIf
    
	ProcRegua(LastRec())
    
	cBEM := ""
    
	While !EoF()
        
		IncProc()
        
		If lUPDMNT99
			If MNT045STB( TRB->CODBEM, vFilTRB[2] )
				dbSkip()
				Loop
			EndIf
		EndIf
        
        //QUEBRA POR BEM
		If cBEM <> TRB->CODBEM
			cBEM    := TRB->CODBEM
            
			R825BEM()
            
			NgSomali(58)
			@ Li,000 Psay Substr(TRB->CODBEM,1,16) Picture "@!"
			@ Li,018 Psay Substr(TRB->NOMBEM,1,30) Picture "@!"
			@ Li,059 Psay Substr(TRB->CCUSTO,1,16) Picture "@!"
			@ Li,076 Psay Substr(TRB->NCUSTO,1,20) Picture "@!"
			@ Li,112 Psay cR825BEM    Picture "@!"
			NgSomali(58)
		EndIf
        
		@ Li,005 Psay TRB->ORDEM  Picture "@!"
		@ Li,012 Psay DTOC(TRB->DTORIGI) Picture "99/99/9999"
		@ Li,023 Psay TRB->PLANO Picture "@!"
		@ Li,030 Psay TRB->SEQRELA Picture "@!"
		@ Li,037 Psay TRB->SERVICO Picture "@!"
		@ Li,044 Psay TRB->NOMSERV Picture "@!"
		@ Li,075 Psay DTOC(TRB->DTMPINI) Picture "99/99/9999"
		@ Li,086 Psay DTOC(TRB->DTMPFIM) Picture "99/99/9999"
		@ Li,097 Psay TRB->CSITUAC Picture "@!"
		@ Li,107 Psay TRB->CTERMIN Picture "@!"
        
		NgSomali(58)
        
		dbSelectArea("TRB")
		dbSkip()
	EndDo

	If lGera
		Roda(nCNTIMPR,cRODATXT,TAMANHO)
	EndIf
    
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
±±³Fun‡„o    ³MNTR825DT ³ Autor ³Ricardo Dal Ponte      ³ Data ³ 09/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o parametro ate data                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR825                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function MNTR825DT()

    If  MV_PAR04 < MV_PAR03
        MsgStop(STR0041) //"Data final não pode ser inferior à data inicial!"
        Return .F.
    EndIf
    
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³R825BEM   ³ Autor ³Ricardo Dal Ponte      ³ Data ³ 09/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna se o bem esta em terceiro                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR825                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R825BEM()

    dbSelectArea("ST9")
    dbSetOrder(01)
    
    cR825BEM := STR0035 //"Nao"
    
    If dbSeek(xFilial("ST9")+TRB->CODBEM)
        If ST9->T9_TERCEIR = "2"
            cR825BEM := STR0034 //"Sim"
        EndIf
    EndIf
    
    dbSelectArea("TRB")
    
Return