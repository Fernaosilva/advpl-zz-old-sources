#INCLUDE "protheus.CH"
#Include "GPEA110.CH"
#Include "report.CH"
#IFDEF TOP
	#INCLUDE "TOPCONN.CH"
#ENDIF
                
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ GPER570 ³ Autor ³ Natie Sugahara         ³ Data ³  30/12/03  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Relaciona os Lancamento Futuros do SRK                       ³±±±
±±³          ³                                                              ³±±±
±±³          ³                                                              ³±±±
±±³          ³                                                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ GPER570()                                                    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                            ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial                                 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Programador ³ Data     ³ BOPS ³  Motivo da Alteracao                     ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Tania       ³18/04/2006|088714|O relatorio foi alterado para formato ho- ³±±±
±±³            ³          |      |rizontal, e foi incluida a coluna Parc.Pg.³±±±
±±³            ³          |      |para apresentar as parcelas ja pagas.     ³±±±
±±³Natie       ³16/10/2006|100227|Reajuste R4                               ³±±±
±±³Pedro Eloy  ³23/02/2007|117458|Melhoria- criacao dos parametros Cat/Sit. ³±±±
±±³Natie       ³16/05/2007|122939|Ajuste na Impressao do total da quebra de ³±±±
±±³            ³          |      |filial ( R3) e subst. xfilial()           ³±±±
±±³Francisco Jr³30/11/2009³028378³Compatibilizar fonte com projeto corporati³±±±
±±³            ³          ³      ³vo.                                       ³±±±
±±³            ³          ³      ³                                          ³±±±
±±³Luciana     ³12/07/2011³010070³Habilitação do campo RK_REGRADS para      ³±±± 
±±³            ³          ³  2011³exibicao na tela de cadastro dos Valores  ³±±± 
±±³            ³          ³      ³Futuros.                                  ³±±±±±±±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador ³ Data     ³ FNC / CHAMADO  ³  Motivo da Alteracao                  		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Ricardo³30/05/2012³00000013734/2012³Tratamento para permitir impressao no relat.³±±
±±³Cinalli	   ³		  ³Chamado: TEWDGI ³personalizavel (R4) para usuario que possui ³±±
±±³			   ³		  ³				   ³restricao de acesso para Empresa e Filial.	³±±
±±³			   ³		  ³				   ³Ajuste no Grupo de Perguntas GPR570 para im-³±±
±±³			   ³		  ³				   ³pressao do relat. nao personalizavel.		³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/               
Function GPER570() 

Local oReport 
Private cTitulo		:= OemToAnsi(STR0009)			//"VAlores Futuros "
Private cAliasSRK	:= "SRK"
Private cCategoria	:= ""
Private cSituacao	:= ""

//Efetua ajuste do campo RK_REGRADS
AjustaSX3()

If FindFunction("TRepInUse") .And. TRepInUse()

	//-- Interface de impressao
	Pergunte("GP570R",.F.)
   	oReport := ReportDef()
	oReport:PrintDialog()

Else
	GPER570R3()
EndIF    

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef³ Autor ³ R.H. - Tatiane Matias ³ Data ³ 12.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do relatorio                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport 
Local oSection1
Local oSection2
Local aOrd		:= { OemToansi(STR0019)}	//-- Matricula + PD 
Local cTit		:= ""

	DEFINE REPORT oReport NAME "GPER570" TITLE cTitulo PARAMETER "GP570R" ACTION {|oReport| PrintReport(oReport)}  DESCRIPTION  OemToAnsi(STR0045)  //-- Esta rotina gera um extrato para cada funcionário dos valores futuros lancados e que serão gerados em  folha de pagamento conforme  a data de vencimento.
	oReport:SetTotalInLine(.F.)
	oReport:FunctionBefore(.T.)
   	
		DEFINE SECTION oSection1 OF oReport TABLES "SRK", "SRA" ORDERS aOrd TITLE STR0039 	//-- Valores Futuros 
		oSection1:SetTotalInLine(.F.)
		oSection1:SetLineStyle()										//-- Faz a impressao das celulas sequencialmente		
		
			DEFINE CELL NAME "RK_FILIAL" 	OF oSection1 ALIAS "SRK"
			DEFINE CELL NAME "RK_MAT" 		OF oSection1 ALIAS "SRK"
			DEFINE CELL NAME "RA_NOME"		OF oSection1 ALIAS "SRA"

			TRPosition():New(oSection1,"SRA",1,{|| SRK->RK_FILIAL+SRK->RK_MAT})

		DEFINE SECTION oSection2 OF oSection1 TABLES "SRK", "SRV" TITLE STR0009
		
			DEFINE CELL NAME "RK_PD" 		OF oSection2 ALIAS "SRK"
			DEFINE CELL NAME "RV_DESC"		OF oSection2 ALIAS "SRV"   
			DEFINE CELL NAME "RK_VALORTO"	OF oSection2 ALIAS "SRK"
			DEFINE CELL NAME "RK_PARCELA"	OF oSection2 ALIAS "SRK"
			DEFINE CELL NAME "RK_VALORPA"	OF oSection2 ALIAS "SRK"
			DEFINE CELL NAME "RK_JUROANO"	OF oSection2 ALIAS "SRK" 
			DEFINE CELL NAME "RK_JUROMES"	OF oSection2 ALIAS "SRK"
			DEFINE CELL NAME "VLCOMJUROS"	OF oSection2 ALIAS "   " TITLE oEmToAnsi(STR0041) PICTURE "@E 999,999,999.99"  //-- VLR C/jUROS 
			DEFINE CELL NAME "RK_VLRPAGO"	OF oSection2 ALIAS "SRK"
			DEFINE CELL NAME "RK_PARCPAG"	OF oSection2 ALIAS "SRK"
			DEFINE CELL NAME "RK_VALORAR"	OF oSection2 ALIAS "SRK"
			DEFINE CELL NAME "RK_DTVENC"	OF oSection2 ALIAS "SRK"
			DEFINE CELL NAME "RK_DTMOVI"	OF oSection2 ALIAS "SRK"

			TRPosition():New(oSection2,"SRV",1,{|| RHFilial( "SRV", SRK->RK_FILIAL) + SRK->RK_PD})
			
		DEFINE BREAK oBreak OF oReport WHEN oSection1:Cell("RK_FILIAL") TITLE oemtoAnsi(STR0021)		//--"Total da Filial"  
		oBreak:FunctionBefore(.T.)
		
		DEFINE COLLECTION OF oSection2 FUNCTION COUNT FORMULA {||oSection2:Cell("RK_PD"):GetValue(.T.) + " - " + oSection2:Cell("RV_DESC"):GetValue(.T.)} CONTENT oSection2:Cell("RK_PD") 	    BREAK oBreak  TITLE OemToAnsi(STR0046) 	NO END SECTION  
		DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA  oSection2:Cell("RK_PD") CONTENT oSection2:Cell("RK_VALORTO") 	BREAK oBreak  TITLE OemToAnsi(STR0040) PICTURE "@E 999,999,999.99" 	NO END SECTION
		DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA  oSection2:Cell("RK_PD") CONTENT oSection2:Cell("RK_VALORPA") 	BREAK oBreak  TITLE OemToAnsi(STR0042) PICTURE "@E 999,999,999.99" 	NO END SECTION
		DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA  oSection2:Cell("RK_PD") CONTENT oSection2:Cell("VLCOMJUROS") 	BREAK oBreak  TITLE OemToAnsi(STR0041) PICTURE "@E 999,999,999.99" 	NO END SECTION
		DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA  oSection2:Cell("RK_PD") CONTENT oSection2:Cell("RK_VLRPAGO") 	BREAK oBreak  TITLE OemToAnsi(STR0043) PICTURE "@E 999,999,999.99" 	NO END SECTION
		DEFINE COLLECTION OF oSection2 FUNCTION SUM FORMULA  oSection2:Cell("RK_PD") CONTENT oSection2:Cell("RK_VALORAR") 	BREAK oBreak  TITLE OemToAnsi(STR0044) PICTURE "@E 999,999.99" 		NO END SECTION

		DEFINE FUNCTION FROM oSection2:Cell("RK_VALORTO") FUNCTION SUM BREAK oBreak NO END SECTION TITLE OemToAnsi(STR0040) Of oSection1
		DEFINE FUNCTION FROM oSection2:Cell("VLCOMJUROS") FUNCTION SUM BREAK oBreak NO END SECTION TITLE OemToAnsi(STR0041) Of oSection1
		DEFINE FUNCTION FROM oSection2:Cell("RK_VALORPA") FUNCTION SUM BREAK oBreak NO END SECTION TITLE OemToAnsi(STR0042) Of oSection1
		DEFINE FUNCTION FROM oSection2:Cell("RK_VLRPAGO") FUNCTION SUM BREAK oBreak NO END SECTION TITLE OemToAnsi(STR0043) Of oSection1
		DEFINE FUNCTION FROM oSection2:Cell("RK_VALORAR") FUNCTION SUM BREAK oBreak NO END SECTION TITLE OemToAnsi(STR0044) Of oSection1
		                          
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Personaliza titulos das quebras                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oBreak:OnBreak({|x,y|,cTit:=oemtoAnsi(STR0021)+x  })
    	oBreak:SetTotalText({||cTit})
		
Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef³ Autor ³ R.H. - Tatiane Matias ³ Data ³ 12.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do relatorio                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PrintReport(oReport)
                     
//-- Objeto
Local oSection1 	:= oReport:Section(1)
Local oSection2 	:= oReport:Section(1):Section(1)

//-- String
Local cFiltro		:= ""  
Local cFilSRV		:= ""
Local cFilSRK		:= ""
Local cQVerba		:= ""  
Local cAcessaSRK	:= &( " { || " + ChkRH( "GPER570" , "SRK" , "2" ) + " } " )

//-- Numerica
Local nVer			:= 0
Local nReg			:= 0
Private lCorpManage	:= fIsCorpManage( FWGrpCompany() )	// Verifica se o cliente possui Gestão Corporativa no Grupo Logado                        
 
		oSection2:Cell("VLCOMJUROS"):SetBlock({|| Val(oSection2:Cell("RK_VALORPA"):GetText()) * Val(oSection2:Cell("RK_PARCELA"):GetText())}) 
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Acessa parametros do relatorio...                                        ³
	  ³ Variaveis utilizadas para parametros                                     ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cVerbas 		:= mv_par06		//--  Verbas 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz filtro no arquivo...                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF TOP
		cFilSRK := " SRK.RK_FILIAL = SRA.RA_FILIAL "
		cFilSRK := "%" + cFilSRK + "%"
		
	   	If lCorpManage
	   		cFilSRV := "RV_FILIAL = '"	+ xFilial( "SRV", SRA->RA_FILIAL ) + "'"
	 	Else
			cFilSRV := If ( SRV->(xFilial()) == Space(FWGETTAMFILIAL) , "SRV.RV_FILIAL = '"+ Space(FWGETTAMFILIAL)+"'", " SRV.RV_FILIAL = SRA.RA_FILIAL ")
		Endif
		cFilSRV:= "%" + cFilSRV + "%"
		
		cAliasSRK := GetNextAlias()

		MakeSqlExpr("GP570R")
	
		cQVerba := ""
		For nReg:=1 to Len(cVerbas) Step 3
			cQVerba += "'"+Subs(cVerbas,nReg,3)+"'"
			If ( nReg+3 ) <= Len(cVerbas)
				cQVerba += "," 
			Endif
		Next nReg
		cQVerba := "%" + cQVerba + "%"

		oSection1:BeginQuery()
	
		BeginSql alias cAliasSRK 

			SELECT 	SRK.RK_FILIAL   , SRK.RK_MAT, SRA.RA_NOME, SRK.RK_PD, SRV.RV_DESC, 
					SRK.RK_VALORTO  , SRK.RK_PARCELA, SRK.RK_VALORPA, SRK.RK_JUROANO, SRK.RK_JUROMES,
					(SRK.RK_VALORPA * SRK.RK_PARCELA),
					SRK.RK_VLRPAGO  , SRK.RK_PARCPAG, SRK.RK_VALORAR, SRK.RK_DTVENC, SRK.RK_DTMOVI
		
			FROM %table:SRK% SRK, %table:SRA% SRA, %table:SRV% SRV
                                                           
			WHERE %exp:cFilSRK%  AND 
		  		  %exp:cFilSRV%  AND
				  SRK.RK_MAT    = SRA.RA_MAT AND
				  SRK.RK_PD     = SRV.RV_COD AND
				  SRK.RK_PD IN (%exp:Upper(cQVerba)%) AND
				  SRK.%notDel%   AND   
				  SRV.%notDel%   AND
  				  SRA.%notDel% 

			ORDER BY SRK.RK_FILIAL,SRK.RK_MAT,SRK.RK_PD
			
		EndSql 
		oSection1:EndQuery({mv_par01, mv_par02, mv_par03, mv_par04, mv_par05})
	
		oSection2:SetParentQuery()
	#ELSE                      
		cAliasSRK := "SRK"
		
		MakeAdvplExpr("GP570R")  

		//-- Filial
		If !Empty(mv_par01)
			cFiltro += mv_par01 
		EndIf

		//-- Matricula
		If !Empty(mv_par02)   
			cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
			cFiltro += mv_par02 
		EndIf

		//-- Centro de Custo
		If !Empty(mv_par03)
			cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
			cFiltro += mv_par03
		EndIf

		//-- Data de Movimento
		If !Empty(mv_par04)   
			cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
			cFiltro += mv_par04
		EndIf

		//-- Data de Vencimento
		If !Empty(mv_par05)   
			cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
			cFiltro += mv_par05 
		EndIf
                                
		//-- Monta o as Verbas                                            ³
		cVerbas 	:= Alltrim(cVerbas)
		For nVer := 1 To Len(cVerbas) Step 3
			cQVerba	+= Substr(cVerbas,nVer,3)
			cQVerba 	+= "*"
		Next               
		cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
		cFiltro += 'RK_PD $ "' + cQVerba + '"'

	  	oSection1:SetFilter(cFiltro) 
	#ENDIF	
	cSituacao	:= mv_par07
	cCategoria	:= mv_par08
	
	oSection2:SetParentFilter({|cParam| (cAliasSRK)->RK_FILIAL + (cAliasSRK)->RK_MAT == cParam},{|| (cAliasSRK)->RK_FILIAL + (cAliasSRK)->RK_MAT })
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Personaliza titulos                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTitulo := If(AllTrim(oReport:Title())==AllTrim(cTitulo),cTitulo ,oReport:Title()  ) 
	oReport:SetTitle(cTitulo)
		
	dbSelectArea("SRK")
	dbSetOrder(1)

	oSection1:SetLineCondition({|| (cAliasSRK)->( ( RK_FILIAL $ fValidFil() ) .And. Eval( cAcessaSRK )  .And. fSitCatR570()  )} )
	oSection1:Print()
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER570   ºAutor  ³Microsiga           º Data ³  02/23/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function fSitCatR570()
Local lRet			:= .f.
Local aArmazAlias	:= GetArea()

dbSelectArea("SRA")
dbSetOrder(1)
If dbSeek( (cAliasSRK)->RK_FILIAL + (cAliasSRK)->RK_MAT )
	If	( SRA->RA_SITFOLH $ cSituacao ) .And.  ( SRA->RA_CATFUNC $ cCategoria )
		lRet	:= .T.
	Endif
Endif

RestArea(aArmazAlias)
Return(lRet)




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³GPER570R3³ Autor ³ Natie Sugahara         ³ Data ³  30/12/03  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Relaciona os Lancamento Futuros do SRK                       ³±±±
±±³          ³                                                              ³±±±
±±³          ³                                                              ³±±±
±±³          ³                                                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ GPER570R3()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                            ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Programador ³ Data     ³ BOPS ³  Motivo da Alteracao                     ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Pedro Eloy  ³23/02/2007|117458|Melhoria- criacao dos parametros Cat/Sit. ³±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/               
Function GPER570R3() 

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Define variaveis padroes para todos os relatorios...                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
PRIVATE wnRel
PRIVATE cNomeProg   := "GPER570"
PRIVATE nLimite     := 132
PRIVATE nTamanho    := "G"
PRIVATE Titulo		:= oEmToAnsi(STR0009)				//-- LANCAMENTOS FUTUROS 
PRIVATE cDesc1      := oEmToAnsi(STR0009)
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := "" 
PRIVATE cAliasSRK   := "SRK" 
PRIVATE cPerg       := "GPR570" 
PRIVATE Li         	:= 0
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aReturn     := { "", 1,"" , 2, 1, 1, "",1 } 
PRIVATE aOrd		:= { oemToansi(STR0019)}														//-- Matricula + PD 
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Utilizadas na funcao IMPR                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCabec 
PRIVATE Colunas		:= 132 
PRIVATE AT_PRG  	:= "GPER570" 
PRIVATE wCabec0 	:= 1
PRIVATE wCabec1		:= oEmToAnsi(STR0020)
PRIVATE wCabec2		:=""
PRIVATE wCabec3		:=""
PRIVATE wCabec4		:=""
PRIVATE wCabec5		:=""
PRIVATE wCabec6		:=""
PRIVATE wCabec7		:=""
PRIVATE wCabec8		:=""
PRIVATE wCabec9		:=""
PRIVATE CONTFL		:=1
PRIVATE cPathPict	:= ""

// Ajuste no Sx1 para a inclusão categoria/situação
AjustaSX1()

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Carrega parametros de Impressao                              ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Pergunte( cPerg, .F. )

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Envia controle para a funcao SETPRINT                        ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
wnrel:="GPER570"					           //Nome Default do relatorio em Disco 
wnrel:=SetPrint(cAliasSRK,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho) 

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  | Verifica se foi cancelada a operacao                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If nLastKey  == 27
	Return
Endif
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Configura impressora                                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
SetDefault(aReturn,cAliasSRK)
If nLastKey = 27
	Return
Endif 

MsAguarde({|lEnd| R570Imp(@lEnd,wnRel,cAliasSRK)},Titulo)
Return

/*/ 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R570Imp  ³ Autor ³ Natie Sugahara        ³ Data ³ 30/12/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Emite relatorio                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Static Function R570Imp(lEnd,WnRel,cString)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Locais (Programa)                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cFil_Ant	:= ""
Local cFilMat	:= ""							
Local cQVerba	:= ""							//-- Verbas
Local aAreaSRA	:= GetArea("SRA")
Local aTotal 	:= {}							//-- array dos totalizadores
Local x	:= 0 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis de Acesso do Usuario                               ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local cAcessaSRK	:= &( " { || " + ChkRH( "GPER570" , "SRK" , "2" ) + " } " )
Local cAcessaSRD	:= &( " { || " + ChkRH( "GPER570" , "SRD" , "2" ) + " } " )

Private aInfo   	:= {}         // Matriz com dados da empresa     
Private aTitulo   	:= {} 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis totalizadores                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTotGPrin	:= 0
Private nTotGParc	:= 0
Private nTotGPago	:= 0
Private nTotGResi	:= 0
Private nTotGJuros	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Ordem Do Relatorio                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOrdem  := aReturn[8] 

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Acessa parametros do relatorio...                                        ³
  ³ Variaveis utilizadas para parametros                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cFilDe		:= mv_par01      	//--  FiLial De
cFilAte		:= mv_par02      	//--  FiLial Ate  
cMatDe		:= mv_par03      	//--  Matricula De  
cMatAte		:= mv_par04      	//--  Matricula Ate 
cCCDe		:= mv_par05     	//--  Centro De Custo De
cCCAte		:= mv_par06     	//--  Centro De Custo Ate
dDtMovDe	:= mv_par07     	//--  Data Movimento De
dDtMovAte	:= mv_par08     	//--  Data Movimento Ate
dDtVctoDe	:= mv_par09     	//--  Data Vencimento De 
dDtvctoAte	:= mv_par10   		//--  Data Vencimento Ate
cVerbas 	:= mv_par11 		//--  Verbas 
cCategoria	:= mv_par12         // Categoria
cSituacao	:= mv_par13			// Situacao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o as Verbas                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cVerbas 	:= Alltrim(cVerbas)
For X=1 To len(cVerbas) step 3
	cQVerba	+= substr(cVerbas,X,3)
	cQVerba += "*"
Next
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no Primeiro Registro Selecionado                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SRK")
dbSetOrder(1) 

SRK->( dbSeek( cFilDe + cMatDe, .T. ) )
cInicio  := "SRK->RK_FILIAL + SRK->RK_MAT"
cFim     := cFilAte + cMatAte 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Regua de Processamento                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilMat := Replicate("!", FWGETTAMFILIAL)
cFil_Ant	:= SRK->RK_FILIAL
While SRK->( !Eof() .And. &cInicio <= cFim )

	If lEnd 
		@Prow()+1,0 PSAY cCancel
		Exit 
    Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime os totais da qeubra de filial                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	IF cFil_Ant != SRK->RK_FILIAL  .and. Len(aTotal) > 0 
		ImprTotais(aTotal)	
		aTotal 	:= {}
		cFil_Ant := SRK->RK_FILIAL 
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste Parametrizacao do Intervalo de Impressao            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (SRK->RK_MAT < cMatDe) .Or. (SRK->RK_MAT > cMatAte)    .Or. ; 
		(SRK->RK_CC  < cCCDe) .Or. (SRK->RK_CC  > cCcAte )    .or. ;  
		(dtos(SRK->RK_DTMOVI) < dtos(dDtMovDe)) .or. (dtos(SRK->RK_DTMOVI) > dtos(dDtMovAte)) .or. ;
		(dtos(SRK->RK_DTVENC) < dtos(dDtVctoDe)) .or.(dtos(SRK->RK_DTVENC) >  dtos(dDtVctoAte))
		SRK->(dbSkip()) 
		Loop 
	EndIf   
	      
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste Verbas                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If 	!(SRK->RK_PD $ cQVerba) 
		SRK->(dbSkip()) 
		Loop 
	Endif
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Consiste Filiais e Acessos                                             ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IF SRK->( !( RK_FILIAL $ fValidFil() ) .or. !Eval( cAcessaSRK ) )
      	SRK->( dbSkip() )
       	Loop
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Despreza Registros Conforme Situacao e Categoria Funcionarios³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SRA")
	dbSetOrder(1)
	dbSeek(SRK->RK_FILIAL + SRK->RK_MAT )
	If	!( SRA->RA_SITFOLH $ cSituacao ) .OR.  !( SRA->RA_CATFUNC $ cCategoria )
      	SRK->( dbSkip() )
       	Loop
	Endif

	/*
	         10        20        30        40        50        60        70        80        90       100       110        120      130       140       150       160       170       180
	0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456
    Cod.  Descricao Verba       Vlr. Principal     Parc.      Vlr. Parcela    Jrs. ano    Jrs. Mes      Valor c/Juros         Valor Pago     Parc.Pg.     Vlr.Residuo      Dt.Vcto      Dt.Mvto
	999   xxxxxxxxxxxxxxxxx     999,999,999.99      999     999,999,999.99      999,99      999.99     999,999,999.99     999,999,999.99        999        999,999.99     99/99/99     99/99/99*/

	If cFilMat <>  SRK->(RK_FILIAL + RK_MAT )
		Impr("","C")
		cDet	:= oemtoAnsi(STR0011)+ SPACE(1) + SRK->RK_FILIAL  + SPACE(1) +  SRK->RK_MAT + SPACE(1) + left(SRA->RA_NOME,30)  //LEFT(fDesc("SRA", SRK->RK_MAT,"RA_NOME"),30) 
		Impr(cDet,"C") 
		cFilMat	:= SRK->(RK_FILIAL + RK_MAT )
	Endif                                                                                       
	cDet	:= SRK->RK_PD + SPACE(3)+ left(fDesc("SRV", SRK->RK_PD,"RV_DESC" ),17) + space(5) 
	cDet	+= Transform(SRK->RK_VALORTO,"@E 999,999,999.99") + space(6) + Transform(SRK->RK_PARCELA,"@E 999" )   + space(5) 
	cDet	+= Transform(SRK->RK_VALORPA,"@E 999,999,999.99") + space(6) + Transform(SRK->RK_JUROANO,"@E 999.99") + space(6)
	cDet	+= Transform(SRK->RK_JUROMES, "@E 999.99")        + SPACE(5) + Transform((SRK->RK_VALORPA * SRK->RK_PARCELA),"@E 999,999,999.99") + space(5)
	cDet	+= Transform(SRK->RK_VLRPAGO,"@E 999,999,999.99") + Space(9) + Transform(SRK->RK_PARCPAG, "@E 999")   + space(7)
	cDet	+= Transform(SRK->RK_VALORAR,"@E 999,999.99")     + space(5) + dToC(SRK->RK_DTVENC,"DDMMYY")  + SPACE(5)
	cDet	+= dToC(SRK->RK_DTMOVI,"DDMMYY")  
	
	Impr(cDet,"C") 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Totalizadores                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	fTotalVlr( @aTotal )
	SRK->( dbSkip() ) 
Enddo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime os totais                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If len(aTotal ) > 0 

	ImprTotais(aTotal)
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Total Geral                                                  ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Impr("","C")
	cDet:= oemToAnsi(STR0022) + Space(10)
 	cDet+= Transform(nTotGPrin ,"@E 999,999,999.99") + Space(14)	 						//-- Valor Principal 
 	cDet+= Transform(nTotGParc ,"@E 999,999,999.99") + Space(29)							//-- Valor Parcela 
	cDet+= Transform(nTotGJuros,"@E 999,999,999.99") + space(5)							//-- Valor Total c/Juros 
	cDet+= Transform(nTotGPago ,"@E 999,999,999.99") + Space(19)							//-- Valor pago 
  	cDet+= Transform(nTotGResi ,"@E 999,999.99") 											//-- Valor Residuo  
	Impr(cDet,"C")
Endif	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Termino do relatorio                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (aReturn[5] = 1 )
	Set Printer To
	Commit
	ourspool(wnrel)
Endif             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura Area de Trabalho                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaSRA)
MS_FLUSH()       
Return

/*/ 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ fTotalVlr³ Autor ³ Natie Sugahara        ³ Data ³ 30/12/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Efetua totalizacao dos valores                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Static Function  fTotalVlr(aTot)
Local nPos	:= 0 
 
nPos := Ascan(aTot,{ |x| x[1] + x[2]  == SRK->RK_FILIAL + SRK->RK_PD } ) 
If nPos > 0 
	aTot[nPos,3]+= SRK->RK_VALORTO 
	aTot[nPos,4]+= (SRK->RK_VALORPA * SRK->RK_PARCELA)
	aTot[nPos,5]+= SRK->RK_VALORPA 
	aTot[nPos,6]+= SRK->RK_VLRPAGO 
	aTot[nPos,7]+= SRK->RK_VALORAR 
Else 
	aadd(aTot,{ SRK->RK_FILIAL ,SRK->RK_PD , SRK->RK_VALORTO ,(SRK->RK_VALORPA * SRK->RK_PARCELA) ,SRK->RK_VALORPA,SRK->RK_VLRPAGO,SRK->RK_VALORAR }) 
Endif

Return()

/*/ 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ImprTotais³ Autor ³ Natie Sugahara        ³ Data ³ 30/12/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³Impressao dos Totais da Filial                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Static Function ImprTotais(aTotal) 
Local cDet 		:= ""
Local cFilTot	:= ""
Local nX		:= 0
Local nTotPrin	:= 0
Local nTotParc	:= 0
Local nTotPago	:= 0
Local nTotResi	:= 0
Local nTotJuros	:= 0
		
Impr("","C") 
For nX:= 1 to Len(aTotal) 
	cDet:= aTotal[nX,2]+ space(3) + Left(fDesc("SRV", aTotal[nX,2],"RV_DESC" ),17) + space(5) //-- Verba 
 	cDet+= Transform(aTotal[nX,3],"@E 999,999,999.99") + Space(14)	 							//-- Valor Principal 
 	cDet+= Transform(aTotal[nX,5],"@E 999,999,999.99") + Space(29)								//-- Valor Parcela 
	cDet+= Transform(aTotal[nX,4],"@E 999,999,999.99") + Space(5)								//-- Valor total c/Juros
	cDet+= Transform(aTotal[nX,6],"@E 999,999,999.99") + Space(19)								//-- Valor pago 
  	cDet+= Transform(aTotal[nX,7],"@E 999,999.99") 											//-- Valor Residuo  
	Impr(cDet,"C")        
	cFilTot		:= aTotal[nX,1]
	nTotPrin	+= aTotal[nX,3]
	nTotJuros	+= aTotal[nX,4]
	nTotParc	+= aTotal[nX,5]
	nTotPago	+= aTotal[nX,6]
	nTotResi	+= aTotal[nX,7]
	nTotGPrin	+= aTotal[nX,3]
	nTotGJuros	+= aTotal[nX,4]
	nTotGParc	+= aTotal[nX,5]
	nTotGPago	+= aTotal[nX,6]
	nTotGResi	+= aTotal[nX,7]

Next nX    
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Total da Filial                                              ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cDet:= oemToAnsi(STR0021) + cFilTot + space(8)
cDet+= Transform(nTotPrin ,"@E 999,999,999.99") + Space(14)	 							//-- Valor Principal 
cDet+= Transform(nTotParc ,"@E 999,999,999.99") + Space(29)							//-- Valor Parcela 
cDet+= Transform(nTotJuros,"@E 999,999,999.99") + space(5)								//-- Valor total c/Juros
cDet+= Transform(nTotPago ,"@E 999,999,999.99") + Space(19)								//-- Valor pago 
cDet+= Transform(nTotResi ,"@E 999,999.99") 											//-- Valor Residuo  
Impr(cDet,"C")

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ AjustaSX1		³Autor³ Luis Ricardo Cinalli ³ Data ³30/05/2012³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³ Ajuste do Grupo de Perguntas R3 - GPR570                      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ < Vide Parametros Formais >								   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ GPER570                                                       ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³ aRotina													   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ < Vide Parametros Formais >								   ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function AjustaSX1()
Local aArea		:= GetArea()
Local aAreaSX1	:= SX1->( GetArea() )
Local aSX1Cpos	:= {}
Local nSeq		:= 5
Local cSeq		:= "5"

DbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

If SX1->( DbSeek( PadR( "GPR570", 10 ) + "05" ) )

	If Upper( SX1->( X1_VARIAVL ) ) <> 'MV_CH5'
	  	While SX1->( ! Eof() ) .and. SX1->( X1_GRUPO ) == PadR( "GPR570", 10 )

			RecLock( "SX1", .F. )
				SX1->X1_VARIAVL := 'MV_CH' + cSeq
			SX1->( MsUnlock() )

			nSeq++
			If nSeq < 10
				cSeq := Alltrim( Str( nSeq ) )
			ElseIf nSeq == 10
				cSeq := "A"
			ElseIf nSeq == 11
				cSeq := "B"
			ElseIf nSeq == 12
				cSeq := "C"
			ElseIf nSeq == 13
				cSeq := "D"
			Else
				Exit
			EndIf
			SX1->( DbSkip() )
		EndDo
	EndIf
EndIf	

aAdd( aSX1Cpos, { 'GPR570', '12', 'Categorias ?'	, '¿Categorias por Calc. ?'	, 'Categories to Calculate ?'	, 'MV_CHC', 'C', 15, 0, 0, 'G', 'fCategoria()'	, 'mv_par12', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'S', {},{},{}, '.RHCATEG.' } )
aAdd( aSX1Cpos, { 'GPR570', '13', 'Situações ?'		, '¿Situaciones ?'			, 'Status ?'					, 'MV_CHD', 'C', 05, 0, 1, 'G', 'fSituacao()'	, 'mv_par13', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'S', {},{},{}, '.RHSITUA.' } )

ValidPerg( aSX1Cpos, "GPR570" )

RestArea( aAreaSX1 )
RestArea( aArea )
Return
