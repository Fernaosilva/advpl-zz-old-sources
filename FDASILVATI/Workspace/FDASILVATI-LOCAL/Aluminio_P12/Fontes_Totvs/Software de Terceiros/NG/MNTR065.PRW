#Include "Protheus.ch"
#Include "MNTR065.CH"

#DEFINE _nSizeFil NGMTAMFIL()

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTR065
Relatório de horas por atividades da parte diária

@author Evaldo Cevinscki Jr.
@author Implementado no produto padrão André Felipe Joriatti
@since 05/12/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------

Function MNTR065

	If !MNT850COMPQ()
		//---------------------------------------
		// Retorna conteúdo de variáveis padrões
		//---------------------------------------
		NGRETURNPRM( aNGBEGINPRM )
		Return Nil
	EndIf

	Private WNREL    := "MNTR065"
	Private cPERG    := "MNTR065   "
	Private LIMITE   := 132
	Private cDESC1   := STR0001 // "Relatorio de Horas por Atividade apresentará a relação entre as horas acumuladas "
	Private cDESC2   := STR0002 // "no periodo filtrado de determinada atividade em relação as horas disponíveis."
	Private cDESC3   := ""
	Private cSTRING  := "TV1"
	Private aSM0Area := SM0->( GetArea() )
	Private cOldEmp  := cEmpAnt
	Private cOldFil  := cFilAnt
		
	Private NOMEPROG := "MNTR065"
	Private TAMANHO  := "M"
	Private aRETURN  := { STR0003,1,STR0004,1,2,1,"",1 }   // "Zebrado" ### "Administracao"
	Private TITULO   := STR0005 // "Relatório de Horas por Atividade"
	Private nTIPO    := 0
	Private nLASTKEY := 0
	Private CABEC1   := Nil
	Private CABEC2   := Nil

	SETKEY( VK_F9,{ || NGVersao( "MNTR065",1 ) } )

	/*
	Variaveis utilizadas para parametros
	mv_par01 // De Motorista
	mv_par02 // Ate Motorista
	mv_par03 // De Data
	mv_par04 // Ate Data
	mv_par05 // De Rota
	mv_par06 // Ate Rota
	mv_par07 // De Veiculo
	mv_par08 // Ate Veiculo
	mv_par09 // De Empresa/Filial
	mv_par10 // Ate Empresa/Filial
	*/

	DbSelectArea( "SX1" )
	DbSetOrder( 01 )
	If DbSeek( cPERG + "14" )
		DbSeek( cPERG + "01" )
		While !Eof() .And. cPERG == SX1->X1_GRUPO
			RecLock( "SX1",.F. )
			DbDelete()
			MsUnLock("SX1")
			DbSkip()
		End While
	EndIf

	DbSelectArea( "SX1" )
	DbSetOrder( 01 )
	If !DbSeek( cPERG + "01" )
		aPerg := {}
		aAdd( aPerg,{ STR0006,"C",2 + _nSizeFil,0,"If( Empty( MV_PAR01 ),.T.,ExistCpo( 'SM0',MV_PAR01 ) )","NGEMFI","G","","","","","","@!" } )  //"De Empresa/Filial   ?"
		aAdd( aPerg,{ STR0007,"C",2 + _nSizeFil,0,"If( AteCodigo( 'SM0',MV_PAR01,MV_PAR02 ),.T.,.F. )","NGEMFI","G","","","","","","@!" } )  //"Ate Empresa/Filial  ?"
		aAdd( aPerg,{ STR0008,"C",NGSX3TAM( "T9_CCUSTO" ),0,"If( Empty( MV_PAR03 ),.T.,ExistCpo( 'CTT',MV_PAR03 ) )","CTT","G","","","","","","@!" } ) //"De Frente           ?"
		aAdd( aPerg,{ STR0009,"C",NGSX3TAM( "T9_CCUSTO" ),0,"If( AteCodigo( 'CTT',MV_PAR03,MV_PAR04 ),.T.,.F. )","CTT","G","","","","","","@!" } ) //"Ate Frente          ?"
		aAdd( aPerg,{ STR0010,"C",06,0,"If( Empty( MV_PAR05 ),.T.,ExistCpo( 'ST6',MV_PAR05 ) )","ST6","G","","","","","","@!" } ) //"De Família          ?"
		aAdd( aPerg,{ STR0011,"C",06,0,"If( AteCodigo( 'ST6',MV_PAR05,MV_PAR06 ),.T.,.F. )","ST6","G","","","","","","@!" } ) //"Ate Família         ?"
		aAdd( aPerg,{ STR0012,"C",16,0,"If( Empty( MV_PAR07 ),.T.,ExistCpo( 'ST9',MV_PAR07 ) )","ST9","G","","","","","","@!" } ) //"De     Bem          ?"
		aAdd( aPerg,{ STR0013,"C",16,0,"AteCodigo( 'ST9',MV_PAR07,MV_PAR08 )","ST9","G","","","","","","@!" } ) //"Ate     Bem         ?"
		aAdd( aPerg,{ STR0014,"D",8,0,"NAOVAZIO()","","G","","","","","","99/99/99",STR0014,STR0014 } )  //"De Data             ?"###"De Data             ?"###"De Data             ?"
		aAdd( aPerg,{ STR0033,"D",8,0,"VLDDT065()","","G","","","","","","99/99/99",STR0033,STR0033 } )//"Ate Data            ?"###"Ate Data            ?"###"Ate Data            ?" 
		aAdd( aPerg,{ STR0015,"N",1,0,"NaoVazio()","","C",STR0016,STR0017,STR0018,"","","", } )                       //"Tipo Relatório      ?"###"Sintético"###"Analítico"###"Resumo"
		aAdd( aPerg,{ STR0019,"C",3,0,"If( Empty( MV_PAR12 ),.T.,ExistCpo( 'TV0',MV_PAR12 ) )","TV0","G","","","","","","@!" } ) //"De Atividade        ?"
		aAdd( aPerg,{ STR0020,"C",3,0,"If( AteCodigo( 'TV0',MV_PAR12,MV_PAR13 ),.T.,.F. )","TV0","G","","","","","","@!" } ) //"Ate Atividade       ?"
		
		NgChkSx1( cPERG,aPerg )
	EndIf

	DbSelectArea( "SX1" )
	DbSetOrder( 01 )
	If DbSeek( cPERG+"01" )
		RecLock( "SX1",.F. )
		SX1->X1_F3 := "NGEMFI"
		SX1->( MsUnLock() )
	Endif
	If DbSeek( cPERG + "02" )
		RecLock( "SX1",.F. )
		SX1->X1_F3 := "NGEMFI"
		SX1->( MsUnLock() )
	Endif

	Pergunte( cPERG,.F. )
		
	//------------------------------------------
	// Envia controle para a funcao SETPRINT
	//------------------------------------------
	WNREL := SetPrint( cSTRING,WNREL,cPERG,TITULO,cDESC1,cDESC2,cDESC3,.F.,"" )

	If nLASTKEY = 27
		Set Filter To
		DbSelectArea( "TV1" )
		RestArea( aSM0Area )
		cEmpAnt := cOldEmp
		cFilAnt := cOldFil
		Return Nil
	EndIf

	SetDefault( aReturn,cSTRING )
	RptStatus( { |lEND| R065Imp( @lEND,WNREL,TITULO,TAMANHO ) },TITULO )

	DbSelectArea( "TV1" )

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTR065
Impressão do relatório

@author Evaldo Cevinscki Jr.
@autor Implementado no produto padrão André Felipe Joriatti
@since 05/12/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------

Static Function R065Imp( lEND,WNREL,TITULO,TAMANHO )

	Local aTable    := { { "TV1" },{ "TV2" },{ "TV0" },{ "ST6" },{ "ST9" } }
	Local cAliasQry
	Local cQuery
	Local nX
	Local nZ
	Local aRECTV1 := {}
	Local cFilAte := ''
		
	Private cRODATXT := ""
	Private nCNTIMPR := 0
	Private li       := 80
	Private m_pag    := 1
	Private cFiliIni
	Private aHrsHTB  := {}

	nTIPO  := IIf( aReturn[4] == 1,15,18 )

	If MV_PAR11 == 3
		CABEC1 := "                                                                          Horas       Horas       Participação"
		CABEC2 := STR0021 // "Código            Descrição                                               Atividade   Disponiv.   da Atividade"
	Else
		CABEC1 := "                                                            Horas         Horas       Horas       Participação"
		CABEC2 := STR0022 //"Código            Descrição                                 Trabalhadas   Atividade   Disponiv.   da Atividade"
	EndIf

	/*
			  1         2         3         4         5         6         7         8         9         0         1         2         3  
	0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
	*************************************************************************************************************************************
																Relatório de Horas por Atividade
	*************************************************************************************************************************************
																Horas         Horas       Horas       Participação 
	Código            Descrição                                 Trabalhadas   Atividade   Disponiv.   da Atividade
	*************************************************************************************************************************************
	Negócio: XXXXXXXXXXXXXXXXXXXX                                               Atividade: XXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
	Período: 99/99/9999 a 99/99/9999			
	Família: XXXXXX - XXXXXXXXXXXXXXXXXXXX
		
	xxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   999,999.99  999,999.99  999,999.99    9,999.99%   
	xxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   999,999.99  999,999.99  999,999.99    9,999.99%   
	xxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   999,999.99  999,999.99  999,999.99    9,999.99%   
	xxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   999,999.99  999,999.99  999,999.99    9,999.99%   
	xxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   999,999.99  999,999.99  999,999.99    9,999.99%   

							Total Atividade:                           999,999.99   999,999.99  999,999.99   9,999.99%
		
	*/

	aDBF := {}
	aAdd( aDBF,{ "EMPRESA"	,"C",2,0 } )
	aAdd( aDBF,{ "FILIAL"	,"C",_nSizeFil,0 } )
	aAdd( aDBF,{ "NOMFL"	,"C",15,0 } )
	aAdd( aDBF,{ "CODBEM"	,"C",16,0 } )
	aAdd( aDBF,{ "CODFAMI"	,"C",6,0 } )
	aAdd( aDBF,{ "FRENTE"	,"C",NGSX3TAM( "T9_CCUSTO" ),0 } )
	aAdd( aDBF,{ "ATIVID"	,"C",3,0 } )
	aAdd( aDBF,{ "DTSERV"	,"D",8,0 } )
	aAdd( aDBF,{ "HRATINI"	,"C",5,0 } )
	aAdd( aDBF,{ "HRATFIM"	,"C",5,0 } )    
	aAdd( aDBF,{ "HRSDPN"	,"N",9,2 } )
	aAdd( aDBF,{ "HRSHTB"	,"N",9,2 } )
	aAdd( aDBF,{ "HRSATI"	,"N",9,2 } )
	aAdd( aDBF,{ "CHAVETV2" ,"C",31,0 } )

	cArqr002 := CriaTrab( aDBF )
	DbUseArea( .T.,,cArqr002,"TRB",.F. )
	cIntrbR021 := Left( cArqr002,7 ) + "A"
	cIntrbR022 := Left( cArqr002,7 ) + "B"
	cIntrbR023 := Left( cArqr002,7 ) + "C"
		
	IndRegua( "TRB",cIntrbR021,"ATIVID+EMPRESA+FILIAL+CODFAMI",,,STR0023 ) // "Selecionando Registros..."
	IndRegua( "TRB",cIntrbR022,"ATIVID+EMPRESA+FILIAL+CODBEM",,,STR0023 )  // "Selecionando Registros..."
	IndRegua( "TRB",cIntrbR023,"ATIVID+EMPRESA+FILIAL",,,STR0023 )         // "Selecionando Registros..."

	DbClearIndex()
	DbSetIndex( cIntrbR021 + OrdBagExt() )
	DbSetIndex( cIntrbR022 + OrdBagExt() )
	DbSetIndex( cIntrbR023 + OrdBagExt() )

	cAliasQry := GetNextAlias()

	aEmpFil := 	f065RetEmp( MV_PAR01,MV_PAR02 )
	cEmpOld := cEmpAnt
	SetRegua( Len( aEmpFil ) )
	For nZ := 1 To Len( aEmpFil )
        
		_cEmpAnt := aEmpFil[nZ][1]
			
		cFilAnt  := aEmpFil[nZ][2] 
		
		If Len(aEmpFil[nZ]) > 2                       
			cFilAte := aEmpFil[nZ][3]
		Else
			cFilAte := aEmpFil[nZ][2]
		EndIf
			
		IncRegua()

		If Empty( NGRETCPEMP( "SX2",01,"X2_ARQUIVO","TV1",_cEmpAnt ) ) .Or.;
			Empty( NGRETCPEMP( "SX2",01,"X2_ARQUIVO","TV2",_cEmpAnt ) ) .Or.;
			Empty( NGRETCPEMP( "SX2",01,"X2_ARQUIVO","ST9",_cEmpAnt ) ) .Or.;
			Empty( NGRETCPEMP( "SX2",01,"X2_ARQUIVO","TV0",_cEmpAnt ) ) .Or.;
			!M985ChkTbl( { "TV1","TV2","ST9","TV0" },_cEmpAnt )
			Loop
		EndIf

		cQuery := " SELECT A.TV1_FILIAL,A.TV1_CODBEM,A.TV1_DTSERV,A.TV1_TURNO,B.TV2_CODFRE,B.TV2_CODATI,B.TV2_HRINI,B.TV2_HRFIM,C.T9_CODFAMI,"
		cQuery += " C.T9_CALENDA,A.TV1_EMPRES,B.TV2_EMPRES,D.TV0_TIPHOR,A.TV1_HRFIM,A.TV1_HRINI,A.R_E_C_N_O_,B.TV2_TOTHOR,D.TV0_CODATI"
		cQuery += " FROM " + NGRETCPEMP( "SX2",01,"X2_ARQUIVO","TV1",_cEmpAnt )+" A," + NGRETCPEMP( "SX2",01,"X2_ARQUIVO","TV2",_cEmpAnt ) + " B," + NGRETCPEMP( "SX2",01,"X2_ARQUIVO","ST9",_cEmpAnt ) + " C," + NGRETCPEMP( "SX2",01,"X2_ARQUIVO","TV0",_cEmpAnt ) + " D"
		cQuery += " WHERE A.TV1_CODBEM||A.TV1_HRINI=B.TV2_CODBEM||B.TV2_PDIHRI AND A.TV1_CODBEM=C.T9_CODBEM AND C.T9_SITBEM = 'A'"
		cQuery += " AND A.TV1_DTSERV = B.TV2_DTSERV AND A.TV1_TURNO = B.TV2_TURNO"
		cQuery += " AND (A.TV1_EMPRES||A.TV1_FILIAL) = (B.TV2_EMPRES||B.TV2_FILIAL)"
		cQuery += " AND A.TV1_FILIAL BETWEEN '" + cFilAnt + "' AND '" + cFilAte + "'"
		cQuery += " AND A.TV1_DTSERV BETWEEN '" + DTOS( MV_PAR09 ) + "' AND '" + DTOS( MV_PAR10 ) + "'"
		cQuery += " AND B.TV2_CODFRE BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
		cQuery += " AND B.TV2_CODATI BETWEEN '" + MV_PAR12 + "' AND '" + MV_PAR13 + "'"
		
		If MV_PAR11 == 1
			cQuery += " AND C.T9_CODFAMI BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
		EndIf
		cQuery += " AND C.T9_CODBEM  BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "'"

		cQuery += " AND B.TV2_CODATI = D.TV0_CODATI "
		cQuery += " AND A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_<>'*' AND C.D_E_L_E_T_<>'*' AND D.D_E_L_E_T_<>'*'"
		cQuery += " ORDER BY B.TV2_CODATI,A.TV1_EMPRES,A.TV1_FILIAL,C.T9_CODFAMI,A.TV1_CODBEM,A.TV1_DTSERV"
		cQuery := ChangeQuery( cQuery )

		DbUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ),cAliasQry, .F., .T. )

		ProcRegua( LastRec() )
		
		aRecTRBR := {}

		DbSelectArea( cALIASQRY )
		While !EoF()

			If MV_PAR11 == 2
				cSeek := ( cALIASQRY )->TV2_CODATI + _cEmpAnt + ( cALIASQRY )->TV1_FILIAL + ( cALIASQRY )->TV1_CODBEM
			ElseIf MV_PAR11 == 1
				cSeek := ( cALIASQRY )->TV2_CODATI + _cEmpAnt + ( cALIASQRY )->TV1_FILIAL+( cALIASQRY )->T9_CODFAMI
			Else
				cSeek := ( cALIASQRY )->TV2_CODATI + _cEmpAnt + ( cALIASQRY )->TV1_FILIAL
			EndIf

			nDifHrsTV1 := HTON( ( cALIASQRY )->TV1_HRFIM ) - HTON( ( cALIASQRY )->TV1_HRINI )
			DbSelectArea( "TRB" )
			DbSetOrder( MV_PAR11 )
			If !DbSeek( cSeek )
				lRecTrue := .T.
				TRB->( DbAppend() )

				TRB->EMPRESA	:= _cEmpAnt
				TRB->FILIAL		:= ( cALIASQRY )->TV1_FILIAL
				DbSelectArea( "SM0" )
				SM0->( DbSetOrder( 1 ) )
				If MsSeek( _cEmpAnt + ( cALIASQRY )->TV1_FILIAL )
					TRB->NOMFL := SM0->M0_FILIAL
				Else
					TRB->NOMFL := " "
				EndIf
				TRB->CODBEM		:= ( cALIASQRY )->TV1_CODBEM
				TRB->CODFAMI	:= ( cALIASQRY )->T9_CODFAMI
				dDtServ 		:= STOD( ( cALIASQRY )->TV1_DTSERV )
				TRB->FRENTE		:= ( cALIASQRY )->TV2_CODFRE
				TRB->ATIVID		:= ( cALIASQRY )->TV2_CODATI
				TRB->DTSERV		:= STOD((cALIASQRY )->TV1_DTSERV)
				TRB->HRATINI	:= ( cALIASQRY )->TV2_HRINI
				TRB->HRATFIM	:= ( cALIASQRY )->TV2_HRFIM
				TRB->HRSHTB		:= 0

				
				TRB->HRSDPN := fRetHrsDRes( cALIASQRY )
				

				If ( cALIASQRY )->TV0_TIPHOR == "1" // Horas Trabalhadas
					TRB->HRSHTB	:= HTON( ( cALIASQRY )->TV2_TOTHOR )
				EndIf
				If ( ( cALIASQRY )->TV0_TIPHOR == "1" .And. ( cALIASQRY )->TV0_CODATI == ( cALIASQRY )->TV2_CODATI) .Or. ( ( cALIASQRY )->TV0_TIPHOR != "1" )
					TRB->HRSATI	:= HTON( ( cALIASQRY )->TV2_TOTHOR )
				EndIf 			
			Else
				lRecTrue := .F.
				RecLock( "TRB",.F. )
				If dDtServ <> STOD( ( cALIASQRY )->TV1_DTSERV )
					dDtServ := STOD( ( cALIASQRY )->TV1_DTSERV )
				EndIf
				If ( cALIASQRY )->TV0_TIPHOR == "1" // Horas Trabalhadas
					TRB->HRSHTB	+= HTON( ( cALIASQRY )->TV2_TOTHOR )
				EndIf
				If (( cALIASQRY )->TV0_TIPHOR == "1" .And. ( cALIASQRY )->TV0_CODATI == ( cALIASQRY )->TV2_CODATI)  .Or. ( ( cALIASQRY )->TV0_TIPHOR != "1" )
					TRB->HRSATI += HTON( ( cALIASQRY )->TV2_TOTHOR )
				EndIf
			EndIf

			// nPOS := aScan( aRECTV1,{ |x| x[1] + x[3] == ( cALIASQRY )->( TV1_FILIAL+TV1_EMPRES+;
				// TV1_CODBEM+TV1_DTSERV+TV1_TURNO+TV2_CODATI ) } ) // So entra quando o pai (TV1) nao foi 'processado'

			nPos := aScan( aRECTV1,{ |x| x == ( cALIASQRY )->( TV1_FILIAL+TV1_EMPRES+TV1_CODBEM+TV1_DTSERV+TV1_TURNO+TV1_HRINI+TV1_HRFIM ) } )
			nPos := 1
			If nPOS == 0

				TRB->CHAVETV2 := ( cALIASQRY )->( TV1_FILIAL + TV1_EMPRES + TV1_CODBEM + TV1_DTSERV + TV1_TURNO )

				aMinMax := MINMAX055( TRB->CHAVETV2,( cALIASQRY )->TV1_HRINI,( cALIASQRY )->TV1_HRFIM )
				If Len( aMinMax ) > 0
					If HTON( aMinMax[1][2] ) > HTON( aMinMax[1][1] )
						nHrsDisp := ( HTON( aMinMax[1][2] ) - HTON( aMinMax[1][1] ) )
					Else
						nHrsDisp := 24 - HTON(aMinMax[1][1] ) + HTON( aMinMax[1][2] )
					EndIf

					If lRecTrue
						TRB->HRSDPN := nHrsDisp
					Else
						TRB->HRSDPN += nHrsDisp
					EndIf
					nHrsDisp := 0
				EndIf

				// aAdd( aRECTV1,{ ( cALIASQRY )->TV1_FILIAL + ( cALIASQRY )->TV1_EMPRES + ( cALIASQRY )->TV1_CODBEM + ( cALIASQRY )->TV1_DTSERV + ;
					// ( cALIASQRY )->TV1_TURNO,TRB->HRSDPN,( cALIASQRY )->TV2_CODATI } )
				aAdd( aRECTV1,( cALIASQRY )->( TV1_FILIAL+TV1_EMPRES+TV1_CODBEM+TV1_DTSERV+TV1_TURNO+TV1_HRINI+TV1_HRFIM ) )
			EndIf

			TRB->( MsUnLock() )

			// Acumula Horas Trabalhadas por Familia ou Bem
			If ( cALIASQRY )->TV0_TIPHOR == "1"
				nHTB := TRB->HRSHTB
				nPos := aScan( aHrsHTB,{|x| x[1] == SubStr( cSeek,4,Len( cSeek ) ) } )
				If nPos <> 0
					aHrsHTB[nPos][2] := nHTB
				Else
				   aAdd( aHrsHTB,{ SubStr( cSeek,4,Len( cSeek ) ),nHTB } )
				EndIf			
			EndIf

			DbSelectArea( cALIASQRY )
			DbSkip()
		End While
		( cALIASQRY )->( DbCloseArea() )

	Next nZ

	RestArea( aSM0Area )
	cEmpAnt := cEmpOld
	cFilAnt := cOldFil

	DbSelectArea( "TRB" )
	DbGoTop()
	If RecCount() = 0
		MsgInfo( STR0024,STR0025 ) //"Não existem dados para imprimir o relatório."###"ATENÇAO"
		DbSelectArea( "TRB" )
		Use
		FErase( cArqr002 + GetDbExtension() )
		FErase( cIntrbR021 + OrdBagExt() )
		FErase( cIntrbR022 + OrdBagExt() )
		FErase( cIntrbR023 + OrdBagExt() )
		Return .F.
	EndIf

	Processa( { |lEND| fProc065() },STR0026 ) // "Processando Arquivo..."

	RODA( nCNTIMPR,cRODATXT,TAMANHO )
	Set Filter To
	Set Device To Screen
	If aReturn[5] == 1
		Set Printer To
		dbCommitAll()
		OurSpool( WNREL )
	EndIf
	MS_FLUSH()
	DbSelectArea( "TRB" )
	Use
	FErase( cArqr002 + GetDbExtension() )
	FErase( cIntrbR021 + OrdBagExt() )
	FErase( cIntrbR022 + OrdBagExt() )
	FErase( cIntrbR023 + OrdBagExt() )

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fProc065
Impressão do relatório

@author Evaldo Cevinscki Jr.
@autor Implementado no produto padrão André Felipe Joriatti
@since 05/12/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------

Static Function fProc065()

	Local cFil	      := " "
	Local cFam	      := " " 
	Local cAti	      := " "
	Local cEmpr       := " "
	Local lJAIMPRIMIU := .T.
	Local lRet        := .T.

	// Acumuladores
	Local nTotHTB     := 0
	Local nTotATI     := 0
	Local nTotDPN     := 0
	Local nI          := 0

	DbSelectArea( "TRB" )
	DbSetOrder( MV_PAR11 )
	DbGoTop()
	SetRegua( LastRec() )
	While !Eof()

		If MV_PAR11 != 3
			If cAti <> TRB->ATIVID .Or. cFil <> TRB->FILIAL .Or. cEmpr <> TRB->EMPRESA
				If !Empty( cAti ) .Or. !Empty( cFil ) .Or. !Empty( cEmpr )
					Li := 80					
				EndIf
				SomaLinha()
				cAti	:= TRB->ATIVID
				cFil 	:= TRB->FILIAL
				cEmpr := TRB->EMPRESA
			EndIf
		Else
			If nI == 0 .Or. cAti <> TRB->ATIVID
				cAti  := TRB->ATIVID
				cFil  := TRB->FILIAL
				cEmpr := TRB->EMPRESA
				If nI == 0
					SomaLinha()
					nI++
				EndIf
			EndIf
		EndIf
			
		DbSelectArea( "TRB" )
		While !Eof() .And. ( ( MV_PAR11 != 3 .And. cAti == TRB->ATIVID .And. TRB->EMPRESA == cEmpr .And. TRB->FILIAL == cFil ) .Or.;
								 ( MV_PAR11 == 3 .And. cAti == TRB->ATIVID ) )
			IncRegua()
			nHTB := 0
			If MV_PAR11 == 1
				@ Li,000 PSay TRB->CODFAMI
				@ Li,018 PSay NGSEEK( "ST6",TRB->CODFAMI,1,"ST6->T6_NOME" )
				nPos := aScan( aHrsHTB,{ |x| x[1] == TRB->EMPRESA + TRB->FILIAL + TRB->CODFAMI } )
			ElseIf MV_PAR11 == 2
				@ Li,000 PSay TRB->CODBEM
				@ Li,018 PSay NGSEEK( "ST9",TRB->CODBEM,1,"ST9->T9_NOME" )
				nPos := aScan( aHrsHTB,{ |x| x[1] == TRB->EMPRESA + TRB->FILIAL + TRB->CODBEM } )
			Else
				@ Li,000 PSay TRB->ATIVID	
				@ Li,018 PSay NGSEEK( "TV0",TRB->ATIVID,1,"TV0->TV0_NOME" )
				nPos := aScan( aHrsHTB,{ |x| x[1] == TRB->EMPRESA + TRB->FILIAL } )
			EndIf

			If nPos <> 0
				nHTB := aHrsHTB[nPos][2]
			EndIf

			If MV_PAR11 != 3
				@ Li,061 + ( 10 - Len( NTOH( nHTB ) ) ) PSay NTOH( nHTB )
			EndIf

			@ Li,073 + ( 10 - Len( NTOH( TRB->HRSATI ) ) ) PSay NTOH( TRB->HRSATI )
			@ Li,085 + ( 10 - Len( NTOH( TRB->HRSDPN ) ) ) PSay NTOH( TRB->HRSDPN )
			nEficAt	:= ( TRB->HRSATI / TRB->HRSDPN ) * 100 // Horas disponíveis
			@ Li,099 PSay nEficAt Picture "@E 9,999.99%" 

			nTotHTB += nHTB
			nTotATI += TRB->HRSATI
			If MV_PAR11 == 3
				nTotDPN := TRB->HRSDPN
			Else
				nTotDPN += TRB->HRSDPN
			EndIf
					
			cEmpr 	:= TRB->EMPRESA
			If MV_PAR11 != 3
				SomaLinha( 58 )
			EndIf

			DbSelectArea( "TRB" )
			DbSkip()

		End While
		If ( MV_PAR11 != 3 .And. cAti <> TRB->ATIVID ) .Or. TRB->EMPRESA <> cEmpr .Or. TRB->FILIAL <> cFil .Or. EoF()

			If MV_PAR11 == 3
				SomaLinha( 58 )
			EndIf

			@ Li,010 PSay STR0027 // "Total...: "
			If MV_PAR11 != 3
				@ Li,061 + ( 10 - Len( NTOH( nTotHTB ) ) ) PSay NTOH( nTotHTB )
			Endif
			@ Li,073 + ( 10 - Len( NTOH( nTotATI ) ) ) PSay NTOH( nTotATI )
			@ Li,085 + ( 10 - Len( NTOH( nTotDPN ) ) ) PSay NTOH( nTotDPN )
			nEficAt	:= ( nTotATI / nTotDPN ) * 100
			@ Li,099 PSay nEficAt Picture "@E 9,999.99%" 
				
			nTotHTB := 0
			nTotATI := 0
			nTotDPN := 0
			SomaLinha( 58 )
			SomaLinha( 58 )

		ElseIf MV_PAR11 == 3
			SomaLinha( 58 )
		EndIf

	End While

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} VLDDT065
Valida o parametro ate data

@author Evaldo Cevinscki Jr.
@autor Implementado no produto padrão André Felipe Joriatti
@since 05/12/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------

Function VLDDT065()
	
	lRet := .T.

	If  MV_PAR10 < MV_PAR09
		MsgStop( STR0028 ) // "Data final não pode ser inferior à data inicial!"
		lRet := .F.
	EndIf

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} VLDDT065
Controle de quebra de linha e cabecalho

@author Evaldo Cevinscki Jr.
@autor Implementado no produto padrão André Felipe Joriatti
@since 05/12/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------

Static Function Somalinha()

	Local nVerif := If( nTIPO == 15,75,58 )
	Local lRet   := .T.

	Li++

	If Li > nVerif .And. Li <> 81
	   Cabec( titulo,cabec1,cabec2,nomeprog,tamanho,nTipo )
	   Somalinha()
	EndIf
	If Li == 81
		Cabec( titulo,cabec1,cabec2,nomeprog,tamanho,nTipo )
		If MV_PAR11 != 3
			@ Li,000 PSay STR0029 //"Negócio: "
			@ Li,009 PSay TRB->FILIAL
			@ Li,025 PSay " - " + TRB->NOMFL
			@ Li,076 PSay STR0030  //"Atividade:"
			@ Li,087 PSay TRB->ATIVID + " - "
			@ Li,093 PSay NGSEEK( "TV0",TRB->ATIVID,1,"TV0->TV0_NOME" )
			Somalinha()
		EndIf
		@ Li,000 Psay STR0031 + DTOC( MV_PAR09 ) + STR0032 + DTOC( MV_PAR10 ) // "Período: "###" a "
		Somalinha()
	EndIf

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} VLDDT065
Retorna Empresa , Filial de Inicio e Filial Fim para pesq.

@author Evaldo Cevinscki Jr.
@autor Implementado no produto padrão André Felipe Joriatti
@since 05/12/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------

Static Function f065RetEmp( cDe,cAte )

	Local aEmpFil := {}
	Local aArea   := SM0->( GetArea() )

	DbSelectArea( "SM0" )
	DbSetOrder( 1 )
	DbGoTop()
	While !EoF()
		If SM0->M0_CODIGO+SM0->M0_CODFIL < cDe .Or. SM0->M0_CODIGO+SM0->M0_CODFIL > cAte
			DbSkip()
			Loop
		EndIf
			
		If ( nPos := aScan( aEmpFil,{ |x| x[1] == SM0->M0_CODIGO } ) ) == 0
			aAdd( aEmpFil,{ SM0->M0_CODIGO,SM0->M0_CODFIL,SM0->M0_CODFIL } )
		Else
			aEmpFil[nPos][3] := SM0->M0_CODFIL
		EndIf

		DbSelectArea( "SM0" )
		DbSkip()
	End While

	RestArea(aArea)

Return aEmpFil

//---------------------------------------------------------------------
/*/{Protheus.doc} fRetHrsDRes
Recupera total de horas em Parte Diária conforme o parametro 
para indicar se deve filtrar por Bem, Família e/ou somente por Filial

@param String cALIASQRY: indica o alias da query executada no relatório
@author André Felipe Joriatti
@since 18/12/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------

Static Function fRetHrsDRes( cALIASQRY )

	Local cAliasSQL := GetNextAlias()
	Local cQuery    := ""
	Local nTotHrs   := 0

	cQuery := "SELECT TV1_FILIAL,TV1_EMPRES,TV1_CODBEM,TV1_DTSERV,TV1_TURNO,TV1_HRINI,TV1_HRFIM FROM " + RETSQLNAME( "TV1" )
	cQuery += " WHERE TV1_FILIAL || TV1_EMPRES = '" + ( cALIASQRY )->( TV1_FILIAL + TV1_EMPRES ) + "'"
	cQuery += " AND TV1_DTSERV BETWEEN '" + DTOS( MV_PAR09 ) + "' AND '" + DTOS( MV_PAR10 ) + "'"
	cQuery += " AND TV1_CODBEM IN( SELECT T9_CODBEM FROM " + RETSQLNAME( "ST9" ) + " WHERE T9_CODFAMI = '" + ( cALIASQRY )->T9_CODFAMI + "'" + ;
			" AND T9_FILIAL = '" + xFilial( "ST9" ) + "' AND D_E_L_E_T_ != '*' )"
	cQuery += " AND D_E_L_E_T_ != '*'"

	If MV_PAR11 == 1 .Or. MV_PAR11 == 3
		cQuery += " AND TV1_CODBEM BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "'"
	ElseIf MV_PAR11 == 2
		cQuery += " AND TV1_CODBEM = '" + ( cALIASQRY )->TV1_CODBEM + "'"
	EndIf

	cQuery := ChangeQuery( cQuery )

	DbUseArea( .T., "TOPCONN",TCGenQry( ,,cQuery ),cAliasSQL,.F.,.T. )

	While !EoF()
		nTotHrs += HTON( ( cAliasSQL )->TV1_HRFIM ) - HTON( ( cAliasSQL )->TV1_HRINI )
		NGDBSELSKIP( cAliasSQL )
	End While

Return nTotHrs 