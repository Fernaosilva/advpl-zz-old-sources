#Include 'Protheus.ch'

#DEFINE	DF_SX3_CPO			1
#DEFINE	DF_SX3_CONTEUDO		2

//------------------------------------------------------------------------------
/*/{Protheus.doc} RUP_TEC()
Funções de compatibilização e/ou conversão de dados para as tabelas do sistema.
@sample		RUP_TEC("12", "2", "003", "005", "BRA")
@param		cVersion	- Versão do Protheus 
@param		cMode		- Modo de execução	- "1" = Por grupo de empresas / "2" =Por grupo de empresas + filial (filial completa)
@param		cRelStart	- Release de partida	- (Este seria o Release no qual o cliente está)
@param		cRelFinish	- Release de chegada	- (Este seria o Release ao final da atualização)
@param		cLocaliz	- Localização (país)	- Ex. "BRA"
@return		Nil
@author		Alexandre da Costa
@since		24/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function RUP_TEC(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)

Local aArea		:=	GetArea()
Local aAreaSX3	:=	SX3->(GetArea())
Local aAreaSIX  :=  SIX->(GetArea())
Local aAreaSX1  :=  SX1->(GetArea())
Local aSX3Ordem	:=	{}	//---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_ORDEM do dicionário SX3 conforme o padrão do AtuSX.
Local aSX3Tam		:=	{}	//---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_TAMANHO do dicionário SX3 conforme o padrão do AtuSX.
Local aSX3GrpSXG	:=	{}	//---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_GRPSXG do dicionário SX3 conforme o padrão do AtuSX.
Local aSX3Valid		:=	{}	//---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_VALID do dicionário SX3 conforme o padrão do AtuSX.
Local aSX3Browse	:=	{}	//---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_BROWSE do dicionário SX3 conforme o padrão do AtuSX.
Local aSX3Delete	:=	{}	//---	Array que irá conter a relação dos campos que devem ser excluídos do dicionário SX3
Local aSX3When		:=  {}	//---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_WHEN do dicionário SX3 conforme o padrão do AtuSX.
Local aSX3Titulo 	:=  {}	//---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_TITULO do dicionário SX3 conforme o padrão do AtuSX.
Local aSX3Init		:=  {}	//---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_INIT do dicionário SX3 conforme o padrão do AtuSX.
Local aSX3F3		:= {}
Local aSX3Context	:= {}
Local aSX3IniBrw	:= {}
Local aSX3Visual	:= {}
Local nInd1		:=	0
Local aAtuTab 	:=	{}
Local nTamX3CPO	:= Len(SX3->X3_CAMPO)
Local nTamCodTec 	:=	0
Local cTmpQry	:= ""
Local nTamNvlEmp := Len( FWSM0Layout(cEmpAnt,1) )
Local nTamNvlUni := Len( FWSM0Layout(cEmpAnt,2) )
Local nTamNvlFil := Len( FWSM0Layout(cEmpAnt,3) )
Local nTamFilTot := ( nTamNvlEmp + nTamNvlUni + nTamNvlFil )
Local nTamFilSB1 := If( FWModeAccess("SB1",3) == "E", nTamFilTot, If( FWModeAccess("SB1",2) == "E", nTamNvlEmp + nTamNvlUni, If( FWModeAccess("SB1",1) == "E", nTamNvlEmp, 0 ) ) )
Local nTamFilTEW := If( FWModeAccess("TEW",3) == "E", nTamFilTot, If( FWModeAccess("TEW",2) == "E", nTamNvlEmp + nTamNvlUni, If( FWModeAccess("TEW",1) == "E", nTamNvlEmp, 0 ) ) )
Local nTamFilAA3 := If( FWModeAccess("AA3",3) == "E", nTamFilTot, If( FWModeAccess("AA3",2) == "E", nTamNvlEmp + nTamNvlUni, If( FWModeAccess("AA3",1) == "E", nTamNvlEmp, 0 ) ) )
Local aDelSX9 	 := {}
Local cTmpContent 	:= ""


If	cRelStart >= "006" .And. cRelFinish <= "007"	//---	Atualizações vigentes para os Releases 006 e 007

	aAdd(aSX3GrpSXG,{"AA1_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"AA2_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"AA3_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"AAT_VISTOR","116"})
	aAdd(aSX3GrpSXG,{"AAY_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"AAZ_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"AB9_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"ABB_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"ABF_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"ABJ_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"ABK_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"ABR_CODSUB","116"})
	aAdd(aSX3GrpSXG,{"ABU_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"ADE_TECNIC","116"})
	aAdd(aSX3GrpSXG,{"TE5_ATEND", "116"})
	aAdd(aSX3GrpSXG,{"TEU_CDRESP","116"})
	aAdd(aSX3GrpSXG,{"TFN_CODIGO","116"})
	aAdd(aSX3GrpSXG,{"TFQ_CDRESP","116"})
	aAdd(aSX3GrpSXG,{"TFQ_RESTRA","116"})
	aAdd(aSX3GrpSXG,{"TFR_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"TGY_ATEND", "116"})
	aAdd(aSX3GrpSXG,{"TGZ_ATEND", "116"})
	aAdd(aSX3GrpSXG,{"TIT_CODRES","116"})
	aAdd(aSX3GrpSXG,{"TIT_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"TIW_CODRES","116"})
	aAdd(aSX3GrpSXG,{"TIW_CODTEC","116"})

EndIf

If	cRelStart >= "007" .And. cRelFinish <= "008"	//---	Atualizações que envolvem a release 12.1.7 e 12.1.8

	aAdd(aSX3Ordem,{"TW1_CODTW0","03"})
	aAdd(aSX3Ordem,{"TW1_CODTFF","04"})
	aAdd(aSX3Ordem,{"TW1_CODTGX","05"})
	aAdd(aSX3Ordem,{"TW1_GRUPO", "06"})
	aAdd(aSX3Ordem,{"TW1_HORINI","07"})
	aAdd(aSX3Ordem,{"TW1_HORFIM","08"})
	aAdd(aSX3Ordem,{"TW1_CODABS","09"})
	aAdd(aSX3Ordem,{"TW1_LOCAL", "10"})
	aAdd(aSX3Ordem,{"TW1_CODTDW","11"})
	aAdd(aSX3Ordem,{"TW1_ESCALA","12"})
	aAdd(aSX3Ordem,{"TW1_CODSUP","13"})
	aAdd(aSX3Ordem,{"TW1_SUPERV","14"})
	aAdd(aSX3Ordem,{"TFI_TPCOBR","08"})
	aAdd(aSX3Ordem,{"TFI_QTDVEN","09"})
	aAdd(aSX3Ordem,{"TFI_SEPSLD","10"})
	aAdd(aSX3Ordem,{"TFI_PERINI","11"})
	aAdd(aSX3Ordem,{"TFI_PERFIM","12"})
	aAdd(aSX3Ordem,{"TFI_HORAIN","13"})
	aAdd(aSX3Ordem,{"TFI_HORAFI","14"})
	aAdd(aSX3Ordem,{"TFI_TOTAL ","15"})
	aAdd(aSX3Ordem,{"TFI_DESCON","16"})
	aAdd(aSX3Ordem,{"TFI_VALDES","17"})
	aAdd(aSX3Ordem,{"TFI_TES   ","18"})
	aAdd(aSX3Ordem,{"TFI_SEPARA","19"})
	aAdd(aSX3Ordem,{"TFI_CODPAI","20"})
	aAdd(aSX3Ordem,{"TFI_CONTRT","21"})
	aAdd(aSX3Ordem,{"TFI_CONREV","22"})
	aAdd(aSX3Ordem,{"TFI_RESERV","23"})
	aAdd(aSX3Ordem,{"TFI_CODSUB","24"})
	aAdd(aSX3Ordem,{"TFI_OK    ","25"})
	aAdd(aSX3Ordem,{"TFI_CODTGQ","26"})
	aAdd(aSX3Ordem,{"TFI_ITTGR ","27"})
	aAdd(aSX3Ordem,{"TFI_CODATD","28"})
	aAdd(aSX3Ordem,{"TFI_NOMATD","29"})
	aAdd(aSX3Ordem,{"TFI_ENCE  ","30"})
	aAdd(aSX3Ordem,{"TFI_ENTEQP","31"})
	aAdd(aSX3Ordem,{"TFI_COLEQP","32"})
	aAdd(aSX3Ordem,{"TFI_APUMED","33"})
	aAdd(aSX3Ordem,{"TFI_OSMONT","34"})
	aAdd(aSX3Ordem,{"TFI_CONENT","35"})
	aAdd(aSX3Ordem,{"TFI_CONCOL","36"})
	aAdd(aSX3Ordem,{"TFI_CHVTWO","37"})
	aAdd(aSX3Ordem,{"TFI_DTPFIM","38"})

	aAdd(aSX3Init,{"TEW_DSPROD",'At800DsInf("SB1", "B1_DESC", xFilial("SB1")+TEW->TEW_PRODUT)'})
	aAdd(aSX3Init,{"TEW_CODATD",'AT800DSINF("TGQ", "TGQ_CODATE", xFilial("TFI")+TEW->TEW_CODEQU)'})	
	aAdd(aSX3Init,{"TEW_DSATD ",'At800DsInf("AA1", "AA1_NOMTEC", xFilial("TFI")+TEW->TEW_CODEQU)'})
	aAdd(aSX3Init,{"TEW_LOCAL ",'At800DsInf("TFI", "TFI_LOCAL", xFilial("TFI")+TEW->TEW_CODEQU )'})
	aAdd(aSX3Init,{"TEW_DSLOC ",'At800DsInf("ABS", "ABS_DESCRI", xFilial("TFI")+TEW->TEW_CODEQU )'})
	aAdd(aSX3Init,{"TEW_CODCLI",'At800DsInf("TFJ", "TFJ_CODENT", xFilial("TFJ")+TEW->TEW_ORCSER )'})
	aAdd(aSX3Init,{"TEW_LOJCLI",'At800DsInf("TFJ", "TFJ_LOJA", xFilial("TFJ")+TEW->TEW_ORCSER )'})
	aAdd(aSX3Init,{"TEW_DESCLI",'At800DsInf("SA1", "A1_NOME", xFilial("TFJ")+TEW->TEW_ORCSER )'})
	aAdd(aSX3Init,{"TEW_CONTRT",'At800DsInf("TFI", "TFI_CONTRT", xFilial("TFI")+TEW->TEW_CODEQU )'})

	aAdd(aSX3Valid,{"AA1_CDFUNC",'(Vazio() .OR. ExistCPO("SRA")) .AND. At020VTCA()'})
	aAdd(aSX3Valid,{"AA1_FUNFIL",'At020VldFu(FwfldGet("AA1_CDFUNC"),FwfldGet("AA1_FUNFIL"))'})

	//______________________________
	// ajustes em função do merge entre projeto grupo gp e manutenção
	// será necessário executar 
	aAdd(aSX3Init,{"TDU_COD",'GETSXENUM("TDU","TDU_COD")'})
	aAdd(aSX3Init,{"AA3_DESSTA",'Posicione("SX5",1,xFilial("SX5")+"A5"+AA3_STATUS,"X5_DESCRI")'})

	aAdd(aSX3IniBrw,{"TIN_NOMUSR","UsrRetName(TIN->TIN_CODUSR)"})

	aAdd(aSX3Browse,{"TIN_ITEM","S"})
	aAdd(aSX3Browse,{"TIN_CODUSR","S"})
	aAdd(aSX3Browse,{"TIN_NOMUSR","S"})
	aAdd(aSX3Browse,{"TW1_LOCAL","S"})
	aAdd(aSX3Browse,{"TW1_CODTDW","S"})
	aAdd(aSX3Browse,{"TW1_ESCALA","S"})
	aAdd(aSX3Browse,{"TW1_CODSUP","S"})
	aAdd(aSX3Browse,{"TW1_SUPERV","S"})
	aAdd(aSX3Browse,{"TW1_CODTW0","N"})

	aAdd(aSX3F3,{"TDU_CODTCZ","TCZ"})
	
	aAdd(aSX3GrpSXG,{"ABC_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"ABG_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"TIM_CODTEC","116"})
	aAdd(aSX3GrpSXG,{"TIP_CODTEC","116"})

	aAdd(aSX3Visual,{"TW1_LOCAL","V"})
	aAdd(aSX3Visual,{"TW1_ESCALA","V"})

	aAdd(aSX3Context,{"TW1_ESCALA","V"})

	DbSelectArea("SXG")
	SXG->(DbSetOrder(1))
	If SXG->( dBSeek("116") )
		nTamCodTec := SXG->XG_SIZE
	Else
		nTamCodTec := 14
	EndIf
	
	aAdd(aSX3Tam,{"ABC_CODTEC",nTamCodTec})
	aAdd(aSX3Tam,{"ABG_CODTEC",nTamCodTec})
	aAdd(aSX3Tam,{"TIM_CODTEC",nTamCodTec})
	aAdd(aSX3Tam,{"TIP_CODTEC",nTamCodTec})
	
	aAdd( aAtuTab, "ABC" )
	aAdd( aAtuTab, "ABG" )
	aAdd( aAtuTab, "TIM" )
	aAdd( aAtuTab, "TIP" )
	
	If AliasInDic("TW1")
		aAdd( aAtuTab, "TW1" )
	EndIf
EndIf

If cRelFinish >= "014"
	
	aAdd(aSX3Ordem,{"AA3_HMEATV","76"})
	aAdd(aSX3Ordem,{"AA3_HMESEP","77"})
	aAdd(aSX3Ordem,{"AA3_CONSEP","78"})
	aAdd(aSX3Ordem,{"AA3_HMERET","79"})
	aAdd(aSX3Ordem,{"AA3_CONRET","80"})
	aAdd(aSX3Ordem,{"AA3_HMELIM","81"})
	
	aAdd(aSX3Ordem,{"ABS_CODMUN","17"})
	aAdd(aSX3Ordem,{"ABS_RECISS","24"})
		
	aAdd(aSX3Ordem,{"TWT_FILIAL","01"})
	aAdd(aSX3Ordem,{"TWT_CODAA3","02"})
	aAdd(aSX3Ordem,{"TWT_ITEM",  "03"})
	aAdd(aSX3Ordem,{"TWT_DTMARC","04"})
	aAdd(aSX3Ordem,{"TWT_HRMARC","05"})
	aAdd(aSX3Ordem,{"TWT_NUMHOR","06"})
	aAdd(aSX3Ordem,{"TWT_MOTIVO","07"})
	aAdd(aSX3Ordem,{"TWT_VALHOR","08"})
	aAdd(aSX3Ordem,{"TWT_DSCMOT","09"})
	aAdd(aSX3Ordem,{"TWT_HMELIM","10"})
	aAdd(aSX3Ordem,{"TWT_VIRADA","11"})
	aAdd(aSX3Ordem,{"TWT_TPLCTO","12"})
	aAdd(aSX3Ordem,{"TWT_CODTFV","13"})
	aAdd(aSX3Ordem,{"TWT_CODMV", "14"})

	aAdd(aSX3Ordem,{"TWR_DESTIN","03"})

	aAdd(aSX3Ordem,{"TEW_FILIAL","01"})
	aAdd(aSX3Ordem,{"TEW_CODMV", "02"})
	aAdd(aSX3Ordem,{"TEW_ORCSER","03"})
	aAdd(aSX3Ordem,{"TEW_CODEQU","04"})
	aAdd(aSX3Ordem,{"TEW_PRODUT","05"})
	aAdd(aSX3Ordem,{"TEW_BAATD", "06"})
	aAdd(aSX3Ordem,{"TEW_FILBAT","07"})
	aAdd(aSX3Ordem,{"TEW_DTSEPA","08"})
	aAdd(aSX3Ordem,{"TEW_DTRINI","09"})
	aAdd(aSX3Ordem,{"TEW_DTRFIM","10"})
	aAdd(aSX3Ordem,{"TEW_NUMPED","11"})
	aAdd(aSX3Ordem,{"TEW_ITEMPV","12"})
	aAdd(aSX3Ordem,{"TEW_NFSAI", "13"})
	aAdd(aSX3Ordem,{"TEW_SERSAI","14"})
	aAdd(aSX3Ordem,{"TEW_ITSAI", "15"})
	aAdd(aSX3Ordem,{"TEW_NFENT", "16"})
	aAdd(aSX3Ordem,{"TEW_SERENT","17"})
	aAdd(aSX3Ordem,{"TEW_ITENT", "18"})
	aAdd(aSX3Ordem,{"TEW_SUBSTI","19"})
	aAdd(aSX3Ordem,{"TEW_OBSMNT","20"})
	aAdd(aSX3Ordem,{"TEW_MOTIVO","21"})
	aAdd(aSX3Ordem,{"TEW_DTAMNT","22"})
	aAdd(aSX3Ordem,{"TEW_CODKIT","23"})
	aAdd(aSX3Ordem,{"TEW_KITSEQ","24"})
	aAdd(aSX3Ordem,{"TEW_NUMOS", "25"})
	aAdd(aSX3Ordem,{"TEW_ITEMOS","26"})
	aAdd(aSX3Ordem,{"TEW_FECHOS","27"})
	aAdd(aSX3Ordem,{"TEW_TIPO",  "28"})
	aAdd(aSX3Ordem,{"TEW_RESCOD","29"})
	aAdd(aSX3Ordem,{"TEW_ITAPUR","30"})
	aAdd(aSX3Ordem,{"TEW_DSPROD","31"})
	aAdd(aSX3Ordem,{"TEW_EQ3",   "32"})
	aAdd(aSX3Ordem,{"TEW_CODATD","33"})
	aAdd(aSX3Ordem,{"TEW_DSATD", "34"})
	aAdd(aSX3Ordem,{"TEW_LOCAL", "35"})
	aAdd(aSX3Ordem,{"TEW_DSLOC", "36"})
	aAdd(aSX3Ordem,{"TEW_CODCLI","37"})
	aAdd(aSX3Ordem,{"TEW_LOJCLI","38"})
	aAdd(aSX3Ordem,{"TEW_DESCLI","39"})
	aAdd(aSX3Ordem,{"TEW_CONTRT","40"})
	aAdd(aSX3Ordem,{"TEW_LEGEND","41"})
	aAdd(aSX3Ordem,{"TEW_SDOCE", "42"})
	aAdd(aSX3Ordem,{"TEW_SDOCS", "43"})
	aAdd(aSX3Ordem,{"TEW_DTPFIM","44"})
	aAdd(aSX3Ordem,{"TEW_QTDVEN","45"})
	aAdd(aSX3Ordem,{"TEW_QTDRES","46"})

	aAdd(aSX3Delete,{"AA3_HMESAI"})
	aAdd(aSX3Delete,{"AA3_HMEATU"})
	aAdd(aSX3Delete,{"TWT_MOTSUB"})
	aAdd(aSX3Delete,{"TWT_DSCSUB"})
	
	aAdd(aSX3Valid,{"TEW_BAATD",'Vazio() .Or. AtChkHasKey("AA3", 6, xFilial("AA3",FwFldGet("TEW_FILBAT"))+M->TEW_BAATD)'})
	aAdd(aSX3Valid,{"TEW_FILBAT",'Vazio() .Or. ExistCpo("SM0",cEmpAnt+M->TEW_FILBAT)'})
	aAdd(aSX3Valid,{"AA3_FILORI",'ExistCpo("SM0", cEmpAnt+M->AA3_FILORI) .And. At040FilOk()'})
	
	aAdd(aSX3Valid,{"TEW_NUMOS",'Vazio() .Or. At800VldOs( "TEW_NUMOS" )'})
	aAdd(aSX3Valid,{"TEW_ITEMOS",'Vazio() .Or. At800VldOs( "TEW_ITEMOS" )'})
	
	aAdd(aSX3Valid,{"AB6_CDORCS",'Vazio() .Or. At450Orcs()'})
	aAdd(aSX3Valid,{"AB6_ITORCS",'Vazio() .Or. At450Orcs()'})
	aAdd(aSX3Valid,{"AB6_FIORCS",'ExistCpo("SM0", cEmpAnt+M->AB6_FIORCS)'}) 
	
	aAdd(aSX3IniBrw,{"TWS_PRDDES",'Posicione("SB1", 1, TWS->TWS_FILPRD+TWS->TWS_PRDCOD, "B1_DESC")'})
	
	aAdd(aSX3F3,{"TWS_FILPRD","SM0SB1"})
	
	// X9_CDOM+X9_DOM
	aAdd( aDelSX9, "TWT"+"TFV" )
	
	aAdd( aAtuTab, "TE6" )
	aAdd( aAtuTab, "TES" )
	aAdd( aAtuTab, "TET" )
	aAdd( aAtuTab, "ABB" )

	aAdd(aAtuTab, "AA3")
	If AliasInDic("TWT")
		aAdd(aAtuTab, "TWT")
	EndIf

	//Atualiza os campos para o grupo de campos do Atendente
	aAdd(aSX3GrpSXG,{"TE6_ATEND","116"})
	aAdd(aSX3GrpSXG,{"TES_ATEND","116"})
	aAdd(aSX3GrpSXG,{"TET_ATEND","116"})
	
	DbSelectArea("SXG")
	SXG->(DbSetOrder(1))
	If SXG->( dBSeek("116") )
		nTamCodTec := SXG->XG_SIZE
	Else
		nTamCodTec := 14
	EndIf
	
	aAdd(aSX3Tam,{"TE6_ATEND",nTamCodTec})
	aAdd(aSX3Tam,{"TES_ATEND",nTamCodTec})
	aAdd(aSX3Tam,{"TET_ATEND",nTamCodTec})
	
	//Atualiza o inicializador padrão 
	aAdd(aSX3Init,{"ABB_CODIGO",'AtABBNumCd()'})
	
	aAdd(aSX3Init,{"B5_ISIDUNI","'1'"})
	
	aAdd(aSX3Context,{"ABR_TIPDIA","R"})

	cTmpQry	:= GetNextAlias()

	DbSelectArea("TFI")
	
	If TFI->(FieldPos("TFI_CONENT")) > 0 .And. ;
		TFI->(FieldPos("TFI_CONCOL")) > 0
		
		BeginSql Alias cTmpQry
			SELECT  TFI_COD
				   ,TFI_CONENT
				   ,TFI_CONCOL
			FROM %Table:TFI% TFI
			WHERE TFI.TFI_FILIAL   = %xFilial:TFI%
				AND TFI.TFI_CONENT = %Exp:' '% 
				OR TFI.TFI_CONCOL  = %Exp:' '% 
				AND TFI.%NotDel%
		EndSql
  		TFI->(DbSetOrder(1))
		While (cTmpQry)->(!Eof())
			If TFI->(DbSeek(xFilial("TFI")+(cTmpQry)->TFI_COD))		
				If TFI->TFI_CONENT == " "
					Reclock("TFI",.F.)
						TFI->TFI_CONENT := "2"
					TFI->(MsUnlock())
				Endif
			Endif
			If TFI->TFI_CONCOL == " "
				Reclock("TFI",.F.)
					TFI->TFI_CONCOL := "2"
				TFI->(MsUnlock())
			Endif
			TFI->(MsUnlock())
			(cTmpQry)->(DbSkip())
		EndDo
		(cTmpQry)->(DbCloseArea())
	EndIf

	// Selecionar os registros na TEW 
	// Identificar as bases de atendimento relacionadas através da FILIAL da TEW
	// Inserir nos campos AA3_FILORI e TEW_FILBAT o conteúdo da FILIAL da TEW
	//   as Bases não atendidas por este processo, precisão receber o conteúdo diretamente pelos usuários
	//   ou programa Rdmake do cliente
	
	// verifica o compartilhamento das tabelas TEW, SB1 e AA3
	//  para depois inferir quais as filiais originais dos equipamentos com base nas alocações e produtos associados
	DbSelectArea("SB1")
	DbSelectArea("TEW")
	DbSelectArea("AA3")
	
	If ( nTamFilTot == nTamFilTEW ) .And. ; // TEW completamente exclusiva
		( nTamFilTEW > nTamFilAA3 ) .And. ; // AA3 com compartilhamento menor que a TEW
		( nTamFilSB1 > nTamFilAA3 ) .And. ; // SB1 com compartilhamento maior que a AA3
		( TEW->(FieldPos("TEW_FILBAT")) > 0 ) .And. ;
		( AA3->(FieldPos("AA3_FILORI")) > 0 )
	
		BeginSql Alias cTmpQry
			SELECT 
				TEW.R_E_C_N_O_ TEWRECNO
				, AA3.R_E_C_N_O_ AA3RECNO
				, TEW_FILIAL
				, TEW_CODMV
				, AA3_NUMSER
			FROM %Table:TEW% TEW
				INNER JOIN %Table:AA3% AA3 ON
								AA3.D_E_L_E_T_=' '
								AND AA3.AA3_NUMSER = TEW.TEW_BAATD
								AND AA3.AA3_EQALOC = '1'
								AND SUBSTRING( AA3.AA3_FILIAL, 1, %Exp:nTamFilAA3% ) = SUBSTRING( TEW.TEW_FILIAL, 1, %Exp:nTamFilAA3% )
			WHERE 
				TEW.D_E_L_E_T_=' '
				AND TEW.TEW_FILBAT = ' '
				AND TEW.TEW_BAATD <> ' ' 
		EndSql
		
		If (cTmpQry)->(!EOF())
			
			While (cTmpQry)->(!EOF())
				
				// atualiza a filial na TEW
				TEW->(DbGoTo( (cTmpQry)->TEWRECNO ))
				Reclock("TEW",.F.)
				TEW->TEW_FILBAT := (cTmpQry)->TEW_FILIAL
				TEW->(MsUnlock())
				
				// atualiza a filial na AA3
				AA3->(DbGoTo( (cTmpQry)->AA3RECNO ))
				Reclock("AA3",.F.)
				AA3->AA3_FILORI := (cTmpQry)->TEW_FILIAL
				AA3->(MsUnlock())
				
				(cTmpQry)->(DbSkip())
			End
		EndIf
		
		(cTmpQry)->(DbCloseArea())
		
		//  verifica as bases de atendimento que não tiveram o campo de filial dona preenchidos 
		// 
		BeginSql Alias cTmpQry
			SELECT 
				SB1.R_E_C_N_O_ SB1RECNO
				, AA3.R_E_C_N_O_ AA3RECNO
				, SB1.B1_FILIAL
				, AA3.AA3_NUMSER
			FROM %Table:SB1% SB1
				INNER JOIN %Table:SB5% SB5 ON 
								SB5.B5_FILIAL = SB1.B1_FILIAL
								AND SB5.B5_COD = SB1.B1_COD
								AND SB5.%NotDel%
								AND SB5.B5_TPISERV = '5'
								AND SB5.B5_GSLE = '1'
				INNER JOIN %Table:AA3% AA3 ON
								AA3.%NotDel%
								AND AA3.AA3_EQALOC = '1'
								AND AA3.AA3_FILORI = ' '
								AND AA3.AA3_CODPRO = SB1.B1_COD
								AND SUBSTRING( AA3.AA3_FILIAL, 1, %Exp:nTamFilAA3% ) = SUBSTRING( SB1.B1_FILIAL, 1, %Exp:nTamFilAA3% )
			WHERE 
				SB1.%NotDel%
		EndSql
		
		If (cTmpQry)->(!EOF())
			
			While (cTmpQry)->(!EOF())
				AA3->(DbGoTo((cTmpQry)->AA3RECNO))
				Reclock("AA3",.F.)
				AA3->AA3_FILORI := (cTmpQry)->B1_FILIAL
				AA3->(MsUnlock())
				
				(cTmpQry)->(DbSkip())
			End
		EndIf
		
		(cTmpQry)->(DbCloseArea())
		
	EndIf
	
	//------------------------------------------------------
	//  Realiza o preenchimento dos campos de cliente 
	DbSelectArea("SC5")
	DbSelectArea("TEW")
	
	If TEW->( FieldPos( "TEW_CODCLI" ) ) > 0 .And. TEW->( FieldPos( "TEW_LOJCLI" ) ) > 0
		
		//-------------------------------------
		//   identifica as movimentações que ainda não foram retornadas e os respectivos pedidos de venda associados
		BeginSql Alias cTmpQry
			SELECT TEW.R_E_C_N_O_ TEWRECNO
				, SC5.R_E_C_N_O_ SC5RECNO 
			FROM %Table:TEW% TEW
				INNER JOIN %Table:SC5% SC5 ON
									C5_FILIAL = TEW_FILIAL
									AND C5_NUM = TEW_NUMPED
									AND SC5.%NotDel%
			WHERE 
				TEW.%NotDel%
				AND TEW_DTRFIM = ' '
		EndSql
		
		While (cTmpQry)->(!EOF())
			SC5->( DbGoTo( (cTmpQry)->SC5RECNO ) )
			TEW->( DbGoTo( (cTmpQry)->TEWRECNO ) )
			
			Reclock("TEW", .F.)
				TEW->TEW_CODCLI := SC5->C5_CLIENTE
				TEW->TEW_LOJCLI := SC5->C5_LOJACLI
			TEW->( MsUnlock() )
			
			(cTmpQry)->(DbSkip())
		End
		
		(cTmpQry)->(DbCloseArea())
		
	EndIf
	
	//  preenche o campo de filial do cabeçalho das Ordens de Serviço para montagem de equipamentos
	DbSelectArea("AB6")
	If AB6->( FieldPos( "AB6_FIORCS" ) ) > 0
		BeginSql Alias cTmpQry
			SELECT AB6.R_E_C_N_O_ AB6RECNO
			FROM %Table:AB6% AB6
			WHERE AB6_CDORCS <> ' '
				AND AB6.%NotDel%
		EndSql
		
		While (cTmpQry)->(!EOF())
			
			AB6->( DbGoTo( (cTmpQry)->AB6RECNO ) )
			
			Reclock("AB6",.F.)
				AB6->AB6_FIORCS := AB6->AB6_FILIAL
			AB6->(MsUnlock())
			
			(cTmpQry)->(DbSkip())
		End
		(cTmpQry)->(DbCloseArea())

	EndIf
	
	//  Preenche o campo de filial do documento de saída na tabela TWI
	DbSelectArea("TWI")
	If TWI->(FieldPos("TWI_FILNF")) > 0 
		
		BeginSql Alias cTmpQry
			SELECT TWI.R_E_C_N_O_ TWIRECNO
			FROM %Table:TWI% TWI
			WHERE TWI_NUMNF <> ' '
				AND TWI.%NotDel%
				AND TWI_FILNF = ' '
		EndSQL
		
		While (cTmpQry)->(!EOF())
			
			TWI->( DbGoTo( (cTmpQry)->TWIRECNO ) )
			
			Reclock("TWI",.F.)
				TWI->TWI_FILNF := TWI->TWI_FILIAL
			TWI->(MsUnlock())
			
			(cTmpQry)->(DbSkip())
		End
		
		(cTmpQry)->(DbCloseArea())
	EndIf
	
	//  Preenche o campo de filial do documento de saída na tabela TWP
	DbSelectArea("TWP")
	If TWP->(FieldPos("TWP_FILNF")) > 0
		
		BeginSql Alias cTmpQry
			SELECT TWP.R_E_C_N_O_ TWPRECNO
			FROM %Table:TWP% TWP
			WHERE TWP_NUMNF <> ' '
				AND TWP.%NotDel%
				AND TWP_FILNF = ' '
		EndSQL
		
		While (cTmpQry)->(!EOF())
			
			TWP->(DbGoTo( (cTmpQry)->TWPRECNO ))
			
			Reclock("TWP",.F.)
				TWP->TWP_FILNF := TWP->TWP_FILIAL
			TWP->(MsUnlock())
			
			(cTmpQry)->(DbSkip())
		End
		
		(cTmpQry)->(DbCloseArea())
	EndIf
	
	//  Preenche o campo de quantidade de saída e/ou retorno na tabela TWR
	DbSelectArea("TWR")
	If TWR->(FieldPos("TWR_QTDSAI")) > 0 .And. TWR->(FieldPos("TWR_QTDRET")) > 0
		
		BeginSql Alias cTmpQry
			SELECT TWR.R_E_C_N_O_ TWRRECNO
			FROM %Table:TWR% TWR
			WHERE TWR_SAIDOC <> ' '
				AND TWR.%NotDel%
				AND TWR_QTDSAI = 0
		EndSQL
		
		While (cTmpQry)->(!EOF())
			
			TWR->(DbGoTo((cTmpQry)->TWRRECNO))
			
			Reclock("TWR",.F.)
			TWR->TWR_QTDSAI := 1
			
			// caso tenha acontecido o retorno da NF tbm atualiza a qtde de retorno
			If TWR->TWR_ENTDOC <> ' '
				TWR->TWR_QTDRET := 1
			EndIf
			
			TWR->(MsUnlock())
			(cTmpQry)->(DbSkip())
		End
		
		(cTmpQry)->(DbCloseArea())
	EndIf

	DbSelectArea("TFG")
	DbSelectArea("TFJ")
	If TFG->( FieldPos("TFG_CONTRT") ) > 0 .And. TFG->( FieldPos("TFG_CONREV") ) > 0 

		BeginSql Alias cTmpQry
			SELECT TFG.R_E_C_N_O_ TFGRECNO
				, TFJ.R_E_C_N_O_ TFJRECNO
			FROM %Table:TFG% TFG
				//-- JOIN PELOS RECURSOS HUMANOS
				LEFT JOIN %Table:TFF% TFF ON TFF_FILIAL = TFG_FILIAL
										AND TFF_COD = TFG_CODPAI
										AND TFF.%NotDel%
				LEFT JOIN %Table:TFL% TFL1 ON TFL1.TFL_FILIAL = TFF_FILIAL
										AND TFL1.TFL_CODIGO = TFF_CODPAI
										AND TFL1.%NotDel%
				//-- JOIN PELOS LOCAIS	
				LEFT JOIN %Table:TFL% TFL2 ON TFL2.TFL_FILIAL = TFG_FILIAL
										AND TFL2.TFL_CODIGO = TFG_CODPAI
										AND TFL2.%NotDel%
				//-- TFJ
				INNER JOIN %Table:TFJ% TFJ ON TFJ_FILIAL = TFG_FILIAL
										AND ( ( TFJ_CODTAB = ' ' AND TFJ_CODIGO = TFL1.TFL_CODPAI )
											OR ( TFJ_CODTAB <> ' ' AND TFJ_CODIGO = TFL2.TFL_CODPAI ) )
										AND TFJ_CONTRT <> ' '
										AND TFJ.%NotDel%
			WHERE TFG_CONTRT = ' '
				AND TFG_CONREV = ' '
				AND TFG.%NotDel%
		EndSQL

		While (cTmpQry)->(!EOF())
			TFJ->( DbGoTo( (cTmpQry)->TFJRECNO ) )
			TFG->( DbGoTo( (cTmpQry)->TFGRECNO ) )

			Reclock("TFG", .F.)
				TFG->TFG_CONTRT := TFJ->TFJ_CONTRT
				TFG->TFG_CONREV := TFJ->TFJ_CONREV
			TFG->( MsUnlock() )

			(cTmpQry)->(DbSkip())
		End
		
		(cTmpQry)->(DbCloseArea())
	EndIf
	
	DbSelectArea("TFH")
	DbSelectArea("TFJ")
	If TFH->( FieldPos("TFH_CONTRT") ) > 0 .And. TFH->( FieldPos("TFH_CONREV") ) > 0 

		BeginSql Alias cTmpQry
			SELECT TFH.R_E_C_N_O_ TFHRECNO
				, TFJ.R_E_C_N_O_ TFJRECNO
			FROM %Table:TFH% TFH
				//-- JOIN PELOS RECURSOS HUMANOS
				LEFT JOIN %Table:TFF% TFF ON TFF_FILIAL = TFH_FILIAL
										AND TFF_COD = TFH_CODPAI
										AND TFF.%NotDel%
				LEFT JOIN %Table:TFL% TFL1 ON TFL1.TFL_FILIAL = TFF_FILIAL
										AND TFL1.TFL_CODIGO = TFF_CODPAI
										AND TFL1.%NotDel%
				//-- JOIN PELOS LOCAIS	
				LEFT JOIN %Table:TFL% TFL2 ON TFL2.TFL_FILIAL = TFH_FILIAL
										AND TFL2.TFL_CODIGO = TFH_CODPAI
										AND TFL2.%NotDel%
				//-- TFJ
				INNER JOIN %Table:TFJ% TFJ ON TFJ_FILIAL = TFH_FILIAL
										AND ( ( TFJ_CODTAB = ' ' AND TFJ_CODIGO = TFL1.TFL_CODPAI )
											OR ( TFJ_CODTAB <> ' ' AND TFJ_CODIGO = TFL2.TFL_CODPAI ) )
										AND TFJ_CONTRT <> ' '
										AND TFJ.%NotDel%
			WHERE TFH_CONTRT = ' '
				AND TFH_CONREV = ' '
				AND TFH.%NotDel%
		EndSQL

		While (cTmpQry)->(!EOF())
			TFJ->( DbGoTo( (cTmpQry)->TFJRECNO ) )
			TFH->( DbGoTo( (cTmpQry)->TFHRECNO ) )

			Reclock("TFH", .F.)
				TFH->TFH_CONTRT := TFJ->TFJ_CONTRT
				TFH->TFH_CONREV := TFJ->TFJ_CONREV
			TFH->( MsUnlock() )

			(cTmpQry)->(DbSkip())
		End
		
		(cTmpQry)->(DbCloseArea())
	EndIf

  //Atualização da consulta SXB do campo TFS_PRODUT
  SX3->(dbSetOrder(2)) //-- X3_CAMPO
  If SX3->(dbSeek("TFS_PRODUT"))
    RecLock("SX3",.F.)
    SX3->X3_VISUAL := "A"
    SX3->X3_CONTEXT := "R"
    SX3->(MsUnlock())
  EndIf
  
  //Atualização da consulta SXB do campo TFT_PRODUT
  SX3->(dbSetOrder(2)) //-- X3_CAMPO
  If SX3->(dbSeek("TFT_PRODUT"))
    RecLock("SX3",.F.)
    SX3->X3_VISUAL := "A"
    SX3->X3_CONTEXT := "R"
    SX3->(MsUnlock())
  EndIf

Endif

// atualizações relacionadas com o desenvolvimento da release .16 do GS
If cRelFinish >= "016"
	
	// X9_CDOM+X9_DOM
	aAdd( aDelSX9, "TFJ"+"ADY" )

	// Validações de sistema
	aAdd(aSX3Valid,{"ABS_CCUSTO",'Vazio() .OR. At160HasCC( M->ABS_FILCC, M->ABS_CCUSTO )'})
	aAdd(aSX3Valid,{"TWT_TPLCTO",'Pertence("1234")'})
	aAdd(aSX3Valid,{"ABR_MOTIVO",'(Vazio() .Or. ExistCpo( "ABN", M->ABR_MOTIVO, 1 )) .And. At550VlMt()'})

	// Consultas padrões 
	aAdd(aSX3F3,{"ABS_CCUSTO","ABSCTT"})

	// Títulos dos campos
	aAdd(aSX3Titulo, { "AA3_CBASE"	, "Cod. Ativo  " })
	aAdd(aSX3Titulo, { "AA3_ITEM"	, "Item Ativo  " })
	aAdd(aSX3Titulo, { "AA3_CDBMFL"	, "Fil. Bem MNT" })
	aAdd(aSX3Titulo, { "AA3_CODBEM"	, "Cód. Bem MNT" })

	// When dos campos
	aAdd(aSX3When, { "AA3_CDBMFL"	, "Inclui .Or. At040NoSTP()" })
	aAdd(aSX3When, { "AA3_CODBEM"	, "Inclui .Or. At040NoSTP()" })

	// inicializador padrão
	aAdd(aSX3Init, { "ABS_FILCC", "" })
	cTmpContent := "xFilial('SX5')+'AZ'+ABP->ABP_BENEFI"
	aAdd(aSX3Init, { "ABP_DESCRI", 'ATINIPADMVC("TECA740","ABP_BENEF","X5DESCRI()","SX5",1, "'+cTmpContent+'")' })
	cTmpContent := "xFilial('SRV')+ABP->ABP_VERBA"
	aAdd(aSX3Init, { "ABS_FILCC", 'ATINIPADMVC("TECA740","ABP_BENEF","RV_DESC","SRV",1, "'+cTmpContent+'")' })

EndIf

SX3->(DbSetOrder(2)) // X3_CAMPO

//Atualiza a configuração do X3_ORDEM do dicionário SX3 para os campos relacionados...
For		nInd1 := 1 to Len(aSX3Ordem)
	If	SX3->(DbSeek(PadR(aSX3Ordem[nInd1,DF_SX3_CPO],nTamX3CPO)))
		SX3->(RecLock("SX3",.F.))
		SX3->X3_ORDEM	:=	aSX3Ordem[nInd1,DF_SX3_CONTEUDO]
		SX3->(MSUnlock())
	EndIf
Next	nInd1

//Atualiza a configuração do X3_TAMANHO do dicionário SX3 para os campos relacionados...
For		nInd1 := 1 to Len(aSX3Tam)
	If	SX3->(DbSeek(PadR(aSX3Tam[nInd1,DF_SX3_CPO],nTamX3CPO)))
		SX3->(RecLock("SX3",.F.))
		SX3->X3_TAMANHO	:=	aSX3Tam[nInd1,DF_SX3_CONTEUDO]
		SX3->(MSUnlock())
	EndIf
Next	nInd1

//Atualiza a configuração do X3_GRPSXG do dicionário SX3 para os campos relacionados...
For		nInd1 := 1 to Len(aSX3GrpSXG)
	If	SX3->(DbSeek(PadR(aSX3GrpSXG[nInd1,DF_SX3_CPO],nTamX3CPO)))
		SX3->(RecLock("SX3",.F.))
		SX3->X3_GRPSXG	:=	aSX3GrpSXG[nInd1,DF_SX3_CONTEUDO]
		SX3->(MSUnlock())
	EndIf
Next	nInd1

//Atualiza a configuração do X3_VALID do dicionário SX3 para os campos relacionados...
For		nInd1 := 1 to Len(aSX3Valid)
	If	SX3->(DbSeek(PadR(aSX3Valid[nInd1,DF_SX3_CPO],nTamX3CPO)))
		SX3->(RecLock("SX3",.F.))
		SX3->X3_VALID		:=	aSX3Valid[nInd1,DF_SX3_CONTEUDO]
		SX3->(MSUnlock())
	EndIf
Next	nInd1

For		nInd1 := 1 to Len(aSX3Browse)
	If	SX3->(DbSeek(PadR(aSX3Browse[nInd1,DF_SX3_CPO],nTamX3CPO)))
		SX3->(RecLock("SX3",.F.))
		SX3->X3_BROWSE	:=	aSX3Browse[nInd1,DF_SX3_CONTEUDO]
		SX3->(MSUnlock())
	EndIf
Next	nInd1

For		nInd1 := 1 to Len(aSX3Delete)
	If	SX3->(DbSeek(PadR(aSX3Delete[nInd1,DF_SX3_CPO],nTamX3CPO)))
		SX3->(RecLock("SX3",.F.))
		SX3->(dBDelete())
		SX3->(MSUnlock())
	EndIf
Next	nInd1

//Atualiza a configuração do X3_TITULO do dicionário SX3 para os campos relacionados...
For	nInd1 := 1 to Len(aSX3Titulo)
	If	SX3->(DbSeek(PadR(aSX3Titulo[nInd1,DF_SX3_CPO], nTamX3CPO)))
		SX3->(RecLock("SX3",.F.))
		SX3->X3_TITULO := aSX3Titulo[nInd1, DF_SX3_CONTEUDO]
		SX3->(MSUnlock())
	EndIf
Next nInd1

DbSelectArea("SX9")
SX9->(DbSetOrder(2)) // X9_CDOM+X9_DOM
For nInd1 := 1 To Len(aDelSX9)
	If SX9->(DbSeek(aDelSX9[nInd1]))
		Reclock("SX9",.F.)
		SX9->( DbDelete() )
		SX9->(MsUnlock())
	EndIf
Next nInd1

// Atualiza as definições de tabela quando houver necessidade de ajuste em tamanho de coluna em tabela já existente.
For nInd1 := 1 To Len(aAtuTab)
	If Select(aAtuTab[nInd1])>0
		dbSelectArea(aAtuTab[nInd1])
		dbCloseArea()
	EndIf
	X31UpdTable(aAtuTab[nInd1])
	dbSelectArea(aAtuTab[nInd1])
Next nInd1


RestArea(aAreaSX1)
RestArea(aAreaSIX)
RestArea(aAreaSX3)
RestArea(aArea)
Return Nil

//==================================================================================================================== 
/*/{Protheus.doc} AjustaTEC(cFonte) 
Função para realização do AjustaSX3 durante release. 
Os ajustes realizados nesta função devem obrigatóriamente estar contido na função de migração RUP_TEC. 
Os ajustes realizados nesta função serão removidos a cada release. 
@param  cFonte  - Fonte no qual o ajusta será realizado. 
@since 29/03/2016 
@version P12 
/*/
//==================================================================================================================== 
Function AjustaTEC(cFonte)
Local		lRet	:= .T.
Local 	cTmpQry	:= GetNextAlias()
Default	cFonte	:= ""

If cFonte == "TECA743"
	BeginSql Alias cTmpQry
		SELECT  TFI_COD
			   ,TFI_CONENT
			   ,TFI_CONCOL
		FROM %Table:TFI% TFI
		WHERE TFI.TFI_FILIAL   = %xFilial:TFI%
			AND TFI.TFI_CONENT = %Exp:' '% 
			OR TFI.TFI_CONCOL  = %Exp:' '% 
			AND TFI.%NotDel%
	EndSql

	DbSelectArea("TFI")
	TFI->(DbSetOrder(1))

	While (cTmpQry)->(!Eof())
		If TFI->(DbSeek(xFilial("TFI")+(cTmpQry)->TFI_COD))		

			If TFI->TFI_CONENT == " "
				Reclock("TFI",.F.)
					TFI->TFI_CONENT := "2"
				TFI->(MsUnlock())
			Endif

			If TFI->TFI_CONCOL == " "
				Reclock("TFI",.F.)
					TFI->TFI_CONCOL := "2"
				TFI->(MsUnlock())
			Endif
		Endif
		(cTmpQry)->(DbSkip())
	EndDo
	(cTmpQry)->(DbCloseArea())
Endif

Return lRet
