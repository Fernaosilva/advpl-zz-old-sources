#Include 'Protheus.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT013

Realiza a geracao do registro T013 do TAF

@Param aWizard    -> Parametrizacoes da Wizard
		cDirSystem -> Nome da Pasta do System

@Return ( Nil )

@Author  Rodrigo Aguilar
@Since   19/03/2015
@Version 1.0

/*/
//-------------------------------------------------------------------
Function RegT013( aWizard, cDirSystem, aArqGer, aLaySel, lDefLayout, cNotaDe, cNotaAte, aParamMT ) 
	
Local cSelect	   := ""
Local cFrom 	      := ""
Local cWhere 	   := ""
Local cOrderby     := ""
Local cAlsSA       := ""
Local cAlsSF       := ""
Local cChvSeek     := ""
Local cChvSeek02   := ""
Local cSitExt      := ""
Local cIndPgto     := ""
Local cEspecie     := ""
Local cProd        := ""
Local cDoctms      := ""
Local cChv115		:= ""
Local cVol115	   := ""
Local cIndFrt      := ""
Local cFrete       := ""
Local cChvNf       := ""
Local cIndEmit     := ""
Local cEntSai      := ""
Local cTipoDoc     := ""
Local cChvSf3      := ""
Local cCodTensao   := ""
Local cCmpSimpN    := ""
Local cCmpRegPB    := ""
Local cCmpTPCTE    := ""
Local cCDCChv      := ""
Local cMVEstado    := ""
Local cUFRESpd     := ""
Local cMV_StUf     := ""
Local cMV_StUfS    := ""
Local cMVSTNIEUF   := ""
Local cMVSUBTRIB   := ""
Local cMVCFE210    := ""
Local cOpSemF      := ""
Local cTpNota      := ""
Local cTipoPart    := ""
Local cQueryMT     := ""
Local _cEntSai     := ""
Local cCompMT      := ""
Local cJobAux	     := ""

Local nlY          := 0
Local nVlAbtNT     := 0
Local nRecCD6T013  := 0
Local nRecSFXT013  := 0
Local nHdlTxt	     := 0
Local cTxtSys      := 0
Local cTxtSys02    := 0
Local nlX          := 0
Local nL           := 0
Local nEstCred     := 0

Local lSigaEIC     := .F. 
Local lSitDocExt   := .F. 
Local lF1TpCte     := .F. 
Local lSitDocCDT   := .F.
Local lIntTMS      := .F.
Local lGerT013AN   := .F.
Local lAchouCD3    := .F.

Local lAchouCDT    := .F.
Local lAchouCDG    := .F.
Local lAchouCD5    := .F.
Local lAchouCDC    := .F.
Local lAchouCDD    := .F.
Local lAchouCDE    := .F.
Local lAchouCDF    := .F.
Local lAchouCD4    := .F.
Local lAchouSFU    := .F.
Local lAchouCD0    := .F.
Local lAchouCD6    := .F.
Local lAchouCD7    := .F.
Local lAchouCD8    := .F.
Local lAchouCD9    := .F.
Local lAchouSFX    := .F.
Local lAchouDT6    := .F.
Local lAchouDUD    := .F.

Local lAchouDT5    := .F.
Local lAchou2DUL   := .F.
Local lAchouDT8    := .F.
Local lAchouDTC    := .F.
Local lAchouDUL    := .F.
Local lAchouDTQ    := .F.
Local lAchouDTR    := .F.
Local lAchouDA3    := .F.
Local lSeekCDH     := .F.
Local lNewCFrt     := .F.
Local lFirst       := .F.
Local lFound       := .T.
Local lResF3FT     := .F.
Local lDT5Sol      := .F.
Local lMultThr     := .F. 

Local aRegs        := {}
Local aParcTit     := {}
Local aCmpAntSFT   := {}
Local aVImport     := {}
Local aLanCDA      := {}
Local aRegT012     := {}
Local aRegT012AA   := {}
Local aRegT013AN   := {}
Local aRegT015     := {}
Local aRegT015AA   := {}
Local aRegT015AB   := {}
Local aRegT015AC   := {}
Local aRegT015AD   := {}
Local aRegT015AE   := {}
Local aRegT015AF   := {}
Local aRegT015AG   := {}
Local aRegT015AH   := {}
Local aRegT015AI   := {}
Local aRegT013AP   := {}
Local aPartREM     := {}
Local aPartDES     := {}
Local aPartCON     := {}
Local aPartDPC     := {}
Local aPartDoc     := {}
Local aLivros      := {}
Local aAreaCDC     := {}
Local aThread      := {}
Local aParSX6      := {}
Local aInfoCompl   := {}
 
Local cIndNat      := "0"
Local cReg         := "T013"
Local cAliasCDT    := "CDT"
Local cAliasDT6    := "DT6"
Local cAliasCDC    := "CDC"
Local cAliasSF6    := "SF6"
Local cConcat      := "+"
Local cApurSep     := '*'

Local cDataDe      := DToS( aWizard[1][3] )
Local cDataAte     := DToS( aWizard[1][4] )

Local cAliasQry    := GetNextAlias()
Local cTabAlias    := GetNextAlias()
Local cCmpFrete    := "F1_FRETE"
Local cD2_Re       := GetMv("MV_RE",,"")
Local lF1TpFrete   := SF1->( ColumnPos( 'F1_TPFRETE' ) ) > 0

Local aMovSemIe    := {}
Local lDifalFcp	   := SFT->( ColumnPos( 'FT_DIFAL' ) ) > 0 .and. SFT->( ColumnPos( 'FT_VFCPDIF' ) ) > 0
Local oError := ErrorBlock( { |Obj| Conout( "Mensagem de Erro: " + Chr(10)+ Obj:Description + chr(10) + Obj:ErrorStack ) } )

Local lTafKey       := SFT->( ColumnPos( 'FT_TAFKEY' ) ) > 0
Local lEmptyTafKey  := .F.

Local aClasFis    := {} 
Private cInc 		:= "000001"
Private cSomaItem	:= '000'
Private cTpSaida	:= "3"
Private aDadosST1 	:= {}

Private oProcess := Nil

Default aInfE313     := {}


//Tratamento para que caso ocorra Erro durante o processamento não estoure na tela
//é exibida uma mensagem tratada do erro para o usuário final
Begin Sequence
	
	//Atribuindo os valores recebidos por parametros para as variaveis de processamento
	_cEntSai	:= aParamMT[1]
	lMultThr	:= aParamMT[2]
	aThread	:= aParamMT[3]
	cQueryMT	:= aParamMT[4]
	cConcat	:= aParamMT[5]
	cTpSaida 	:= aParamMT[6]
	cJobAux	:= aParamMT[7]
	cNumThr	:= Iif( lMultThr, aParamMT[8] , _cEntSai )
	aRegT022AB := aParamMT[9]
	aVlrMovST  := aParamMT[10]
	aIcmPago   := aParamMT[11]
	aLanCDA2   := aParamMT[12]
	aInfRgE313 := aParamMT[13]
		
	//Caso seja processamento em multi thread inicio as variaveis globais 
	If lMultThr
	
		//Status 1 - Iniciando execucao do Job
		PutGlbValue( cJobAux , "1" )
		GlbUnLock()
						
		//Status 2 - Iniciou os parametros e abriu tabela
		PutGlbValue( cJobAux , "2" )
		GlbUnLock()
	EndIf
	
	//----------------------------------------------------------------------------------------------------
	//Denis R. de Oliveira 23/06/2015
	//Alteração na geração do arquivo temporário, devido a problemas na geração do registro em multThread 		
	//----------------------------------------------------------------------------------------------------
	cTxtSys      := cDirSystem +  IIf(isSrvUnix(),"/","\") + cReg   + IIf(lMultThr,cNumThr,_cEntSai) + ".TXT"   
		
	nHdlTxt	   := IIf( cTpSaida == "1" , MsFCreate( cTxtSys )   , 0 )
		
	Aadd(aArqGer, cTxtSys)
	
	//Caso seja integração Banco a Banco
	If cTpSaida == "2"
	
		cAliasST1 := ( Alltrim( Str( ThreadId() ) ) )
		
		//Abre TAFST1 
		dbUseArea( .T., "TOPCONN", "TAFST1", cAliasST1, .T., .F. )
			
	EndIf
	
	//Carrego os Parametros
	aParSX6 	:= GParMxExt()  	
			
	//Neste momento Se Seta o ambiente verificando se a tabela CDT existe na base de dados                                                   
	SPEDOpenEnv( .T., @lAchouCDT , , @lIntTMS, , )
		
	//Iniciando as variaveis com o valor dos parametros  
	cMVEstado    := aParSX6[ 01 ]
	cUFRESpd     := aParSX6[ 02 ]
	cMVSTNIEUF  	:= aParSX6[ 10 ]
	
	//Indica se existe integração com o EIC
	lSigaEIC    := ( aParSX6[ 03 ] == "S" )
	
	//Define os estados a serem utilizados para o artigo 281
	cMV_StUf    := aParSX6[ 08 ]			
	
	//Define os estados a serem utilizados para o artigo 281 - para as saidas
	cMV_StUfS   := aParSX6[ 09 ]			
	
	cMVSUBTRIB  	:= SpedPrSeq( "MV_SUBTRIB" )
	cMVCFE210   	:= SpedPrSeq( "MV_CFE210", "1410,1411,1414,1415,1660,1661,1662,2410,2411,2414,2415,2660,2661,2662" )
	cOpSemF     	:= LeParSeq( aParSX6[ 04 ] )
	
	lResF3FT     := aParSX6[ 11 ]
	
	//Periodo de Processamento do Extrator	
	cDataDe      := DToS( aWizard[1][3] )
	cDataAte     := DToS( aWizard[1][4] )
	
	cApurSep		:= Alltrim( aParSX6[ 12 ] )
	
	lDT5Sol		:= DT5->( FieldPos( "DT5_CODSOL" ) ) > 0	
	
	//Montando a Estrutura da Query
	cSelect := "FT_FILIAL, FT_TIPOMOV, FT_TIPO ,FT_FORMUL ,FT_CLIEFOR ,FT_LOJA ,FT_SERIE "
	cSelect += ",FT_NFISCAL ,FT_ENTRADA ,FT_EMISSAO ,FT_CHVNFE ,FT_TOTAL ,FT_DESCONT ,FT_NFISCAL "
	cSelect += ",FT_ESPECIE ,FT_VALCONT ,FT_ENTRADA ,FT_DESPESA ,FT_FRETE ,FT_PRODUTO "
	cSelect += ",FT_ITEM ,FT_DTCANC ,FT_CFOP ,FT_ALIQICM ,FT_PDV ,FT_BASEICM ,FT_VALICM "
	cSelect += ",FT_ISENICM ,FT_OUTRICM ,FT_ICMSRET ,FT_CONTA ,FT_ESTADO ,FT_OBSERV "
	cSelect += ",FT_NFORI ,FT_SERORI ,FT_NRLIVRO ,FT_CODBCC ,FT_QUANT ,FT_PRCUNIT "
	cSelect += ",FT_CODISS ,FT_PAUTPIS ,FT_VALPIS ,FT_VALCOF ,FT_BASEPIS ,FT_BASECOF "
	cSelect += ",FT_ALIQCOF ,FT_ALIQPIS ,FT_PAUTCOF ,FT_CLASFIS ,FT_CTIPI ,FT_CSTPIS "
	cSelect += ",FT_CSTCOF ,FT_ICMSCOM ,FT_ALIQIPI ,FT_BASEIPI ,FT_VALIPI ,FT_ISENIPI "
	cSelect += ",FT_OUTRIPI ,FT_ALIQIPI ,FT_ALIQPS3 ,FT_BASEPS3 ,FT_VALPS3 ,FT_ALIQCF3 "
	cSelect += ",FT_BASECF3 ,FT_VALCF3 ,FT_BASEIRR ,FT_VALIRR ,FT_BASEINS ,FT_VALINS "
	cSelect += ",FT_BASERET ,FT_ISENRET ,FT_OUTRRET ,FT_TNATREC ,FT_CNATREC ,FT_CREDST, FT_MARGEM "
	cSelect += ",FT_OBSSOL ,FT_SOLTRIB ,FT_GRUPONC ,FT_ALIQSOL, FT_RGESPST, FT_PRODUTO, FT_EMISSAO, FT_OBSICM, FT_VALANTI, FT_NATOPER "	
	
	//verifico a existencia do campo no dicionário de dados 
	If lTafKey
		cSelect += ", FT_TAFKEY "
	endif
	
	if lDifalFcp
		cSelect += ", FT_DIFAL, FT_VFCPDIF, FT_BASEDES "
	endif
	
	if !(SerieNfId("SFT",3,"FT_SERIE")=="FT_SERIE")
		cSelect += ", FT_SDOC "
	Endif

	cSelect += ",FT_PAUTIPI "
	cSelect += ",FT_INDNTFR "
	cSelect += ",FT_DESCICM "
	cSelect += ",FT_DESCZFR "
	cSelect += ",A1_COD ,A1_EST ,A1_COD_MUN "
	cSelect += ",A1_SIMPNAC "
	cSelect += ",A1_REGPB "
	cSelect += ",A2_SIMPNAC "
	//cSelect += ",A2_REGPB "
	
	//Movimento de Entrada
	If _cEntSai == "E" 
		cSelect += ",F1_TPCTE "
		cSelect += ",F1_PREFIXO ,F1_DUPL, F1_VALBRUT, F1_VALMERC, F1_FRETE, F1_TPFRETE  "
		cSelect += ",D1_CC ,D1_TES, D1_PEDIDO, D1_ITEM, D1_ESTCRED, D1_CLASFIS, D1_CF, D1_VALANTI "
		dbSelectArea("SD1")
		if lDifalFcp .and. SD1->(ColumnPos("D1_ALFCCMP"))>0 .and. SD1->(ColumnPos("D1_ALIQCMP"))>0
			cSelect += ",D1_ALFCCMP, D1_ALIQCMP "
		endif
	//Movimento de Saída
	Else
		cSelect += ",F2_PBRUTO ,F2_PLIQUI ,F2_VEICUL1 ,F2_VEICUL2 ,F2_VEICUL3 ,F2_PREFIXO ,F2_DUPL ,F2_NFCUPOM ,F2_TRANSP, F2_VALBRUT, F2_VALMERC"
		cSelect += ",D2_CCUSTO ,D2_TES, D2_PEDIDO, D2_ESTCRED,  " + IIf(!Empty(cD2_Re),Alltrim(cD2_Re),"D2_PREEMB")
		if lDifalFcp
			cSelect += ",D2_ALFCCMP, D2_ALIQCMP "
		endif
	EndIf
	
	cSelect += ",B1_UM ,B1_TAB_IPI ,B1_CLASSE ,B1_ORIGEM "
	cSelect += ",B1_VLR_PIS ,B1_VLR_COF ,B1_IMPORT, B1_COD, B1_CODISS "  
	
	cSelect += ",B5_CEME "
		
	cSelect += ",SA1.A1_COD ,SA1.A1_EST ,SA1.A1_COD_MUN ,SA1.A1_CGC "
	cSelect += ",SA1.A1_PAIS ,SA1.A1_NOME ,SA2.A2_COD ,SA2.A2_EST "
	cSelect += ",SA2.A2_COD_MUN ,SA2.A2_CGC ,SA2.A2_PAIS ,SA2.A2_NOME "
	cSelect += ",SF4.F4_MOVFIS, SF4.F4_CODIGO, SF4.F4_TEXTO, SF4.F4_ICM, SF4.F4_CREDICM, SF4.F4_LFICM, SF4.F4_CONSUMO, SF4.F4_ANTICMS, SF4.F4_SITTRIB, SF4.F4_TRFICM, SF4.F4_ESTCRED "
	
	If lAchouCDT
		If !( CDT->( Eof() ) .And. CDT->( Bof() ) )
			cSelect += ",( SELECT MAX( CDT.R_E_C_N_O_ ) FROM " + RetSqlName( "CDT" ) + " CDT "
			cSelect += "WHERE CDT_FILIAL = '" + xFilial( "CDT" ) + "'"
			cSelect += " AND CDT_TPMOV = FT_TIPOMOV "
			cSelect += " AND CDT_DOC = FT_NFISCAL "
			cSelect += " AND CDT_SERIE = FT_SERIE "
			cSelect += " AND CDT_CLIFOR = FT_CLIEFOR "
			cSelect += " AND CDT_LOJA = FT_LOJA "
			cSelect += " AND CDT.D_E_L_E_T_ = '') nRecnoCDT "
		Else		
			lAchouCDT := .F.
		EndIf
	EndIf
		
	If !( CDG->( Eof() ) .And. CDG->( Bof() ) )
		cSelect += ",( SELECT MAX( CDG.R_E_C_N_O_ ) FROM " + RetSqlName( "CDG" ) + " CDG "
		cSelect += " WHERE CDG_FILIAL = '" + xFilial( "CDG" ) + "' "
		cSelect += " AND CDG_TPMOV = FT_TIPOMOV " 
		cSelect += " AND CDG_DOC = FT_NFISCAL "
		cSelect += " AND CDG_SERIE = FT_SERIE "
		cSelect += " AND CDG_CLIFOR =  FT_CLIEFOR "
		cSelect += " AND CDG_LOJA =  FT_LOJA "
		cSelect += " AND CDG.D_E_L_E_T_ = '' ) nRecnoCDG "	
	
		lAchouCDG := .T.
	EndIf
	
	If !( CD5->( Eof() ) .And. CD5->( Bof() ) )
		cSelect += ",( SELECT MAX( CD5.R_E_C_N_O_ ) FROM " + RetSqlName( "CD5" ) + " CD5 "
		cSelect += " WHERE CD5_FILIAL = '" + xFilial( "CD5" ) + "' "
		cSelect += " AND CD5_DOC = FT_NFISCAL "
		cSelect += " AND CD5_SERIE = FT_SERIE "
		cSelect += " AND CD5_FORNEC =  FT_CLIEFOR "
		cSelect += " AND CD5_LOJA =  FT_LOJA "
		cSelect += " AND FT_TIPOMOV = 'E' "
		cSelect += " AND CD5.D_E_L_E_T_ = '' ) nRecnoCD5 "
		
		lAchouCD5 := .T.
	EndIf

	If !( CDC->( Eof() ) .And. CDC->( Bof() ) )	
		cSelect += ",( SELECT MAX( CDC.R_E_C_N_O_ ) FROM " + RetSqlName( "CDC" ) + " CDC "
		cSelect += " WHERE CDC_FILIAL = '" + xFilial( "CDC" ) + "' "
		cSelect += " AND CDC_TPMOV = FT_TIPOMOV "
		cSelect += " AND CDC_DOC = FT_NFISCAL "
		cSelect += " AND CDC_SERIE = FT_SERIE "
		cSelect += " AND CDC_CLIFOR =  FT_CLIEFOR "
		cSelect += " AND CDC_LOJA =  FT_LOJA "
		cSelect += " AND CDC.D_E_L_E_T_ = '' ) nRecnoCDC "
		
		lAchouCDC := .T.
	EndIf

	If !( CDD->( Eof() ) .And. CDD->( Bof() ) )	
		cSelect += ",( SELECT MAX( CDD.R_E_C_N_O_ ) FROM " + RetSqlName( "CDD" ) + " CDD "
		cSelect += " WHERE CDD_FILIAL = '" + xFilial( "CDD" ) + "' "
		cSelect += " AND CDD_TPMOV = FT_TIPOMOV "
		cSelect += " AND CDD_DOC = FT_NFISCAL "
		cSelect += " AND CDD_SERIE = FT_SERIE "
		cSelect += " AND CDD_CLIFOR =  FT_CLIEFOR "
		cSelect += " AND CDD_LOJA =  FT_LOJA "
		cSelect += " AND CDD.D_E_L_E_T_ = '' ) nRecnoCDD "
		
		lAchouCDD := .T.
	EndIf
	
	If !( CDE->( Eof() ) .And. CDE->( Bof() ) )
		cSelect += ",( SELECT MAX( CDE.R_E_C_N_O_ ) FROM " + RetSqlName( "CDE" ) + " CDE "
		cSelect += " WHERE CDE_FILIAL = '" + xFilial( "CDE" ) + "' "
		cSelect += " AND CDE_TPMOV = FT_TIPOMOV "
		cSelect += " AND CDE_DOC = FT_NFISCAL "
		cSelect += " AND CDE_SERIE = FT_SERIE "
		cSelect += " AND CDE_CLIFOR =  FT_CLIEFOR "
		cSelect += " AND CDE_LOJA =  FT_LOJA "
		cSelect += " AND CDE.D_E_L_E_T_ = '' ) nRecnoCDE "
		
		lAchouCDE := .T.
	EndIf

	If !( CDF->( Eof() ) .And. CDF->( Bof() ) )		
		cSelect += ",( SELECT MAX( CDF.R_E_C_N_O_ ) FROM " + RetSqlName( "CDF" ) + " CDF "
		cSelect += " WHERE CDF_FILIAL = '" + xFilial( "CDF" ) + "' "
		cSelect += " AND CDF_TPMOV = FT_TIPOMOV "
		cSelect += " AND CDF_DOC = FT_NFISCAL "
		cSelect += " AND CDF_SERIE = FT_SERIE "
		cSelect += " AND CDF_CLIFOR =  FT_CLIEFOR "
		cSelect += " AND CDF_LOJA =  FT_LOJA "
		cSelect += " AND CDF.D_E_L_E_T_ = '' ) nRecnoCDF "
		
		lAchouCDF := .T.
	EndIf
	
	If !( CD4->( Eof() ) .And. CD4->( Bof() ) )
		cSelect += ",( SELECT MAX( CD4.R_E_C_N_O_ ) FROM " + RetSqlName( "CD4" ) + " CD4 "
		cSelect += " WHERE CD4_FILIAL = '" + xFilial( "CD4" ) + "' "
		cSelect += " AND CD4_TPMOV = FT_TIPOMOV " 
		cSelect += " AND CD4_SERIE = FT_SERIE "
		cSelect += " AND CD4_DOC = FT_NFISCAL "
		cSelect += " AND CD4_CLIFOR =  FT_CLIEFOR "
		cSelect += " AND CD4_LOJA =  FT_LOJA "
		cSelect += " AND CD4.D_E_L_E_T_ = '' ) nRecnoCD4 "
		
		lAchouCD4 := .T.
	EndIf
	
	If !( SFU->( Eof() ) .And. SFU->( Bof() ) )
		cSelect += ",( SELECT MAX( SFU.R_E_C_N_O_ ) FROM " + RetSqlName( "SFU" ) + " SFU "
		cSelect += " WHERE FU_FILIAL = '" + xFilial( "SFU" ) + "' "
		cSelect += " AND FU_TIPOMOV = FT_TIPOMOV "
		cSelect += " AND FU_SERIE = FT_SERIE "
		cSelect += " AND FU_DOC = FT_NFISCAL "
		cSelect += " AND FU_CLIFOR =  FT_CLIEFOR "
		cSelect += " AND FU_LOJA =  FT_LOJA "
		cSelect += " AND FU_ITEM = SFT.FT_ITEM "
		cSelect += " AND FU_COD = SFT.FT_PRODUTO " 
		cSelect += " AND SFU.D_E_L_E_T_ = '' ) nRecnoSFU "
		
		lAchouSFU := .T.
	EndIf
	
	If !( CD0->( Eof() ) .And. CD0->( Bof() ) )
		cSelect += ",( SELECT MAX( CD0.R_E_C_N_O_ ) FROM " + RetSqlName( "CD0" ) + " CD0 "
		cSelect += " WHERE CD0_FILIAL = '" + xFilial( "CD0" ) + "' "
		cSelect += " AND CD0_TPMOV = FT_TIPOMOV "
		cSelect += " AND CD0_SERIE = FT_SERIE "
		cSelect += " AND CD0_DOC = FT_NFISCAL "
		cSelect += " AND CD0_CLIFOR =  FT_CLIEFOR "
		cSelect += " AND CD0_LOJA =  FT_LOJA "
		cSelect += " AND CD0_ITEM = SFT.FT_ITEM "
		cSelect += " AND CD0_COD = SFT.FT_PRODUTO "
		cSelect += " AND CD0.D_E_L_E_T_ = '' ) nRecnoCD0 "
		
		lAchouCD0 := .T.
	EndIf
	
	If !( CD6->( Eof() ) .And. CD6->( Bof() ) )
		cSelect += ",( SELECT MAX( CD6.R_E_C_N_O_ ) FROM " + RetSqlName( "CD6" ) + " CD6 "
		cSelect += " WHERE CD6_FILIAL = '" + xFilial( "CD6" ) + "' "
		cSelect += " AND CD6_TPMOV = FT_TIPOMOV "
		cSelect += " AND CD6_SERIE = FT_SERIE "
		cSelect += " AND CD6_DOC = FT_NFISCAL "
		cSelect += " AND CD6_CLIFOR =  FT_CLIEFOR "
		cSelect += " AND CD6_LOJA =  FT_LOJA "
		cSelect += " AND CD6_ITEM = SFT.FT_ITEM "
		cSelect += " AND CD6_COD = SFT.FT_PRODUTO "
		cSelect += " AND CD6.D_E_L_E_T_ = '' ) nRecnoCD6 "
		
		lAchouCD6 := .T.
	EndIf
	
	If !( CD7->( Eof() ) .And. CD7->( Bof() ) )
		cSelect += ",( SELECT MAX( CD7.R_E_C_N_O_ ) FROM " + RetSqlName( "CD7" ) + " CD7 "
		cSelect += " WHERE CD7_FILIAL = '" + xFilial( "CD7" ) + "' "
		cSelect += " AND CD7_TPMOV = FT_TIPOMOV "
		cSelect += " AND CD7_SERIE = FT_SERIE "
		cSelect += " AND CD7_DOC = FT_NFISCAL "
		cSelect += " AND CD7_CLIFOR =  FT_CLIEFOR "
		cSelect += " AND CD7_LOJA =  FT_LOJA "
		cSelect += " AND CD7_ITEM = SFT.FT_ITEM "
		cSelect += " AND CD7_COD = SFT.FT_PRODUTO "
		cSelect += " AND CD7.D_E_L_E_T_ = '' ) nRecnoCD7 "
		
		lAchouCD7 := .T.
	EndIf
	
	If !( CD8->( Eof() ) .And. CD8->( Bof() ) )
		cSelect += ",( SELECT MAX( CD8.R_E_C_N_O_ ) FROM " + RetSqlName( "CD8" ) + " CD8 "
		cSelect += " WHERE CD8_FILIAL = '" + xFilial( "CD8" ) + "' "
		cSelect += " AND CD8_TPMOV = FT_TIPOMOV "
		cSelect += " AND CD8_SERIE = FT_SERIE "
		cSelect += " AND CD8_DOC = FT_NFISCAL "
		cSelect += " AND CD8_CLIFOR =  FT_CLIEFOR "
		cSelect += " AND CD8_LOJA =  FT_LOJA "
		cSelect += " AND CD8_ITEM = SFT.FT_ITEM "
		cSelect += " AND CD8_COD = SFT.FT_PRODUTO " 
		cSelect += " AND CD8.D_E_L_E_T_ = '' ) nRecnoCD8 "
		
		lAchouCD8 := .T.
	EndIf
	
	If !( CD9->( Eof() ) .And. CD9->( Bof() ) )
		cSelect += ",( SELECT MAX( CD9.R_E_C_N_O_ ) FROM " + RetSqlName( "CD9" ) + " CD9 "
		cSelect += " WHERE CD9_FILIAL = '" + xFilial( "CD9" ) + "' "
		cSelect += " AND CD9_TPMOV = FT_TIPOMOV "
		cSelect += " AND CD9_DOC = FT_NFISCAL "
		cSelect += " AND CD9_SERIE = FT_SERIE "
		cSelect += " AND CD9_CLIFOR =  FT_CLIEFOR "
		cSelect += " AND CD9_LOJA =  FT_LOJA "
		cSelect += " AND CD9_ITEM = SFT.FT_ITEM "
		cSelect += " AND CD9_COD = SFT.FT_PRODUTO "
		cSelect += " AND CD9.D_E_L_E_T_ = '' ) nRecnoCD9 "
		
		lAchouCD9 := .T.
	EndIf
	
	If !( SFX->( Eof() ) .And. SFX->( Bof() ) )
		cSelect += ",( SELECT MAX( SFX.R_E_C_N_O_ ) FROM " + RetSqlName( "SFX" ) + " SFX "
		cSelect += " WHERE FX_FILIAL = '"  + xFilial( "SFX" ) + "' "
		cSelect += " AND FX_TIPOMOV = FT_TIPOMOV "
		cSelect += " AND FX_SERIE = FT_SERIE "
		cSelect += " AND FX_DOC = FT_NFISCAL "
		cSelect += " AND FX_CLIFOR =  FT_CLIEFOR "
		cSelect += " AND FX_LOJA =  FT_LOJA "
		cSelect += " AND FX_ITEM = SFT.FT_ITEM "
		cSelect += " AND FX_COD = SFT.FT_PRODUTO "
		cSelect += " AND SFX.D_E_L_E_T_ = '' ) nRecnoSFX "
		
		lAchouSFX := .T.
	EndIf
	
	If !( DT6->( Eof() ) .And. DT6->( Bof() ) )
		cSelect += ",( SELECT MAX( DT6.R_E_C_N_O_ ) FROM " + RetSqlName( "DT6" ) + " DT6 "
		cSelect += " WHERE DT6_FILIAL = '" + xFilial( "DT6" ) + "' "
		cSelect += " AND DT6_FILDOC = FT_FILIAL "
		cSelect += " AND DT6_DOC = FT_NFISCAL "
		cSelect += " AND DT6_SERIE = FT_SERIE "
		cSelect += " AND DT6.D_E_L_E_T_ = '' ) nRecnoDT6 "
		
		lAchouDT6 := .T.
	EndIf
	
	If !( DUD->( Eof() ) .And. DUD->( Bof() ) )
		cSelect += ",( SELECT MAX( DUD.R_E_C_N_O_ ) FROM " + RetSqlName( "DUD" ) + " DUD "
		cSelect += " WHERE DUD_FILIAL = '" + xFilial( "DUD" ) + "' "
		cSelect += " AND DUD_DOC = FT_NFISCAL "
		cSelect += " AND DUD_FILDOC = FT_FILIAL "
		cSelect += " AND DUD_SERIE = FT_SERIE "
		cSelect += " AND DUD.D_E_L_E_T_ = '' ) nRecnoDUD "
		
		lAchouDUD := .T.
	EndIf
	
	cFrom   := RetSqlName( "SFT" ) + " SFT "
	
	//Movimento de Entrada
	If _cEntSai == "E"
	
		cFrom   += " LEFT JOIN " + RetSqlName( "SF1" ) + " SF1 "
		cFrom   += " ON( SF1.F1_FILIAL ='" + xFilial( "SF1" ) + "' "
		cFrom   += " AND SF1.F1_DOC = SFT.FT_NFISCAL "
		cFrom   += " AND SF1.F1_SERIE = SFT.FT_SERIE "
		cFrom   += " AND SF1.F1_FORNECE = SFT.FT_CLIEFOR "
		cFrom   += " AND SF1.F1_LOJA = SFT.FT_LOJA "
		cFrom   += " AND SFT.FT_TIPOMOV = 'E' "
		cFrom   += " AND SF1.D_E_L_E_T_ = ' ' ) "
	
		cFrom   += " LEFT JOIN " + RetSqlName( "SD1" ) + " SD1 "
		cFrom   += " ON( SD1.D1_FILIAL ='" + xFilial( "SD1" ) + "' "
		cFrom   += " AND SD1.D1_DOC = SFT.FT_NFISCAL "
		cFrom   += " AND SD1.D1_SERIE = SFT.FT_SERIE "
		cFrom   += " AND SD1.D1_FORNECE = SFT.FT_CLIEFOR "
		cFrom   += " AND SD1.D1_LOJA = SFT.FT_LOJA "
		cFrom   += " AND SD1.D1_ITEM = SFT.FT_ITEM "
		cFrom   += " AND SD1.D_E_L_E_T_ = '' ) "
		
		cFrom   += " LEFT JOIN " + RetSqlName( "SF4" ) + " SF4 "
		cFrom   += " ON( SF4.F4_FILIAL ='" + xFilial( "SF4" ) + "' "
		cFrom   += " AND SF4.F4_CODIGO = SD1.D1_TES "
		cFrom   += " AND SF4.D_E_L_E_T_ = '' ) "
	
	//Movimento de Saida
	Else	
		cFrom   += "LEFT JOIN " + RetSqlName( "SF2" ) + " SF2 "
		cFrom   += " ON( SF2.F2_FILIAL ='" + xFilial( "SF2" ) + "' "
		cFrom   += " AND SF2.F2_DOC = SFT.FT_NFISCAL "
		cFrom   += " AND SF2.F2_SERIE = SFT.FT_SERIE "
		cFrom   += " AND SF2.F2_CLIENTE = SFT.FT_CLIEFOR "
		cFrom   += " AND SF2.F2_LOJA = SFT.FT_LOJA "
		cFrom   += " AND SFT.FT_TIPOMOV = 'S' "
		cFrom   += " AND SF2.D_E_L_E_T_ = ' ' ) "
		
		cFrom   += "LEFT JOIN " + RetSqlName( "SD2" ) + " SD2 "
		cFrom   += " ON( SD2.D2_FILIAL ='" + xFilial( "SD2" ) + "' "
		cFrom   += " AND SD2.D2_DOC = SFT.FT_NFISCAL "
		cFrom   += " AND SD2.D2_SERIE = SFT.FT_SERIE "
		cFrom   += " AND SD2.D2_CLIENTE = SFT.FT_CLIEFOR "
		cFrom   += " AND SD2.D2_LOJA = SFT.FT_LOJA "
		cFrom   += " AND SD2.D2_ITEM = SFT.FT_ITEM "
		cFrom   += " AND SD2.D_E_L_E_T_ = '' ) "
		
		cFrom   += " LEFT JOIN " + RetSqlName( "SF4" ) + " SF4 "
		cFrom   += " ON( SF4.F4_FILIAL ='" + xFilial( "SF4" ) + "' "
		cFrom   += " AND SF4.F4_CODIGO = SD2.D2_TES "
		cFrom   += " AND SF4.D_E_L_E_T_ = '' ) "
		
	EndIf	
	
	cFrom   += "LEFT JOIN " + RetSqlName( "SA1" ) + " SA1 "
	cFrom   += " ON( SA1.A1_FILIAL ='" + xFilial( "SA1" ) + "' "
	cFrom   += " AND SA1.A1_COD = SFT.FT_CLIEFOR "
	cFrom   += " AND SA1.A1_LOJA = SFT.FT_LOJA "
	cFrom   += " AND SA1.D_E_L_E_T_ = '' ) "
	
	cFrom   += "LEFT JOIN " + RetSqlName( "SA2" ) + " SA2 "
	cFrom   += " ON( SA2.A2_FILIAL ='" + xFilial( "SA2" ) + "' "
	cFrom   += " AND SA2.A2_COD = SFT.FT_CLIEFOR "
	cFrom   += " AND SA2.A2_LOJA = SFT.FT_LOJA "
	cFrom   += " AND SA2.D_E_L_E_T_ = '' ) "
	
	cFrom   += "LEFT JOIN " + RetSqlName( "SB1" ) + " SB1 "
	cFrom   += " ON( SB1.B1_FILIAL ='" + xFilial( "SB1" ) + "' "
	cFrom   += " AND SB1.B1_COD = FT_PRODUTO "
	cFrom   += " AND SB1.D_E_L_E_T_ = '' ) "
	
	cFrom   += "LEFT JOIN " + RetSqlName( "SB5" ) + " SB5 "
	cFrom   += " ON( SB5.B5_FILIAL ='" + xFilial( "SB5" ) + "' "
	cFrom   += " AND SB5.B5_COD = FT_PRODUTO "
	cFrom   += " AND SB5.D_E_L_E_T_ = '' ) "

	cWhere  := " FT_FILIAL = '" + xFilial( "SFT" ) + "'" 	
	cWhere  += " AND FT_TIPOMOV = '"+ _cEntSai + "' "
	cWhere  += " AND FT_ENTRADA >= '" + cDataDe + "'"
	cWhere  += " AND FT_ENTRADA <= '" + cDataAte + "'"

	//-------------------------------------------------------------------------------------------------------------------------------
	//Sempre que existir o campo FT_TAFKEY ele deve ser considerado para geração do registro T013, ou seja, caso já esteja preenchido
	//a nota já existe no TAF e não precisa mais ser enviada, a única exceção é quando é executada a extração para o final do período 
	//( Apuração de ICMS/ ICMS-ST/IPI/DIFAL/etc... ) nesses casos devo considerar todas as notas, mesmo as já enviadas ao TAF
	//-------------------------------------------------------------------------------------------------------------------------------
	If lTafKey 
		if  aScan(aLaySel, {|x| x == "T020"}) <= 0 .and. aScan(aLaySel, {|x| x == "T021"}) <= 0 .and.;
		    aScan(aLaySel, {|x| x == "T022"}) <= 0 .and. aScan(aLaySel, {|x| x == "T051"}) <= 0 
			cWhere  += " AND FT_TAFKEY = '' "
		endif
	EndIf
	
	// Criado um filtro para nota De/Até 
	If !Empty(cNotaDe) .AND. !Empty(cNotaAte) .AND. !lMultThr 
		cWhere  += " AND FT_NFISCAL BETWEEN  '" + cNotaDe + "' AND '" + cNotaAte + "' "	
	EndIf  
		
	cWhere  += " AND SFT.D_E_L_E_T_ = '' "
	
	//Quando utilizar Multi Thread incluo o filtro por thread e alimento a variavel global de controle
	If lMultThr
		
		cCompMT := " "
		cCompMT += " AND (SFT.FT_NFISCAL " + cConcat + " SFT.FT_SERIE " + cConcat + " SFT.FT_CLIEFOR " + cConcat + " FT_LOJA ) "	
		cCompMT += " IN 	( "
		cCompMT += " 			SELECT DOC FROM ( "
		cCompMT += cQueryMT // Query MT
		cCompMT += " 								) T013MT "
		cCompMT += "		 	WHERE T013MT.ROW BETWEEN '" + aThread[1] + "' AND '" + aThread[2] + "' "
		cCompMT += " 		) "
		cWhere += cCompMT
		
		// STATUS 3 - Em processamento 
		PutGlbValue( cJobAux , "3" )
		GlbUnLock()
				
	EndIf 

	cOrderby := "SFT.FT_FILIAL, SFT.FT_TIPOMOV, SFT.FT_SERIE, SFT.FT_NFISCAL, SFT.FT_CLIEFOR, SFT.FT_LOJA, SFT.FT_ITEM "
	
	//Definindo Estrutura para Execucao do BeginSql 
	cSelect   := "%" + cSelect + "%"
	cFrom     := "%" + cFrom   + "%"
	cWhere    := "%" + cWhere  + "%"
	cOrderby  := "%" + cOrderby  + "%"
	
	BeginSql Alias cAliasQry
		SELECT
			%Exp:cSelect%
		FROM
			%Exp:cFrom%
		WHERE
			%Exp:cWhere%
		ORDER BY
			%Exp:cOrderby%
	EndSql
	
	
	//Setando os Indices para Seek na Tabela
	SF1->( DbSetOrder( 1 ) )
	SF2->( DbSetOrder( 1 ) )
	SA1->( DbSetOrder( 1 ) )
	SA2->( DbSetOrder( 1 ) )

	//Verificando o Tipo do Movimento 
	cEntSai	:=	Iif ( "E" $ _cEntSai, "1", "2" )
	
	//Determina o Alias para as Tabelas SF / SA
	cAlsSF	:=	"SF" + cEntSai
	
	//Campos das tabelas SF / SA de acordo com o movimento
	cCmpPrefixo	:= 	SubStr( cAlsSF, 2, 2 ) + "_PREFIXO"
	cCmpDupl		:=	SubStr( cAlsSF, 2, 2 ) + "_DUPL"
	cCmpNFCupom	:=	Iif( cEntSai == "2", SubStr( cAlsSF, 2, 2 ) + "_NFCUPOM", "" )
	cCmpTrans		:=	Iif( cEntSai == "2", SubStr( cAlsSF, 2, 2 ) + "_TRANSP", ""  )
	cCmpPBruto		:=	Iif( cEntSai == "2", SubStr( cAlsSF, 2, 2 ) + "_PBRUTO", ""  )
	cCmpPLiqui		:=	Iif( cEntSai == "2", SubStr( cAlsSF, 2, 2 ) + "_PLIQUI", ""  )
	cCmpVeic1		:=	Iif( cEntSai == "2", SubStr( cAlsSF, 2, 2 ) + "_VEICUL1", "" )
	cCmpVeic2		:=	Iif( cEntSai == "2", SubStr( cAlsSF, 2, 2 ) + "_VEICUL2", "" )
	cCmpVeic3		:=	Iif( cEntSai == "2", SubStr( cAlsSF, 2, 2 ) + "_VEICUL3", "" )
	
	cCmpTPCTE :=	"F1_TPCTE"	
										
	DbSelectArea( cAliasQry )
	While (cAliasQry)->(!Eof()) 
	
		//Seta as variaveis com os valores iniciais
		cChvSeek   := ""
		cChvSeek02 := ""
		cSitExt    := ""
		cFrete     := ""
		cDoctms    := ""
		cSituaDoc  := ""
		cIndPgto   := ""
		cIndFrt    := ""
		cTipoDoc   := ""
		cCodTensao := ""
		
		cIndNat    := "0"
		
		nVlAbtNT    := 0
		nRecCD6T013 := 0
		nRecSFXT013 := 0
		nValST		  := 0
		
		//Verifico se trata-se de cliente ou fornecedor no movimento
		cAlsSA	:=	"SA" + Iif( ( cEntSai == "1" .And. !(cAliasQry)->FT_TIPO $ "BD" ) .Or.;
                        ( cEntSai == "2" .And. (cAliasQry)->FT_TIPO $ "BD" ), "2", "1" )
                        
		//Validacao de Existencia do campo _SIMPNAC na base de dados
		cCmpSimpN :=	SubStr( cAlsSA, 2, 2 ) + "_SIMPNAC"		
		cCmpRegPB := iif( cAlsSA == 'SA1', SubStr( cAlsSA, 2, 2 ) + "_REGPB", '' )                       			
		
		//Guardo o Tipo da Nota Fiscal
		cTpNota 	:= (cAliasQry)->FT_TIPO
		
		//Verifico se a query encontrou os complementos para a Nota Fiscal, 
		//caso nao tenha encontrado eu evito seeks desnecessarios durante o 
		//processamento da rotina                                           
		lAchouCDT  := lAchouCDT .and. !Empty( (cAliasQry)->nRecnoCDT ) 
		lAchouCDG  := lAchouCDG .and. !Empty( (cAliasQry)->nRecnoCDG ) 
		lAchouCD5  := lAchouCD5 .and. !Empty( (cAliasQry)->nRecnoCD5 ) 
		lAchouCDC  := lAchouCDC .and. !Empty( (cAliasQry)->nRecnoCDC ) 
		lAchouCDD  := lAchouCDD .and. !Empty( (cAliasQry)->nRecnoCDD ) 
		lAchouCDE  := lAchouCDE .and. !Empty( (cAliasQry)->nRecnoCDE ) 
		lAchouCDF  := lAchouCDF .and. !Empty( (cAliasQry)->nRecnoCDF ) 
		lAchouCD4  := lAchouCD4 .and. !Empty( (cAliasQry)->nRecnoCD4 ) 
		lAchouDT6  := lAchouDT6 .and. !Empty( (cAliasQry)->nRecnoDT6 ) 
		lAchouDUD  := lAchouDUD .and. !Empty( (cAliasQry)->nRecnoDUD )  
		
		//Para as tabelas abaixo nao consigo verificar se existe a amarracao a NF               
		//na Query, pois as mesmas mudam sua chave de busca de acordo com as                    
		//condicoes do fonte e dependem de outras consultas para montar sua chave, sendo assim, 
		//eh necessario buscar as mesmas com Seek                                               
		lAchouDT5  := .F.
		lAchou2DUL := .F.
		lAchouDT8  := .F.
		lAchouDTC  := .F.
		lAchouDUL  := .F.
		lAchouDTQ  := .F.
		lAchouDTR  := .F.
		lAchouDA3  := .F.
		
		lNewCFrt   := .F.
		
		lGerT013AN := .F.
		
		aAvImport  := {}
		aLanCDA    := {}
		aInfoCompl := {}
		aRegT013AN := {}
		aRegT013AP := {}
		aPartREM   := {}
		aPartDES   := {}
		aPartCON   := {}
		aPartDPC   := {}
		aRegT015   := {}
		aRegT015AA := {}
		aRegT015AB := {}
		aRegT015AC := {}
		aRegT015AD := {}
		aRegT015AE := {}
		aRegT015AF := {}
		aRegT015AG := {}
		aRegT015AH := {}
		aRegT015AI := {}
				
		//Tratamento para Tipo do Documento Fiscal
		cTipoDoc := FDeParaTAF( "SFT_TIPO", { AllTrim( (cAliasQry)->FT_TIPO ) } )
					
		//Buscando o Indicador de Natureza do Frete
		cIndNat := (cAliasQry)->FT_INDNTFR
		
		//Buscando o Modelo da NF
		cEspecie :=	AModNot( (cAliasQry)->FT_ESPECIE )
		cProd	  := 	(cAliasQry)->FT_PRODUTO
		
		//Tratamento para NFS
		If Empty( AllTrim( cEspecie ) )
			If AllTrim( (cAliasQry)->FT_ESPECIE ) $ "NFS/RPS"
				cEspecie := "01"
				cTipoDoc := "06"
			EndIf
		EndIf
		
		//Tratamento para verificar o tipo de emissao do documento fiscal
		If (Empty ( (cAliasQry)->FT_FORMUL) ) .And. cEntSai == "1"
			cIndEmit := "1" 	  //Emissao de Terceiros
			
		ElseIf (Empty ( (cAliasQry)->FT_FORMUL) ).And. cEntSai == "2"
			cIndEmit := "0" 	 //Emissao Propria
			
		Else
			If ( "S" $ (cAliasQry)->FT_FORMUL )
				cIndEmit := "0"	 //Emissao Propria
				
			Else
				cIndEmit := "1"	 //Emissao de Terceiros
				
			EndIf
		EndIf
		
		//Buscando Dados do Participante do Documento Fiscal
		//Entrada
		If cEntSai == "1" 
			aPartDoc := TafPartic( "SA2", cAliasQry )
		
		//Saida			
		Else 
			aPartDoc := TafPartic( "SA1", cAliasQry )
			
		EndIf
		
		If lAchouCDT
			lAchouCDT := SpedSeek( "CDT", 1,, (cAliasQry)->nRecnoCDT  )
			
			If lAchouCDT
				If lSitDocExt
					cSitExt := (cAliasCDT)->CDT_SITEXT
				EndIf

				cFrete := CDT->CDT_INDFRT
				
			EndIf			
		EndIf
		
		
		//lNewCFrt - Verifica se deve adotar a nova regra do codigo Indicador tipo frete
		//Conforme publicado no guia pratico Versão 2.0.7                               
		lNewCFrt := ( (cAliasQry)->FT_ENTRADA >= "20120101" )
		
		//Busca o Codigo da Situacao do Documento
		lSitDocCDT := lSitDocExt .And. lAchouCDT
		cSituaDoc  := SPEDSitDoc( , cAliasQry, cAliasQry ,cCmpSimpN,,,( cMVEstado $ cUFRESpd ), lSitDocCDT, cSitExt,,.T.)
		
		//Neste momento eu realizo o posicionamento na tabela Fisica para os documentos
		//fiscais que contem complementos                                              
		If lAchouCDG
			lAchouCDG := SpedSeek( "CDG", 1, , (cAliasQry)->nRecnoCDG )
		EndIf
		
		If lAchouCDC
			lAchouCDC := SpedSeek( "CDC", 1, , (cAliasQry)->nRecnoCDC )
		EndIf
		
		If lAchouCDD
			lAchouCDD := SpedSeek( "CDD", 1, , (cAliasQry)->nRecnoCDD )
		EndIf
		
		If lAchouCDE
			lAchouCDE := SpedSeek( "CDE", 1, , (cAliasQry)->nRecnoCDE )
		EndIf
		
		If lAchouCDF
			lAchouCDF := SpedSeek( "CDF", 1, , (cAliasQry)->nRecnoCDF )
		EndIf
		
		If lAchouCD4
			lAchouCD4 := SpedSeek( "CD4", 1, , (cAliasQry)->nRecnoCD4 )
		EndIf
		
		If lAchouCD5
			lAchouCD5 := SpedSeek( "CD5", 1, , (cAliasQry)->nRecnoCD5 )
		EndIf
		
		If lAchouDT6
			lAchouDT6 := SpedSeek( "DT6", 1, , (cAliasQry)->nRecnoDT6 )
		EndIf
		
		//Caso a Nota Fiscal possua complemento de NFFA ( Agua ), ja alimento
		//o array de geracao do regitro T013AN com os valores de servico NT  
		If lAchouCD4
			(cAliasQry)->( Aadd( aRegT013AN, { FT_ITEM, ( FT_ISENICM + FT_OUTRICM ) } ) )
			lGerT013AN := .T.
		EndIf
		
		//Retorna as informacoes de importacao caso tenha integracao com o SIGAEIC
		If	lSigaEIC
			aAvImport:=  (cAliasQry)->( AvGetImpSped( xFilial( "SF1" ), FT_NFISCAL, FT_SERIE, FT_CLIEFOR, FT_LOJA ) )
		Endif
		
		//Para as notas fiscais de transportes vindas do TMS sempre deverah  
		//haver um DT6 correspondente, caso nao haja, saltar para a proxima  
		//nota. Instrucoes passadas pela equipe do TMS.                      
		If cEspecie $ "|07|08|09|10|11|26|27|57" .And.  "S" $ (cAliasQry)->FT_TIPOMOV .And. lIntTMS
			If !lAchouDT6
				(cAliasQry)->( DbSkip() )
				Loop
			EndIf
		EndIf
		
		//Quanto for NF de Saida e houver integracao com o TMS 
		//utilizo a regra do modulo TMS para obter alguns      
		//dados do transporte                                  
		If lAchouDT6
			
			//Remetente do conhecimento
			If SA1->( MsSeek( xFilial( "SA1" ) + DT6->( DT6_CLIREM + DT6_LOJREM ) ) )
				aPartREM := TafPartic( "SA1" )
			Else
				aPartREM := aPartDoc
			EndIf
			
			//Destinatario do conhecimento
			If SA1->( MsSeek( xFilial( "SA1" ) + DT6->( DT6_CLIDES + DT6_LOJDES ) ) )
				aPartDES := TafPartic( "SA1" )
			Else
				aPartDES := aPartDoc
			EndIf
			
			//Consignatario do conhecimento
			If SA1->( MsSeek( xFilial( "SA1" ) + DT6->( DT6_CLICON + DT6_LOJCON ) ) )
				aPartCON := TafPartic( "SA1" )
			EndIf
			
			//Despachante da mercadoria
			If SA1->( MsSeek( xFilial( "SA1" ) + DT6->( DT6_CLIDPC + DT6_LOJDPC ) ) )
				aPartDPC := TafPartic( "SA1" )
			EndIf
			
			If DT6->DT6_DOCTMS <> StrZero( 8, Len( DT6->DT6_DOCTMS ) )
				cChvSeek02 := DT6->( DT6_FILDOC + DT6_DOC + DT6_SERIE )
			Else
				cChvSeek02 := DT6->( DT6_FILDOC + DT6_DOCDCO + DT6_SERDCO )
			EndIf
			
			lAchouDT8 := SPEDSeek( "DT8", 2, xFilial( "DT8" ) + cChvSeek02 )
			
			If ( lAchouDT5 := SPEDSeek( "DT5", 3, xFilial( "DT5" ) + cChvSeek02 ) )
				If !lDT5Sol
					lAchou2DUL := SPEDSeek( "DUL", 1, xFilial( "DUL" ) + DT5->( DT5_DDD + DT5_TEL + DT5_SEQEND ) )
				Else
					lAchou2DUL := SPEDSeek( "DUL", 3, xFilial( "DUL" ) + DT5->( DT5_CODSOL + DT5_SEQEND ) )
				EndIf
			EndIf
			
			lAchouDTC := SPEDSeek( "DTC", 3, xFilial( "DTC" ) + cChvSeek02 )
			
			If lAchouDTC
				lAchouDUL := SPEDSeek( "DUL", 2, xFilial( "DUL" ) + DT6->( DT6_CLIDES + DT6_LOJDES ) + DTC->DTC_SQEDES )
			EndIf
			
			If lAchouDUD
			
				//Posicionando tabelas do TMS. O modulo SIGATMS NAO possui base DBF/ADS, somente TOP
				If  ( lAchouDTQ := SpedSeek( "DTQ" , 2, ( xFilial( "DTQ" ) + DUD->( DUD_FILORI + DUD_VIAGEM ) ) ) ) .And. ;
						( lAchouDTR := SpedSeek( "DTR" , 1, ( xFilial( "DTR" ) + DTQ->( DTQ_FILORI + DTQ_VIAGEM ) ) ) )
					
					 // Se nao encontrar com DTR_CODVEI Procura por DTR_CODRB1
					If !( lAchouDA3 := SpedSeek( "DA3", 1,( xFilial( "DA3" ) + DTR->DTR_CODVEI ) ) )
						lAchouDA3 := SpedSeek( "DA3", 1, ( xFilial( "DA3" ) +DTR->DTR_CODRB1) )	   
					EndIf
				EndIf
			EndIf
			
		//Utilizo o aviso de recebimento do compras para obter 
		//alguns dados do transporte na entrada                
		ElseIf cEntSai== "1"
			
			cChvSeek :=	(cAliasQry)->( FT_NFISCAL + FT_SERIE )
			If SpedSeek( "DB2", , xFilial( "DB2" ) + cChvSeek )
				If SPedSeek( "DB1", , xFilial( "DB1" ) + DB2->DB2_NRAVRC )
					If SpedSeek( "DB3", , xFilial( "DB3" ) + DB2->( DB2_NRAVRC + DB2->DB2_ITEM ) )
						lAchouDA3 := SpedSeek( "DA3", , xFilial( "DA3" ) + DB1->DB1_IDVEI )
					EndIf
				EndIf
			EndIf
		EndIf 
		
		//A chamada da funcao abaixo "SPLancCDA" obtem os lancamentos dos dos itens amarrado no   
		//proprio documento  fiscal, atraves do TES ou manualmente.                               
		//O array retornado por referencia, possui as informacoes dos lancamentos de todo o docu- 
		//mento fiscal.                                                                           
		CC6->(DbSetOrder( 1 ) )		
		SPLancCDA(cAliasQry, "", @aLanCDA, cMVEstado, , , aPartDoc[1], @aLanCDA2,,cEspecie,cProd,@aInfE313,.T.,.T. )
						
		For nlX := 1 To Len( aLanCDA2 )
			If Valtype( aLanCDA2[ nlX ][ 16 ] ) <> "D"
				aLanCDA2[ nlX ][ 16 ] := StoD( aLanCDA2[ nlX ][ 16 ] )
			EndIf
			
			If aLanCDA2[nlX,14] == (cAliasQry)->FT_ITEM .And.;
				(cAliasQry)->(FT_TIPOMOV+FT_NFISCAL+FT_SERIE+FT_ESPECIE+aPartDoc[1])==aLanCDA2[nlX,11]+aLanCDA2[nlX,10]+aLanCDA2[nlX,9]+aLanCDA2[nlX,8]+aLanCDA2[nlX,15]
			
				aLanCDA2[nlX,13]	:=	(cAliasQry)->FT_PRODUTO
			EndIf
		Next
		
		//Define a Chave de Geracao do Registro PAI e seta lFirst como .T.
		//para os devidos tratamentos dentro do laco                      
		cChvNf := (cAliasQry)->( FT_TIPOMOV + FT_SERIE + FT_NFISCAL + FT_CLIEFOR + FT_LOJA )
		lFirst := .T.
		
		//Efetuo o pocisionamento da tabela SF3 para utilizar a tabela na funcao SPEDAPDoc
		cChvSf3 :=	xFilial( "SF3" ) + (cAliasQry)->( FT_ENTRADA + FT_NFISCAL + FT_SERIE + FT_CLIEFOR + FT_LOJA + FT_CFOP + STR( FT_ALIQICM, 5, 2 ) )
		SPEDSeek( "SF3", 1 , cChvSf3 )
		
		//Se o campo FT_TAFKEY estiver vazio a nota pode ser gerada no arquivo ao usuário, caso contrário será somente considerada
		//no processamento mas não será gerada no arquivo final
		if lTafKey
			lEmptyTafKey := empty( (cAliasQry)->FT_TAFKEY )
		else
			lEmptyTafKey := .F.
		endif			
					
		While (cAliasQry)->( !Eof() ) .And. cChvNf == (cAliasQry)->( FT_TIPOMOV + FT_SERIE + FT_NFISCAL + FT_CLIEFOR + FT_LOJA )
			
			
			//Seta as variaveis com os valores iniciais
			lIss     := (cAliasQry)->FT_TIPO=="S"
			nValSt   := 0
			cChvSeek := ""
			cChv115  := ""
			cVol115  := ""
			
			lAchouCD3 := .F.
			
			lAchouCD0 := ( lAchouCD0 .And. !Empty( (cAliasQry)->nRecnoCD0 ) )
			lAchouCD6 := ( lAchouCD6 .And. !Empty( (cAliasQry)->nRecnoCD6 ) )
			lAchouCD7 := ( lAchouCD7 .And. !Empty( (cAliasQry)->nRecnoCD7 ) )
			lAchouCD8 := ( lAchouCD8 .And. !Empty( (cAliasQry)->nRecnoCD8 ) )
			lAchouCD9 := ( lAchouCD9 .And. !Empty( (cAliasQry)->nRecnoCD9 ) )
			lAchouSFU := ( lAchouSFU .And. !Empty( (cAliasQry)->nRecnoSFU ) )
			lAchouSFX := ( lAchouSFX .And. !Empty( (cAliasQry)->nRecnoSFX ) )
			
					
			//Neste momento atualizo o array com o Codigo do Produto que esta
			//sendo processado                                               
			For nlY := 1 To Len( aLanCDA )
				
				If aLanCDA[ nlY, 14 ] == (cAliasQry)->FT_ITEM
					
					aLanCDA[ nlY, 13 ] := (cAliasQry)->FT_PRODUTO
					nEstcred := 0
					If(cAliasQry)->FT_TIPOMOV == "S"
						nEstcred := (cAliasQry)->D2_ESTCRED
					Else
						nEstcred := (cAliasQry)->D1_ESTCRED
					EndIf
					
					//Alimento array com informações complementares além da CDA
					aadd( aInfoCompl, {  nlY,;
										   (cAliasQry)->F4_TRFICM,;
								 		   (cAliasQry)->F4_ESTCRED,;
								 		   nEstcred} )
					Exit
				EndIf
				
				//Abaixo é gravado no array aLivros o código do lançamento, o nr. do livro
				//e a observação para que seja possível gerar o registro 1900 e filhos    
				//O 4º digito do lançamento indica que se trata de um lançamento de       
				//sub-apuração por esse motivo só considero qnd for 3,4 ou 5 sendo:       
				//3 - Sub-apuração 1                                                      
				//4 - Sub-apuração 2                                                      
				//5 - Sub-apuração 3                                                      
				If Alltrim( (cAliasQry)->FT_NRLIVRO ) $ cApurSep .And. Substr( aLanCDA[nlY][01], 4, 1) $ "3/4/5"
					If aScan( aLivros, { |x| x[2] == Alltrim( (cAliasQry)->FT_NRLIVRO ) } ) == 0
						Aadd( aLivros, { Substr( aLanCDA[nlY][01], 4, 1 ), Alltrim( (cAliasQry)->FT_NRLIVRO ),aLanCDA[nlY][17] }  )
					EndIf
				EndIf
			Next
			
			//Verifica se Existe integracao do Sistema com o TMS, este tratamento fica dentro do Laco de Item da NF pois
			//existem trataemntos com o campo CFOP que eh amarrado ao Item												 
			If lAchouDT6
						
				//Busco o Codigo do tipo de conhecimento de transporte eletronico
				cDoctms := (cAliasDT6)->DT6_DOCTMS
				
			Else
							
				//Busco o Codigo do tipo de conhecimento de transporte eletronico
				If (cAliasQry)->FT_TIPOMOV == "E" .And. lF1TpCte
					Do Case
						Case (cAliasQry)->F1_TPCTE == "N"
							cDoctms := "0" 		//- CT-e Normal
							
						Case (cAliasQry)->F1_TPCTE == "C"
							cDoctms := "1" 		//- CT-e de Complemento de Valores
							
						Case (cAliasQry)->F1_TPCTE == "A"
							cDoctms := "2" 		//- CT-e de Anulação de Valores
							
						Case (cAliasQry)->F1_TPCTE == "S"
							cDoctms := "3" 		//- CT-e Substituto
					EndCase
				EndIf	
			endif				
				
			//Busco o Codigo Identificador do Tipo de Frete
			If cEspecie $ "|07|08|09|10|11|26|27|57" .And. "S"$(cAliasQry)->FT_TIPOMOV .And. lIntTMS .and. lAchouDT6
			
				If !Empty(cOpSemF) .And. AllTrim((cAliasQry)->FT_CFOP)$cOpSemF
					cFrete	:= "9"
					
				ElseIf ((cAliasDT6)->DT6_DEVFRE$"1")
					cFrete	:=	Iif(lNewCFrt,"0","1") 			//Por conta do emitente = CIF = 1
					
				ElseIf ((cAliasDT6)->DT6_DEVFRE$"2")
					cFrete	:=	Iif(lNewCFrt,"1","2") 			//Por conta do destinatario = FOB = 2
					
				Else
					cFrete	:=	Iif(lNewCFrt,"2","0") 			//Apesar do sistema gravar 2=FOB, o devedor do frete pode ser o consignatario, espachante ou outros.
					
				EndIf
			Else

				If Empty(cFrete)
				
					If !Empty(cOpSemF) .And. AllTrim((cAliasQry)->FT_CFOP)$cOpSemF
						cFrete	:= "9"
						
					Else
						//Utilizo a informacao configurada nos pedidos de venda/campra
						cFrete	:=  SPEDSitFrt(cAliasQry,,.T.,,cCmpFrete,,,lF1TpFrete)		
						
					EndIf
				EndIf
				
				If lNewCFrt .AND. lAchouCDT
				
					//0- Por conta do emitente
					If Alltrim(cFrete)=="1"
						cFrete := "0"
						 
					//1- Por conta do destinatário/remetente
					ElseIf Alltrim(cFrete)=="2"
						cFrete := "1" 
						
					//2- Por conta de terceiros
					ElseIf Alltrim(cFrete)=="0"
						cFrete := "2"
						
					EndIf
				EndIf
			Endif
			
			aCmpAntSFT	:=	{	(cAliasQry)->FT_NFISCAL,;							//01 - Doc. Fiscal
			(cAliasQry)->FT_SERIE,;													//02 - Serie NF
			(cAliasQry)->FT_CLIEFOR,;													//03 - Cliente/Fornecedor
			(cAliasQry)->FT_LOJA,;												   		//04 - Codigo Loja
			(cAliasQry)->FT_ENTRADA,;											   		//05 - Data Docto.
			(cAliasQry)->FT_EMISSAO,;	 										   		//06 - Data Emissao
			(cAliasQry)->FT_DTCANC,;	   										   		//07 - Data Canc.
			Iif( (cAliasQry)->FT_FORMUL == "S" .Or. Empty( (cAliasQry)->FT_FORMUL ) , "0", "1" ),;					   		//08 - Formulario Proprio
			(cAliasQry)->FT_CFOP,;												   		//09 - CFOP
			"",;																   			//10 -
			(cAliasQry)->FT_ALIQICM,;											   		//11 - Aliq. ICMS
			(cAliasQry)->FT_PDV,;												   		//12 - Nro. PDV
			(cAliasQry)->FT_BASEICM,;											   		//13 - Base  ICMS
			(cAliasQry)->FT_ALIQICM,;											   		//14 - Aliq. ICMS
			(cAliasQry)->FT_VALICM,;													//15 - Valor ICMS
			(cAliasQry)->FT_ISENICM,;													//16 - Valor Isento ICMS
			(cAliasQry)->FT_OUTRICM,;													//17 - Outros ICMS
			(cAliasQry)->FT_ICMSRET,;													//18 - ICMS Retido ST
			(cAliasQry)->FT_CONTA,;													//19 - Conta Contabil
			cTipoDoc,;																	//20 - Tipo Lancamento
			cFrete,;																		//21 - Tipo Frete
			(cAliasQry)->FT_FILIAL,;													//22 - Filial
			(cAliasQry)->FT_ESTADO,;													//23 - Estado
			(cAliasQry)->FT_OBSERV,;												 	//24 - Observacao
			(cAliasQry)->FT_CHVNFE,;					//25 - Chave NFE
			cIndEmit,;															  		//26 - Tipo Emissao
			(cAliasQry)->( &( cCmpPrefixo )),;					  					//27 - Prefixo
			(cAliasQry)->( &( cCmpDupl )) ,;						  				//28 - Duplicata
			(cAliasQry)->( &( cCmpNFCupom )),;										//29 - Cupom Fiscal
			(cAliasQry)->( &( cCmpTrans )),;										//30 - Transportadora
			(cAliasQry)->( &( cCmpPBruto )),;										//31 - Peso Bruto
			(cAliasQry)->( &( cCmpPLiqui )),;										//32 - Peso Liquido
			(cAliasQry)->( &( cCmpVeic1 )),;										//33 - Veiculo1
			(cAliasQry)->( &( cCmpVeic2 )),;										//34 - Veiculo2
			(cAliasQry)->( &( cCmpVeic3 )),;										//35 - Veiculo3
			(cAliasQry)->( &( cCmpSimpN )),;										//36 - Optante Simples Nacional
			(cAliasQry)->( &( cCmpRegPB )),;										//37 - Regime Paraiba
			(cAliasQry)->FT_NFORI,;                                      	//38 - Nota Fiscal Original
			(cAliasQry)->FT_SERORI,;													//39 - Serie da Nota fiscal original
			(cAliasQry)->(Iif(!Empty(cCmpTPCTE) .And. cEntSai=="1",&(cCmpTPCTE),"")),;	//40 - Flag de tipo de CTE na entrada
			"",; 																			//41 -
			(cAliasQry)->FT_ESPECIE,;                                       //42 - Especie do Docuemnto
			(cAliasQry)->FT_TIPOMOV,;													//43 - Tipo Mov.
			(cAliasQry)->FT_ITEM,;                                          //44 - Item
			(cAliasQry)->FT_PRODUTO,;													//45 - Produto
			(cAliasQry)->FT_VALCONT,;													//46 - Valor Contabil
			(cAliasQry)->FT_DESCONT,;													//47 - Valor do Desconto
			(cAliasQry)->FT_TOTAL,;													//48 - Total das Mercadorias
			(cAliasQry)->FT_DESPESA,;													//49 - Despesas
			(cAliasQry)->FT_FRETE,;													//50 - Frete
			(cAliasQry)->B5_CEME ,; 													//51 - Descricao Complemento do Produto
			(cAliasQry)->(Iif(_cEntSai == "E" ,F1_VALBRUT,F2_VALBRUT)),; 	//52 - Valor total da nota;
			(cAliasQry)->(Iif(_cEntSai == "E" ,F1_VALMERC,F2_VALMERC)),;		//53 - Valor total dos produtos
			(cAliasQry)->F4_MOVFIS }													//54 - F4_MOVFIS			
			
			//Somando Valor de Abatimento Nao Tributado da Nota Fiscal
			nVlAbtNT += ( (cAliasQry)->FT_DESCICM + (cAliasQry)->FT_DESCZFR )
			
			//Para utilizar a funcao Padrao do Protheus SpedProSE2/SE1 deve-se passar                  
			//o Array aCmpAntSFT na estrutura conforme foi montada, devido a isso este tratamento      
			//esta dentro do laco de Item da NF, porem para que o Seek na tabela SE1/SE2 seja realizado
			//apenas uma vez por NF, verifico a variavel lFirst                                        
			If lFirst
				
				//Busca a Quantidade de Parcelas da NF
				If aCmpAntSFT[43] == "E"
					aParcTit :=	SpedProSE2( aCmpAntSFT, .T. )
					
				Else
					aParcTit :=	SpedProSE1( aCmpAntSFT, .T. )					
				EndIf
				
				//Tratamento para gerar a condicao de pagamento da NF
				If Len( aParcTit ) == 0
					cIndPgto := "2"		//Sem Pagamento
					
				ElseIf Len( aParcTit) == 1 .And. aCmpAntSFT[06] == DToS( aParcTit[ 1, 7 ] )
					cIndPgto := "0"		//A Vista
					
				Else
					cIndPgto := "1"		//A Prazo
					
				EndIf
			EndIf
			
			If lAchouCD6
				If ( lAchouCD6 := SpedSeek( "CD6", , , (cAliasQry)->nRecnoCD6 )  )
					If nRecCD6T013 == 0
						nRecCD6T013 := (cAliasQry)->nRecnoCD6
					EndIf
				EndIf
			EndIf
			
			If lAchouSFX
				If ( lAchouSFX := SPEDSeek( "SFX" , , , (cAliasQry)->nRecnoSFX ))
					If nRecSFXT013 == 0
						nRecSFXT013 := (cAliasQry)->nRecnoSFX
					EndIf
				EndIf
			EndIf
			
			If lAchouCD7
				lAchouCD7 := SpedSeek( "CD7", , , (cAliasQry)->nRecnoCD7 )
			EndIf
			
			If lAchouSFU
				lAchouSFU := SpedSeek( "SFU", , , (cAliasQry)->nRecnoSFU )
			EndIf
			
			If lAchouCD8
				lAchouCD8 := SpedSeek( "CD8", , , (cAliasQry)->nRecnoCD8 )
			EndIf
			
			If lAchouCD9
				lAchouCD9 := SpedSeek( "CD9", , , (cAliasQry)->nRecnoCD9 )
			EndIf
			
			If lAchouCD0
				lAchouCD0 := SpedSeek( "CD0", , , (cAliasQry)->nRecnoCD0 )
			EndIf
									
			If !( CD3->( Eof() ) .And. CD3->( Bof() ) )
				cChvSeek :=	( aCmpAntSFT[43] + aCmpAntSFT[02] + aCmpAntSFT[01] + aCmpAntSFT[03] + aCmpAntSFT[04] + aCmpAntSFT[44] + aCmpAntSFT[45] )
				lAchouCD3 := SPEDSeek( "CD3", , ( xFilial( "CD3" ) + cChvSeek ) )
			EndIf			
			
			//Para geracao do registro T013AN ( Complemento do Documento Fiscal modelo        
			//06, 28 e 29 ), caso existam informacoes em uma das 3 tabela ( CD3 / SFU  )      
			//tenho que realizar a emissao do registro, ou seja, se para uma nota de 100 itens
			//apenas 1 tiver o complemento mesmo assim deve ser gerado o registro, devido a   
			//isso eh realizado o tratamento abaixo, onde a variavel lGerT013AN indica se     
			//o REG sera gerado ou nao ao final do processamento da Nota Fiscal               
			If !lGerT013AN
				lGerT013AN := ( lAchouCD3 .Or. lAchouSFU  )
			EndIf
			
			//Neste momento, caso exista o complemento para o item que esta          
			//sendo processado eu realizo a gravao do valor se dervico NT, necessario
			//para geracao do registro T013AN                                        
			If ( lAchouCD3 .Or. lAchouSFU )
				
				If lAchouCD3
				
					CD3->( Aadd( aRegT013AN, {  aCmpAntSFT[44],;
						( aCmpAntSFT[16] + aCmpAntSFT[17] ),;
						CD3_CLASCON,;
						"",;
						"",;
						CD3_VLTERC,;
						0,;
						0 } ) )
						
				Else
					cCodTensao := FDeParaTAF("SFU_GRUPT",{SFU->FU_GRUPT})
					
					SFU->( Aadd( aRegT013AN, {  aCmpAntSFT[44],;
						( aCmpAntSFT[16] + aCmpAntSFT[17] ),;
						"",; 												//Para Energia Eletrica o Protheus nao possui informacao
						FU_TIPLIGA,;
						cCodTensao,;
						FU_VALTERC,;
						FU_CONSTOT,;
						SFU->FU_VLFORN } ) )
				EndIf
				
			EndIf
			
			//Verifica se Eh uma NF de GAS
			If cEspecie $ "28"
				If lAchouCD3
					cChv115	:=	CD3->CD3_CHV115
					cVol115	:=	CD3->CD3_VOL115
				EndIf

			//Verifica se Eh uma NF de Energia Eletrica
			Else
				If lAchouSFU
					cChv115	:=	SFU->FU_CHV115
					cVol115	:=	SFU->FU_VOL115
				EndIf
				
			EndIf
			
			//Adaptando o código de frete de acordo com o layout do extrator fiscal
			If cSituaDoc $ "02#03"
				cIndFrt := ""
				
			Else
				if alltrim(cFrete) == '0'
					cIndFrt := '1'
				
				elseif alltrim(cFrete) == '1'
					cIndFrt := '2'
				
				elseif alltrim(cFrete) == '2'
					cIndFrt := '0'
				
				else
					cIndFrt := cFrete
				
				endif
				
			EndIf
			
			//Verifica se esta no primeiro item da NF, se sim alimento o array com as 
			//informacoes da NF                                                       
			If lFirst
				
				cSomaItem := "000" //Zero o contador de itens da NF.
			
				lFirst := .F.

				cTipoPart := ""
				
				//Em caso de devolução ou beneficiamento as notas de entrada são de clientes e não fornecedores
				// E nas notas de saída ocorre o processo inverso.
				
				//Nota de Entrada
				If cEntSai = "1" 
					
					If (cTpNota == "D") .Or. (cTpNota == "B") //Devolução ou beneficiamento
						cTipoPart := "C"
					Else
						cTipoPart := "F"
					EndIf
				
				//Nota de Saída
				Else 
				
					If (cTpNota == "D") .Or. (cTpNota == "B") //Devolução ou beneficiamento
						cTipoPart := "F"
					Else
						cTipoPart := "C"
					EndIf
					
				EndIf
				
				
				aRegs := {}
				(cAliasQry)->( Aadd( aRegs, {  cReg,;
					Iif(aCmpAntSFT[43] == "E","0","1"),;
					aCmpAntSFT[20],;
					aCmpAntSFT[26],;
					cTipoPart + aCmpAntSFT[03] + aCmpAntSFT[04] ,;
					cSituaDoc,;
					aCmpAntSFT[02],;
					"",;
					aCmpAntSFT[01],;
					aCmpAntSFT[06],;
					aCmpAntSFT[25],;
					Val2Str( aCmpAntSFT[52], 16, 2 ),;
					cIndPgto,;
					Val2Str( aCmpAntSFT[47], 16, 2 ),;
					cEspecie,;
					aCmpAntSFT[01],;
					aCmpAntSFT[19],;
					Val2Str( aCmpAntSFT[53], 16, 2 ),;
					aCmpAntSFT[05],;
					Val2Str( aCmpAntSFT[49], 16, 2 ),;
					cVol115,;
					cChv115,;
					cDoctms,;
					"",;
					cIndFrt,;
					Val2Str( 0, 16, 2 ),;
					Val2Str( 0, 16, 2 ),;
					Val2Str( aCmpAntSFT[50], 16, 2 ),;
					cIndNat,;
					Val2Str( nVlAbtNT, 16, 2 ),;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					Val2Str( 0, 16, 2 ),;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"" } ) )
				
				//Para documento de saida, pois se trata de AIDF vide Guia Pratico EFD
				If cEntSai=="2"  
					RegT012( aRegs, @aRegT012, @aRegT012AA, cSituaDoc, cEspecie )
					
					if len( aRegT012 ) > 0
						If(!Empty(aRegT012[1][3]))
							aRegs[1][31] := aRegT012[1][3]
						EndIf
					endif
				Endif			
			Else
			
				//Embora sejam campos de cadastro pode ser que existam informacoes        
				//diferentes para cada item da NF, sendo assim, sempre levo para o arquivo
				//a informacao no Ultimo Item                                             
				aRegs[1][13] := cIndPgto
				aRegs[1][21] := cVol115
				aRegs[1][22] := cChv115
				aRegs[1][23] := cDoctms
				aRegs[1][25] := cIndFrt
			EndIf
			
			
			//Gerandos os Itens do Documento Fiscal e seus respectivos filhos
			FGrvItemNF( aWizard, cAliasQry, aPartDoc, cEntSai, lAchouCD7, lAchouCD8, lAchouCD9, lAchouSFU, lAchouCD0, lAchouCD6, lAchouSFX,;
							lAchouDT6, lAchouDA3, cEspecie,  @aRegT015, @aRegT015AA, @aRegT015AB, @aRegT015AC, @aRegT015AD, @aRegT015AF, @aRegT015AG, @aRegT015AH, @aRegT015AI, cTipoDoc, cD2_Re, cDirSystem, @aArqGer )

			//Funcao Que realiza a geracao dos Impostos da Nota Fiscal
			FBusTribNf( @aRegT013AP, cAliasQry, cEspecie, aPartDoc, @aRegT015AE, "T015AE", aRegT015,,cSituaDoc,aMovSemIe, @aClasFis, aParSX6, _cEntSai )		
						
			//Apuracao de ICMS ST
			If !lIss
				
				If (cEntSai=="2" .And. (Empty(cMv_StUfS) .Or. (cAliasQry)->FT_ESTADO$cMv_StUfS)) .Or.;
						(cEntSai=="2" .And. (Empty(cMv_StUf) .Or. (cAliasQry)->FT_ESTADO$cMv_StUf)).Or.;		//Debito por saida
						(cEntSai=="1" .And.;
						(Empty(cMv_StUf) .Or. (cAliasQry)->FT_ESTADO$cMv_StUf) .And.;
						(cAliasQry)->FT_TIPO=="D")											 								//Credito por entrada (devolucoes)
					
					If (cAliasQry)->FT_CREDST <> "4"
						If lResF3FT
							
							//Na tabela SFT o valor de ICMS Retido pode alternar nas colunas dependendo da escrituracao
							nValST 	:= 	(cAliasQry)->(FT_ICMSRET+FT_OUTRRET+FT_ISENRET)
							nValST	:=	(cAliasQry)->(Iif(nValST>0,nValST,FT_OBSSOL))
						Else
						
							//Na tabela SF3 o valor do ICMS Retido sempre eh gravado em ICMSRET, independente da escrituracao
							nValST 	:= 	(cAliasQry)->FT_ICMSRET
							nValST	:=	(cAliasQry)->(Iif(nValST>0,nValST,FT_OBSSOL))
						EndIf
					EndIF
					
				ElseIf cEntSai=="1" .And. (cAliasQry)->FT_ESTADO==cMVEstado .And. (cAliasQry)->FT_CREDST <> "3"
					
					If (cAliasQry)->FT_SOLTRIB > 0
						nValST := (cAliasQry)->FT_SOLTRIB
						
					Else
						If lResF3FT
						
							//Na tabela SFT o valor de ICMS Retido pode alternar nas colunas dependendo da escrituracao
							nValST 	:= 	(cAliasQry)->(FT_ICMSRET+FT_OUTRRET+FT_ISENRET)
							nValST	:=	(cAliasQry)->(Iif(nValST>0,nValST,FT_OBSSOL))
						Else
						
							//Na tabela SF3 o valor do ICMS Retido sempre eh gravado em ICMSRET, independente da escrituracao
							nValST 	:= 	(cAliasQry)->FT_ICMSRET
							nValST	:=	(cAliasQry)->(Iif(nValST>0,nValST,FT_OBSSOL))
						EndIf
					EndIf
				EndIf
				
				If (cAliasQry)->FT_TIPO=="D" .And. !(cAliasQry)->FT_ESTADO==cMVEstado .And. !(cAliasQry)->FT_ESTADO$cMVSUBTRIB
					If (cEntSai=="1" .And. AllTrim((cAliasQry)->FT_CFOP)$cMVCFE210) .AND. !((cMVEstado+(cAliasQry)->FT_ESTADO) $ AllTrim( aParSX6[ 10 ] ) ) .Or. cEntSai=="2"
						nValST		:=	0
					EndIf
				EndIf
				
			EndIf
			
			If nValST > 0
				If !cSituaDoc$"02/04/05/03" .And. !Empty(UfCodIBGE((cAliasQry)->FT_ESTADO)) 
					SpedApDoc(cEntSai,cMv_StUfS,cMv_StUf,lResF3FT,cAliasQry,.T.,.T.,aCmpAntSFT,cMVEstado,@aVlrMovST)
				EndIf
			EndIf
			
			If (cEspecie$"01#1B#04#55#65")
				
				If !cSituaDoc$"02#04#05"
					
					aAreaCDC := (cAliasCDC)->(GetArea())
					
					cCDCChv := xFilial(cAliasCDC)+(cAliasQry)->FT_TIPOMOV+(cAliasQry)->FT_NFISCAL+(cAliasQry)->FT_SERIE+(cAliasQry)->FT_CLIEFOR+(cAliasQry)->FT_LOJA
					lAchouCDC := SpedSeek(cAliasCDC,1,cCDCChv)
					
					//Esta tabela jah estah filtrada, QUERY ou INDREGUA
					While !(cAliasCDC)->(Eof()) .AND. ( (cAliasCDC)->(CDC_FILIAL+CDC_TPMOV+CDC_DOC+CDC_SERIE+CDC_CLIFOR+CDC_LOJA)==cCDCChv)
					
						//Tratamento para adicionar em um array as GNREs de ICMS/ST geradas por         
						//documento fiscal para gerar depois as respectivas informacoes no registro E250
						If SpedSeek( cAliasSF6,1,xFilial(cAliasSF6)+(cAliasCDC)->(CDC_UF+CDC_GUIA))
							aAdd(aIcmPago,{(cAliasCDC)->CDC_UF,; //01
								(cAliasSF6)->F6_VALOR,; //02
								(cAliasCDC)->CDC_GUIA,;  //03
								(cAliasSF6)->F6_DTVENC,; //04
								(cAliasSF6)->F6_CODREC,; //05
								(cAliasSF6)->F6_OBSERV,; //06
								(cAliasSF6)->F6_MESREF,; //07
								(cAliasSF6)->F6_ANOREF,;				//08
								(cAliasSF6)->F6_NUMPROC,;			//09
								(cAliasSF6)->F6_INDPROC,;			//10
								(cAliasSF6)->F6_DESCOMP,;			//11
								(cAliasSF6)->F6_TIPOIMP})			//12 
						EndIf
						(cAliasCDC)->(DbSkip())
					Enddo
					
					RestArea(aAreaCDC)
				EndIf
			EndIf
			
			if !cSituaDoc $ "02#04#05#03" .And. cEspecie $ "2D#01#1B#04#55" .and. Empty((cAliasQry)->FT_CODISS)
				RegE510( cAliasQry, @aRegT022AB, cSituaDoc, aClasFis )
			endif
					
			(cAliasQry)->( DbSkip())
		EndDo
				
		//Caso não exista o campo FT_TAFKEY sigo o modelo anterior de integração, caso contrário verifico se a nota esta com o campo
		//FT_TAFKEY em branco e o cliente tenha selecionado o registro T013 na wizard de geração
		If !lTafKey .or. ( lEmptyTafKey .and. aScan(aLaySel, {|x| x == "T013"}) > 0 )
		
			//Neste Momento Realizo a Geracao do Registro no Arquivo Texto
			//e chamo a geracao dos registros filhos                      
			FConcTxt( aRegs, nHdlTxt )
			
			If lAchouCDT .And. cEspecie $ "01|1B|55"
				RegT013AA( aWizard, nHdlTxt )
			EndIf
			
			If lAchouCDG
				If cEspecie $ "01|1B|04|55|65" .Or. !Empty((cAliasQry)->FT_CODISS)
					RegT013AB( aWizard, nHdlTxt )
				Endif
				If cEspecie $ "08|8B|09|10|11|26|27"
					RegT013AX( aWizard, nHdlTxt )
				EndIf
			EndIf
			
			If lAchouCD5
				RegT013AC( aWizard, nHdlTxt, aAvImport, cEspecie, aCmpAntSFT )
			EndIf
			
			If !Empty(cCDCChv)
				If ( lAchouCDC := SpedSeek(cAliasCDC,1,cCDCChv) )
					RegT013AE( aWizard, nHdlTxt )
				EndIf
			EndIf
			
			If lAchouCDD
				RegT013AF( aWizard, nHdlTxt, cEntSai, aCmpAntSFT )
			EndIf
			
			If lAchouCDE
				RegT013AG( aWizard, nHdlTxt, cEntSai, aCmpAntSFT  )
			Endif
			
			If lAchouCDF .And. cEspecie $ "01|1B|04"
				RegT013AH( aWizard, nHdlTxt, aCmpAntSFT )
			EndIf
				
			If Len( aParcTit ) > 0
				
				If cEspecie $ "01|1B|55"
					RegT013AI( aWizard, nHdlTxt, aCmpAntSFT, aParcTit, cIndPgto )
				EndIf
				
				RegT013AJ( aWizard, nHdlTxt, aParcTit, cIndPgto )
			EndIf
			
			If nRecCD6T013 > 0
				If SpedSeek( "CD6", , , nRecCD6T013 )
					RegT013AK( aWizard, nHdlTxt, aCmpAntSFT, lAchouDA3 )
				EndIf
			EndIf
			
			If Len( aLanCDA ) > 0 .And. cEspecie $ "01|1B|55"
				RegT013AL( aWizard, nHdlTxt, aLanCDA )
				RegT013AM( aWizard, nHdlTxt, aLanCDA, aCmpAntSFT[06], aInfoCompl, aParSX6, _cEntSai )
			EndIf

			If lGerT013AN
				RegT013AN( aWizard, nHdlTxt, cEspecie, lAchouCD4, aRegT013AN )
			EndIf
			
			If lAchouDT8 .And. cEspecie $ "08|8B|26"
				RegT013AO( aWizard, nHdlTxt, lAchouDA3, lAchouDT8, aPartREM, aPartDes, aPartCON, aPartDPC )
			EndIf
			
			If Len( aRegT013AP ) > 0
				FConcTxt( aRegT013AP, nHdlTxt )
			EndIf

			If lAchouDT6 .And. cEspecie $ "08|8B|09|10|11|26|27"
				RegT013AQ( aWizard, nHdlTxt, aPartREM, aPartDES, lAchouDT5, lAchou2DUL, lAchouDUL, cEspecie )
				
				If lAchouDTC
					RegT013AW( aWizard, nHdlTxt )
				EndIf
			EndIf
			
			If nRecSFXT013 > 0
				If SpedSeek( "SFX", , , nRecSFXT013 )
					RegT013AR( aWizard, nHdlTxt, aCmpAntSFT )
				EndIf
			EndIf
	
			If cEspecie $ "02|13|14|15|16" .And. cSituaDoc == "02"
				RegT013AT( aWizard, nHdlTxt, aCmpAntSFT )
			EndIf
			
			If cEspecie == "09"
				RegT013AU( aWizard, nHdlTxt, aPartREM, aPartDes, aPartCON, lAchouDA3, lAchouDT8, lAchouDUD )
			EndIf
	
			If cEspecie == "10"
				RegT013AV( aWizard, nHdlTxt, aPartREM, aPartDes, lAchouDA3, lAchouDT8, lAchouDUD )
			EndIf

			If Len( aRegT015 ) > 0
				RegT015( nHdlTxt, aRegT015, aRegT015AA, aRegT015AB, aRegT015AC, aRegT015AD, aRegT015AE, aRegT015AF, aRegT015AG, aRegT015AH, aRegT015AI )
			EndIf
	
			//Grava o registro na TABELA TAFST1 e limpa o array aDadosST1. 
			If cTpSaida == "2"
				FConcST1( cAliasST1 )

			EndIf
		endif
	EndDo
	(cAliasQry)->( DbCloseArea() )
	
	//Gravação dos registros T012 e T012AA
	//Dispositivos AIDF
	if aScan(aLaySel, {|x| x == "T012"}) > 0                   
		RegT012R(aRegT012, aRegT012AA, aWizard, cDirSystem, aArqGer )
	endif

	//Libero Handle do Arquivo T013
	If cTpSaida == "1" 
		FClose( nHdlTxt )
	EndIf
	
	If cTpSaida == "2" 
		(cAliasST1)->(dbCloseArea())
	EndIf 

	//Status 4 - Em processamento 
	PutGlbValue( cJobAux , "4" )
	GlbUnLock()

Recover	
	
	ErrorBlock( oError )
	
	//Status 9 - Indico Que ocorreu Erro no processamento
	PutGlbValue( cJobAux , "4" )
	GlbUnlock()
	
End Sequence

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} FBusTribNf

Esta Funcao realiza a busca dos tributos dos documentos fiscais e dos itens
do documento fiscal, inclusive do movimento ECF

@Param aRegNF     -> Array com Valores Aglutinados dos Tributos da Nota Fiscal
cAliasQry  -> Alias da Query na SFT
cEspecie   -> Especie da Nota Fiscal
aPartDoc   -> Dados do Participante da Nota Fiscal
aRegItem   -> Array com Valores dos Tributos dos Itens da Nota Fiscal
cRegItem   -> Registro Item a ser gerado
aRegPai    -> Array com os valores do Item da Nota Fiscal
lMovECF    -> Indica se chamada da funcao parte do registro de movimentacao ECF
aClasFis   -> Array para receber a classificação fiscal dos impostos
aParSX6    -> Array com os parametros da rotina
_cEntSai   -> Indica se é operação de entrada ou saída

@Return ( Nil )

@author Rodrigo Aguilar
@since  30/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FBusTribNf( aRegNF, cAliasQry, cEspecie, aPartDoc, aRegItem, cRegItem, aRegPai, lMovECF,cSituaDoc,aMovSemIe, aClasFis, aParSX6, _cEntSai )
	
Local cRegNF    := "T013AP"
Local cAliasSF4 := "SF4"
Local cEntSai   := Iif ( "E" $ (cAliasQry)->FT_TIPOMOV, "1", "2" )
Local cCfop     := ""
Local cCodIss   := ""

Local cMV_DifTr	:=	IIf(FindFunction("GETSUBTRIB"), GetSubTrib("",.T.), SuperGetMv("MV_SUBTRIB")) // Pega IE de Difal
Local nPos			:= 0
Local nQtdBPis	:= 0

Local nPisPauta	:= 0
Local nValPis		:= 0

Local nCofPauta	:= 0
Local nQtdBCof 	:= 0
Local nValCof	:= 0

Local nDifalDest	:= 0 
Local nDifalOrig	:= 0
Local nDifalFEcp	:= 0
Local nPosSemIe		:= 0
Local nAlqFecpCmp	:= 0
Local nAlqDifalCmp	:= 0

Local lAchouSF4	:= .F.
Local lCmpNRecFT	:= .F.
Local lCmpNRecB1	:= .F.
Local lCmpNRecF4	:= .F.

Local lCstPis		:= .T.
Local lCstCof   	:= .T.
Local lDifalFcp		:= SFT->( ColumnPos( 'FT_DIFAL' ) ) > 0 .and. SFT->( ColumnPos( 'FT_VFCPDIF' ) ) > 0
Local aBaseAlqUn	:= {}	
Local nPosSemIe	:= 0
Local cMVSUBTRIB	:= SpedPrSeq("MV_SUBTRI")

Default cEspecie	:= ""	
Default aRegNF	:= {}
Default aRegPai	:= {}
Default lMovECF	:= .F.
Default aClasFis  := {}
Default aParSX6   := {}
Default _cEntSai  := ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a Existencia de Campos na SFT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lCmpNRecFT := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a Existencia de Campos no SB1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lCmpNRecB1 := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a Existencia de Campos na SF4³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lCmpNRecF4 := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a TES utilizada no Documento Fiscal existe³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cEntSai == "1"
	lAchouSF4 := (cAliasSF4)->( MsSeek( xFilial( "SF4" ) + (cAliasQry)->D1_TES ) )
Else
	lAchouSF4 := (cAliasSF4)->( MsSeek( xFilial( "SF4" ) + (cAliasQry)->D2_TES ) )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existem campos da EC87/2015 para aliquotas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lDifalFcp
	nAlqFecpCmp	:=	iif( SD1->(ColumnPos("D1_ALFCCMP"))==0,0,IIF(cEntSai == "1" , ( cAliasQry )->D1_ALFCCMP , ( cAliasQry )->D2_ALFCCMP ))
	nAlqDifalCmp	:=	iif( SD1->(ColumnPos("D1_ALIQCMP"))==0,0,IIF(cEntSai == "1" , ( cAliasQry )->D1_ALIQCMP , ( cAliasQry )->D2_ALIQCMP ))
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Buscando a CST dos tributos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aClasFis := SPDRetCCST( cAliasQry, lAchouSF4, lCstPis, lCstCof, cEspecie, cAliasSF4, cAliasQry, aPartDoc[02] )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para que seja considerado apenas a Classificacao Fiscal³
//³Sem a Origem do Produto                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(AllTrim(aClasFis[1])) == 3
	aClasFis[1] := SubStr(aClasFis[1],2,2)
	
	//Atualizo o registro T015 com o código de origem do produto de acordo com o retorno da função SPDRetCCST
	if empty( aRegPai[len(aRegPai),1, 28] ) 
		aRegPai[len(aRegPai),1,28] :=  SubStr(aClasFis[1],1,1)
	endif	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ABAIXO SAO GERADOS OS TRIBUTOS PARA A NOTA FISCAL          ³
//³E PARA O ITEM DA NOTA FISCAL.                              ³
//³                                                           ³
//³O ARRAY AREGNF SAO GERADOS OS IMPOSTOS AGLUTINADOS         ³
//³DA NOTA FISCAL, NO ARRAY A AREGITEM SAO GERADOS OS IMPOSTOS³
//³INDIVIDUAIS DE CADA ITEM DA NOTA FISCAL                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imposto Sobre Servico (ISS)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  !Empty( (cAliasQry)->FT_CODISS )
	
	If !lMovECF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { { cRegItem,;		//01 - REG
		"01",;			//02 - COD_TRIB
		"",;			//03 - CST
		"",;			//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASEICM,;	//07 - BASE
		0,;				//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		FT_ALIQICM,;	//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALICM,;	//12- VALOR
		0,;				//13 - VLR_TRIBUTAVEL_PAUTA
		"",;			//14 - COD_ENQ
		FT_ISENICM,;	//15 - VLR_ISENTO
		FT_OUTRICM,;	//16 - VLR_OUTROS
		0,;				//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"" } } } ) )	//21 - MT_DES_ICMS_DEST

		//Quando utilizar CFOP antigo por ser nota de serviço, converto o CFOP para 5933
		if len( alltrim( (cAliasQry)->FT_CFOP ) ) <= 3
			cCfop := '5933' //CFOP de Serviço
		else
			cCfop := (cAliasQry)->FT_CFOP
		endif
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		//---------------------------------------------------------------------------------------
		//Obtendo o codigo do ISS atraves do cadastro da tabela CDN. Este codigo deverah            
		//estar conforme LC 116/03                                                                  
		//Tratamento para considerar também mais de um Cod LST por Cod ISS, conforme a legislação   
		//existe a possibilidade de ser n / n
		//---------------------------------------------------------------------------------------
		cCodIss  := SubStr ( (cAliasQry)->FT_CODISS, 1, 5) 
		cProdCDN := Alltrim( (cAliasQry)->B1_COD )		

		If CDN->( MsSeek( xFilial( "CDN" ) + PadR( cCodIss, 8) + cProdCDN ) )
			cCodIss := SubStr( CDN->CDN_CODLST, 1, 4 )
			
		Elseif CDN->( MsSeek( xFilial( "CDN" ) + PadR( cCodIss, 8 ) ) )
			cCodIss := SubStr( CDN->CDN_CODLST, 1, 4 )
			
		else
			cCodIss := ''
			
		EndIf		      
		
		//Tiro todos os pontos que estiverem no cadastro.
		cCodIss := StrTran(cCodIss,".","")	
				
		If !Empty( aRegNF )
			If ( nPos := aScan( aRegNF, { |aX| aX[02] == "01" .And. aX[12] == (cAliasQry)->FT_CFOP .And.;
					aX[14] == cCodIss .And. aX[13] == (cAliasQry)->FT_ALIQICM } ) ) == 0
								
				(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;          //01 - REG
				"01",;            //02 - COD_TRIB
				FT_BASEICM,;      //03 - BASE
				0,;               //04 - BASE_QUANT
				0,;               //05 - BASE_NT
				FT_VALICM,;       //06 - VALOR
				0,;               //07 - VLR_TRIBUTAVEL
				FT_ISENICM,;      //08 - VLR_ISENTO
				FT_OUTRICM,;      //09 - VLR_OUTROS
				0,;               //10 - VALOR_NT
				"",;              //11 - CST
				cCfop,;	         //12 - CFOP
				FT_ALIQICM,;      //13 - ALIQUOTA
				cCodIss,;       //14 - COD_LST
				FT_VALCONT } ) )  //15 - VL_OPER
			Else
				aRegNF[nPos][3]  += (cAliasQry)->FT_BASEICM
				aRegNF[nPos][6]  += (cAliasQry)->FT_VALICM
				aRegNF[nPos][8]  += (cAliasQry)->FT_ISENICM
				aRegNF[nPos][9]  += (cAliasQry)->FT_OUTRICM
				aRegNF[nPos][15] += (cAliasQry)->FT_VALCONT
			EndIf
		Else
			(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;          //01 - REG
			"01",;             //02 - COD_TRIB
			FT_BASEICM,;      //03 - BASE
			0,;               //04 - BASE_QUANT
			0,;               //05 - BASE_NT
			FT_VALICM,;       //06 - VALOR
			0,;               //07 - VLR_TRIBUTAVEL
			FT_ISENICM,;      //08 - VLR_ISENTO
			FT_OUTRICM,;      //09 - VLR_OUTROS
			0,;               //10 - VALOR_NT
			"",;              //11 - CST
			cCfop,;	         //12 - CFOP
			FT_ALIQICM,;      //13 - ALIQUOTA
			cCodIss,;       //14 - COD_LST
			FT_VALCONT } ) )  //15 - VL_OPER
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Movimento ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { { cRegItem,;		//01 - REG
		"01",;			//02 - COD_TRIB
		"",;			//03 - CST
		"",;			//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASEICM,;	//07 - BASE
		0,;				//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		FT_ALIQICM,;	//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALICM,;	//12 - VALOR
		0,;				//13 - VLR_TRIBUTAVEL_PAUTA
		"",;			//14 - COD_ENQ
		FT_ISENICM,;	//15 - VLR_ISENTO
		FT_OUTRICM,;	//16 - VLR_OUTROS
		0,;				//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"" } } } ) )	//21 - MT_DES_ICMS_DEST
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imposto sobre circulacao de Servicos e Mercadorias ( ICMS )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( (cAliasQry)->FT_CODISS ) .And. ( (cAliasQry)->FT_VALICM > 0 .or. (cAliasQry)->FT_OUTRICM > 0 .or. (cAliasQry)->FT_ISENICM > 0 )
		
	If !lMovECF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;	//01 - REG
		"02",;				//02 - COD_TRIB
		aClasFis[1],;	//03 - CST
		"",;				//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASEICM,;		//07 - BASE
		0,;				//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		FT_ALIQICM,;		//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALICM,;		//12 - VALOR
		0,;				//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		FT_ISENICM,;		//15 - VLR_ISENTO
		FT_OUTRICM,;		//16 - VLR_OUTROS
		0,;				//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"",;			//21 - MT_DES_ICMS_DEST
		FIcmSemCred( @cAliasQry, aParSX6, _cEntSai ) } } } ) ) //22 - VL_SCRED
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( aRegNF )
			If ( nPos := aScan( aRegNF, { |aX| aX[02] == "02" .And. aX[11] == aClasFis[1] .And.;
					aX[12] == (cAliasQry)->FT_CFOP .And. aX[13] == (cAliasQry)->FT_ALIQICM} ) ) == 0
				
				(cAliasQry)->( Aadd( aRegNF, {    cRegNF,;				//01 - REG
				"02",;				//02 - COD_TRIB
				FT_BASEICM,;			//03 - BASE
				0,;					//04 - BASE_QUANT
				0,;					//05 - BASE_NT
				FT_VALICM,;			//06 - VALOR
				0,;					//07 - VLR_TRIBUTAVEL
				FT_ISENICM,;			//08 - VLR_ISENTO
				FT_OUTRICM,;			//09 - VLR_OUTROS
				0,;					//10 - VALOR_NT
				aClasFis[1],;			//11 - CST
				FT_CFOP,;				//12 - CFOP
				FT_ALIQICM,;			//13 - ALIQUOTA
				"",;					//14 - COD_LST
				FT_VALCONT,;			//15 - VL_OPER
				FIcmSemCred( @cAliasQry, aParSX6, _cEntSai ) } ) ) //16 - VL_SCRED		
				
			Else
				aRegNF[nPos][3]  += (cAliasQry)->FT_BASEICM
				aRegNF[nPos][6]  += (cAliasQry)->FT_VALICM
				aRegNF[nPos][8]  += (cAliasQry)->FT_ISENICM
				aRegNF[nPos][9]  += (cAliasQry)->FT_OUTRICM
				aRegNF[nPos][15] += (cAliasQry)->FT_VALCONT
				aRegNF[nPos][16] += FIcmSemCred( @cAliasQry, aParSX6, _cEntSai )
			EndIf
		Else
			(cAliasQry)->( Aadd( aRegNF, {    cRegNF,;				//01 - REG
			"02",;				//02 - COD_TRIB
			FT_BASEICM,;			//03 - BASE
			0,;					//04 - BASE_QUANT
			0,;					//05 - BASE_NT
			FT_VALICM,;			//06 - VALOR
			0,;					//07 - VLR_TRIBUTAVEL
			FT_ISENICM,;			//08 - VLR_ISENTO
			FT_OUTRICM,;			//09 - VLR_OUTROS
			0,;					//10 - VALOR_NT
			aClasFis[1],;		//11 - CST
			FT_CFOP,;			//12 - CFOP
			FT_ALIQICM,;			//13 - ALIQUOTA
			"",;					//14 - COD_LST
			FT_VALCONT,;		//15 - VL_OPER
			FIcmSemCred( @cAliasQry, aParSX6, _cEntSai ) } ) ) //16 - VL_SCRED
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Movimento ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;	//01 - REG
		"02",;				//02 - COD_TRIB
		aClasFis[1],;	//03 - CST
		"",;				//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASEICM,;		//07 - BASE
		0,;				//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		FT_ALIQICM,;		//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALICM,;		//12 - VALOR
		0,;				//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		FT_ISENICM,;		//15 - VLR_ISENTO
		FT_OUTRICM,;		//16 - VLR_OUTROS
		0,;			//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"",;			//21 - MT_DES_ICMS_DEST	
		FIcmSemCred( @cAliasQry, aParSX6, _cEntSai ) } } } ) ) //22 - VL_SCRED			
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ICMS Complementar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cAliasQry)->FT_ICMSCOM > 0 .and. ( !lDifalFcp .or. (cAliasQry)->FT_DIFAL <= 0 )
	
	If !lMovECF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {  cRegItem,;     //01 - REG
		"03",;         	//02 - COD_TRIB
		"",;          	//03 - CST
		"",;		   		//04 - MODBC
		0,;           	//05 - MVA
		0,;		    		//06 - PERC_RED_BC
		0,;					//07 - BASE
		0,;           	//08 - BASE_QUANT
		0,;					//09 - BASE_NT
		0,;					//10 - ALIQUOTA
		0,;					//11 - ALIQUOTA_QUANT
		FT_ICMSCOM,;		//12 - VALOR
		0,;					//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		0,;					//15 - VLR_ISENTO
		0,;					//16 - VLR_OUTROS
		0,;					//17 - VALOR_NT
		0,;					//18 - VL_BC_ICMS_UF
		0,;					//19 - VL_ICMS_UF
		"",;				//20 - COD_ANT
		"" } } } ) )		//21 - MT_DES_ICMS_DEST
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( aRegNF )
			If ( nPos := aScan( aRegNF, { |aX| aX[02] == "03" .And. aX[12] == (cAliasQry)->FT_CFOP } ) ) == 0
				
				(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;		  		//01 - REG
				"03",;	  			//02 - COD_TRIB
				0,;		  			//03 - BASE
				0,;		  			//04 - BASE_QUANT
				0,;		  			//05 - BASE_NT
				FT_ICMSCOM,; 		//06 - VALOR
				0,;		   			//07 - VLR_TRIBUTAVEL
				0,;		  			//08 - VLR_ISENTO
				0,;		  			//09 - VLR_OUTROS
				0,;		   			//10 - VALOR_NT
				"",;		   		//11 - CST
				FT_CFOP,;	   		//12 - CFOP
				0,;    	   		//13 - ALIQUOTA
				"",;				//14 - COD_LST
				FT_VALCONT } ) )	//15 - VL_OPER
			Else
				aRegNF[nPos][6]  += (cAliasQry)->FT_ICMSCOM
				aRegNF[nPos][15] += (cAliasQry)->FT_VALCONT
			EndIf
		Else
			(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;		  		//01 - REG
			"03",;	  			//02 - COD_TRIB
			0,;		  			//03 - BASE
			0,;		  			//04 - BASE_QUANT
			0,;		  			//05 - BASE_NT
			FT_ICMSCOM,; 		//06 - VALOR
			0,;		   			//07 - VLR_TRIBUTAVEL
			0,;		  			//08 - VLR_ISENTO
			0,;		  			//09 - VLR_OUTROS
			0,;		   			//10 - VALOR_NT
			"",;		   		//11 - CST
			FT_CFOP,;	   		//12 - CFOP
			0,;    	   		//13 - ALIQUOTA
			"",;				//14 - COD_LST
			FT_VALCONT } ) )	//15 - VL_OPER
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Movimento ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		
		(cAliasQry)->( Aadd( aRegItem,		{ Len( aRegPai ), { { cRegItem,;       //01 - REG
		"03",;          	//02 - COD_TRIB
		"",;              //03 - CST
		"",;				//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		0,;				//07 - BASE
		0,;           	//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		0,;				//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_ICMSCOM,;		//12- VALOR
		0,;				//13 - VLR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		0,;				//15 - VLR_ISENTO
		0,;				//16 - VLR_OUTROS
		0,;				//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"" } } } ) )	//21 - MT_DES_ICMS_DEST
		
	EndIf
		
	EndIf
	
// ----------------------------------------------------------------------------

// ------- ICMS COMPLEMENTAR - TRIBUTOS RELACIONADOS A EC 87/2015 -------------

// ----------------------------------------------------------------------------
If lDifalFcp
	If ( ( cAliasQry )->FT_DIFAL > 0 .Or. ( cAliasQry )->FT_VFCPDIF > 0 )  
	 	
	 	If ( !( cAliasQry )->FT_ESTADO $  cMVSUBTRIB .Or. ( cAliasQry )->FT_ESTADO $ cMV_DifTr ) 
			 
			nPosSemIe := aScan( aMovSemIe , { | aX | aX[ 1 ] == ( cAliasQry )->FT_ESTADO } )
			
			//Tenho movimentação porém não sou inscrito
			//Adiciona o estado que possui movimentação porém não tem IE						
			If nPosSemIe == 0
				aAdd(aMovSemIe, {} )
				nPosSemIe := len( aMovSemIe )
				aAdd ( aMovSemIe[ nPosSemIe ] , ( cAliasQry )->FT_ESTADO )
				aAdd ( aMovSemIe[ nPosSemIe ] , 0 )
				aAdd ( aMovSemIe[ nPosSemIe ] , 0 )															
			EndIF
			
			If cEntSai=="2"
				aMovSemIe[ nPosSemIe , 2 ] += ( cAliasQry )->FT_DIFAL
				aMovSemIe[ nPosSemIe , 3 ] += ( cAliasQry )->FT_VFCPDIF
			EndIF							
		EndIf
	
		If cEntSai == "2"
			
			nDifalDest	:= ( cAliasQry )->FT_DIFAL 		//deverá ver se é inscrito
			nDifalOrig	:= ( cAliasQry )->FT_ICMSCOM
			nDifalFEcp	:= ( cAliasQry )->FT_VFCPDIF 	//sempre ve se é inscrito
		
		ElseIf cEntSai == "1" .And. ( cAliasQry )->FT_TIPO $ "B/D"
		
			//Para devolução precisa inverter, o destino é o próprio contribuinte.
			nDifalDest	:= ( cAliasQry )->FT_ICMSCOM
			
			If ( cAliasQry )->FT_ESTADO $ cMVSUBTRIB .Or. ( cAliasQry )->FT_ESTADO $ cMV_DifTr
				nDifalOrig	:= ( cAliasQry )->FT_DIFAL   //deverá ver se é inscrito
				nDifalFEcp	:= ( cAliasQry )->FT_VFCPDIF //sempre ve se é inscrito
			Endif
		EndiF
	Endif

	If !lMovECF
		
		If ( cAliasQry )->FT_DIFAL > 0
			// ----------------------------------------------------------------------------
	
			// ----------------- Item do Documento Fiscal - DIFAL ORIGEM ------------------
			
			// ----------------------------------------------------------------------------
			(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ),;
				{ {	cRegItem,;		//01 - REG
					"20",;			//02 - COD_TRIB
					"",;			//03 - CST
					"",;			//04 - MODBC
					0,;				//05 - MVA
					0,;				//06 - PERC_RED_BC
					FT_BASEDES,;	//07 - BASE
					0,;				//08 - BASE_QUANT
					0,;				//09 - BASE_NT
					nAlqDifalCmp,;	//10 - ALIQUOTA
					0,;				//11 - ALIQUOTA_QUANT
					nDifalOrig,;	//12 - VALOR
					0,;				//13 - VALOR_TRIBUTAVEL_PAUTA
					"",;			//14 - COD_ENQ
					0,;				//15 - VLR_ISENTO
					0,;				//16 - VLR_OUTROS
					0,;				//17 - VALOR_NT
					0,;				//18 - VL_BC_ICMS_UF
					0,;				//19 - VL_ICMS_UF
					"",;			//20 - COD_ANT
					"" } } } ) )	//21 - MT_DES_ICMS_DEST
			
			// ----------------------------------------------------------------------------
	
			// ----------------- Item do Documento Fiscal - DIFAL DESTINO -----------------
			
			// ----------------------------------------------------------------------------		
			(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ),;
				{ {	cRegItem,;		//01 - REG
					"21",;			//02 - COD_TRIB
					"",;			//03 - CST
					"",;			//04 - MODBC
					0,;				//05 - MVA
					0,;				//06 - PERC_RED_BC
					FT_BASEDES,;	//07 - BASE
					0,;				//08 - BASE_QUANT
					0,;				//09 - BASE_NT
					nAlqDifalCmp,;	//10 - ALIQUOTA
					0,;				//11 - ALIQUOTA_QUANT
					nDifalDest,;	//12 - VALOR
					0,;				//13 - VALOR_TRIBUTAVEL_PAUTA
					"",;			//14 - COD_ENQ
					0,;				//15 - VLR_ISENTO
					0,;				//16 - VLR_OUTROS
					0,;				//17 - VALOR_NT
					0,;				//18 - VL_BC_ICMS_UF
					0,;				//19 - VL_ICMS_UF
					"",;			//20 - COD_ANT
					"" } } } ) )	//21 - MT_DES_ICMS_DEST
		Endif
		
		If ( cAliasQry )->FT_VFCPDIF > 0
			// ----------------------------------------------------------------------------
	
			// ----------------- Item do Documento Fiscal - FCP DESTINO -------------------
			
			// ----------------------------------------------------------------------------		
			(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ),;
				{ {	cRegItem,;		//01 - REG
					"22",;			//02 - COD_TRIB
					"",;			//03 - CST
					"",;			//04 - MODBC
					0,;				//05 - MVA
					0,;				//06 - PERC_RED_BC
					FT_BASEDES,;	//07 - BASE
					0,;				//08 - BASE_QUANT
					0,;				//09 - BASE_NT
					nAlqFecpCmp,;	//10 - ALIQUOTA
					0,;				//11 - ALIQUOTA_QUANT
					nDifalFEcp,;	//12 - VALOR
					0,;				//13 - VALOR_TRIBUTAVEL_PAUTA
					"",;			//14 - COD_ENQ
					0,;				//15 - VLR_ISENTO
					0,;				//16 - VLR_OUTROS
					0,;				//17 - VALOR_NT
					0,;				//18 - VL_BC_ICMS_UF
					0,;				//19 - VL_ICMS_UF
					"",;			//20 - COD_ANT
					"" } } } ) )	//21 - MT_DES_ICMS_DEST
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( aRegNF )
			
			If ( cAliasQry )->FT_DIFAL > 0
				// ----------------------------------------------------------------------------
		
				// --------------------- Documento Fiscal - DIFAL ORIGEM ----------------------
				
				// ----------------------------------------------------------------------------
				If ( nPos := aScan( aRegNF, { | aX | aX[ 02 ] == "20" .And. aX[ 12 ] == ( cAliasQry )->FT_CFOP } ) ) == 0
					
					(cAliasQry)->( Aadd( aRegNF,;
						{	cRegNF,;		  		//01 - REG
							"20",;	  				//02 - COD_TRIB
							FT_BASEDES,;			//03 - BASE
							0,;		  				//04 - BASE_QUANT
							0,;		  				//05 - BASE_NT
							nDifalOrig,; 			//06 - VALOR
							0,;		   				//07 - VLR_TRIBUTAVEL
							0,;		  				//08 - VLR_ISENTO
							0,;		  				//09 - VLR_OUTROS
							0,;		   				//10 - VALOR_NT
							"",;		   			//11 - CST
							FT_CFOP,;	   			//12 - CFOP
							nAlqDifalCmp,;			//13 - ALIQUOTA
							"",;					//14 - COD_LST
							FT_VALCONT } ) )		//15 - VL_OPER
				Else
					aRegNF[ nPos , 3 ]  += ( cAliasQry )->FT_BASEDES
					aRegNF[ nPos , 6 ]  += nDifalOrig
					aRegNF[ nPos , 15 ]	+= ( cAliasQry )->FT_VALCONT
				EndIf
				
				// ----------------------------------------------------------------------------
		
				// --------------------- Documento Fiscal - DIFAL DESTINO ---------------------
				
				// ----------------------------------------------------------------------------
				If ( nPos := aScan( aRegNF, { | aX | aX[ 02 ] == "21" .And. aX[ 12 ] == ( cAliasQry )->FT_CFOP } ) ) == 0
					
					(cAliasQry)->( Aadd( aRegNF,;
						{	cRegNF,;		  		//01 - REG
							"21",;	  				//02 - COD_TRIB
							FT_BASEDES,;			//03 - BASE
							0,;		  				//04 - BASE_QUANT
							0,;		  				//05 - BASE_NT
							nDifalDest,; 			//06 - VALOR
							0,;		   				//07 - VLR_TRIBUTAVEL
							0,;		  				//08 - VLR_ISENTO
							0,;		  				//09 - VLR_OUTROS
							0,;		   				//10 - VALOR_NT
							"",;		   			//11 - CST
							FT_CFOP,;	   			//12 - CFOP
							nAlqDifalCmp,;			//13 - ALIQUOTA
							"",;					//14 - COD_LST
							FT_VALCONT } ) )		//15 - VL_OPER
				Else
					aRegNF[ nPos , 3 ]  += ( cAliasQry )->FT_BASEDES
					aRegNF[ nPos , 6 ]  += nDifalDest
					aRegNF[ nPos , 15 ]	+= ( cAliasQry )->FT_VALCONT
				EndIf
			Endif
			
			If ( cAliasQry )->FT_VFCPDIF > 0
			
				// ----------------------------------------------------------------------------
		
				// ----------------- Item do Documento Fiscal - FCP DESTINO -------------------
				
				// ----------------------------------------------------------------------------
				If ( nPos := aScan( aRegNF, { | aX | aX[ 02 ] == "22" .And. aX[ 12 ] == ( cAliasQry )->FT_CFOP } ) ) == 0
					
					(cAliasQry)->( Aadd( aRegNF,;
						{	cRegNF,;		  		//01 - REG
							"22",;	  				//02 - COD_TRIB
							FT_BASEDES,;			//03 - BASE
							0,;		  				//04 - BASE_QUANT
							0,;		  				//05 - BASE_NT
							nDifalFEcp,; 			//06 - VALOR
							0,;		   				//07 - VLR_TRIBUTAVEL
							0,;		  				//08 - VLR_ISENTO
							0,;		  				//09 - VLR_OUTROS
							0,;		   				//10 - VALOR_NT
							"",;		   			//11 - CST
							FT_CFOP,;	   			//12 - CFOP
							nAlqFecpCmp,;			//13 - ALIQUOTA
							"",;					//14 - COD_LST
							FT_VALCONT } ) )		//15 - VL_OPER
				Else
					aRegNF[ nPos , 3 ]  += ( cAliasQry )->FT_BASEDES
					aRegNF[ nPos , 6 ]  += nDifalFEcp
					aRegNF[ nPos , 15 ]	+= ( cAliasQry )->FT_VALCONT
				EndIf
			
			Endif
			
		Else
			
			If ( cAliasQry )->FT_DIFAL > 0
				// ----------------------------------------------------------------------------
		
				// --------------------- Documento Fiscal - DIFAL ORIGEM ----------------------
				
				// ----------------------------------------------------------------------------
				(cAliasQry)->( Aadd( aRegNF ,;
					{	cRegNF,;		  	//01 - REG
						"20",;	  			//02 - COD_TRIB
						FT_BASEDES,;		//03 - BASE
						0,;		  			//04 - BASE_QUANT
						0,;		  			//05 - BASE_NT
						nDifalOrig,; 		//06 - VALOR
						0,;		   			//07 - VLR_TRIBUTAVEL
						0,;		  			//08 - VLR_ISENTO
						0,;		  			//09 - VLR_OUTROS
						0,;		   			//10 - VALOR_NT
						"",;		   		//11 - CST
						FT_CFOP,;	   		//12 - CFOP
						nAlqDifalCmp,;		//13 - ALIQUOTA
						"",;				//14 - COD_LST
						FT_VALCONT } ) )	//15 - VL_OPER
						
				// ----------------------------------------------------------------------------
		
				// --------------------- Documento Fiscal - DIFAL DESTINO ---------------------
				
				// ----------------------------------------------------------------------------
				(cAliasQry)->( Aadd( aRegNF ,;
					{	cRegNF,;		  	//01 - REG
						"21",;	  			//02 - COD_TRIB
						FT_BASEDES,;		//03 - BASE
						0,;		  			//04 - BASE_QUANT
						0,;		  			//05 - BASE_NT
						nDifalDest,; 		//06 - VALOR
						0,;		   			//07 - VLR_TRIBUTAVEL
						0,;		  			//08 - VLR_ISENTO
						0,;		  			//09 - VLR_OUTROS
						0,;		   			//10 - VALOR_NT
						"",;		   		//11 - CST
						FT_CFOP,;	   		//12 - CFOP
						nAlqDifalCmp,;		//13 - ALIQUOTA
						"",;				//14 - COD_LST
						FT_VALCONT } ) )	//15 - VL_OPER
				Endif
				
				If ( cAliasQry )->FT_VFCPDIF > 0
				
					// ----------------------------------------------------------------------------
		
					// --------------------- Documento Fiscal - DIFAL DESTINO ---------------------
					
					// ----------------------------------------------------------------------------
					(cAliasQry)->( Aadd( aRegNF ,;
						{	cRegNF,;		  	//01 - REG
							"22",;	  			//02 - COD_TRIB
							FT_BASEDES,;		//03 - BASE
							0,;		  			//04 - BASE_QUANT
							0,;		  			//05 - BASE_NT
							nDifalFEcp,; 		//06 - VALOR
							0,;		   			//07 - VLR_TRIBUTAVEL
							0,;		  			//08 - VLR_ISENTO
							0,;		  			//09 - VLR_OUTROS
							0,;		   			//10 - VALOR_NT
							"",;		   		//11 - CST
							FT_CFOP,;	   		//12 - CFOP
							nAlqFecpCmp,;		//13 - ALIQUOTA
							"",;				//14 - COD_LST
							FT_VALCONT } ) )	//15 - VL_OPER
				Endif
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Movimento ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		If ( cAliasQry )->FT_DIFAL > 0
			// ----------------------------------------------------------------------------
	
			// --------------------- Documento Fiscal - DIFAL ORIGEM ----------------------
			
			// ----------------------------------------------------------------------------
			(cAliasQry)->( Aadd( aRegItem, { Len( aRegPai ) ,;
				{ {	cRegItem,;		//01 - REG
					"20",;          //02 - COD_TRIB
					"",;            //03 - CST
					"",;			//04 - MODBC
					0,;				//05 - MVA
					0,;				//06 - PERC_RED_BC
					FT_BASEDES,;	//07 - BASE
					0,;           	//08 - BASE_QUANT
					0,;				//09 - BASE_NT
					nAlqDifalCmp,;	//10 - ALIQUOTA
					0,;				//11 - ALIQUOTA_QUANT
					nDifalOrig,;	//12 - VALOR
					0,;				//13 - VLR_TRIBUTAVEL_PAUTA
					"",;			//14 - COD_ENQ
					0,;				//15 - VLR_ISENTO
					0,;				//16 - VLR_OUTROS
					0,;				//17 - VALOR_NT
					0,;				//18 - VL_BC_ICMS_UF
					0,;				//19 - VL_ICMS_UF
					"",;			//20 - COD_ANT
					"" } } } ) )	//21 - MT_DES_ICMS_DEST
					
			// ----------------------------------------------------------------------------
	
			// --------------------- Documento Fiscal - DIFAL DESTINO ---------------------
			
			// ----------------------------------------------------------------------------
			(cAliasQry)->( Aadd( aRegItem, { Len( aRegPai ) ,;
				{ {	cRegItem,;		//01 - REG
					"21",;          //02 - COD_TRIB
					"",;            //03 - CST
					"",;			//04 - MODBC
					0,;				//05 - MVA
					0,;				//06 - PERC_RED_BC
					FT_BASEDES,;	//07 - BASE
					0,;           	//08 - BASE_QUANT
					0,;				//09 - BASE_NT
					nAlqDifalCmp,;	//10 - ALIQUOTA
					0,;				//11 - ALIQUOTA_QUANT
					nDifalDest,;	//12 - VALOR
					0,;				//13 - VLR_TRIBUTAVEL_PAUTA
					"",;			//14 - COD_ENQ
					0,;				//15 - VLR_ISENTO
					0,;				//16 - VLR_OUTROS
					0,;				//17 - VALOR_NT
					0,;				//18 - VL_BC_ICMS_UF
					0,;				//19 - VL_ICMS_UF
					"",;			//20 - COD_ANT
					"" } } } ) )	//21 - MT_DES_ICMS_DEST
			
			
		Endif
			
			If ( cAliasQry )->FT_VFCPDIF > 0
				
				// ----------------------------------------------------------------------------
	
				// --------------------- Documento Fiscal - DIFAL DESTINO ---------------------
				
				// ----------------------------------------------------------------------------
				(cAliasQry)->( Aadd( aRegItem, { Len( aRegPai ) ,;
				{ {	cRegItem,;		//01 - REG
					"22",;          //02 - COD_TRIB
					"",;            //03 - CST
					"",;			//04 - MODBC
					0,;				//05 - MVA
					0,;				//06 - PERC_RED_BC
					FT_BASEDES,;	//07 - BASE
					0,;           	//08 - BASE_QUANT
					0,;				//09 - BASE_NT
					nAlqFecpCmp,;	//10 - ALIQUOTA
					0,;				//11 - ALIQUOTA_QUANT
					nDifalFEcp,;	//12 - VALOR
					0,;				//13 - VLR_TRIBUTAVEL_PAUTA
					"",;			//14 - COD_ENQ
					0,;				//15 - VLR_ISENTO
					0,;				//16 - VLR_OUTROS
					0,;				//17 - VALOR_NT
					0,;				//18 - VL_BC_ICMS_UF
					0,;				//19 - VL_ICMS_UF
					"",;			//20 - COD_ANT
					"" } } } ) )	//21 - MT_DES_ICMS_DEST
			Endif
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imposto sobre circulacao de Servicos e Mercadorias - Substituicao Tributaria ( ICMS - ST )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((cAliasQry)->FT_ICMSRET > 0) .And. ((cAliasQry)->FT_ICMSRET > (cAliasQry)->FT_OBSSOL )
	
	If !lMovECF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;      	//01 - REG
		IIF((cAliasQry)->FT_CREDST <> '4','04','17'),;        //02 - COD_TRIB
		aClasFis[1],;	//03 - CST
		"",;			//04 - MODBC
		FT_MARGEM,;		//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASERET,;	//07 - BASE
		0,;  			//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		FT_ALIQSOL,;	//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_ICMSRET,;	//12 - VALOR
		0,;				//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;			//14 - COD_ENQ
		FT_ISENRET,;	//15 - VLR_ISENTO
		FT_OUTRRET,;	//16 - VLR_OUTROS
		0,;				//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"" }}} ))		//21 - MT_DES_ICMS	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( aRegNF )
			If ( nPos := aScan( aRegNF, { |aX| aX[02] == "04" .And. aX[12] == (cAliasQry)->FT_CFOP } ) ) == 0
				
				(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;					//01 - REG
				IIF((cAliasQry)->FT_CREDST <> '4','04','17'),;					//02 - COD_TRIB
				FT_BASERET,;			//03 - BASE
				0,;						//04 - BASE_QUANT
				0,;						//05 - BASE_NT
				FT_ICMSRET,;			//06 - VALOR
				0,;						//07 - VLR_TRIBUTAVEL
				FT_ISENRET,;			//08 - VLR_ISENTO
				FT_OUTRRET,;			//09 - VLR_OUTROS
				0,;						//10 - VALOR_NT
				aClasFis[1],;			//11 - CST
				FT_CFOP,;				//12 - CFOP
				FT_ALIQSOL,;			//13 - ALIQUOTA
				"",;					//14 - COD_LST
				FT_VALCONT,; 			//15 - VL_OPER
				0,;						//16 - VL_FCP_UF_DEST
				0,;						//17 - VL_ICMS_UF_DEST
				0 }  ))				//18 - VL_ICMS_UF_REM					
				
			Else
				aRegNF[nPos][3]  += (cAliasQry)->FT_BASERET
				aRegNF[nPos][6]  += (cAliasQry)->FT_ICMSRET
				aRegNF[nPos][8]  += (cAliasQry)->FT_ISENRET
				aRegNF[nPos][9]  += (cAliasQry)->FT_OUTRRET
				aRegNF[nPos][15] += (cAliasQry)->FT_VALCONT
			EndIf
		Else
			(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;				//01 - REG
			IIF((cAliasQry)->FT_CREDST <> '4','04','17'),;					//02 - COD_TRIB
			FT_BASERET,;			//03 - BASE
			0,;						//04 - BASE_QUANT
			0,;						//05 - BASE_NT
			FT_ICMSRET,;			//06 - VALOR
			0,;						//07 - VLR_TRIBUTAVEL
			FT_ISENRET,;			//08 - VLR_ISENTO
			FT_OUTRRET,;			//09 - VLR_OUTROS
			0,;						//10 - VALOR_NT
			aClasFis[1],;			//11 - CST
			FT_CFOP,;				//12 - CFOP
			FT_ALIQSOL,;			//13 - ALIQUOTA
			"",;					//14 - COD_LST
			FT_VALCONT } ) )  	//15 - VL_OPER
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Movimento ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;      	//01 - REG
		IIF((cAliasQry)->FT_CREDST <> '4','04','17'),;          	//02 - COD_TRIB
		"",;			  	//03 - CST
		"",;				//04 - MODBC
		FT_MARGEM,;			//05 - MVA
		0,;					//06 - PERC_RED_BC
		FT_BASERET,;		//07 - BASE
		0,;  				//08 - BASE_QUANT
		0,;					//09 - BASE_NT
		FT_ALIQSOL,;		//10 - ALIQUOTA
		0,;					//11 - ALIQUOTA_QUANT
		FT_ICMSRET,;		//12 - VALOR
		0,;					//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		FT_ISENRET,;		//15 - VLR_ISENTO
		FT_OUTRRET,;		//16 - VLR_OUTROS
		0,;					//17 - VALOR_NT
		0,;					//18 - VL_BC_ICMS_UF
		0,;					//19 - VL_ICMS_UF
		"",;				//20 - COD_ANT
		"" }}} ))			//21 - MT_DES_ICMS		
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imposto Sobre Produto Industrializado ( IPI )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cAliasQry)->FT_ALIQIPI > 0 .or. (cAliasQry)->FT_BASEIPI > 0 .or. (cAliasQry)->FT_ISENIPI > 0 .or. (cAliasQry)->FT_OUTRIPI > 0
	
	If !lMovECF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;	//01 - REG
		"05",;          	//02 - COD_TRIB
		aClasFis[2],;	//03 - CST
		"",;				//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASEIPI,;		//07 - BASE
		0,;  				//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		FT_ALIQIPI,;		//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALIPI,;		//12 - VALOR
		0,;  				//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		FT_ISENIPI,;		//15 - VLR_ISENTO
		FT_OUTRIPI,;		//16 - VLR_OUTROS
		0,;					//17 - VALOR_NT
		0,;					//18 - VL_BC_ICMS_UF
		0,;					//19 - VL_ICMS_UF
		"",;				//20 - COD_ANT
		"" }}} ))		//21 - MT_DES_ICMS
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( aRegNF )
			If ( nPos := aScan( aRegNF, { |aX| aX[02] == "05" .And. aX[11] == aClasFis[2] .And.;
					aX[12] ==  (cAliasQry)->FT_CFOP .And. aX[13] == (cAliasQry)->FT_ALIQIPI } ) ) == 0
				
				(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;					//01 - REG
				"05",;				//02 - COD_TRIB
				FT_BASEIPI,;			//03 - BASE
				0,;					//04 - BASE_QUANT
				0,;					//05 - BASE_NT
				FT_VALIPI,;			//06 - VALOR
				0,;					//07 - VLR_TRIBUTAVEL
				FT_ISENIPI,;			//08 - VLR_ISENTO
				FT_OUTRIPI,;			//09 - VLR_OUTROS
				0,;					//10 - VALOR_NT
				aClasFis[2],;			//11 - CST
				FT_CFOP,;				//12 - CFOP
				FT_ALIQIPI,;			//13 - ALIQUOTA
				"",;					//14 - COD_LST
				FT_VALCONT } ) )  //15 - VL_OPER
				
			Else
				aRegNF[nPos][3]  += (cAliasQry)->FT_BASEIPI
				aRegNF[nPos][6]  += (cAliasQry)->FT_VALIPI
				aRegNF[nPos][8]  += (cAliasQry)->FT_ISENIPI
				aRegNF[nPos][9]  += (cAliasQry)->FT_OUTRIPI
				aRegNF[nPos][15] += (cAliasQry)->FT_VALCONT
			EndIf
		Else
			(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;				//01 - REG
			"05",;				//02 - COD_TRIB
			FT_BASEIPI,;			//03 - BASE
			0,;					//04 - BASE_QUANT
			0,;					//05 - BASE_NT
			FT_VALIPI,;			//06 - VALOR
			0,;					//07 - VLR_TRIBUTAVEL
			FT_ISENIPI,;			//08 - VLR_ISENTO
			FT_OUTRIPI,;			//09 - VLR_OUTROS
			0,;					//10 - VALOR_NT
			aClasFis[2],;		//11 - CST
			FT_CFOP,;			//12 - CFOP
			FT_ALIQIPI,;			//13 - ALIQUOTA
			"",;					//14 - COD_LST
			FT_VALCONT } ) )  //15 - VL_OPER
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Movimento ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;	//01 - REG
		"05",;          	//02 - COD_TRIB
		aClasFis[2],;	//03 - CST
		"",;				//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASEIPI,;		//07 - BASE
		0,;  				//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		FT_ALIQIPI,;		//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALIPI,;		//12 - VALOR
		0,;  				//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		FT_ISENIPI,;		//15 - VLR_ISENTO
		FT_OUTRIPI,;		//16 - VLR_OUTROS
		0,;					//17 - VALOR_NT
		0,;					//18 - VL_BC_ICMS_UF
		0,;					//19 - VL_ICMS_UF
		"",;				//20 - COD_ANT
		"" }}} ))		//21 - MT_DES_ICMS			
	EndIf
	
EndIf

//ÚÄÄÄÄÄ¿
//³PIS  ³
//ÀÄÄÄÄÄÙ

//If (cAliasQry)->FT_ALIQPIS > 0
If (   cEntSai == "1" .And. ;
		(	(cAliasQry)->FT_BASEPIS > 0  .OR.  (cAliasQry)->FT_BASEPS3 > 0 ) .Or.;
	 	(	(cAliasQry)->FT_CSTPIS $ '70|71|72|74|98|99|');
	) .Or. ;
 	(	cEntSai == "2" .And. ;
 		( 	(cAliasQry)->FT_BASEPIS > 0  .OR.  (cAliasQry)->FT_BASEPS3 > 0 ) .OR.;
 		(	(cAliasQry)->FT_CSTPIS $ '01|07|08|09|49|');
 	)
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para buscar os valores de PIS da Nota Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAliasQry)->FT_VALPIS > 0 .Or. (cAliasQry)->FT_BASEPIS > 0 .Or. (cAliasQry)->FT_ALIQPIS > 0
		If ( (cAliasQry)->FT_PAUTPIS > 0 ) .Or. (cAliasQry)->B1_VLR_PIS > 0
			
			aBaseAlqUn	:=	VlrPauta( lCmpNRecFT, lCmpNRecB1, "PIS", cAliasQry, cAliasQry, lCmpNRecF4, .T. )
			nPisPauta 	:= 	Iif( Len(aBaseAlqUn) >0, aBaseAlqUn[1][1] , (cAliasQry)->FT_PAUTPIS)
			nQtdBPis  	:= 	Iif( Len(aBaseAlqUn) >0, aBaseAlqUn[1][2] , (cAliasQry)->FT_QUANT)
			nValPis	:=	(cAliasQry)->FT_VALPIS
		EndIf
	EndIf
	
	If !lMovECF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;									//01 - REG
		"06",;          								//02 - COD_TRIB
		aClasFis[3],;									//03 - CST
		"",;											//04 - MODBC
		0,;												//05 - MVA
		0,;												//06 - PERC_RED_BC
		FT_BASEPIS,;									//07 - BASE
		nQtdBPis,;										//08 - BASE_QUANT
		0,;												//09 - BASE_NT
		Iif(nPisPauta <= 0, FT_ALIQPIS, 0 ),;		//10 - ALIQUOTA
		nPisPauta,;									//11 - ALIQUOTA_QUANT
		Iif( FT_CSTPIS $ "07|08|71|74" .And. nPisPauta <= 0 , 0 , FT_VALPIS ),;	//12 - VALOR
		nValPis,;										//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;											//14 - COD_ENQ
		Iif( FT_CSTPIS $ "07|71", FT_VALPIS, 0 ),;//15 - VLR_ISENTO
		0,;												//16 - VLR_OUTROS
		Iif( FT_CSTPIS $ "08|74", FT_VALPIS, 0 ),;//17 - VALOR_NT
		0,;												//18 - VL_BC_ICMS_UF
		0,;												//19 - VL_ICMS_UF
		"",;											//20 - COD_ANT
		"" }}} ))										//21 - MT_DES_ICMS
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( aRegNF )
			If ( nPos := aScan( aRegNF, { |aX| aX[02] == "06" .And. aX[11] == aClasFis[3] .And.;
					aX[12] == (cAliasQry)->FT_CFOP .And.;
					aX[13] == Iif( nPisPauta > 0, nPisPauta, (cAliasQry)->FT_ALIQPIS ) } ) ) == 0
				
				(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;						//01 - REG
				"06",;					//02 - COD_TRIB
				FT_BASEPIS,;				//03 - BASE
				nQtdBPis,;				//04 - BASE_QUANT
				0,;						//05 - BASE_NT
				Iif( FT_CSTPIS $ "07|08|71|74" .And. nPisPauta <= 0 , 0 , FT_VALPIS ),;//06 - VALOR
				Iif( nValPis > 0, nValPis, 0 ),;					//07 - VLR_TRIBUTAVEL
				Iif( FT_CSTPIS $ "07|71", FT_VALPIS, 0 ),;		//08 - VLR_ISENTO
				0,;												//09 - VLR_OUTROS
				Iif( FT_CSTPIS $ "08|74", FT_VALPIS, 0 ),;		//10 - VALOR_NT
				aClasFis[3],;										//11 - CST
				FT_CFOP,;											//12 - CFOP
				Iif( nPisPauta > 0, nPisPauta, FT_ALIQPIS ),;	//13 - ALIQUOTA
				"",;												//14 - COD_LST
				FT_VALCONT } ) ) 									//15 - VL_OPER
			Else
				aRegNF[nPos][3]  += (cAliasQry)->FT_BASEPIS
				aRegNF[nPos][4]  += nQtdBPis
				aRegNF[nPos][6]  += Iif( (cAliasQry)->FT_CSTPIS $ "07|08|71|74" .And. Empty( nPisPauta ) , 0 , (cAliasQry)->FT_VALPIS )
				aRegNF[nPos][7]  += Iif( !Empty( nPisPauta ), nValPis, 0 )
				aRegNF[nPos][8]  += Iif( (cAliasQry)->FT_CSTPIS $ "07|71", (cAliasQry)->FT_VALPIS, 0 )
				aRegNF[nPos][10] += Iif( (cAliasQry)->FT_CSTPIS $ "08|74", (cAliasQry)->FT_VALPIS, 0 )
				aRegNF[nPos][15] += (cAliasQry)->FT_VALCONT
			EndIf
		Else
			(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;					//01 - REG
			"06",;					//02 - COD_TRIB
			FT_BASEPIS,;				//03 - BASE
			nQtdBPis,;				//04 - BASE_QUANT
			0,;						//05 - BASE_NT
			Iif( FT_CSTPIS $ "07|08|71|74" .And. nPisPauta <= 0 , 0 , FT_VALPIS ),;	//06 - VALOR
			Iif( nValPis > 0, nValPis, 0 ),;												//07 - VLR_TRIBUTAVEL
			Iif( FT_CSTPIS $ "07|71", FT_VALPIS, 0 ),;									//08 - VLR_ISENTO
			0,;																				//09 - VLR_OUTROS
			Iif( FT_CSTPIS $ "08|74", FT_VALPIS, 0 ),;									//10 - VALOR_NT
			aClasFis[3],;																	//11 - CST
			FT_CFOP,;																		//12 - CFOP
			Iif( nPisPauta > 0, nPisPauta, FT_ALIQPIS ),;								//13 - ALIQUOTA
			"",;																			//14 - COD_LST
			FT_VALCONT } ) )  															//15 - VL_OPER
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Movimento ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;										//01 - REG
		"06",;          										//02 - COD_TRIB
		aClasFis[3],;										//03 - CST
		"",;													//04 - MODBC
		0,;													//05 - MVA
		0,;													//06 - PERC_RED_BC
		FT_BASEPIS,;											//07 - BASE
		nQtdBPis,;											//08 - BASE_QUANT
		0,;													//09 - BASE_NT
		Iif(nPisPauta <= 0, FT_ALIQPIS, 0 ),;				//10 - ALIQUOTA
		nPisPauta,;											//11 - ALIQUOTA_QUANT
		Iif( FT_CSTPIS $ "07|08|71|74" .And. nPisPauta <= 0 , 0 , FT_VALPIS ),;	//12 - VALOR
		nValPis,;											//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;													//14 - COD_ENQ
		Iif( FT_CSTPIS $ "07|71", FT_VALPIS, 0 ),;		//15 - VLR_ISENTO
		0,;													//16 - VLR_OUTROS
		Iif( FT_CSTPIS $ "08|74", FT_VALPIS, 0 ),;	//17 - VALOR_NT
		0,;												//18 - VL_BC_ICMS_UF
		0,;												//19 - VL_ICMS_UF
		"",;											//20 - COD_ANT
		"" }}} ))										//21 - MT_DES_ICMS			
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄ¿
//³COFINS ³
//ÀÄÄÄÄÄÄÄÙ
//	If (cAliasQry)->FT_ALIQCOF > 0
If (   cEntSai == "1" .And. ;
		(	(cAliasQry)->FT_BASECOF > 0  .OR.  (cAliasQry)->FT_BASECF3 > 0 ) .Or.;
	 	(	(cAliasQry)->FT_CSTCOF $ '70|71|72|74|98|99|');		 		
	) .Or. ;
 	(	cEntSai == "2" .And. ;
 		( 	(cAliasQry)->FT_BASECOF > 0  .OR.  (cAliasQry)->FT_BASECF3 > 0 ) .OR.;
 		(	(cAliasQry)->FT_CSTCOF $ '01|07|08|09|49|');
 	)		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para buscar os valores de COFINS da Nota Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAliasQry)->FT_VALCOF > 0 .Or. (cAliasQry)->FT_BASECOF > 0 .OR. (cAliasQry)->FT_ALIQCOF >0
		If ( (cAliasQry)->FT_PAUTCOF > 0) .OR. (cAliasQry)->B1_VLR_COF > 0
			aBaseAlqUn	:=	VlrPauta( lCmpNRecFT, lCmpNRecB1, "COF", cAliasQry, cAliasQry, lCmpNRecF4, .T. )
			nCofPauta 	:= 	Iif( Len(aBaseAlqUn) >0, aBaseAlqUn[1][1] , (cAliasQry)->FT_PAUTCOF)
			nQtdBCof  	:= 	Iif( Len(aBaseAlqUn) >0, aBaseAlqUn[1][2] , (cAliasQry)->FT_QUANT)
			nValCof		:=	(cAliasQry)->FT_VALCOF
		EndIf
	EndIf
	
	If !lMovECF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;										//01 - REG
		"07",;													//02 - COD_TRIB
		aClasFis[4],;										//03 - CST
		"",;													//04 - MODBC
		0,;													//05 - MVA
		0,;													//06 - PERC_RED_BC
		FT_BASECOF,;											//07 - BASE
		nQtdBCof,;	  										//08 - BASE_QUANT
		0,;													//09 - BASE_NT
		Iif( nCofPauta <= 0, FT_ALIQCOF, 0 ),;  			//10 - ALIQUOTA
		nCofPauta,;											//11 - ALIQUOTA_QUANT
		Iif( FT_CSTCOF $ "07|08|71|74" .And. nCofPauta == 0 , 0 , FT_VALCOF ),;	//12 - VALOR
		nValCof,;						 					//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;							   						//14 - COD_ENQ
		Iif( FT_CSTCOF $ "07|71", FT_VALCOF, 0 ),;  		//15 - VLR_ISENTO
		0,; 													//16 - VLR_OUTROS
		Iif( FT_CSTCOF $ "08|74", FT_VALCOF, 0 ),;		//17 - VALOR_NT
		0,;													//18 - VL_BC_ICMS_UF
		0,;													//19 - VL_ICMS_UF
		"",;												//20 - COD_ANT
		"" }}} ))											//21 - MT_DES_ICMS			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( aRegNF )
			If ( nPos := aScan( aRegNF, { |aX| aX[02] == "07" .And. aX[11] == aClasFis[4] .And.;
					aX[12] ==  (cAliasQry)->FT_CFOP .And.;
					aX[13] == Iif( nCofPauta > 0, nCofPauta, (cAliasQry)->FT_ALIQCOF ) } ) ) == 0
				
				(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;						//01 - REG
				"07",;					//02 - COD_TRIB
				FT_BASECOF,;				//03 - BASE
				nQtdBCof,;				//04 - BASE_QUANT
				0,;						//05 - BASE_NT
				Iif( FT_CSTCOF $ "07|08|71|74" .And. nCofPauta == 0 , 0 , FT_VALCOF ),;//06 - VALOR
				Iif( nValCof > 0, nValCof, 0 ),;				//07 - VLR_TRIBUTAVEL
				Iif( FT_CSTCOF $ "07|71", FT_VALCOF, 0 ),;	//08 - VLR_ISENTO
				0,;											//09 - VLR_OUTROS
				Iif( FT_CSTCOF $ "08|74", FT_VALCOF, 0 ),;	//10 - VALOR_NT
				aClasFis[4],;									//11 - CST
				FT_CFOP,;										//12 - CFOP
				Iif( nCofPauta > 0, nCofPauta, FT_ALIQCOF ),;	//13 - ALIQUOTA
				"",;												//14 - COD_LST
				FT_VALCONT } ) )  								//15 - VL_OPER
				
				
			Else
				aRegNF[nPos][3]  += (cAliasQry)->FT_BASECOF
				aRegNF[nPos][4]  += nQtdBCof
				aRegNF[nPos][6]  += Iif( (cAliasQry)->FT_CSTCOF $ "07|08|71|74" .And. nCofPauta == 0 , 0 , (cAliasQry)->FT_VALCOF )
				aRegNF[nPos][7]  += Iif( nValCof > 0, nValCof, 0 )
				aRegNF[nPos][8]  += Iif( (cAliasQry)->FT_CSTCOF $ "07|71", (cAliasQry)->FT_VALCOF, 0 )
				aRegNF[nPos][10] += Iif( (cAliasQry)->FT_CSTCOF $ "08|74", (cAliasQry)->FT_VALCOF, 0 )
				aRegNF[nPos][15] += (cAliasQry)->FT_VALCONT
			EndIf
		Else
			(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;					//01 - REG
			"07",;					//02 - COD_TRIB
			FT_BASECOF,;				//03 - BASE
			nQtdBCof,;				//04 - BASE_QUANT
			0,;						//05 - BASE_NT
			Iif( FT_CSTCOF $ "07|08|71|74" .And. nCofPauta == 0 , 0 , FT_VALCOF ),;	//06 - VALOR
			Iif( nValCof > 0, nValCof, 0 ),;												//07 - VLR_TRIBUTAVEL
			Iif( FT_CSTCOF $ "07|71", FT_VALCOF, 0 ),;									//08 - VLR_ISENTO
			0,;																				//09 - VLR_OUTROS
			Iif( FT_CSTCOF $ "08|74", FT_VALCOF, 0 ),;									//10 - VALOR_NT
			aClasFis[4],;																	//11 - CST
			FT_CFOP,;																		//12 - CFOP
			Iif( nCofPauta > 0, nCofPauta, FT_ALIQCOF ),;								//13 - ALIQUOTA
			"",;																			//14 - COD_LST
			FT_VALCONT } ) )  															//15 - VL_OPER
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Movimento ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;										//01 - REG
		"07",;													//02 - COD_TRIB
		aClasFis[4],;										//03 - CST
		"",;													//04 - MODBC
		0,;													//05 - MVA
		0,;													//06 - PERC_RED_BC
		FT_BASECOF,;											//07 - BASE
		nQtdBCof,;	  										//08 - BASE_QUANT
		0,;													//09 - BASE_NT
		Iif( nCofPauta <= 0, FT_ALIQCOF, 0 ),;  			//10 - ALIQUOTA
		nCofPauta,;											//11 - ALIQUOTA_QUANT
		Iif( FT_CSTCOF $ "07|08|71|74" .And. nCofPauta == 0 , 0 , FT_VALCOF ),;	//12 - VALOR
		nValCof,;						 					//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;							   						//14 - COD_ENQ
		Iif( FT_CSTCOF $ "07|71", FT_VALCOF, 0 ),;  		//15 - VLR_ISENTO
		0,; 													//16 - VLR_OUTROS
		Iif( FT_CSTCOF $ "08|74", FT_VALCOF, 0 ),; 	//17 - VALOR_NT
		0,;												//18 - VL_BC_ICMS_UF
		0,;												//19 - VL_ICMS_UF
		"",;											//20 - COD_ANT
		"" }}} ))										//21 - MT_DES_ICMS		
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄ¿
//³PIS ST ³
//ÀÄÄÄÄÄÄÄÙ
If (cAliasQry)->FT_ALIQPS3 > 0
	
	If !lMovECF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;	//01 - REG
		"08",;				//02 - COD_TRIB
		"",;			    //03 - CST
		"",;				//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASEPS3,;		//07 - BASE
		0,;  				//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		FT_ALIQPS3,;		//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALPS3,;		//12 - VALOR
		0,;  	   			//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		0,;				//15 - VLR_ISENTO
		0,;				//16 - VLR_OUTROS
		0,;				//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"" }}} ))		//21 - MT_DES_ICMS			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( aRegNF )
			If ( nPos := aScan( aRegNF, { |aX| aX[02] == "08" .And. aX[12] == (cAliasQry)->FT_CFOP .And.;
					aX[13] == (cAliasQry)->FT_ALIQPS3 } ) ) == 0
				
				(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;				//01 - REG
				"08",;			//02 - COD_TRIB
				FT_BASEPS3,;		//03 - BASE
				0,;				//04 - BASE_QUANT
				0,;				//05 - BASE_NT
				FT_VALPS3,;		//06 - VALOR
				0,;				//07 - VLR_TRIBUTAVEL
				0,;				//08 - VLR_ISENTO
				0,;				//09 - VLR_OUTROS
				0,;				//10 - VALOR_NT
				"",;				//11 - CST
				FT_CFOP,;			//12 - CFOP
				FT_ALIQPS3,;		//13 - ALIQUOTA
				"",;				//14 - COD_LST
				FT_VALCONT } ) )  //15 - VL_OPER
			Else
				aRegNF[nPos][3]  += (cAliasQry)->FT_BASEPS3
				aRegNF[nPos][6]  += (cAliasQry)->FT_VALPS3
				aRegNF[nPos][15] += (cAliasQry)->FT_VALCONT
			EndIf
		Else
			(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;			//01 - REG
			"08",;			//02 - COD_TRIB
			FT_BASEPS3,;		//03 - BASE
			0,;				//04 - BASE_QUANT
			0,;				//05 - BASE_NT
			FT_VALPS3,;		//06 - VALOR
			0,;				//07 - VLR_TRIBUTAVEL
			0,;				//08 - VLR_ISENTO
			0,;				//09 - VLR_OUTROS
			0,;				//10 - VALOR_NT
			"",;				//11 - CST
			FT_CFOP,;		//12 - CFOP
			FT_ALIQPS3,;		//13 - ALIQUOTA
			"",;				//14 - COD_LST
			FT_VALCONT } ) )  //15 - VL_OPER
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Movimento ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;	//01 - REG
		"08",;				//02 - COD_TRIB
		"",;			    //03 - CST
		"",;				//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASEPS3,;		//07 - BASE
		0,;  				//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		FT_ALIQPS3,;		//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALPS3,;		//12 - VALOR
		0,;  	   			//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		0,;				//15 - VLR_ISENTO
		0,;				//16 - VLR_OUTROS
		0,;				//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"" }}} ))		//21 - MT_DES_ICMS			
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³COFINS ST ³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
If (cAliasQry)->FT_ALIQCF3 > 0
	
	If !lMovECF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;	//01 - REG
		"09",;         	//02 - COD_TRIB
		"",;			//03 - CST
		"",;			//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASECF3,;	//07 - BASE
		0,;  			//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		FT_ALIQCF3,;	//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALCF3,;	//12 - VALOR
		0,;				//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;			//14 - COD_ENQ
		0,;				//15 - VLR_ISENTO
		0,;				//16 - VLR_OUTROS
		0,;				//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"" }}} ))		//21 - MT_DES_ICMS			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( aRegNF )
			If ( nPos := aScan( aRegNF, { |aX| aX[02] == "09" .And. aX[12] == (cAliasQry)->FT_CFOP .And.;
					aX[13] == (cAliasQry)->FT_ALIQCF3 } ) ) == 0
				
				(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;				//01 - REG
				"09",;			//02 - COD_TRIB
				FT_BASECF3,;		//03 - BASE
				0,;				//04 - BASE_QUANT
				0,;				//05 - BASE_NT
				FT_VALCF3,;		//06 - VALOR
				0,;				//07 - VLR_TRIBUTAVEL
				0,;				//08 - VLR_ISENTO
				0,;				//09 - VLR_OUTROS
				0,;				//10 - VALOR_NT
				"",;				//11 - CST
				FT_CFOP,;			//12 - CFOP
				FT_ALIQCF3,;		//13 - ALIQUOTA
				"",;				//14 - COD_LST
				FT_VALCONT } ) )  //15 - VL_OPER
				
			Else
				aRegNF[nPos][3]  += (cAliasQry)->FT_BASECF3
				aRegNF[nPos][6]  += (cAliasQry)->FT_VALCF3
				aRegNF[nPos][15] += (cAliasQry)->FT_VALCONT
			EndIf
		Else
			(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;			//01 - REG
			"09",;			//02 - COD_TRIB
			FT_BASECF3,;		//03 - BASE
			0,;				//04 - BASE_QUANT
			0,;				//05 - BASE_NT
			FT_VALCF3,;		//06 - VALOR
			0,;				//07 - VLR_TRIBUTAVEL
			0,;				//08 - VLR_ISENTO
			0,;				//09 - VLR_OUTROS
			0,;				//10 - VALOR_NT
			"",;				//11 - CST
			FT_CFOP,;		//12 - CFOP
			FT_ALIQCF3,;		//13 - ALIQUOTA
			"",;				//14 - COD_LST
			FT_VALCONT } ) )  //15 - VL_OPER
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Movimento ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;	//01 - REG
		"09",;          	//02 - COD_TRIB
		"",;				//03 - CST
		"",;				//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASECF3,;		//07 - BASE
		0,;  				//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		FT_ALIQCF3,;		//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALCF3,;		//12 - VALOR
		0,;				//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		0,;				//15 - VLR_ISENTO
		0,;				//16 - VLR_OUTROS
		0,;				//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"" }}} ))		//21 - MT_DES_ICMS			
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imposto de Renda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cAliasQry)->FT_BASEIRR > 0
	
	If !lMovECF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;	//01 - REG
		"12",;          	//02 - COD_TRIB
		"",;				//03 - CST
		"",;				//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASEIRR,;		//07 - BASE
		0,;  				//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		0,;				//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALIRR,;		//12 - VALOR
		0,;				//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		0,;				//15 - VLR_ISENTO
		0,;				//16 - VLR_OUTROS
		0,;				//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"" }}} ))		//21 - MT_DES_ICMS		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( aRegNF )
			If ( nPos := aScan( aRegNF, { |aX| aX[02] == "12" .And. aX[12] == (cAliasQry)->FT_CFOP } ) ) == 0
				
				(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;					//01 - REG
				"12",;				//02 - COD_TRIB
				FT_BASEIRR,;			//03 - BASE
				0,;					//04 - BASE_QUANT
				0,;					//05 - BASE_NT
				FT_VALIRR,;			//06 - VALOR
				0,;					//07 - VLR_TRIBUTAVEL
				0,;					//08 - VLR_ISENTO
				0,;					//09 - VLR_OUTROS
				0,;					//10 - VALOR_NT
				"",;					//11 - CST
				FT_CFOP,;				//12 - CFOP
				0,;					//13 - ALIQUOTA
				"",;					//14 - COD_LST
				FT_VALCONT } ) )  //15 - VL_OPER
			Else
				aRegNF[nPos][3]  += (cAliasQry)->FT_BASEIRR
				aRegNF[nPos][6]  += (cAliasQry)->FT_VALIRR
				aRegNF[nPos][15] += (cAliasQry)->FT_VALCONT
			EndIf
		Else
			(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;				//01 - REG
			"12",;				//02 - COD_TRIB
			FT_BASEIRR,;			//03 - BASE
			0,;					//04 - BASE_QUANT
			0,;					//05 - BASE_NT
			FT_VALIRR,;			//06 - VALOR
			0,;					//07 - VLR_TRIBUTAVEL
			0,;					//08 - VLR_ISENTO
			0,;					//09 - VLR_OUTROS
			0,;					//10 - VALOR_NT
			"",;					//11 - CST
			FT_CFOP,;			//12 - CFOP
			0,;					//13 - ALIQUOTA
			"",;					//14 - COD_LST
			FT_VALCONT } ) )  //15 - VL_OPER
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Movimento ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;	//01 - REG
		"12",;          	//02 - COD_TRIB
		"",;				//03 - CST
		"",;				//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASEIRR,;		//07 - BASE
		0,;  				//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		0,;				//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALIRR,;		//12 - VALOR
		0,;				//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		0,;				//15 - VLR_ISENTO
		0,;				//16 - VLR_OUTROS
		0,;				//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"" }}} ))		//21 - MT_DES_ICMS			
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Previdencia Privada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cAliasQry)->FT_BASEINS > 0
	
	If !lMovECF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;	//01 - REG
		"13",;        		//02 - COD_TRIB
		"",;				//03 - CST
		"",;				//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASEINS,;		//07 - BASE
		0,;				//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		0,;				//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALINS,;		//12 - VALOR
		0,;				//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		0,;				//15 - VLR_ISENTO
		0,;				//16 - VLR_OUTROS
		0,;				//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"" }}} ))		//21 - MT_DES_ICMS		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Documento Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( aRegNF )
			If ( nPos := aScan( aRegNF, { |aX| aX[02] == "13" .And. aX[12] == (cAliasQry)->FT_CFOP } ) ) == 0
				
				(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;					//01 - REG
				"13",;				//02 - COD_TRIB
				FT_BASEINS,;			//03 - BASE
				0,;					//04 - BASE_QUANT
				0,;					//05 - BASE_NT
				FT_VALINS,;			//06 - VALOR
				0,;					//07 - VLR_TRIBUTAVEL
				0,;					//08 - VLR_ISENTO
				0,;					//09 - VLR_OUTROS
				0,;					//10 - VALOR_NT
				"",;					//11 - CST
				FT_CFOP,;				//12 - CFOP
				0,;					//13 - ALIQUOTA
				"",;					//14 - COD_LST
				FT_VALCONT } ) )  //15 - VL_OPER
				
			Else
				aRegNF[nPos][3]  += (cAliasQry)->FT_BASEINS
				aRegNF[nPos][6]  += (cAliasQry)->FT_VALINS
				aRegNF[nPos][15] += (cAliasQry)->FT_VALCONT
			EndIf
		Else
			(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;				//01 - REG
			"13",;				//02 - COD_TRIB
			FT_BASEINS,;			//03 - BASE
			0,;					//04 - BASE_QUANT
			0,;					//05 - BASE_NT
			FT_VALINS,;			//06 - VALOR
			0,;					//07 - VLR_TRIBUTAVEL
			0,;					//08 - VLR_ISENTO
			0,;					//09 - VLR_OUTROS
			0,;					//10 - VALOR_NT
			"",;					//11 - CST
			FT_CFOP,;			//12 - CFOP
			0,;					//13 - ALIQUOTA
			"",;					//14 - COD_LST
			FT_VALCONT } ) )  //15 - VL_OPER
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Item do Movimento ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;	//01 - REG
		"13",;        //02 - COD_TRIB
		"",;			//03 - CST
		"",;			//04 - MODBC
		0,;				//05 - MVA
		0,;				//06 - PERC_RED_BC
		FT_BASEINS,;	//07 - BASE
		0,;				//08 - BASE_QUANT
		0,;				//09 - BASE_NT
		0,;				//10 - ALIQUOTA
		0,;				//11 - ALIQUOTA_QUANT
		FT_VALINS,;	//12 - VALOR
		0,;				//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;			//14 - COD_ENQ
		0,;				//15 - VLR_ISENTO
		0,;				//16 - VLR_OUTROS
		0,;				//17 - VALOR_NT
		0,;				//18 - VL_BC_ICMS_UF
		0,;				//19 - VL_ICMS_UF
		"",;			//20 - COD_ANT
		"" }}} ))		//21 - MT_DES_ICMS		
	EndIf
	
EndIf

//|----------------------|
//|Antecipação de ICMS/ST|
//|----------------------|
if cEntSai == "1" .and. ( (cAliasQry)->F4_ANTICMS == "1" .and. (cAliasQry)->D1_VALANTI > 0 .and.;
                          (cAliasQry)->F4_SITTRIB $ "10/30/60/70" )

	if !lMovECF
	
		//------------------------
		//Item do Documento Fiscal
		//------------------------
		(cAliasQry)->( Aadd( aRegItem,	{ Len( aRegPai ), { {   cRegItem,;	//01 - REG
		"17",;       		//02 - COD_TRIB
		F4_SITTRIB,;  	//03 - CST
		"",;				//04 - MODBC
		0,;					//05 - MVA
		0,;					//06 - PERC_RED_BC
		FT_BASEICM,;		//07 - BASE
		0,;					//08 - BASE_QUANT
		0,;					//09 - BASE_NT
		FT_ALIQICM,;		//10 - ALIQUOTA
		0,;					//11 - ALIQUOTA_QUANT
		D1_VALANTI,;		//12 - VALOR
		0,;					//13 - VALOR_TRIBUTAVEL_PAUTA
		"",;				//14 - COD_ENQ
		FT_ISENICM,;		//15 - VLR_ISENTO
		FT_OUTRICM,;		//16 - VLR_OUTROS
		0,;					//17 - VALOR_NT
		0,;					//18 - VL_BC_ICMS_UF
		0,;					//19 - VL_ICMS_UF
		"",;				//20 - COD_ANT
		"" }}} ))			//21 - MT_DES_ICMS		
		
		//------------------
		//Documento Fiscal
		//------------------
		If !Empty( aRegNF )
			If ( nPos := aScan( aRegNF, { |aX| aX[02] == "17" .And. aX[12] == (cAliasQry)->FT_CFOP } ) ) == 0
				
				(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;					//01 - REG
				"17",;				//02 - COD_TRIB
				FT_BASEICM,;		//03 - BASE
				0,;					//04 - BASE_QUANT
				0,;					//05 - BASE_NT
				D1_VALANTI,;		//06 - VALOR
				0,;					//07 - VLR_TRIBUTAVEL
				FT_ISENICM,;		//08 - VLR_ISENTO
				FT_OUTRICM,;		//09 - VLR_OUTROS
				0,;					//10 - VALOR_NT
				F4_SITTRIB,;		//11 - CST
				FT_CFOP,;			//12 - CFOP
				FT_ALIQICM,;		//13 - ALIQUOTA
				"",;				//14 - COD_LST
				FT_VALCONT } ) )  //15 - VL_OPER
				
			Else
				aRegNF[nPos][3]  += (cAliasQry)->FT_BASEICM
				aRegNF[nPos][6]  += (cAliasQry)->D1_VALANTI
				aRegNF[nPos][15] += (cAliasQry)->FT_VALCONT
			EndIf
		Else
			(cAliasQry)->( Aadd( aRegNF,	{ cRegNF,;				//01 - REG
			"17",;				//02 - COD_TRIB
			FT_BASEICM,;		//03 - BASE
			0,;					//04 - BASE_QUANT
			0,;					//05 - BASE_NT
			D1_VALANTI,;		//06 - VALOR
			0,;					//07 - VLR_TRIBUTAVEL
			FT_ISENICM,;		//08 - VLR_ISENTO
			FT_OUTRICM,;		//09 - VLR_OUTROS
			0,;					//10 - VALOR_NT
			F4_SITTRIB,;		//11 - CST
			FT_CFOP,;			//12 - CFOP
			FT_ALIQICM,;		//13 - ALIQUOTA
			"",;				//14 - COD_LST
			FT_VALCONT } ) )  //15 - VL_OPER
		EndIf
	
	endif

endif

Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} FIcmSemCred
Função responsável por buscar o valor de ICMS sem aproveitamento de crédito

@Param cAliasQry -> Query Principal
		aParSX6   -> Array com os parâmetros SX6
		_cEntSai  -> Identificador do tipo de operação

@Return ( Nil )

@author Rodrigo Aguilar
@since  29/11/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function FIcmSemCred( cAliasQry, aParSX6, _cEntSai )

local cMVDAPIC04 := '' 
local nValSCred  := 0 

default aParSX6  := {}
default _cEntSai := ''

cMVDAPIC04 := iif( len(aParSX6) > 0, aParSX6[ 42 ], '' )

//------------------------------------------------------------------
//Somente deve buscar o valor sem crédito para documentos de entrada
//------------------------------------------------------------------
if _cEntSai == 'E'

	if AllTrim( SubStr( (cAliasQry)->D1_CLASFIS, 2, 2) ) == '90'
	
		If ( "S" $ (cAliasQry)->F4_ICM .and. "N" $ (cAliasQry)->F4_CREDICM )
		
	  		If ( AllTrim( (cAliasQry)->D1_CF) $ cMVDAPIC04 ) .Or.;
	  		   ( AllTrim( (cAliasQry)->D1_CF ) $ "1253/1901/1551/1556/2253/2551/2556/1406/2406/1301/1302/1303/1304/1305/1306/1949/2301/2302/2303/2304/2305/2306/2949" )
	      		
	      		//---------------------------------------------------
	      		//Sem aproveitamento do credito coluna outras/isentas
	      		//---------------------------------------------------
				If  (cAliasQry)->F4_LFICM == 'O' .or. (cAliasQry)->F4_LFICM == 'I'
					
					//---------------------------------
					//Busco o valor de ICMS sem crédito
					//---------------------------------
					nValSCred := (cAliasQry)->FT_OBSICM
				
				//-----------------------------										
				//Sem aproveitamento do credito
				//-----------------------------
				Else
				
					//---------------------------------
					//Busco o valor de ICMS sem crédito
					//---------------------------------					
					nValSCred := (cAliasQry)->FT_VALICM
					
				Endif
				
			ElseIf "S" $ (cAliasQry)->F4_CONSUMO .and.; 
						   AllTrim( (cAliasQry)->D1_CF ) $ "1251/1252/1253/1254/1255/1256/1257/1407/1556/1557/1653/2407/2556/2557/2653/3556/3653"  	            	 				
			
					//---------------------------------
					//Busco o valor de ICMS sem crédito
					//---------------------------------
					nValSCred := (cAliasQry)->FT_OBSICM
					
			EndIf
		Else
	  		if ( AllTrim( (cAliasQry)->D1_CF ) $ cMVDAPIC04 )
	  	   		
	  	   		if (cAliasQry)->FT_VALANTI <> 0

					//---------------------------------
					//Busco o valor de ICMS sem crédito
					//---------------------------------
					nValSCred := (cAliasQry)->FT_OUTRICM
				
				else
				
					//---------------------------------
					//Busco o valor de ICMS sem crédito
					//---------------------------------
					nValSCred := (cAliasQry)->( FT_OUTRICM  + FT_ICMSRET )					
											  	   		
	  	   		endif
	  	   		
	  	   		if ( AllTrim( (cAliasQry)->D1_CF ) $ "1101/1102/1111/1113/1116/1117/1118/1120/1121/1122/1124/1125/1126/1128/1401/1403/1501/1651/1652/1201/1202/1203/1204/1205/1206/1207/1208/1209/1410/1411/1503/1504/1660/1661/1662" ) .or.;
                 ( AllTrim( (cAliasQry)->D1_CF ) $ "1653" .And. ( (cAliasQry)->F4_CREDICM <> "N" .Or.;
	             		(cAliasQry)->F4_CONSUMO <> "S" ) ) .or.;
	             ( AllTrim( (cAliasQry)->D1_CF) $ "1414/1415/1451/1452/1901/1902/1903/1904/1905/1906/1907/1908/1909/1910/1911/1912/1913/1914/1915/1916/1917/1918/1919/1920/1921/1922/1923/1924/1925/1926/1933/1663/1664/1949" .And.;
	             		(cAliasQry)->F4_LFICM <> "N" ) .And.;
	             (cAliasQry)->FT_CREDST $ "1/4"
	  	   		
	  	   			nValSCred += SFT->FT_ICMSRET
	  	   		endif
	  	   			  	   
	       Endif    
		EndIf						
	endif
endif

Return ( nValSCred )
