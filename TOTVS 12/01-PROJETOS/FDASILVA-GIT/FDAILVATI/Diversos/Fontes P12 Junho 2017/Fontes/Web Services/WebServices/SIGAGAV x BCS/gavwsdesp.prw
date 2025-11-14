#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
#DEFINE   USERCODE "MSALPHA"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVWS1DESPºAutor  ³Adilson Soeiro      º Data ³  13/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Testar o Web Service - Despesas.                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao BCS / PROTHEUS-GAV                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVWS1DESP( cDESCRI,cTIMEK,cGrpDESP,cSeqDESP,cIdenDESP,nCodDESP,cMoeda,nValor,cData,nCodCLI,nCodCaso,nQTDE )
      
Local oCad	:= ""
Local cRET  := ""
Local cURL	:= SuperGetMv( "MV_GAVBCSW", .F., "http://af0878:9090/SisjuriWS/DespesaWSService" ) // Endereco URL do servico Web BCS	
oCad		:= WSDespesaWSService():New()

oCad:_URL:= cURL
// use a definicao da linha acima definindo uma URL para este servico ou a linha abaixo como definicao de todos os servicos 
// WsChgURL(@oCad,"DespesaWSService")


	if !oCad:INSEREDESPESA(cdescri,ctimek,cGrpDesp,cSeqDesp,cIdenDESP,nCodDesp,cMoeda,nValor,cData,nCodCli,nCodCaso,nQtde)
      conout("FALHA NO SERVICO NA INCLUSAO")
      conout(GETWSCERROR())
    else
	  cRET:=	upper(oCad:creturn)

	  If "SUCESSO" $ cRET .and. "INCLUS" $ cRET
		Conout("Funcionou!!!!!! Parabens")		
      Else
	 	Conout("Nao Funcionou!!!!!! Veja a licenca")
	 	Conout(cRet)
      EndIf
	EndIf
	
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVWS2DESPºAutor  ³Adilson Soeiro      º Data ³  13/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Excluir   Web Service - Despesas.                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao BCS / PROTHEUS-GAV                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVWS2DESP( cGrpDesp,cSeqDesp,cIdenDESP )
      
Local oCad	:= ""
Local cRET  := ""
Local cURL	:= SuperGetMv("MV_GAVBCSW",.F.,"http://af0878:9090/SisjuriWS/DespesaWSService") // Endereco URL do servico Web BCS	
oCad		:= WSDespesaWSService():New()

oCad:_URL:= cURL
// Use a definicao da linha acima definindo uma URL para este servico ou a linha abaixo como definicao de todos os servicos 
// WsChgURL(@oCad,"DespesaWSService")

	if !oCad:EXCLUIDESPESA( cGrpDesp,cSeqDesp,cIdenDESP )
      conout("FALHA DE SERVICO NA EXCLUSAO")
      conout(GETWSCERROR())
    else
	  cRET:=	upper(oCad:creturn)

	  If "SUCESSO" $ cRET .and. "EXCLUS" $ cRET
		Conout("Funcionou!!!!!! Parabens")		
      Else
	 	Conout("Nao Funcionou!!!!!! Veja a licenca")
	 	Conout(cRet)
      EndIf
	EndIf
	
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVD1bcs  ºAutor  ³Adilson Soeiro      º Data ³  13/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Incluir Despesas no BCS                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao BCS / PROTHEUS-GAV                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVD1BCS(cGRUPO)

Local aArea := GetArea()
Local cGrpDESP
Local cSeqDESP
Local dDataApont
Local cData		:="yyyy-mm-dd" 
Local cCodDESP	:= ""
Local nCodDESP 	:= 0
Local cTIMEK	:= ""
Local cMOEDA	:= ""
Local nVALOR    := 0.00
Local cCodCLI   := ""
Local nCodCLI	:= 0
Local cCodCASO	:= ""
Local nCodCASO  := 0
Local nQTDE		:= 0
Local cDESCRI	:= ""
                     // Traducao Slice = Fatia do codigo de Assunto -> 5 ultimos characteres 
Local nSlice    := 5 // Serah utilizado os 5 ultimos caractes do codigo Assunto no tramento do codigo chave 
Local nSliceAPos:= 1 // Posicao no campo Assunto
Local cSliceASS := ""

cGRUPO	:= strzero( val(cGRUPO),TamSX3("FTI_CODIGO")[1] )

dbselectArea("FTI")
dbSetOrder(2)
dbseek( xFILIAL("FTI") + "3" + cGRUPO )


if !eof()

//	cGRUPO	:= FTI->FTI_CODIGO
//  Thank you
//	GAVWSEDESP( cGRUPO )

	dbselectArea("FTI")
	dbSetOrder(2)

    cGrpDESP := xFILIAL("FTJ") + cGRUPO

//	dbselectArea("FTJ")  // FTJ - CABECALHO DA DESPESA - NENHUMA INFORMACAO UTILIZADA
//  dbSetorder(2)
//	dbseek( cGrpDESP )
//	cTIPODOC := FTJ->FTJ_TIPDOC  // Esta informacao nao sera enviada ao sistema Sisjuri/BCS: 1-Requisicao, 2-Voucher, 3-Doc. Fiscal

	dbselectArea("FSI")
 	dbSetOrder(8)
	dbseek(cGrpDESP)
 
	While FSI->FSI_REFER = cGRUPO .and. !eof() // Para cada grupo + sequencia podem ter "N" Despesas Rateadas

cSeqDESP	:= FSI->FSI_CODDOC		// Sequencia
cIdenDESP	:= FSI->FSI_MSIDEN		// ID
cCodDESP	:= FSI->FSI_TIPOD		// Codigo de despesa (3X)
nCodDesp    := val(cCodDESP)
cTIMEK		:= TRIM(FSI->FSI_TIMEK)
cMOEDA		:= FSI->FSI_MOEDA		// Moeda da despesa
nVALOR		:= FSI->FSI_SALDO * FSI->FSI_VLRUNIT  
dDATAAPONT	:= FSI->FSI_DATA
cDATA		:= subs( DTOS(FSI->FSI_DATA),1,4) + "-" + subs( DTOS(FSI->FSI_DATA),5,2)+ "-" + subs( DTOS(FSI->FSI_DATA),7,2)
cCodCLI		:= FSI->FSI_CODCLI
nCodCLI		:= val(cCodCLI)
cCodCASO	:= FSI->FSI_ASSUNT
//                 a(tamanho original)        + b(hum) - c(slice ->5 ultimos caracteres
	nSliceAPOS := (TamSx3( "FSI_ASSUNT")[1]) +  (1)  - ( nSlice )
	cSliceASS  :=  subs( cCodCASO, nSliceAPOS, nSlice ) 

nCodCASO	:= val(cSliceASS)
nQTDE		:= FSI->FSI_SALDO
cIDIOMA		:= FSI->FSI_IDIORI

//		dbSelectArea("FT2")
//		dbSetOrder(2)
//		dbseek( xFILIAL("FT2") + "FSG" + cCodDESP + " " + cIDIOMA )  // Filial + Entidade + Codigo
//		cDESCRI	:= FT2->FT2_DESCRI	

cDESCRI     := AllTrim(MSMM( FSI->FSI_CODRAT,,,,,,,,,"FTZ"))

		GAVWS1DESP( cDESCRI,cTIMEK,cGRUPO,cSeqDESP,cIdenDESP,nCodDESP,cMoeda,nValor,cData,nCodCLI,nCodCaso,nQTDE )

		dbselectArea("FSI")
		skip
	enddo
endif

RestArea(aArea)
return .T.
                                                                         

//	cDESCRI  := "Teste"			// (48X)
//	cTIMEK  := "RCR"			// (8X) deve ser utilizado a funcao TRIM
//	cGrpDESP:= "000001"			// (6X)
//	cSeqDESP:= "0000 0000 02"	// (10X)
//  cRATEIO := "0000 0009"      // (8X)
//	ncCodDESP:= 1 - 5			// (3X) 005 - Refeicao
// 	cMoeda  := "1"              // "1" Real
//	nValor  := 100.50
//	cDataApon	:= "2008-11-14" // yyyy-mm-aa
//	nCodCli	:= 34               // (6X) 0000 34
//	nCodCASO:= 1 - 10           // (11X)0000 0000 004 
//	nqtde	:= 10
