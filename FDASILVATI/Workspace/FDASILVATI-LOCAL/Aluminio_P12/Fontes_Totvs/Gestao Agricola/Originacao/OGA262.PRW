#include "oga262.ch"
#include "protheus.ch"


/** {Protheus.doc} OGA262
Rotina para cálculo de serviços de armazenagem

@param: 	Nil
@author: 	Bruna Fagundes Rocio
@since: 	01/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
**/
Function OGA262()
	Local   aAreaAtu 	:= GetArea()
	Local   oReport	:= Nil
	Private cPergSX1	:= "OGA2620001"
	Private aMovServR := {}
	Private aMovServV := {}
	
	If TRepInUse()
		
		aMatSX1 := AjustaSX1( cPergSX1 )
		If Pergunte( cPergSX1, .T. )
			oReport:= ReportDef()
			oReport:PrintDialog()
		EndIf
	EndIf
	
	RestArea( aAreaAtu )	
Return( Nil )

/** {Protheus.doc} ReportDef
Definição da impressão

@param: 	Nil
@author: 	Bruna Fagundes Rocio
@since: 	05/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function ReportDef()
	Local oReport		:= Nil
	Local oSection1	:= Nil
	
	oReport := TReport():New( "OGA262", STR0017, cPergSX1, {| oReport | PrintReport( oReport ) }, STR0018 )	//"Calculo de Serviços"##"Este relatório traz os cálculos dos movimentos de serviço" 
	
	oReport:SetTotalInLine( .f. )
	oReport:SetLandScape()
	
	oSection1 := TRSection():New( oReport, STR0019, ) 	//"Calculo de Retenção"
	
	TRCell():New( oSection1, "NKG_CODCTR"	,  	, STR0020 	, PesqPict('NKG', 'NKG_CODCTR')	, 20)	//"Contrato"
	TRCell():New( oSection1, "NKG_ITEMOV"	,  	, STR0021 	, PesqPict('NKG', 'NKG_ITEMOV')	, 20)	//"Seq.Calc"
	TRCell():New( oSection1, "NKG_CODROM"	,  	, STR0022 	, PesqPict('NKG', 'NKG_CODROM')	, 25)	//"Romaneio"
	TRCell():New( oSection1, "NKG_CODDEV"	,  	, STR0024 	, PesqPict('NKG', 'NKG_CODDEV')	, 15)	//"Dev."
	TRCell():New( oSection1, "NKG_LOJDEV"	,  	, STR0025 	, PesqPict('NKG', 'NKG_LOJDEV')	, 10)	//"Loj."
	TRCell():New( oSection1, "NKG_CODSAF"	, 	, STR0028 	, PesqPict('NKG', 'NKG_CODSAF')	, 20)	//"Safra"
	TRCell():New( oSection1, "NKG_CODPRO"	, 	, STR0029 	, PesqPict('NKG', 'NKG_CODPRO')	, 20)	//"Produto"
	TRCell():New( oSection1, "NKG_DOCSER"	,  	, STR0030 	, PesqPict('NKG', 'NKG_DOCSER')	, 10)	//"Ser"
	TRCell():New( oSection1, "NKG_DOCNUM"	,	, STR0031 	, PesqPict('NKG', 'NKG_DOCNUM')	, 25) 	//"Doc"
	TRCell():New( oSection1, "NKG_DOCEMI"	,  	, STR0032 	, "!@"	, 15)								//"Transação"
	TRCell():New( oSection1, "NKG_CODTSE"	,  	, STR0036 	, PesqPict('NKG', 'NKG_CODTSE')	, 15)	//"Tab.Ser"
	TRCell():New( oSection1, "NKG_CODDES"	,	, STR0039 	, PesqPict('NKG', 'NKG_CODDES')	, 15) 	//"Desp."
	TRCell():New( oSection1, "FATGER"	    ,	, STR0040 	, "!@", 10) 								//"FG"
	TRCell():New( oSection1, "PERCOB"	    ,	, STR0041 	, "!@", 5)									//"P"
	TRCell():New( oSection1, "NKG_QTDPER"	,	, STR0044 	, PesqPict('NKG', 'NKG_QTDPER')	, 20, , , "RIGHT", , "RIGHT" )	//"Qtd.Per."
	TRCell():New( oSection1, "NKG_QTDBAS"	,	, STR0034 	, PesqPict('NKG', 'NKG_QTDBAS')	, 20, , , "RIGHT", , "RIGHT" )	//"Qtd.Base"
	TRCell():New( oSection1, "NKG_PERRET"	,	, STR0045 	, PesqPict('NKG', 'NKG_PERRET')	, 10, , , "RIGHT", , "RIGHT" ) 	//"% Ret."
	TRCell():New( oSection1, "NKG_UMTAR"	,	, STR0047 	, PesqPict('NKG', 'NKG_UMTAR')	, 5)								//"UM"
	TRCell():New( oSection1, "NKG_QTDRET"	,	, STR0049 	, PesqPict('NKG', 'NKG_QTDRET')	, 20, , , "RIGHT", , "RIGHT" ) 	//"Qtd.Ret."
	
	oBreak1 := TRBreak():New( oSection1, "", STR0027, .f. )	//"Total"
	TRFunction():New(oSection1:Cell("NKG_QTDRET")	, Nil, "SUM" , oBreak1, , , , .f., .f. )
	
	oSection2 := TRSection():New( oReport, STR0026, ) 	//"Calculo de Serviços"
	
	TRCell():New( oSection2, "NKG_CODCTR"	,  	, STR0020 	, PesqPict('NKG', 'NKG_CODCTR')	, 20)	//"Contrato"
	TRCell():New( oSection2, "NKG_ITEMOV"	,  	, STR0021 	, PesqPict('NKG', 'NKG_ITEMOV')	, 20)	//"Seq.Calc"
	TRCell():New( oSection2, "NKG_CODROM"	,  	, STR0022 	, PesqPict('NKG', 'NKG_CODROM')	, 25)	//"Romaneio"
	TRCell():New( oSection2, "NKG_CODDEV"	,  	, STR0024 	, PesqPict('NKG', 'NKG_CODDEV')	, 15)	//"Dev."
	TRCell():New( oSection2, "NKG_LOJDEV"	,  	, STR0025 	, PesqPict('NKG', 'NKG_LOJDEV')	, 10)	//"Loj."
	TRCell():New( oSection2, "NKG_CODSAF"	, 	, STR0028 	, PesqPict('NKG', 'NKG_CODSAF')	, 20)	//"Safra"
	TRCell():New( oSection2, "NKG_CODPRO"	, 	, STR0029 	, PesqPict('NKG', 'NKG_CODPRO')	, 20)	//"Produto"
	TRCell():New( oSection2, "NKG_DOCSER"	,  	, STR0030 	, PesqPict('NKG', 'NKG_DOCSER')	, 10)	//"Ser"
	TRCell():New( oSection2, "NKG_DOCNUM"	,	, STR0031 	, PesqPict('NKG', 'NKG_DOCNUM')	, 25) 	//"Doc"
	TRCell():New( oSection2, "NKG_DOCEMI"	,  	, STR0032 	, "!@"	, 15)								//"Transação"
	TRCell():New( oSection2, "NKG_CODTSE"	,  	, STR0036 	, PesqPict('NKG', 'NKG_CODTSE')	, 15)	//"Tab.Ser"
	TRCell():New( oSection2, "NKG_CODDES"	,	, STR0039 	, PesqPict('NKG', 'NKG_CODDES')	, 15) 	//"Desp."
	TRCell():New( oSection2, "FATGER"	    ,	, STR0040 	, "!@", 10) 								//"FG"
	TRCell():New( oSection2, "PERCOB"	    ,	, STR0041 	, "!@", 5)									//"P"
	TRCell():New( oSection2, "NKG_QTDPER"	,	, STR0044 	, PesqPict('NKG', 'NKG_QTDPER')	, 20, , , "RIGHT", , "RIGHT" )	//"Qtd.Per."
	TRCell():New( oSection2, "NKG_QTDBAS"	,	, STR0034 	, PesqPict('NKG', 'NKG_QTDBAS')	, 20, , , "RIGHT", , "RIGHT" ) 	//"Qtd.Base"
	TRCell():New( oSection2, "NKG_VALTAR"	,	, STR0046 	, PesqPict('NKG', 'NKG_VALTAR')	, 20, , , "RIGHT", , "RIGHT" ) 	//"Val.Tar."
	TRCell():New( oSection2, "NKG_UMTAR"	,	, STR0047 	, PesqPict('NKG', 'NKG_UMTAR')	, 5)								//"UM"
	TRCell():New( oSection2, "NKG_VALSER"	,	, STR0048 	, PesqPict('NKG', 'NKG_VALSER')	, 20, , , "RIGHT", , "RIGHT" ) 	//"Val.Ser."
	
	oBreak2 := TRBreak():New( oSection2, "", STR0027, .f. )	//"Total"
	TRFunction():New(oSection2:Cell("NKG_VALSER")	, Nil, "SUM" , oBreak2, , , , .f., .f. )
	
Return( oReport )

/** {Protheus.doc} PrintReport
Rotina para impressão do cálculo de serviços

@param: 	Nil
@author: 	Bruna Fagundes Rocio
@since: 	05/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function PrintReport( oReport )
	Local oS1		:= oReport:Section( 1 )
	Local oS2		:= oReport:Section( 2 )
	Local nCount  := 0
	
	If oReport:Cancel()
		Return( Nil )
	EndIf
	
	// Realiza o calculo dos serviços
	OGA262CALC( {}, , , , .T., cPergSX1 )
	
	/************************************************************************************/
	/*******                                                                      *******/
	/*******                    IMPRIME CALCULO DE RETENÇÃO                       *******/
	/*******                                                                      *******/
	/************************************************************************************/
	
	If Len(aMovServR) > 0
		oS1:Init()
		oReport:PrintText(STR0019,(oReport:Row()),1100,CLR_BLACK) 	//"Calculo de Retenção"
		oReport:IncRow(100)
		For nCount := 1 to Len(aMovServR)
			
			oS1:Cell( "NKG_CODCTR"):SetValue( aMovServR[ nCount,  1])
			oS1:Cell( "NKG_ITEMOV"):SetValue( aMovServR[ nCount,  2]) 
			oS1:Cell( "NKG_CODROM"):SetValue( aMovServR[ nCount,  3]) 
			oS1:Cell( "NKG_CODDEV"):SetValue( aMovServR[ nCount,  4]) 
			oS1:Cell( "NKG_LOJDEV"):SetValue( aMovServR[ nCount,  5]) 
			oS1:Cell( "NKG_CODSAF"):SetValue( aMovServR[ nCount,  6]) 
			oS1:Cell( "NKG_CODPRO"):SetValue( aMovServR[ nCount,  7]) 
			oS1:Cell( "NKG_DOCSER"):SetValue( aMovServR[ nCount,  8])
			oS1:Cell( "NKG_DOCNUM"):SetValue( aMovServR[ nCount,  9])
			oS1:Cell( "NKG_DOCEMI"):SetValue( FormatDate(aMovServR[ nCount, 10]) )
			oS1:Cell( "NKG_CODTSE"):SetValue( aMovServR[ nCount, 11])
			oS1:Cell( "NKG_CODDES"):SetValue( aMovServR[ nCount, 12])
			oS1:Cell( "FATGER"):SetValue( GetFatoGer((aMovServR[ nCount, 13])))
			oS1:Cell( "PERCOB"):SetValue( GetPerCob(aMovServR[ nCount, 14]))
			oS1:Cell( "NKG_QTDPER"):SetValue( aMovServR[ nCount, 15])
			oS1:Cell( "NKG_QTDBAS"):SetValue( aMovServR[ nCount, 16])
			oS1:Cell( "NKG_PERRET"):SetValue( aMovServR[ nCount, 17])
			oS1:Cell( "NKG_UMTAR" ):SetValue( aMovServR[ nCount, 18])
			oS1:Cell( "NKG_QTDRET"):SetValue( aMovServR[ nCount, 19])
			
			oS1:PrintLine( )
			
		Next nCount
		oS1:Finish()
	Endif	
	
	/************************************************************************************/
	/*******                                                                      *******/
	/*******                    IMPRIME CALCULO DE SERVIÇOS                       *******/
	/*******                                                                      *******/
	/************************************************************************************/
	
	If Len(aMovServV) > 0 
		oS2:Init()	
		oReport:PrintText(STR0026,(oReport:Row()),1100,CLR_BLACK)	//"Calculo de Serviços"
		oReport:IncRow(100) 
		For nCount := 1 to Len(aMovServV)
			
			oS2:Cell( "NKG_CODCTR"):SetValue( aMovServV[ nCount,  1])
			oS2:Cell( "NKG_ITEMOV"):SetValue( aMovServV[ nCount,  2]) 
			oS2:Cell( "NKG_CODROM"):SetValue( aMovServV[ nCount,  3]) 
			oS2:Cell( "NKG_CODDEV"):SetValue( aMovServV[ nCount,  4]) 
			oS2:Cell( "NKG_LOJDEV"):SetValue( aMovServV[ nCount,  5]) 
			oS2:Cell( "NKG_CODSAF"):SetValue( aMovServV[ nCount,  6]) 
			oS2:Cell( "NKG_CODPRO"):SetValue( aMovServV[ nCount,  7]) 
			oS2:Cell( "NKG_DOCSER"):SetValue( aMovServV[ nCount,  8])
			oS2:Cell( "NKG_DOCNUM"):SetValue( aMovServV[ nCount,  9])
			oS2:Cell( "NKG_DOCEMI"):SetValue( FormatDate(aMovServV[ nCount, 10]) )
			oS2:Cell( "NKG_CODTSE"):SetValue( aMovServV[ nCount, 11])
			oS2:Cell( "NKG_CODDES"):SetValue( aMovServV[ nCount, 12])
			oS2:Cell( "FATGER"):SetValue( GetFatoGer(aMovServV[ nCount, 13]))
			oS2:Cell( "PERCOB"):SetValue( GetPerCob(aMovServV[ nCount, 14]))
			oS2:Cell( "NKG_QTDPER"):SetValue( aMovServV[ nCount, 15])
			oS2:Cell( "NKG_QTDBAS"):SetValue( aMovServV[ nCount, 16])
			oS2:Cell( "NKG_VALTAR"):SetValue( aMovServV[ nCount, 17])
			oS2:Cell( "NKG_UMTAR" ):SetValue( aMovServV[ nCount, 18])
			oS2:Cell( "NKG_VALSER"):SetValue( aMovServV[ nCount, 19])
			
			oS2:PrintLine( )
			
		Next nCount
		oS2:Show()
		oS2:Finish()
	Endif	
	
Return( )

/** {Protheus.doc} OGA262CALC
Rotina para cálculo de tarifas
@param:	aParams	- array com as perguntas do SX1 pré-preenchidas. Formato: { {"MV_PAR01", "VALOR"} , {"MV_PAR02", 99} }
							MV_PAR01	//"Contrato De"
							MV_PAR02	//"Contrato Até"	
							MV_PAR03	//"Entidade De"
							MV_PAR04	//"Loja De"
							MV_PAR05	//"Entidade Até"
							MV_PAR06	//"Loja Até"
							MV_PAR07	//"Tabela Tarifas de"
							MV_PAR08	//"Tabela Tarifas até"
							MV_PAR09	//"Tipo Despesa de"
							MV_PAR10	//"Tipo Despesa até"
							MV_PAR11	//"Produto De"
							MV_PAR12	//"Produto Ate"
							MV_PAR13	//"Safra De"
							MV_PAR14	//"Safra Ate"
							MV_PAR15	//"Data Movimento de"
							MV_PAR16	//"Data Movimento Ate"
							MV_PAR17	//"Doc. Origem"
							MV_PAR18	//"Serie Origem"
@author: 	Marlon Richard Trettin
@since: 	21/07/2015
@Uso: 		SIGAAGR 
*/
Function OGA262CALC( aParams, nQtSimul, dDTSimul, cTCSimul, lGeraArr, cPerg )
	Local oProcess
	Local lRet 		:= .T.
	Local nX 			:= 0
	Local aMatSX1  	:= {}
	Local aSaveSX1 	:= {} 
	Local bRotina  	:= { |lEnd| fProcCalc( nQtSimul, dDTSimul, cTCSimul, lGeraArr, @oProcess, @lEnd ) }
	Private cPergSX1	:= iIf( Empty( cPerg ), "OGA2620002", cPerg )
	Private cMVPAR	:= ""
	
	If ! Empty( aParams )
		
		// Cria as perguntas, caso não existam, e retorna o array com as mesmas
		aMatSX1 := AjustaSX1( cPergSX1 )
		
		// Carrega as perguntas mas não mostra a tela
		Pergunte( cPergSX1, .F. ) 
		
		// Carrega os parametros passados para função, pelo array aParams, nos parâmetros MV_PAR...
		dbSelectArea('SX1')
		dbSetOrder(1)
		For nX := 1 to Len( aParams )
			cMVPAR := aParams[ nX, 1 ]	// implementado assim porque o operador macro substituição (&) não aceita variáveis locais
			&(cMVPAR) := aParams[ nX, 2 ] 
			
			// Grava default no parametro SX1
			If dbSeek( cPergSX1 + SubStr( aParams[ nX, 1 ], 7, 2 ) )
				RecLock('SX1',.f.)
					SX1->X1_CNT01 := iIf( SX1->X1_TIPO == "D", DtoS( aParams[ nX, 2 ] ), aParams[ nX, 2 ] ) 
				msUnlock()	
			Endif
		Next nX
		
		// Abre a tela de parâmetros de perguntas
		If ! Pergunte( cPergSX1, .T. ) 
			Return( .F. )
		EndIf
	EndIf
		
	// Executa a função de cálculo
	oProcess := MsNewProcess():New( bRotina, STR0035, STR0033, .F. )  //"Cálculo de Serviços"###"Calculando Tarifa..."
	oProcess:Activate()
		
Return( .T. )

/** {Protheus.doc} fProcCalc
Rotina de processamento do cálculo de tarifas

@author: 	Bruna Fagundes Rocio
@since: 	01/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function fProcCalc( nQtSimul, dDTSimul, cTCSimul, lGeraArr, oProcess, lEnd )
	Local cAliasNJR    := GetNextAlias()
	Local cAliasNJM    := GetNextAlias()
	Local dInicioMov   := MV_PAR15
	Local dFinalMov    := MV_PAR16
	Local cDocOri      := MV_PAR17 
	Local cSerOri      := MV_PAR18
	Local dFirstEntC   := ""
	Local cFiltroNJR   := ""
	Local cFiltroNKQ   := ""
	lOCAL lSimula      := .f.
	Local lGeraNKG     := .f.
	Local aDRetSimul   := {}
	Local nRecCount    := 0

	cFiltroNJR += " AND NJR_CODCTR >= '" + iIf( Empty( MV_PAR01 ), Replicate( " ", TamSX3("NJR_CODCTR")[1] ), MV_PAR01 ) + "'" 
	cFiltroNJR += " AND NJR_CODCTR <= '" + iIf( Empty( MV_PAR02 ), Replicate( "Z", TamSX3("NJR_CODCTR")[1] ), MV_PAR02 ) + "'"
	cFiltroNJR += " AND NJR_CODENT >= '" + iIf( Empty( MV_PAR03 ), Replicate( " ", TamSX3("NJR_CODENT")[1] ), MV_PAR03 ) + "'"
	cFiltroNJR += " AND NJR_CODENT <= '" + iIf( Empty( MV_PAR05 ), Replicate( "Z", TamSX3("NJR_CODENT")[1] ), MV_PAR05 ) + "'"
	cFiltroNJR += " AND NJR_LOJENT >= '" + iIf( Empty( MV_PAR04 ), Replicate( " ", TamSX3("NJR_LOJENT")[1] ), MV_PAR04 ) + "'"
	cFiltroNJR += " AND NJR_LOJENT <= '" + iIf( Empty( MV_PAR06 ), Replicate( "Z", TamSX3("NJR_LOJENT")[1] ), MV_PAR06 ) + "'"
	cFiltroNJR += " AND NJR_CODTSE >= '" + iIf( Empty( MV_PAR07 ), Replicate( " ", TamSX3("NJR_CODTSE")[1] ), MV_PAR07 ) + "'"
	cFiltroNJR += " AND NJR_CODTSE <= '" + iIf( Empty( MV_PAR08 ), Replicate( "Z", TamSX3("NJR_CODTSE")[1] ), MV_PAR08 ) + "'"
	cFiltroNJR += " AND NJR_CODPRO >= '" + iIf( Empty( MV_PAR11 ), Replicate( " ", TamSX3("NJR_CODPRO")[1] ), MV_PAR11 ) + "'"
	cFiltroNJR += " AND NJR_CODPRO <= '" + iIf( Empty( MV_PAR12 ), Replicate( "Z", TamSX3("NJR_CODPRO")[1] ), MV_PAR12 ) + "'"
	cFiltroNJR += " AND NJR_CODSAF >= '" + iIf( Empty( MV_PAR13 ), Replicate( " ", TamSX3("NJR_CODSAF")[1] ), MV_PAR13 ) + "'"
	cFiltroNJR += " AND NJR_CODSAF <= '" + iIf( Empty( MV_PAR14 ), Replicate( "Z", TamSX3("NJR_CODSAF")[1] ), MV_PAR14 ) + "'"	
	cFiltroNJR := "%" + cFiltroNJR + "%"	 
	
	cFiltroNKQ += " AND NKQ_CODDES >= '" + iIf( Empty( MV_PAR09 ), Replicate( " ", TamSX3("NKQ_CODDES")[1] ), MV_PAR09 ) + "'" 
	cFiltroNKQ += " AND NKQ_CODDES <= '" + iIf( Empty( MV_PAR10 ), Replicate( "Z", TamSX3("NKQ_CODDES")[1] ), MV_PAR10 ) + "'"		
	cFiltroNKQ := "%" + cFiltroNKQ + "%"	 	
	
	//Query Contratos
	BeginSql Alias cAliasNJR
		SELECT *
		  FROM %Table:NJR% NJR
		 WHERE NJR.%notDel%
		   AND NJR_FILIAL  = %XFilial:NJR%
		   AND NJR_TIPO    = '3' //Depósito de 3
		   %exp:cFiltroNJR% 
	EndSQL
	
	DbSelectArea( cAliasNJR )
	Count to nRecCount
	oProcess:SetRegua1( nRecCount )

	(cAliasNJR)->( DbGoTop() )
	While  ! (cAliasNJR)->( Eof() )  
		
		oProcess:IncRegua1( OemToAnsi( STR0033 + " " + STR0020 ) +" ["+ (cAliasNJR)->NJR_CODCTR +"]" ) //"Calculando Tarifa..."##" Contrato"##" [999999]" 
		
		If Empty( (cAliasNJR)->NJR_CODTSE )
			(cAliasNJR)->( dbSkip() )
			Loop
		Endif
		
		BeginSql Alias cAliasNJM
			SELECT NJM.*, NJJ.*
			  FROM %Table:NJM% NJM
			 INNER JOIN %Table:NJJ% NJJ 
			    ON NJJ.%notDel%
			   AND NJJ.NJJ_FILIAL  = %xFilial:NJJ%
			   AND NJJ.NJJ_CODROM  = NJM.NJM_CODROM
			   AND NJJ.NJJ_STATUS  = '3' //Confirmado
			   AND NJJ.NJJ_TIPENT <> '3'
			 WHERE NJM.%notDel%
			   AND NJM.NJM_FILIAL  = %XFilial:NJM% 
			   AND NJM.NJM_CODCTR  = %exp:(cAliasNJR)->NJR_CODCTR%
			   AND NJM.NJM_QTDFCO  > 0 	
			   AND NJM.NJM_DTRANS <= %exp:dFinalMov%	
			 ORDER BY NJM.NJM_DTRANS, NJM.NJM_CODROM 	      
		EndSQL
//			 ORDER BY NJM.NJM_CODROM, NJM.NJM_CODCTR 	      
		dbSelectArea( cAliasNJM )
		Count to nRecCount
		oProcess:SetRegua2( nRecCount )
		
		(cAliasNJM)->( DbGoTop() )
		If ! (cAliasNJM)->( Eof() ) 
			dFirstEntC := (cAliasNJM)->NJM_DTRANS
		Endif		   
		
		If !Empty(nQtSimul) .and. !Empty(dDTSimul) .and. cTCSimul $ "0|2"
			lSimula  := .T. 
			lGeraNKG := .T.
		endif
		
		// percorrer os registros de comercialização para o contrato; deve ignorar os que sejam do tipo 3 = Retenção 				
		While ! (cAliasNJM)->( Eof() )   
			
			oProcess:IncRegua2( OemToAnsi( STR0051 + "... " + STR0022 ) +" ["+ (cAliasNJM)->NJM_CODROM +"]" ) //"Processando"##"... "##"Romaneio"##" [999999]" 
			OGA262TARIF( cAliasNJR, cAliasNJM, dFirstEntC, dInicioMov, dFinalMov, cFiltroNKQ, lGeraArr, lSimula, cDocOri, cSerOri )
			
			(cAliasNJM)->( dbSkip() )
		EndDo //Fim laço NJM	
		(cAliasNJM)->( DbCloseArea() )
		
		// verificar se tem simulação, nesta situação será o cálculo de um contrato por vez
		If ! Empty(nQtSimul) .and. ! Empty(dDTSimul) .and. cTCSimul $ "0|2"
			//Buscar notas de origem com saldo para retornar e guardar na aDRetSimul 
			aDRetSimul := fSelecNFOri( cAliasNJR, nQtSimul )
			
			If Len( aDRetSimul ) > 0 
				lGeraNKG   := .T.
				oProcess:SetRegua2( 0 )
				oProcess:IncRegua2( OemToAnsi( STR0042 ) ) //"Simulando Cálculo de Serviços..." 
				
				aDRetSimul := A262SIMUL(cAliasNJR, nQtSimul, dDTSimul, cTCSimul, dFirstEntC, dInicioMov, dFinalMov, cFiltroNKQ, lGeraArr, lGeraNKG, aDRetSimul )
			EndIf
		EndIf
		
		(cAliasNJR)->( dbSkip() )		
	EndDo //Fim laço NJR
	(cAliasNJR)->( dbCloseArea() )
	
Return ( .T. )


/** {Protheus.doc} OGA262TARIF
Rotina para calculo das tarifas sobre serviço

@param: 	pcAliasNJR    -> Recebe ponteiro da NJR Contrato
			pcAliasNJM    -> Recebe ponteiro da NJM e NJJ Comercialização Romaneio e Romaneio 
			dFirstEnt		-> Recebe data da primeira entrega para o contrato 
			dInicioMov		-> Recebe data inicio seleção
			dFinalMov		-> Recebe data final  seleção 
			cFiltroSer		-> Recebe filtros para a Tabela NKQ Tarifas de Serviços 
			lGeraArr		-> Receber flag indica se deve gerar array para impressão
			lSimula		-> Receber flag indica se está em uma simulação
@return:	NIL
@author: 	Bruna Fagundes Rocio
@since: 	01/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA262TARIF( pcAliasNJR, pcAliasNJM, dFirstEnt, dInicioMov, dFinalMov, cFiltroSer, lGeraArr, plSimula, cDocOri, cSerOri )
	Local cAliasNKG    := GetNextAlias()
	Local cAliasNKQ    := GetNextAlias()
	Local cAliasSD2    := GetNextAlias()
	
	Local dLastCalc 
	Local dNextCal
	local dDTrans
	Local dIniPerCalc
	Local dFimCaren
	Local dIni1aEntr
	Local nTarifa      := 0.00
	Local nTotRom      := 0.00
	Local nPesoRom     := 0
	Local nFatMul      := 1
	Local nPer         := 0
	Local nValTar      := 0
	Local aCalcPer     := {}
	Local nQuant       := 0.00
	Local nX           := 0 
	Local nS           := 0
	Local lPerVal      := .T.
	Local qtPerAnt     := 0.00
	Local aNotasRet    := {}
	Local nVezes       := 0
	
	Private aPeriodos  := {}
	Private cEntDev    := ""
	Private cLojDev    := ""
	
	Default cDocOri	:= Space( TamSX3("NJM_DOCNUM")[1] )
	Default cSerOri	:= Space( TamSX3("NJM_DOCSER")[1] )
	
	BeginSql Alias cAliasNKQ
		SELECT *
		  FROM %Table:NKQ% NKQ
		 WHERE NKQ.%notDel%
		   AND NKQ_FILIAL  = %xFilial:NKQ%
		   AND NKQ_CODTSE  = %exp:(pcAliasNJR)->NJR_CODTSE%
		   AND NKQ_ATIVO   = '1'
		   %exp:cFiltroSer% 
		 ORDER BY NKQ_ORDEM		   
	EndSQL	
	
	DbSelectArea( cAliasNKQ )
	(cAliasNKQ)->( DbGoTop() )	
	While ! (cAliasNKQ)->( Eof() ) 
		
		/* NKQ_FATGER			   0= Entrada				1= Saída		      2= Saldo  */
		
		If   ( ( (cAliasNKQ)->NKQ_CONFIS = '1' .And. (pcAliasNJM)->NJJ_TIPENT = '0' ); 		//NJJ_TIPENT 0=Fisico
		  .Or. ( (cAliasNKQ)->NKQ_CONSIM = '1' .And. (pcAliasNJM)->NJJ_TIPENT = '2' ) ); 	//NJJ_TIPENT 2=Simbolico
		.And.( ( (cAliasNKQ)->NKQ_FATGER = '0' .And. (pcAliasNJM)->NJJ_TIPO   = '3' );		//NJJ_TIPO 3= (E) Entrada para Deposito
		  .Or. ( (cAliasNKQ)->NKQ_FATGER = '1' .And. (pcAliasNJM)->NJJ_TIPO   = '6' );		//NJJ_TIPO 6= (S) Devolucao de Deposito  
		  .Or. ( (cAliasNKQ)->NKQ_FATGER = '2' .And. (pcAliasNJM)->NJJ_TIPO   = '3' ) )		//NJJ_TIPO 3= (E) Entrada para Deposito
			
			/* verificar qual o último movimento para a tarifa na NKG e salvar a maior data encontrada em uma variável */
			
			BeginSql Alias cAliasNKG
				SELECT MAX(NKG_DATFIM) as dQLastCalc
				  FROM %Table:NKG% NKG
				 WHERE NKG.%notDel%
				   AND NKG_FILIAL = %XFilial:NKG%
				   AND NKG_CODROM = %exp:(pcAliasNJM)->NJM_CODROM%
				   AND NKG_ITEROM = %exp:(pcAliasNJM)->NJM_ITEROM%
				   AND NKG_CODTSE = %exp:(cAliasNKQ)->NKQ_CODTSE%
				   AND NKG_ITETSE = %exp:(cAliasNKQ)->NKQ_ITETSE%
			EndSQL
			
			dbSelectArea( cAliasNKG )
			(cAliasNKG)->(dbGoTop())
			
			dLastCalc := Nil		
			if 	!empty(( cAliasNKG )->dQLastCalc)
				dLastCalc := ( cAliasNKG )->dQLastCalc
			endif				
			(cAliasNKG)->( dbCloseArea() )
			
			/* se a tarifa já tiver calculada, nao é necessário continuar, 
			   Exceção: só quando o fator gerador for 2-Saldo, e a data fim for maior que o último cálculo */
//			dbSelectArea( cAliasNKQ )
			
			If .Not. ( ! Empty(dLastCalc) .And. ( dLastCalc >= DtoS( dFinalMov ) .Or. (cAliasNKQ)->NKQ_FATGER $ "0|1" ) )    
				
				////////////////////////////////////////////////////////////
				/// FATO GERADOR = ENTRADA                               ///
				////////////////////////////////////////////////////////////
				If (cAliasNKQ)->NKQ_FATGER = "0" //0=Entrada
					
					cEntDev := (pcAliasNJR)->NJR_CODENT
					cLojDev := (pcAliasNJR)->NJR_LOJENT
					
					If StoD( (pcAliasNJM)->NJM_DTRANS)  < dInicioMov //data movimento de
						(cAliasNKQ)->( DbSkip() )
						Loop
					EndIf	 
					
					// Se o parametro foi marcado para calcular somente para uma Nota fiscal
					If ! Empty( cDocOri ) .And. ! Empty( cSerOri )
						If (pcAliasNJM)->( NJM_DOCNUM + NJM_DOCSER ) <> cDocOri + cSerOri
							(cAliasNKQ)->( DbSkip() )
							Loop
						EndIf
					EndIf
					
					// Calcular a data fim conforme a periodicidade							
					aCalcPer := fCalcPer( cAliasNKQ, , (pcAliasNJM)->NJM_DTRANS, , 1, dFinalMov )		
					
					dNextCal := aCalcPer[1]
					
					If dNextCal > dFinalMov
						// --- ir para próximo registro NKQ
						(cAliasNKQ)->( DbSkip() )
						Loop
					Endif			
					
					// verificar se tem tarifa por resultado de análise
					nTarifa := fTarAnalise( cAliasNKQ, (pcAliasNJM)->NJM_CODROM )
					
					If nTarifa = 0
						If (cAliasNKQ)->NKQ_TIPCOB = '0' // 0=Valor 
							nTarifa := (cAliasNKQ)->NKQ_VALTAR
						Else
							nTarifa := (cAliasNKQ)->NKQ_PERRET
						EndIf
					EndIf
					
					If  (cAliasNKQ)->NKQ_FATMUL = '0'  // 0-Peso
						If (cAliasNKQ)->NKQ_TIPPES = '0'  // 0-Líquido
							nPesoRom := (pcAliasNJM)->NJM_QTDFCO
						Else
							/* neste caso é Peso Bruto, porém é necesssário ratear o valor de 
							   NJJ_PSSUBT entre todos os registros de comercialização do romaneio */
							/** Rateio: ler todos registros da NJM do mesmo romaneio, tomando cuidado para não
								desposicionar a NJM que já está lida  */
							
							nTotRom := 0 //Zera acumulador
							dbSelectArea('NJM')
							dbSetOrder(1)
							NJM->( dbSeek( xFilial('NJM') + (pcAliasNJM)->NJM_CODROM ) )
							While ! NJM->( Eof() ) .And. NJM->( NJM_FILIAL + NJM_CODROM ) == xFilial('NJM') + (pcAliasNJM)->NJM_CODROM
								nTotRom += NJM->NJM_QTDFCO
								NJM->( DbSkip() )	
							EndDo
							
//							dbSelectArea( pcAliasNJM )
							nPesoRom := (pcAliasNJM)->NJJ_PSSUBT * ( (pcAliasNJM)->NJM_QTDFCO / nTotRom )	// rateio do peso bruto 
						Endif	
					EndIf
					
					nFatMul := 1
					
					If (cAliasNKQ)->NKQ_TIPCOB = '0' // 0=Valor
						nFatMul := AGRX001( (pcAliasNJM)->NJJ_UM1PRO , (cAliasNKQ)->NKQ_UMTAR, nPesoRom )
					Else
						nFatMul := nPesoRom 
					Endif
					
					If (cAliasNKQ)->NKQ_TIPCOB = '0' // 0=Valor 
						nValTar := nTarifa * nFatMul
					Else // 1=Retenção
						nValTar := (nTarifa * nFatMul) / 100   
					EndIf 
					
					If nValTar > 0
						dIniPer := StoD( (pcAliasNJM)->NJM_DTRANS )
						dFimPer := dNextCal
						nPer    := 1
						
						fGravaNKG( cAliasNKQ, pcAliasNJM, pcAliasNJR, nTarifa, nFatMul, dIniPer, dFimPer, nPer, nValTar, , , lGeraArr,.F.)	
					EndIf					
					//Fim Fato Gerador Entrada	
					
				////////////////////////////////////////////////////////////
				/// FATO GERADOR = SAIDA                                 ///
				////////////////////////////////////////////////////////////
				ElseIf (cAliasNKQ)->NKQ_FATGER = "1"     // 1-Saída
					
					If StoD( (pcAliasNJM)->NJM_DTRANS ) >= dInicioMov //data movimento de
						// verificar a carência, quando o tipo de carência for 1a entrega 
						If    (cAliasNKQ)->NKQ_TIPCAR         = '0' // 0-primeira entrega
							dIni1aEntr := fCalcDtIni( cAliasNKQ, dFirstEnt )
							
							if StoD( (pcAliasNJM)->NJM_DTRANS ) < dIni1aEntr
								// --- ir para próximo registro NKQ
								(cAliasNKQ)->( DbSkip() )
								Loop
							endif	
						EndIf
						
/*	
//* **MARLON** - Trecho abaixo comentado porque é errado buscar a NF simplesmente pelo código do cliente
						// Buscar as notas de origem, pois as saídas dependem das origens, para períodos, carência, classificação, etc.
						dbSelectArea('NJ0')
						dbSetOrder( 1 )
						If dbSeek( xFilial( "NJ0" ) + (pcAliasNJM)->NJM_CODENT + (pcAliasNJM)->NJM_LOJENT ) 
							
							dbSelectArea('SF2')
							dbSetOrder(2)
							If dbSeek( xFilial('SF2') + NJ0->NJ0_CODCLI + NJ0->NJ0_LOJCLI + (pcAliasNJM)->NJM_DOCNUM + (pcAliasNJM)->NJM_DOCSER)
*/
						DbSelectArea( "SC5" )
						DbSetOrder( 1 ) //C5_FILIAL+C5_NUM
						If DbSeek( xFilial( "SC5" ) + (pcAliasNJM)->( NJM_PEDIDO ) )
							
							DbSelectArea( "SF2" )
							DbSetOrder( 1 ) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
							If DbSeek( xFilial( "SF2" ) + SC5->( C5_NOTA + C5_SERIE + C5_CLIENTE + C5_LOJACLI ) )								
								
								cEntDev := (pcAliasNJR)->NJR_CODENT
								cLojDev := (pcAliasNJR)->NJR_LOJENT	
								
								// Necessário tratar transferencia Origem e destino, não está fazendo ainda.... incompleto
								If (pcAliasNJM)->NJM_TRSERV $ '1|2' // NJM_TRSERV    0=Não;1=Tarifa Origem;2=Tarifa Destino
									
									//Buscar entidade devedora
									dbSelectArea('NJJ')
									dbSetOrder(1)
									If dbSeek( (pcAliasNJM)->NJJ_FILIAL + (pcAliasNJM)->NJJ_ROMREL ) 
										cEntDev := NJJ->NJJ_CODENT
										cLojDev := NJJ->NJJ_LOJENT		
									Endif								
								Endif
								
								/*ler SD2 	ITENS DA NOTA FISCAL SAÍDA/RETORNO, 'n' registro    		*/			
								BeginSql Alias cAliasSD2
									SELECT *
									  FROM %Table:SD2% SD2
									 WHERE SD2.%notDel%
									   AND D2_FILIAL  = %XFilial:SD2%
									   AND D2_DOC     = %exp:SF2->F2_DOC%
									   AND D2_SERIE   = %exp:SF2->F2_SERIE%
									   AND D2_CLIENTE = %exp:SF2->F2_CLIENTE%
									   AND D2_LOJA    = %exp:SF2->F2_LOJA%
								EndSQL
								
								dbSelectArea( cAliasSD2 ) // ITENS DA NOTA DE SAÍDA 
								While ! (cAliasSD2)->( Eof() )  
									
									// Se o parametro foi marcado para calcular somente para uma Nota fiscal
									If ! Empty( cDocOri ) .And. ! Empty( cSerOri )
										If (cAliasSD2)->( D2_NFORI + D2_SERIORI ) <> cDocOri + cSerOri
											(cAliasSD2)->( DbSkip() )
											Loop
										EndIf
									EndIf
									
									dbSelectArea( "SD1" )  // ITENS DA NOTA DE ENTRADA ORIGINAL
									dbSetOrder( 1 )
									If dbSeek( xFilial( "SD1" ) + (cAliasSD2)->( D2_NFORI + D2_SERIORI + D2_CLIENTE + D2_LOJA + D2_COD + D2_ITEMORI ) ) 
										
										/***---------------------------------------------------
											A leitura abaixo utiliza um espelho da tabela NJM,
											já posicionada com o alias pcAliasNJM.
											Ao manutenir esse código favor dar atenção a essa
											interação, pois, afeta toda a criação de movimentos
											para fato gerador de saída.
										----------------------------------------------------***/
										dbSelectArea('NJM')
										dbSetOrder(1)
										If NJM->( dbSeek( xFilial('NJM') + SD1->( D1_CODROM + D1_ITEROM ) ) )
											If (cAliasNKQ)->NKQ_TIPCAR  == '1' // 1=cada entrega
												dIniPerCalc := fCalcDtIni ( cAliasNKQ, DtoS( NJM->NJM_DTRANS ) )
												
												// verificar a carência, quando o tipo de carência for a Cada Entrega 
												if StoD( (pcAliasNJM)->NJM_DTRANS ) <  dIniPerCalc
													// --- ir para próximo registro SD2
													(cAliasSD2)->( DbSkip() )
													Loop
												endif
											else 
												// carencia pela 1a entrega, porém não poderia calcular antes da própria entrega acontecer
												If 	dIni1aEntr > NJM->NJM_DTRANS
													dIniPerCalc := dIni1aEntr  
												Else 
													dIniPerCalc := NJM->NJM_DTRANS
												Endif			
											EndIf
											
											// calcular a data fim conforme a periodicidade																						
											aCalcPer := fCalcPer( cAliasNKQ, , DtoS( dIniPerCalc ), StoD( (pcAliasNJM)->NJM_DTRANS ), 2, dFinalMov )	
											
											nPer     := aCalcPer[2]
											
											If nPer = 0	//  --- ir para próximo registro SD2
												(cAliasSD2)->( DbSkip() )
												Loop
											EndIf
											
											// verificar se tem tarifa por resultado de análise
											nTarifa := fTarAnalise( cAliasNKQ, NJM->NJM_CODROM )   // este da NJM registro é de origem 
											
											If nTarifa = 0
												If (cAliasNKQ)->NKQ_TIPCOB = '0' // 0=Valor
													nTarifa := (cAliasNKQ)->NKQ_VALTAR
												ELSE
													nTarifa := (cAliasNKQ)->NKQ_PERRET
												EndIf
											EndIf
											
											// verificar a base de cálculo 
											nFatMul := 1
											
											If  (cAliasNKQ)->NKQ_FATMUL = '0'  // 0-Peso
												If (cAliasNKQ)->NKQ_TIPPES = '1' .and. NJM->NJM_QTDFCO > 0 // 1-Peso Bruto
													
													dbSelectArea('NJJ')
													dbSetOrder(1)
													nPesoBruto := 0
													If( dbSeek( xFilial('NJJ') + SD1->D1_CODROM))
														nPesoBruto := NJJ->NJJ_PSSUBT 
													Endif											    
													
													nPesoRom := (nPesoBruto * ( NJM->NJM_PERDIV / 100 )) * ( (cAliasSD2)->D2_QUANT / NJM->NJM_QTDFCO )  
												Else  
													nPesoRom := (cAliasSD2)->D2_QUANT
												Endif    
												
												If (cAliasNKQ)->NKQ_TIPCOB = '0' // 0=Valor
													nFatMul := AGRX001( (pcAliasNJM)->NJJ_UM1PRO , (cAliasNKQ)->NKQ_UMTAR, nPesoRom)
												Else
													nFatMul := nPesoRom
												EndIf
											EndIf
											
											If (cAliasNKQ)->NKQ_TIPCOB = '0' // 0=Valor
												nValTar := nTarifa * nFatMul
											Else                   // 1=Retenção, na saída a base será 100% menos - o % retenção
												nValTar := (nTarifa * nFatMul) / (100 - nTarifa)  
											EndIf 
											
											If (cAliasNKQ)->NKQ_FATMPE = '0' // 0=Qt.Períodos
												nValTar := nValTar * nPer
											EndIf
											
											//Se valor tarifa > 0 então cria movimento	
											If nValTar > 0 
												dIniPer := NJM->NJM_DTRANS
												dFimPer := StoD( (pcAliasNJM)->NJM_DTRANS )
												
												//Criação NKG
												fGravaNKG( cAliasNKQ, pcAliasNJM, pcAliasNJR, nTarifa, nFatMul, dIniPer, dFimPer, nPer, nValTar, NJM->NJM_DOCSER, NJM->NJM_DOCNUM, lGeraArr,.F. )
												
											EndIf				
											
											//NJM->( DbSkip() )							
										EndIf											
									EndIf
									
									(cAliasSD2)->( DbSkip() )										    
								EndDo //Fim laço SD2
								(cAliasSD2)->( dbCloseArea() )
								
							Endif
						Endif								
					EndIf			       
					// Fim Fato Gerador Saida    
				
				////////////////////////////////////////////////////////////
				/// FATO GERADOR = SALDO                                 ///
				////////////////////////////////////////////////////////////
				ElseIf (cAliasNKQ)->NKQ_FATGER = "2"     // 2-Saldo 
					
					cEntDev := (pcAliasNJR)->NJR_CODENT
					cLojDev := (pcAliasNJR)->NJR_LOJENT
					
					// Se o parametro foi marcado para calcular somente para uma Nota fiscal
					If ! Empty( cDocOri ) .And. ! Empty( cSerOri )
						If (pcAliasNJM)->( NJM_DOCNUM + NJM_DOCSER ) <> cDocOri + cSerOri
							(cAliasNKQ)->( DbSkip() )
							Loop
						EndIf
					EndIf
					
					
					If   (cAliasNKQ)->NKQ_TIPCAR   = '0' // 0-primeira entrega
					    dFimCaren := fGetSldCar(dFirstEnt, ( cAliasNKQ )->NKQ_DIACAR, ( cAliasNKQ )->NKQ_COTCAR /*Novo parametro - Dias ou Quinzena*/)
					Else
						// Data final de carencia, considerando dias corridos
						dFimCaren := fGetSldCar((pcAliasNJM)->NJM_DTRANS, ( cAliasNKQ )->NKQ_DIACAR, ( cAliasNKQ )->NKQ_COTCAR /*Novo parametro - Dias ou Quinzena*/)
					EndIf   
					
										
					// calcular todos os períodos para a entrega 			
					aCalcPer := fCalcPer( cAliasNKQ, pcAliasNJM, (pcAliasNJM)->NJM_DTRANS, dFinalMov, 3, dFinalMov) 
					
					dNextCal := aCalcPer[1]   
					
					// Verificar se tem retenção já calculadas para esta nota 
					aNotasRet := X262NOTA( (pcAliasNJM)->NJM_CODCTR, (pcAliasNJM)->NJM_DOCNUM, (pcAliasNJM)->NJM_DOCSER )
					
					If (cAliasNKQ)->NKQ_PERCOB = '0' // diario -> criar os períodos
						fPerDiario (pcAliasNJM, aNotasRet, dFinalMov, dFimCaren)
					EndIf 
					
					// Procura todas as NFs de Saída que tiveram como origem a NF de Entrada a Depósito do romaneio posicionado em pcAliasNJM
					dbSelectArea( 'SD2' ) // ITENS DA NOTA DE SAÍDA 
					dbSetOrder( 10 )
					dbSeek( xFilial( 'SD2' ) + (pcAliasNJM)->NJM_DOCNUM + (pcAliasNJM)->NJM_DOCSER )
					While ! SD2->( Eof() ) ;
					.And. SD2->( D2_FILIAL + D2_NFORI + D2_SERIORI ) == xFilial("SD2") + (pcAliasNJM)->NJM_DOCNUM + (pcAliasNJM)->NJM_DOCSER
						
						If LEN(aPeriodos) > 0 .And. SD2->D2_EMISSAO <= dFinalMov
							nVezes := LEN(aPeriodos)
							
							For nX := 1 to nVezes
								If (cAliasNKQ)->NKQ_PERCOB = '0' // diario
									if aPeriodos[ nX, 1] >= SD2->D2_EMISSAO  
								   		aPeriodos[ nX, 3] := aPeriodos[ nX, 3] - SD2->D2_QUANT		
									endif
								else 
									If   ( dFimCaren >= aPeriodos[ nX, 1] .and. dFimCaren <= aPeriodos[ nX, 2] .and. dFimCaren >= SD2->D2_EMISSAO .and. (cAliasNKQ)->NKQ_PERCOB <> '0' .and. (cAliasNKQ)->NKQ_DIACAR > 0) ;
									.or. (aPeriodos[ nX, 2] > SD2->D2_EMISSAO .and. (cAliasNKQ)->NKQ_PEPARC = '0') ; // tarifa livre  0 – Livre 1 – Cheia 2 – Proporcional
									.or. (aPeriodos[ nX, 1] > SD2->D2_EMISSAO .and. (cAliasNKQ)->NKQ_PEPARC $ '1|2') // tarifa cheia - Atenção Proporcional não pode utilizar - tem validação no cadastro
										aPeriodos[ nX, 3] := aPeriodos[ nX, 3] - SD2->D2_QUANT					
									Endif
								
								endif
							Next nX
						EndIf
								 
						SD2->( DbSkip() )
					EndDo         
					
					// VERIFICAR SE TEM RETENÇÕES JÁ CALCULADAS
					For nS := 1 to Len( aNotasRet )
						
						nQuant	 := aNotasRet[ nS, 2 ]
						dDtrans := StoD(aNotasRet[ nS, 1 ])
						
						If LEN(aPeriodos) > 0 .And. dDtrans <= dFinalMov
							nVezes := LEN(aPeriodos)
							
							For nX := 1 to nVezes
								If (cAliasNKQ)->NKQ_PERCOB = '0' // diario
								
									if aPeriodos[ nX, 1] >= dDtrans 
								   		aPeriodos[ nX, 3] := aPeriodos[ nX, 3] - nQuant		
									endif
								else
									If   (dFimCaren >= aPeriodos[ nX, 1] .and. dFimCaren <= aPeriodos[ nX, 2] .and. dFimCaren >= dDtrans .and. (cAliasNKQ)->NKQ_PERCOB <> '0'  .and. ( cAliasNKQ )->NKQ_DIACAR > 0 ) ;
									.or. (aPeriodos[ nX, 2] > dDtrans .and. (cAliasNKQ)->NKQ_PEPARC = '0') ; // tarifa livre  0 – Livre 1 – Cheia 2 – Proporcional
									.Or. (aPeriodos[ nX, 1] > dDtrans .and. (cAliasNKQ)->NKQ_PEPARC $ '1|2') // tarifa cheia - Atenção Proporcional não pode utilizar - tem validação no cadastro
										aPeriodos[ nX, 3] := aPeriodos[ nX, 3] - nQuant		
									Endif
								endif 
							Next nX
						endif
					Next nS
					
					/*********/
				
					If LEN(aPeriodos) > 0
						qtperAnt := 0
						
						For nX := 1 to LEN(aPeriodos)
							If (cAliasNKQ)->NKQ_DESCPE = '1' .And. (cAliasNKQ)->NKQ_TIPCOB = '1' //Sim##Peso 
								aPeriodos[ nX, 3] -= qtPerAnt
							Endif		 
							If aPeriodos[ nX, 3] >= 0
								lPerVal := .T.	
								
								// verificar a carência E se os períodos são maiores que último cálculo
								If   (cAliasNKQ)->NKQ_TIPCAR   = '0' // 0-primeira entrega
									dIniPerCalc := fCalcDtIni( cAliasNKQ, dFirstEnt )
								Else
									dIniPerCalc := fCalcDtIni( cAliasNKQ, (pcAliasNJM)->NJM_DTRANS )
								EndIf    
								                         
								
								
								If   aPeriodos[ nX, 2] < dIniPerCalc ;
								.Or. ( ! Empty(dLastCalc) .And. DtoS( aPeriodos[ nX, 2] ) <= dLastCalc );
								.Or. ( (cAliasNKQ)->NKQ_PERCOB == '0' .and. aPeriodos[ nX, 2] = dIniPerCalc )  // Filtro colocado em atendimento ao chamado TUWZJY em 05/04/2016
									//--- ir para próximo registro WT
									lPerVal := .F. 
								EndIf
								
								/*
								If   aPeriodos[ nX, 2] < dIniPerCalc ;
								.Or. ( ! Empty(dLastCalc) .And. DtoS( aPeriodos[ nX, 2] ) <= dLastCalc )
									//--- ir para próximo registro WT
									lPerVal := .F. 
								EndIf
								*/
								IF lPerVal
									// valor tarifa  
									If (cAliasNKQ)->NKQ_TIPCOB  = '0' // 0=Valor 
										nTarifa := (cAliasNKQ)->NKQ_VALTAR
									ELSE
										nTarifa := (cAliasNKQ)->NKQ_PERRET
									EndIf
									
									// verificar a base de cálculo 
									nFatMul := 1
									
									If  (cAliasNKQ)->NKQ_FATMUL   = '0'  // 0-Peso
										nPesoRom := aPeriodos[ nX, 3]
										
										If (cAliasNKQ)->NKQ_TIPCOB = '0' // 0=Valor 
											nFatMul := AGRX001( (pcAliasNJM)->NJJ_UM1PRO , (cAliasNKQ)->NKQ_UMTAR, nPesoRom )
										Else
											nFatMul := nPesoRom 
										EndIf
									EndIf
									
									If (cAliasNKQ)->NKQ_TIPCOB = '0' // 0=Valor 
										nValTar :=  nTarifa * nFatMul
									ELSE                   // 1=Retenção
										nValTar := (nTarifa * nFatMul) / 100   
									EndIf 
									
									nPer := 1      // saldo sempre será 1 período
									If (cAliasNKQ)->NKQ_FATMPE = '0' /* Qt Periodos = 0 */ ;  
									.And. (cAliasNKQ)->NKQ_PERCOB = '0' // diario
										nPer    := aPeriodos[ nX, 2] - aPeriodos[ nX, 1] 											   
										nValTar := nValTar * nPer
									EndIf
									
									If nValTar > 0 
										qtPerAnt += nValTar
										dIniPer  := aPeriodos[ nX, 1]
										dFimPer  := aPeriodos[ nX, 2]
										
										fGravaNKG( cAliasNKQ , pcAliasNJM , pcAliasNJR, nTarifa, nFatMul, dIniPer, dFimPer, nPer, nValTar, , , lGeraArr,plSimula) 										
									EndIf	
									
								Endif								
							Endif
						Next nX 							
					Endif
					
					// Fim Fato Gerador Saldo
				EndIf
				
			Endif		   	   
		Endif
		
		(cAliasNKQ)->( DbSkip() )
	EndDo //Fim laço NKQ
	(cAliasNKQ)->( dbCloseArea() )
	
Return( NIL )

/** {Protheus.doc} A262SIMUL
Rotina para simular o calculo das tarifas sobre serviço

@param: 	pcAliasNJR    -> Recebe ponteiro da NJR Contrato
			nQtSimul      -> Recebe quantidade da simulação de retirada
			dDTSimul		-> Recebe data da simulação de retirada 
			cTCSimul		-> Recebe tipo de controle da simulação de retirada 0=Físico;2=Simbólico
			dFirstEnt		-> Recebe data da primeira entrega para o contrato 
			dInicioMov		-> Recebe data inicio seleção
			dFinalMov		-> Recebe data final  seleção 
			cFiltroSer		-> Recebe filtros para a Tabela NKQ Tarifas de Serviços 
			lGeraArr		-> Receber flag indica se deve gerar array para impressão
			lGeraNKG	 	-> Receber flag indica se deve gerar tabela NKG
			
@author: 	Bruna Fagundes Rocio
@since: 	22/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function A262SIMUL( pcAliasNJR, nQtSimul, dDTSimul, cTCSimul, dFirstEnt, dInicioMov, dFinalMov, cFiltroSer, lGeraArr, lGeraNKG, aRetSimul)
	/* aRetSimul, colunas:
		2-Documento 
		3-Série 
		4-Data Emissão 
		7-Quantidade
		8-romaneio
		9-item rom
		10-trans
		11-retençaõ ou valor serviço 	
	*/
	
	Local cAliasNKQ    := GetNextAlias() 
	Local nX           := 0
	Local dIniPerCalc
	Local dIni1aEntr
	Local   nDecPeso   := SuperGetMV("MV_OGDECPS",,0)
	
	Private aCalcPer   := {}
	
	If Len( aRetSimul ) <= 0 
		//---- revisar esta mensagem pois copiei do ogx008
		//Help( , , STR0001, , STR0002, 1, 0 ) //"AJUDA"###"E obrigatoria a selecao dos documentos de Origem!"
		Return( aRetSimul )
	EndIf
	
	//Efetuar o cálculo do retorno simulado 
	
	BeginSql Alias cAliasNKQ
		SELECT *
		  FROM %Table:NKQ% NKQ
		 WHERE NKQ.%notDel%
		   AND NKQ_FILIAL  = %xFilial:NKQ%
		   AND NKQ_CODTSE  = %exp:(pcAliasNJR)->NJR_CODTSE%
		   AND NKQ_ATIVO   = '1'
		   %exp:cFiltroSer% 
	EndSQL	
	
	DbSelectArea( cAliasNKQ )	
	(cAliasNKQ)->( DbGoTop() )	
	While ! (cAliasNKQ)->( Eof() ) 
		
		/* NKQ_FATGER			   0= Entrada				1= Saída		      2= Saldo  */
		
		If    ((( cAliasNKQ )->NKQ_CONFIS = '1' .And. cTCSimul = '0') ; 
		 .Or. ( ( cAliasNKQ )->NKQ_CONSIM = '1' .And. cTCSimul = '2')); 
		.And. ( ( cAliasNKQ )->NKQ_FATGER = '1' ) // simulação somente saída 
			
			If dDTSimul >= dInicioMov //data movimento de
				
				// verificar a carência, quando o tipo de carência for 1a entrega 
				If ( cAliasNKQ )->NKQ_TIPCAR         = '0' // 0-primeira entrega
						dIni1aEntr := fCalcDtIni( cAliasNKQ, dFirstEnt )
					If dDTSimul < dIni1aEntr
						// --- ir para próximo registro NKQ
						(cAliasNKQ)->( DbSkip() )
						Loop
					EndIf	
				EndIf	
				
				// Buscar as notas de origem, pois as saídas dependem das origens, para períodos, carência, classificação, etc.
				cEntDev := (pcAliasNJR)->NJR_CODENT
				cLojDev := (pcAliasNJR)->NJR_LOJENT	
				
				For nX := 1 to Len( aRetSimul )
					
					nQuant		:= aRetSimul[ nX, 6 ]
					cNfOri		:= aRetSimul[ nX, 2 ]
					cSeriOri	:= aRetSimul[ nX, 3 ]
					cRom      	:= aRetSimul[ nX, 8 ]
					cItRom    	:= aRetSimul[ nX, 9 ]
					
					If !empty(aRetSimul[ nX, 10 ])
						dDtrans   	:= StoD(aRetSimul[ nX, 4 ])
					Else
						dDtrans   	:= StoD(aRetSimul[ nX, 10 ])
					Endif 
					
					/***---------------------------------------------------
					A leitura abaixo utiliza um espelho da tabela NJM,
					já posicionada com o alias pcAliasNJM.
					Ao manutenir esse código favor dar atenção a essa
					interação, pois, afeta toda a criação de movimentos
					para fato gerador de saída.
					----------------------------------------------------***/
					nTotRom    := 0 //Zera acumulador
					nPesoBruto := 0
					
					If  ( cAliasNKQ )->NKQ_FATMUL = '0'  // 0-Peso
						If ( cAliasNKQ )->NKQ_TIPPES = '1'  // 1-Peso Bruto
							/* neste caso é Peso Bruto, porém é necesssário ratear o valor de 
							NJJ_PSSUBT entre os registros de comercialização do romaneio */
							
							dbSelectArea('NJM')
							dbSetOrder(1)
							NJM->( dbSeek( xFilial('NJM') + cRom ) )
							While ! NJM->( Eof() ) .And. NJM->( NJM_FILIAL + NJM_CODROM ) == xFilial('NJM') + cRom
								nTotRom += NJM->NJM_QTDFCO
								NJM->( DbSkip() )	
							EndDo
							
							//Buscar peso bruto do romaneio de origem
							dbSelectArea('NJJ')
							dbSetOrder(1)
							If(dbSeek( xFilial('NJJ') + cRom))
								nPesoBruto := NJJ->NJJ_PSSUBT 
							Endif
						Endif	
					EndIf
					
					If ( cAliasNKQ  )->NKQ_TIPCAR   = '1' // 1-cada entrega
						dIniPerCalc := fCalcDtIni( cAliasNKQ , DtoS(dDtrans) )																																		  		
					Else 
						// carencia pela 1a entrega, porém não poderia calcular antes da própria entrega acontecer
						If 	dIni1aEntr > DtoS(dDtrans)
							dIniPerCalc := dIni1aEntr  
						Else 
							dIniPerCalc := DtoS(dDtrans)
						Endif			
					EndIf
					
					// verificar a carência, quando o tipo de carência for a Cada Entrega, e continuar caso não for  
					If    dDTSimul >= dIniPerCalc
						
						// calcular a data fim conforme a periodicidade																											
						aCalcPer := fCalcPer(  cAliasNKQ , , DtoS(dIniPerCalc), dDTSimul, 2, dFinalMov ) 
						nPer     := aCalcPer[2]
						
						If nPer > 0	//  --- tem pelo menos um período
							
							// verificar se tem tarifa por resultado de análise
							nTarifa := fTarAnalise( ( cAliasNKQ ), cRom )   // este romaneio é de origem 
							
							If nTarifa = 0
								If ( cAliasNKQ )->NKQ_TIPCOB = '0' // 0=Valor
									nTarifa := ( cAliasNKQ )->NKQ_VALTAR
								Else
									nTarifa := ( cAliasNKQ )->NKQ_PERRET
								EndIf
							EndIf
							
							// verificar a base de cálculo 
							nFatMul := 1
							
							If  ( cAliasNKQ )->NKQ_FATMUL = '0'  // 0-Peso
								If ( cAliasNKQ )->NKQ_TIPPES = '1' .and. nTotRom > 0 // 1-Peso Bruto
									nPesoRom := nPesoBruto * (nQuant / nTotRom)
								Else  
									nPesoRom := nQuant
								Endif    
								
								If ( cAliasNKQ )->NKQ_TIPCOB = '0' // 0=Valor
									nFatMul := AGRX001( (pcAliasNJR)->NJR_UM1PRO , (cAliasNKQ)->NKQ_UMTAR, nPesoRom)
								Else
									nFatMul := nPesoRom
								EndIf
							EndIf
							
							If ( cAliasNKQ )->NKQ_TIPCOB = '0' // 0=Valor
								nValTar := nTarifa * nFatMul
							Else                   // 1=Retenção
								If lGeraNKG
									//Nesta situação a quantidade já está liquida
									nValTar := (nTarifa * nFatMul) / (100 - nTarifa)
								Else	
									//Nesta situação a quantidade é o saldo total para simulação
									nValTar := (nTarifa * nFatMul) / (100)
								Endif	   
							EndIf 
							
							If ( cAliasNKQ )->NKQ_FATMPE = '0' // 0=Qt.Períodos
								nValTar := nValTar * nPer
							EndIf
							
							//Se valor tarifa > 0 então cria movimento	
							If nValTar > 0 
								dIniPer 				:= dDtrans
								dFimPer 				:= dDTSimul
								aRetSimul[ nX, 11 ] 	:= Round(nValTar,nDecPeso)		// quantidade de retenção ou valor tarifa
													
								If lGeraNKG 
									//Criação NKG
									fGravaNKG( cAliasNKQ, , pcAliasNJR, nTarifa, nFatMul, dIniPer, dFimPer, nPer, nValTar, cSeriOri, cNfOri, lGeraArr,.T.)
									
								Endif	
							EndIf
							
							// Fim Fato Gerador Saida/Simulação
						Endif
					Endif	
					
				Next nX
			Endif
		Endif
		
		(cAliasNKQ)->( DbSkip() )
	Enddo
	(cAliasNKQ)->( dbCloseArea() )
	
Return ( aRetSimul )

/** {Protheus.doc} fSelecNFOri
Função auxiliar para seleção de documentos de origem para amarracao na simulação da NF de retorno.

@param: 	pcAliasNJR    -> Recebe ponteiro da NJR Contrato
			nQtSimul      -> Recebe quantidade da simulação de retirada
			
@author: 	Bruna Fagundes Rocio
@since: 	22/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
**/
Static Function fSelecNFOri( pcAliasNJR, nQtSimul )
Local aRetorno 	:= {}
Local aAreaAtu	:= GetArea()
Local aAux			:= {}
Local nY			:= 0
Local nQtdAdl	    := nQtSimul
Local nQtdSel	    := 0
Local aNota       := {}
Local aRetencao   := {}
Local nDecPeso   := SuperGetMV("MV_OGDECPS",,0)
Local nQuebra    := 0
Local nRetencao  := 0 

//ler itens das notas de entrada SD1
BeginSql Alias "Qry1"
	Select
		SD1.D1_DOC,
		SD1.D1_SERIE,
		SD1.D1_EMISSAO,
		SD1.D1_ITEM,
		SD1.D1_CODROM,
		SD1.D1_ITEROM,
		SD1.D1_QUANT,
		SD1.D1_VUNIT,
		SD1.D1_TOTAL,
		( SD1.D1_QUANT - SD1.D1_QTDEDEV ) as D1_SALDO,
		SD1.D1_IDENTB6,
		SB6.B6_SALDO
	From
		%Table:SD1% SD1, %Table:SB6% SB6
	Where
		SD1.D1_FILIAL  = %xFilial:SD1% And
		SD1.D1_CTROG   = %exp:(pcAliasNJR)->NJR_CODCTR% And
		SD1.D1_COD     = %exp:(pcAliasNJR)->NJR_CODPRO% AND
		( SD1.D1_QUANT - SD1.D1_QTDEDEV ) > 0 And
		SD1.%NotDel% And
		SB6.B6_FILIAL = SD1.D1_FILIAL And
		SB6.B6_IDENT  = SD1.D1_IDENTB6 And
		SB6.%NotDel% And
		SB6.B6_SALDO > 0
	Order By
		SD1.D1_EMISSAO,
		SD1.D1_SERIE,
		SD1.D1_DOC
EndSql

Qry1->( dbGoTop() )
If Qry1->( Eof() )
	Qry1->( dbCloseArea() )
	RestArea( aAreaAtu )
	lNFOrigem := .F.
	Return( aRetorno )
EndIf
While .Not. Qry1->( Eof() )
	
	aAdd( aAux, Array(12) )
	aAux[ Len( aAux ), 1 ] := "0"                   // 0-não marcado 1-marcado
	aAux[ Len( aAux ), 2	] := Qry1->( D1_DOC   )    // documento
	aAux[ Len( aAux ), 3 ] := Qry1->( D1_SERIE )    // serie 
	aAux[ Len( aAux ), 4 ] := Qry1->( D1_EMISSAO)   // data de emissão
	aAux[ Len( aAux ), 5 ] := Qry1->( D1_QUANT )    // quantidade
	aAux[ Len( aAux ), 6 ] := Qry1->( B6_SALDO )    // saldo 
	aAux[ Len( aAux ), 7 ] := 0						   // DISTRIB
	aAux[ Len( aAux ), 8 ] := Qry1->( D1_CODROM )    // romaneio
	aAux[ Len( aAux ), 9 ] := Qry1->( D1_ITEROM )    // seq comerc romaneio
	
	dbSelectArea('NJM')
	dbSetOrder(1)
	If dbSeek( xFilial('NJM') + Qry1->D1_CODROM + Qry1->D1_ITEROM ) 
		// ROMANEIO DA NOTA DE ENTRADA ORIGEM, cuidar para não desposicionar o que já está lido da NJM
		aAux[ Len( aAux ), 10 	] := NJM->NJM_DTRANS	// data transacao 
	EndIf
	
	aNota := {"0", Qry1->( D1_DOC ), Qry1->( D1_SERIE ), Qry1->( D1_EMISSAO), Qry1->( D1_QUANT ),;
		      Qry1->( B6_SALDO ), 0, Qry1->( D1_CODROM ), Qry1->( D1_ITEROM ) , , 0 }
	
	aRetencao := X262QTRET( (pcAliasNJR)->NJR_CODCTR, aNota, .f. )
	
	If Len(aRetorno) > 0
		nQuebra                    := Round(aRetencao[1],nDecPeso)
		nRetencao                  := Round(aRetencao[2],nDecPeso)
		aAux[ Len( aAux ), 11 	] := nRetencao	// quantidade retenção ou valor serviço
		aAux[ Len( aAux ), 12 	] := nQuebra
	Endif
	
	aAux[ Len( aAux ), 6 	] := aAux[ Len( aAux ), 6 	] - (nRetencao + nQuebra)	
	
	If nQtdAdl > 0
		If nQtdAdl >= aAux[ Len( aAux ), 6 ]
			aAux[ Len( aAux ), 1 	] := "1"	// marcado 
			aAux[ Len( aAux ), 7 	] := aAux[ Len( aAux ), 6 ]
			nQtdAdl -= aAux[ Len( aAux ), 6 ]
			nQtdSel += aAux[ Len( aAux ), 6 ]
		Else
			aAux[ Len( aAux ), 1 	] := "1"	// marcado
			aAux[ Len( aAux ), 7 	] := nQtdAdl 
			nQtdSel += nQtdAdl
			nQtdAdl := 0
		EndIf
	EndIf
	
	Qry1->( DbSkip() )
EndDo
Qry1->( dbCloseArea() )

For nY := 1 to Len( aAux )
	
	If aAux[ nY, 1 ] = "1"
		aAdd( aRetorno, aAux[ nY ] )
	EndIf
Next nY

RestArea( aAreaAtu )

Return( aRetorno )


/** {Protheus.doc} fCalcPer
Rotina para calculo da data do proximo periodo

@param: 	pAlias    -> Recebe ponteiro da NKQ
			pdDataIni -> Data de transação de comercializacao
@return:	aRetorno[1] := dNextCal
			aRetorno[2] := nPer
			aRetorno[3] := nDiasProp
@author: 	Bruna Fagundes Rocio
@since: 	01/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function fCalcPer( pAlias, pAliasNJM, pdDataIni               , pDataFim, pPer, pdFinal )
	
	
	Local lContinua := .T.
	Local dNextCal  
	Local nPer      := 0  
	Local nDiasProp := 0
	Local aRetorno  := { , , }
	
	aPeriodos := {} //Limpa Array
	
	/* *** Ver qual sera o proximo calculo *** */
	If pPer = 1
		
		If   ((( pAlias )->NKQ_PERCOB = '2') .Or. (( pAlias )->NKQ_PERCOB = '1') .And. (Day(StoD(pdDataIni)) > 15) )
			// quinzenal > 15 ou mensal -> dia 01 do mes seguinte */
			
			If Month(StoD(pdDataIni)) = 12
				dNextCal := CtoD('01/01/' + STR(YEAR(StoD(pdDataIni))+1,4))
			Else
				dNextCal := CtoD('01/' + STR(MONTH(StoD(pdDataIni)) + 1,2) + '/' + STR(YEAR(StoD(pdDataIni)),4))
			Endif
		Else
			If ( pAlias )->NKQ_PERCOB = '1' // quinzenal
				dNextCal := Ctod( '16/' + STR(MONTH(StoD(pdDataIni)),2) + '/' + STR(YEAR(StoD(pdDataIni)),4))
			Else
				// diario ou nulo 
				dNextCal := StoD(pdDataIni) + 1
			EndIf
				
			dNextCal := dNextCal - 1
		Endif
	Else
		If ( pAlias )->NKQ_PERCOB = '0' // diario
          nPer := pDataFim - StoD(pdDataIni)   // retorna a quantidade de dias
       Else 
          While lContinua
       
              If ( pAlias )->NKQ_PERCOB = '2' .Or. (( pAlias )->NKQ_PERCOB = '1' .And. Day(StoD(pdDataIni)) > 15 ) 
              	// quinzenal > 15 ou mensal -> dia 01 do mes seguinte */
              	
              	If MONTH(StoD(pdDataIni)) = 12
              		dNextCal := CtoD('01/01/' + STR(YEAR(StoD(pdDataIni)) + 1,4))
              	Else
              		dNextCal := CtoD('01/' + STR(MONTH(StoD(pdDataIni)) + 1,2) + '/' + STR(YEAR(StoD(pdDataIni)),4))
	              Endif
	           Elseif ( pAlias )->NKQ_PERCOB = '1' // quinzenal
	           	dNextCal := CtoD( '16/' + STR(MONTH(StoD(pdDataIni)),2) + '/' + STR(YEAR(StoD(pdDataIni)),4))
	           Endif
	           
	           If !Empty(dNextCal)
	           	dNextCal := dNextCal - 1
	           Endif	
				
				// quando chegar na data fim, parar de contar períodos
				If dNextCal >= pdFinal .Or. dNextCal >= pDataFim
				    
				   // verificar se tem período parcial ou cheio para cobrar  
				   if ( pAlias )->NKQ_PEPARC = '1'  // tarifa CHEIA  0 – Livre 1 – Cheia 2 – Proporcional
				   		If pPer = 3 //saldo    
							aAdd( aPeriodos, { StoD(pdDataIni), dNextCal, ( pAliasNJM )->NJM_QTDFCO })
						Endif	 					   
				       nPer := nPer + 1
				   elseif ( pAlias )->NKQ_PEPARC = '2'  // tarifa PROPORCIONAL  0 – Livre 1 – Cheia 2 – Proporcional
				       nDiasProp := (pDataFim - StoD(pdDataIni)) 
				       
				      If nDiasProp > 0 
					       if ( pAlias )->NKQ_PERCOB = '1' // quinzenal 
					          nPer := nPer + (nDiasProp / 15)
					       else 
					          nPer := nPer + (nDiasProp / 30) 
					       endif
					   Endif         
				   endif
				
					lContinua := .F.
				Else 
					If pPer = 3 //saldo    
						/* Este bloco precisa de uma worktable para guardar os períodos
						 WT_DATINI
						 WT_DATFIM
						 WT_QTSALDO   -> ESTE CAMPO SERÁ ALIMENTADO COM BASE NAS SAÍDAS */
					  	aAdd( aPeriodos, { StoD(pdDataIni), dNextCal, ( pAliasNJM )->NJM_QTDFCO }) 					  	
   		           EndIf	 
					nPer      := nPer + 1
					pdDataIni := DtoS(dNextCal + 1)
   		       EndIf        
		   EndDo
		EndIf     
	Endif		
	
	aRetorno[1] := dNextCal
	aRetorno[2] := nPer
	aRetorno[3] := nDiasProp
	
Return (aRetorno)

/** {Protheus.doc} fPerDiario
Rotina para retornar os períodos conforme notas de retorno e retenções já efetuadas

ATENÇÃO:  APENAS PARA CÁLCULO DIÁRIO (cAliasNKQ)->NKQ_PERCOB = '0' - DIÁRIO
		   *****************************************************************
@param: 	pAliasNJM -> Recebe ponteiro da NJM
		   aRetAnt		-> Recebe retornos já efetuados para a nota 
			pdDataFim -> Data Final 
@return:	.T.
@author: 	Fernanda
@since: 	31/08/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

						//    (pcAliasNJM, aNotasRet, dFinalMov, dFimCaren)

Static Function fPerDiario( pAliasNJM, aRetAnt, pDataFim, pFimCaren )
	Local nX  		   := 0
	
	Default aRetAnt  := {}   // pode não ter retenção anterior já calculada 
	
	aPeriodos  := {} //Limpa Array
	aDatDia    := {}
	 			
	// Procura todas as NFs de Saída que tiveram como origem a NF de Entrada a Depósito do romaneio posicionado em pAliasNJM
	dbSelectArea( 'SD2' ) // ITENS DA NOTA DE SAÍDA 
	dbSetOrder( 10 )
	dbSeek( xFilial( 'SD2' ) + (pAliasNJM)->NJM_DOCNUM + (pAliasNJM)->NJM_DOCSER )
	While ! SD2->( Eof() ) ;
	  .And. SD2->( D2_FILIAL + D2_NFORI + D2_SERIORI ) == xFilial("SD2") + (pAliasNJM)->NJM_DOCNUM + (pAliasNJM)->NJM_DOCSER
				
		if SD2->D2_EMISSAO <= pDataFim		
			if Len( aDatDia ) = 0 .or. ASCAN(aDatDia, {|x| x[1] == SD2->D2_EMISSAO }) = 0
				// criar mais um registro com a data da saída
				aAdd( aDatDia, { SD2->D2_EMISSAO , })
			endif
		endif  				
		SD2->( DbSkip() )
	EndDo         
    
	// VERIFICAR AS DATA DE RETENÇÕES JÁ CALCULADAS
	For nX := 1 to Len( aRetAnt )
		If StoD(aRetAnt[ nX, 1 ]) <= pDataFim
	
			// Neste ponto poderia verificar qual serviço que está no aRetAnt, e só considerar os que forem do tipo Quebra Técnica na NKQ ou Desconta Período
			 
			if Len( aDatDia ) = 0 .or. ASCAN(aDatDia, {|x| x[1] == StoD(aRetAnt[ nX, 1 ]) }) = 0
				// criar mais um registro com a data da saída
				aAdd( aDatDia, {StoD(aRetAnt[ nX, 1 ]), })
			endif
		ENDIF
		  				
	Next nX	
	
	// Verificar o final da carência por dias corridos
	if pFimCaren > StoD( (pAliasNJM)->NJM_DTRANS ) .and. pFimCaren < pDataFim .and. (Len( aDatDia ) = 0 .or. ASCAN(aDatDia, {|x| x[1] == pFimCaren }) = 0)
		// criar mais um registro com a data final da carência
		aAdd( aDatDia, {pFimCaren, })
	endif  				
	
	// Verificar a data final de corte, no mínimo terá esta data no aDataDia, ou seja uma linha no array 
	if Len( aDatDia ) = 0 .or. ASCAN(aDatDia, {|x| x[1] == pDataFim }) = 0
		// criar mais um registro com a data final de corte do cálculo 
		aAdd( aDatDia, {pDataFim, })
	endif  
	
	if  Len( aDatDia ) = 0
		// criar pelo menos um registro quando não teve nenhuma movimentação
	   aAdd( aDatDia, {StoD( (pAliasNJM)->NJM_DTRANS ), pDataFim })
	else    
		//Ordena o Array Multidimensional levando em consideração somente a primeira coluna
		aSortComp  := ASORT(aDatDia,,, { |x, y| x[1] < y[1] })
	endif
		
	For nX := 1 to Len( aDatDia )
		
		// data inicial do período diário, depois da primeira saída   	
		if  nX = 1
			aDatDia[nX, 2] := aDatDia[nX, 1]
			aDatDia[nX, 1] := StoD( (pAliasNJM)->NJM_DTRANS )
		else 
			aDatDia[nX, 2] := aDatDia[nX, 1]
			aDatDia[nX, 1] := aDatDia[nX - 1, 2]     // dia final do registro anterior   
		endif
		 
	Next nX	
	
	For nX := 1 to Len( aDatDia )
		aAdd( aPeriodos, { aDatDia[nX, 1], aDatDia[nX, 2], (pAliasNJM)->NJM_QTDFCO })
		
	Next nX	

Return (.T.)


/** {Protheus.doc} fCalcDtIni
Rotina para calculo da data início considerando a carência

@param: 	pAlias    -> Recebe ponteiro da NKQ
			pdDataIni -> Data de transação de início do movimento 
@author: 	Bruna Fagundes Rocio
@since: 	01/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function fCalcDtIni( pAlias, pdDataIni)

	Local dRetIni   := StoD(pdDataIni)
	Local iPerCar   := 0 
	Local iPer      := 0
	Local nX		  := 0
	
	If     ( pAlias )->NKQ_DIACAR = 0  ; // sem carencia  
	.or.	( pAlias )->NKQ_PERCOB = '0'; // Diário
	.or.   ( pAlias )->NKQ_PEPARC = '2'; // Cobrança proporcional em período parcial
	.or.   ( pAlias )->NKQ_FATMPE = '1'  // 0=Qt.Períodos;1=Unidade
	 
		dRetIni := StoD(pdDataIni) + ( pAlias )->NKQ_DIACAR 
			
	else
		if ( pAlias )->NKQ_PERCOB = '1' // Quinzenal
			iPerCar := ( pAlias )->NKQ_DIACAR / 15
		else 
			iPerCar := ( pAlias )->NKQ_DIACAR / 30	// mensal
		endif
		
		if     ( pAlias )->NKQ_PEPARC = '0' // Livre 
			iPer	:= int(iPerCar)
		
		elseif ( pAlias )->NKQ_PEPARC = '1'  // 1 – Cheia
			iPer    := int(iPerCar)
			iPerCar := iPerCar - iPer
			
			// se for período parcial, considera um período inteiro 
			if iPerCar > 0
				iPer    := iPer + 1
			endif
		endif
		
		if iper > 0
			// calcular a data do ultimo período de carência
			for nX := 1 to iPer
				If ( pAlias )->NKQ_PERCOB = '2' .Or. (( pAlias )->NKQ_PERCOB = '1' .And. Day(dRetIni) > 15 ) 
              	// quinzenal > 15 ou mensal -> dia 01 do mes seguinte */
              	
              	If MONTH(dRetIni) = 12
              		dRetIni := CtoD('01/01/' + STR(YEAR(dRetIni) + 1,4))
              	Else
              		dRetIni := CtoD('01/' + STR(MONTH(dRetIni) + 1,2) + '/' + STR(YEAR(dRetIni),4))
	              Endif
	           Elseif ( pAlias )->NKQ_PERCOB = '1' // quinzenal
	           	dRetIni := CtoD( '16/' + STR(MONTH(dRetIni),2) + '/' + STR(YEAR(dRetIni),4))
	           Endif
			next nX
		endif
	endif 	 
	
Return (dRetIni)

/** {Protheus.doc} fGetSldCar
Rotina para calculo da data de carencia do fato saldo

@param: 	pAliasNKQ   -> Recebe ponteiro da NKQ
			pAliasNJM   -> Recebe ponteiro de comercialização
@author: 	Bruna Fagundes Rocio
@since: 	01/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function fGetSldCar (pdDataIni, pdDaysCar, lCarQuinze ) 
	Local dCarEnd   := StoD(pdDataIni)
	
	if lCarQuinze = "1" .and. pdDaysCar = 15 /*Quinzena Fechada*/
		If Day(dCarEnd) > 15  
	      	// quinzenal > 15 ou mensal -> dia 01 do mes seguinte */
	      	If MONTH(dCarEnd) = 12
	      		dCarEnd := CtoD('01/01/' + STR(YEAR(dCarEnd) + 1,4))
	      	Else
	      		dCarEnd := CtoD('01/' + STR(MONTH(dCarEnd) + 1,2) + '/' + STR(YEAR(dCarEnd),4))
	        Endif
        Else
       	    dCarEnd := CtoD( '16/' + STR(MONTH(dCarEnd),2) + '/' + STR(YEAR(dCarEnd),4))
        Endif
	else
		dCarEnd = dCarEnd + pdDaysCar
	Endif
Return (dCarEnd)

/** {Protheus.doc} fTarAnalise
Rotina para calculo da data do proximo periodo

@param: 	pAliasNKQ   -> Recebe ponteiro da NKQ
			pAliasNJM   -> Recebe ponteiro de comercialização
@author: 	Bruna Fagundes Rocio
@since: 	01/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function fTarAnalise ( pAliasNKQ, pcRomaneio ) 
	Local nTarifa   := 0.00
	Local cAliasNKR := GetNextAlias()
	
	// Ler todas as tarifas por resultado analise da tabela  
	// Ler NKR com chave: "NKR_FILIAL+NKR_CODTSE+NKR_ITETSE"
	BeginSql Alias cAliasNKR
		SELECT *
		  FROM %Table:NKR% NKR
		 WHERE NKR.%notDel%
		   AND NKR_FILIAL = %XFilial:NKR%
		   AND NKR_CODTSE = %exp:( pAliasNKQ )->NKQ_CODTSE%
		   AND NKR_ITETSE = %exp:( pAliasNKQ )->NKQ_ITETSE%		   
	EndSQL
	
	dbSelectArea( cAliasNKR )
	(cAliasNKR)->(dbGoTop())
	While ! (cAliasNKR)->( Eof() ) 
		
		// Ler todas classificações do romaneio 
		// Ler NJK com chave NJK_FILIAL+ NJK_CODROM
		
		dbSelectArea('NJK')
		dbSetOrder(1)
		NJK->( dbSeek( xFilial('NJK') + pcRomaneio ) )
		While ! NJK->( Eof() ) .And. NJK->( NJK_FILIAL + NJK_CODROM ) == xFilial('NJK') + pcRomaneio 
			
			If    NJK->NJK_CODDES  = (cAliasNKR)->NKR_CODDES;
			.And. NJK->NJK_PERDES >= (cAliasNKR)->NKR_PERINI;
			.And. NJK->NJK_PERDES <= (cAliasNKR)->NKR_PERFIM
			
				If ( pAliasNKQ )->NKQ_TIPCOB = '0' // 0=Valor 
					nTarifa := (cAliasNKR)->NKR_VALTAR
				Else
					nTarifa := (cAliasNKR)->NKR_PERRET
				EndIf
			Endif
			
			NJK->( DbSkip() )
		EndDo		
		//NJK->( dbCloseArea() )
		
		(cAliasNKR)->( DbSkip() )
	EndDo //Fim laço NKR
	(cAliasNKR)->( dbCloseArea() ) 
	
Return ( nTarifa ) 

/** {Protheus.doc} fGravaNKG
Rotina para criação do movimento

@param: 	pcAliasNKQ   -> Recebe ponteiro da NKQ
			pcAliasNJM   -> Recebe ponteiro de comercialização
			pcAliasNJR   -> Recebe ponteiro de contrato
			pnTarifa     -> Recebe tarifa
			pnFatMul     -> Recebe fator multiplicador 
			pdIniPer     -> Recebe data inicio periodo
			pdFimPer     -> Recebe data fim periodo
			pnPer        -> Recebe quantidade periodo
			pnValTar     -> Recebe valor tarifa
			pcSerOri     -> Serie Origem
			pcNfOri      -> Documento Origem 
			lGeraArr     -> Gera Array de Impressão
			lSimul       -> Simulação de Cálculo
			
			
@author: 	Bruna Fagundes Rocio
@since: 	01/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function fGravaNKG( pcAliasNKQ, pcAliasNJM, pcAliasNJR, pnTarifa, pnFatMul, pdIniPer, pdFimPer, pnPer, pnValTar, pcSerOri, pcNfOri, lGeraArr, lSimul )
	Local nDecPeso   := SuperGetMV("MV_OGDECPS",,0)
	Local cCtrCtrl   := ""
	Local nNextItem  := 0
	
	If cCtrCtrl == (pcAliasNJR)->NJR_CODCTR
		nNextItem += 1
	Else 
		cCtrCtrl  := (pcAliasNJR)->NJR_CODCTR
		nNextItem := fGetNextNKG( (pcAliasNJR)->NJR_CODCTR )
	Endif	
	
	RecLock( 'NKG', .t. )
		NKG->NKG_FILIAL := xFilial('NKG')
		NKG->NKG_CODCTR := (pcAliasNJR)->NJR_CODCTR
		NKG->NKG_ITEMOV := Strzero( nNextItem, 8 )
		NKG->NKG_CODDEV := cEntDev 
		NKG->NKG_LOJDEV := cLojDev
		NKG->NKG_CODENT := (pcAliasNJR)->NJR_CODENT
		NKG->NKG_LOJENT := (pcAliasNJR)->NJR_LOJENT
		NKG->NKG_CODSAF := (pcAliasNJR)->NJR_CODSAF
		NKG->NKG_CODPRO := (pcAliasNJR)->NJR_CODPRO
		NKG->NKG_UM1PRO := (pcAliasNJR)->NJR_UM1PRO
		NKG->NKG_DATCAL := dDatabase 
		NKG->NKG_QTDBAS := pnFatMul
		NKG->NKG_QTDAJU := 0                // inicialmente o ajuste é zero, pois poderá ser ajustado em tela
		NKG->NKG_CODTSE := (pcAliasNKQ)->NKQ_CODTSE
		NKG->NKG_ITETSE := (pcAliasNKQ)->NKQ_ITETSE
		NKG->NKG_CODDES := (pcAliasNKQ)->NKQ_CODDES
		NKG->NKG_FATGER := (pcAliasNKQ)->NKQ_FATGER
		NKG->NKG_PERCOB := (pcAliasNKQ)->NKQ_PERCOB
		NKG->NKG_DATINI := pdIniPer
		NKG->NKG_DATFIM := pdFimPer
		NKG->NKG_QTDPER := pnPer
		NKG->NKG_PERRET := (pcAliasNKQ)->NKQ_PERRET
		NKG->NKG_SERORI := pcSerOri
		NKG->NKG_NFORI  := pcNfOri
		
		If !lSimul 
			NKG->NKG_CODROM := (pcAliasNJM)->NJM_CODROM
			NKG->NKG_ITEROM := (pcAliasNJM)->NJM_ITEROM
			NKG->NKG_DOCSER := (pcAliasNJM)->NJM_DOCSER
			NKG->NKG_DOCNUM := (pcAliasNJM)->NJM_DOCNUM
			NKG->NKG_DOCEMI := StoD( (pcAliasNJM)->NJM_DTRANS )
			
			If (pcAliasNKQ)->NKQ_APROV = "0" // Automatica
				if (pcAliasNKQ)->NKQ_TIPRET = '1' // Cobrança Retenção
					NKG->NKG_STATUS := '4' //Pend Comerc
				else  
					NKG->NKG_STATUS := '1' //Atualizado
				endif	 
			Else			
				NKG->NKG_STATUS := '0' //Pendente 
			EndIf
		ELSE 
			NKG->NKG_DOCEMI := dFimPer    // DATA DA SIMULAÇÃO
			NKG->NKG_STATUS := '9'        //Simulado 
		ENDIF
		
		If (pcAliasNKQ)->NKQ_TIPCOB = "0" // 0=Valor
			NKG->NKG_VALTAR := pnTarifa
			NKG->NKG_UMTAR  := (pcAliasNKQ)->NKQ_UMTAR
			NKG->NKG_VALSER := pnValTar
			NKG->NKG_VLTARC := pnValTar
		Else
			NKG->NKG_QTDRET := ROUND( pnValTar, nDecPeso )
			NKG->NKG_QTRETC := ROUND( pnValTar, nDecPeso )
			NKG->NKG_TIPRET := (pcAliasNKQ)->NKQ_TIPRET
		EndIf
		
	NKG->( msUnLock() )	 
	
	If lGeraArr	
		
		If NKG->NKG_QTDRET > 0
			
			aAdd( aMovServR,{;
			NKG->NKG_CODCTR,;
			NKG->NKG_ITEMOV,;
			NKG->NKG_CODROM,;
			NKG->NKG_CODDEV,;
			NKG->NKG_LOJDEV,;
			NKG->NKG_CODSAF,;
			NKG->NKG_CODPRO,;
			NKG->NKG_DOCSER,;
			NKG->NKG_DOCNUM,;
			NKG->NKG_DOCEMI,;
			NKG->NKG_CODTSE,;
			NKG->NKG_CODDES,;
			NKG->NKG_FATGER,;
			NKG->NKG_PERCOB,; 
			NKG->NKG_QTDPER,;
			NKG->NKG_QTDBAS,;
			NKG->NKG_PERRET,;
			NKG->NKG_UMTAR,;
			NKG->NKG_QTDRET})
			
		Else
			
			aAdd( aMovServV,{;
			NKG->NKG_CODCTR,;
			NKG->NKG_ITEMOV,;
			NKG->NKG_CODROM,;
			NKG->NKG_CODDEV,;
			NKG->NKG_LOJDEV,;
			NKG->NKG_CODSAF,;
			NKG->NKG_CODPRO,;
			NKG->NKG_DOCSER,;
			NKG->NKG_DOCNUM,;
			NKG->NKG_DOCEMI,;
			NKG->NKG_CODTSE,;
			NKG->NKG_CODDES,;
			NKG->NKG_FATGER,; 
			NKG->NKG_PERCOB,;   
			NKG->NKG_QTDPER,;
			NKG->NKG_QTDBAS,;
			NKG->NKG_VALTAR,;
			NKG->NKG_UMTAR,;
			NKG->NKG_VALSER})		
			
		Endif
		
		/*aAdd( aMovServ, {NKG->NKG_CODCTR, NKG->NKG_ITEMOV, NKG->NKG_CODROM, NKG->NKG_ITEROM, NKG->NKG_CODDEV, NKG->NKG_LOJDEV, NKG->NKG_CODENT,; 
	                 NKG->NKG_LOJENT, NKG->NKG_CODSAF, NKG->NKG_CODPRO, NKG->NKG_DOCSER, NKG->NKG_DOCNUM, NKG->NKG_DOCEMI, NKG->NKG_DATCAL,; 
	                 NKG->NKG_QTDBAS, NKG->NKG_QTDAJU, NKG->NKG_CODTSE, NKG->NKG_ITETSE, NKG->NKG_CODDES, X3CboxDesc("NKG_FATGER",NKG->NKG_FATGER),; 
	                 X3CboxDesc("NKG_PERCOB",NKG->NKG_PERCOB), NKG->NKG_DATINI, NKG->NKG_DATFIM, NKG->NKG_QTDPER, NKG->NKG_PERRET, NKG->NKG_VALTAR, NKG->NKG_UMTAR ,; 
	                 NKG->NKG_VALSER, NKG->NKG_QTDRET} )*/
	Endif                 
	
Return( .T. )	

/** {Protheus.doc} fGetNextNKG
Rotina para retornar proximo sequencial da NKG 

@param: 	pcContrato  -> Recebe contrato do movimento
@return: 	nNextItem   -> retorna o próximo sequencial da NKG
@author: 	Bruna Fagundes Rocio
@since: 	01/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function fGetNextNKG( pcContrato )
	Local cAliasQuery :=	GetNextAlias()
	Local nNextItem := 0
	
	BeginSql Alias cAliasQuery
		SELECT NKG_ITEMOV
		  FROM %Table:NKG% NKG
		 WHERE NKG.%notDel%
		   AND NKG_FILIAL = %exp:xFilial('NKG')%
		   AND NKG_CODCTR = %exp:pcContrato%
		 ORDER BY NKG_ITEMOV DESC			
	EndSql	
	
	dbSelectArea(cAliasQuery)
	(cAliasQuery)->( dbGoTop() )
	
	if ! (cAliasQuery)->( Eof() )
		nNextItem := Val( (cAliasQuery)->NKG_ITEMOV )
	endif
	
	/*
	While ! (cAliasQuery)->( Eof() )
		nNextItem := Val( (cAliasQuery)->NKG_ITEMOV )
		(cAliasQuery)->( dbSkip() )
	EndDo
	*/
	
	(cAliasQuery)->( dbCloseArea() )
	
Return( nNextItem + 1 )

/** {Protheus.doc} FormatDate

@param: 	pcDate - Recebe data 
@author: 	Bruna Rocio
@since: 	08/01/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/

Static Function FormatDate( pcDate )
	Local cDat := ""
	Local cDia := AllTrim(STRZERO(DAY(pcDate),2))
	Local cMes := AllTrim(STRZERO(MONTH(pcDate),2))
	Local cAno := AllTrim(STRZERO(YEAR(pcDate),4))
	cAno := SUBSTR(cAno,3,2)
	
	cDat := cDia + "/" + cMes + "/" + cAno
	
Return ( cDat )

/** {Protheus.doc} GetPerCob
Função para retornar a abreviação do periodo de cobrança

@param: 	Nil
@author: 	Bruna Rocio
@since: 	07/01/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function GetPerCob( pcCob )
	//"0=Diário;1=Quinzenal;2=Mensal"
	Local cPer := ""

	If pcCob = '0'
		cPer := 'D'
	ElseIf pcCob = '1'
		cPer := 'Q'
	Else
		cPer := 'M'
	End

Return ( cPer )

/** {Protheus.doc} GetFatoGer
Função para retornar a abreviação do fato gerador

@param: 	Nil
@author: 	Bruna Rocio
@since: 	07/01/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function GetFatoGer( pcFat )
	//0=Entrada;1=Saída;2=Saldo
	
	Local cFat := ""
	
	If pcFat = '0'
		cFat := 'ENT'
	ElseIf pcFat = '1'
		cFat := 'SAI'
	Else
		cFat := 'SLD'
	End

Return ( cFat )

/** {Protheus.doc} AjustaSX1
Rotina para inclusão de perguntas na SX1

@param: 	Nil
@author: 	Bruna Fagundes Rocio
@since: 	01/12/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX1( cPergSX1 )
	Local aMatSX1 :={	{STR0001	,'C', TamSX3("NJR_CODCTR")[1]	,0, 	,'NJR003','G',,'.OGA26201.',,,,,,,PesqPict("NJJ","NJJ_FILIAL")	},;	//"Contrato De"
						{STR0002	,'C', TamSX3("NJR_CODCTR")[1]	,0, 	,'NJR003','G',,'.OGA26202.',,,,,,,PesqPict("NJJ","NJJ_FILIAL")	},;	//"Contrato Até"	
						{STR0011	,'C', TamSX3("NJ0_CODENT")[1]	,0,		,'NJ0'   ,'G',,'.OGA26203.',,,,,,,PesqPict("NJ0","NJ0_CODENT")	},;	//"Entidade De"
						{STR0013	,'C', TamSX3("NJ0_LOJENT")[1]	,0,		,        ,'G',,'.OGA26204.',,,,,,,PesqPict("NJ0","NJ0_LOJENT")	},;	//"Loja De"
						{STR0012	,'C', TamSX3("NJ0_CODENT")[1]	,0,		,'NJ0'   ,'G',,'.OGA26205.',,,,,,,PesqPict("NJ0","NJ0_CODENT")	},;	//"Entidade Até"
						{STR0014	,'C', TamSX3("NJ0_LOJENT")[1]	,0,		,        ,'G',,'.OGA26206.',,,,,,,PesqPict("NJ0","NJ0_LOJENT")	},;	//"Loja Até"
						{STR0015	,'C', TamSX3("NJR_CODTSE")[1]	,0,		,'NKP'   ,'G',,'.OGA26207.',,,,,,,PesqPict("NJ0","NJ0_CODENT")	},;	//"Tabela Tarifas de"
						{STR0016	,'C', TamSX3("NJR_CODTSE")[1]	,0,		,'NKP'   ,'G',,'.OGA26208.',,,,,,,PesqPict("NJ0","NJ0_CODENT")	},;	//"Tabela Tarifas até"
						{STR0009	,'C', TamSX3("NKQ_CODDES")[1]	,0,		,'NJT'   ,'G',,'.OGA26209.',,,,,,,PesqPict("NJ0","NJ0_CODENT")	},;	//"Tipo Despesa de"
						{STR0010	,'C', TamSX3("NKQ_CODDES")[1]	,0,		,'NJT'   ,'G',,'.OGA26210.',,,,,,,PesqPict("NJ0","NJ0_CODENT")	},;	//"Tipo Despesa até"
						{STR0003	,'C', TamSX3("B1_COD")[1]		,0,		,'SB1'   ,'G',,'.OGA26211.',,,,,,,PesqPict("SB1","B1_COD")		},;	//"Produto De"
						{STR0004	,'C', TamSX3("B1_COD")[1]		,0,		,'SB1'   ,'G',,'.OGA26212.',,,,,,,PesqPict("SB1","B1_COD")		},;	//"Produto Ate"
						{STR0005	,'C', TamSX3("NJU_CODSAF")[1]	,0,		,'NJU'   ,'G',,'.OGA26213.',,,,,,,PesqPict("NJU","NJU_CODSAF")	},;	//"Safra De"
						{STR0006	,'C', TamSX3("NJU_CODSAF")[1]	,0,		,'NJU'   ,'G',,'.OGA26214.',,,,,,,PesqPict("NJU","NJU_CODSAF")	},;	//"Safra Ate"
						{STR0007	,'D', TamSX3("NJJ_DATA")[1]		,0,	 	,        ,'G',,'.OGA26215.',,,,,,,PesqPict("NJJ","NJJ_DATA")	},;	//"Data Movimento de"
						{STR0008	,'D', TamSX3("NJJ_DATA")[1]		,0,		,        ,'G',,'.OGA26216.',,,,,,,PesqPict("NJJ","NJJ_DATA")	},;	//"Data Movimento Ate"
						{STR0055	,'C', TamSX3("NJJ_DOCNUM")[1]	,0,		,        ,'G',,'.OGA26217.',,,,,,,PesqPict("NJJ","NJJ_DOCNUM")	},;	//"Doc. Origem"
						{STR0056	,'C', TamSX3("NJJ_DOCSER")[1]	,0,		,        ,'G',,'.OGA26218.',,,,,,,PesqPict("NJJ","NJJ_DOCSER")	} }	//"Serie Origem"
	
	// Cria ou altera as perguntas em SX1
	AGRCriaSX1( cPergSX1, aMatSX1 )	
	
Return( aMatSX1 )