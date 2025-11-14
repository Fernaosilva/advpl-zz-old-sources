// #########################################################################################
// Projeto: Monitoramento
// Modulo : SIGAPLS
// Fonte  : PLSR270
// ---------+-------------------+-----------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+-----------------------------------------------------------
// 22/08/16 | Jonatas Almeida	| Relatorio Monitoramento
// ---------+-------------------+-----------------------------------------------------------

#include "protheus.ch"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSR270
Relatorio Monitoramento

@author    Jonatas Almeida
@version   1.xx
@since     22/08/2016
/*/
//------------------------------------------------------------------------------------------
function PLSR270()
	local oReport
	
	if( findFunction( "TRepInUse" ) .And. TRepInUse() )
		//--< Interface de impressao >--
		oReport := reportDef()
	
		if( valType(oReport) <> "O" )
			return NIL
		endIf
	
		oReport:PrintDialog()
	endIf
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} reportDef
Definicao das sections para impressao do relatorio

@author    Jonatas Almeida
@version   1.xx
@since     22/08/2016
/*/
//------------------------------------------------------------------------------------------
static function reportDef()
	local oReport, oGuia, oProc
	
	oReport := TReport():New( "PLSR270","Relatório de Monitoramento","PLSR270",{ | oReport | reportPrint( oReport,oProc,oGuia ) },"Descrição - Relatório de Monitoramento" )
	oReport:SetLandscape()
	
	ajustaSX1()
	pergunte( "PLSR270",.T. )
	
	//--< section 01 - Guias >--
	oGuia := TRSection():New( oReport,"Guias",{ "TRB" },{ "Padrao" },/*Campos do SX3*/,/*Campos do SIX*/) //
	oGuia:SetTotalInLine( .F. )
	TRCell():New( oGuia,"NGUIAOPE"	,"B4N","N.Guia Ope.",			PesqPict( "B4N","B4N_NMGOPE" )	,tamSX3( "B4N_NMGOPE" )[ 1 ],/*lPixel*/,/*{|| code-block de impressao }*/ )
	TRCell():New( oGuia,"NGUIAPRE"	,"B4N","N.Guia Pre.",			PesqPict( "B4N","B4N_NMGPRE" )	,tamSX3( "B4N_NMGPRE" )[ 1 ],/*lPixel*/,/*{|| code-block de impressao }*/ )
	TRCell():New( oGuia,"REEMBOLSO"	,"B4N","Reembolso?",			/*Picture*/	,015,/*lPixel*/,/*{|| code-block de impressao }*/ )
	TRCell():New( oGuia,"DTPROC"	,"B4N","Data Processamento",	/*Picture*/	,010,/*lPixel*/,/*{|| code-block de impressao }*/ )
	
	//--< section 02 - Procedimentos >--	
	oProc := TRSection():New( oReport,"Erros",{ "TRB" },{ "Padrao" },/*Campos do SX3*/,/*Campos do SIX*/) //
	oProc:SetTotalInLine( .F. )
	TRCell():New( oProc,"CODTABELA"	,"B4O","Cod. Tabela",			PesqPict( "B4O","B4O_CODTAB" )	,tamSX3( "B4O_CODTAB" )[ 1 ],/*lPixel*/,/*{|| code-block de impressao }*/ )
	TRCell():New( oProc,"GRPPROC"	,"B4O","Grupo Procedimento",	PesqPict( "B4O","B4O_CODGRU" )	,tamSX3( "B4O_CODGRU" )[ 1 ],/*lPixel*/,/*{|| code-block de impressao }*/ )
	TRCell():New( oProc,"CODPROC"	,"B4O","Cód. Proc.",			PesqPict( "B4O","B4O_CODPRO" )	,tamSX3( "B4O_CODPRO" )[ 1 ],/*lPixel*/,/*{|| code-block de impressao }*/ )
	TRCell():New( oProc,"DESPROC"	,"B4O","Descr. Proc.",			/*Picture*/	,100,/*lPixel*/,/*{|| code-block de impressao }*/ )
	TRCell():New( oProc,"CODERROP"	,"B4O","Codigo Erro",			PesqPict( "B4P","B4P_CDCMER" )	,tamSX3( "B4P_CDCMER" )[ 1 ],/*lPixel*/,/*{|| code-block de impressao }*/ )
	TRCell():New( oProc,"DESERROP"	,"B4O","Descrição Erro",		/*Picture*/	,100,/*lPixel*/,/*{|| code-block de impressao }*/ )
	TRCell():New( oProc,"CAMPO"		,"B4P","Campo",					PesqPict( "B4P","B4P_CDCMGU" )	,tamSX3( "B4P_CDCMGU" )[ 1 ],/*lPixel*/,/*{|| code-block de impressao }*/ )
return( oReport )

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} reportPrint
Impressao do relatorio de monitoramento

@author    Jonatas Almeida
@version   1.xx
@since     22/08/2016
/*/
//------------------------------------------------------------------------------------------
static function reportPrint( oReport,oProc,oGuia )
	local cSUSEP	:= ""
	local cIN		:= ""
	local cDadosCGC	:= ""
	local cCNPJCGC	:= ""
	local cCNES		:= ""
	local cRZSocial	:= ""
	
	local cNGUIAOPE	:= ""
	local cNGUIAPRE	:= ""
	local cREEMBOLS	:= ""
	local cDTPROC	:= dToC( dDataBase )
	
	local cAlias	:= getNextAlias()
	local cWhere	:= ""
	
	local cTipRel	:= ""
	local cCodRDA	:= ""
	
	BAU->( dbSetOrder( 1 ) )
	BA0->( dbSetOrder( 1 ) )
	if( BA0->( dbSeek( xFilial( "BA0" ) + allTrim( mv_par01 ) ) ) )
		cSUSEP := BA0->BA0_SUSEP
	endIf
	
	cWhere	:= "%B4M.B4M_SUSEP = '"+ allTrim( cSUSEP ) + "' AND "
	cWhere	+= "B4M.B4M_CMPLOT = '"+ allTrim( mv_par03 ) + allTrim( mv_par02 ) +"' AND "
	cWhere	+= "B4M.B4M_NUMLOT BETWEEN '"+ allTrim( mv_par04 ) +"' AND '"+ allTrim( mv_par05 ) +"'%"

	oGuia:Cell( "NGUIAOPE"	):SetBlock( { || cNGUIAOPE } )
	oGuia:Cell( "NGUIAPRE"	):SetBlock( { || cNGUIAPRE } )
	oGuia:Cell( "REEMBOLSO"	):SetBlock( { || cREEMBOLS } )
	oGuia:Cell( "DTPROC"	):SetBlock( { || cDTPROC } )
	
	makeSQLExpr( oReport:uParam )
	
	if( MV_PAR06 == 1 )	//1-Todos as Guias
		beginSQL Alias cAlias
			SELECT B4N_SUSEP,B4N_CMPLOT,B4N_NUMLOT,B4N_NMGOPE,B4N_NMGPRE,B4N_CNES,B4N_IDEREE,B4N_DPPRGU,B4N_CODRDA
			FROM
				%table:B4M% B4M INNER JOIN
				%table:B4N% B4N ON
					B4N.B4N_FILIAL	= B4M.B4M_FILIAL AND
					B4N.B4N_SUSEP	= B4M.B4M_SUSEP AND
					B4N.B4N_CMPLOT	= B4M.B4M_CMPLOT AND
					B4N.B4N_NUMLOT	= B4M.B4M_NUMLOT AND
					B4N.%notDel%
			WHERE
				B4M.B4M_FILIAL = %xFilial:B4M% AND
				%exp:cWhere% AND
				B4M.%notDel%
			ORDER BY %Order:B4N,1%
		endSQL
	else
		if( MV_PAR06 == 2 )	//2-Guias com criticas | 3-Guias sem criticas
			cIn := "%IN%"
		else
			cIn := "%NOT IN%"
		endIf
		
		if( MV_PAR08 == 1 )	// 1-Sistema | 2-Retorno | 3-Qualidade
			cTipRel := "%'1'%"
		elseIf( MV_PAR08 == 2 )
			cTipRel := "%'2'%"
		else
			cTipRel := "%'3'%"
		endIf
	
		beginSQL Alias cAlias
			SELECT B4N_SUSEP,B4N_CMPLOT,B4N_NUMLOT,B4N_NMGOPE,B4N_NMGPRE,B4N_CNES,B4N_IDEREE,B4N_DPPRGU,B4N_CODRDA
			FROM
				%table:B4M% B4M INNER JOIN
				%table:B4N% B4N ON
					B4N.B4N_FILIAL	= B4M.B4M_FILIAL AND
					B4N.B4N_SUSEP	= B4M.B4M_SUSEP AND
					B4N.B4N_CMPLOT	= B4M.B4M_CMPLOT AND
					B4N.B4N_NUMLOT	= B4M.B4M_NUMLOT AND
					B4N.%notDel%
			WHERE
				B4M.B4M_FILIAL = %xFilial:B4M% AND
				%exp:cWhere% AND
				B4N.B4N_FILIAL + B4N.B4N_SUSEP + B4N.B4N_CMPLOT + B4N.B4N_NUMLOT + B4N.B4N_NMGOPE %exp:cIN%(
					SELECT
					B4P.B4P_FILIAL + B4P.B4P_SUSEP + B4P.B4P_CMPLOT + B4P.B4P_NUMLOT + B4P.B4P_NMGOPE
					FROM %table:B4P% B4P WHERE 
					B4P.B4P_FILIAL = B4N.B4N_FILIAL AND
					B4P.B4P_SUSEP  = B4N.B4N_SUSEP AND
					B4P.B4P_CMPLOT = B4N.B4N_CMPLOT AND
					B4P.B4P_NUMLOT = B4N.B4N_NUMLOT AND
					B4P.B4P_NMGOPE = B4N.B4N_NMGOPE AND
					B4P.B4P_ORIERR = %exp:cTipRel% AND
					B4P.%notDel% )
				AND B4M.%notDel%
			ORDER BY %Order:B4N,1%
		endSQL
	endIf

	( cAlias )->( dbgoTop() )
	
	if( ( cAlias )->( !eof() ) )
		while( ( cAlias )->( !eof() ) .and. !oReport:Cancel() )
			if( oReport:Cancel() )
				alert( 'Processo cancelado pelo usuário' )
				exit
			endIf
			
			cNGUIAOPE	:= allTrim( ( cAlias )->( B4N_NMGOPE ) )
			cNGUIAPRE	:= allTrim( ( cAlias )->( B4N_NMGPRE ) )
			cCNES		:= allTrim( ( cAlias )->( B4N_CNES ) )
			cCodRDA		:= allTrim( ( cAlias )->( B4N_CODRDA ) )

			if( !empty( cCodRDA ) )
				BAU->( dbSeek( xFilial( "BAU" ) + cCodRDA ) )
				cCNPJCGC	:= BAU->BAU_CPFCGC
				cRZSocial	:= BAU->BAU_NOME
			else
				cCNPJCGC	:= ""
				cRZSocial	:= ""
			endIf

			cDadosCGC := "CNPJ/CPF: " + cCNPJCGC + space( 05 ) +;
				"CNES: " + cCNES + space( 05 ) +;
				"Nome / Razão Social: " + cRZSocial + space( 05 ) +;
				"Cod. RDA: " +  cCodRDA
							
			//--< Impressao dos DADOS CGC >--
			oReport:PrintText( cDadosCGC,oReport:Row(),010 )
			oReport:SkipLine( 1 )
			oReport:ThinLine()
			
			//--< Impressao das GUIAS >--
			oReport:Section( 1 ):Init()
			oGuia:Init()
							
			while( cNGUIAOPE == allTrim( ( cAlias )->( B4N_NMGOPE ) ) .and. cCodRDA	== allTrim( ( cAlias )->( B4N_CODRDA ) ) )
				cREEMBOLS	:= iif( allTrim( ( cAlias )->( B4N_IDEREE ) ) == "00000000000000000000","Nao","Sim" )
				cDTPROC		:= iif( !empty( ( cAlias )->( B4N_DPPRGU ) ),dToC( sToD( ( cAlias )->( B4N_DPPRGU ) ) ),dToC( dDataBase ) )

				oGuia:PrintLine()

				oReport:SkipLine( 1 )
				oReport:ThinLine()
				
				//--< Impressao dos ERROS MONITORAMENTO >---
				impErroGuia( cAlias,oReport )
				
				//--< Impressao dos PROCEDIMENTOS >--
				impProced( cAlias,oReport,oProc )
				
				( cAlias )->( dbSkip() )
			endDo

			oReport:endPage()
			oReport:IncMeter()
			
			oGuia:Finish()
			oReport:Section( 1 ):Finish()
		endDo
	else
		alert( "Não existem dado a ser impresso!" )
	endIf
	
	( cAlias )->( dbCloseArea() )
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} impProced
Impressao dos Procedimentos

@author    Jonatas Almeida
@version   1.xx
@since     23/08/2016
/*/
//------------------------------------------------------------------------------------------
static function impProced( cAlias,oReport,oProc )
	local cWhereB4O	:= ""
	local cAliasB4O	:= getNextAlias()
	
	local cCODTABELA:= ""
	local cGRPPROC	:= ""
	local cCODPROC	:= ""
	local cDESPROC	:= ""
	local cCODERROP	:= ""
	local cDESERROP	:= ""
	local cCAMPO	:= ""
	
	local cIn		:= ""
	
	oProc:Cell( "CODTABELA"	):SetBlock( { || cCODTABELA } )
	oProc:Cell( "GRPPROC"	):SetBlock( { || cGRPPROC } )
	oProc:Cell( "CODPROC"	):SetBlock( { || cCODPROC } )
	oProc:Cell( "DESPROC"	):SetBlock( { || cDESPROC } )
	oProc:Cell( "CODERROP"	):SetBlock( { || cCODERROP } )
	oProc:Cell( "DESERROP"	):SetBlock( { || cDESERROP } )
	oProc:Cell( "CAMPO"		):SetBlock( { || cCAMPO } )
	
	cWhereB4O := "%B4O.B4O_SUSEP = '"+ ( cAlias )->( B4N_SUSEP  ) +"' AND "
	cWhereB4O += "B4O.B4O_CMPLOT = '"+ ( cAlias )->( B4N_CMPLOT ) +"' AND "
	cWhereB4O += "B4O.B4O_NUMLOT = '"+ ( cAlias )->( B4N_NUMLOT ) +"' AND "
	cWhereB4O += "B4O.B4O_NMGOPE = '"+ ( cAlias )->( B4N_NMGOPE ) +"'%"
	
	if( MV_PAR07 == 1 )	//1-Todos os Eventos
		beginSQL Alias cAliasB4O
			SELECT DISTINCT B4O_CODTAB, B4O_CODGRU, B4O_CODPRO, B4P.B4P_CDCMER, B4P.B4P_CDCMGU
			FROM
			%table:B4O% B4O LEFT JOIN
			%table:B4P% B4P ON
			B4P.B4P_FILIAL = %xFilial:B4P% AND
			B4P.B4P_SUSEP  = B4O.B4O_SUSEP AND
			B4P.B4P_CMPLOT = B4O.B4O_CMPLOT AND
			B4P.B4P_NUMLOT = B4O.B4O_NUMLOT AND
			B4P.B4P_NMGOPE = B4O.B4O_NMGOPE AND
			B4P.B4P_NIVERR IN( 'E','P' ) AND
			B4P.D_E_L_E_T_ = ''
			WHERE
			B4O.B4O_FILIAL = %xFilial:B4O% AND
			%exp:cWhereB4O% AND
			B4O.%notDel%
		endSQL
	elseif( MV_PAR07 == 2 )	//2-Eventos com criticas
		beginSQL Alias cAliasB4O
			SELECT DISTINCT B4O_CODTAB, B4O_CODGRU, B4O_CODPRO, B4P.B4P_CDCMER, B4P.B4P_CDCMGU
			FROM
			%table:B4O% B4O INNER JOIN
			%table:B4P% B4P ON
			B4P.B4P_FILIAL = %xFilial:B4P% AND
			B4P.B4P_SUSEP  = B4O.B4O_SUSEP AND
			B4P.B4P_CMPLOT = B4O.B4O_CMPLOT AND
			B4P.B4P_NUMLOT = B4O.B4O_NUMLOT AND
			B4P.B4P_NMGOPE = B4O.B4O_NMGOPE AND
			B4P.B4P_NIVERR IN( 'E','P' ) AND
			B4P.D_E_L_E_T_ = ''
			WHERE
			B4O.B4O_FILIAL = %xFilial:B4O% AND
			%exp:cWhereB4O% AND
			B4O.%notDel%
		endSQL
	else //3-Eventos sem criticas
		beginSQL Alias cAliasB4O
			SELECT B4O_CODTAB, B4O_CODGRU, B4O_CODPRO, '' B4P_CDCMER, '' B4P_CDCMGU
			FROM
			%table:B4O% B4O 
			WHERE
				B4O.B4O_FILIAL = %xFilial:B4O% AND
				B4O.B4O_FILIAL + B4O.B4O_SUSEP + B4O.B4O_CMPLOT + B4O.B4O_NUMLOT + B4O.B4O_NMGOPE NOT IN(
					SELECT
					B4P.B4P_FILIAL + B4P.B4P_SUSEP + B4P.B4P_CMPLOT + B4P.B4P_NUMLOT + B4P.B4P_NMGOPE
					FROM %table:B4P% B4P WHERE 
					B4P.B4P_FILIAL = B4O.B4O_FILIAL AND
					B4P.B4P_SUSEP  = B4O.B4O_SUSEP AND
					B4P.B4P_CMPLOT = B4O.B4O_CMPLOT AND
					B4P.B4P_NUMLOT = B4O.B4O_NUMLOT AND
					B4P.B4P_NMGOPE = B4O.B4O_NMGOPE AND
					B4P.B4P_NIVERR IN( 'E','P' ) AND
					B4P.D_E_L_E_T_ = '' ) AND
				%exp:cWhereB4O% AND
				B4O.%notDel%
		endSQL
	endIf

	( cAliasB4O )->( dbGoTop() )
	
	if( ( cAliasB4O )->( !eof() ) )
		oReport:Section( 2 ):Init()
		oProc:Init()
		
		while( ( cAliasB4O )->( !eof() ) )
			cCODTABELA	:= ( cAliasB4O )->( B4O_CODTAB )
			cGRPPROC	:= ( cAliasB4O )->( B4O_CODGRU )
			cCODPROC	:= ( cAliasB4O )->( B4O_CODPRO )
			cDESPROC	:= allTrim( posicione( "BTQ",1,xFilial( "BTQ" ) + cCODTABELA + cCODPROC,"BTQ_DESTER" ) )
			cCODERROP	:= ( cAliasB4O )->( B4P_CDCMER )
			cDESERROP	:= allTrim( posicione( "BTQ",1,xFilial( "BTQ" ) + "38" + cCODERROP,"BTQ_DESTER" ) )
			cCAMPO		:= ( cAliasB4O )->( B4P_CDCMGU )
			
			oProc:PrintLine()
			
			( cAliasB4O )->( dbSkip() )
		endDo
		
		oReport:ThinLine()
		oProc:Finish()
		oReport:Section( 2 ):Finish()
	endIf
	
	( cAliasB4O )->( dbCloseArea() )
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} impErroGuia
Impressao dos erros de monitoramento

@author    Jonatas Almeida
@version   1.xx
@since     23/08/2016
/*/
//------------------------------------------------------------------------------------------
static function impErroGuia( cAlias,oReport )
	local cWhereB4P	:= ""
	local cAliasB4P	:= getNextAlias()

	cWhereB4P := "%B4P.B4P_SUSEP = '"+ ( cAlias )->( B4N_SUSEP  ) +"' AND "
	cWhereB4P += "B4P.B4P_CMPLOT = '"+ ( cAlias )->( B4N_CMPLOT ) +"' AND "
	cWhereB4P += "B4P.B4P_NUMLOT = '"+ ( cAlias )->( B4N_NUMLOT ) +"' AND "
	cWhereB4P += "B4P.B4P_NMGOPE = '"+ ( cAlias )->( B4N_NMGOPE ) +"' AND "
	cWhereB4P += "B4P.B4P_NIVERR = 'G'%"

	beginSQL Alias cAliasB4P
		SELECT DISTINCT B4P.B4P_CDCMER
		FROM
		%table:B4P% B4P
		WHERE
		B4P.B4P_FILIAL = %xFilial:B4P% AND
		%exp:cWhereB4P% AND
		B4P.%notDel%
	endSQL

	( cAliasB4P )->( dbGoTop() )

	if( ( cAliasB4P )->( !eof() ) )
		oReport:PrintText( "Erro Guia",oReport:Row(),010 )
		oReport:SkipLine( 1 )

		while( ( cAliasB4P )->( !eof() ) )
			oReport:PrintText( ( cAliasB4P )->( B4P_CDCMER ) + " - " + allTrim( posicione( "BTQ",1,xFilial( "BTQ" ) + "38" + ( cAliasB4P )->( B4P_CDCMER ),"BTQ_DESTER" ) ),oReport:Row(),010 )
			oReport:SkipLine( 1 )

			( cAliasB4P )->( dbSkip() )
		endDo
						
		oReport:ThinLine()
		oReport:SkipLine( 1 )
	endIf
					
	( cAliasB4P )->( dbCloseArea() )
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ajustaSX1
Inclusao das perguntas no arquivo SX1

@author    Jonatas Almeida
@version   1.xx
@since     22/08/2016
/*/
//------------------------------------------------------------------------------------------
static function ajustaSX1()
	local aHelpP  := {}
	local aHelpE  := {}
	local aHelpS  := {}
	local cPerg	  := "PLSR270"

	aadd( aHelpP, "Informe o numero da Operadora" )
	aadd( aHelpP, "                            " )
	aadd( aHelpP, "                            " )
	aHelpE := aHelpS := aHelpP
	putSX1( cPerg,"01","Operadora","Operadora","Operadora","mv_ch1","C",06,0,0,"G"," ","B89PLS"," "," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )

	aHelpP := {}
	aadd( aHelpP, "Informe o mês de competencia" )
	aadd( aHelpP, "                            " )
	aadd( aHelpP, "                            " )
	aHelpE := aHelpS := aHelpP
	putSX1( cPerg,"02","Mês competência","Mês competência","Mês competência","mv_ch2","C",02,0,0,"G"," ",""," "," ","mv_par02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )
	
	aHelpP := {}
	aadd( aHelpP, "Informe o ano de competencia" )
	aadd( aHelpP, "                            " )
	aadd( aHelpP, "                            " )
	aHelpE := aHelpS := aHelpP
	putSX1( cPerg,"03","Ano competência","Ano competência","Ano competência","mv_ch3","C",04,0,0,"G"," ",""," "," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )
	
	aHelpP := {}
	aadd( aHelpP, "Informe o numero do lote    " )
	aadd( aHelpP, "                            " )
	aadd( aHelpP, "                            " )
	aHelpE := aHelpS := aHelpP
	putSX1( cPerg,"04","Do Lote","Do Lote","Do Lote","mv_ch4","C",12,0,0,"G"," ","B4MLOT"," "," ","mv_par04"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )

	aHelpP := {}
	aadd( aHelpP, "Informe o numero do lote    " )
	aadd( aHelpP, "                            " )
	aadd( aHelpP, "                            " )
	aHelpE := aHelpS := aHelpP
	putSX1( cPerg,"05","Ate Lote","Ate Lote","Ate Lote","mv_ch5","C",12,0,0,"G"," ","B4MLOT"," "," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )

	aHelpP := {}
	aadd( aHelpP, "Informe o tipo de guia desejado" )
	aadd( aHelpP, "                            " )
	aadd( aHelpP, "                            " )
	aHelpE := aHelpS := aHelpP
	putSX1( cPerg,"06","Guias criticadas","Guias criticadas","Guias criticadas","mv_ch6","N",1,0,0,"C"," ",""," "," ","mv_par06","1-Todas as Guias"," "," "," ","2-Guias com críticas"," "," ","3-Guias sem críticas"," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )
	
	aHelpP := {}
	aadd( aHelpP, "Informe o tipo de evento desejado" )
	aadd( aHelpP, "                            " )
	aadd( aHelpP, "                            " )
	aHelpE := aHelpS := aHelpP
	putSX1( cPerg,"07","Eventos criticados","Eventos criticados","Eventos criticados","mv_ch7","N",1,0,0,"C"," ",""," "," ","mv_par07","1-Todos Eventos"," "," "," ","2-Eventos com críticas"," "," ","3-Eventos sem críticas"," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )

	aHelpP := {}
	aadd( aHelpP, "Informe o tipo do relatorio " )
	aadd( aHelpP, "                            " )
	aadd( aHelpP, "                            " )
	aHelpE := aHelpS := aHelpP
	putSX1( cPerg,"08","Relatório De","Relatório De","Relatório De","mv_ch8","N",1,0,0,"C"," ",""," "," ","mv_par08","1-Sistema"," "," "," ","2-Retorno"," "," ","3-Qualidade"," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS )
return