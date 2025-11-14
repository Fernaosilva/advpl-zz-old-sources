#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TBICONN.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} MsgBio
Mensagem para ICM e IPI da BioCampo
@author Wilson Jorge Tedokon
@since 18/10/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function MsgBio()
Local aArea      := GetArea()
Local aAreaSB1   := SB1->( GetArea() )
Local aAreaSD2   := SD2->( GetArea() )
Local nPos       := 0
Local cRet       := ""
Local cMsgICM    := ""
Local cMsgIPI    := ""
Local cMsgICMSP  := 'ISENTO DE ICMS CFE ART 41 ANEXO I, CONV ICMS 100/97'
Local cMsgIPISP  := 'IPI SUSPENSO INCISO VI ART 42 RPI - 2002'
Local cMsgICMFSP := 'BASE ICMS RED 60 % CONV ICMS 100/97 COMUN CATI 92 06/11/97'
Local cMsgIPIFSP := 'IPI SUSPENSO INCISO VI ART 42 RPI - 2002'
Local lForaEst   := (SA1->A1_EST <> GetMV("MV_ESTADO"))
Local aMsg       := {;
					{'00011', '23099090', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00001', '30029091', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00012', '30029091', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00014', '30029091', cMsgICMSP, cMsgIPISP, '',         cMsgIPIFSP},;
					{'00018', '30029091', cMsgICMSP, cMsgIPISP, '',         cMsgIPIFSP},;
					{'00019', '30029091', cMsgICMSP, cMsgIPISP, '',         cMsgIPIFSP},;
					{'00020', '30029091', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00021', '30029091', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00022', '30029091', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00023', '30029091', cMsgICMSP, cMsgIPISP, '',         cMsgIPIFSP},;
					{'00024', '30029091', cMsgICMSP, cMsgIPISP, '',         cMsgIPIFSP},;
					{'00025', '30029091', cMsgICMSP, cMsgIPISP, '',         cMsgIPIFSP},;
					{'00026', '30029091', cMsgICMSP, cMsgIPISP, '',         cMsgIPIFSP},;
					{'00013', '30029091', cMsgICMSP, cMsgIPISP, '',         cMsgIPIFSP},;
					{'00027', '30029091', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00028', '30029091', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00029', '30029091', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00002', '30029091', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00030', '30029091', cMsgICMSP, cMsgIPISP, '',         cMsgIPIFSP},;
					{'00031', '30029091', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00032', '31021090', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00033', '31021090', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00034', '31021090', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00035', '30029091', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00036', '30029091', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP},;
					{'00037', '30029091', cMsgICMSP, cMsgIPISP, cMsgICMFSP, cMsgIPIFSP};
					}

dbSelectArea("SD2")
dbSetOrder(1)	
MsSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+"")

While Empty(cMsgICM) .and. Empty(cMsgIPI) .and. SD2->( !Eof() ) .And.;	
							SD2->D2_FILIAL == xFilial("SD2") .And.;
							SD2->D2_SERIE  == SF2->F2_SERIE .And.;
							SD2->D2_DOC    == SF2->F2_DOC   .And.;
							SD2->D2_PESSOA == SF2->F2_PESSOA 
					
	//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
	//쿣erifica a natureza da operacao                                         �
	//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
	dbSelectArea("SB1")
	dbSetOrder(1)
	MsSeek(xFilial("SB1")+SD2->D2_CODPROD)

	nPos := aScan(aMsg,{|x| x[1]+x[2] == AllTrim(SD2->D2_CODPROD)+AllTrim(SB1->B1_NCM)})
	
	If nPos > 0
		If lForaEst
			cMsgICM := aMsg[nPos,5]
			cMsgIPI := aMsg[nPos,6]
		Else
			cMsgICM := aMsg[nPos,3]
			cMsgIPI := aMsg[nPos,4]
		EndIf	
	EndIf
	SD2->( DbSkip() )
EndDo

cRet := cMsgICM + CRLF + cMsgIPI

RestArea(aAreaSD2)
RestArea(aAreaSB1)
RestArea(aArea)

Return cRet
