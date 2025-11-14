#INCLUDE "PROTHEUS.CH"

/*
{Protheus.doc} GFEFIX05

Programa de acerto que refaz os rateios contábeis para a alteração da unidade de negócio

@sample
GFEFIX05()

@author Octávio Augusto Felippe de Macedo
@since 04/07/2012
@version 1.0
*/

// SONARQUBE - CA1003: Uso não permitido de chamada de API em LOOP

Static s_TPGRP1 := GetMv("MV_TPGRP1")
Static s_TPGRP2 := GetMv("MV_TPGRP2")
Static s_TPGRP3 := GetMv("MV_TPGRP3")
Static s_TPGRP4 := GetMv("MV_TPGRP4")
Static s_TPGRP5 := GetMv("MV_TPGRP5")
Static s_TPGRP6 := GetMv("MV_TPGRP6")
Static s_TPGRP7 := GetMv("MV_TPGRP7")
Static s_CRIRAT := GetMv("MV_CRIRAT")

Function GFEFIX05()

	Local cMsg       := ""
	Private cLogCont := ""

	If !GFEUFIXCAD("GFEFIX05", {"U_GFE11541"}, @cMsg)
		Help( ,, 'HELP',, cMsg, 1, 0)
		Return
	EndIf


		//-------------------------------------------------------------------
		//Rotinas de processamento
		//-------------------------------------------------------------------
		Processa({|| GFEFIX05P1()},"Processando...", "")

		Processa({|| GFEFIX05P2()},"Processando...", "")

		Processa({|| GFEFIX05P3()},"Processando...", "")


Return Nil

Function GFEFIX05P1()
	//-------Cálculos de Frete
	ProcRegua(0)
	IncProc("Cálculo de Frete")

	dbSelectArea("GWF")
	GWF->( dbSetOrder(1) )
	GWF->( dbGoTop() )
	While !GWF->( Eof() )

		GFEFIXRAT("1")

		cLogCont := ""

		GWF->( dbSkip() )
	EndDo
	GFEUFIXATU("GFEFIX05")

Return

Function GFEFIX05P2()
	//-------Documentos de Frete
	ProcRegua(0)
 	IncProc("Documentos de Frete")

	dbSelectArea("GW3")
	GW3->( dbSetOrder(1) )
	GW3->( dbGoTop() )
	While !GW3->( Eof() )

		GFEFIXRAT("2")

		cLogCont := ""

		GW3->( dbSkip() )
	EndDo
	GFEUFIXATU("GFEFIX05")

Return

Function GFEFIX05P3()
	//-------Contratos com autônomos
	ProcRegua(0)
	IncProc("Contratos de Autônomos")

	dbSelectArea("GW2")
	GW2->( dbSetOrder(1) )
	GW2->( dbGoTop() )
	While !GW2->( Eof() )

		GFEFIXRAT("3")

		cLogCont := ""

		GW2->( dbSkip() )
	EndDo

	GFEUFIXATU("GFEFIX05")

Return

//------------------------------

Static Function GFEFIXRAT(cTpDocto)

    Local cFil
    Local cCdEsp      := ""
    Local cIdFederal := ""
    Local nNrDoc
    Local cSerie
    Local dDtEmiss
    Local dDtContab
    Local nTipoCalc
	Local lBatch       := .F.
    Local nVlrFrete     := 0
    Local nVlrICMS      := 0
    Local nVlrPIS       := 0
    Local nVlrCOFINS    := 0
    Local nVlrPedagio   := 0
    Local nVlInssTerc   := 0
    Local nVlInssEmp    := 0
    Local nVlSestSenat  := 0
    Local nVlrIRRF      := 0
    Local nVlrISS       := 0
    Local retTotais[15]     /*  retTotais[1]  = Total Peso
                                retTotais[2]  = Peso Cubado
                                retTotais[3]  = Total Valor
                                retTotais[4]  = Total Volume
                                retTotais[5]  = Total Unidade
                                retTotais[6]  = Número de Itens
                                retTotais[7]  = Valor do Frete
                                retTotais[8]  = Valor ICMS
                                retTotais[9]  = Valor PIS
                                retTotais[10] = Valor Cofins
                                retTotais[11] = Valor INSS Autonomo
                                retTotais[12] = Valor INSS Empresa
                                retTotais[13] = Valor Sest Senat
                                retTotais[14] = Valor IRRF
                                retTotais[15] = Valor ISS

                            */

    Local cAliDcCarg
    Local lCusto := .F.

    Private cTransp

	Do Case
		/* Calculo - GWF */
		Case cTpDocto == "1"
			cIdFederal	:= ""
			nNrDoc		:= GWF->GWF_NRCALC
			cSerie		:= Space(5)
		/* Docto Frete  */
		Case cTpDocto == "2"
    		cCdEsp		:= GW3->GW3_CDESP
    		cIdFederal	:= GW3->GW3_EMISDF
    		nNrDoc 		:= GW3->GW3_NRDF
    		cSerie     := GW3->GW3_SERDF
    	/* Contrato  */
		Case cTpDocto == "3"
			cIdFederal	 := ""
	  		nNrDoc 		 := GW2->GW2_NRCONT
	EndCase

    aDcCarga := {{"CDTPDC" ,"C",05,0},;
                 {"EMISDC" ,"C",TAMSX3("GU3_CDEMIT")[1],0},;
                 {"SERDC"  ,"C",05,0},;
                 {"CDESP"  ,"C",05,0},;
                 {"NRDC"   ,"C",16,0}}

    cAliDcCarg := GFECriaTab({aDCCarga, {"EMISDC"}})

    Do Case
        /* Calculo - GWF */
        Case cTpDocto == "1"
            cFil        := GWF->GWF_FILIAL
            cIdFederal  := GWF->GWF_TRANSP
            nNrDoc      := GWF->GWF_NRCALC
            cTransp     := Posicione("GU3",1,xFilial("GU3")+GWF->GWF_TRANSP,"GU3_AUTON")
            cSerie      := Space(5)
            dDtEmiss    := GWF->GWF_DTCRIA
            dDtContab   := GWF->GWF_DTCRIA
            nTipoCalc   := GWF->GWF_TPCALC
			nVlrFrete		:= 0
			nVlrPedagio	:= 0
            dbSelectArea("GWI")
            dbSetOrder(1)
            dbSeek(xFilial("GWI")+GWF->GWF_NRCALC)


            While !Eof() .AND.GWI->GWI_FILIAL == xFilial("GWI").AND.GWI->GWI_NRCALC == GWF->GWF_NRCALC
                dbSelectArea("GV2")
                dbSetOrder(1)
                dbSeek(xFilial("GV2")+GWI->GWI_CDCOMP)


                /* Valor Total do Frete */
                If GWI->GWI_TOTFRE == "1"
                    nVlrFrete += GWI->GWI_VLFRET
                EndIf

                /* Pedágio */
                If GV2->GV2_CATVAL == "4"
                    nVlrPedagio += GWI->GWI_VLFRET
                EndIf

                GWI->(DbSkip())
            EndDo

            nVlrICMS   := GWF->GWF_VLICMS
            nVlrISS    := GWF->GWF_VLISS
            nVlrPIS    := GWF->GWF_VLPIS
            nVlrCOFINS := GWF->GWF_VLCOFI

            dbSelectArea("GWH")
            dbSetOrder(1)
            dbSeek(xFilial("GWH")+GWF->GWF_NRCALC)
            While !Eof() .And. xFilial("GWH") == GWH->GWH_FILIAL .And. GWH->GWH_NRCALC == GWF->GWF_NRCALC


                // Verifica se há um documentos de carga por custo, caso houver passa como parâmetro para o rateio.
                If !lCusto
                    lCusto := (Posicione("GV5", 1, xFilial("GV5") + GWH->GWH_CDTPDC, "GV5_FRCTB") == "2")
                EndIf

                RecLock((cAliDcCarg),.T.)
                (cAliDcCarg)->CDTPDC     := GWH->GWH_CDTPDC
                (cAliDcCarg)->EMISDC     := GWH->GWH_EMISDC
                (cAliDcCarg)->SERDC      := GWH->GWH_SERDC
                (cAliDcCarg)->CDESP      := ""
                (cAliDcCarg)->NRDC       := GWH->GWH_NRDC
                MsUnLock(cAliDcCarg)
                dbSelectArea("GWH")
                dbSkip()
            EndDo

        /* Docto Frete  */
        Case cTpDocto == "2"
            cFil        := GW3->GW3_FILIAL
            cCdEsp      := GW3->GW3_CDESP
            cIdFederal  := GW3->GW3_EMISDF
            nNrDoc      := GW3->GW3_NRDF
            cSerie      := GW3->GW3_SERDF
            dDtEmiss    := GW3->GW3_DTEMIS
            nVlrFrete   := GW3->GW3_VLDF
            nVlrPedagio := GW3->GW3_PEDAG
            nTipoCalc   := GW3->GW3_TPDF
            nVlrPIS     := GW3->GW3_VLPIS
            nVlrCOFINS  := GW3->GW3_VLCOF

            If Posicione("GVT",1,xFilial("GVT")+cCdEsp,"GVT_TPIMP") == "1" // ICMS
                nVlrICMS := GW3->GW3_VLIMP
                nVlrISS  := 0
            Else
                nVlrISS  := GW3->GW3_VLIMP
                nVlrICMS := 0
            EndIf



            dbSelectArea("GW4") /*Acessa Tabela Documento de Carga por Documento de Frete*/
            dbSetOrder(1)
            dbSeek(xFilial("GW4")+GW3->GW3_EMISDF+GW3->GW3_CDESP+GW3->GW3_SERDF+GW3->GW3_NRDF+DTOS(GW3->GW3_DTEMIS))
            While !Eof() .AND.;
                xFilial("GW4")  == GW4->GW4_FILIAL .AND.;
                GW3->GW3_EMISDF == GW4->GW4_EMISDF .AND.;
                GW3->GW3_CDESP  == GW4->GW4_CDESP  .AND.;
                GW3->GW3_SERDF  == GW4->GW4_SERDF  .AND.;
                GW3->GW3_NRDF   == GW4->GW4_NRDF   .AND.;
                GW3->GW3_DTEMIS == GW4->GW4_DTEMIS

                If !lCusto
                    lCusto := (Posicione("GV5", 1, xFilial("GV5") + GW4->GW4_TPDC, "GV5_FRCTB") == "2")
                EndIf

                RecLock((cAliDcCarg),.T.)
                (cAliDcCarg)->CDTPDC := GW4->GW4_TPDC
                (cAliDcCarg)->EMISDC := GW4->GW4_EMISDC
                (cAliDcCarg)->SERDC  := GW4->GW4_SERDC
                (cAliDcCarg)->CDESP  := GW4->GW4_CDESP
                (cAliDcCarg)->NRDC   := GW4->GW4_NRDC
                MsUnLock(cAliDcCarg)

                dbSelectArea("GW4")
                dbSkip()
            EndDo

            // Caso haja documentos de carga de 'custo' coloca a situação de recebimento como 'Não enviado' senão 'Não se aplica'.
            RecLock("GW3", .F.)
                If lCusto
                    GW3->GW3_SITREC := "1"
                Else
                    GW3->GW3_SITREC := "6"
                EndIf
            MsUnlock("GW3")

        /* Contrato  */
        Case cTpDocto == "3"
            cFil         := GW2->GW2_FILIAL
            cIdFederal   := GW2->GW2_CDPROP
            nNrDoc       := GW2->GW2_NRCONT
            dDtEmiss     := GW2->GW2_DTCRIA
            nVlrFrete    := (GW2->GW2_VLFRET + GW2->GW2_VLADIC)
            nVlInssTerc  := GW2->GW2_VLINSS
            nVlInssEmp   := GW2->GW2_VLINEM
            nVlSestSenat := GW2->GW2_VLSEST
            nVlrIRRF     := GW2->GW2_VLIRRF
            nVlrISS      := GW2->GW2_VLISS
            cTransp      := "2"

            dbSelectArea("GWF")  /*Acessa Tabela de Calculo de Frete*/
            dbSetOrder(2)
            dbSeek(xFilial("GWF")+GW2->GW2_NRCONT)
            While !Eof() .And. xFilial("GWF") == GWF->GWF_FILIAL .And. GWF->GWF_NRCONT == GW2->GW2_NRCONT
                dbSelectArea("GWH")
                dbSetOrder(1)
                dbSeek(xFilial("GWH")+GWF->GWF_NRCALC)
                While !Eof() .And. xFilial("GWH") == GWH->GWH_FILIAL .And. GWH->GWH_NRCALC == GWF->GWF_NRCALC
                    dbSelectArea("GW1")
                    dbSetOrder(1)
                    If dbSeek(xFilial("GW1")+GWH->GWH_CDTPDC+GWH->GWH_EMISDC+GWH->GWH_SERDC+GWH->GWH_NRDC)


                        If !lCusto
                            lCusto := (Posicione("GV5", 1, xFilial("GV5") + GW1->GW1_CDTPDC, "GV5_FRCTB") == "2")
                        EndIf

                        RecLock((cAliDcCarg),.T.)
                        (cAliDcCarg)->CDTPDC    := GW1->GW1_CDTPDC
                        (cAliDcCarg)->EMISDC    := GW1->GW1_EMISDC
                        (cAliDcCarg)->SERDC     := GW1->GW1_SERDC
                        (cAliDcCarg)->CDESP     := ""
                        (cAliDcCarg)->NRDC      := GW1->GW1_NRDC
                        MsUnLock(cAliDcCarg)
                    Endif
                    dbSelectArea("GWH")
                    dbSkip()
                EndDo
                dbselectArea("GWF")
                dbSkip()
            EndDo

            RecLock("GW2", .F.)
                If lCusto
                    GW2->GW2_SITREC := "1"
                Else
                    GW2->GW2_SITREC := "6"
                EndIf
            MsUnlock("GW2")

    EndCase


    retTotais := GFECaToRa(cAliDcCarg) // Retorna valores de ID 1 a 6

    retTotais[7]  := nVlrFrete
    retTotais[8]  := nVlrICMS
    retTotais[9]  := nVlrPIS
    retTotais[10] := nVlrCOFINS
    retTotais[11] := nVlInssTerc
    retTotais[12] := nVlInssEmp
    retTotais[13] := nVlSestSenat
    retTotais[14] := nVlrIRRF
    retTotais[15] := nVlrISS

    // Ajusta os espaços das variáveis
    cCdEsp      := PADR(cCdEsp, 5)
    cIdFederal  := PADR(cIdFederal, TamSX3("GW3_EMISDF")[1])
    cSerie      := PADR(cSerie, 5)
    nNrDoc      := PADR(nNrDoc, 16)

    // Elimina rateios antigos para este documento
    GFEEliAnt(cTpDocto, cCdEsp, cIdFederal, cSerie, nNrDoc)

    // Geração do rateio

	GFEGFixRat(cTpDocto, cAliDcCarg, cFil, cIdFederal, nNrDoc, cSerie, dDtEmiss, nTipoCalc, retTotais, lBatch, lCusto)


    // Eliminação da tabela temporária
    GFEDelTab(cAliDcCarg)

Return

//------------------------------------------------------------

Function GFEGFixRat(cTpDocto, Tab, cFil, cIdFederal, nNrDoc, cSerie, dDtEmiss, nTipoCalc, retTotais, lBatch, lCusto)

    Local GWMTmp := {} // RECNO dos Registros criados na GWM
    Local nI
    Local aGrupo[7]
    Local cGrupos
    Local cCntaFrtPg // Conta Frete Pagar
    Local cCCusFrtPg // Centro de Custo da Conta Frete Pagar
    Local nTDesp      := {0, 0, 0, 0} /* deTotalDespesa                */
    Local nTICMS      := {0, 0, 0, 0} /* deTotalICMS                   */
    Local nTPIS       := {0, 0, 0, 0} /* deTotalPIS                    */
    Local nTCOFINS    := {0, 0, 0, 0} /* deTotalCOFINS                 */
    Local nTINSSAut   := {0, 0, 0, 0} /* deTotalINSS                   */
    Local nTINSSEmp   := {0, 0, 0, 0} /* deTotalINSSTerc               */
    Local nTSESSEN    := {0, 0, 0, 0} /* deTotalSESTSENAT - SEST SENAT */
    Local nTIRRF      := {0, 0, 0, 0} /* deTotalIRRF                   */
    Local nTISS       := {0, 0, 0, 0} /* deTotalISS                    */
    Local nTPntPc     := 0            /* deTotalPontosPerc             */
    Local nPcMaior    := 0 /* Armazena o Perc. Maior */
    Local recPcMaior  := 0 /* Armazena o Perc. Maior */
    Local dtDtEmiGWM  := dDtEmiss
    Local cContaFrt   := ""
    Local cCentroFrt  := ""
    Local lSemCta     := .F.
    Local cFilDoc

    If cTpDocto == "1" .And. !Empty(GWF->GWF_FILIAL)
        cFilDoc := GWF->GWF_FILIAL
    ElseIf cTpDocto == "2" .And. !Empty(GW3->GW3_FILIAL)
        cFilDoc := GW3->GW3_FILIAL
    ElseIf cTpDocto == "3" .And. !Empty(GW2->GW2_FILIAL)
        cFilDoc := GW2->GW2_FILIAL
    Else
        cFilDoc := cFilAnt
    EndIf


    dbSelectArea(Tab)
    dbSetOrder(1)
    dbGoTop()
    While !Eof()
        dbSelectArea("GW1") // Documento de Carga
        dbSetOrder(1)

        If dbSeek(xFilial("GW1")+(Tab)->CDTPDC+(Tab)->EMISDC+(Tab)->SERDC+(Tab)->NRDC)

            dbSelectArea("GW8") // Item do documento de carga
            dbSetOrder(1)
            dbSeek(xFilial("GW8")+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC)
            While !Eof() .AND. xFilial("GW8") == GW8->GW8_FILIAL .AND. GW8->GW8_CDTPDC == GW1->GW1_CDTPDC .And. ;
                GW8->GW8_EMISDC == GW1->GW1_EMISDC .And. GW8->GW8_SERDC == GW1->GW1_SERDC .And. GW8->GW8_NRDC == GW1->GW1_NRDC

                If GW8->GW8_RATEIO != "1"
                    GW8->( dbSkip() )
                    Loop
                EndIf

				/** Busca código dos grupos conforme os parâmetros MV_TPGRP1 a MV_TPGRP7
				Cada parâmetro deverá conter o código de que valor deverá buscar:
				1 - Filial
				2 - Tipo Operação
				3 - Item do Documento de Carga
				4 - Região Comercial do Destinatário
				5 - Grupo de Cliente do Destinatário
				6 - Série
				7 - Classificação de Frete
				8 - Tipo de Cálculo
				9 -  Informação genérica do item do documento de carga (GW8_INFO1)
				10 - Informação genérica do item do documento de carga (GW8_INFO2)
				11 - Informação genérica do item do documento de carga (GW8_INFO3)
				12 - Informação genérica do item do documento de carga (GW8_INFO4)
				13 - Informação genérica do item do documento de carga (GW8_INFO5)
				14 - Representante Do Documento de Carga
				*/
                aGrupo[1] := GFEVlrGru(s_TPGRP1, cTpDocto, nTipoCalc)
                aGrupo[2] := GFEVlrGru(s_TPGRP2, cTpDocto, nTipoCalc)
                aGrupo[3] := GFEVlrGru(s_TPGRP3, cTpDocto, nTipoCalc)
                aGrupo[4] := GFEVlrGru(s_TPGRP4, cTpDocto, nTipoCalc)
                aGrupo[5] := GFEVlrGru(s_TPGRP5, cTpDocto, nTipoCalc)
                aGrupo[6] := GFEVlrGru(s_TPGRP6, cTpDocto, nTipoCalc)
                aGrupo[7] := GFEVlrGru(s_TPGRP7, cTpDocto, nTipoCalc)


                /* Ajusta os valores dos grupos para realizar a busca na GWM */
                cGrupos := PadR(aGrupo[1], 20) + PadR(aGrupo[2], 20) + PadR(aGrupo[3], 20) + PadR(aGrupo[4], 20) + PadR(aGrupo[5], 20) + PadR(aGrupo[6], 20) + PadR(aGrupo[7], 20)

                dbSelectArea("GWM")
                GWM->( dbSetOrder(1) )
                If !GWM->( dbSeek(xFilial("GWM") + AllTrim(cTpDocto) + PadR((Tab)->CDESP,5) + PadR(cIdFederal, TamSX3("GW3_EMISDF")[1]) + ;
                                 PadR(cSerie,5) + PadR(nNrDoc, 16) + DToS(dtDtEmiGWM) + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + ;
                                 GW1->GW1_NRDC + GW8->GW8_SEQ) )

                    // Caso haja pelo menos um documento de carga de 'custo', todas contas serão provenientes da GUS.
                    If !lCusto

                        rRecNo := GFEObGrCo(aGrupo)

                        If rRecNo != 0
                            dbSelectArea("GUF")
                            GUF->( dbGoTo(rRecNo) )
                            cContaFrt  := GUF->GUF_CTFRET
                            cCentroFrt := GUF->GUF_CCFRET

                            If GUF->GUF_USO == "2" .And. cTpDocto == "1" /* Somente Realização E Cálculo */
                                 GW8->( dbSkip() )
                                Loop
                            EndIf

                        Else

                            lSemCta := .T.
                        EndIf

                    Else

                        dbSelectArea("GUS")
                        GUS->( dbSetOrder(1) )
                        If GUS->( dbSeek(xFilial("GUS") + cFilDoc) )
                            cContaFrt := GUS->GUS_CTFRET
                            cCentroFrt := GUS->GUS_CCFRET

                            If Empty(cContaFrt)
                                lSemCta := .T.
                            EndIf

                        Else

                            lSemCta := .T.
                        EndIf
                    EndIf


                dbSelectArea("GWM")
                RecLock("GWM", .T.)

                GWM->GWM_FILIAL := cFil
                GWM->GWM_TPDOC  := cTpDocto
                GWM->GWM_CDESP  := (Tab)->CDESP
                GWM->GWM_CDTRP  := cIdFederal
                GWM->GWM_SERDOC := cSerie
                GWM->GWM_NRDOC  := nNrDoc        // Número do Documento
                GWM->GWM_NRDC   := GW1->GW1_NRDC // Número do Documento de Carga
                GWM->GWM_SERDC  := GW1->GW1_SERDC
                GWM->GWM_EMISDC := GW1->GW1_EMISDC
                GWM->GWM_CDTPDC := GW1->GW1_CDTPDC
                GWM->GWM_SEQGW8 := GW8->GW8_SEQ
                GWM->GWM_ITEM   := GW8->GW8_ITEM
                GWM->GWM_UNINEG := GW8->GW8_UNINEG
                GWM->GWM_GRPCTB := cGrupos

                If aGrupo[1] != "*"; GWM->GWM_GRP1 := aGrupo[1]; EndIf
                If aGrupo[2] != "*"; GWM->GWM_GRP2 := aGrupo[2]; EndIf
                If aGrupo[3] != "*"; GWM->GWM_GRP3 := aGrupo[3]; EndIf
                If aGrupo[4] != "*"; GWM->GWM_GRP4 := aGrupo[4]; EndIf
                If aGrupo[5] != "*"; GWM->GWM_GRP5 := aGrupo[5]; EndIf
                If aGrupo[6] != "*"; GWM->GWM_GRP6 := aGrupo[6]; EndIf
                If aGrupo[7] != "*"; GWM->GWM_GRP7 := aGrupo[7]; EndIf
            Endif

            If !Empty(dDtEmiss)
                GWM->GWM_DTEMIS := dDtEmiss
            Else
                GWM->GWM_DTEMIS := GW1->GW1_DTEMIS
            EndIf

            GWM->GWM_CTFRET := cContaFrt //GUF->GUF_CTFRET
            GWM->GWM_CCFRET := cCentroFrt //GUF->GUF_CCFRET

            If cTpDocto == "3"
                GWM->GWM_CTINEM := GUF->GUF_CTINEM
                GWM->GWM_CCINEM := GUF->GUF_CCINEM
            Endif

            /* Cálculo ou Documento de Frete */
            If (cTpDocto == "1" .Or. cTpDocto == "2") .And. cTransp <> "1"
                // Contas Contábeis
                GWM->GWM_CTICMS := GUF->GUF_CTICMS
                GWM->GWM_CTPIS  := GUF->GUF_CTPIS
                GWM->GWM_CTCOFI := GUF->GUF_CTCOFI

                // Centro de Custo
                GWM->GWM_CCICMS := GUF->GUF_CCICMS
                GWM->GWM_CCPIS  := GUF->GUF_CCPIS
                GWM->GWM_CCCOFI := GUF->GUF_CCCOFI
            Endif

            dtDtEmiGWM := GWM->GWM_DTEMIS

            MsUnLock("GWM")

            dbSelectArea("GWM")
            GWM->( dbSetOrder(1) )
            If GWM->( dbSeek(xFilial("GWM") + AllTrim(cTpDocto) + PadR((Tab)->CDESP,5) + PadR(cIdFederal, TamSX3("GW3_EMISDF")[1]) + ;
                PadR(cSerie,5) + PadR(nNrDoc, 16) + DToS(dtDtEmiGWM) + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + ;
                GW1->GW1_NRDC + GW8->GW8_SEQ) )

                AAdd(GWMTmp, GWM->( Recno() ))


                /* Cálculo ou Documento de Frete */
                If cTpDocto == "1" .Or. cTpDocto == "2"
                    RecLock("GWM", .F.)

                    //RATEIO POR PESO
                    If retTotais[1] != 0
                        If retTotais[1] >= retTotais[2] .Or. GW8->GW8_PESOC == 0
                            GWM->GWM_VLFRET := Round(retTotais[7] * GW8->GW8_PESOR / retTotais[1], 2)

                            If cTransp <> "1"
                                GWM->GWM_VLICMS := Round(retTotais[8]  * GW8->GW8_PESOR / retTotais[1], 2)
                                GWM->GWM_VLPIS  := Round(retTotais[9]  * GW8->GW8_PESOR / retTotais[1], 2)
                                GWM->GWM_VLCOFI := Round(retTotais[10] * GW8->GW8_PESOR / retTotais[1], 2)
                            EndIf
                        Else

							GWM->GWM_VLFRET := Round(retTotais[7] * GW8->GW8_PESOC / retTotais[2], 2)
                            If cTransp <> "1"
                                GWM->GWM_VLICMS := Round(retTotais[8]  * GW8->GW8_PESOC / retTotais[2], 2)
                                GWM->GWM_VLPIS  := Round(retTotais[9]  * GW8->GW8_PESOC / retTotais[2], 2)
                                GWM->GWM_VLCOFI := Round(retTotais[10] * GW8->GW8_PESOC / retTotais[2], 2)
                            EndIf

                        EndIf
                    Else

                        GWM->GWM_VLFRET := Round(retTotais[7] / retTotais[6], 2)
                        If cTransp <> "1"
                            GWM->GWM_VLICMS := Round(retTotais[8]  / retTotais[6], 2)
                            GWM->GWM_VLPIS  := Round(retTotais[9]  / retTotais[6], 2)
                            GWM->GWM_VLCOFI := Round(retTotais[10] / retTotais[6], 2)
                        EndIf
                    EndIf

                    //RATEIO POR VALOR
                    If retTotais[3] != 0

                        GWM->GWM_VLFRE1 := Round(retTotais[7] * GW8->GW8_VALOR / retTotais[3], 2)
                        If cTransp <> "1"
                            GWM->GWM_VLICM1 := Round(retTotais[8]  * GW8->GW8_VALOR / retTotais[3], 2)
                            GWM->GWM_VLPIS1 := Round(retTotais[9]  * GW8->GW8_VALOR / retTotais[3], 2)
                            GWM->GWM_VLCOF1 := Round(retTotais[10] * GW8->GW8_VALOR / retTotais[3], 2)
                        EndIf
                    Else
                        GWM->GWM_VLFRE1 := Round(retTotais[7] / retTotais[6], 2)
                        If cTransp <> "1"
                            GWM->GWM_VLICM1 := Round(retTotais[8]  / retTotais[6], 2)
                            GWM->GWM_VLPIS1 := Round(retTotais[9]  / retTotais[6], 2)
                            GWM->GWM_VLCOF1 := Round(retTotais[10] / retTotais[6], 2)
                        EndIf
                    EndIf

                    //RATEIO POR VOLUME
                    If retTotais[4] != 0
                        GWM->GWM_VLFRE3 := Round(retTotais[7]  * GW8->GW8_VOLUME / retTotais[4], 2)
                        If cTransp <> "1"
                            GWM->GWM_VLICM3 := Round(retTotais[8]  * GW8->GW8_VOLUME / retTotais[4], 2)
                            GWM->GWM_VLPIS3 := Round(retTotais[9]  * GW8->GW8_VOLUME / retTotais[4], 2)
                            GWM->GWM_VLCOF3 := Round(retTotais[10] * GW8->GW8_VOLUME / retTotais[4], 2)
                        EndIf
                    Else
                        GWM->GWM_VLFRE3 := Round(retTotais[7] / retTotais[6], 2)
                        If cTransp <> "1"
                            GWM->GWM_VLICM3 := Round(retTotais[8]  / retTotais[6], 2)
                            GWM->GWM_VLPIS3 := Round(retTotais[9]  / retTotais[6], 2)
                            GWM->GWM_VLCOF3 := Round(retTotais[10] / retTotais[6], 2)
                        EndIf
                    EndIf

                    //RATEIO POR QUANTIDADE
                    If retTotais[5] != 0
                        GWM->GWM_VLFRE2 := Round(retTotais[7]  * GW8->GW8_QTDE / retTotais[5], 2)
                        If cTransp <> "1"
                            GWM->GWM_VLICM2 := Round(retTotais[8]  * GW8->GW8_QTDE / retTotais[5], 2)
                            GWM->GWM_VLPIS2 := Round(retTotais[9]  * GW8->GW8_QTDE / retTotais[5], 2)
                            GWM->GWM_VLCOF2 := Round(retTotais[10] * GW8->GW8_QTDE / retTotais[5], 2)
                        EndIf
                    Else
                        GWM->GWM_VLFRE2 := Round(retTotais[7] / retTotais[6], 2)
                        If cTransp <> "1"
                            GWM->GWM_VLICM2 := Round(retTotais[8]  / retTotais[6], 2)
                            GWM->GWM_VLPIS2 := Round(retTotais[9]  / retTotais[6], 2)
                            GWM->GWM_VLCOF2 := Round(retTotais[10] / retTotais[6], 2)
                        EndIf
                    EndIf

                        GWM->( MsUnlock() )
                ElseIf cTpDocto == "3" //CONTRATO
                    RecLock("GWM", .F.)

                //RATEIO POR PESO
                If retTotais[1] != 0
                    If retTotais[1] != 0
                        /* retTotais[1] = Total Peso */
                        GWM->GWM_VLFRET := Round(retTotais[7]  * GW8->GW8_PESOR / retTotais[1], 2)
                        GWM->GWM_VLINAU := Round(retTotais[11] * GW8->GW8_PESOR / retTotais[1], 2)
                        GWM->GWM_VLINEM := Round(retTotais[12] * GW8->GW8_PESOR / retTotais[1], 2)
                        GWM->GWM_VLSEST := Round(retTotais[13] * GW8->GW8_PESOR / retTotais[1], 2)
                        GWM->GWM_VLIRRF := Round(retTotais[14] * GW8->GW8_PESOR / retTotais[1], 2)
                        GWM->GWM_VLISS  := Round(retTotais[15] * GW8->GW8_PESOR / retTotais[1], 2)
                    Else
                        GWM->GWM_VLFRET := Round(retTotais[7]  * GW8->GW8_PESOC / retTotais[1], 2)
                        GWM->GWM_VLINAU := Round(retTotais[11] * GW8->GW8_PESOC / retTotais[1], 2)
                        GWM->GWM_VLINEM := Round(retTotais[12] * GW8->GW8_PESOC / retTotais[1], 2)
                        GWM->GWM_VLSEST := Round(retTotais[13] * GW8->GW8_PESOC / retTotais[1], 2)
                        GWM->GWM_VLIRRF := Round(retTotais[14] * GW8->GW8_PESOC / retTotais[1], 2)
                        GWM->GWM_VLISS  := Round(retTotais[15] * GW8->GW8_PESOC / retTotais[1], 2)
                    EndIf
                Else
                    GWM->GWM_VLFRET := Round(retTotais[7]  / retTotais[6], 2)
                    GWM->GWM_VLINAU := Round(retTotais[11] / retTotais[6], 2)
                    GWM->GWM_VLINEM := Round(retTotais[12] / retTotais[6], 2)
                    GWM->GWM_VLSEST := Round(retTotais[13] / retTotais[6], 2)
                    GWM->GWM_VLIRRF := Round(retTotais[14] / retTotais[6], 2)
                    GWM->GWM_VLISS  := Round(retTotais[15] / retTotais[6], 2)
                EndIf

                //RATEIO POR VALOR
                If retTotais[3] != 0
                    GWM->GWM_VLFRE1 := Round(retTotais[7]  * GW8->GW8_VALOR / retTotais[3], 2)
                    GWM->GWM_VLINA1 := Round(retTotais[11] * GW8->GW8_VALOR / retTotais[3], 2)
                    GWM->GWM_VLINE1 := Round(retTotais[12] * GW8->GW8_VALOR / retTotais[3], 2)
                    GWM->GWM_VLSES1 := Round(retTotais[13] * GW8->GW8_VALOR / retTotais[3], 2)
                    GWM->GWM_VLIRR1 := Round(retTotais[14] * GW8->GW8_VALOR / retTotais[3], 2)
                    GWM->GWM_VLISS1 := Round(retTotais[15] * GW8->GW8_VALOR / retTotais[3], 2)
                Else
                    GWM->GWM_VLFRE1 := Round(retTotais[7]  / retTotais[6], 2)
                    GWM->GWM_VLINA1 := Round(retTotais[11] / retTotais[6], 2)
                    GWM->GWM_VLINE1 := Round(retTotais[12] / retTotais[6], 2)
                    GWM->GWM_VLSES1 := Round(retTotais[13] / retTotais[6], 2)
                    GWM->GWM_VLIRR1 := Round(retTotais[14] / retTotais[6], 2)
                    GWM->GWM_VLISS1 := Round(retTotais[15] / retTotais[6], 2)
                EndIf

                //RATEIO POR VOLUME
                If retTotais[4] != 0
                    GWM->GWM_VLFRE3 := Round(retTotais[7]  * GW8->GW8_VOLUME / retTotais[4], 2)
                    GWM->GWM_VLINA3 := Round(retTotais[11] * GW8->GW8_VOLUME / retTotais[4], 2)
                    GWM->GWM_VLINE3 := Round(retTotais[12] * GW8->GW8_VOLUME / retTotais[4], 2)
                    GWM->GWM_VLSES3 := Round(retTotais[13] * GW8->GW8_VOLUME / retTotais[4], 2)
                    GWM->GWM_VLIRR3 := Round(retTotais[14] * GW8->GW8_VOLUME / retTotais[4], 2)
                    GWM->GWM_VLISS3 := Round(retTotais[15] * GW8->GW8_VOLUME / retTotais[4], 2)
                Else
                    GWM->GWM_VLFRE3 := Round(retTotais[7]  / retTotais[6], 2)
                    GWM->GWM_VLINA3 := Round(retTotais[11] / retTotais[6], 2)
                    GWM->GWM_VLINE3 := Round(retTotais[12] / retTotais[6], 2)
                    GWM->GWM_VLSES3 := Round(retTotais[13] / retTotais[6], 2)
                    GWM->GWM_VLIRR3 := Round(retTotais[14] / retTotais[6], 2)
                    GWM->GWM_VLISS3 := Round(retTotais[15] / retTotais[6], 2)
                EndIf

                //RATEIO POR QUANTIDADE
                If retTotais[5] != 0
                    GWM->GWM_VLFRE2 := Round(retTotais[7]  * GW8->GW8_QTDE / retTotais[5], 2)
                    GWM->GWM_VLINA2 := Round(retTotais[11] * GW8->GW8_QTDE / retTotais[5], 2)
                    GWM->GWM_VLINE2 := Round(retTotais[12] * GW8->GW8_QTDE / retTotais[5], 2)
                    GWM->GWM_VLSES2 := Round(retTotais[13] * GW8->GW8_QTDE / retTotais[5], 2)
                    GWM->GWM_VLIRR2 := Round(retTotais[14] * GW8->GW8_QTDE / retTotais[5], 2)
                    GWM->GWM_VLISS2 := Round(retTotais[15] * GW8->GW8_QTDE / retTotais[5], 2)
                Else
                    GWM->GWM_VLFRE2 := Round(retTotais[7]  / retTotais[6], 2)
                    GWM->GWM_VLINA2 := Round(retTotais[11] / retTotais[6], 2)
                    GWM->GWM_VLINE2 := Round(retTotais[12] / retTotais[6], 2)
                    GWM->GWM_VLSES2 := Round(retTotais[13] / retTotais[6], 2)
                    GWM->GWM_VLIRR2 := Round(retTotais[14] / retTotais[6], 2)
                    GWM->GWM_VLISS2 := Round(retTotais[15] / retTotais[6], 2)
                EndIf

                dbSelectArea("GUS")
                dbSetOrder(1)
                If dbSeek(xFilial("GUS") + GWM->GWM_FILIAL)
                    cCntaFrtPg := GUS->GUS_CTFRET
                    cCCusFrtPg := GUS->GUS_CCFRET
                Else
                    cCntaFrtPg := ""
                    cCCusFrtPg := ""
                EndIf
                // Contas Contábeis
                GWM->GWM_CTINAU := cCntaFrtPg
                GWM->GWM_CTSEST := cCntaFrtPg
                GWM->GWM_CTIRRF := cCntaFrtPg
                GWM->GWM_CTISS  := cCntaFrtPg

                // Centro de Custo
                GWM->GWM_CCINAU := cCCusFrtPg
                GWM->GWM_CCSEST := cCCusFrtPg
                GWM->GWM_CCIRRF := cCCusFrtPg
                GWM->GWM_CCISS  := cCCusFrtPg

                GWM->( MsUnLock() )
            EndIf
        EndIf
        GW8->( dbSkip() )
        EndDo   // Item do documento de carga
    EndIf
    dbSelectArea(Tab)
    dbSkip()
EndDo



    For nI := 1 to Len(GWMTmp)
        dbSelectArea("GWM")
        dbGoTo(GWMTmp[nI])

        RecLock("GWM", .F.)

            GWM->GWM_PCRAT := Round(GFEGetRatVal(s_CRIRAT)[4] * 100 / retTotais[7], 2)
            nTPntPc += GWM->GWM_PCRAT

            //Totaliza Peso
            nTDesp[1]    += GWM->GWM_VLFRET
            nTICMS[1]    += GWM->GWM_VLICMS
            nTPIS[1]     += GWM->GWM_VLPIS
            nTCOFINS[1]  += GWM->GWM_VLCOFI
            nTINSSAut[1] += GWM->GWM_VLINAU /* INSS Autonomo */
            nTINSSEmp[1] += GWM->GWM_VLINEM /* INSS Empresa  */
            nTSESSEN[1]  += GWM->GWM_VLSEST /* SEST / SENAT */
            nTIRRF[1]    += GWM->GWM_VLIRRF /* IRRF */
            nTISS[1]     += GWM->GWM_VLISS  /* ISS*/

            //Totaliza Valor

            nTDesp[2]    += GWM->GWM_VLFRE1
            nTICMS[2]    += GWM->GWM_VLICM1
            nTPIS[2]     += GWM->GWM_VLPIS1
            nTCOFINS[2]  += GWM->GWM_VLCOF1
            nTINSSAut[2] += GWM->GWM_VLINA1 /* INSS Autonomo */
            nTINSSEmp[2] += GWM->GWM_VLINE1 /* INSS Empresa  */
            nTSESSEN[2]  += GWM->GWM_VLSES1 /* SEST / SENAT */
            nTIRRF[2]    += GWM->GWM_VLIRR1 /* IRRF */
            nTISS[2]     += GWM->GWM_VLISS1  /* ISS*/

            //Totaliza Quantidade

            nTDesp[3]    += GWM->GWM_VLFRE2
            nTICMS[3]    += GWM->GWM_VLICM2
            nTPIS[3]     += GWM->GWM_VLPIS2
            nTCOFINS[3]  += GWM->GWM_VLCOF2
            nTINSSAut[3] += GWM->GWM_VLINA2 /* INSS Autonomo */
            nTINSSEmp[3] += GWM->GWM_VLINE2 /* INSS Empresa  */
            nTSESSEN[3]  += GWM->GWM_VLSES2 /* SEST / SENAT */
            nTIRRF[3]    += GWM->GWM_VLIRR2 /* IRRF */
            nTISS[3]     += GWM->GWM_VLISS2 /* ISS*/

            //Totaliza Volume

            nTDesp[4]    += GWM->GWM_VLFRE3
            nTICMS[4]    += GWM->GWM_VLICM3
            nTPIS[4]     += GWM->GWM_VLPIS3
            nTCOFINS[4]  += GWM->GWM_VLCOF3
            nTINSSAut[4] += GWM->GWM_VLINA3 /* INSS Autonomo */
            nTINSSEmp[4] += GWM->GWM_VLINE3 /* INSS Empresa  */
            nTSESSEN[4]  += GWM->GWM_VLSES3 /* SEST / SENAT */
            nTIRRF[4]    += GWM->GWM_VLIRR3 /* IRRF */
            nTISS[4]     += GWM->GWM_VLISS3 /* ISS*/

            If GWM->GWM_PCRAT >= nPcMaior
                nPcMaior   := GWM->GWM_PCRAT
                recPcMaior := GWM->(Recno())
            EndIf

        GWM->( MsUnlock() )

     Next nI

    /* Ajustar arredondamento dos valores e do percentual */
    If recPcMaior != 0
        dbSelectArea("GWM")
        dbGoTo(recPcMaior)

        RecLock("GWM", .F.)

            //---Valor do Frete

            // Peso
            If nTDesp[1] != retTotais[7]
                GWM->GWM_VLFRET := GWM_VLFRET - (nTDesp[1] - retTotais[7])
            EndIf

            // Valor
            If nTDesp[2] != retTotais[7]
                GWM->GWM_VLFRE1 := GWM_VLFRE1 - (nTDesp[2] - retTotais[7])
            EndIf

            // Quantidade
            If nTDesp[3] != retTotais[7]
                GWM->GWM_VLFRE2 := GWM_VLFRE2 - (nTDesp[3] - retTotais[7])
            EndIf

            // Volume
            If nTDesp[4] != retTotais[7]
                GWM->GWM_VLFRE3 := GWM_VLFRE3 - (nTDesp[4] - retTotais[7])
            EndIf

            //---Percentual de rateio

            If nTPntPc != 100
                GWM->GWM_PCRAT := GWM_PCRAT - (nTPntPc - 100)
            EndIf

            //---Impostos

            If cTpDocto == "1" .Or. cTpDocto == "2"

                If cTransp <> "1"

                    //---ICMS

                    // Peso
                    If nTICMS[1] != retTotais[8]
                        GWM->GWM_VLICMS := GWM->GWM_VLICMS - (nTICMS[1] - retTotais[8])
                    EndIf

                    // Valor
                    If nTICMS[2] != retTotais[8]
                        GWM->GWM_VLICM1 := GWM->GWM_VLICM1 - (nTICMS[2] - retTotais[8])
                    EndIf

                    // Quantidade
                    If nTICMS[3] != retTotais[8]
                        GWM->GWM_VLICM2 := GWM->GWM_VLICM2 - (nTICMS[3] - retTotais[8])
                    EndIf

                    // Volume
                    If nTICMS[4] != retTotais[8]
                        GWM->GWM_VLICM3 := GWM->GWM_VLICM3 - (nTICMS[4] - retTotais[8])
                    EndIf

                    //---PIS

                    // Peso
                    If nTPIS[1] != retTotais[9]
                        GWM->GWM_VLPIS := GWM->GWM_VLPIS - (nTPIS[1] - retTotais[9])
                    EndIf

                    // Valor
                    If nTPIS[2] != retTotais[9]
                        GWM->GWM_VLPIS1 := GWM->GWM_VLPIS1 - (nTPIS[2] - retTotais[9])
                    EndIf

                    // Quantidade
                    If nTPIS[3] != retTotais[9]
                        GWM->GWM_VLPIS2 := GWM->GWM_VLPIS2 - (nTPIS[3] - retTotais[9])
                    EndIf

                    // Volume
                    If nTPIS[4] != retTotais[9]
                        GWM->GWM_VLPIS3 := GWM->GWM_VLPIS3 - (nTPIS[4] - retTotais[9])
                    EndIf

                    //---COFINS

                    // Peso
                    If nTCOFINS[1] != retTotais[10]
                        GWM->GWM_VLCOFI := GWM->GWM_VLCOFI - (nTCOFINS[1] - retTotais[10])
                    EndIf

                    // Valor
                    If nTCOFINS[2] != retTotais[10]
                        GWM->GWM_VLCOF1 := GWM->GWM_VLCOF1 - (nTCOFINS[2] - retTotais[10])
                    EndIf

                    //  Quantidade
                    If nTCOFINS[3] != retTotais[10]
                        GWM->GWM_VLCOF2 := GWM->GWM_VLCOF2 - (nTCOFINS[3] - retTotais[10])
                    EndIf

                    // Volume
                    If nTCOFINS[4] != retTotais[10]
                        GWM->GWM_VLCOF3 := GWM->GWM_VLCOF3 - (nTCOFINS[4] - retTotais[10])
                    EndIf

                EndIf

            ElseIf cTpDocto == "3"

                //---INSS Autonomo

                // Peso
                If nTInssAut[1] != retTotais[11]
                    GWM->GWM_VLINAU := GWM->GWM_VLINAU - (nTINSSAut[1] - retTotais[11])
                EndIf

                // Valor
                If nTInssAut[2] != retTotais[11]
                    GWM->GWM_VLINA1 := GWM->GWM_VLINA1 - (nTINSSAut[2] - retTotais[11])
                EndIf

                // Quantidade
                If nTInssAut[3] != retTotais[11]
                    GWM->GWM_VLINA2 := GWM->GWM_VLINA2 - (nTINSSAut[3] - retTotais[11])
                EndIf

                // Volume
                If nTInssAut[4] != retTotais[11]
                    GWM->GWM_VLINA3 := GWM->GWM_VLINA3 - (nTINSSAut[4] - retTotais[11])
                EndIf

                //---INSS Embarcador

                // Peso
                If nTInssEmp[1] != retTotais[12]
                    GWM->GWM_VLINEM := GWM->GWM_VLINEM - (nTINSSEmp[1] - retTotais[12])
                EndIf

                // Valor
                If nTInssEmp[2] != retTotais[12]
                    GWM->GWM_VLINE1 := GWM->GWM_VLINE1 - (nTINSSEmp[2] - retTotais[12])
                EndIf

                // Quantidade
                If nTInssEmp[3] != retTotais[12]
                    GWM->GWM_VLINE2 := GWM->GWM_VLINE2 - (nTINSSEmp[3] - retTotais[12])
                EndIf

                // Volume
                If nTInssEmp[4] != retTotais[12]
                    GWM->GWM_VLINE3 := GWM->GWM_VLINE3 - (nTINSSEmp[4] - retTotais[12])
                EndIf

                //---SEST/SENAT

                // Peso
                If nTSESSEN[1] != retTotais[13]
                    GWM->GWM_VLSEST := GWM->GWM_VLSEST - (nTSESSEN[1] - retTotais[13])
                EndIf

                // Valor
                If nTSESSEN[2] != retTotais[13]
                    GWM->GWM_VLSES1 := GWM->GWM_VLSES1 - (nTSESSEN[2] - retTotais[13])
                EndIf

                // Quantidade
                If nTSESSEN[3] != retTotais[13]
                    GWM->GWM_VLSES2 := GWM->GWM_VLSES2 - (nTSESSEN[3] - retTotais[13])
                EndIf

                // Volume
                If nTSESSEN[4] != retTotais[13]
                    GWM->GWM_VLSES3 := GWM->GWM_VLSES3 - (nTSESSEN[4] - retTotais[13])
                EndIf

                //---IRRF

                // Peso
                If nTIRRF[1] != retTotais[14]
                    GWM->GWM_VLIRRF := GWM->GWM_VLIRRF - (nTIRRF[1] - retTotais[14])
                EndIf

                // Valor
                If nTIRRF[2] != retTotais[14]
                    GWM->GWM_VLIRR1 := GWM->GWM_VLIRR1 - (nTIRRF[2] - retTotais[14])
                EndIf

                // Quantidade
                If nTIRRF[3] != retTotais[14]
                    GWM->GWM_VLIRR2 := GWM->GWM_VLIRR2 - (nTIRRF[3] - retTotais[14])
                EndIf

                // Volume
                If nTIRRF[4] != retTotais[14]
                    GWM->GWM_VLIRR3 := GWM->GWM_VLIRR3 - (nTIRRF[4] - retTotais[14])
                EndIf

                //---ISS

                // Peso
                If nTISS[1] != retTotais[15]
                    GWM->GWM_VLISS := GWM->GWM_VLISS - (nTISS[1] - retTotais[15])
                EndIf

                // Valor
                If nTISS[2] != retTotais[15]
                    GWM->GWM_VLISS1 := GWM->GWM_VLISS1 - (nTISS[2] - retTotais[15])
                EndIf

                // Quantidade
                If nTISS[3] != retTotais[15]
                    GWM->GWM_VLISS2 := GWM->GWM_VLISS2 - (nTISS[3] - retTotais[15])
                EndIf

                // Volume
                If nTISS[4] != retTotais[15]
                    GWM->GWM_VLISS3 := GWM->GWM_VLISS3 - (nTISS[4] - retTotais[15])
                EndIf

            EndIf

        GWM->( MsUnlock() )

    EndIf

Return .T.
