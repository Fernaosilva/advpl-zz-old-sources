#INCLUDE "APTR040.CH"
#INCLUDE "protheus.ch"      
#INCLUDE "report.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APTR040     º Autor ³ Tania Bronzeri               º Data ³  06/07/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Demonstrativo de Resultados dos Pleitos                                º±±
±±º          ³                                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Processos Trabalhistas                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºTania     ³05/09/2005³Ficha         ³Incluida mensagem de erro na tela de parame-  º±±
±±º          ³          ³002970/2005-00³tros quando nao houver tipos de resultados.   º±±
±±ºTania     ³08/09/2005³Ficha         ³Alterada a funcao BldafResults(), pois nao es-º±±
±±º          ³          ³002970/2005-01³tava lendo a Filial corretamente em TOP.      º±±
±±ºTania     ³19/09/2005³Ficha         ³Criada Consulta Padrao RE5REL para uso em per-º±±
±±º          ³          ³003043/2005-00³guntas SX1 do Tipo do Pleito.                 º±±
±±ºAndreia   ³09/11/2005³------------  ³Ajuste para nao imprimir pleitos sem "Tipo"   º±±
±±º          ³          ³--------------³definido, e para imprimir todos os tipos quan-º±±
±±º          ³          ³--------------³forem selecionados,pois nao estava imprimindo º±±
±±º          ³          ³--------------³o ultimo.                                     º±±
±±ºTania	 ³26/06/2006³00100177      ³Conversao em Relatorio personalizavel para a- º±±
±±º     	 ³          ³              ³tender ao Release 4.                          º±±
±±ºLuiz Gus. |06/02/2007³              ³Retiradas funcoes de ajuste de dicionario.    º±±
±±º          ³          ³              ³                                              º±±
±±ºBruno     ³31/03/2008³00140387      ³Ajustada rotina para que o relatorio seja     º±±
±±º          ³          ³              ³gerado de acordo com a filial desejada sem queº±±
±±º          ³          ³              ³o usuario esteja logado na mesma, alem de     º±± 
±±º          ³          ³              ³ajustes no cabecalho do mesmo.                º±± 
±±º          ³          ³              ³                                              º±±  
±±º          ³          ³              ³                                              º±± 
±±ºChristiane³ 14/06/11 ³ 0011620/2011 ³Retirada da duplicidade da funçao             º±±
±±º          ³          ³              ³BldafResults().                               º±±
±±ºAllyson M ³ 04/04/13 ³TGYZNJ		   ³Ajuste da busca da descricao do tipo do pleitoº±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function APTR040()
Local	oReport   
Local	aArea 	:= GetArea()
Private	cString	:= "REL "				// alias do arquivo principal (Base)

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	pergunte("APT40R",.F.) 

    oReport := ReportDef()
    oReport:PrintDialog()
 Else
 	APTR040R3()
EndIF    

RestArea( aArea )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ReportDef  ³ Autor ³ Tania Bronzeri        ³ Data ³26/06/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Resultados de Pleitos por tipo                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ APTR040                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ APTR040 - Generico - Release 4                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()
Local oReport 
Local oSection1 
Local cDesc1	:= OemToAnsi(STR0001) + OemToAnsi(STR0002) + OemToAnsi(STR0003)	
	//"Demonstrativo de Resultados dos Pleitos" ### "Ser  impresso de acordo com os parametros solicitados pelo"  ### "usu rio."
Private aOrd    := {STR0010}	//"Tipo Pleito"
Private cTitulo	:= OemToAnsi(STR0001)			//"Demonstrativo de Resultados dos Pleitos"
Private cPerg   := "APT40R"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao dos componentes de impressao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE REPORT oReport NAME "APTR040" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| R040Imp(oReport)} DESCRIPTION OemtoAnsi(STR0006) TOTAL IN COLUMN	
//"Este programa emite relatorio de Pleitos por Resultado."

	DEFINE SECTION oSection1 OF oReport TITLE OemToAnsi(STR0015) TABLES "REL","RE5" TOTAL IN COLUMN ORDERS aOrd	//Relacao dos Pleitos
		DEFINE CELL NAME "REL_FILIAL" OF oSection1 ALIAS "REL"
		DEFINE CELL NAME "REL_TPPLT" OF oSection1 ALIAS "REL"
		DEFINE CELL NAME "RE5_DESCR" OF oSection1 ALIAS "RE5"
		DEFINE CELL NAME "NPROCED"   OF oSection1 TITLE OemToAnsi(STR0011) PICTURE "@E 9999" 	//	Procedente
		DEFINE CELL NAME "NIMPROCED" OF oSection1 TITLE OemtoAnsi(STR0012) PICTURE "@E 9999" 	//	Improcedente
		DEFINE CELL NAME "NAGUARD"	 OF oSection1 TITLE OemToAnsi(STR0013) PICTURE "@E 9999" 	//	Aguard.Decisao
		DEFINE CELL NAME "NTOTPLTS"	 OF oSection1 TITLE OemToAnsi(STR0014) PICTURE "@E 9999" 	//	Total PLeitos
        
		DEFINE FUNCTION FROM oSection1:Cell("REL_FILIAL") FUNCTION COUNT	NO END SECTION
		DEFINE FUNCTION FROM oSection1:Cell("REL_TPPLT") FUNCTION COUNT	NO END SECTION
		DEFINE FUNCTION FROM oSection1:Cell("RE5_DESCR") FUNCTION COUNT	NO END SECTION
		DEFINE FUNCTION FROM oSection1:Cell("NPROCED")   FUNCTION SUM	NO END SECTION
		DEFINE FUNCTION FROM oSection1:Cell("NIMPROCED") FUNCTION SUM 	NO END SECTION
		DEFINE FUNCTION FROM oSection1:Cell("NAGUARD")   FUNCTION SUM 	NO END SECTION
		DEFINE FUNCTION FROM oSection1:Cell("NTOTPLTS")  FUNCTION SUM 	NO END SECTION
	                                                                                              
		TRPosition():New(oSection1,"RE5",1,{|| xFilial("RE5",REL->REL_FILIAL)+cString+REL->REL_TPPLT})

Return(oReport)


Static Function R040Imp(oReport)

Local oSection1 := oReport:Section(1)
Local cFiltro 	:= "" 
Local cAliasQry	:= ""
Local cAliasRe0	:= ""
Local cRProc	:= ""
Local cRImpr	:= ""
Local cRAguar	:= ""  
Local nNx		:= 0
Local nNu		:= 0
Local nRProc	:= 0
Local nRImpr	:= 0
Local nRAguar	:= 0
Local cResult	:= ""
Local cProNum	:= "" 
Local lValido	:= .T. 
Local lQuery	:= .F.
Local cTpPlt	:= "" 
Local cFilProc	:= ""
Local cFilPlei	:= ""
Local cTitFil	:= ""
Local cNomEmpFil:= ""

Private cOrdem		:= ""
Private dDataDe		:=	mv_par04						//  Data Processo De
Private dDataAte	:=	mv_par05   						//  Data Processo Ate
Private cProcede	:= If( Empty(mv_par07),"", AllTrim(mv_par07) )	//	Pleitos Procedentes
Private cImprocede	:= If( Empty(mv_par08),"", AllTrim(mv_par08) )	//	Pleitos Improcedentes
Private cAguardo	:= If( Empty(mv_par09),"", AllTrim(mv_par09) )	//	Pleitos Aguardando Decisao

APTSIX()

DEFINE BREAK oBreakFil OF oSection1 WHEN oSection1:Cell("REL_FILIAL") TITLE OemToAnsi(STR0018)	// "TOTAL DA FILIAL"
DEFINE FUNCTION FROM oSection1:Cell("REL_FILIAL")	FUNCTION COUNT	BREAK oBreakFil NO END REPORT NO END SECTION 
DEFINE FUNCTION FROM oSection1:Cell("REL_TPPLT")	FUNCTION COUNT	BREAK oBreakFil NO END REPORT NO END SECTION
DEFINE FUNCTION FROM oSection1:Cell("RE5_DESCR")  	FUNCTION COUNT	BREAK oBreakFil NO END REPORT NO END SECTION
DEFINE FUNCTION FROM oSection1:Cell("NPROCED")		FUNCTION SUM	BREAK oBreakFil PICTURE "@E 9999" NO END REPORT NO END SECTION
DEFINE FUNCTION FROM oSection1:Cell("NIMPROCED")	FUNCTION SUM 	BREAK oBreakFil	PICTURE "@E 9999" NO END REPORT NO END SECTION
DEFINE FUNCTION FROM oSection1:Cell("NAGUARD")		FUNCTION SUM 	BREAK oBreakFil	PICTURE "@E 9999" NO END REPORT NO END SECTION
DEFINE FUNCTION FROM oSection1:Cell("NTOTPLTS")		FUNCTION SUM 	BREAK oBreakFil	PICTURE "@E 9999" NO END REPORT NO END SECTION

oBreakFil:OnBreak({|x,y|cTitFil:=OemToAnsi(STR0018)+" " + x + " " + If(fBuscaFil(,x,@cNomEmpFil),cNomEmpFil,"")})
oBreakFil:SetTotalText({||cTitFil})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a string de Tipos de Resultados a serem considerados   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRProc := ""
For nNx := 1 to Len(cProcede)
	nNu ++
	cRProc += Subs(cProcede,nNx,1)
	If nNu == 6
		cRProc += "*"
		nNu := 0
	EndIf
Next nNx

cRImpr := ""
For nNx := 1 to Len(cImprocede)
	nNu ++
	cRImpr += Subs(cImprocede,nNx,1)
	If nNu == 6
		cRImpr += "*"
		nNu := 0
	EndIf
Next nNx

cRAguar := ""
For nNx := 1 to Len(cAguardo)
	nNu ++
	cRAguar += Subs(cAguardo,nNx,1)
	If nNu == 6
		cRAguar += "*"
		nNu := 0
	EndIf
Next nNx


#IFDEF TOP
	cAliasQry := GetNextAlias()
	cAliasRe0 := cAliasQry  
	lQuery	  := .T.

	//Transforma parametros do tipo Range em expressao ADVPL para ser utilizada no filtro
	MakeSqlExpr("APT40R")
		
	BEGIN REPORT QUERY oSection1
	
	cOrdem := "%REL.REL_FILIAL,REL.REL_TPPLT,REL.REL_RESULT%"
	cFilProc:= "%AND " + FWJoinFilial( "REL", "RE0" ) + " %"
	cFilPlei:= "%AND " + FWJoinFilial( "RE5", "REL" ) + " %"
		
	BeginSql alias cAliasQry
		SELECT 	REL.REL_FILIAL, RE5.RE5_FILIAL, REL.REL_TPPLT,  RE5.RE5_CODIGO, RE0.RE0_FILIAL, REL.REL_PRONUM, 
				RE0.RE0_NUM,    RE5.RE5_TABELA, RE0.RE0_DTPROC, REL.REL_RESULT, REL.REL_CC
		FROM %table:REL% REL 
		LEFT JOIN %table:RE5% RE5
			ON	REL.REL_TPPLT = RE5.RE5_CODIGO %exp:cFilPlei%
		LEFT JOIN %table:RE0% RE0
			ON  REL.REL_PRONUM = RE0.RE0_NUM %exp:cFilProc%
		WHERE	RE5.RE5_TABELA = (%exp:cString%) AND RE0.RE0_DTPROC between (%exp:dDataDe%) AND (%exp:dDataAte%) AND
			   	REL.%NotDel% AND RE0.%NotDel% AND RE5.%NotDel%
		ORDER BY %exp:cOrdem%
	EndSql
	
	/*
	Prepara relatorio para executar a query gerada pelo Embedded SQL passando como 
	parametro a pergunta ou vetor com perguntas do tipo Range que foram alterados 
	pela funcao MakeSqlExpr para serem adicionados a query
	*/
	END REPORT QUERY oSection1 PARAM mv_par01, mv_par02, mv_par03, mv_par06

	
#ELSE             
                           
	cAliasQry 	:= "REL"  
	cAliasRe0	:= "RE0"

	(cAliasRe0)->( dbSetOrder(1)  )
	(cAliasQry)->( dbSetOrder(10) )
		
	//Transforma parametros do tipo Range em expressao ADVPL para ser utilizada no filtro
	MakeAdvplExpr("APT40R")
	dbSelectArea(cAliasQry)
	
	dbSetOrder(10)

	(cAliasQry)->( DbGoTop() )

	//-- Adiciona no filtro o parametro tipo Range
	//-- Filial
	If !Empty(mv_par01)
		cFiltro += mv_par01
	EndIf
	
	//-- Centro de Custo
	If !Empty(mv_par02)
		cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
		cFiltro += mv_par02
	EndIf
	
	//-- Numero do Processo
	If !Empty(mv_par03)
		cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
		cFiltro += mv_par03
	EndIf
	
	//-- Tipo do Pleito
	If !Empty(mv_par06)
		cFiltro += Iif(!Empty(cFiltro)," .AND. ","")
		cFiltro += mv_par06
	EndIf

  	oSection1:SetFilter(cFiltro) 
	(cAliasQry)->( dbGoTop() )
  	
#ENDIF

(cAliasQry)->( dbGoTop() )
(cAliasRe0)->( dbGoTop() )

oReport:SetMeter( REL->(LastRec()) )  

//-- Incializa impressao   
oSection1:Init()                              

While !(cAliasQry)->( EOF() ) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Movimenta Regua de Processamento                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:IncMeter( 1 )   
	
	cProNum	:=	(cAliasQry)->REL_PRONUM
	If !(lQuery)
	   	lValido	:=	(cAliasRe0)->( dbSeek( RhFilial((cAliasRe0),(cAliasQry)->REL_FILIAL)+cProNum ) )
		IF !(lValido)
			(cAliasQry)->( dbSkip() )
			Loop
		EndIF   
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste Parametrizacao da Selecao pelo SX1                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If 	(!Empty((cAliasRe0)->RE0_DTPROC) .And. ((cAliasRe0)->RE0_DTPROC < dDataDe )) .Or. ;
		(!Empty((CAliasRe0)->RE0_DTPROC) .And. ((cAliasRe0)->RE0_DTPROC > dDataAte)) 
		(cAliasQry)->( dbSkip()	)
		Loop
	EndIf 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste controle de acessos e filiais validas               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(Alltrim((cAliasQry)->REL_FILIAL) $ fValidFil()) 
		(cAliasQry)->( dbSkip() )
		Loop
	EndIf

	IF !Empty(cTpPlt) .And. cTpPlt # (cAliasQry)->REL_TPPLT .And. (nRProc+nRImpr+nRAguar > 0)
	
		oSection1:Cell("REL_FILIAL"):SetValue((cAliasQry)->REL_FILIAL)
		oSection1:Cell("REL_TPPLT"):SetValue(cTpPlt) 
		oSection1:Cell("RE5_DESCR"):SetValue(fDesc("RE5",cString+cTpPlt,"RE5_DESCR"))
		oSection1:Cell("NPROCED"  ):SetValue(nRProc)
		oSection1:Cell("NIMPROCED"):SetValue(nRImpr)
		oSection1:Cell("NAGUARD"  ):SetValue(nRAguar)
		oSection1:Cell("NTOTPLTS" ):SetValue(nRProc+nRImpr+nRAguar)
	
		oSection1:PrintLine()
   
	    nRProc 	:=	0                             
	    nRImpr	:=	0
	    nRAguar	:=	0

	EndIf

	cTpPlt	:= (cAliasQry)->REL_TPPLT   
	cResult	:= (cAliasQry)->REL_RESULT

	IF AllTrim(cResult) $ AllTrim(cRProc)
		nRProc ++
	EndIF
	IF AllTrim(cResult) $ AllTrim(cRImpr)
		nRImpr ++
	EndIF
	IF AllTrim(cResult) $ AllTrim(cRAguar) .Or. ( Empty(AllTrim(cResult)) .and. !empty(cTpPlt) )
		nRAguar ++
	EndIF

	(cAliasQry)->( dbSkip() )
	Loop
	
EndDo

If (nRProc+nRImpr+nRAguar > 0)
	oSection1:Cell("REL_TPPLT"):SetValue(cTpPlt)
	oSection1:Cell("RE5_DESCR"):SetValue(fDesc("RE5",cString+cTpPlt,"RE5_DESCR"))
	oSection1:Cell("NPROCED"  ):SetValue(nRProc)
	oSection1:Cell("NIMPROCED"):SetValue(nRImpr)
	oSection1:Cell("NAGUARD"  ):SetValue(nRAguar)
	oSection1:Cell("NTOTPLTS" ):SetValue(nRProc+nRImpr+nRAguar)
	
	oSection1:PrintLine()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza impressao inicializada pelo metodo Init             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:Finish()

Return

                             

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fResults  ³ Autor ³ Tania Bronzeri   		³ Data ³11/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Selecionar Resultados de Pleitos na RE5                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fResults()  												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fResults( l1Elem , cPreSelect )

Local aNewSelect		:= {}
Local aPreSelect		:= {}
Local cFilRE5RST		:= xFilial("RE5")+"RSP"
Local cTitulo			:= ""
Local MvParDef			:= ""
Local MvRetor			:= ""
Local MvParam			:= ""
Local lRet				:= .T.
Local nFor				:= 0
Local nAuxFor			:= 1
Local MvPar     		:= NIL                                                     
Static __afResults__


DEFAULT cPreSelect		:= ""
DEFAULT l1Elem			:= .F.

Begin Sequence

	CursorWait()
		For nFor := 1 To Len( cPreSelect ) Step 6
			aAdd( aPreSelect , SubStr( cPreSelect , nFor , 6 ) )
		Next nFor
		
		cAlias 	:= Alias() 					
		MvPar	:= &(Alltrim(ReadVar()))	
		mvRet	:= Alltrim(ReadVar())		
		
		If !( l1Elem )
			For nFor := 1 TO Len(alltrim(MvPar))
				Mvparam += Subs(MvPar,nAuxFor,6)
				MvParam += Replicate("*",6)
				nAuxFor := (nFor * 6) + 1
			Next
		Endif
		mvPar 	:= MvParam
		
		IF Empty( __afResults__ )
			__afResults__	:= BldafResults( cFilRE5RST )
		EndIF
	CursorArrow()
	
	IF !( lRet := !Empty( __afResults__ ) )
		Aviso( STR0008, STR0009, { "OK" } )		// "Atencao!"###"Nao ha Tipos de Resultados de Pleitos Validos cadastrados. Verifique cadastramento, e tente novamente."
		Break
	EndIF	
    
	CursorWait()
		For nFor := 1 To Len( __afResults__ )
			IF ( aScan( aPreSelect , SubStr( __afResults__[ nFor ] , 1 , 6 ) ) == 0.00 )
				MvParDef+=Left(__afResults__[ nFor ],6)
				aAdd( aNewSelect , __afResults__[ nFor ] )
			EndIF
		Next nFor
	CursorArrow()
	
	IF f_Opcoes(@MvPar,cTitulo,aNewSelect,MvParDef,12,49,l1Elem,6,5)
		CursorWait()
			For nFor := 1 To Len( mVpar ) Step 6
				IF ( SubStr( mVpar , nFor , 6 ) # "******" )
					mvRetor += SubStr( mVpar , nFor , 6 )
				Endif
			Next nFor
			&MvRet := Alltrim(Mvretor)
		CursorArrow()	
	EndIF

End Sequence

dbSelectArea(cAlias)

Return( lRet )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³BldafResults  ³ Autor ³ Tania Bronzeri   		³ Data ³12/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carregar os Resultados dos Pleitos do RE5                  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fResults()  		      										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 				      								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function BldafResults( cFilRE5RSP )
Local aArea		:= GetArea()
Local aQuery	:= {}
Local aResults	:= {}
Local bSkip		:= { || aAdd( aResults , ( RE5_CODIGO + " - " + RE5_DESCR ) ) , .F. }

#IFDEF TOP
	aQuery		:= Array( 05 )
	aQuery[01]	:= "RE5_FILIAL='"+Left(cFilRE5RSP,FWGETTAMFILIAL)+"'"
	aQuery[02]	:= " AND "                      
	aQuery[03]	:= "RE5_TABELA='RSP'"
	aQuery[04]	:= " AND "
	aQuery[05]	:= "D_E_L_E_T_=' ' "
#ENDIF

RE5->( GdMontaCols(	NIL				,;	
					NIL				,;
					NIL				,;
					NIL				,;
					NIL				,;
					{				 ;
						"RE5_FILIAL",;
						"RE5_CODIGO",;
						"RE5_DESCR"	 ;
					}				,;
					NIL				,;
					"RE5"			,;
					cFilRE5RSP		,;
					NIL				,;
					bSkip			,;
					.F.				,;
					.F.				,;
					.F.				,;
					NIL				,;
					.F.				,;
					.F.				,;
					aQuery			,;
					.F.				,;
					.T.				,;
					.F.				,;
					.T.				,;
					.F.				,;
					.F.				,;
					.F.				 ;
				   );
	  )

RestArea( aArea )

Return( aClone( aResults ) )
                             


                             

   








//=====>Daqui para baixo, refere-se ao Release 3
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APTR040     º Autor ³ Tania Bronzeri               º Data ³  06/07/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Demonstrativo de Resultados dos Pleitos                                º±±
±±º          ³                                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Processos Trabalhistas                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºTania     ³05/09/2005³Ficha         ³Incluida mensagem de erro na tela de parame-  º±±
±±º          ³          ³002970/2005-00³tros quando nao houver tipos de resultados.   º±±
±±ºTania     ³08/09/2005³Ficha         ³Alterada a funcao BldafResults(), pois nao es-º±±
±±º          ³          ³002970/2005-01³tava lendo a Filial corretamente em TOP.      º±±
±±ºTania     ³19/09/2005³Ficha         ³Criada Consulta Padrao RE5REL para uso em per-º±±
±±º          ³          ³003043/2005-00³guntas SX1 do Tipo do Pleito.                 º±±
±±ºAndreia   ³09/11/2005³------------  ³Ajuste para nao imprimir pleitos sem "Tipo"   º±±
±±º          ³          ³--------------³definido, e para imprimir todos os tipos quan-º±±
±±º          ³          ³--------------³forem selecionados,pois nao estava imprimindo º±±
±±º          ³          ³--------------³o ultimo.                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function APTR040R3()
Local aArea 	:= GetArea()

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Define Variaveis Locais (Basicas)                            ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
LOCAL cDesc1	:=	OemToAnsi (STR0001)	//"Demonstrativo de Resultados dos Pleitos"
LOCAL cDesc2 	:=	OemToAnsi (STR0002)	//"Ser  impresso de acordo com os parametros solicitados pelo"
LOCAL cDesc3 	:=	OemToAnsi (STR0003)	//"usuario."
LOCAL cString	:=	"REL"				// alias do arquivo principal (Base)

Private aReturn		:= {STR0004, 1,STR0005, 1, 2, 1, "",1 }	 //"Zebrado"###"Administra‡„o"
Private Li			:= 0

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Variaveis UtinLizadas na funcao IMPR                         ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private Titulo  := OemToAnsi (STR0001)  //"Demonstrativo de Resultados dos Pleitos"
Private wCabec0 := 3
Private wCabec1 := ""
Private wCabec2 := ""
Private wCabec3 := ""
Private Contfl  := 1
Private nTamanho:= "M"
Private lPerg	:= .F.
Private	M_PAG	:= 1
Private cPerg   := "APTR40"
                 
Aptr40Perguntas()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="APTR040"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,nTamanho,,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cFilDe		:=	mv_par01   									//  Filial De
Private cFilAte		:=	mv_par02									//  Filial Ate              
Private cCcDe	    :=	mv_par03									//  Centro de Custo De 
Private cCcAte	    :=	mv_par04									//  Centro de Custo Ate 
Private cProcDe		:=	mv_par05									//  Processo De    
Private cProcAte	:=	mv_par06									//  Processo Ate                      
Private dDataDe		:=	mv_par07									//  Data De                             
Private dDataAte	:=	mv_par08   									//  Data Ate  
Private cTpPltDe	:=	mv_par09									//	Tipo de Pleito De
Private cTpPltAte	:=	mv_par10									//	Tipo de Pleito Ate         
Private cProcede	:= If( Empty(mv_par11),"", AllTrim(mv_par11) )	//	Pleitos Procedentes
Private cImprocede	:= If( Empty(mv_par12),"", AllTrim(mv_par12) )	//	Pleitos Improcedentes
Private cAguardo	:= If( Empty(mv_par13),"", AllTrim(mv_par13) )	//	Pleitos Aguardando Decisao

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

RptStatus({|lEnd| A40Imprime(@lEnd,wnRel,cString)},Titulo)
                     
RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³A40ImprimeºAutor  ³Tania Bronzeri      º Data ³  06/07/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Imprime relatorio de pleitos por tipo de resultado.       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A40Imprime(lEnd,wnRel,cString)
Local cFil      := ""
Local cInicio   := ""
Local cFim      := ""
Local cDet		:= ""
Local cProNum	:= "" 
Local cTpPlt	:= ""
Local cResult	:= ""
Local cPleito	:= ""
Local cRProc	:= ""
Local cRImpr	:= ""
Local cRAguar	:= ""  
Local nRProc	:= 0
Local nRImpr	:= 0
Local nRAguar	:= 0
Local nNu		:= 0
Local nNx		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a string de verbas a serem incorporadas ao salario     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRProc := ""
For nNx := 1 to Len(cProcede)
	nNu ++
	cRProc += Subs(cProcede,nNx,1)
	If nNu == 6
		cRProc += "*"
		nNu := 0
	EndIf
Next nNx

cRImpr := ""
For nNx := 1 to Len(cImprocede)
	nNu ++
	cRImpr += Subs(cImprocede,nNx,1)
	If nNu == 6
		cRImpr += "*"
		nNu := 0
	EndIf
Next nNx

cRAguar := ""
For nNx := 1 to Len(cAguardo)
	nNu ++
	cRAguar += Subs(cAguardo,nNx,1)
	If nNu == 6
		cRAguar += "*"
		nNu := 0
	EndIf
Next nNx

dbSelectArea( "REL" )
dbSetOrder(10)

dbGoTop()

cFil := If(xFilial("REL") == Space(FWGETTAMFILIAL),Space(FWGETTAMFILIAL),cFilDe)
REL->( dbSeek(cFil + cProNum , .T.) )
cInicio  := "REL->REL_FILIAL + REL->REL_PRONUM"
cFim     := cFilAte + cProNum

SetRegua(RecCount())

posicione("SM0",1,SM0->M0_CODIGO+REL->REL_FILIAL,"M0_NOME")                                                       
wCabec1 := STR0016 +  REL->REL_FILIAL + " / " + STR0017 +  SM0->M0_NOME                     
If Len(REL->REL_FILIAL) > 2
	wCabec3 := OemToAnsi ( SubStr(STR0007, 1, 6) + Space(3) + SubStr(STR0007, 7, Len(STR0007)) )	//"FILIAL   TIPO PLEITO           DESCRICAO PLEITO                       PROCEDENTE        IMPROCEDENTE        AGUARD.DECISAO      TOTAL PLEITOS"
Else
	wCabec3 := OemToAnsi (STR0007)	//"FILIAL   TIPO PLEITO           DESCRICAO PLEITO                       PROCEDENTE        IMPROCEDENTE        AGUARD.DECISAO      TOTAL PLEITOS"
EndIf
	//           999999               123456789012345678901234567890            9999               9999                 9999                99999
While REL->( !EOF() ) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Movimenta Regua de Processamento                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncRegua()

	If lEnd
		@Prow()+1,0 PSAY cCancel
		Exit
    Endif
 
	IF !Empty(cDet) .And. cTpPlt # REL->REL_TPPLT
		cDet	+=	right("    " +lTrim(Str(nRProc ,4)),4)	+	Space(15)	//	Imprime nro. de pleitos procedentes
		cDet	+=	right("    " +lTrim(Str(nRImpr ,4)),4)	+	Space(17)	//	Imprime nro. de pleitos improcedentes
		cDet	+=	right("    " +lTrim(Str(nRAguar,4)),4)	+	Space(16)	//	Imprime nro. de pleitos aguardando decisao
		cDet	+=	right("     "+lTrim(Str((nRProc+nRImpr+nRAguar),5)),5)	//	Imprime nro. totoal de pleitos deste tipo

		IMPR(cDet,"C")
		If LI >= 58 		//Salta Pagina
			Impr(" ","P")	//
	    EndIf	
	    cDet	:=	""     
	    nRProc 	:=	0                             
	    nRImpr	:=	0
	    nRAguar	:=	0
	EndIF

	cProNum	:=	REL->REL_PRONUM                                             
	cTpPlt	:= REL->REL_TPPLT   
	cResult	:= REL->REL_RESULT

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste Parametrizacao da Selecao pelo SX1                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If 	(cPronum < cProcDe) .Or. (cPronum > cProcAte) .Or. ;
		(!Empty(REL->REL_CC)	  .And.	(REL->REL_CC < cCcDe)) 	 .Or. ;
		(!Empty(REL->REL_CC)	  .And. (REL->REL_CC > cCcAte)) .Or. ;
		(!Empty(RE0->RE0_DTPROC) .And. (RE0->RE0_DTPROC < dDataDe )) .Or. ;
		(!Empty(RE0->RE0_DTPROC) .And. (RE0->RE0_DTPROC > dDataAte)) .Or. ;
		(cTpPlt < cTpPltDe) .Or. (cTpPlt > cTpPltAte) .Or.;
		(REL->REL_FILIAL < cFilDe .Or. REL->REL_FILIAL > cFilAte)
		REL->( dbSkip()	)
		Loop
	EndIf 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste controle de acessos e filiais validas               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(Alltrim(REL->REL_FILIAL) $ fValidFil()) 
		REL->( dbSkip() )
		Loop
	EndIf
        
	IF Empty(cDet)
	    cDet 	:= space(02) + REL->REL_FILIAL + Space(10) + cTpPlt + space(01) //Filial    
		cPleito	:= fDesc("RE5","REL "+cTpPlt,"RE5_DESCR")    
	    cDet 	+= cPleito + space(12)					//Descricao do Tipo do Pleito
	EndIF
	
	IF cFil <> REL->REL_FILIAL
   		Impr(" ","P")
   		cFil := REL->REL_FILIAL
	Endif
    
	IF AllTrim(cResult) $ AllTrim(cRProc)
		nRProc ++
	EndIF
	IF AllTrim(cResult) $ AllTrim(cRImpr)
		nRIMpr ++
	EndIF
	IF AllTrim(cResult) $ AllTrim(cRAguar) .Or. ( Empty(AllTrim(cResult)) .and. !empty(cTpPlt) )
		nRAguar ++
	EndIF

	REL->( dbSkip() )
EndDo

IF !Empty(cDet) .And. cTpPlt # REL->REL_TPPLT
	cDet	+=	right("    " +lTrim(Str(nRProc ,4)),4)	+	Space(15)	//	Imprime nro. de pleitos procedentes
	cDet	+=	right("    " +lTrim(Str(nRImpr ,4)),4)	+	Space(17)	//	Imprime nro. de pleitos improcedentes
	cDet	+=	right("    " +lTrim(Str(nRAguar,4)),4)	+	Space(16)	//	Imprime nro. de pleitos aguardando decisao
	cDet	+=	right("     "+lTrim(Str((nRProc+nRImpr+nRAguar),5)),5)	//	Imprime nro. totoal de pleitos deste tipo

	IMPR(cDet,"C")
	If LI >= 58 		//Salta Pagina
		Impr(" ","P")	//
    EndIf	
    cDet	:=	""     
    nRProc 	:=	0                             
    nRImpr	:=	0
    nRAguar	:=	0
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Termino do relatorio                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Set Device To Screen
dbSelectArea("REL")
dbSetOrder(1)
dbgotop()

If aReturn[5] == 1
	Set Printer To
	dbCommit()
	OurSpool(WnRel)
Endif
MS_FLUSH()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Aptr40Perguntas	³ Autor ³ Tania Broneri			³ Data ³06/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria Perguntas para APTR040.  	 	        					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Aptr40Perguntas()

Private mv_par01 := ""
Private mv_par02 := ""
Private mv_par03 := ""
Private mv_par04 := ""
Private mv_par05 := ""
Private mv_par06 := ""
Private mv_par07 := ""
Private mv_par08 := ""
Private mv_par09 := ""
Private mv_par10 := ""
Private mv_par11 := ""
Private mv_par12 := ""
Private mv_par13 := ""

Private lAbortPrint := .F.  

Private cCadastro := OemtoAnsi(STR0006)		//"Este programa emite relatorio de Pleitos por Resultado."
Pergunte("APTR40",.F.)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³R3fResults³ Autor ³ Tania Bronzeri   		³ Data ³11/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Selecionar Resultados de Pleitos na RE5                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ R3fResults()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function R3fResults( l1Elem , cPreSelect )

Local aNewSelect		:= {}
Local aPreSelect		:= {}
Local cFilRE5RST		:= xFilial("RE5")+"RSP"
Local cTitulo			:= ""
Local MvParDef			:= ""
Local MvRetor			:= ""
Local MvParam			:= ""
Local lRet				:= .T.
Local nFor				:= 0
Local nAuxFor			:= 1
Local MvPar     		:= NIL                                                     
Static __afResults__


DEFAULT cPreSelect		:= ""
DEFAULT l1Elem			:= .F.

Begin Sequence

	CursorWait()
		For nFor := 1 To Len( cPreSelect ) Step 6
			aAdd( aPreSelect , SubStr( cPreSelect , nFor , 6 ) )
		Next nFor
		
		cAlias 	:= Alias() 					
		MvPar	:= &(Alltrim(ReadVar()))	
		mvRet	:= Alltrim(ReadVar())		
		
		If !( l1Elem )
			For nFor := 1 TO Len(alltrim(MvPar))
				Mvparam += Subs(MvPar,nAuxFor,6)
				MvParam += Replicate("*",6)
				nAuxFor := (nFor * 6) + 1
			Next
		Endif
		mvPar 	:= MvParam
		
		IF Empty( __afResults__ )
			__afResults__	:= BldafResults( cFilRE5RST )
		EndIF
	CursorArrow()
	
	IF !( lRet := !Empty( __afResults__ ) )
		Aviso( STR0008, STR0009, { "OK" } )		// "Atencao!"###"Nao ha Tipos de Resultados de Pleitos Validos cadastrados. Verifique cadastramento, e tente novamente."
		Break
	EndIF	
    
	CursorWait()
		For nFor := 1 To Len( __afResults__ )
			IF ( aScan( aPreSelect , SubStr( __afResults__[ nFor ] , 1 , 6 ) ) == 0.00 )
				MvParDef+=Left(__afResults__[ nFor ],6)
				aAdd( aNewSelect , __afResults__[ nFor ] )
			EndIF
		Next nFor
	CursorArrow()
	
	IF f_Opcoes(@MvPar,cTitulo,aNewSelect,MvParDef,12,49,l1Elem,6,5)
		CursorWait()
			For nFor := 1 To Len( mVpar ) Step 6
				IF ( SubStr( mVpar , nFor , 6 ) # "******" )
					mvRetor += SubStr( mVpar , nFor , 6 )
				Endif
			Next nFor
			&MvRet := Alltrim(Mvretor)
		CursorArrow()	
	EndIF

End Sequence

dbSelectArea(cAlias)

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fBuscaFil ºAutor  ³Microsiga           º Data ³  02/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca descricao da empresa/filial no SIGAMAT.              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fBuscaFil(cEmp,cFil,cNomEmpFil)

Local aArea		:= 	GetArea()
Local aAreaSM0	:=	SM0->(GetArea())
Local lRet		:= .F.

DEFAULT	cEmp	:= cEmpAnt
DEFAULT cFil	:= cFilAnt

cNomEmpFil	:= ""

dbSelectArea("SM0")
dbSetOrder(1)

If dbSeek(cEmp + cFil)
	lRet		:= .T.
	cNomEmpFil	:= Alltrim(SM0->M0_NOME) + " / " + Alltrim(SM0->M0_FILIAL)
EndIf	
           
RestArea(aAreaSM0)
RestArea(aArea)

Return lRet



