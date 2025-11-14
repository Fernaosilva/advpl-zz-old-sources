#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSUA700
Browser do PTU LayOut A700

@author  Daher
@version P11
@since   01/07/04 
/*/
//------------------------------------------------------------------- 
Function PLSUA700

Local oDlg
Local nOpcA
Local cComFil
Local lInverte := .F.
Local cQuery   := ""
    
LOCAL cAno
LOCAL cOpeOriBTO
LOCAL cAnoIniBTO
LOCAL cMesIniBTO
LOCAL cPrefixoBTO
LOCAL cNumTitBTO
LOCAL dVencSE1
LOCAL dEmisSE1
LOCAL nValorSE1
LOCAL cArqNom
LOCAL lFoundFAT
LOCAL cPrefDe
LOCAL cPrefAte
LOCAL cTitDe
LOCAL cTitAte
Local cDirNov                                     
Local cFilBD6:=xFilial("BD6")
Local cFilBD7:=xFilial("BD7")
Local cFilSE1:=xFilial("SE1")

Local aCampos:={}
Local cCpoOpeDes :=Space(TamSx3("BBT_OPEDES")[1])

Private Inclui := .T.
Private cUniOri
Private cUniDes
Private cSeq   
Private dDatIni
Private dDtInici
Private dDatFim
Private dDtFinal
Private dDatPag
Private cCoPart

Private nTipEnv
Private nEnviar
Private lEnvia
Private cChavePTU
Private lCheck
Private cGrpIni
Private cGrpFim
Private aLog  := {}
Private aLog1 := {}
Private aLog2 := {}
Private cTpTabCBH := ""   
Private dDataConv := ctod('')
Private aDad510  := {}
Private nValIR   := 0
Private cAliasTrb	:= GetNextAlias()
BTO->(DBSetOrder(1)) // Item de fatura de intercambio eventual
Private alEstru:={}
Private cPerg    := "PLSU07    "
Private cMarca := GetMark( )  
SE1->(DBSetOrder(1)) // Contas a Receber
BD5->(DBSetOrder(1)) // Cabecalho de Guia Ambulatorial
BE4->(DBSetOrder(1)) // Cabecalho de Guia de Internacao
BEJ->(DBSetOrder(1)) // Itens da autorizacao da Internacao
BAU->(DBSetOrder(1)) // Rede de Atendimento
BR8->(DBSetOrder(1)) // Tabela Padrao
BAQ->(DBSetOrder(1)) // Especialidades Medicas
BD4->(DBSetOrder(1)) // Unidade de Saude
BD6->(DBSetOrder(1)) // Item da Nota
BD7->(DBSetOrder(1)) // Part. Hon. Medicos Itens
BB0->(DbSetOrder(4)) // Profissional da Saude
BBF->(DbSetOrder(1)) // Especialidades

AjustaSX1()

If BD7->(FieldPos("BD7_VLRBPF")) == 0
	MsgStop("Criar campo BD7_VLRBPF")
	Return
Endif

If Pergunte(cPerg,.T.)

	cUniOri   	:= mv_par01
	nTipEnv   	:= mv_par02
	nEnviar   	:= mv_par03
	cMesAnoRef 	:= mv_par04
	cMesAnopag 	:= mv_par05
	cDirNov		:= mv_par07
	cTpTabCBH	:= mv_par08
	nTipoNota	:= mv_par09
	nTipoCRDA	:= mv_par10
	nConvert	:= mv_par11
	If nConvert == 2
		SIX->(DbSetOrder(1))
		If ! SIX->(MsSeek("BW02"))
			MsgStop("Para usar a opcao de conversao 'Converter CBHPM' deve ser criado o indice 2 no arquivo BW0(zero) com a chave BW0_FILIAL+BW0_CODPD2+BW0_CODPR2+BW0_CODPD1+BW0_CODPR1")
			Return
		Endif
		If Empty(cTpTabCBH)
			MsgStop("Para se converter para CBHPM deve-se informar o tipo de tabela a que se refere a tabela AMB.")
			Return
		Endif
	Endif

	If "MSSQL"$Upper(TcGetDb())

	
		BeginSql Alias cAliasTrb       
			
			SELECT BD6.R_E_C_N_O_,BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_CODRDA, BD7_NUMLOT,SE2.R_E_C_N_O_ RECSE2
			FROM %table:BD7% BD7
			INNER JOIN %table:BI3% BI3 ON BI3.BI3_FILIAL = %exp:xFilial("BI3")% AND BD7.BD7_CODPLA = BI3.BI3_CODIGO AND BI3.BI3_MODPAG ='1'   AND BI3.%notdel%
			INNER JOIN %table:BD6% BD6 ON BD6.BD6_FILIAL = %exp:xFilial("BD6")% AND BD6.BD6_CODOPE = BD7.BD7_CODOPE AND BD6.BD6_CODLDP = BD7.BD7_CODLDP AND BD6.BD6_CODPEG = BD7.BD7_CODPEG AND BD6.BD6_NUMERO = BD7.BD7_NUMERO AND BD6.BD6_ORIMOV = BD7.BD7_ORIMOV AND BD6.BD6_SEQUEN = BD7.BD7_SEQUEN  AND BD6.%notdel%
			INNER JOIN %table:BA1% BA1 ON BA1.BA1_FILIAL = %exp:xFilial("BA1")%  AND BA1.BA1_CODINT = BD6.BD6_OPEUSR AND BA1.BA1_CODEMP=BD6.BD6_CODEMP AND BA1.BA1_MATRIC=BD6.BD6_MATRIC AND BA1.BA1_TIPREG=BD6.BD6_TIPREG AND BA1.BA1_DIGITO=BD6.BD6_DIGITO AND BA1.BA1_OPEORI<>BA1.BA1_CODINT AND BA1.%notdel%
			INNER  JOIN %table:SE2% SE2 ON SE2.E2_FILIAL =  %exp:xFilial("SE2")%  AND SE2.E2_CODRDA = BD7.BD7_CODRDA  AND SE2.E2_PLLOTE = BD7.BD7_NUMLOT AND  SE2.E2_SALDO = 0 AND  SE2.D_E_L_E_T_= ' ' 
			WHERE BD7.BD7_FILIAL =  %exp:cFilBD7% 		
			AND BD7.BD7_ANOPAG+BD7.BD7_MESPAG  >=  %exp:mv_par04% 
			AND BD7.BD7_ANOPAG+BD7.BD7_MESPAG  <=  %exp:mv_par05% 
			AND BD7.BD7_BLOPAG <> '1'
			AND BD7.BD7_VLRPAG > 0  
			AND BD7.BD7_FASE >= '3'  
			AND BD7.%notdel%               
			AND BD7_CODPEG NOT IN(
				SELECT  BD7_CODPEG	FROM %table:BD7% BD7
				INNER JOIN %table:BI3% BI3 ON BI3.BI3_FILIAL = %exp:xFilial("BI3")% AND BD7.BD7_CODPLA = BI3.BI3_CODIGO AND BI3.BI3_MODPAG ='1'   AND BI3.%notdel%
				INNER JOIN %table:BD6% BD6 ON BD6.BD6_FILIAL = %exp:xFilial("BD6")% AND BD6.BD6_CODOPE = BD7.BD7_CODOPE AND BD6.BD6_CODLDP = BD7.BD7_CODLDP AND BD6.BD6_CODPEG = BD7.BD7_CODPEG AND BD6.BD6_NUMERO = BD7.BD7_NUMERO AND BD6.BD6_ORIMOV = BD7.BD7_ORIMOV AND BD6.BD6_SEQUEN = BD7.BD7_SEQUEN  AND BD6.%notdel%
				INNER JOIN %table:BA1% BA1 ON BA1.BA1_FILIAL = %exp:xFilial("BA1")%  AND BA1.BA1_CODINT = BD6.BD6_OPEUSR AND BA1.BA1_CODEMP=BD6.BD6_CODEMP AND BA1.BA1_MATRIC=BD6.BD6_MATRIC AND BA1.BA1_TIPREG=BD6.BD6_TIPREG AND BA1.BA1_DIGITO=BD6.BD6_DIGITO AND BA1.BA1_OPEORI<>BA1.BA1_CODINT AND BA1.%notdel%
				INNER JOIN %table:SE2% SE2 ON SE2.E2_FILIAL =  %exp:xFilial("SE2")%  AND SE2.E2_CODRDA = BD7.BD7_CODRDA  AND SE2.E2_PLLOTE = BD7.BD7_NUMLOT AND  SE2.E2_SALDO > 0 AND  SE2.D_E_L_E_T_= ' ' 
				WHERE BD7.BD7_FILIAL =  %exp:cFilBD7% 		
				AND BD7.BD7_ANOPAG+BD7.BD7_MESPAG  >=  %exp:mv_par04% 
				AND BD7.BD7_ANOPAG+BD7.BD7_MESPAG  <=  %exp:mv_par05% 
				AND BD7.BD7_BLOPAG <> '1'
				AND BD7.BD7_VLRPAG > 0  
				AND BD7.BD7_FASE >= '3'  
				AND BD7.%notdel%
				AND BD7.BD7_NUMLOT = ' '
				GROUP BY BD7.R_E_C_N_O_,BD6.R_E_C_N_O_,BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_CODRDA, BD7_NUMLOT )              
			GROUP BY  BD6.R_E_C_N_O_,BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_CODRDA, BD7_NUMLOT,SE2.R_E_C_N_O_ 
		Endsql
		
	Else
	
			BeginSql Alias cAliasTrb       
				
				SELECT BD6.R_E_C_N_O_,BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_CODRDA, BD7_NUMLOT,SE2.R_E_C_N_O_ RECSE2
				FROM %table:BD7% BD7
				INNER JOIN %table:BI3% BI3 ON BI3.BI3_FILIAL = %exp:xFilial("BI3")% AND BD7.BD7_CODPLA = BI3.BI3_CODIGO AND BI3.BI3_MODPAG ='1'   AND BI3.%notdel%
				INNER JOIN %table:BD6% BD6 ON BD6.BD6_FILIAL = %exp:xFilial("BD6")% AND BD6.BD6_CODOPE = BD7.BD7_CODOPE AND BD6.BD6_CODLDP = BD7.BD7_CODLDP AND BD6.BD6_CODPEG = BD7.BD7_CODPEG AND BD6.BD6_NUMERO = BD7.BD7_NUMERO AND BD6.BD6_ORIMOV = BD7.BD7_ORIMOV AND BD6.BD6_SEQUEN = BD7.BD7_SEQUEN  AND BD6.%notdel%
				INNER JOIN %table:BA1% BA1 ON BA1.BA1_FILIAL = %exp:xFilial("BA1")%  AND BA1.BA1_CODINT = BD6.BD6_OPEUSR AND BA1.BA1_CODEMP=BD6.BD6_CODEMP AND BA1.BA1_MATRIC=BD6.BD6_MATRIC AND BA1.BA1_TIPREG=BD6.BD6_TIPREG AND BA1.BA1_DIGITO=BD6.BD6_DIGITO AND BA1.BA1_OPEORI<>BA1.BA1_CODINT AND BA1.%notdel%
				INNER JOIN %table:SE2% SE2 ON SE2.E2_FILIAL =  %exp:xFilial("SE2")%  AND SE2.E2_CODRDA = BD7.BD7_CODRDA  AND SE2.E2_PLLOTE = BD7.BD7_NUMLOT AND  SE2.E2_SALDO = 0 AND  SE2.D_E_L_E_T_= ' ' 
				WHERE BD7.BD7_FILIAL =  %exp:cFilBD7% 		
				AND BD7.BD7_ANOPAG||BD7.BD7_MESPAG >=  %exp:mv_par04%    
				AND BD7.BD7_ANOPAG||BD7.BD7_MESPAG <=  %exp:mv_par05% 
				AND BD7.BD7_BLOPAG <> '1'
				AND BD7.BD7_VLRPAG > 0  
				AND BD7.BD7_FASE >= '3'  
				AND BD7.%notdel%               
				AND BD7_CODPEG NOT IN(
					SELECT  BD7_CODPEG	FROM %table:BD7% BD7
					INNER JOIN %table:BI3% BI3 ON BI3.BI3_FILIAL = %exp:xFilial("BI3")% AND BD7.BD7_CODPLA = BI3.BI3_CODIGO AND BI3.BI3_MODPAG ='1'   AND BI3.%notdel%
					INNER JOIN %table:BD6% BD6 ON BD6.BD6_FILIAL = %exp:xFilial("BD6")% AND BD6.BD6_CODOPE = BD7.BD7_CODOPE AND BD6.BD6_CODLDP = BD7.BD7_CODLDP AND BD6.BD6_CODPEG = BD7.BD7_CODPEG AND BD6.BD6_NUMERO = BD7.BD7_NUMERO AND BD6.BD6_ORIMOV = BD7.BD7_ORIMOV AND BD6.BD6_SEQUEN = BD7.BD7_SEQUEN  AND BD6.%notdel%
					INNER JOIN %table:BA1% BA1 ON BA1.BA1_FILIAL = %exp:xFilial("BA1")%  AND BA1.BA1_CODINT = BD6.BD6_OPEUSR AND BA1.BA1_CODEMP=BD6.BD6_CODEMP AND BA1.BA1_MATRIC=BD6.BD6_MATRIC AND BA1.BA1_TIPREG=BD6.BD6_TIPREG AND BA1.BA1_DIGITO=BD6.BD6_DIGITO AND BA1.BA1_OPEORI<>BA1.BA1_CODINT AND BA1.%notdel%
					INNER JOIN %table:SE2% SE2 ON SE2.E2_FILIAL =  %exp:xFilial("SE2")%  AND SE2.E2_CODRDA = BD7.BD7_CODRDA  AND SE2.E2_PLLOTE = BD7.BD7_NUMLOT AND  SE2.E2_SALDO > 0 AND  SE2.D_E_L_E_T_= ' ' 
					WHERE BD7.BD7_FILIAL =  %exp:cFilBD7% 		
					AND BD7.BD7_ANOPAG||BD7.BD7_MESPAG >=  %exp:mv_par04% 
					AND BD7.BD7_ANOPAG||BD7.BD7_MESPAG <=  %exp:mv_par05% 
					AND BD7.BD7_BLOPAG <> '1'
					AND BD7.BD7_VLRPAG > 0  
					AND BD7.BD7_FASE >= '3'  
					AND BD7.%notdel%
					AND BD7.BD7_NUMLOT = ' '
					GROUP BY BD7.R_E_C_N_O_,BD6.R_E_C_N_O_,BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_CODRDA, BD7_NUMLOT )              
			GROUP BY  BD6.R_E_C_N_O_,BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_CODRDA, BD7_NUMLOT,SE2.R_E_C_N_O_ 
		Endsql
	EndIf
	
	If (cAliasTrb)->(EOF())
		( cAliasTrb )->( dbCloseArea() )
		MsgALERT("Não existe dados com esses paramentros informados!")
		Return
	endif 
	
	MsAguarde( {|| GERAA700(cArqNom,nTipoNota,nTipoCRDA,nConvert,nTipEnv,.T.,"BD6->BD6_VLRTPF","BD7->BD7_BLOPAG == '1'",cDirNov,cTpTabCBH) } )
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mensagem de processamento                         		 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  len(aLog) > 0
			PLSCRIGEN(aLog,{{"Mensagem 1","@!",120},{"Mensagem 2","@!",120},{"Mensagem 3","@!",200}},"Ocorrencias no processamento",nil,nil)
		EndIf
		
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GERAA700
Gera A700 

@author  Daher
@version P11
@since   01/07/04 
/*/
//------------------------------------------------------------------- 

Function GERAA700(cArqNom,nTipoNota,nTipoCRDA,nConvert,nTipEnv,lQuery,cCampoTOTPF,cQuebraBD7,cDirNov,cTpTabCBH)


Local nI		:= 0
Local ii		:= 0
Local i			:= 0
Local iBD6		:= 0
Local nPos		:= 0
Local aStru702	:= {}
Local aStru703	:= {}
Local aStru704	:= {}
Local aStru705	:= {}
Local aMatMed	:= {}
Local lAmbula	:= .F.
Local lInterc	:= .F. 
Local cGNT      := "-03"
Local nTotFat  := 0
Local cNomArq  := ""
Local cQuery   := ""
Local cTipGui  := ""
Local cChave   := ""
Local cString  := ""
Local cClasse  := ""
Local cIndCli  := ""
Local cDeiRegra:= ""
Local cR702    := ""
Local cR703    := ""
Local cR704    := ""
Local cR705    := ""
Local cMes     := ""
Local cFatSer  := ""
Local aRetQ    := {}
Local cBDHname := RetSqlName("BDH")
Local cBD6name := RetSqlName("BD6")
Local cBD7name := RetSqlName("BD7")  
LOCAL __cCodPad := GETMV("MV_PLSTBPD")
LOCAL nPosBD7
LOCAL cRdaHm
LOCAL lSipNew
LOCAL lBE4INTSIP
LOCAL aRetPto704
LOCAL aRetPto702
LOCAL aRetPto707
LOCAL aRetPto705
LOCAL cAnoMesAnt
LOCAL cMatAnt     
LOCAL cPadInt
Local cAliasCab
Local nRecBAU
Local nIndBAU
Local lExiProc		:= .F.
Local lDiaria		:= .F.
Local lTemCon		:= .F.
Local nRecBR8   	:= 0
Local nOrdBR8   	:= 0
Local aPacote   	:= {0,0,{},""} 
Local nSlvVco   	:= 0
Local nSlvCco   	:= 0
Local nSlvFco   	:= 0
Local nSlvTad   	:= 0   
Local nSlvTco   	:= 0        
Local nSlvTfi   	:= 0
Local nK			:= 0
Local nJ   		:= 0
Local cUNMEDIDA 	:= "00"
LOCAL cSolicBase	:= ""
Local nRegGerBD6	:= 0
Local cVerTiss  	:= Space(7)
Local cIndAcid  	:= Space(1)	
Local cMotEncer	 	:= Space(2)
Local cCarAtend 	:= '1'
Local cIDRN		 	:= Space(1)
Local cHorFim   	:= ""
Local cTpRegInt 	:= ""
Local cDatProtoc	:= Space(8)
Local cTecUtil  	:= ""
Local cDatAut   	:= ""
Local cCodRefFab	:= Space(60)
Local cDatPagam 	:= ""
Local xHorFim   	:= ""
Local cCnpjFor		:= '00000000000000'
Local cRegAnvis		:= Space(15)
Local cCodUnMed		:= Space(3)
Local cGuiPrTIS 	:= Space(20)
Local cDtHrInt 	:= Space(21) 
Local cDtHrSai 	:= Space(21) 
Local cMatMedGen 	:= Alltrim(GetNewPar("MV_PLOPMPT",""))
Local lBX6Field  	:= 	BX6->(FieldPos("BX6_PAGFOR")) > 0 .And. ;
                   	BX6->(FieldPos("BX6_NOMFOR")) > 0 .And. ;
                   	BX6->(FieldPos("BX6_DREANV")) > 0 .And. ;
                   	BX6->(FieldPos("BX6_NNFFOR")) > 0
Local aRetExec	 	:= {}
Local aRetSol   	:= {}
private cNomExec:= ""
private cTpGuia := ""
//private cUniOri := _cUniOri //tem que ser assim por causa da macro
Private cUniDes
Private dDatBas := dDatabase
Private cCompet
Private cFatura
Private dDatVen
Private dDatEmi
Private nValor
Private cLote
Private cNota
Private cChaNot
Private cTipNot
Private cCodInt
Private cCodEmp
Private cMatric
Private cTipReg
Private cDigito
Private cNomUsr
Private cDtaAte
Private cCodExc
Private cCodCid
Private cTipCon
Private cAteAmb
Private cTipPac
Private cUniHos
Private cCodHos
Private cNomHos
Private cTipAco
Private dDatInt
Private cHorInt
Private dDatAlt
Private cHorAlt
Private cTipAdm
Private cTipSai
Private cCGCHos
Private cTipInt
Private cTipNas
Private cProPri
Private cChaAut
Private cUniPre
Private cCodPre
Private cNomPre
Private cTipPar
Private dDatSer
Private cTipTab
Private cCodPsa
Private nQtdPsa
Private nVlrCob
Private nVCoCob
Private nVFiCob
Private cCodPoA
Private cUniAut
Private cNroAut
Private cUniReq
Private cPreReq
Private cViaAce
Private cCodEsp
Private cTipPre
Private cRecPro
Private cTipPes
Private cCGCPre
Private cPacote
Private cCodAto
Private cFatMul
Private cNotPrg
Private cHorPsa
Private cQtNasViv	:= ""
Private cQtNasMor	:= ""
Private cQtNasVPr	:= ""
Private cQtObiPre	:= ""
Private cQtObiTar	:= ""
Private cCNES       := ""
Private cSgConsPr	:= ""
Private cNrConsPr	:= ""
Private cUFConsPr	:= ""
Private cCNPJReq	:= ""
Private cNomeReq	:= ""
Private cSgConsReq	:= ""
Private cNrConsReq	:= ""
Private cUFConsReq	:= ""
Private cCdEspeReq 	:= ""
Private cTpAtend	:= ""
Private cTpSCSADT	:= ""
Private cGuiPri		:= ""
Private cID_OBT1	:= ""					  
Private cID_OBT2	:= ""					
Private cID_OBT3	:= ""					
Private cID_OBT4	:= ""					
Private cID_OBT5	:= ""					
Private cID_OBT6	:= ""				
Private cID_OBT7	:= ""			
Private cID_OBT8	:= ""						 
Private cID_OBT9	:= ""				
Private cTP_FATURA	:= ""						  
Private cCD_CIDOBT	:= ""					
Private cNR_DECOBT	:= ""						  
Private cNR_VIVO1	:= ""						  
Private cNR_VIVO2	:= ""						  
Private cNR_VIVO3	:= ""						 
Private cNR_VIVO4	:= ""						 
Private cNR_VIVO5	:= ""						  
Private cTP_OBTMULH	:= ""	   
Private cAliCab     := ""
Private cNmExec		:= ""	      
Private nTot_Co	 := 0
Private nTot_Fil := 0       
Private lCposV30 := BE4->(FieldPos("BE4_NASVIV")) > 0 .And. BE4->(FieldPos("BE4_NASMOR")) > 0 .And. BE4->(FieldPos("BE4_NASVPR")) > 0 .And. ;
					BE4->(FieldPos("BE4_OBTPRE")) > 0 .And. BE4->(FieldPos("BE4_OBTTAR")) > 0

Private nQTD_702 := 0
Private nQTD_703 := 0
Private nQTD_704 := 0
Private nQTD_705 := 0
Private nNOT_EXC := 0
Private nNOT_AMB := 0
Private nQTD_SER := 0
Private nTOT_SER := 0
Private aReg704  := {}
Private aR704    := {}

DE9->(DbSetOrder(1))
DE9->(MsSeek(xFilial("DE9")+mv_par06))

If BA0->(FieldPos("BA0_GNT")) > 0
	BA0->(DbSetOrder(1))
	If BA0->(MsSeek(xFilial("BA0")+MV_PAR01)) .And. ! Empty(BA0->BA0_GNT)
		cGNT := BA0->BA0_GNT
	Endif
Endif

lEnvia := .T.

cSeq        := VeNomeA700(MV_PAR01)
cArqNom     := "S" + substr(MV_PAR01,2,3) + cSeq + "." + substr(MV_PAR01,2,3)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se retornou algum registro								         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  (cAliasTrb)->(EOF())
	lEnvia := .F.
Endif

If  lEnvia
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa variaveis        			                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aLog1 := {}
	aLog2 := {}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo temporario 702				                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aStru702,{"Chave","C",031,0}) 
	aadd(aStru702,{"R702" ,"C",419,0})

	cNomArq	 := CriaTrab( aStru702, .T. )
	DbUseArea(.T.,,cNomArq,"R02",.T.)
	R02->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
	DbSelectArea("R02")
	R02->(DbSetorder(1))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo temporario 703				                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aStru703,{"Chave","C",031,0}) 
	aadd(aStru703,{"R703" ,"C",395,0})

	cNomArq	 := CriaTrab( aStru703, .T. )
	DbUseArea(.T.,,cNomArq,"R03",.T.)
	R03->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
	DbSelectArea("R03")
	R03->(DbSetorder(1))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo temporario 704				                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aStru704,{"Chave","C",031,0}) 
	aadd(aStru704,{"R704" ,"C",634,0})
	
	cNomArq	 := CriaTrab( aStru704, .T. )
	DbUseArea(.T.,,cNomArq,"R04",.T.)
	R04->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
	DbSelectArea("R04")
	R04->(DbSetorder(1))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo temporario 705				                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aStru705,{"Chave","C",031,0})
	aadd(aStru705,{"R705" ,"C",151,0})
	
	cNomArq	 := CriaTrab( aStru705, .T. )
	DbUseArea(.T.,,cNomArq,"R05",.T.)
	R05->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
	DbSelectArea("R05")
	R05->(DbSetorder(1))

	cAnoMesAnt := PLSDIMAM(Substr(MV_PAR05,1,4),Substr(MV_PAR05,5,2),"0")
	cCompet    := MV_PAR05
	
	
    nRecR704 := 0
    nVlrR704 := 0
    lRecR704 := .F.
	nRecMat  := 0
	nRecOut  := 0
	nMaiMat  := 0
	nMaiOut  := 0
	
	While ! (cAliasTrb)->(EOF())
		BD6->(DbGoTo((cAliasTrb)->R_E_C_N_O_))

		cUniDes  := BD6->BD6_CODOPE
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mensagem de processamento                                  				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsProcTXT("Processando " + BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN))
		ProcessMessage()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona BD6...                                           				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lAmbula  := .F.
		lInterc  := .F.
		lDiaria  := .F.               
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se eh Ambulatorial...                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  BD6->BD6_ORIMOV == "1" //guia de servico/consulta
			If  BD5->(MsSeek(xFilial("BD5")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
				lAmbula := .T.
				cTipGui := "A"
				cAliCab := "BD5"
				cTpGuia := BD5->BD5_TIPGUI
			Endif
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se eh Internacao...                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  BE4->(MsSeek(xFilial("BE4")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
				
				   nRecBD6  := BD6->(Recno()) 
                   nOrdBD6  := BD6->(IndexOrd()) 
                   nRecBR8  := BR8->(Recno()) 
                   nOrdBR8  := BR8->(IndexOrd()) 
                   
                   BD6->(DbSetOrder(1))
                   If BD6->(MsSeek(xFilial("BD6")+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV)))
	                   While !BD6->(Eof()) .and. xFilial("BD6")+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV) ==;
					          					  BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)
	                      	
	                      	
	                     cQuery := " SELECT COUNT(*) COUNT FROM "+cBD7name+" WHERE "
							cQuery += "   BD7_FILIAL = '"+BD6->BD6_FILIAL+"' AND "
							cQuery += "   BD7_CODOPE = '"+BD6->BD6_CODOPE+"' AND "
							cQuery += "   BD7_CODLDP = '"+BD6->BD6_CODLDP+"' AND "
							cQuery += "   BD7_CODPEG = '"+BD6->BD6_CODPEG+"' AND "
							cQuery += "   BD7_NUMERO = '"+BD6->BD6_NUMERO+"' AND "
							cQuery += "   BD7_ORIMOV = '"+BD6->BD6_ORIMOV+"' AND "
							cQuery += "   BD7_SEQUEN = '"+BD6->BD6_SEQUEN+"' AND "
							cQuery += "   BD7_BLOPAG <> '1' "
														
							cQuery := ChangeQuery(cQuery)
							dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QUERYBD7",.F.,.T.)
										
							If QUERYBD7->COUNT == 0 .or. BD6->BD6_BLOCPA == '1'
								QUERYBD7->(DbCloseArea())
								BD6->(DbSkip())
								Loop
							Else
								QUERYBD7->(DbCloseArea())
	                      	Endif
	                      	
	                      	cCodSer := alltrim(BD6->BD6_CODPRO)
	                      	BR8->(DbSetOrder(3))  
	                      	If BR8->(MsSeek(xFilial("BR8")+cCodSer)) .and. BR8->BR8_TPPROC == '4'
	                      		    lDiaria := .T.
	                      		    exit
	                      	Endif   	
	                      	BD6->(DbSkip())
	                      	
	                   Enddo
                   Endif   	
                   
				   BD6->(DbGoTo(nRecBD6))  
                   BD6->(DbSetOrder(nOrdBD6))
                   BR8->(DbGoTo(nRecBR8))  
                   BR8->(DbSetOrder(nOrdBR8))
            	   
				   If lDiaria
				   		lInterc := .T.
				   		cTipGui := "I"
				   		cAliCab := "BE4"
				   Else
				   		lAmbula := .T.
				   		cTipGui := "A"
				   		cAliCab := "BE4"
				   Endif
			Endif
		Endif
		If  ! lAmbula .and. ! lInterc
			aadd(aLog2,{"   A guia nao foi caracterizada como Ambulatorial nem como internacao. Verificar.","Chave BD6: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)})
			(cAliasTrb2)->(DbSkip())
			Loop
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta vetor com BD6  		                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SE2->(DbGoTo((cAliasTrb)->RECSE2))
		dDatPag     := SE2->E2_VENCTO
		cPrefixo	:= SE2->E2_PREFIXO
		cNumTit		:= SE2->E2_NUM
		dDatEmi  	:= SE2->E2_EMISSAO
		nValor   	:= SE2->E2_VALOR
		
		dDtInici    := VerFaixaData(MV_PAR12,1)  
		dDtFinal    := VerFaixaData(MV_PAR12,2)  
			
		
		nRecnoBD6 := (cAliasTrb)->R_E_C_N_O_
		cChave    := BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)
		aBD6      := {}
		lConsulta := .T.
		lTemCon   := .F.
		lExiProc  := .F. 
		nRecBR8   := BR8->(Recno())
		nOrdBR8   := BR8->(IndexOrd())          
		BR8->(DbSetOrder(1))
		While BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)==cChave .and. ! (cAliasTrb)->(EOF())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se tem algum procedimento que nao eh consulta                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  cTipGui == "A"                                                 
			
				If ! PLSISCON(AllTrim(BD6->BD6_CODPAD),AllTrim(BD6->BD6_CODPRO))
					lConsulta := .F.
				Else
					lTemCon   := .T.
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Tratamento para saber se existe algum procedimento na guia 				 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BR8->(MsSeek(xFilial("BR8")+BD6->BD6_CODPAD+BD6->BD6_CODPRO)) .and. ;
				   BR8->BR8_TPPROC == '0' .and.;
					!PLSISCON(AllTrim(BD6->BD6_CODPAD),AllTrim(BD6->BD6_CODPRO))
					
					lExiProc := .T.
				
				Endif
			
			Endif
			
			aadd(aBD6,BD6->(RECNO()))
			(cAliasTrb)->(DbSkip())
		Enddo
		BR8->(dbGoTo(nRecBR8))
		BR8->(DbSetOrder(nOrdBR8))
		BD6->(dbGoTo(nRecnoBD6))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Alimenta variaveis R702...	                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cLote   := subs(BD6->BD6_CODLDP,3,2)+strzero(val(BD6->BD6_CODPEG),6)
		cNota   := PadR(IF(nTipoNota==1 .Or. Empty(BD6->BD6_NUMIMP),strzero(val(BD6->BD6_NUMERO),11),strzero(val(right(alltrim(BD6->BD6_NUMIMP),11)),11)),20)
		cChaNot := cLote + strzero(val(BD6->BD6_NUMERO),11)
		If  cTipGui == "I"  // Internacao
			cTipNot := "5"
		Else
			If  lConsulta
				cTipNot := "1"  // Consulta
			Else
				cTipNot := "2"  // SADT
			Endif
		Endif

		If BA1->(FieldPos("BA1_MATEDI")) > 0
   		   BA1->(DbSetOrder(2))
		   If BA1->(MsSeek(xFilial("BA1")+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG))) .And. ! Empty(BA1->BA1_MATEDI)
		      cMatAnt := BA1->BA1_MATEDI
		   Else
		      cMatAnt := BD6->BD6_MATANT
		   Endif                        
		Else             
		   cMatAnt := BD6->BD6_MATANT
		Endif  
		
		If  Empty(cMatAnt)
			BA1->(DbSetOrder(2))
			If BA1->(MsSeek(xFilial("BA1")+BD6->(BD6_CODOPE+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG))) 
				cMatAnt := BA1->BA1_CDORIG
			Endif
		Endif	
		cCodInt := if(len(alltrim(cMatAnt))=17,substr(cMatAnt,01,4),"0"+substr(cMatAnt,01,3))
		cCodEmp := if(len(alltrim(cMatAnt))=17,substr(cMatAnt,05,4),substr(cMatAnt,04,4))
		cMatric := if(len(alltrim(cMatAnt))=17,substr(cMatAnt,09,6),substr(cMatAnt,08,6))
		cTipReg := if(len(alltrim(cMatAnt))=17,substr(cMatAnt,15,2),substr(cMatAnt,14,2))
		cDigito := if(len(alltrim(cMatAnt))=17,substr(cMatAnt,17,1),substr(cMatAnt,16,1))
		
		If Empty(cDigito)
			cDigito := Modulo11(cCodInt+cCodEmp+cMatric+cTipReg)
		Endif
		
		cNomUsr := RetPonto(substr(BD6->BD6_NOMUSR+Space(25),1,25))
		
		If cTipGui=="A"
			If  ! empty(&(cAliCab+"->"+cAliCab+"_DATPRO"))
				cDt := substr(dtos(&(cAliCab+"->"+cAliCab+"_DATPRO")),1,4) + "/" + substr(dtos(&(cAliCab+"->"+cAliCab+"_DATPRO")),5,2) + "/" + substr(dtos(&(cAliCab+"->"+cAliCab+"_DATPRO")),7,2)
			Else
				cDt := "0000/00/00"
			Endif
			If  ! empty(&(cAliCab+"->"+cAliCab+"_HORPRO"))
				cHr := StrZero(Val(substr(&(cAliCab+"->"+cAliCab+"_HORPRO"),1,2)), 2, 0) + ":" + StrZero(Val(substr(&(cAliCab+"->"+cAliCab+"_HORPRO"),3,2)), 2, 0) + ":00"+cGNT
			Else
				cHr := "00:00:00"+cGNT
			Endif
			cDtaAte :=  cDt + cHr
		Else
			If  ! empty(&(cAliCab+"->"+cAliCab+"_DATPRO"))
				cDt := substr(dtos(&(cAliCab+"->"+cAliCab+"_DATPRO")),1,4) + "/" + substr(dtos(&(cAliCab+"->"+cAliCab+"_DATPRO")),5,2) + "/" + substr(dtos(&(cAliCab+"->"+cAliCab+"_DATPRO")),7,2)
			Else
				cDt := "0000/00/00"
			Endif
			If  ! empty(&(cAliCab+"->"+cAliCab+"_HORPRO"))
				cHr := StrZero(Val(substr(&(cAliCab+"->"+cAliCab+"_HORPRO"),1,2)), 2, 0) + ":" + StrZero(Val(substr(&(cAliCab+"->"+cAliCab+"_HORPRO"),3,2)), 2, 0) + ":00"+cGNT
			Else
				cHr := "00:00:00"+cGNT
			Endif
			cDtaAte :=  cDt + cHr
		Endif
		
		cCodCid := &(cAliCab+"->"+cAliCab+"_CID")
		
		cCodCid := StrTran(cCodCid,"*","")
		cCodCid := StrTran(cCodCid,"+","")
		cCodCid := StrTran(cCodCid,".","")
		cCodCid := Subs(AllTrim(cCodCid)+Space(06),1,6)
		
		If  empty(cCodCid)
			cCodCid := "Z00   "
		Endif                                        
		
		cAteAmb := IIF(cTipGui=="A" .And. lExiProc  ,"1","2")
		// Boa tarde Guilherme,
		//
		//	O correto entendimento sobre o campo ID_AMBULA é que ele sinaliza que o atendimento foi um tratamento ambulatorial, 
		//  o que normalmente ocorre em Pronto Socorro. 
		//	As únicas validações possíveis via programação para esse campo ID_AMBULA são: para consultas eletivas (1001-4 ou 1010101-2) 
		//  e para internações (presença do 703 e diária) o campo deve ser sempre sinalizado como 2 (não). Para os outros casos, a 
		//  informação é fornecida pelo prestador de serviço da Unimed Prestadora e somente pode ser avaliado através de 
		//  auditoria médica e não automaticamente pelo sistema.	 
		//
		// Atenciosamente
		// Denise Maria Lemes de Almeida 
		// Tecnologia da Informação - Unimed do Brasil 
		// Fone (0xx11) 3265-9838 
		//
		// A linha abaixo foi adicionada devido ao e-mail acima	
		If lExiProc .and. lTemCon
			cAteAmb := "2"
		Endif
		//O atendimento SOMENTE pode ser ambulatorial caso nao seja uma consulta e nao seja uma GIH
		    
		Do Case
			Case BD6->BD6_TIPCON == '1'//primeira
				cTipCon := '0'
			Case BD6->BD6_TIPCON == '2' //segmento
				cTipCon := '2'
			Case BD6->BD6_TIPCON == '3'//pre-natal
		   		cTipCon := '3'
			Otherwise
				cTipCon := '0'
		EndCase
		
		cTipPac := IIF(cTipGui=="A" .and. cAliCab == "BD5" ,strzero(val(BD5->BD5_TIPPAC),1),"1")
 	    
 	    If ExistBlock("PLS70007")
           aRetPto707 := ExecBlock("PLS70007",.F.,.F.,{cTipCon})
           If ValType(aRetPto707) == "A" .And. Len(aRetPto707) >= 1
               cTipCon := aRetPto707[1]
          Endif   
        Endif   
        
		If  ! cTipPac $ "1,2,3,4,5,6,7,8"
		    cTipPac := "1"
		Endif  

		If cTipGui=="A"  
			If cAliCab == "BD5"
				cTpSCSADT  := BD5->BD5_TIPSAI
			Else
				cTpSCSADT  := "5"
			Endif
		Else
			cTpSCSADT := Space(1)
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Alimenta variaveis R703...	                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTipNas    := "00" // Tipo de Internacao Obstetrica
		cQtNasViv  := "00" // Nascidos Vivos a Termo
		cQtNasMor  := "00" // Nascidos Mortos
		cQtNasVPr  := "00" // Nascidos Vivos Prematuros
		cQtObiPre  := "0"  // Obito Neonatal precoce
		cQtObiTar  := "0"  // Obito Neonatal Tardio
		cID_OBT1   := "N"					  
		cID_OBT2   := "N"					
		cID_OBT3   := "N"					
		cID_OBT4   := "N"					
		cID_OBT5   := "N"					
		cID_OBT6   := "N"				
		cID_OBT7   := "N"			
		cID_OBT8   := "N"						 
		cID_OBT9   := "N"				
		cTP_FATURA := "1"						  
		cCD_CIDOBT := Space(6)					
		cNR_DECOBT := Space(7)						  
		cNR_VIVO1  := Space(15)						  
		cNR_VIVO2  := Space(15)
		cNR_VIVO3  := Space(15)
		cNR_VIVO4  := Space(15)
		cNR_VIVO5  := Space(15)
		cTP_OBTMULH:= "1"				      

		If cTipGui == "A"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava a senha de Autorizacao...                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cNroAut := strzero(val(&(cAliCab+"->"+cAliCab+"_NRAOPE")),9)
			If  val(cNroAut) > 0
				cUniAut := cCodInt
				cCodExc := "L"
			Else
				cUniAut := "0000"
				cCodExc := "0"
			EndIf

		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava a senha de Autorizacao...                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  ! empty(&(cAliCab+"->"+cAliCab+"_NRAOPE"))
				cNroAut := strzero(val(&(cAliCab+"->"+cAliCab+"_NRAOPE")),9)
			Else                                              // Botucatu pediu que buscasse no NRAEMP qdo NRAOPE estivesse vazio ??? AGS
				cNroAut := strzero(val(&(cAliCab+"->"+cAliCab+"_NRAEMP")),9)   // Rever este caso para os demais clientes ??? AGS
			Endif
			If  val(cNroAut) > 0
				cUniAut := cCodInt
				cCodExc := "C"
			Else
				cUniAut := "0000"
				cCodExc := "0"
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Busca procedimento principal na Autorizacao...                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cChaAut := xFilial("BEJ") + BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)
			cProPri := Space(8)
			
			BEJ->(MsSeek( cChaAut ))
			
			While (xFilial("BEJ") + BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT))==cChaAut .and. ! BEJ->(EOF())
				
				If  BEJ->BEJ_PROPRI == "1"
					cProPri := BEJ->BEJ_CODPRO
				Endif
				
				BEJ->(DbSkip())
			Enddo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona a RDA...			                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  BAU->(MsSeek( xFilial("BAU")+BE4->BE4_CODRDA ))
				cCGCHos := strzero(val(BAU->BAU_CPFCGC),14)
			Else
				cCGCHos := replicate("0",14)
			Endif
			cUniHos := BE4->BE4_OPERDA
			
			If  nTipoCRDA == 1
				cCodHos := strzero(val(BE4->BE4_CODRDA),8)
			Else
				If  Empty(BAU->BAU_CONREG)
					cCodHos := "00" + BAU->BAU_CODIGO
				Else
					cCodHos := "00" + StrZero(Val(BAU->BAU_CONREG),6)
				Endif
			Endif
			cNomHos := RetPonto(substr(BE4->BE4_NOMRDA+Space(25),1,25))

			cTipAco := IIF(strzero(val(BE4->BE4_PADINT),1) == "1","B ","A ")
			
			If AllTrim(cTipAco) == "A"
			   cFatMul := "0100"
			Else
			   cFatMul := "0200"
			Endif   
			
			
			
			If !Empty(BE4->BE4_DTFIMF) 
								 
					cDtHrInt := substr(dtos(BE4->BE4_DTINIF),1,4) + "/" +; 
						Substr(dtos(BE4->BE4_DTINIF),5,2) + "/" + ;
						Substr(dtos(BE4->BE4_DTINIF),7,2)       + ;
			 			Substr(BE4->BE4_HRINIF,1,2)+":"+ ;
						Substr(BE4->BE4_HRINIF,3,2)+":"+ ;
						Iif(Len(ALLTRIM(BE4->BE4_HRINIF)) >5, Substr(BE4->BE4_HRINIF,5,2),"00")+cGNT   
	
					
					cDtHrSai := substr(dtos(BE4->BE4_DTFIMF),1,4) + "/" +;
						Substr(dtos(BE4->BE4_DTFIMF),5,2) + "/" +;
						Substr(dtos(BE4->BE4_DTFIMF),7,2)		  +;  
						Substr(BE4->BE4_HRFIMF,1,2)+":"+ ;
						Substr(BE4->BE4_HRFIMF,3,2)+":"+ ;
						Iif(Len(ALLTRIM(BE4->BE4_HRFIMF)) >5, Substr(BE4->BE4_HRFIMF,5,2),"00")+cGNT 
 
			
			
			
			// Nao achei Data Inicio/Fim de Faturamento, uso Data de Internacao/Alta    
			Else  
			
			    cDtHrInt := Substr(dtos(BE4->BE4_DATPRO),1,4) + "/" +; 
			    	Substr(dtos(BE4->BE4_DATPRO),5,2) + "/" + ;
			    	Substr(dtos(BE4->BE4_DATPRO),7,2)       + ;
			    	Substr(BE4->BE4_HORPRO,1,2)+":"+ ;
			    	Substr(BE4->BE4_HORPRO,3,2)+":"+ ;
			    	Iif(Len(ALLTRIM(BE4->BE4_HORPRO)) >5, Substr(BE4->BE4_HORPRO,5,2),"00")+cGNT   
		
				
				cDtHrSai := Substr(dtos(BE4->BE4_DTALTA),1,4) + "/" +; 
					Substr(dtos(BE4->BE4_DTALTA),5,2) + "/" +;
			    	Substr(dtos(BE4->BE4_DTALTA),7,2)		  +;
			    	Substr(BE4->BE4_HRALTA,1,2)+":"+ ;
			    	Substr(BE4->BE4_HRALTA,3,2)+":"+ ;
			    	Iif(Len(ALLTRIM(BE4->BE4_HRFIMF)) >5, Substr(BE4->BE4_HRFIMF,5,2),"00")+cGNT 
			    
			EndIf
			
			dDatInt := BE4->BE4_DATPRO
			cHorInt := BE4->BE4_HORPRO
			dDatAlt := BE4->BE4_DTALTA
			cHorAlt := BE4->BE4_HRALTA

			If  alltrim(BE4->BE4_TIPADM) == "6"
				cTipAdm := "0"
			Else
				If  alltrim(BE4->BE4_TIPADM) $ "0,1,2,3"
					cTipAdm := alltrim(BE4->BE4_TIPADM)
				Else
					cTipAdm := "0"
				Endif
			Endif   
			
			BIY->(DbSetOrder(1))
			If BIY->(MsSeek(xFilial("BIY")+BE4->BE4_CODOPE+BE4->BE4_TIPALT))
				If  BIY->(FieldPos("BIY_MOTSAI")) > 0 .and. !Empty(BIY->BIY_MOTSAI)
					cTipSai := strzero(val(BIY->BIY_MOTSAI),2)
				Else
					cTipSai := If(empty(BE4->BE4_TIPALT),"11",strzero(val(BE4->BE4_TIPALT),2))
				Endif
			Else
				cTipSai := If(empty(BE4->BE4_TIPALT),"11",strzero(val(BE4->BE4_TIPALT),2))
			Endif

			If ExistBlock("PLS700EX")
			   cTipInt := ExecBlock("PLS700EX",.F.,.F.,{ BE4->BE4_GRPINT, BE4->BE4_TIPINT })
			Else
				If BQR->(FieldPos("BQR_CODEDI")) > 0
					BQR->(dbSetOrder(1))
					If BQR->(MsSeek(xFilial("BQR")+BE4->(BE4_GRPINT+BE4_TIPINT)))
						cTipInt := AllTrim(BQR->BQR_CODEDI)
					Else
						cTipInt := " "
					EndIf
				Else
				   	Do Case
				      Case BE4->BE4_GRPINT == "1" .And. BE4->BE4_TIPINT == "01"
				           cTipInt := "1" // Internacao Clinica
			    	  Case BE4->BE4_GRPINT == "1" .And. BE4->BE4_TIPINT == "02"
				           cTipInt := "6" // Pediatrica
				      Case BE4->BE4_GRPINT == "1" .And. BE4->BE4_TIPINT == "03"
				           cTipInt := "7" // Psiquiatrica
				      Case BE4->BE4_GRPINT == "1" .And. BE4->BE4_TIPINT == "05"
				           cTipInt := "3" // Internacao Obstetrica
				      Case BE4->BE4_GRPINT == "2" .And. BE4->BE4_TIPINT == "01"
				           cTipInt := "2" // Internacao Cirurgica
				      Case BE4->BE4_GRPINT == "2" .And. BE4->BE4_TIPINT == "03"
				           cTipInt := "3" // Internacao Obstetrica
			    	  Otherwise
			        	   cTipInt := BE4->BE4_GRPINT + "." + BE4->BE4_TIPINT
				   	EndCase        
				EndIf
			EndIf

			If  ! cTipInt $ "1,2,3,6,7"
                aadd(aLog2,{"   Tipo Internacao invalida: " + cTipInt,"Chave BE4: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
                cTipInt := "0"
            Endif
			cTP_FATURA := Iif(BE4->BE4_TIPFAT == "T",'1','2')
			cCD_CIDOBT := left(BE4->BE4_CIDOBT,6)					
			cNR_DECOBT := left(BE4->BE4_NRDCOB,7)			
			cTpRegInt  := BE4->BE4_REGINT
								
			cTP_OBTMULH:= strzero(val(BE4->BE4_OBTMUL),1)				      
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³                          	                                             ³
			//³ Angelo - 20/10/2005                                                      ³
			//³ O BE4_TIPNAS teve o tamanho alterado de 2 para 4 em funcao da nova       ³
			//³ versao do SIP, porem o PTU continuou como era antes.                     ³
			//³ Esta alteracao sera revista para manter a compatibilidade com o PTU.     ³
			//³ A alteracao abaixo foi feita (de forma temporaria) porque Botucatu ja    ³
			//³ havia feito a alteracao do tamanho do campo.                             ³
			//³ Isto esta na lista de bops.                                              ³
			//³                          	                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lCposV30
		            If cTipInt == "3"  // Internacao Obstetrica
						cTipNas	:= strzero(val(BE4->BE4_TIPNAS),2)
						If  ! cTipNas $ "00,01,02,03,04,05,06,07,08,09,10,11,12"
		        	        aadd(aLog2,{"   Tipo Nascimento invalido: " + cTipNas,"Chave BE4: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			                PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			            Endif
						cQtNasViv := StrZero(BE4->BE4_NASVIV, 2, 0) // Nascidos Vivos a Termo
						cQtNasMor := StrZero(BE4->BE4_NASMOR, 2, 0) // Nascidos Mortos
						cQtNasVPr := StrZero(BE4->BE4_NASVPR, 2, 0) // Nascidos Vivos Prematuros
						cQtObiPre := StrZero(BE4->BE4_OBTPRE, 1, 0) // Obito Neonatal precoce
						cQtObiTar := StrZero(BE4->BE4_OBTTAR, 1, 0) // Obito Neonatal Tardio
						Do Case 
							Case cTipNas == '01'// Em Gestacao
								cID_OBT1   := "S"					
							Case cTipNas == '02'// Aborto
								cID_OBT2   := "S"					
							Case cTipNas == '06'// Transtorno materno relacionado a gravidez
								cID_OBT3   := "S"					
							Case cTipNas == '07'// Complic. Puerperio
								cID_OBT4   := "S"
							Case cTipNas == '08'	// Atend. ao RN na sala de parto				
								cID_OBT5   := "S"					
							Case cTipNas == '09'// Complicacao Neonatal
								cID_OBT6   := "S"				
							Case cTipNas == '10'// Bx. Peso < 2,5 Kg
								cID_OBT7   := "S"
							Case cTipNas == '11'	 // Parto Cesareo		
								cID_OBT8   := "S"
							Case cTipNas == '12'	// Parto Normal					 
								cID_OBT9   := "S"
							Case cTipNas $ '03,04,05' .and. (val(BE4->BE4_TIPPAR) ==  1 .or. val(strtran(BE4->BE4_TIPPAR,"1.","")) ==  1)//parto normal
								cID_OBT9   := "S"
							Case cTipNas $ '03,04,05' .and. (val(BE4->BE4_TIPPAR) ==  2 .or. val(strtran(BE4->BE4_TIPPAR,"1.","")) ==  2)//parto cesaria
								cID_OBT8   := "S"
							Case cTipNas $ '03,04,05' .and. (val(BE4->BE4_TIPPAR) ==  3 .or. val(strtran(BE4->BE4_TIPPAR,"1.","")) ==  3 .or. BE4->BE4_ATENRN == '1')//Atend. ao RN na sala de parto                                   
         						cID_OBT5   := "S"							
						EndCase     
						//novos campos criados no TISS                						
						If BE4->(FieldPos("BE4_EMGEST")) > 0 .and. BE4->BE4_EMGEST == '1'
							cID_OBT1   := "S"
						Endif
						If BE4->(FieldPos("BE4_ABORTO")) > 0 .and. BE4->BE4_ABORTO == '1'
							cID_OBT2   := "S"
						Endif     
						If BE4->(FieldPos("BE4_TRAGRA")) > 0 .and. BE4->BE4_TRAGRA == '1'
							cID_OBT3   := "S"
						Endif       
						If BE4->(FieldPos("BE4_COMURP")) > 0 .and. BE4->BE4_COMURP == '1'
							cID_OBT4   := "S"
						Endif       
						If BE4->(FieldPos("BE4_ATESPA")) > 0 .and. BE4->BE4_ATESPA == '1'
							cID_OBT5   := "S"
						Endif     
						If BE4->(FieldPos("BE4_COMNAL")) > 0 .and. BE4->BE4_COMNAL == '1'
							cID_OBT6   := "S"
						Endif       
						If BE4->(FieldPos("BE4_BAIPES")) > 0 .and. BE4->BE4_BAIPES == '1'
							cID_OBT7   := "S"
						Endif       
						If BE4->(FieldPos("BE4_PARCES")) > 0 .and. BE4->BE4_PARCES == '1'
							cID_OBT8   := "S"
						Endif                 
						If BE4->(FieldPos("BE4_PATNOR")) > 0 .and. BE4->BE4_PATNOR == '1'
							cID_OBT9   := "S"
						Endif       									
						cNR_VIVO1  := padr(alltrim(BE4->BE4_NRDCNV),15)        
						cNR_VIVO2  := Space(15)
						cNR_VIVO3  := Space(15)
						cNR_VIVO4  := Space(15)
						cNR_VIVO5  := Space(15)							
					Else
						cTipNas   := "00" // Tipo de Internacao Obstetrica
						cQtNasViv := "00" // Nascidos Vivos a Termo
						cQtNasMor := "00" // Nascidos Mortos
						cQtNasVPr := "00" // Nascidos Vivos Prematuros
						cQtObiPre := "0"  // Obito Neonatal precoce
						cQtObiTar := "0"  // Obito Neonatal Tardio
						cID_OBT1  := "N"					  
						cID_OBT2  := "N"					
						cID_OBT3  := "N"					
						cID_OBT4  := "N"					
						cID_OBT5  := "N"					
						cID_OBT6  := "N"				
						cID_OBT7  := "N"			
						cID_OBT8  := "N"						 
						cID_OBT9  := "N"				
						cNR_VIVO1  := Space(15)						  
						cNR_VIVO2  := Space(15)
						cNR_VIVO3  := Space(15)
						cNR_VIVO4  := Space(15)
						cNR_VIVO5  := Space(15)							
					EndIf
			Else
				cTipNas	:= strzero(val(BE4->BE4_TIPNAS),1)
				If  ! cTipNas $ "0,1,2,3,4,5,6"
					aadd(aLog2,{"   Tipo Nascimento invalido: " + cTipNas,"Chave BE4: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
				    PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
				Endif
			Endif 			
		Endif	

		If cTipGui == "A"
			cAliasCab := "BD5"
		Else
			cAliasCab := "BE4"
		EndIf

		cSgConsReq := PadR(&(cAliasCab + "->" + cAliasCab + "_SIGLA"), 12)
		cNrConsReq := PadR(&(cAliasCab + "->" + cAliasCab + "_REGSOL"), 15)
		cUFConsReq := PadR(&(cAliasCab + "->" + cAliasCab + "_ESTSOL"), 2)
		cNomeReq   := RetPonto(PadR(&(cAliasCab + "->" + cAliasCab + "_NOMSOL"), 40))
		cSolicBase := &(cAliasCab + "->" + cAliasCab + "_ESTSOL")+&(cAliasCab + "->" + cAliasCab + "_REGSOL")+&(cAliasCab + "->" + cAliasCab + "_SIGLA")
		If ! Empty(cSolicBase)
		   If BB0->(MsSeek(xFilial("BB0")+cSolicBase))
			   cCNPJReq := StrZero(Val(BB0->BB0_CGC), 14, 0)
		   Else
   		       cCNPJReq := Space(14)
		   EndIf
		Else
   		   cCNPJReq := Space(14)
		Endif   
		
		BB0->(dbSetOrder(4))
		
		cNomExec := ""          

	    If !Empty(&(cAliasCab+"->"+cAliasCab+"_REGEXE")) .And. BB0->( MsSeek(xFilial("BB0") + AllTrim(&(cAliasCab+"->"+cAliasCab+"_ESTEXE")) + AllTrim(&(cAliasCab+"->"+cAliasCab+"_REGEXE")) ))
			cNomExec  := AllTrim(BB0->BB0_NOME)	
		EndIf
		
		cNomExec  := RetPonto(PadR(cNomExec,40))		

		nRecBAU := BAU->(RecNo())
		nIndBAU := BAU->(IndexOrd())
			          
		BAU->(DbSetOrder(5))
		BAU->(MsSeek(xFilial("BAU")+&(cAliasCab + "->" + cAliasCab + "_CDPFSO"), .F.))

		If ! Empty(cSgConsReq) .And. ! ( AllTrim(cSgConsReq) $ "CRAS,COREN,CRF,CREFIT,CRM,CRV,CRN,CRO,CRP,OUT" )
		   cSgConsReq := PadR(BAU->BAU_SIGLCR, 12)
              If ! Empty(cSgConsReq) .And. ! ( AllTrim(cSgConsReq) $ "CRAS,COREN,CRF,CREFIT,CRM,CRV,CRN,CRO,CRP,OUT" )
		      cSgConsReq := PadR("OUT", 12)
		      Conout("SIGAPLS - PLSUA700 - BD7_SIGLA invalido ["+Alltrim(&(cAliasCab + "->" + cAliasCab + "_SIGLA"))+"] Guia "+&(cAliasCab + "->(" + cAliasCab + "_CODLDP+" + cAliasCab + "_CODPEG+" + cAliasCab + "_NUMERO)"))
		   Endif
		Endif 
				
		If ! ( AllTrim(cSgConsReq) $ "CRAS,COREN,CRF,CREFIT,CRM,CRV,CRN,CRO,CRP,OUT" )
		      cSgConsReq := PadR("OUT", 12)
		      Conout("SIGAPLS - PLSUA700 - BD7_SIGLA invalido ["+Alltrim(&(cAliasCab + "->" + cAliasCab + "_SIGLA"))+"] Guia "+&(cAliasCab + "->(" + cAliasCab + "_CODLDP+" + cAliasCab + "_CODPEG+" + cAliasCab + "_NUMERO)"))
		Endif
		
		If empty(cNrConsReq) .and. Val(AllTrim(DE9->DE9_VERLAY)) >= 3
		   cNrConsReq := PadR(BAU->BAU_CONREG, 15)
		   If Empty(cNrConsReq) .And. cTipNot <> "1"
				aAdd(aLog2, {"   Nr Conselho Solicitante em branco","Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
		    	PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
		   EndIf
		Endif   
				
		If empty(cUFConsReq) .and. Val(AllTrim(DE9->DE9_VERLAY)) >= 3
		   cUFConsReq := PadR(BAU->BAU_ESTCR, 2)
		   If Empty(cUFConsReq) .And. cTipNot <> "1"
				aAdd(aLog2, {"   UF Conselho Solicitante em branco","Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
		    	PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
		   EndIf
		Endif   
			
		If Empty(cNomeReq) .and. Val(AllTrim(DE9->DE9_VERLAY)) >= 3
		   cNomeReq := RetPonto(PadR(BAU->BAU_NOME, 40))
		   If Empty(cNomeReq) .And. cTipNot <> "1"
				aAdd(aLog2, {"   Nome Solicitante em branco","Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
		    	PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
		   EndIf
		   
		   If cTipNot == "1" .And. ! Empty(cNomeReq)
		      cNomeReq := Space(40)
		   Endif   
		Endif   
		
		If Empty(cCNPJReq) .and. Val(AllTrim(DE9->DE9_VERLAY)) >= 3
		   cCNPJReq := PadL(BAU->BAU_CPFCGC, 14, "0")
		   If Empty(Val(cCNPJReq)) .And. cTipNot <> "1"
				aAdd(aLog2, {"   CPF/CGC Solicitante em branco","Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
		    	PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
		   EndIf       
		   
		   If cTipNot == "1"
   		      cCNPJReq := Space(14)
   		   Endif   
		Endif   
			                  
		If Val(AllTrim(DE9->DE9_VERLAY)) >= 3
			BBF->(MsSeek(xFilial("BBF")+BAU->BAU_CODIGO+&(cAliasCab + "->" + cAliasCab + "_OPERDA")))      // busca a primeira especialidade da rda
			If  BAQ->(MsSeek( xFilial("BAQ")+&(cAliasCab + "->" + cAliasCab + "_OPERDA")+SubStr(BBF->BBF_CODESP,5,3)))  // busca o codigo da especialidade para PTU
				cCdEspeReq := StrZero(Val(BAQ->BAQ_INTERC),2)
			Else
				cCdEspeReq := Replicate("0",2)
				If cTipNot <> "1" 
					aAdd(aLog2, {"   Especialidade Solicitante em branco","Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			    	PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			    EndIf
			Endif
		Endif
		
		If cTipNot <> "1" .And. Empty(&(cAliasCab + "->" + cAliasCab + "_CDPFSO")) .and. Val(AllTrim(DE9->DE9_VERLAY)) >= 3// Nao eh consulta e solicitante em branco
			aAdd(aLog2, {"   Guia sem Prestador Solicitante","Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
		    PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
		EndIf
		
		BAU->(DbSetOrder(nIndBAU))
		BAU->(DbGoTo(nRecBAU))
				
		//cTpAtend :=01  Remoção
		//cTpAtend :=02  Pequena Cirurgia
		//cTpAtend :=03  Terapias
		//cTpAtend :=04  Consultas
		//cTpAtend :=05  Exames
		//cTpAtend :=06  Atendimento Domicilar
		//cTpAtend :=07  SADT Internado  somente com diária associada e ID_AMBULA = "2" (não)
		//cTpAtend :=08  Quimioterapia
		//cTpAtend :=09  Radioterapia
		//cTpAtend :=10  TRS (Terapia Renal Substitutiva)
		
		If cTipGui=="A"
			If cAliCab == "BD5"
				If BD5->BD5_TIPGUI == '01' .and. Empty(BD5->BD5_TIPATE)
					cTpAtend := "04"
				Else 
					cTpAtend := BD5->BD5_TIPATE
				Endif
			Else
			    cTpAtend := "05"
			Endif
		Else
			cTpAtend := Space(2)
		Endif
		If cTipGui=="A" .and. Empty(cTpAtend)
			If Val(AllTrim(DE9->DE9_VERLAY)) >= 3
				aAdd(aLog2, {"   Tipo Nota Invalido - Não foi possível definir Tipo de Atendimento","Tipo Nota: " + cTipNot + " / Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			Endif
		Endif    
		               
		If cTipGui=="A" 
			cGuiPri := strzero(val(BD5->BD5_GUIPRI),11) 
		Else
			cGuiPri := ""
		Endif
		
		If Empty(val(cGuiPri))
			cGuiPri := cNota
		Endif

		For iBD6 := 1 to len(aBD6)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona BD6...			                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BD6->(dbGoTo(aBD6[iBD6]))

			If cTipGui <> "A"   
				If cTipNas $ "03,04,05"
					If BD6->(BD6_CODPAD+BD6_CODPRO) $ "0145080038,0145080194,0231309054" // Cesariana com Histerectomia, Cesariana - feto unico ou multiplo
						cTipNas := "11"
					ElseIf BD6->(BD6_CODPAD+BD6_CODPRO) $ "0145080186,0145080100,0231309127,0231309135" // Parto (via baixa), Parto multiplo por via baixa
						cTipNas := "12"
					EndIf
				EndIf
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona BR8...			                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  BR8->(MsSeek( xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO) ))
				cClasse := BR8->BR8_CLASSE
			Else
				cClasse := "000000"
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Alimenta variaveis R704...	                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTipGui <> "A" .and. cAliasCab == "BE4"  .and. BD6->BD6_DATPRO < BE4->BE4_DATPRO
				dDatSer := BE4->BE4_DATPRO
			Else
				dDatSer := BD6->BD6_DATPRO
			Endif            
						
			cTipTab := BR8->BR8_TPPROC
			Do Case
				Case cTipTab $ "0"
					cTipTab := "0"
				Case cTipTab $ "3,4"
					cTipTab := "1"
				Case cTipTab $ "1,5"
					cTipTab := "2"
				Case cTipTab $ "2"
					cTipTab := "3"
				Case cTipTab $ "6"
					cTipTab := "4"
				Otherwise
					cTipTab := "0"
			EndCase

			If  nTipEnv == 1 // Fechado
				Do Case
					Case cTipTab == "2" // Material
						cCodPsa := "90000021"  // codigo material fechado conforme manual ptu
					Case cTipTab == "3" // Medicamento
						cCodPsa := "90000013"   // codigo medicamento fechado conforme manual ptu
					Otherwise
						If  ! empty(BR8->BR8_CODEDI)
							cCodPsa := strzero(val(BR8->BR8_CODEDI),8)
						Else
							cCodPsa := strzero(val(BD6->BD6_CODPRO),8)
						Endif
				EndCase
			Else
				If  ! empty(BR8->BR8_CODEDI)
					cCodPsa := strzero(val(BR8->BR8_CODEDI),8)
				Else
					cCodPsa := strzero(val(BD6->BD6_CODPRO),8)
				Endif
			Endif

			If Int(BD6->BD6_QTDPRO) > 99999999
				nQtdPsa := 99999999
			Else
				nQtdPsa := Int(Round(BD6->BD6_QTDPRO, 2))
			Endif
			
			If BD6->BD6_VIA >= '1'
				BGR->(DbSetOrder(1))
				If BGR->(MsSeek(xFilial("BGR")+PLSINTPAD()+BD6->BD6_VIA))
					If !Empty(BGR->BGR_CODEDI)
						cViaAce := strzero(val(BGR->BGR_CODEDI),2)
					Else                                           
						//Se o sistema entrar aqui nesse if e o cadastro nao estiver da maneira abaixo, vai dar erro no validador.
						// 0 = Independe da via (100% HM)
						// 1 = Mesma via (50% HM)
						// 2 = Via diferente (70% HM)
						cViaAce := strzero(val(BGR->BGR_CODVIA),2)
					Endif
					cFatSer := strzero(BGR->BGR_PERC,3)
					If cFatSer == '000'
						cFatSer := '100'
					Endif
				Else              
					aadd(aLog2,{"   Via de acesso informada na guia não encontrada no cadastro.","Chave BD6: ",BD6->(BD6_CODOPE+" "+BD6_CODLDP+" "+BD6_CODPEG+" "+BD6_NUMERO+" "+BD6_ORIMOV+" "+BD6_SEQUEN)})
					PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
				Endif
            Else
            	cViaAce := strzero(val(BD6->BD6_VIA),2)
            	cFatSer := strzero(BD6->BD6_PERVIA,3)
				If cFatSer == '000'
					cFatSer := '100'
				Endif
            Endif
			cUniReq := BD6->BD6_OPEUSR
			
			cPacote := IIF(cTipTab == "4","S","N")
			cNotPrg := replicate("0",11)
			cHorPsa := strzero(val(substr(BD6->BD6_HORPRO,1,2)),2) + ":" + strzero(val(substr(BD6->BD6_HORPRO,3,2)),2) + ":" + "00"
			
			xHorFim  := strtran(strtran(&(cAliasCab + "->" + cAliasCab + "_HORPRO"),':',''),' ','')
          	xHorFim  := substr(xHorFim,1,2) + ":"+ substr(xHorFim,3,2)
			If !Empty(BD6->BD6_HORFIM)
				cHorFim := strzero(val(substr(BD6->BD6_HORFIM,1,2)),2) + ":" + strzero(val(substr(BD6->BD6_HORFIM,3,2)),2) + ":" + Iif(Len(BD6->BD6_HORPRO)>4,strzero(val(substr(BD6->BD6_HORFIM,5,2)),2),"00")    
			Else
			  	cHorFim := strzero(val(substr(xHorFim,1,2)),2) + ":" + strzero(val(substr(xHorFim,4,2)),2) + ":" + Iif(Len(BD6->BD6_HORPRO)>4,strzero(val(substr(xHorFim,5,2)),2),"00")    			
			Endif
			
			If BD6->BD6_PROCCI == '1'
				Do Case
					Case BD6->BD6_TECUTI == "C"
						cTecUtil := '1'
					Case BD6->BD6_TECUTI == "V"
						cTecUtil := '2'
					Case BD6->BD6_TECUTI == "R"
						cTecUtil := '3'		
					Case Empty(BD6->BD6_TECUTI)	   
						cTecUtil := '1'	
				EndCase	
			Else
				cTecUtil := '0'
			EndIf 
			
			cDatAut := Dtos(&(cAliasCab + "->" + cAliasCab + "_DATPRO"))
			If cAliasCab == "BE4"
				cDatSol := cDatAut 
			Else
		    	cDatSol := Dtos(&(cAliasCab + "->" + cAliasCab + "_DATSOL"))
			EndIf
			
			cCodUnMed  := "000" 
			If BR8->BR8_TPPROC $ "1/2/5/7" .And. BA8->(FieldPos("BA8_UNMEDI")) > 0 
				BA8->(DbSetOrder(4))//BA8_FILIAL+BA8_CODPRO+BA8_CODTAB
				If BA8->(DbSeek(xFilial("BA8")+BR8->BR8_CODPSA)) .And. !Empty(BA8->BA8_UNMEDI)
		     		cCodUnMed  := Strzero(Val(BA8->BA8_UNMEDI),3)  
				EndIf				
			EndIf 
			
			// Novos campos OPME
				
			If lBX6Field .And. (BR8->BR8_TPPROC == "5" .Or. Alltrim(BD6->BD6_CODPRO) == cMatMedGen )
		
				//Vou priorizar os dados informados na BX6
				BX6->(DbSetOrder(1))//BX6_FILIAL + BX6_CODOPE + BX6_CODLDP + BX6_CODPEG + BX6_NUMERO + BX6_ORIMOV + BX6_SEQUEN + BX6_CODPAD + BX6_CODPRO
				If BX6->(DbSeek(xFilial("BX6")+BD6->(BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_SEQUEN))) 
  	
			    	
			    	cCnpjFor:= Strzero(Val(BX6->BX6_CNPJFO),14,0) 
			    	  		 
			    	//NR_REG_ANVISA
			    	If !Empty(BX6->BX6_REGANV)
			    		cRegAnvis := Substr(BX6->BX6_REGANV,1,15)
			    	Else
			    		BA8->(DbSetOrder(4))//BA8_FILIAL+BA8_CODPRO+BA8_CODTAB
			   			If BA8->(DbSeek(xFilial("BA8")+BR8->BR8_CODPSA)) .And. !Empty(BA8->BA8_RGANVI)
				  			cRegAnvis := Padr(Substr(BA8->BA8_RGANVI,1,15),15)                                                                            	
			   			EndIf   
			    	EndIf
			    	
			    	If BD6->(FieldPos("BD6_REFFED")) > 0
			    		cCodRefFab := Padr(BD6->BD6_REFFED,60)
			    	EndIf 
				EndIf	 
			EndIf
			If !Empty(BD6->BD6_DTPAGT) 
				cDatPagam  := Dtos(BD6->BD6_DTPAGT) 
			Else
		   		BDT->(DbSetOrder(1))//BDT_FILIAL + BDT_CODINT + BDT_ANO + BDT_MES + dtos(BDT_DATINI) + dtos(BDT_DATFIN)
		   		If BDT->(DbSeek(xFilial("BDT")+PlsIntPad()+BD6->(BD6_ANOPAG+BD6_MESPAG)))
            	cDatPagam  := Dtos(BDT->BDT_DATFIN)	
		   		EndIf
			Endif
			
			aRetExec:= RetExecutante(BD7->BD7_CODRDA, BD7->BD7_CODRDA + BD6->BD6_OPERDA + BD6->BD6_CODLOC + BD6->BD6_LOCAL)
			aRetSol := RetSolicitante(cAliasCab, BD7->BD7_CODRDA + BD6->BD6_OPERDA + BD6->BD6_CODLOC + BD6->BD6_LOCAL)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona a BD4...			                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  BD4->(Msseek( xFilial("BD4")+BD6->(BD6_CODOPE+BD6_CODTAB+BD6_CODPAD+BD6_CODPRO)+"PA" )) //Todas unidades iniciadas por PA
					cCodPoA := strzero(int(BD4->BD4_VALREF),1)                                              //Alterado para contemplar CBHPM
			Else
					cCodPoA := " "
			Endif
			
			If  ! BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
				aadd(aLog2,{"   BD7 nao encontrado.","Chave BD6: ",BD6->(BD6_CODOPE+" "+BD6_CODLDP+" "+BD6_CODPEG+" "+BD6_NUMERO+" "+BD6_ORIMOV+" "+BD6_SEQUEN)})
				Loop
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicializa valores   		                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nBD6    := noround(&(cCampoTOTPF),2)
			nBD7    := 0
            aReg704 := {}
			cRdaHm  := ""

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Processa BD7         		                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == (xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)) .and. ! BD7->(Eof())
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Salta registros bloqueados                                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If  &cQuebraBD7
					BD7->(dbSkip())
					Loop
				Endif  
				
				aPacote := {0,0,{},""} //[1] valor real [2] valor cg [3] composicao aberta
				If PLSALIASEXI("B43")
					B43->(DbSetOrder(1))
				Endif
				If PLSALIASEXI("B43") .and. cPacote == 'S' .and. B43->(MsSeek(xFilial("B43")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN))) 
			          	//alimento os itens do pacote
			          	While !B43->(Eof()) .and. B43->(B43_FILIAL+B43_CODOPE+B43_CODLDP+B43_CODPEG+B43_NUMERO+B43_ORIMOV+B43_SEQUEN) == xFilial("B43")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
			          		aadd(aPacote[3],{B43->B43_CODPAD,B43->B43_CODPRO,B43->B43_VALFIX,B43->B43_VALCH,B43->B43_PRINCI,B43->B43_TIPO,0})
			          		aPacote[1] += B43->B43_VALFIX
			          		aPacote[2] += B43->B43_VALCH
			          		aPacote[4] := B43->B43_NIVPAC
			          		B43->(DbSkip())
			          	Enddo          
			          	//calculo o percentual de cada item no valor total do pacote
			          	nSomaPac := 0
			          	For nI:=1 to Len(aPacote[3])
			          		aPacote[3][nI][7] := If(aPacote[3][nI][3] > 0,round(aPacote[3][nI][3]/aPacote[1],2),round(aPacote[3][nI][4]/aPacote[2],2))
			          		nSomaPac += aPacote[3][nI][7]
			          	Next                                           
			          	//trato o arredondamento
			          	If nSomaPac <> 1 .and. nSomaPac > 0                           
			          		If nSomaPac > 1
			          			nDifPac := nSomaPac - 1  
			          			aPacote[3][nI-1][7] -= nDifPac
								nSomaPac -= nDifPac
			          		Else
			          			nDifPac := 1 - nSomaPac
			          			aPacote[3][nI-1][7] += nDifPac
			          			nSomaPac += nDifPac
			          		Endif
			          	Endif
				Endif
				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona a RDA...			                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BAU->(DbSetOrder(1))
				BAU->(MsSeek( xFilial("BAU")+BD7->BD7_CODRDA ))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona a Especialidade...                                                          ³
				//³ Alterado acima pelo fato de o prestador que realmente executou e o que esta no BD7... ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cRda := BD7->BD7_CODRDA
				cEsp := BD7->BD7_CODESP
				cSgConsPr := PadR(BD7->BD7_SIGLA, 12)
				cNrConsPr := PadR(BD7->BD7_REGPRE, 15)
				cUFConsPr := PadR(BD7->BD7_ESTPRE, 2)
				
				If ! Empty(cSgConsPr) .And. ! ( AllTrim(cSgConsPr) $ "CRAS,COREN,CRF,CREFIT,CRM,CRV,CRN,CRO,CRP,OUT" )
   				   cSgConsPr := PadR(BAU->BAU_SIGLCR, 12)
                   If ! Empty(cSgConsPr) .And. ! ( AllTrim(cSgConsPr) $ "CRAS,COREN,CRF,CREFIT,CRM,CRV,CRN,CRO,CRP,OUT" )
				      cSgConsPr := PadR("OUT", 12)
				      Conout("SIGAPLS - PLSUA700 - BD7_SIGLA invalido ["+Alltrim(BD7->BD7_SIGLA)+"] Guia "+BD7->(BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN+BD7_CODUNM))
				   Endif
				Endif 
				
				If ! ( AllTrim(cSgConsPr) $ "CRAS,COREN,CRF,CREFIT,CRM,CRV,CRN,CRO,CRP,OUT" )
				      cSgConsPr := PadR("OUT", 12)
				      Conout("SIGAPLS - PLSUA700 - BD7_SIGLA invalido ["+Alltrim(BD7->BD7_SIGLA)+"] Guia "+BD7->(BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN+BD7_CODUNM))
				Endif
			
				If empty(cNrConsPr)
				   cNrConsPr := PadR(BAU->BAU_CONREG, 15)
				Endif   
				
				If empty(cUFConsPr)
				   cUFConsPr := PadR(BAU->BAU_ESTCR, 2)
				Endif   

				If Empty(cESP)
					cEsp := BD6->BD6_CODESP
				Endif
				
				If  plsintpad() == "0024"  // somente botucatu - pois estava com a base de dados errada em funcao de importacao
					If  BBF->(MsSeek(xFilial("BBF")+cRda+BD6->BD6_OPERDA+cEsp)) // verifica se a RDA tem a especialidade informada
						If  BAQ->(MsSeek( xFilial("BAQ")+BD6->BD6_OPERDA+cEsp)) // busca o codigo da especialidade para PTU
							cCodEsp := strzero(val(BAQ->BAQ_INTERC),2)
						Else
							cCodEsp := replicate("0",2)
						Endif
					Else
						BBF->(MsSeek(xFilial("BBF")+cRda+BD6->BD6_OPERDA))      // busca a primeira especialidade da rda
						cEsp := substr(BBF->BBF_CODESP,5,3)
						If  BAQ->(MsSeek( xFilial("BAQ")+BD6->BD6_OPERDA+cEsp))  // busca o codigo da especialidade para PTU
							cCodEsp := strzero(val(BAQ->BAQ_INTERC),2)
						Else
							cCodEsp := replicate("0",2)
						Endif
					Endif
				Else
					If  BAQ->(MsSeek( xFilial("BAQ")+BD6->BD6_OPERDA+cEsp))
						cCodEsp := strzero(val(BAQ->BAQ_INTERC),2)
					Else
						cCodEsp := replicate("0",2)
					Endif
				Endif			
				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Monta campos baseados no BAU                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cNomPre := RetPonto(substr(BAU->BAU_NOME+Space(40),1,40))
				Do Case
					Case BAU->BAU_TIPPRE == "MED"
						cTipPre := "01"
					Case BAU->BAU_TIPPRE == "HOS"
						cTipPre := "02"
					Case BAU->BAU_TIPPRE == "LAB"
						cTipPre := "03"
					Case BAU->BAU_TIPPRE == "CLI"
						cTipPre := "04"
				   Case BAU->BAU_TIPPRE == "HOM" //HOME CARE - (atendimentos domiciliares)
					    cTipPre := "08"
					Case BAU->BAU_TIPPRE == "COO" //Cooperativa
						cTipPre := "09"    
					Case BAU->BAU_TIPPRE <> "MED" .and. BAU->BAU_TIPPE == "F"
						cTipPre := "05"
					Otherwise
						cTipPre := "06"
				EndCase
				If  BAU->BAU_COPCRE == "1"
					cRecPro := "S"
				Else
					cRecPro := IIF(BAU->BAU_RECPRO=="1","S","N")
				Endif
			    
			    // Versão TISS
				BXX->( dbSetOrder(2))	// BXX_CODINT, BXX_CODRDA, BXX_CODPEG
				If BXX->( dbSeek( xFilial("BXX")+ BD6->(BD6_CODOPE+BD6_CODRDA+BD6_CODPEG) ) ) 
					cVerTiss := Iif(!Empty(BXX->BXX_TISVER),Empty(BXX->BXX_TISVER),BAU->BAU_TISVER)
				Else	
					cVerTiss := BAU->BAU_TISVER
				EndIf
			    
			    // Indicacao Acidente
			    Do Case
			    	Case Empty(&(cAliasCab + "->" + cAliasCab + "_INDACI")) .and. cVerTISS < '3.00.00'//0-Nao informado
						cIndAcid := "0"
					Case &(cAliasCab + "->" + cAliasCab + "_INDACI") == "0" //1-Acidente do trabalho        
			    		cIndAcid := "1"
					Case &(cAliasCab + "->" + cAliasCab + "_INDACI") == "1" //2-Acidente de transito
						cIndAcid := "2"               
			   		Case &(cAliasCab + "->" + cAliasCab + "_INDACI") == "2" //3-Acidente - outros   
			       	cIndAcid := "3"   
	       		Case ( Empty(&(cAliasCab + "->" + cAliasCab + "_INDACI")).OR. &(cAliasCab + "->" + cAliasCab + "_INDACI")=="9" )  .and. cVerTISS >= '3.00.00'      // 9-Não acidente
						cIndAcid := "9"
				EndCase
				
				
				// Motivo de encerramento

				If cAliasCab == "BE4"		
					If BIY->(FieldPos("BIY_CODEDI")) > 0
					
						BIY->(DbSetOrder(1))//BIY_FILIAL + BIY_CODOPE + BIY_CODSAI						
						If BIY->(DbSeek(xFilial("BIY")+PlsIntPad()+BE4->BE4_TIPALT))
							If !Empty(BIY->BIY_CODEDI)
								cMotEncer := BIY->BIY_CODEDI 
							EndIf
						EndIf
					
					EndIf	
								
					// Tipo de carater do atendimento
					BDR->(DbSetOrder(1))//BDR_FILIAL+BDR_CODOPE+BDR_CODTAD
		           	If BDR->(FieldPos("BDR_CODEDI")) > 0  .And. BDR->(MsSeek(xFilial("BDR")+PlsIntPad()+AllTrim(BE4->BE4_TIPADM))) 
		               If !Empty(BDR->BDR_CODEDI) //Se estiver informado o campo BDR_CODEDI, o mesmo sera priorizado 
		                   	cCarAtend := BDR->BDR_CODEDI 
		               Else
		       				If BDR->BDR_CARINT == "E" //Eletiva
		                  	 	cCarAtend := "1"
		        	    		ElseIf BDR->BDR_CARINT == "U" //Urgencia/Emergencia
		                  	 	cCarAtend := "2"
		                 		EndIf 
		               EndIf	
		        	EndIf 
			    
			    EndIf
			    
			    // Indicacao recem nascido
			    If &(cAliasCab + "->" + cAliasCab + "_ATERNA") == '1' .Or. (cAliasCab == 'BE4' .And. BE4->BE4_ATENRN == '1')
					cIDRN  := 'S'
				Else
	 				cIDRN  := 'N'
				EndIf
			    			    
			    cDatProtoc := Dtos(BD6->BD6_DTANAL)
			    
			   	// Verifica numero da Guia TISS Principal
				If cTipGui == "I"   
	    			aAreaBE4 := BE4->(GetArea()) 
	    			If !Empty(BE4->BE4_GUIINT) .And. BE4->(DbSeek(xFilial("BE4")+Alltrim(BE4->BE4_GUIINT))) 
	        			Iif(Empty(BE4->BE4_NUMIMP),cGuiPrTIS := Padr(BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT),20),cGuiPrTIS := Padr(BE4->BE4_NUMIMP,20))
	    			EndIf
	    			RestArea(aAreaBE4)
				Else  
		    		If BD6->BD6_TIPGUI == '06'  
		    			B0D->(DbSetOrder(5))//B0D_FILIAL + B0D_OPEMOV + B0D_CODLDP + B0D_CODPEG + B0D_NUMGUI
		    			If B0D->(DbSeek(xFilial("B0D")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
		    				aAreaBE4 := BE4->(GetArea())
							If BE4->(DbSeek(xFilial("BE4")+Alltrim(B0D->B0D_GUIORI))) 
								Iif(Empty(BE4->BE4_NUMIMP),cGuiPrTIS := Padr(BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT),20),cGuiPrTIS := Padr(BE4->BE4_NUMIMP,20))
							EndIf
							RestArea(aAreaBE4)	 
		       		EndIf	 
		    		Else    
		    			aAreaBE4 := BE4->(GetArea())   
		    			If BE4->(DbSeek(xFilial("BE4")+Alltrim(BD5->BD5_GUIINT))) 
		    	 			Iif(Empty(BE4->BE4_NUMIMP),cGuiPrTIS := Padr(BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT),20),cGuiPrTIS := Padr(BE4->BE4_NUMIMP,20))
		    			EndIf
		    			RestArea(aAreaBE4)
		    		EndIf
				EndIf  
			    
			    
			    
			    BB8->(DbSetOrder(1))
				If BB8->(MsSeek(xFilial("BB8")+BAU->BAU_CODIGO+BD6->BD6_OPERDA+BD6->BD6_CODLOC+BD6->BD6_LOCAL))
					cCNES   := PadR(BB8->BB8_CNES, 7)
				Else
				    cCNES   := PadR("",7)
			    Endif
			    
				cTipPes := BAU->BAU_TIPPE
				cCGCPre := strzero(val(BAU->BAU_CPFCGC),14)
				If  cCGCPre == "00000000000000"
					aadd(aLog2,{"   RDA sem cnpj: " + BAU->BAU_CODIGO,"",""})
				Endif
				If  nTipoCRDA == 1
					cCodPre := "00" + BAU->BAU_CODIGO
				Else
					If  Empty(BAU->BAU_CONREG)
						cCodPre := "00" + BAU->BAU_CODIGO
					Else
						cCodPre := "00" + StrZero(Val(BAU->BAU_CONREG),6)
					Endif
				Endif
				
				cPreReq := cCodPre

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³a situacao abaixo atende Botucatu - analisar o caso para os demais clientes  AGS ???  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If  BAU->BAU_TIPPRE $ "MED,ANE"
					cCodAto := '1'
				Else
					cCodAto := '2'
				Endif
				
				cTipPar := If(Empty(BD7->BD7_CODTPA),"0",Subs(BD7->BD7_CODTPA,1,1))
				If  cTipPar == "9"// ??? verificar se devera ser mantido
					cTipPar := "0"
				Endif
				If  cTipNot == "1"
					cTipPar := "0"
				Endif
				If  cTipNot == "2"
					If alltrim(BD7->BD7_CODTPA) <> '0' .and. !Empty(BD7->BD7_CODTPA)
						cTipPar := Subs(BD7->BD7_CODTPA,1,1)
					Else
						cTipPar := "0"
					Endif     
	   
					If  BD7->BD7_CODUNM $ "COP,FIL"
						If  empty(cRdaHm)
							nPosBD7 := BD7->(RecNo())
							If  BD7->(msSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+"HM")))
								cRdaHm := BD7->BD7_CODRDA
							Endif
							BD7->(dbGoTo(nPosBD7))
						Endif
						If  BD7->BD7_CODRDA <> cRdaHm
							cTipPar := "X"
						Endif
					Endif
				Endif
				If  cTipNot == "5" .and. ;                 // ??? verificar se devera ser mantido
					alltrim(BD7->BD7_CODUNM) $ "VDI,VTX"
					cTipPar := "H"
				Endif
				cNmExec := RetPonto(padr(BD7->BD7_NOMPRE,40))
				cUniPre := padr(BD7->BD7_CODOPE,4)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calcula valores          	                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nVlrCob := 0
				nVCoCob := 0
				nVFiCob := 0
				/*
				cBD7PF  := strzero(noround(BD7->BD7_VLRTPF,2)*100,14,2)
				cBD7TAD := strzero(noround(BD7->BD7_VLRTAD,2)*100,14,2)
				
				nBD7PF  := val(cBD7PF)  / 100
				nBD7TAD := val(cBD7TAD) / 100
				
				nBD7PF  := nBD7PF-nBD7TAD
				*/
				cBD7PF  := strzero(noround(BD7->BD7_VLRPAG,2)*100,14,2)
				
				nBD7PF  := val(cBD7PF)  / 100
				
				If  BD7->BD7_CODUNM $ "COP,COR"
					nVCoCob := noround(nBD7PF,2)
				Else
					If  BD7->BD7_CODUNM == "FIL"
						nVFiCob := noround(nBD7PF,2)
					Else
						nVlrCob := noround(nBD7PF,2)
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Coparticipacao															 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nVlrCob > 0
				   cCoPart := "S"
				Else
				   cCoPart := "N"
				Endif	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se valor = zeros, grava log e salta o registro                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (nVlrCob+nVCoCob+nVFiCob) <= 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ gravar log									                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                    aadd(aLog2,{"   soma dos valores igual a azero: " ,"Chave BD7: ",BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM)})
					BD7->(DbSkip())
					Loop
				Endif            
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de Entrada para checar regras especificas	Federacao			   	 |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("PLS700REG")
					aRet := ExecBlock( "PLS500REG",.F.,.F. )
					If Len(aRet) > 0
					   For nI := 1 To Len(aRet)
						   AaDd(aLog2,{ aRet[nI,2],aRet[nI,3],aRet[nI,4] } )
					       PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
					   Next	   
					EndIf	
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Monta vetor para registro R704                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

            	If ExistBlock("PLS70005")
        	         aRetPto705 := ExecBlock("PLS70005",.F.,.F.,{cCodEsp,cCodPsa,cTipPar,cTipTab,cPacote,cCodPoA})	
					 If ValType(aRetPto705) == "A" .And. Len(aRetPto705) >= 2
							cCodEsp := aRetPto705[1]
							cCodPsa := aRetPto705[2]
					 Endif
					 If ValType(aRetPto705) == "A" .And. Len(aRetPto705) >= 5
							cTipPar := aRetPto705[3]
							cTipTab := aRetPto705[4]
							cPacote := aRetPto705[5]
					 Endif   
					 If ValType(aRetPto705) == "A" .And. Len(aRetPto705) >= 11                                   
							nVlrCob := aRetPto705[6]
							nVCoCob := aRetPto705[7]
							nVFiCob := aRetPto705[8]
					  Endif
				Endif

              If  cTipGui == "A"   
				    nPos := aScan(aReg704,{|x| x[6] == cCodPre  })
				Else
				    nPos := aScan(aReg704,{|x| x[6] == cCodPre .and. x[8] == cTipPar  })
				Endif
				If  nPos == 0 .or. Len(aPacote[3])>0
					//troca de codigo AMB pata CBHPM....
					If nConvert == 2
						If Empty(dDataConv) .Or. dtos(BD7->BD7_DATPRO) >= dtos(dDataConv)
							BW0->(DbSetOrder(2))
							If BW0->(MsSeek(xFilial("BW0")+cTpTabCBH+cCodPsa))
								cCodPsa := Subs(Alltrim(BW0->BW0_CODPR1),1,8)
							Else
								BW0->(DbSetOrder(1))
								If BW0->(MsSeek(xFilial("BW0")+cTpTabCBH+cCodPsa))
									cCodPsa := Subs(Alltrim(BW0->BW0_CODPR2),1,8)
								Endif
							Endif
						Endif
					Endif 
					If ExistBlock("PLS70004")
        	           aRetPto704 := ExecBlock("PLS70004",.F.,.F.,{cCodEsp,cCodPsa,cTipPar,cTipTab,cPacote,cCodPoA})
						
						If ValType(aRetPto704) == "A" .And. Len(aRetPto704) >= 2
							cCodEsp := aRetPto704[1]
							cCodPsa := aRetPto704[2]
						Endif
						If ValType(aRetPto704) == "A" .And. Len(aRetPto704) >= 5
							cTipPar := aRetPto704[3]
							cTipTab := aRetPto704[4]
							cPacote := aRetPto704[5]
						Endif                        
						If ValType(aRetPto704) == "A" .And. Len(aRetPto704) >= 11                                   
							nVlrCob := aRetPto704[6]
							nVCoCob := aRetPto704[7]
							nVFiCob := aRetPto704[8]
						Endif
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Posiciona no Registro "  A700C para verificar a versao do layout... ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

					nRecBR8   := BR8->(Recno())
					nOrdBR8   := BR8->(IndexOrd())          
	                BR8->(DbSetOrder(3))  
	                BR8->(MsSeek(xFilial("BR8")+cCodpSA))
	                
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Posiciona no Registro "  A700C para verificar a versao do layout...		      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DE1->(DbSetOrder(2))					

					BR8->(DbGoTo(nRecBR8))
					BR8->(DbSetOrder(nOrdBR8))

                 	aR704 := {}
    				aadd(aR704,Space(8))							// 01 Sequencial
	    			aadd(aR704,Space(3))							// 02 Tipo de Registro
		    		aadd(aR704,cLote)								// 03 Lote
			    	aadd(aR704,Space(11))                       	// 04 Reservado
				   	aadd(aR704,cUniPre)                         	// 05 Unimed do Prestador
    				aadd(aR704,cCodPre)                         	// 06 Codigo do Prestador
	    			aadd(aR704,cNomPre)                         	// 07 Nome do Prestador
		    		aadd(aR704,cTipPar)                        	// 08 Participacao
			    	aadd(aR704,dtos(dDatSer))                   	// 09 Data de Execucao
				   	aadd(aR704,cTipTab)                         	// 10 Tipo de Tabela
    				aadd(aR704,cCodPsa)                         	// 11 Codigo do Servico
	    			aadd(aR704,strzero(nQtdPsa,8))		         	// 12 Quantidade
		    		aadd(aR704,strzero(noround(nVlrCob,4)*100,14)) 	// 13 Valor de Honorario
			    	aadd(aR704,strzero(noround(nVCoCob,4)*100,14))	// 14 Valor de CO
				   	aadd(aR704,strzero(noround(nVFiCob,4)*100,14))	// 15 Valor de Filme
    				aadd(aR704,IF(cTipPar=="A",cCodPoA," "))     	// 16 Codigo do Porte Anestesico
					aadd(aR704,Replicate(" ",13))                	// 17 Reservado
 					aadd(aR704,cUniReq)                         	// 18 Unimed do Requisitante
					aadd(aR704,cPreReq)                         	// 19 Codigo do Requisitante
					aadd(aR704,cViaAce)                         	// 20 Via de Acesso
					aadd(aR704,Replicate(" ",42))               	// 21 Reservado
					aadd(aR704,cCodEsp)                         	// 22 Codigo da especialidade
					aadd(aR704,dtos(dDatPag))                   	// 23 Data do pagamento efetuado
					aadd(aR704,cTipPre)                         	// 24 Tipo de Prestador
					aadd(aR704,cRecPro)                         	// 25 Recurso proprio
					aadd(aR704,cTipPes)                         	// 26 Tipo de Pessoa
					aadd(aR704,cCGCPre)                         	// 27 CNPJ, CGC ou CPF
					aadd(aR704,cPacote)                         	// 28 Pacote
					aadd(aR704,cCoPart)                         	// 29 Co-Participacao
					aadd(aR704,cCodAto)                         	// 30 Codigo do Ato
					aadd(aR704,cFatSer)         					// 31 Fator multiplicador
					aadd(aR704,cNotPrg)                         	// 32 Sequencial da nota para prorrogacao
					aadd(aR704,cHorPsa)			                	// 33 Hora que foi realizado o servico
					aadd(aR704,Space(7))							// 34 Reservado
					aadd(aR704,cSgConsPr)							// 35 Sigla do Conselho Profissional do prestador do servico - TISS
					aadd(aR704,cNrConsPr)							// 36 Numero do Conselho Profissional do prestador do servico - TISS
					aadd(aR704,cUFConsPr)							// 37 Sigla da Unidade Federativa do Conselho Profissional do prestador do servico - TISS
					aadd(aR704,Space(2))							// 38 Reservado
					aadd(aR704,Space(14))							// 39 Reservado
					aadd(aR704,Space(40))							// 40 Reservado
					aadd(aR704,Space(12))							// 41 Reservado					
					aadd(aR704,Space(15))							// 42 Reservado
					aadd(aR704,Space(2))							// 43 Reservado
					aadd(aR704,cNomExec)							// 44 Nome do profissional executante
					aadd(aR704,Iif(cTpGuia=="04","S","N"))			// 45-REEMBOLSO
					
					
					aadd(aR704,cNota) 							// 46 Numero da nota de controle da Unimed                                            
					aadd(aR704,cHorFim)         				// 47 Hora que foi finalizado o servico                                                
					aadd(aR704,IIf(cFatSer<>'100','S','N')) 	// 48 Identificador de acrescimo de urgencia/emergencia                               
					aadd(aR704,aRetSol[6])			          	// 49 Classificacao Brasileira de Ocupacoes do profissional                 
					aadd(aR704,cTecUtil)						// 50 Tecnica utilizada para realizacao do procedimento                               
					aadd(aR704,cDatAut)							// 51 Data da autorizacao                                                             
					aadd(aR704,cDatSol)							// 52 Data de solicitacao                                                             
					aadd(aR704,cCodUnMed)						// 53 Codigo da unidade de medida                                                                                                                                                                                                                        
					aadd(aR704,cRegAnvis)						// 54 Numero de registro do material na ANVISA                                                                                                 
					aadd(aR704,Space(7))						// 55 Reservado para o futuro                                                         
					aadd(aR704,Space(30))						// 56 Reservado para o futuro                                                         
					aadd(aR704,cDatPagam)						// 57 Data do pagamento ao prestador                                                  					
					aadd(aR704,cCnpjFor)						// 58 Numero do CNPJ do Fornecedor                                                    
					aadd(aR704,Replicate("0",10))				// 59 Codigo recebido do prestador                                                    
					aadd(aR704,cCodRefFab)						// 60 Codigo de referencia do material no fabricante                                  
				
				    aadd(aReg704,aR704)
   				    nQtd_Ser += nQtdPsa
				Else
		    		aReg704[nPos,13] := strzero(val(aReg704[nPos,13]) + (noround(nVlrCob,4)*100),14)        // 13 Valor de Honorario
			    	aReg704[nPos,14] := strzero(val(aReg704[nPos,14]) + (noround(nVCoCob,4)*100),14)        // 14 Valor de CO
				    aReg704[nPos,15] := strzero(val(aReg704[nPos,15]) + (noround(nVFiCob,4)*100),14)	        // 15 Valor de Filme
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Totaliza valores para validacao	 do arquivo...			                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nTotFat  += nVlrCob                
				nTotFat  += nVCoCob                
				nTotFat  += nVFiCob                
				nTot_Ser += nVlrCob                 //noround(nVlrCob,2) //       
				nTot_Co  += nVCoCob
				nTot_Fil += nVFiCob
				nBD7     += (nVlrCob+nVCoCob+nVFiCob)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Acessa proximo registro                                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            	BD7->(DbSkip())
            Enddo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se os valores bateram                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nDif := round(nBD6,2) - round(nBD7,2)
  			If  nDif <> 0
                aadd(aLog2,{"   Diferenca entre BD6 e BD7",;
                            "BD6: " + alltrim(transform(nbd6,"@E 999,999.99")) + "   BD7: " + alltrim(transform(nBD7,"@E 999,999.99")),;
                            "Chave BD7: " + BD6->(BD6_CODOPE+" "+BD6_CODLDP+" "+BD6_CODPEG+" "+BD6_NUMERO+" "+BD6_ORIMOV+" "+BD6_SEQUEN)})
            Endif				    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Processa vetor com registros R704                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            For i := 1 to len(aReg704)
				If  nTipEnv == 1 .and. cCodPsa $ "90000021#90000013"
					nPos := aScan(aMatMed,{|x| x[1] == aReg704[i,5]+aReg704[i,6] .and. x[8] == aReg704[i,11] })
					If  nPos == 0
						aadd( aMatMed,{ (aReg704[i][05]+aReg704[i][06]),;
                                          aReg704[i][01]+;
                                          aReg704[i][02]+;
                                          aReg704[i][03]+;
                                          aReg704[i][04]+;
                                          aReg704[i][05]+;
                                          aReg704[i][06]+;
                                          aReg704[i][07]+;
                                          aReg704[i][08]+;
                                          aReg704[i][09]+;
                                          aReg704[i][10]+;
                                          aReg704[i][11],;
						                  	aReg704[i][12],;
						                  	aReg704[i][13],;
                                          aReg704[i][14]+;
                                          aReg704[i][15]+;
                                          aReg704[i][16]+;
                                          aReg704[i][17]+;
                                          aReg704[i][18]+;
                                          aReg704[i][19]+;
                                          aReg704[i][20]+;
                                          aReg704[i][21],;
						                  	aReg704[i][22],;
                                          aReg704[i][23]+;
                                          aReg704[i][24]+;
                                          aReg704[i][25]+;
                                          aReg704[i][26]+;
                                          aReg704[i][27]+;
                                          aReg704[i][28]+;
                                          aReg704[i][29]+;
                                          aReg704[i][30]+;
                                          aReg704[i][31]+;
                                          aReg704[i][32]+;
                                          aReg704[i][33]+;
                                          aReg704[i][34]+;
                                          aReg704[i][35]+;
                                          aReg704[i][36]+;
                                          aReg704[i][37]+;
                                          aReg704[i][38]+;
                                          aReg704[i][39]+;
                                          aReg704[i][40]+;
                                          aReg704[i][41]+;
                                          aReg704[i][42]+;
                                          aReg704[i][43]+;
                                          aReg704[i][44]+;
                                          aReg704[i][45]+;
                                          aReg704[i][46]+;
                                          aReg704[i][47]+;
                                          aReg704[i][48]+;
                                          aReg704[i][49]+;
                                          aReg704[i][50]+;
                                          aReg704[i][51]+;
                                          aReg704[i][52]+;
                                          aReg704[i][53]+;
                                          aReg704[i][54]+;
                                          aReg704[i][55]+;
                                          aReg704[i][56]+;
                                          aReg704[i][57]+;
                                          aReg704[i][58]+;
                                          aReg704[i][59]+;
                                          aReg704[i][60]+;
                                          aReg704[i][61],;
                                          aReg704[i][11] } )
					Else
						aMatMed[nPos][3] := strzero(val(aMatMed[nPos][3]) + val(aReg704[i][12]),8)
						aMatMed[nPos][4] := strzero(val(aMatMed[nPos][4]) + val(aReg704[i][13]),14)
						//aMatMed[nPos][6] := strzero(val(aMatMed[nPos][6]) + val(aReg704[i][22]),14) // Reservado
					Endif
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava R704 do arquivo temporario...						                 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				    R04->(Reclock("R04",.T.))
				    R04->Chave := (cLote+cNota+"704")
				    If  nDif <> 0
				        Do Case
				           Case val(aReg704[i][13]) > 0 .and. (val(aReg704[i][13]) + (nDif * 100) > 0)
				                aReg704[i][13] := strzero(val(aReg704[i][13]) + (nDif * 100),14)
   				                nTot_Ser        += nDif
   				                nTotFat         += nDif
   				                nDif            := 0
				           Case val(aReg704[i][14]) > 0 .and. (val(aReg704[i][14]) + (nDif * 100) > 0)
				                aReg704[i][14] := strzero(val(aReg704[i][14]) + (nDif * 100),14)
   				                nTotFat         += nDif
   				                nDif            := 0
				           Case val(aReg704[i][15]) > 0 .and. (val(aReg704[i][15]) + (nDif * 100) > 0)
				                aReg704[i][15] := strzero(val(aReg704[i][15]) + (nDif * 100),14)
   				                nTotFat         += nDif
   				                nDif            := 0
				        EndCase
				    Endif
				    cR704 := ""
                    For ii := 1 to len(aReg704[i]) 
                        cR704 += aReg704[i][ii]
                    Next
				    R04->R704 := cR704
				    R04->(MsUnlock())
					nQtd_704++                

   				    If  substr(cCodPsa,1,2) $ "80,90"
                        If  val(aReg704[i][13]) > nMaiMat
                            nMaiMat := val(aReg704[i][13])
                            nRecMat := R04->(RecNo())
                        Endif
                    Else
                        If  val(aReg704[i][13]) > nMaiOut
                            nMaiOut := val(aReg704[i][13])
                            nRecOut := R04->(RecNo())
                        Endif
                    Endif

	            Endif
	            
	        	Next
	        
		Next
		
		
		
		If cTipNas $ "03,04,05"
			cTipNas := "00"
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava R704 do arquivo temporario...						                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nPos := 1 to len(aMatMed)
		    R04->(Reclock("R04",.T.))
		    R04->Chave := (cLote+cNota+"704")
		    R04->R704  := (aMatMed[nPos][2]+aMatMed[nPos][3]+aMatMed[nPos][4]+aMatMed[nPos][5]+aMatMed[nPos][6]+aMatMed[nPos][7])
		    R04->(MsUnlock())
			nQtd_704++                
            If  val(aMatMed[nPos][3]) > nMaiMat
                nMaiMat := val(aMatMed[nPos][3])
                nRecMat := R04->(RecNo())
            Endif
        Next
		aMatMed  := {}
		
 	    If ExistBlock("PLS70002")
           aRetPto702 := ExecBlock("PLS70002",.F.,.F.,{cCodCid})
           If ValType(aRetPto702) == "A" .And. Len(aRetPto702) >= 1
               cCodCid := aRetPto702[1]
          Endif   
        Endif   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Alimenta variavel cR702...	                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cR702 := Space(8)							// 01 Sequencial
		cR702 += Space(3)							// 02 Tipo de Registro
		cR702 += cLote								// 03 Nro do Lote
		cR702 += Space(11)							// 04 Reservado
		cR702 += Space(1)    						// 05 Reservado
		cR702 += cUniDes							// 06 Codigo da Unimed
		cR702 += Space(3)          				// 07 Reservado
		cR702 += (cCodEmp+cMatric+cTipReg+cDigito) 	// 08 Identificacao do Beneficiario
		cR702 += cNomUsr							// 09 Nome 
		cR702 += cDtaAte    						// 10 Data de Atendimento
		cR702 += Space(1)         					// 11 Reservado
		cR702 += Space(1)         					// 12 Reservado
		cR702 += Space(2)							// 13 Reservado
		cR702 += cCodCid							// 14 Cid
		cR702 += replicate(" ",14)					// 15 Reservado
		cR702 += cTipPac							// 16 Tipo de Paciente
		cR702 += cTpSCSADT							// 17 Tipo de Saida para atendimentos de Consulta e SADT - TISS
		cR702 += cTpAtend							// 18 Tipo de Atendimento - TISS
		cR702 += Space(11)							// 19 Reservado
		
		
		cR702 += cNota								// 20 Numero da nota de controle da Unimed                                            
		cR702 += cGuiPri							// 21 Numero da nota principal que gerou o atendimento (utilizada como chave para vinc
		cR702 += cDtHrInt							// 22 Data inicio de faturamento                                                      
		cR702 += cDtHrSai							// 23 Data fim de faturamento                                                         
		cR702 += cTipNot							// 24 Tipo de nota conforme Guias TISS de cobranca                                    
		cR702 += IIF(Empty(&(cAliasCab + "->" + cAliasCab + "_GUIINT")), 'S', 'N')	// 25 Indicador de Nota Principal, sinalizando que pode ser referenciada 
		cR702 += cVerTiss							// 26 Numero de versao da TISS que o prestador enviou a cobranca                      
		cR702 += BD6->BD6_NUMIMP					// 27 Numero da Guia TISS do Prestador                                                
		cR702 += cGuiPrTIS							// 28 Numero da Guia TISS Principal                                                   
		cR702 += BD7->(BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)	// 29 Numero da Guia TISS atribuido pela Operadora                                    
		cR702 += cIndAcid							// 30 Tipo de indicador de acidente.                                                  
		cR702 += cMotEncer							// 31 Motivo de encerramento                                                          
		cR702 += aRetSol[1]							// 32 Numero do CNPJ ou do CPF do prestador requisitante.                             
		cR702 += aRetSol[2]							// 33 Nome do prestador requisitante.                                                 
		cR702 += aRetSol[3]							// 34 Sigla do Conselho Profissional do prestador requisitante.                       
		cR702 += aRetSol[4]							// 35 Numero do Conselho Profissional do prestador requisitante.                      
		cR702 += aRetSol[5]							// 36 Sigla da Unidade Federativa do Conselho Profissional do prestador requisitante  
		cR702 += aRetSol[6]							// 37 Classificacao Brasileira de Ocupacoes do profissional requisitante              
		cR702 += cDatProtoc							// 38 Data do protocolo do prestador                                                  
		cR702 += cIDRN								// 39 Indicador de atendimento ao recem-nato                                          
		cR702 += cCarAtend							// 40 Tipo de carater do atendimento                                                  
		cR702 += cTipCon							// 41 Tipo de Consulta                                                                
		cR702 += aRetExec[1]						// 42 Tipo de pessoa (contratado executante)                                          
		cR702 += aRetExec[2]						// 43 Numero do CNPJ ou do CPF do contratado executante                               
		cR702 += aRetExec[3]						// 44 Codigo Nacional de Estabelecimento de Saude do contratado executante            
		cR702 += aRetExec[4]						// 45 Codigo do Municipio, conforme codificacao do IBGE, do contratado executante     
		
		
		If  cTipGui == "A"
        	cR703 := Space(133)
      	Else
        	If ExistBlock("PLS70003")
        	   ExecBlock("PLS70003",.F.,.F.)
        	Endif   

        	cR703 := Space(8)						  // 01 Sequencial
        	cR703 += Space(3)						  // 02 Tipo de Registro
        	cR703 += cLote							  // 03 Nro do Lote
        	//cR703 += cNota						  // 04 Nro da Nota
        	cR703 += Space(11)						  // 04 Reservado
        	cR703 += cUniHos						  // 05 Unimed do Hospital
        	cR703 += cCodHos						  // 06 Codigo do Hospital
        	cR703 += cNomHos						  // 07 Nome do Hospital
        	cR703 += cTipAco						  // 08 Tipo de Acomodacao
        	cR703 += Space(21)						  // 09 Reservado
        	cR703 += Space(21)						  // 10 Reservado

        	cR703 += cFatMul						  // 11 Fator Multiplicador
        	cR703 += Space(1)						  // 12 Reservado
        	cR703 += Space(2)						  // 13 Reservado
        	cR703 += cCGCHos						  // 14 CGC do Prestador
        	cR703 += cTipInt						  // 15 Tipo de Internacao
        	cR703 += Space(2)						  // 16 Reservado
        	cR703 += cQtNasViv						  // 17 Quantidade de nascidos vivos a termo
        	cR703 += cQtNasMor						  // 18 Quantidade de nascidos mortos
        	cR703 += cQtNasVPr 						  // 19 Quantidade de nascidos vivos prematuros
        	cR703 += cQtObiPre 						  // 20 Quantidade de obito neonatal precoce - nascido vivo que morre antes do setimo (7) dia completo de vida
        	cR703 += cQtObiTar 						  // 21 Quantidade de obito neonatal tardio - nascido vivo que morre do setimo (7) dia completo de vida ate o vigesimo oitavo (28) dia completo de vida
			cR703 += cID_OBT1						  // 22 Indica se a internacao obstetrica foi Em gestacao.                            	
			cR703 += cID_OBT2						  // 23 Indica se internacao obstetrica por Aborto.                                   
			cR703 += cID_OBT3						  // 24 Indica se internacao obstetrica por Transtorno materno relacionado a gravidez¸
			cR703 += cID_OBT4						  // 25 Indica se internacao obstetrica por Complicacoes no  periodo puerperio.       
			cR703 += cID_OBT5						  // 26 Indica se internacao obstetrica com Atendimento ao  Recem Nascido na sala de parto
			cR703 += cID_OBT6						  // 27 Indica se internacao obstetrica com Complicacao  neonatal.                    
			cR703 += cID_OBT7						  // 28 Indica se internacao obstetrica com nascimento de Baixo Peso 2,5 kg.       
			cR703 += cID_OBT8						  // 29 Indica se internacao obstetrica para Parto Cesarea.                           
			cR703 += cID_OBT9						  // 30 Indica se internacao obstetrica para Parto Normal.                            
			cR703 += cTP_FATURA						  // 31 Tipo de faturamento da conta hospitalar.                                        
			cR703 += cCD_CIDOBT						  // 32 Numero do Codigo Internacional da Doenca.                                                                               
			cR703 += Space(7)						  // 33 Reservado
			cR703 += cNR_VIVO1						  // 34 Numero da declaracao de nascimento.                                             
			cR703 += cNR_VIVO2						  // 35 Numero da declaracao de nascimento.                                             
			cR703 += cNR_VIVO3						  // 36 Numero da declaracao de nascimento.                                             
			cR703 += cNR_VIVO4						  // 37 Numero da declaracao de nascimento.                                             
			cR703 += cNR_VIVO5						  // 38 Numero da declaracao de nascimento.                                             
			cR703 += cTP_OBTMULH                   // 39 Condicao da mulher em caso de obito                                             
			cR703 += cNR_DECOBT                    // 40 Numero da declaracao de obito.  
			
			If Val(cQtObiPre)>0 .Or. Val(cQtObiTar)>0
		    	cR703 += cCD_CIDOBT 				// 41 CD_CID_OBITO_1                  
		    Else
		    	cR703 += Space(6) 					// 41 CD_CID_OBITO_1
		    EndIf                 
		    
		    cR703 += Space(6) 						// 42 CD_CID_OBITO_2                  
		    cR703 += Space(6) 						// 43 CD_CID_OBITO_3
		    cR703 += Space(6) 						// 44 CD_CID_OBITO_4
		    cR703 += Space(6) 						// 45 CD_CID_OBITO_5		                                              
		
		    If Val(cQtObiPre)>0 .Or. Val(cQtObiTar)>0
		    	cR703 += Padr(cNR_DECOBT,17) 		// 46 NR_DECLARA_OBITO_1                  
		    Else
		    	cR703 += Space(17) 				// 46 NR_DECLARA_OBITO_1
		    EndIf                 
							    
   		    cR703 += Space(17) 					// 47 NR_DECLARA_OBITO_2                  
		    cR703 += Space(17) 					// 48 NR_DECLARA_OBITO_3
		    cR703 += Space(17) 					// 49 NR_DECLARA_OBITO_4
		    cR703 += Space(17) 					// 50 NR_DECLARA_OBITO_5 
		    
		   	cR703 += cNota	// 51 Numero da nota de controle da Unimed                                            
			cR703 += PadR(cTpRegInt,1)						// 52 Regime de Internacao                                                               
			
			nQtd_703++                
			
        Endif	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava R702 do arquivo temporario...						                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    R02->(Reclock("R02",.T.))
	    R02->Chave := (cLote+cNota+"702")
	    R02->R702  := cR702
	    R02->(MsUnlock())
		nQtd_702++  
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava R703 do arquivo temporario...						                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    R03->(Reclock("R03",.T.))
	    R03->Chave := (cLote+cNota+"703")
	    R03->R703  := cR703
	    R03->(MsUnlock())
		
		cIndCli := alltrim(RetPonto(alltrim(&(cAliCab+"->"+cAliCab+"_INDCLI"))+alltrim(&(cAliCab+"->"+cAliCab+"_INDCL2"))))
		While !Empty(cIndCli)
			cR705 := Space(8)						  	// 01 Sequencial
			cR705 += Space(3)						  	// 02 Tipo de Registro
			cR705 += cLote							  	// 03 Nro do Lote
			cR705 += Space(11)							// 04 Reservado
			cR705 += '1'						     	// 05 Tipo de resgistro
			cR705 += padr(subs(cIndCli,1,100),100)	  	// 06 Descrição do complemento da nota.			
			cR705 += cNota							  	// 07 Nro da Nota
			
			R05->(Reclock("R05",.T.))
		    R05->Chave := (cChaNot+"705")
			R05->R705  := cR705
			R05->(MsUnlock())
			nQTD_705++
			cIndCli := subs(cIndCli,101,Len(alltrim(&(cAliCab+"->"+cAliCab+"_INDCLI"))+alltrim(&(cAliCab+"->"+cAliCab+"_INDCL2"))))// vai ate o tamanho dos campos 
		Enddo
	Enddo	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coloca diferenca em mat/med                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If  nTotFat <> nValor
        If  nRecMat <>  0 .or. nRecOut <> 0
            If  nRecMat <>  0 
                R04->(dbGoTo(nRecMat))
            Else
                R04->(dbGoTo(nRecOut))
            Endif
            nDif := noround(noround(nValor * 100,0) - noround(nTotFat * 100,0),0)
            nVlr := val(substr(R04->R704,109,14)) 
            If  (nVlr + nDif) >= 0
                nTotFat  += nDif / 100
				nTot_Ser += nDif / 100
                nVlr     += nDif 
   		        R04->(Reclock("R04",.F.))
   		        cR04 := R04->R704
		        R04->R704  := substr(cR04,1,108) + strzero(nVlr,14) + substr(cR04,123,Len(cR04))
		        R04->(MsUnlock())
            Endif
        Endif
    Endif
    If  nTotFat <> nValor
        aadd(aLog1,{"Arquivo gerado ","Oper: " + mv_par01 + "   Titulo: " + cPrefixo + " " + cNumTit,"Movimento:  "+ alltrim(transform(nTotFat,"@E 999,999,999.99")) + "   Fatura:  "+alltrim(transform(nTotFat,"@E 999,999,999.99"))})
  	Endif
	R02->(DbGoTop())
	If  ! R02->(EOF())
        PTULn("701",.T.)
		PlsPTU(padr(mv_par06,6),cArqNom,cDirNov)
		aadd(aLog1,{"Arquivo gerado ","Oper: " + mv_par01 + "   Titulo: " + cPrefixo + " " + cNumTit,"Movimento:  "+ alltrim(transform(nTotFat,"@E 999,999,999.99")) + "   Fatura:  "+alltrim(transform(nTotFat,"@E 999,999,999.99"))})
	Endif
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Verifica se existe log de ocorrencias                                    ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If  len(aLog1) > 0 .or. ;
        len(aLog2) > 0
        If  len(aLog1) > 0
            For i := 1 to len(aLog1)
                aadd(aLog,aLog1[i])
            Next
        Endif
        If  len(aLog2) > 0
            For i := 1 to len(aLog2)
                aadd(aLog,aLog2[i])
            Next
        Endif
        aadd(aLog,{"","",""})
    Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha arquivo temporario...                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	R02->(dbCloseArea())
	R03->(dbCloseArea())
	R04->(dbCloseArea())
	R05->(dbCloseArea())
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha temporario...						                         		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAliasTrb)->(DBCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao      						                         		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA700Enviado
Retorna String para verificar se procedimento eh Consulta

@author  Daher
@version P11
@since   08/10/04
/*/
//------------------------------------------------------------------- 


Function PLSA700Enviado(cChave)

Local aArea			:= GetArea()

BBT->(DbSetOrder(7))
BBT->(DbGoTop())

If  BBT->(MsSeek(xFilial("BBT")+cChave))
	BBT->(Reclock("BBT",.F.))
	BBT->BBT_ENV700 := "1"
	BBT->(MsUnlock())
Else 
	MsgAlert("Erro ao marcar fatura como enviada. Fatura de Intercambio nao Encontrada! - "+cUnimed + cNumero)
Endif
RestArea(aArea)
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSRSCon70
Retorna String para verificar se procedimento eh Consulta

@author  Daher
@version P11
@since   08/10/04
/*/
//------------------------------------------------------------------- 
Function PLSRSCon70()

Local aConsultas := {AllTrim(GETMV("MV_PLSCDCO"))}
Local cRet1 := ""
Local cRet2 := ""
Local nFor  := 0
Local aRet  := {}

If ExistBlock("PLSISCON")
	aRet := ExecBlock("PLSISCON",.F.,.F.)
	For nFor := 1 To Len(aRet)
		aadd(aConsultas,aRet[nFor])
	Next
Endif

For nFor := 1 To Len(aConsultas)
	cRet1 += Subs(aConsultas[nFor],1,2)+","
	cRet2 += AllTrim(Subs(aConsultas[nFor],3,16))+","
Next

Return({cRet1,cRet2})

//-------------------------------------------------------------------
/*/{Protheus.doc} AjustaSX1
Cria o pergunte padrao	

@author  Daher
@version P11
@since   18/10/04
/*/
//------------------------------------------------------------------- 
Static Function AjustaSX1()

If SX1->(Dbseek(cPerg+'04'))

	If SX1->X1_PERGUNT<>"Ano/Mes Pagamento de	"
		SX1->(DbGoTop())
		If SX1->(Dbseek(cPerg))
		    While !Eof() .And. SX1->X1_GRUPO ==cPerg
				SX1->(RecLock("SX1",.F.))
	   			SX1->(DbDelete())
		   		SX1->(MsUnLock()) 
		   		SX1->(Dbskip())
		   	Enddo
		Endif

		PutSx1(cPerg,"01","Unimed Origem   		","","","mv_ch1","C",04,0,0,"G","","B39PLS","","","mv_par01","","","","","","","","","","","","","","","","", {"Informar a Unimed de Origem"}, {}, {}, "")
		PutSx1(cPerg,"02","Envio de Mat/Med 	","","","mv_ch2","N",01,0,0,"C","","","","","mv_par02","Fechado","","","","Aberto","","","","","","","","","","","", {"Enviar Mat/Med"}, {}, {}, "")
		PutSx1(cPerg,"03","Enviar           	","","","mv_ch3","N",01,0,0,"C","","","","","mv_par03","Não Enviados","","","","Ja Enviados","","","Todas","","","","","","","","", {"Verifica os tipos de registros a ser enviados"}, {}, {}, "")
		PutSx1(cPerg,"04","Ano/Mes Pagamento de	","","","mv_ch4","C",06,0,0,"C","","","","","mv_par04","","","","","","","","","","","","","","","","", {"Informar o mes do lote do pré-pagamento"}, {}, {}, "")
		PutSx1(cPerg,"05","Ano/Mes Pagamento Ate","","","mv_ch5","C",06,0,0,"C","","","","","mv_par05","","","","","","","","","","","","","","","","", {"Informar o mes do lote do pré-pagamento"}, {}, {}, "")
		PutSx1(cPerg,"06","LayOut A700      	","","","mv_ch6","C",10,0,0,"G","","","","","mv_par06","","","","","","","","","","","","","","","","", {"Codigo do Layout para Exportação"}, {}, {}, "")
		PutSx1(cPerg,"07","Diretorio de Gravação","","","mv_ch7","C",50,0,2,"G","","","","","mv_par07","","","","","","","","","","","","","","","","", {"Diretorio de Gravação do arquivo"}, {}, {}, "")
		PutSx1(cPerg,"08","Tp.Tab. AMB			","","","mv_ch8","C",02,0,0,"G","","B41PLS","","","mv_par08","","","","","","","","","","","","","","","","", {"Diretorio de Gravação do arquivo"}, {}, {}, "")
		PutSx1(cPerg,"09","Imprimir Nota		","","","mv_ch9","N",01,0,0,"C","","","","","mv_par09","Numero da Guia","","","","Numero Impresso","","","","","","","","","","","", {"Imprimir Nota"}, {}, {}, "")
		PutSx1(cPerg,"10","Cod.Prestador		","","","mv_cha","N",01,0,0,"C","","","","","mv_par10","Codigo RDA","","","","Nr.Cons.Reg.","","","","","","","","","","","", {"Codigo do Prestador"}, {}, {}, "")
		PutSx1(cPerg,"11","Converter CBHPM		","","","mv_chb","N",01,0,0,"C","","","","","mv_par11","Não","","","","Sim","","","","","","","","","","","", {"Converter CBHPM"}, {}, {}, "")
		PutSx1(cPerg,"12","Ano/Mes Referencia  	","","","mv_chc","C",06,0,0,"C","","","","","mv_par12","","","","","","","","","","","","","","","","", {"Informar o mes de referencia"}, {}, {}, "")

  	EndIf
  	
EndIf

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} VeNomeA700
Sequencial para criar o nome do arquivo a700 	

@author  PLS TEAM
@version P11
@since   26/10/04
/*/
//------------------------------------------------------------------- 
Function VeNomeA700(cOpeDes)
Local cSequen
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta sequencial para nome do arquivo...		                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BA0->(MsSeek(xFilial("BA0")+cOpeDes))
		cSequen := BA0->BA0_A700
	    If val(cSequen) < 9999
	    	cProxSeq := strzero(val(cSequen)+1,4)
	    	cSequen  := cProxSeq
	    Else
	    	cProxSeq := "0000"
	    	cSequen  := cProxSeq
	    Endif
		BA0->(Reclock("BA0",.F.))
		BA0->BA0_A700 := cProxSeq
		BA0->(MsUnlock())
	Else     
		MsgAlert("Unimed Destino nao encontrada!")
		cSequen := "0000" 
		lEnvia  := .F.
	Endif
Return cSequen


Static Function RetPonto(cExp)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Corrige campos...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cExp := StrTran(cExp,"-"," ")                                       
cExp := StrTran(cExp,"."," ")
cExp := StrTran(cExp,"´"," ") 
cExp := StrTran(cExp,","," ") 
cExp := StrTran(cExp,"("," ") 
cExp := StrTran(cExp,")"," ") 
cExp := StrTran(cExp,"/"," ") 
cExp := StrTran(cExp,"\"," ") 
cExp := StrTran(cExp,":"," ") 
cExp := StrTran(cExp,"^"," ")
cExp := StrTran(cExp,"*"," ")
cExp := StrTran(cExp,"$"," ")
cExp := StrTran(cExp,"#"," ")
cExp := StrTran(cExp,"!"," ")
cExp := StrTran(cExp,"["," ")
cExp := StrTran(cExp,"]"," ")
cExp := StrTran(cExp,"?"," ")
cExp := StrTran(cExp,";"," ")
cExp := StrTran(cExp,"ç","c")
cExp := StrTran(cExp,"`"," ")
cExp := StrTran(cExp,Chr(166)," ")
cExp := StrTran(cExp,Chr(167)," ")
cExp := StrTran(cExp,"á","a")
cExp := StrTran(cExp,"ã","a")                                     
cExp := StrTran(cExp,"à","a")
cExp := StrTran(cExp,"â","a")
cExp := StrTran(cExp,"é","e")
cExp := StrTran(cExp,"è","e")
cExp := StrTran(cExp,"ê","e")
cExp := StrTran(cExp,"í","i")
cExp := StrTran(cExp,"ì","i")
cExp := StrTran(cExp,"ó","o")
cExp := StrTran(cExp,"ò","o")
cExp := StrTran(cExp,"õ","o")
cExp := StrTran(cExp,"ô","o")
cExp := StrTran(cExp,"ú","u")
cExp := StrTran(cExp,"ù","u")
cExp := StrTran(cExp,"Á","A")
cExp := StrTran(cExp,"À","A")
cExp := StrTran(cExp,"Â","A")
cExp := StrTran(cExp,"Ã","A")
cExp := StrTran(cExp,"É","E")
cExp := StrTran(cExp,"È","E")
cExp := StrTran(cExp,"Ê","E")
cExp := StrTran(cExp,"Í","I")
cExp := StrTran(cExp,"Ì","I")
cExp := StrTran(cExp,"Ó","O")
cExp := StrTran(cExp,"Ò","O")
cExp := StrTran(cExp,"Õ","O")
cExp := StrTran(cExp,"Ô","O")
cExp := StrTran(cExp,"Ú","U")
cExp := StrTran(cExp,"Ç","C")
cExp := StrTran(cExp,"@"," ")
cExp := StrTran(cExp,"%"," ")
cExp := StrTran(cExp,"~"," ")
cExp := StrTran(cExp,"¨"," ")
cExp := StrTran(cExp,"{"," ")
cExp := StrTran(cExp,"}"," ")
cExp := StrTran(cExp,"+"," ")
cExp := StrTran(cExp,"-"," ")
cExp := StrTran(cExp,"="," ")
cExp := StrTran(cExp,"_"," ")
cExp := StrTran(cExp,"<"," ")
cExp := StrTran(cExp,">"," ")
cExp := StrTran(cExp,"&"," ")
cExp := StrTran(cExp,"|"," ")
                       
If ExistBlock("PLS500RP")
	cExp := ExecBlock("PLS500RP",.F.,.F.,{cExp})  
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(cExp)

//-------------------------------------------------------------------
/*/{Protheus.doc} A700Mark
Seleciona o titupo para geraçõa do arquivo texto

@author  PLS TEAM
@version P11
@since  04/07/2011
/*/
//------------------------------------------------------------------- 
Function A700Mark(lCheck,cMarca,lInverte)


DbSelectArea("TMP")
TMP->(Reclock("TMP",.F.))
If TMP->MARK2 <>cMarca
	TMP->MARK2:=cMarca
Else
	TMP->MARK2:=""
Endif
TMP->(MsUnlock())


oMark:oBrowse:Refresh()
oDlg:Refresh()
Return()     


//-------------------------------------------------------------------
/*/{Protheus.doc} VerFaixaData
Seleciona o titupo para geraçõa do arquivo texto

@author  PLS TEAM
@version P11
@since  04/07/2011
/*/
//------------------------------------------------------------------- 
Static Function VerFaixaData(cParam,ntipo)


If ntipo =1                                      
	dDataCalc:=cToD("01"+"/"+Substr(MV_PAR05,5,2)+"/"+Substr(MV_PAR05,1,4))
Else
	dDataCalc:=cToD("27"+"/"+Substr(MV_PAR05,5,2)+"/"+Substr(MV_PAR05,1,4))
	While .T.
		dNewData := dDataCalc    
		dDataCalc:=dNewData+1
		If Month(dDataCalc)=Val(Substr(MV_PAR05,5,2)) 
		  Loop
		Else
		  dDataCalc :=dNewData  
		  Exit
		Endif
	Enddo
Endif  
                                                                  
If Empty(dDataCalc)
	dDataCalc:=dDataBase
Endif


Return(dDataCalc) 


//-------------------------------------------------------------------
/*/{Protheus.doc} RetExecutante
Retorna os dados do profissional executante

@author  Lucas Nonato
@version P11
@since   19/10/2016
/*/
//------------------------------------------------------------------- 
Static Function RetExecutante(cCodRda, cChave)
Local cTpPessoa	 := Space(1)
Local cCGC		 := Space(14)
Local cCnes 	 := Space(7)
Local cCdMun	 := Space(7)
Local cOldAlias := Alias()
Local nOldRecno := Recno()
Local nOldIndex := IndexOrd()

BAU->(DbSetOrder(1))
BAU->(MsSeek( xFilial("BAU")+ cCodRda ))

cTpPessoa  	:= BAU->BAU_TIPPE
cCGC   		:= BAU->BAU_CPFCGC

BB8->(DbSetOrder(1))
If BB8->(dbSeek(xFilial("BB8") + cChave ))
	cCnes   := IIf(!Empty(BB8->BB8_CNES),PadR(BB8->BB8_CNES, 7),"9999999")
	cCdMun := IIf(!Empty(BB8->BB8_CODMUN),BB8->BB8_CODMUN,"0000000")
Else
	cCnes   := "9999999"
	cCdMun := IIF(!Empty(BAU->BAU_MUN),BAU->BAU_MUN,"0000000")
EndIf

If ! Empty(cOldAlias)
   DbSelectArea(cOldAlias)
   DbGoTo(nOldRecno)
   DbSetOrder(nOldIndex)
Endif

Return {cTpPessoa,cCGC,cCnes,cCdMun}

//-------------------------------------------------------------------
/*/{Protheus.doc} RetSolicitante
Retorna os dados do profissional solicitante

@author  Lucas Nonato
@version P11
@since   19/10/2016
/*/
//------------------------------------------------------------------- 
Static Function RetSolicitante(cAliasCab, cChave)
Local cNome		 := Space(40)
Local cCGC		 := Space(14)
Local cCBOSSol  := '000000'
Local cCdMun	 := Space(7)
Local cNrConsReq:= Space(15)
Local cUFConsReq:= Space(2)
Local cSgConsReq:= Space(12)
Local cOldAlias := Alias()
Local nOldRecno := Recno()
Local nOldIndex := IndexOrd()

BAU->(DbSetOrder(1))
BAU->(MsSeek( xFilial("BAU")+ &(cAliasCab + "->" + cAliasCab + "_REGSOL") ))

BAQ->(DBSetOrder(1))
If  BAQ->(DbSeek(xFilial("BAQ")+PlsIntPad()+BD6->BD6_ESPSOL)) .And. !Empty(BAQ->BAQ_CBOS)     
	cCBOSSol := Substr(PLSDELIM(BAQ->BAQ_CBOS),1,6) 
Else
	cCBOSSol := '000000'
Endif

cNome  		:= SubStr(BAU->BAU_NOME,1,40)
cCGC   		:= BAU->BAU_CPFCGC
cNrConsReq	:= PadR(BAU->BAU_CONREG, 15) 
cUFConsReq 	:= PadR(BAU->BAU_ESTCR, 2)
cSgConsReq 	:= PadR(BAU->BAU_SIGLCR, 12)

BB8->(DbSetOrder(1))
If BB8->(dbSeek(xFilial("BB8") + cChave ))
	cCnes   := IIf(!Empty(BB8->BB8_CNES),PadR(BB8->BB8_CNES, 7),"9999999")
Else
	cCnes   := "9999999"
EndIf

If ! Empty(cOldAlias)
   DbSelectArea(cOldAlias)
   DbGoTo(nOldRecno)
   DbSetOrder(nOldIndex)
Endif

Return {cCGC,cNome,cSgConsReq,cNrConsReq,cUFConsReq,cCBOSSol}
