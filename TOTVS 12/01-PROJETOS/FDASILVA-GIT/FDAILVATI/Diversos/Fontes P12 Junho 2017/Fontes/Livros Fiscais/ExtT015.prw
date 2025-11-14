#Include 'Protheus.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} RegT015

Realiza a geracao do registro T015 do TAF

@Param  nHdlTxt    -> Handle de Geracao do Arquivo
		aRegT015   -> Array com as informacoes para geracao do registro T015
		aRegT015AA -> Array com as informacoes para geracao do registro T015AA
		aRegT015AB -> Array com as informacoes para geracao do registro T015AB
		aRegT015AC -> Array com as informacoes para geracao do registro T015AC
		aRegT015AD -> Array com as informacoes para geracao do registro T015AD
		aRegT015AF -> Array com as informacoes para geracao do registro T015AF
		aRegT015AG -> Array com as informacoes para geracao do registro T015AG
		aRegT015AH -> Array com as informacoes para geracao do registro T015AH
		aRegT015AI -> Array com as informacoes para geracao do registro T015AI

@Return ( Nil )

@author Rodrigo Aguilar
@since  19/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function RegT015( nHdlTxt, aRegT015, aRegT015AA, aRegT015AB, aRegT015AC, aRegT015AD, aRegT015AE, aRegT015AF, aRegT015AG, aRegT015AH, aRegT015AI  )
	
Local nlI   := 0
Local nPos  := 0
Local nlZ   := 0

For nlI := 1 To Len( aRegT015 )
	
	FConcTxt( aRegT015[ nlI ], nHdlTxt )
	
	If ( nPos := aScan( aRegT015AA, { |x| x[1] == nlI } ) ) > 0
		FConcTxt( aRegT015AA[nPos][2], nHdlTxt )
	EndIf
	
	If ( nPos := aScan( aRegT015AB, { |x| x[1] == nlI } ) ) > 0
		FConcTxt( aRegT015AB[nPos][2], nHdlTxt )
	EndIf
	
	If ( nPos := aScan( aRegT015AC, { |x| x[1] == nlI } ) ) > 0
		FConcTxt( aRegT015AC[nPos][2], nHdlTxt )
	EndIf
	
	If ( nPos := aScan( aRegT015AD, { |x| x[1] == nlI } ) ) > 0
		FConcTxt( aRegT015AD[nPos][2], nHdlTxt )
	EndIf
	
	If ( nPos := aScan( aRegT015AE, { |x| x[1] == nlI } ) ) > 0
		For nlZ := nPos To Len( aRegT015AE )
			If aRegT015AE[nlZ][1] == nlI
				FConcTxt( aRegT015AE[nlZ][2], nHdlTxt )
			EndIf
		Next
	EndIf
	
	If ( nPos := aScan( aRegT015AF, { |x| x[1] == nlI } ) ) > 0
		FConcTxt( aRegT015AF[nPos][2], nHdlTxt )
	EndIf
	
	If ( nPos := aScan( aRegT015AG, { |x| x[1] == nlI } ) ) > 0
		FConcTxt( aRegT015AG[nPos][2], nHdlTxt )
	EndIf
	
	If ( nPos := aScan( aRegT015AH, { |x| x[1] == nlI } ) ) > 0
		FConcTxt( aRegT015AH[nPos][2], nHdlTxt )
	EndIf
	
	If ( nPos := aScan( aRegT015AI, { |x| x[1] == nlI } ) ) > 0
		FConcTxt( aRegT015AI[nPos][2], nHdlTxt )
	EndIf
	
Next
	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} FGrvItemNF

Realiza a gravacao de conteudo do registro T015 do TAF

@Param aWizard    -> Configuracoes da Wizard definida pelo Usuario
		cAliasQry  -> Alias da NF
		aPartDoc   -> Dados do Participante da Nota Fiscal
		cEntSai    -> Variavel que indica o tipo de movimento ( E/S )
		lAchouCD7  -> Indica se existe regitro CD7 para a Nota Fiscal
		lAchouCD8  -> Indica se existe regitro CD8 para a Nota Fiscal
		lAchouCD9  -> Indica se existe regitro CD9 para a Nota Fiscal
		lAchouSFU  -> Indica se existe regitro SFU para a Nota Fiscal
		lAchouCD0  -> Indica se existe regitro CD0 para a Nota Fiscal
		lAchouCD6  -> Indica se existe regitro CD6 para a Nota Fiscal
		lAchouSFX  -> Indica se existe regitro SFX para a Nota Fiscal
		lAchouDT6  -> Indica se existe regitro DT6 para a Nota Fiscal
		lAchouDA3  -> Indica se existe regitro DA3 para a Nota Fiscal
		cEspecie   -> Indica a Especie da NF
		aRegT015   -> Array com Informacoes dos Itens da Nota Fiscal
		aRegT015AA -> Array com Informacoes dos complementos dos Itens da Nota Fiscal
		aRegT015AB -> Array com Informacoes dos complementos dos Itens da Nota Fiscal
		aRegT015AC -> Array com Informacoes dos complementos dos Itens da Nota Fiscal
		aRegT015AD -> Array com Informacoes dos complementos dos Itens da Nota Fiscal
		aRegT015AF -> Array com Informacoes dos complementos dos Itens da Nota Fiscal
		aRegT015AG -> Array com Informacoes dos complementos dos Itens da Nota Fiscal
		aRegT015AH -> Array com Informacoes dos complementos dos Itens da Nota Fiscal
		aRegT015AI -> Array com Informacoes dos complementos dos Itens da Nota Fiscal
		cTipoDoc   -> Variavel que indica o tipo do documento fiscal

aRegs     -> Array para gravacao do registro T015

@Return ( Nil )

@author Rodrigo Aguilar
@since  19/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FGrvItemNF( aWizard, cAliasQry, aPartDoc, cEntSai, lAchouCD7, lAchouCD8, lAchouCD9, lAchouSFU, lAchouCD0, lAchouCD6, lAchouSFX ,;
		lAchouDT6, lAchouDA3, cEspecie,  aRegT015, aRegT015AA, aRegT015AB, aRegT015AC, aRegT015AD, aRegT015AF, aRegT015AG, aRegT015AH, aRegT015AI, cTipoDoc, cD2_Re, cDirSystem, aArqGer )
	
Local cCodClas   := ""
Local cReg 	     := ""
Local cIndRec    := ""
Local cCodEstOrg := ""
Local cCodMunOrg := ""
Local cCodEstDes := ""
Local cCodMunDes := ""
Local cCodVei    := ""
Local cRE			:= ""
Local cCfop      := ""
Local cCodIss    := ""

Local cOrigCred := "0"
Local cApurIpi	:=	Alltrim( Str( Iif( !Empty( aWizard[1][06] ), Val( aWizard[1][06] ), 0 ) ) )

Local nPauta   := 0
Local nConskwh := 0
Local lSpedNat := .F.
Local lAchouCD1 := .F.

Local aPartT015AG := {}
Local aNatOper  := {}

If cEntSai == "2"
	If !Empty(cD2_Re)
		cRE := (cAliasQry)->(&(cD2_Re))
	Else
		dbSelectArea("EE9")
		dbSetOrder(2)
		If EE9->(dbSeek(xFilial("EE9")+(cAliasQry)->D2_PREEMB))
			cRE := EE9->EE9_PREEMB
		Endif
	Endif
EndIf

//Cadastro dos Itens do Documento Fiscal
cReg := "T015"
If SubStr( (cAliasQry)->FT_CFOP, 1, 1 ) == "3"
	cOrigCred := "1
EndIf

If (cAliasQry)->FT_PAUTIPI > 0
	nPauta	:=	(cAliasQry)->FT_PAUTIPI
ElseIf !Empty((cAliasQry)->B1_TAB_IPI) .And. (cAliasQry)->B1_VLR_IPI>0
	nPauta	:=	(cAliasQry)->B1_VLR_IPI
EndIf


cSomaItem := Soma1(cSomaItem)

dbSelectArea("CD1")
dbSetOrder(1)
If cEntSai == "1"
	If SF4->( MsSeek( xFilial( "SF4" ) + (cAliasQry)->D1_TES ) )
		If !Empty(SF4->F4_NATOPER)	
			If CD1->( MsSeek( xFilial( "CD1" ) + SF4->F4_NATOPER ) )
				lAchouCD1 := .T.
			EndIf
		EndIf
	EndIf
Else
	If SF4->( MsSeek( xFilial( "SF4" ) + (cAliasQry)->D2_TES ) )
	  If !Empty(SF4->F4_NATOPER)	
			If CD1->( MsSeek( xFilial( "CD1" ) + SF4->F4_NATOPER ) )
				lAchouCD1 := .T.
			EndIf
		EndIf
	EndIf
EndIf

//Buscando a natureza da operação
lSpedNat := GetNewPar( "MV_SPEDNAT", .F. )		
aNatOper := SpedNatOper(lAchouCD1, lSpedNat , cAliasQry , cAliasQry , .T. )

//Vou fazer a chamada do T009, PARA GRAVAÇÃO DAS NATUREZAS QUE NÃO VEM DA CD1 TABELA DE NATUREZAS PODENDO SER CFOP E ETC....
If len(aNatOper)= 2
	RegT009( aWizard, cDirSystem, aArqGer, aNatOper )
EndIF 

//Quando utilizar CFOP antigo por ser nota de serviço, converto o CFOP para 5933
if len( alltrim( (cAliasQry)->FT_CFOP ) ) <= 3
	cCfop := '5933' //CFOP de Serviço
else
	cCfop := (cAliasQry)->FT_CFOP
endif

//---------------------------------------------------------------------------------------
//Obtendo o codigo do ISS atraves do cadastro da tabela CDN. Este codigo deverah            
//estar conforme LC 116/03                                                                  
//Tratamento para considerar também mais de um Cod LST por Cod ISS, conforme a legislação   
//existe a possibilidade de ser n / n
//---------------------------------------------------------------------------------------
cCodIss  := SubStr ( (cAliasQry)->B1_CODISS, 1, 5) 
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
				
(cAliasQry)->( Aadd( aRegT015, { { cReg,;
	StrZero( Val( cSomaItem ), 3 ),;
	FT_PRODUTO,;
	B5_CEME,;
	Val2Str( FT_TOTAL, 16, 2 ),;
	Val2Str( FT_DESCONT, 16, 2 ),;
	FT_CODBCC,;
	cOrigCred,;
	FT_CONTA,;
	Iif( cEntSai == "1", D1_CC, D2_CCUSTO ),;
	Val2Str( FT_QUANT, 16, 2 ),;
	B1_UM,;
	cCfop,;
	aNatOper[1],; 
	cApurIpi,;
	B1_TAB_IPI,;
	Val2Str( nPauta, 16, 2 ),;
	Val2Str( FT_QUANT, 16, 2 ),;
	Val2Str( FT_DESPESA, 16, 2 ),;
	"",;
	B1_CLASSE,;
	Val2Str( FT_QUANT, 16, 2 ),;
	Val2Str( 0, 16, 2 ),;
	Val2Str( 0, 16, 2 ),;
	Val2Str( 0, 16, 2 ),;
	Val2Str( 0, 16, 2 ),;
	Val2Str( 0, 16, 2 ),;
	SubStr( FT_CLASFIS , 1 , 1 ),;
	Iif(AllTrim(F4_MOVFIS)=="S","0","1"),;
	"",;
	Val2Str( Iif(cTipoDoc $ "02|03|04",FT_TOTAL,FT_PRCUNIT), 16, 2 ),; // Considerar Valor Total para Notas Complementares
	cCodIss,;
	"",;
	"",;
	Val2Str( FT_VALCONT, 16, 2 ),; 
	cRE,;
	Val2Str( 0, 16, 2 ),;
	Val2Str( 0, 16, 2 ),;
	Iif(cTipoDoc $ "02|03|04" .Or. ( allTrim( FT_CFOP ) $ '5603|6603|1603|2603|1602|1605|5602|5605|5927' ) ,SubStr( FT_CLASFIS , 2 , 2 ) , "" ) } } ) )


//Cadastro de Operacoes com Medicamento
If lAchouCD7
	cReg := "T015AA"
	CD7->( Aadd( aRegT015AA, { Len( aRegT015 ),{ { cReg,;
		CD7_LOTE,;
		Val2Str( CD7_QTDLOT, 16, 3 ),;
		DToS( CD7_FABRIC ),;
		DToS( CD7_VALID ),;
		CD7_REFBAS,;
		CD7_TPPROD,;
		Val2Str( CD7_PRECO, 16, 2 ) } } } ) )
	
EndIf

//Complemento Item Fiscal modelo 06 / 28 e 29
If lAchouSFU
	
	If TamSx3( "FU_GRPCLAS" )[1] == 2
		cCodClas := Alltrim( SFU->FU_GRPCLAS + SFU->FU_CLASSIF )
	Else
		cCodClas :=  Alltrim( "0" + SFU->FU_GRPCLAS + SFU->FU_CLASSIF )
	EndIf
	
	//Obtendo valores das tabelas complementares
	If cEspecie == "06" .And. lAchouSFU
		nConskwh := SFU->FU_CONSTOT
	EndIf
	
	cReg := "T015AB"
	(cAliasQry)->( Aadd( aRegT015AB, {  Len( aRegT015 ), { { cReg,;
		cCodClas,;
		"0",;
		Val2Str( nConskwh, 16, 2 ),;
		Iif( cEntSai == "1", "F", "C" ) + FT_CLIEFOR } } } ) )
EndIf

//Cadastro com Operacao de Arma de Fogo
If lAchouCD8
	cReg := "T015AC"
	CD8->( Aadd( aRegT015AC, {  Len( aRegT015 ), {{ cReg,;
		CD8_TPARMA,;
		CD8_NUMARM,;
		CD8_DESCR } } } ) )
EndIf

//Cadastro de Operacao com Veiculos Novos 
If lAchouCD9
	cReg := "T015AD"
	CD9->( Aadd( aRegT015AD, {  Len( aRegT015 ), { { cReg,;
		CD9_TPOPER,;
		aPartDoc[4],;
		aPartDoc[2],;
		CD9_CHASSI }}} ))
	
	
EndIf

//Cadastro de Armazenamento de Combustivel
If lAchouCD6
	
	cReg := "T015AF"
	CD6->( Aadd( aRegT015AF, {  Len( aRegT015 ), { { cReg,;
		CD6_TANQUE,;                    // 02 - Num tanque
		Val2Str( CD6_VOLUME, 16, 3 ),;  // 03 - Quant. armazenada
		"",;                            // 04 - Codigo Autoriz. Registro
		"",;                            // 05 - Qtde Fat. Temp. Amb.
		"",;                            // 06 - ID da UF de Consumo 
		"",;                            // 07 - BC da CIDE em Quantidade
		"",;                            // 08 - Aliquota da CIDE
		""} } } ) )                     // 09 - Valor CIDE
		 
EndIf

//Ressarcimento de ICMS em Operacoes com ST					  
If lAchouCD0
	cReg := "T015AG"
	
	If SA2->( MsSeek( xFilial( "SA2" ) + CD0->( CD0_FORNE + CD0_LOJENT ) ) )
		aPartT015AG :=	TafPartic( "SA2" )
	EndIf
	
	CD0->( Aadd( aRegT015AG, {  Len( aRegT015 ), { { cReg,;
		AModNot( CD0_ESPECIE ),;
		CD0_DOCENT,;
		CD0_SERENT,;
		DToS( CD0_EMISSA ),;
		Iif( Len( aPartT015AG ) > 0, aPartT015AG[1], "" ),;
		Val2Str( CD0_QUANT, 16, 3 ),;
		Val2Str( CD0_VUNIT, 16, 2 ),;
		Val2Str( CD0_VALBST, 16, 2 ) } } } ) )
	
EndIf

//Complemento do Item do Documento Fiscal
If lAchouSFX
	
	cReg := "T015AH"
	
	cIndRec := SFX->FX_TIPOREC
	
	If TamSx3("FX_GRPCLAS")[1] == 2
		cCodClas	:= Alltrim( SFX->FX_GRPCLAS+SFX->FX_CLASSIF )
	Else
		cCodClas	:= Alltrim( Iif("A"$SFX->FX_GRPCLAS,"10","0"+SFX->FX_GRPCLAS)+SFX->FX_CLASSIF )
	EndIf
	
	Aadd( aRegT015AH, {  Len( aRegT015 ), { { cReg,;
		cCodClas,;
		cIndRec,;
		aPartDoc[1] } } } )
	
	
EndIf

If lAchouDT6
	
	cReg := "T015AI"
	
	If SA1->( MsSeek( xFilial( "SA1" ) + DT6->DT6_CLIREM + DT6->DT6_LOJREM ) )
		cCodEstOrg := TafPartic( "SA1" )[2]
		cCodMunOrg := TMSCodMun( DT6->DT6_CDRORI )
		If Len(cCodMunOrg) > 5
			cCodMunOrg := SubStr(cCodMunOrg,3,5)
		EndIf
	Else
		cCodEstOrg := ""
		cCodMunOrg := ""
	EndIf
	
	If SA1->( MsSeek( xFilial( "SA1" ) + DT6->DT6_CLIDES + DT6->DT6_LOJDES ) )
		cCodEstDes := TafPartic( "SA1" )[2]
		If Upper( cCodEstDes ) == "EX"
			cCodMunDes := TMSCodMun( DT6->DT6_CDRCAL )
			If Len(cCodMunDes) > 5
				cCodMunDes := SubStr(cCodMunDes,3,5)
			EndIf
		Else
			cCodMunDes := TMSCodMun( DT6->DT6_CDRDES )
			If Len(cCodMunDes) > 5
				cCodMunDes := SubStr(cCodMunDes,3,5)
			EndIf
		EndIf
	Else
		cCodMunDes := ""
	EndIf
	
	If lAchouDA3
		cCodVei := SubStr( StrTran ( DA3->DA3_PLACA, "-", "" ), 1, 7 )
	Else
		cCodVei := ""
	EndIf
	
	Aadd( aRegT015AI, {  Len( aRegT015 ), { { cReg,;
		cCodEstOrg,;
		cCodMunOrg,;
		cCodEstDes,;
		cCodMunDes,;
		cCodVei } } } )
			
EndIf
	
Return ( Nil )
