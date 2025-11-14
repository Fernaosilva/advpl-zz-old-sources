#include "rwmake.ch"  
#include "wmsr450.ch"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} novo
Montagem da tela de processamento

@author    Tiago Filipe
@version   P12
@since     22/08/2013
/*/
//------------------------------------------------------------------------------------------

Function WMSR450()
Local oReport
Local lWmsNew    := SuperGetMv("MV_WMSNEW",.F.,.F.)
Private aColsSX3 := {}
Private cAliasIni
	If GetVersao(.F.) >= "12" .Or. ( GetVersao(.F.) == "11" .And. lWmsNew )  	
		If lWmsNew
			Return WMSR451()
		EndIf
		
		CriaTemp() 
		
		oReport:= ReportDef()
		oReport:PrintDialog()
	
		DbSelectArea(cAliasIni)
		dbCloseArea()
	EndIf
Return
//------------------------------------------------------------
// CriaTemp
// Cria tabela temporaria
//------------------------------------------------------------
Static Function CriaTemp()
Local aCamposIni	:= {}
	buscarSX3('DB_LOCAL',,aColsSX3) // {Titulo, Picture, Tamanho, Decimal}
	AAdd(aCamposIni,{"ARMAZ",'C',aColsSX3[3],aColsSX3[4]})
	buscarSX3('DB_PRODUTO',,aColsSX3) 
	AAdd(aCamposIni,{"PROD",'C',aColsSX3[3],aColsSX3[4]})
	AAdd(aCamposIni,{"DESC",'C', 30})
	buscarSX3('DB_LOCALIZ',,aColsSX3) 
	AAdd(aCamposIni,{"LOCALIZ",'C',aColsSX3[3],aColsSX3[4]})
	buscarSX3('DB_QUANT',,aColsSX3) 
	AAdd(aCamposIni,{"ENTR",'N',aColsSX3[3],aColsSX3[4]})
	AAdd(aCamposIni,{"MOVENTRADA",'N',aColsSX3[3],aColsSX3[4]})
	AAdd(aCamposIni,{"SAID",'N',aColsSX3[3],aColsSX3[4]})
	AAdd(aCamposIni,{"MOVSAIDA",'N',aColsSX3[3],aColsSX3[4]})
	cAliasIni := criaTabTmp(aCamposIni,{'ARMAZ+PROD+LOCALIZ','ARMAZ+PROD+DESCEND(STR(ENTR))','ARMAZ+PROD+DESCEND(STR(MOVENTRADA))','ARMAZ+PROD+DESCEND(STR(SAID))','ARMAZ+PROD+DESCEND(STR(MOVSAIDA))','LOCALIZ+DESCEND(STR(ENTR))','LOCALIZ+DESCEND(STR(MOVENTRADA))','LOCALIZ+DESCEND(STR(SAID))','LOCALIZ+DESCEND(STR(MOVSAIDA))'},cAliasIni)
Return
//------------------------------------------------------------
// CarregaTemp
// Carrega tabela temporaria
//------------------------------------------------------------
Static Function CarregaTemp()	
Local cAliasQry := GetNextAlias()
Local cProd     := ''
Local cArm      := ''
Local nTotEnt   := 0
Local nTotEntM  := 0
Local nTotSai   := 0
Local nTotSaiM  := 0
	
	cQuery := " SELECT ARMAZ, PROD, LOCALIZ," 
	cQuery += "        SUM(ENTR) Entr, SUM(Movs_Ent) Movs_Ent," 
	cQuery += "         SUM(SAID) Said, SUM(Movs_Sai)  Movs_Sai"
	cQuery += " FROM" 
	cQuery += " (	SELECT DB_LOCAL Armaz,"
	cQuery += "          DB_PRODUTO Prod,"
	cQuery += " 		   DB_LOCALIZ Localiz," 
	cQuery += "	 	   SUM(DB_QUANT) Entr," 
	cQuery += " 		   COUNT(R_E_C_N_O_) Movs_Ent,"
	cQuery += "          0 Said, 0 Movs_Sai"
	cQuery += " 	FROM " + RETSQLNAME("SDB") + " SDB" 
	cQuery += " 	WHERE DB_FILIAL = '"+xFilial("SDB")+"'"  
	cQuery += " 		AND DB_TM <= '500'"
	cQuery += " 		AND DB_PRODUTO between '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
	cQuery += " 		AND DB_LOCALIZ between '"+MV_PAR03+"' and '"+MV_PAR04+"'"
	cQuery += " 		AND DB_LOCAL between '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
	cQuery += " 		AND DB_DATA between " +DToS(MV_PAR09)+ " AND " +DToS(MV_PAR10) "
	cQuery += " 		AND DB_ESTFIS BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'"
	cQuery += " 		AND DB_ATUEST = 'S'"
	cQuery += " 		AND D_E_L_E_T_<>'*'" 
	cQuery += " 		AND DB_ESTORNO = ''" 
	cQuery += " 	GROUP BY DB_LOCAL,DB_PRODUTO,DB_LOCALIZ"
	cQuery += " UNION"
	cQuery += " 	SELECT DB_LOCAL Armaz,"
	cQuery += "          DB_PRODUTO Prod,"
	cQuery += " 	   DB_LOCALIZ Localiz," 
	cQuery += "          0 Entr, 0 Movs_Ent,"
	cQuery += " 	   SUM(DB_QUANT) Said ," 
	cQuery += " 	   COUNT(*)Movs_Sai"
	cQuery += " 	FROM " + RETSQLNAME("SDB") + " SDB" 
	cQuery += " 	WHERE DB_FILIAL = '"+xFilial("SDB")+"'" 
	cQuery += " 		AND DB_TM>'500'"
	cQuery += " 		AND DB_PRODUTO between '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
	cQuery += " 		AND DB_LOCALIZ between '"+MV_PAR03+"' and '"+MV_PAR04+"'"
	cQuery += " 		AND DB_LOCAL between '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
	cQuery += " 		AND DB_DATA between "+DToS(MV_PAR09)+" AND "+DToS(MV_PAR10)"
	cQuery += " 		AND DB_ESTFIS BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'"
	cQuery += " 		AND DB_ATUEST = 'S'"
	cQuery += " 		AND D_E_L_E_T_<>'*'" 
	cQuery += " 		AND DB_ESTORNO = ''" 
	cQuery += " 	GROUP BY DB_LOCAL,DB_PRODUTO,DB_LOCALIZ"
	cQuery += " ) as GIRO"
	cQuery += " GROUP BY ARMAZ, PROD, LOCALIZ"
	cQuery += " ORDER BY ARMAZ, PROD, LOCALIZ"
	cQuery := ChangeQuery(cQuery)
	
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	
	While !(cAliasQry)->(Eof())
		cArm     := (cAliasQry)->ARMAZ
		cProd    := (cAliasQry)->PROD
		nTotEnt  := 0
		nTotEntM := 0
		nTotSai  := 0
		nTotSaiM := 0
		
		// loop para gravar registro de cada PROD
		While !(cAliasQry)->(Eof()) .And. cArm + cProd == (cAliasQry)->ARMAZ + (cAliasQry)->PROD  
			dbSelectArea(cAliasIni)
				
			RecLock(cAliasIni,.T.)
			(cAliasIni)->ARMAZ	   := (cAliasQry)->ARMAZ
			(cAliasIni)->PROD       := (cAliasQry)->PROD
			(cAliasIni)->DESC       := Posicione("SB1",1,xFilial("SB1")+cProd,"B1_DESC")
			(cAliasIni)->LOCALIZ    := (cAliasQry)->LOCALIZ
			(cAliasIni)->ENTR       := (cAliasQry)->ENTR
			(cAliasIni)->MOVENTRADA := (cAliasQry)->MOVS_ENT
			(cAliasIni)->SAID       := (cAliasQry)->SAID
			(cAliasIni)->MOVSAIDA   := (cAliasQry)->MOVS_SAI
			(cAliasIni)->(MsUnlock())
			
			nTotEnt	+= (cAliasQry)->ENTR
			nTotEntM	+= (cAliasQry)->MOVS_ENT
			nTotSai	+= (cAliasQry)->SAID
			nTotSaiM	+= (cAliasQry)->MOVS_SAI
			
			(cAliasQry)->(DBSkip())
		Enddo
		
		// grava total do PROD
		RecLock(cAliasIni,.T.)
		(cAliasIni)->ARMAZ      := cARM
		(cAliasIni)->PROD       := cPROD
		(cAliasIni)->LOCALIZ    := "TOTAL"
		(cAliasIni)->ENTR       := nTotEnt
		(cAliasIni)->MOVENTRADA := nTotEntM
		(cAliasIni)->SAID       := nTotSai
		(cAliasIni)->MOVSAIDA   := nTotSaiM
		(cAliasIni)->(MsUnlock())
	Enddo	
	(cAliasQry)->(DBCloseArea())	
Return
//------------------------------------------------------------
//  Definições do relatório
//------------------------------------------------------------
Static Function ReportDef()
	Local cTitle := OemToAnsi(STR0001) // Giro do PROD
	Local oReport 
	Local oSection1
	DbSelectArea((cAliasIni))
	DbSetOrder(1)
	
	// Criacao do componente de impressao
	oReport := TReport():New('WMSR450',cTitle,'WMSR450',{|oReport| ReportPrint(oReport,cAliasIni)},STR0001) // Giro do PROD
	
	Pergunte(oReport:uParam,.F.)	
	// Criacao da secao utilizada pelo relatorio
	oSection1:= TRSection():New(oReport,STR0010,{cAliasIni},/*aOrdem*/) // Relatorio Giro do PROD
	
	TRCell():New(oSection1,"ARMAZ",cAliasIni,STR0003)      // Armazem
	TRCell():New(oSection1,"PROD",cAliasIni,STR0004)       // PROD
	TRCell():New(oSection1,"DESC",cAliasIni,STR0005)       // Descrição
	TRCell():New(oSection1,"LOCALIZ",cAliasIni,STR0006)    // Endereço
	TRCell():New(oSection1,"ENTR",cAliasIni,STR0007)       // Entrada
	TRCell():New(oSection1,"MOVENTRADA",cAliasIni,STR0008) // Movimentos
	TRCell():New(oSection1,"SAID",cAliasIni,STR0009)       // Saida
	TRCell():New(oSection1,"MOVSAIDA",cAliasIni,STR0008)   // Movimentos	
Return(oReport)
//-----------------------------------------------------------
// Impressão do relatório
//-----------------------------------------------------------
Static Function ReportPrint(oReport,cAliasIni)
Local oSection1 := oReport:Section(1)
Local nOrd      := 1
Local nOrd2     
	
	CarregaTemp()	
	// Transforma parametros Range em expressao SQL
	MakeSqlExpr(oReport:GetParam())
		
	If MV_PAR11 == 1
		nOrd  := 2
		nOrd2 := 6
	ElseIf MV_PAR11 == 2
		nOrd  := 3
		nOrd2 := 7
	ElseIf MV_PAR11 == 3
		nOrd  := 4
		nOrd2 := 8
	ElseIf MV_PAR11 == 4
		nOrd  := 5
		nOrd2 := 9
	EndIf
	
	oReport:SetMeter((cAliasIni)->(RecCount()))
	DbSelectArea(cAliasIni)
	(cAliasIni)->(dbSetOrder(nOrd2))
	(cAliasIni)->(dbSeek("TOTAL"))
	
	oSection1:Init()
	oSection1:Cell("ARMAZ"):SetSize(10)
	oSection1:Cell("PROD"):SetSize(15)
	oSection1:Cell("DESC"):SetSize(30)
	oSection1:Cell("LOCALIZ"):SetSize(10)
	oSection1:Cell("ENTR"):SetSize(12)
	oSection1:Cell("MOVENTRADA"):SetSize(10)
	oSection1:Cell("SAID"):SetSize(12)
	oSection1:Cell("MOVSAIDA"):SetSize(10)
	
	While !oReport:Cancel() .And. !(cAliasIni)->(Eof()) .And. AllTrim((cAliasIni)->LOCALIZ) == "TOTAL"
		cArm   := (cAliasIni)->ARMAZ
		cProd  := (cAliasIni)->PROD
		nRecno := (cAliasIni)->(Recno())
		nAux   := 0
		
		oReport:IncMeter()
		
		If oReport:Cancel()
			Exit
		EndIf
		
		(cAliasIni)->(dbSetOrder(nOrd))
		(cAliasIni)->(dbSeek(cArm+cProd))
		
		While (cAliasIni)->ARMAZ+(cAliasIni)->PROD == cArm+cProd
			If AllTrim((cAliasIni)->LOCALIZ) <> "TOTAL"
				If nAux == 0
					oSection1:Cell("ARMAZ"):Show()
					oSection1:Cell("PROD"):Show()
					oSection1:Cell("DESC"):Show()
					oSection1:Cell("LOCALIZ"):Show()
					oSection1:Cell("ENTR"):Show()
					oSection1:Cell("ENTR"):SetAlign("LEFT")
					oSection1:Cell("MOVENTRADA"):Show()
					oSection1:Cell("MOVENTRADA"):SetAlign("LEFT")
					oSection1:Cell("SAID"):Show()
					oSection1:Cell("SAID"):SetAlign("LEFT")
					oSection1:Cell("MOVSAIDA"):Show()
					oSection1:Cell("MOVSAIDA"):SetAlign("LEFT")
					oSection1:PrintLine()
					nAux := 1
					(cAliasIni)->(dbSkip())
					Loop
				Endif
				
				oSection1:Cell("ARMAZ"):Hide()
				oSection1:Cell("PROD"):Hide()
				oSection1:Cell("DESC"):Hide()
				oSection1:Cell("LOCALIZ"):Show()
				oSection1:Cell("ENTR"):Show()
				oSection1:Cell("MOVENTRADA"):Show()
				oSection1:Cell("SAID"):Show()
				oSection1:Cell("MOVSAIDA"):Show()
				oSection1:PrintLine()
			EndIf
			
			(cAliasIni)->(dbSkip())
		EndDo
		
		nAux := 0
		
		// imprime total
		(cAliasIni)->(dbSetOrder(nOrd2))
		(cAliasIni)->(dbGoTo(nRecno))
		
		oSection1:Cell("ARMAZ"):Hide()   
		oSection1:Cell("PROD"):Hide()   
		oSection1:Cell("DESC"):Hide() 
		oSection1:Cell("LOCALIZ"):Hide()  
		oSection1:Cell("ENTR"):Show()   
		oSection1:Cell("MOVENTRADA"):Show()
		oSection1:Cell("SAID"):Show()     
		oSection1:Cell("MOVSAIDA"):Show()  
		
		oReport:PrintText(STR0002) // Total do Poduto
		oReport:FatLine()
		oSection1:PrintLine()
		oReport:SkipLine()
		
		(cAliasIni)->(dbSkip())
	EndDo	
	oSection1:Finish()
Return NIL