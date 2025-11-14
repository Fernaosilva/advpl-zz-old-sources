#INCLUDE "orgr050.ch"
#INCLUDE "protheus.ch"      
#INCLUDE "report.ch"
      
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa     ³ ORGR050  ³ Autor ³ Tania Bronzeri        ³ Data ³02/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o    ³ Relacao de Ocupantes X Postos            					 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso          ³ SigaOrg - Arquitetura Organizacional                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data	 ³ BOPS ³  Motivo da Alteracao 					     ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Eduardo Ju   ³21/05/07³126481³Retirada do Ajuste SX1			             ³±±  
±±³Joeudo S.F   ³27/11/07³126481³AjustaSX1 para incluir valid do parametro	 ³±±       
±±³				³--------³------|MV_PAR04 e alteracao no filtro de data		 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data	 ³ FNC  ³  Motivo da Alteracao 					     ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Allyson M.   ³11/01/10³00506/³Ajuste na construcao dos filtros p/ evitar	 ³±±       
±±³				³--------³  2010|error log.		 							 ³±±
±±³Mauricio T.  ³24/02/10³02854/³Ajuste no Order by para DB2. Utilizar sempre³±±       
±±³				³--------³  2010|numero para referenciar a ordem dos campos	 ³±±
±±³Fabio G.		³16/04/12³TEVMDY|Ajuste nos parametros mv_par1 e mv_par2 das ³±±
±±³				³		 ³		|variaveis cFiltSRA e cFiltRD0.				 ³±±
±±³Claudinei S.	³20/05/13³THFAM9|Ajuste para atualizar as perguntas, validar ³±±
±±³				³		 ³		|as datas e remover pergunte duplicado.      ³±±
±±³Luis Artuso 	³06/06/13³THHOON|Ajuste na Query que gera o arquivo tempora- ³±±
±±³				³		 ³		|rio. Efetuada correção na exibicao do rela- ³±±
±±³				³		 ³		|torio sintetico.                            ³±±
±±³Fabio G.  	³05/07/13³THJXPU|Ajuste de validacao de Datas Inicio e Fim do³±±
±±³				³		 ³		| relatorio de Ocupacoes x Posto.            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ORGR050()
	Local oReport   
	Local aArea 		:= GetArea()
	Private cAliasQry	:= "SRA"
	Private cAliasRCL	:= "RCL"
	
	AjustaORG50RSx1()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	pergunte("ORG50R",.F.)      
	
	oReport := ReportDef()
	oReport:PrintDialog()
	
	RestArea( aArea )
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ReportDef  ³ Autor ³ Tania Bronzeri        ³ Data ³02/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Ocupantes x Postos                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ORGR050                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ORGR050 - Generico                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()
	Local oReport 
	Local oSection1 
	Local oSection2
	Local cDesc1	:= OemToAnsi(STR0001) + OemToAnsi(STR0002)		//"Cadastro de Ocupantes x Postos" ### "Ser  impresso de acordo com os parametros solicitados pelo usu rio."
	Private aOrd    := {OemToAnsi(STR0003), OemToAnsi(STR0004)}	//"Codigo da Pessoa" ### "Nome da Pessoa"
	Private cTitulo	:= OemToAnsi(STR0001)							//"Cadastro de Ocupantes x Postos"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao dos componentes de impressao                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE REPORT oReport NAME "ORGR050" TITLE cTitulo PARAMETER "ORG50R" ACTION {|oReport| ORG50Imp(oReport)} DESCRIPTION OemtoAnsi(STR0005)	//"Este relatorio emite as indicacoes de postos ocupados para cada ocupante."
	
		DEFINE SECTION oSection1 OF oReport TITLE OemToAnsi(STR0006) TABLES "SRA" ORDERS aOrd	//"Ocupante"
	
			DEFINE CELL NAME "RA_FILIAL"  	OF oSection1 ALIAS "SRA"
			DEFINE CELL NAME "RA_MAT"  	OF oSection1 ALIAS "SRA" 
			DEFINE CELL NAME "RA_NOME" 	OF oSection1 ALIAS "SRA"
//			DEFINE CELL NAME "RA_TIPO"    	OF oSection1 ALIAS "SRA"
//			DEFINE CELL NAME "RA_DTADMI"  	OF oSection1 ALIAS "SRA"
//			DEFINE CELL NAME "MATRICULA"    OF oSection1 TITLE OemToAnsi(STR0007) ;	//"Funcionario"
//				BLOCK {||EntGetInfo("SRA","RA_MAT",(cAliasQry)->RA_MAT)}
			
			oSection1:SetHeaderBreak(.T.)                                                                         
	
	
		DEFINE SECTION oSection2 OF oSection1 TITLE OemToAnsi(STR0008) TABLES "RCL", "SQ3", "SRJ", "RCX" ORDERS aOrd	//"Postos"
			
			DEFINE CELL NAME "RCL_POSTO"	OF oSection2 ALIAS "RCL" TITLE OemToAnsi(STR0009) SIZE 10	//Posto
			DEFINE CELL NAME "RCX_SUBST"	OF oSection2 ALIAS "RCX" 			
			DEFINE CELL NAME "RCL_CARGO"	OF oSection2 ALIAS "RCL" TITLE OemToAnsi(STR0010) SIZE 10	//Cargo
			DEFINE CELL NAME "Q3_DESCSUM"	OF oSection2 ALIAS "SQ3"
			DEFINE CELL NAME "RCL_FUNCAO"	OF oSection2 ALIAS "RCL" TITLE OemToAnsi(STR0011) SIZE 10	//Funcao
			DEFINE CELL NAME "RJ_DESC"		OF oSection2 ALIAS "SRJ"
			DEFINE CELL NAME "RCL_CC"		OF oSection2 ALIAS "RCL"
	 		DEFINE CELL NAME "RCL_SALAR"	OF oSection2 ALIAS "RCL"
			DEFINE CELL NAME "RCL_ENCARG"	OF oSection2 ALIAS "RCL"

			If cPaisLoc == "BRA"
				DEFINE CELL NAME "RCL_FGTS"		OF oSection2 ALIAS "RCL"
			EndIf

			DEFINE CELL NAME "RCL_BENEF"	OF oSection2 ALIAS "RCL" 
			DEFINE CELL NAME "RCL_DTINI"	OF oSection2 ALIAS "RCL" 
			DEFINE CELL NAME "RCL_DTFIM"	OF oSection2 ALIAS "RCL" 
	                

			TRPosition():New(oSection2, "SQ3", 1, {|| RhFilial("SQ3",(cAliasRCL)->RCL_FILIAL)+(cAliasRCL)->RCL_CARGO})
			TRPosition():New(oSection2, "SRJ", 1, {|| RhFilial("SRJ",(cAliasRCL)->RCL_FILIAL)+(cAliasRCL)->RCL_FUNCAO})
	
			oSection2:SetLeftMargin(5)	                            

		oReport:SetLandscape(.T.)						
		oReport:SetColSpace(4)			
	
Return(oReport)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ORG50Imp   ³ Autor ³ Tania Bronzeri        ³ Data ³02/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Ocupantes x Postos                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ORG50Imp(oReport)
	Local oSection1 := oReport:Section(1)				//Ocupantes
	Local oSection2 := oReport:Section(1):Section(1)  	//Postos
	Local cFiltro 	:= ""  
	Local cFiltData	:= ""
	Local cFiltSRA	:= ""
	Local cFiltRD0	:= ""
	
	Private cOrdem:= ""
	Private nOrdem	:= oSection1:GetOrder()
	Private lAnalit	:= Iif(mv_par06==1,.T.,.F.)		//Analitico / Sintetico
		
	#IFDEF TOP
		cAliasQry := GetNextAlias()
		cAliasRCL := cAliasQry
                             
		Pergunte("ORG50R", .F.)
		cFiltData:= "RCL.RCL_DTINI >= '"+dtos(mv_par04)+"' AND (RCL.RCL_DTFIM <= '"+dtos(mv_par05)+"' or RCL.RCL_DTFIM='')"
		
		//Transforma parametros do tipo Range em expressao ADVPL para ser utilizada no filtro
		MakeSqlExpr("ORG50R")
	
		cFiltSRA := cFiltData                                	
		If !Empty(mv_par01);	cFiltSRA += " AND " + StrTran(mv_par01, "RD0_FILIAL", "RA_FILIAL") ;	EndIf
		If !Empty(mv_par02);	cFiltSRA += " AND " + StrTran(mv_par02, "RD0_CODIGO", "RA_MAT");	EndIf    
		cFiltSRA := "%" + cFiltSRA + "%"
	
		cFiltData+= " AND RCX.RCX_FILOCU = RCL.RCL_FILIAL "
		cFiltRD0 := cFiltData 
		If !Empty(mv_par01);	cFiltRD0 += " AND " + StrTran(mv_par01, "RA_FILIAL", "RD0_FILIAL") ;	EndIf
		If !Empty(mv_par02);	cFiltRD0 += " AND " + StrTran(mv_par02, "RA_MAT", "RD0_CODIGO");	EndIf    
      	cFiltRD0 := "%" + cFiltRD0 + "%"
			
		BEGIN REPORT QUERY oSection1
			If nOrdem == 1
				cOrdem := "%1,2%"
			Else
				cOrdem := "%1,3%"
			EndIf
	
			BeginSql alias cAliasQry
				COLUMN RCL_SALAR AS NUMERIC(12, 2)
				COLUMN RCL_BENEF AS NUMERIC(12, 2)
				COLUMN RCL_ENCARG AS NUMERIC(12, 2)
				COLUMN RCX_DTINI AS DATE
				COLUMN RCX_DTFIM AS DATE

				SELECT
					SRA.RA_FILIAL, 
					SRA.RA_MAT, 
					SRA.RA_NOME,
					RCL.RCL_FILIAL, 					 
					RCL.RCL_POSTO, 
					RCL.RCL_CC, 
					RCL.RCL_FUNCAO, 
					RCL.RCL_CARGO, 
					RCL.RCL_SALAR, 
					RCL.RCL_BENEF, 
					RCL.RCL_ENCARG, 
					RCL.RCL_DTINI, 
					RCL.RCL_DTFIM, 
					RCX.RCX_SUBST,
					RCX.RCX_FILFUN,
					RCX.RCX_MATFUN  
				FROM  
					%table:SRA% SRA
				LEFT JOIN %table:RCX% RCX 
				ON  RCX.RCX_MATFUN = SRA.RA_MAT 
				AND RCX.RCX_FILFUN = SRA.RA_FILIAL 
				AND RCX.%notDel%  
				LEFT JOIN %table:RCL% RCL 
				ON  RCL.RCL_POSTO = RCX.RCX_POSTO
				AND RCL.%notDel% 
				WHERE   
					%exp:cFiltSRA% AND
					SRA.%notDel%      
				UNION
				SELECT					
					RD0.RD0_FILIAL, 
					RD0.RD0_CODIGO, 
					RD0.RD0_NOME,
					RCL.RCL_FILIAL, 					 
					RCL.RCL_POSTO, 
					RCL.RCL_CC, 
					RCL.RCL_FUNCAO, 
					RCL.RCL_CARGO, 
					RCL.RCL_SALAR, 
					RCL.RCL_BENEF, 
					RCL.RCL_ENCARG, 
					RCL.RCL_DTINI, 
					RCL.RCL_DTFIM, 
					RCX.RCX_SUBST,
					RCX.RCX_FILFUN,
					RCX.RCX_MATFUN  
				FROM  
					%table:RD0% RD0
				LEFT JOIN %table:RCX% RCX 
				ON  RCX.RCX_CODOCU = RD0.RD0_CODIGO
				AND RCX.RCX_FILOCU = RD0.RD0_FILIAL 
				AND RCX.%notDel%  
				LEFT JOIN %table:RCL% RCL 
				ON  RCL.RCL_POSTO = RCX.RCX_POSTO
				AND RCL.%notDel% 
				WHERE   
					%exp:cFiltRD0% AND
					RD0.%notDel%
				ORDER BY
					%exp:cOrdem%
			EndSql                                
	
		/*
		Prepara relatorio para executar a query gerada pelo Embedded SQL passando como 
		parametro a pergunta ou vetor com perguntas do tipo Range que foram alterados 
		pela funcao MakeSqlExpr para serem adicionados a query
		*/
		END REPORT QUERY oSection1// PARAM mv_par01, mv_par02, mv_par03
		
		oSection2:SetParentQuery(.T.)
		oSection2:SetParentFilter( { |cParam| (CAliasQry)->RCX_MATFUN == cParam },{ || (cAliasQry)->RA_MAT })
	#ELSE                      
		cAliasQry 	:= "SRA"
		cAliasRCL	:= "RCL"
			
		//Transforma parametros do tipo Range em expressao ADVPL para ser utilizada no filtro
		MakeAdvplExpr("ORG50R")
		dbSelectArea(cAliasQry)
		
		If nOrdem == 1
			(cAliasQry)->(dbSetOrder(1))
			oSection1:SetIdxOrder(1)
		ElseIf nOrdem == 2
			(cAliasQry)->(dbSetOrder(2))
			oSection1:SetIdxOrder(2)
		ElseIf nOrdem ==3
			(cAliasQry)->(dbSetOrder(4))
			oSection1:SetIdxOrder(4)
		Else
			(cAliasQry)->(dbSetOrder(5))
			oSection1:SetIdxOrder(5)
		EndIf
	
		(cAliasQry)->( DbGoTop() )
	
		//-- Adiciona no filtro o parametro tipo Range
		//-- Filial
		If !Empty(mv_par01)
			cFiltro += mv_par01
		EndIf
		
		//-- Matricula
		If !Empty(mv_par02)
			cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
			cFiltro += mv_par02
		EndIf       
		
		//-- Codigo da Pessoa
		If !Empty(mv_par03)
			cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
			cFiltro += mv_par03
		EndIf
	
	  	oSection1:SetFilter(cFiltro) 
		             
		cFiltro	:= ""
		
		//-- Inicio da Ocupacao
		If !Empty(mv_par04)    
			cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
			cFiltro += mv_par04
		EndIf
		
		//-- Fim da Ocupacao
		If !Empty(mv_par05)
			cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
			cFiltro += mv_par05
		EndIf
	
	  	oSection2:SetFilter(cFiltro) 
	  	
		(cAliasQry)->( dbGoTop() )
	
	//	oSection2:SetRelation({||RhFilial("RCL",SRA->RA_FILIAL)+SRA->RA_MAT},"RCL",6,.T.)
		oSection2:SetParentFilter({|cParam|RCL->RCX_MATFUN == cParam },{||SRA->RA_MAT})
	
	#ENDIF	                                         
	
	If !lAnalit
		oSection2:Hide()
		//oSection2:SetLineCondition({||Org50OcupAtu()}) -- CASO SEJA NECESSARIO RESTAURAR O RELATORIO SINTETICO ANTERIOR. LUIS
	EndIf
	
	//oSection1:SetLineCondition({||Org50ExistOcup(lAnalit)}) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicio da impressao do fluxo do relatório ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:SetMeter( (cAliasQry)->(LastRec()) )  
	
	(cAliasQry)->( dbGoTop() )
	
	oSection1:Print()
Return
              
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Org50ExistOcup ³ Autor ³ Tania Bronzeri   ³ Data ³04/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Line Condition para impressao da section 1        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Projeto SIGAORG                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Org50ExistOcup(lAnalit)
	Local aArea	:= GetArea()
	Local lRet	:=	.T.     
	Default lAnalit	:= .T.
	
	If (cAliasRCL)->(Dbseek(RhFilial("RCL",(cAliasQry)->RA_FILIAL)+(cAliasQry)->RA_MAT))
		lRet:= Iif(!lAnalit,Iif(Empty((cAliasRCL)->RCL_DTFIM),.T.,.F.),.T.)
	Else
		lRet:=	.F.
	EndIf
	
	RestArea(aArea)
Return lRet
                             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Org50OcupAtu   ³ Autor ³ Tania Bronzeri   ³ Data ³04/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Line Condition para impressao da section 2        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Projeto SIGAORG                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Org50OcupAtu()
	Local aArea	:= GetArea()
	Local lRet	:=	.T.     
	
	If Empty((cAliasRCL)->RCL_DTFIM)
		lRet	:=	.T.
	Else
		lRet	:=	.F.
	EndIf
	
	RestArea( aArea )
Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaORG50RSx1³ Autor ³ Claudinei Soares ³ Data ³20/05/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta SX1 - Validacao de datas MV_PAR04 e MV_PAR05        ³±±
±±³          ³ Remocao de MV_PAR06 duplicado e retorno MV_PAR02 Matricula.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ A partir da Versao 9.12                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AjustaORG50RSx1()

Local aHelpP := {}
Local aHelpE := {}
Local aHelpS := {}
Local cPerg		:= "ORG50R    "
Local aRegs		:= {}
Local lAtualiza	:= .F.

		
//Recria as perguntas do SX1 a partir do item 02
dbSelectArea("SX1")
SX1->(dbSetOrder(RetOrder( "X1_GRUPO+X1_ORDEM" )))			
If SX1->( dbSeek(cPerg+"02") )
	If( "PESSOA ?" $ UPPER(SX1->X1_PERGUNT))
		Do While AllTrim(SX1->X1_GRUPO) $ cPerg
			SX1->( RecLock( "SX1" , .F. , .T. ) )
			SX1->( dbDelete()) 
			SX1->( MsUnLock())     
			SX1->( dbSkip())
			lAtualiza := .T.
		EndDo		
	EndIf
EndIf

If lAtualiza
    
	Aadd(aRegs,{cPerg,"02","Matricula ?"			,"¿Matricula ?"			,"Registration ?"	,"MV_CH2","C",99,0,0,"R",				,"MV_PAR02",			,			,			,"RA_MAT"		,,				,			,				,,,,,,,,,,,,,,,,,,"SRA"		,"S",,,,".ORG50R02."})
	Aadd(aRegs,{cPerg,"03","Pessoa ?"				,"¿Persona ?"			,"Person ?"			,"MV_CH3","C",99,0,0,"R",			   	,"MV_PAR03",			,			,			,"RD0_CODIGO"	,,				,			,				,,,,,,,,,,,,,,,,,,"RD0REL"	,"S",,,,".ORG50R03."})
	Aadd(aRegs,{cPerg,"04","Data de Início ?"		,"¿Fecha Inicial ?"		,"Start date ?"		,"MV_CH4","D",99,0,0,"G","fChkDtIni()"	,"MV_PAR04",			,			,			,"20090101"		,,				,			,				,,,,,,,,,,,,,,,,,,			,"S",,,,".ORG50R04."})
	Aadd(aRegs,{cPerg,"05","Data de Fim ?"			,"¿Fecha Final ?"		,"End date ?"		,"MV_CH5","D",99,0,0,"G","fChkDtFim()" 	,"MV_PAR05",			,			,			,"20131231"		,,				,			,				,,,,,,,,,,,,,,,,,,			,"S",,,,".ORG50R05."})
	Aadd(aRegs,{cPerg,"06","Tipo de Relatório ?"	,"¿Tipo de Informe ?"	,"Report type ?"	,"MV_CH6","N",1	,0,1,"C","NaoVazio()"	,"MV_PAR06","AnalÍtico"	,"Analitico","Detailed"	,				,,"Sintético"	,"Sintetico","Summarized"	,,,,,,,,,,,,,,,,,,			,"S",,,,".RHTPREL. "})
    
	ValidPerg(aRegs,"ORG50R")

EndIF

	SX1->( dbSetOrder(1) )

	If SX1->( dbSeek( "ORG50R    04" ) )  
		If SX1->X1_VALID <> "fChkDtIni()"
			SX1->( RecLock("SX1",.F.) )
			SX1->X1_VALID   := "fChkDtIni()"
			SX1->( msUnlock() )
		EndIf	
	Endif	
	
	If SX1->( dbSeek( "ORG50R    05" ) )  
		If SX1->X1_VALID <> "fChkDtFim()"
			SX1->( RecLock("SX1",.F.) )
			SX1->X1_VALID   := "fChkDtFim()"
			SX1->( msUnlock() )
		EndIf	
	Endif	

	aAdd( aHelpP, "Informe intervalo de Matriculas que deseja" )
	aAdd( aHelpP, "deseja considerar para impressão do       " )
	aAdd( aHelpP, "relatório.                                " )
	
	aAdd( aHelpE, "Enter the Registration range to be        " )
	aAdd( aHelpE, "considered for printing the report.       " )
	
	aAdd( aHelpS, "Informe el intervalo de Matriculas que    " )
	aAdd( aHelpS, "desea considerar para impresion del       " )
	aAdd( aHelpS, "informe.                                  " )
	
	PutSX1Help( "P" + ".ORG50R02.", aHelpP, aHelpE, aHelpS, .T.)
	
	
	aHelpP := {}
	aHelpE := {}
	aHelpS := {}	    

	aAdd( aHelpP, "Informe intervalo de Pessoas que deseja " )
	aAdd( aHelpP, "considerar para impressão do relatório. " )
	
	aAdd( aHelpE, "Enter the Person range to be considered " )
	aAdd( aHelpE, "for printing the report." )
	
	aAdd( aHelpS, "Informe el intervalo de Personas que    " )
	aAdd( aHelpS, "desea considerar para impresion del     " )
	aAdd( aHelpS, "informe.                                " )
	
	PutSX1Help( "P" + ".ORG50R03.", aHelpP, aHelpE, aHelpS, .T.)
		
	aHelpP := {}
	aHelpE := {}
	aHelpS := {}	    

	aAdd( aHelpP, "Informe a data a ser considerada para   " )
	aAdd( aHelpP, "seleção do Inicio de Ocupação de Posto. " )
	aAdd( aHelpP, "Exemplo: 01/01/04.                      " )
	
	aAdd( aHelpE, "Enter the date to be considered for     " )
	aAdd( aHelpE, "selection of the begining of the        " )
	aAdd( aHelpE, "Position. Example: 01/01/04.            " )
	
	aAdd( aHelpS, "Infome el intervalo de fechas que se    " )
	aAdd( aHelpS, "considerara para el inicio de la        " )
	aAdd( aHelpS, "ocupacion del puesto. Ejemplo: 01/01/04." )
	
	PutSX1Help( "P" + ".ORG50R04.", aHelpP, aHelpE, aHelpS, .T.)
	
	aHelpP := {}
	aHelpE := {}
	aHelpS := {}
	
	aAdd( aHelpP, "Informe a data a ser considerada para   " )
	aAdd( aHelpP, "seleção do Final de Ocupação de Posto.  " )
	aAdd( aHelpP, "Exemplo: 31/08/06.                      " )
	
	aAdd( aHelpE, "Enter the date to be considered for     " )
	aAdd( aHelpE, "selection of the end of the Position.   " )
	aAdd( aHelpE, "Example: 31/08/06.                      " )
	
	aAdd( aHelpS, "Infome el intervalo de fechas que se    " )
	aAdd( aHelpS, "considerara para el fin de la ocupacion " )
	aAdd( aHelpS, "del puesto. Ejemplo: 31/08/06.          " )
	
	PutSX1Help( "P" + ".ORG50R05.", aHelpP, aHelpE, aHelpS, .T.)
	
	aHelpP := {}
	aHelpE := {}
	aHelpS := {}	    

	aAdd( aHelpP, "Informe se deseja que o Relatório seja  " )
	aAdd( aHelpP, "impresso de Forma Analítica, onde está  " )
	aAdd( aHelpP, "descriminado com detalhes, ou Sintética," )
	aAdd( aHelpP, "onde será descriminado Resumidamente.   " )
	
	aAdd( aHelpE, "Indicate if you want the report to be   " )
	aAdd( aHelpE, "printed in Detailed or Summarized way.  " )
	
	aAdd( aHelpS, "Informe si desea que el informe se      " )
	aAdd( aHelpS, "imprima de forma analitica, con detalles" )
	aAdd( aHelpS, "o sintetico, resumido.                  " )
	
	PutSX1Help( "P" + ".RHTPREL.", aHelpP, aHelpE, aHelpS, .T.)
		
	aHelpP := {}
	aHelpE := {}
	aHelpS := {}
	
	aAdd( aHelpP, "Data de inicio em branco ou maior que a " )
	aAdd( aHelpP, "data final de Ocupação de Posto.      " )  
	
	PutSX1Help( "P" + ".ORG50RIN.", aHelpP, aHelpE, aHelpS, .T.)
	
	aHelpP := {}
	aHelpE := {}
	aHelpS := {}
	
	aAdd( aHelpP, "A data de inicio deve estar preenchida  " )
	aAdd( aHelpP, "e ser menor ou igual a data final de    " )  
	aAdd( aHelpP, "de Ocupação de Posto.                   " )  
	
	PutSX1Help( "S" + ".ORG50RIN.", aHelpP, aHelpE, aHelpS, .T.)
	
	aHelpP := {}
	aHelpE := {}
	aHelpS := {}
	
	aAdd( aHelpP, "Data final em branco ou menor que a data" )
	aAdd( aHelpP, "de inicio de Ocupação de Posto.    " )  
	
	PutSX1Help( "P" + ".ORG50RFM.", aHelpP, aHelpE, aHelpS, .T.)
	
	aHelpP := {}
	aHelpE := {}
	aHelpS := {}
	
	aAdd( aHelpP, "A data final deve estar preenchida e ser" )
	aAdd( aHelpP, "maior ou igual a data inicial de        " )  
	aAdd( aHelpP, "Ocupação de Posto." )  
	
	PutSX1Help( "S" + ".ORG50RFM.", aHelpP, aHelpE, aHelpS, .T.)
	
Return Nil   

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ fChkDtIni³ Autor ³ Claudinei Soares      ³ Data ³ 20.05.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa a Data de Inicio      								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fChkDtIni()
Local dData := &(Alltrim(ReadVar()))

If 	Empty(dData) .OR. (!Empty(MV_PAR05).And. dData > MV_PAR05)
	Help(" ",1,".ORG50RIN.")
	dData:= Ctod(" / / ")
	Return (.F.)
Endif
Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ fChkDtFim³ Autor ³ Claudinei Soares      ³ Data ³ 20.05.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa a Data de Inicio      								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fChkDtFim()
Local dData := &(Alltrim(ReadVar()))

If 	Empty(dData	) .OR. dData < MV_PAR04 .Or. Empty(MV_PAR04)
	Help(" ",1,".ORG50RFM.")       	
	Return (.F.)
Endif
Return (.T.)
