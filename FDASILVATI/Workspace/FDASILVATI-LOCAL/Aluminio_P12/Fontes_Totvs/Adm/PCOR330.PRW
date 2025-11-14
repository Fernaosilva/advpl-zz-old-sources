#INCLUDE "PCOR330.ch"
#INCLUDE "PROTHEUS.CH"

#define ANTES_LACO   	1
#define COND_LACO 		2
#define PROC_LACO 		3
#define DEPOIS_LACO 	4
#define PROC_FILTRO 	5
#define PROC_CARGO		6
#define BLOCK_FILTRO 	7

#define LIM_PERG 11
#define QUEB_INDEX 01
#define QUEB_LACO 02
#define QUEB_SEEK 03
#define QUEB_COND 04
#define QUEB_TITSUB 05
#define QUEB_FILTRO 06
#define COL_TIT 01
#define COL_IMPR 02
#define COL_TAM 03
#define COL_ORDEM 04
#define COL_ALIGN 05
#define COL_TRUNCA 06

/*/
_F_U_N_C_ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFUNCAO    ณ PCOR330  ณ AUTOR ณ Paulo Carnelossi      ณ DATA ณ 28/03/2005 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDESCRICAO ณ Programa de impressao dos movimentos (tabela AKD) de acordo  ณฑฑ
ฑฑณ          ณ com cubo gerencial solicitado.                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ USO      ณ SIGAPCO                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ_DOCUMEN_ ณ PCOR330                                                      ณฑฑ
ฑฑณ_DESCRI_  ณ Programa de impressao dos movimentos mod SIGAPCO.            ณฑฑ
ฑฑณ_FUNC_    ณ Esta funcao devera ser utilizada com a sua chamada normal a  ณฑฑ
ฑฑณ          ณ partir do Menu do sistema.                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PCOR330(aPerg) 
Default aPerg	:=	{}

AjustaSx1("PCR330")
 
If FindFunction("TRepInUse") .And. TRepInUse()
	If Len(aPerg) == 0
		Pergunte("PCR330",.F.)
   	oReport		:= PCOR330Def( "PCR330")
	Else
		aEval(aPerg, {|x, y| &("MV_PAR"+StrZero(y,2)) := x})
   	oReport		:= PCOR330Def( "PCR330" )
	EndIf
	oReport:PrintDialog()
Else
	dbSelectArea("SX1")
	dbSetOrder(1)
	If MsSeek("PCR33009") .And. SX1->X1_GSC != "G"
		Reclock("SX1", .F.)
		SX1->X1_GSC 	:= "G"
		MsUnlock()
	EndIf
	PCOR330R3(aPerg)  
Endif

Static Function PCOR330Def( cPerg )
Local oReport
Local cAliasQry		:= GetNextAlias()
Local oMovOrdem

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriacao do componente de impressao                                      ณ
//ณ                                                                        ณ
//ณTReport():New                                                           ณ
//ณExpC1 : Nome do relatorio                                               ณ
//ณExpC2 : Titulo                                                          ณ
//ณExpC3 : Pergunte                                                        ณ
//ณExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ณ
//ณExpC5 : Descricao                                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

// "Relacao de Movimentos" ### "Este relatorio ira imprimir a Rela็ใo de Movimentos de acordo com os parโmetros solicitados pelo usuแrio. Para mais informa็๕es sobre este relatorio consulte o Help do Programa ( F1 )."
oReport := TReport():New( "PCOR330", STR0001, cPerg, { |oReport| PCOR330Prt( oReport, cAliasQry) },STR0022) // "Este relatorio ira imprimir a Rela็ใo de Movimentos de acordo com os parโmetros solicitados pelo usuแrio. Para mais informa็๕es sobre este relatorio consulte o Help do Programa ( F1 )."
oReport:SetLandscape()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define a  secao do relatorio                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oMovOrdem := TRSection():New( oReport, STR0021  , { cAliasQry, "AKD","AK1","AK5","AK6","AKF","AL2","CTT","CTD","CTH"} , /*aOrdem*/)//"Movimentos"

TRCell():New( oMovOrdem, "AKD_CO"    	, "AKD",/*STR0008*/	, /*Picture*/, /*Tamanho*/, /*lPixel*/, /*{ || (cAliasQry)->AKD_CO }*/		) 	// Conta Orcamentaria
TRCell():New( oMovOrdem, "AK5_DESCRI"	, "AK5",        		, /*Picture*/,/*Tamanho*/	, /*lPixel*/, /*{ || (cAliasQry)->AK5_DESCRI }*/		) 	
TRCell():New( oMovOrdem, "AKD_DATA"  	, "AKD",/*STR0011*/	, /*Picture*/, 				, /*lPixel*/, 	)	// Dt.Movim.
TRCell():New( oMovOrdem, "AKD_CLASSE"	, "AKD",/*STR0012*/	, /*Picture*/, /*Tamanho*/, /*lPixel*/, 	) 	// Classe
//TRCell():New( oMovOrdem, "AK6_DESCRI"	, "AK6",        		, /*Picture*/,/*Tamanho*/	, /*lPixel*/, /*{ || (cAliasQry)->AK6_DESCRI }*/) 	
TRCell():New( oMovOrdem, "AKD_OPER"  	, "AKD",/*STR0013*/	, /*Picture*/, /*Tamanho*/, /*lPixel*/, 		) 	// Operacao
//TRCell():New( oMovOrdem, "AKF_DESCRI"	, "AKF",        		, /*Picture*/,/*Tamanho*/	, /*lPixel*/, /*{ || (cAliasQry)->AKF_DESCRI }*/) 	
TRCell():New( oMovOrdem, "AKD_HIST"  	, "AKD",/*STR0014*/	, /*Picture*/, /*Tamanho*/, /*lPixel*/, 			)	// Historico
TRCell():New( oMovOrdem, "AKD_PROCES"	, "AKD",/* STR0015*/	, /*Picture*/, 				, /*lPixel*/,			)	// Processo
TRCell():New( oMovOrdem, "DEBITO"		, 		 , STR0016	, "@E 999,999,999.99"/*Picture*/, TamSX3('AKD_VALOR1')[1], /*lPixel*/, {||IIf((cAliasQry)->AKD_TIPO=="2",(cAliasQry)->AKD_VALOR1,0)}/*CodeBlock*/ )	// Debito 
TRCell():New( oMovOrdem, "CREDITO"		,      , STR0017, "@E 999,999,999.99"/*Picture*/,   TamSX3('AKD_VALOR1')[1], /*lPixel*/, {||IIf((cAliasQry)->AKD_TIPO=="1",(cAliasQry)->AKD_VALOR1,0)}/*CodeBlock*/ )	// Credito

oReport:SetTotalInLine(.F.)

Return oReport

Static Function PCOR330Prt(oReport,cAliasQry)
Local oBreaks	:=	{}
Local aBreaks	:=	{}
Local aCubeStru	:=	{}
Local aCubeAux	:=	{}
Local oSection	:=	oReport:Section(1)
Local cOrder	:=	""
Local nZ		:= 0
Local nPosCfg	:= 0
Local oFunc1,oFunc2     
Local cQuery := ""
Local cQuery1:= ""
Local cDesc  := "" 
Local nQt    := 5    
Local aControle := {} 

Static nQtdEntid := CtbQtdEntd()                                     


Private cDesSubTot:= ""

DbSelectArea('AKW')
DbSetOrder(1)
If !DbSeek(xFilial()+mv_par09)
	MsgStop(STR0018)
	Return .F.
Endif	

While !Eof() .And. AKW_COD == mv_par09
	aadd(aBreaks,)
	aBreaks[Len(aBreaks)]	:=	{(MontaBlock("{|| "+ALLTRIM(StrTran(AKW->AKW_CONCCH,"AKD->",""))+"}")),;
			STR0020 + "<"+Alltrim(AKW->AKW_DESCRI)+"> ",AKW->AKW_CHAVER}
	cOrder	:=	AllTrim(AKW->AKW_CONCCH)
	DbSkip()
Enddo  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta descricao e query para atender 				ณ
//ณa abertura de (n) entidades                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nQtdEntid == Nil
   nQtdEntid := If(FindFunction("CtbQtdEntd"), CtbQtdEntd(), 4)
Else               
   aArea := GetArea()
   If nQtdEntid > 4
      While nQt <= nQtdEntid
          DbSelectArea('CT0')
          DbSetOrder(1)
          DbSeek(xFilial()+STRZERO(nQt,2))
          cDesc += ", "+CT0_CPODSC   
          If AScan(aControle,CT0_ALIAS) == 0
             AADD(aControle, CT0_ALIAS)
	         cQuery1 += " LEFT OUTER JOIN "  
	         cQuery1 += RetSqlName(CT0_ALIAS)+" "+CT0_ALIAS
	         DbSelectArea('SX3')
	         DbSetOrder(1)
	         DbSeek(CT0->CT0_ALIAS+"01")          
	         cQuery1 += " ON "+CT0->CT0_ALIAS+"." + X3_CAMPO +" = '"+xFilial(CT0->CT0_ALIAS)+"' "   
	         cQuery1 += " AND "+CT0->CT0_ALIAS+"." + CT0->CT0_CPOCHV +" = AKD.AKD_ENT"+STRZERO(nQt,2) 
	         cQuery1 += " AND "+CT0->CT0_ALIAS+".D_E_L_E_T_ = ' ' "
          Endif
          nQt += 1
          CT0->(DbSkip())
      Enddo
   Endif       
   RestArea(aArea)          
Endif        

If AKD->(FieldPos("AKD_UNIORC")) > 0

	cDesc	+= ", AMF_DESCRI"

	cQuery1 += " LEFT OUTER JOIN "
	cQuery1 += RetSqlName("AMF")+" AMF ON "
	cQuery1 += " AMF_FILIAL = '"+xFilial("AMF")+"' "
	cQuery1 += " AND AMF_CODIGO = AKD.AKD_UNIORC "
	cQuery1 += " AND AMF.D_E_L_E_T_ = ' ' "
Endif

cDesc	:= '%' + cDesc + '%'
cQuery1	:= '%' + cQuery1 + '%'

// Monta array com a estrutura dos cubos
aCubeStru := Pco_ChvCube()
                                        
// Monta array com a estrutura do cubo selecionado nos parametros
nPosCfg		:= aScan(aCubeStru, {|x| Alltrim(x[1]) == Alltrim(mv_par09) } )  //procura o cubo
aCubeAux	:= aCubeStru[nPosCfg, 2]

For nZ:=Len(aBreaks) To 1 STEP -1
	AAdd(oBreaks, TRBreak():New( oSection,	aBreaks[nZ,1] ))	
	oBreaks[Len(oBreaks)]:SetTitle( MontaBlock("{ ||'"+ aBreaks[nZ,2]+ "' + '<' + cDesSubTot + '>' }") )
	oBreaks[Len(oBreaks)]:OnBreak( MontaBlock("{ |x| cDesSubTot := AllTrim(SubStr( x, "+Str(aCubeAux[nZ,3])+", "+Str(aCubeAux[nZ,4])+")) }") )
	TRFunction():New( oSection:Cell("DEBITO"  ), , "SUM", oBreaks[Len(oBreaks)], STR0020+STR0016/*cTitle*/ ,/*cPicture*/,/*uFormula*/, .F. , (nZ ==1) )
	TRFunction():New( oSection:Cell("CREDITO" ), , "SUM", oBreaks[Len(oBreaks)], STR0020+STR0017/*cTitle*/ ,/*cPicture*/,/*uFormula*/, .F. , (nZ ==1))
Next
MakeSqlExp( oReport:uParam )                                

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta expressao de filtro da query com os parametros informados                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//cOrder	:=	'%'+SqlOrder(StrTran(cOrder,"AKD->",""))+'%'
cOrder  := StrTran(cOrder,"AKD->","")  //primeiro tiro o ALIAS
cOrder  := StrTran(cOrder,"+",",")     //depois mudo o operador soma (concatenar) para virgula
cOrder	:=	"%"+cOrder+"%"
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta Query do relatorio para a secao 1                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSection:BeginQuery()

If nQtdEntid <= 4
	BeginSql Alias cAliasQry
	
		SELECT
			AKD.*, AK5_DESCRI, AK6_DESCRI, AKF_DESCRI, AMF_DESCRI %exp:cDesc%
		FROM 
			%table:AKD% AKD 
	
				LEFT OUTER JOIN %table:AK1% AK1
				ON 	AK1.AK1_FILIAL = %xfilial:AK1%
					AND AK1_CODIGO = AKD_CODPLA
					AND AK1.%notDel%
	
				LEFT OUTER JOIN %table:AK5% AK5
				ON 	AK5.AK5_FILIAL = %xfilial:AK5%
					AND AK5_CODIGO = AKD_CO
					AND AK5.%notDel%
	
				LEFT OUTER JOIN %table:AK6% AK6
				ON	AK6.AK6_FILIAL = %xfilial:AK6%
					AND AK6_CODIGO = AKD_CLASSE
					AND AK6.%notDel%
	
				LEFT OUTER JOIN %table:AKF% AKF
				ON  AKF.AKF_FILIAL = %xfilial:AKF%
					AND AKF_CODIGO = AKD_OPER
					AND AKF.%notDel%
	
				LEFT OUTER JOIN %table:AL2% AL2
				ON 	AL2.AL2_FILIAL = %xfilial:AL2%
					AND AL2_TPSALD = AKD_TPSALD
					AND AL2.%notDel%
	
				LEFT OUTER JOIN %table:CTT% CTT
				ON  CTT.CTT_FILIAL = %xfilial:CTT%
					AND CTT_CUSTO  = AKD_CC
					AND CTT.%notDel%
	
				LEFT OUTER JOIN %table:CTD% CTD
				ON  CTD.CTD_FILIAL = %xfilial:CTD%
					AND CTD_ITEM  = AKD_ITCTB
					AND CTD.%notDel%
	
				LEFT OUTER JOIN %table:CTH% CTH
				ON  CTH.CTH_FILIAL = %xfilial:CTH%
					AND CTH_CLASSE  = AKD_CLVLR
					AND CTH.%notDel%        
					
				%exp:cQuery1%	
				
		WHERE
			AKD.AKD_FILIAL = %xfilial:AKD%
			AND AKD.AKD_DATA		BETWEEN %Exp:DtoS(mv_par01)% AND %Exp:DtoS(mv_par02)%
			AND AKD.AKD_CO			BETWEEN %Exp:mv_par03%  AND %Exp:mv_par04%
			AND AKD.AKD_CLASSE		BETWEEN %Exp:mv_par05% 	AND %Exp:mv_par06%
			AND AKD.AKD_OPER		BETWEEN %Exp:mv_par07%	AND %Exp:mv_par08%
			AND AKD.AKD_PROCES		BETWEEN %Exp:mv_par10%	AND %Exp:mv_par11%
			AND AKD.AKD_STATUS	!= '3'
			AND AKD.%notDel%
	
		ORDER BY %exp:cOrder%
	
	EndSql
Else
                        
	BeginSql Alias cAliasQry
	
		SELECT
			AKD.*, AK5_DESCRI, AK6_DESCRI, AKF_DESCRI
		FROM 
			%table:AKD% AKD 
	
				LEFT OUTER JOIN %table:AK1% AK1
				ON 	AK1.AK1_FILIAL = %xfilial:AK1%
					AND AK1_CODIGO = AKD_CODPLA
					AND AK1.%notDel%
	
				LEFT OUTER JOIN %table:AK5% AK5
				ON 	AK5.AK5_FILIAL = %xfilial:AK5%
					AND AK5_CODIGO = AKD_CO
					AND AK5.%notDel%
	
				LEFT OUTER JOIN %table:AK6% AK6
				ON	AK6.AK6_FILIAL = %xfilial:AK6%
					AND AK6_CODIGO = AKD_CLASSE
					AND AK6.%notDel%
	
				LEFT OUTER JOIN %table:AKF% AKF
				ON  AKF.AKF_FILIAL = %xfilial:AKF%
					AND AKF_CODIGO = AKD_OPER
					AND AKF.%notDel%
	
				LEFT OUTER JOIN %table:AL2% AL2
				ON 	AL2.AL2_FILIAL = %xfilial:AL2%
					AND AL2_TPSALD = AKD_TPSALD
					AND AL2.%notDel%
	
				LEFT OUTER JOIN %table:CTT% CTT
				ON  CTT.CTT_FILIAL = %xfilial:CTT%
					AND CTT_CUSTO  = AKD_CC
					AND CTT.%notDel%
	
				LEFT OUTER JOIN %table:CTD% CTD
				ON  CTD.CTD_FILIAL = %xfilial:CTD%
					AND CTD_ITEM  = AKD_ITCTB
					AND CTD.%notDel%
	
				LEFT OUTER JOIN %table:CTH% CTH
				ON  CTH.CTH_FILIAL = %xfilial:CTH%
					AND CTH_CLASSE  = AKD_CLVLR
					AND CTH.%notDel%
		WHERE
			AKD.AKD_FILIAL = %xfilial:AKD%
			AND AKD.AKD_DATA		BETWEEN %Exp:DtoS(mv_par01)% AND %Exp:DtoS(mv_par02)%
			AND AKD.AKD_CO			BETWEEN %Exp:mv_par03%  AND %Exp:mv_par04%
			AND AKD.AKD_CLASSE		BETWEEN %Exp:mv_par05% 	AND %Exp:mv_par06%
			AND AKD.AKD_OPER		BETWEEN %Exp:mv_par07%	AND %Exp:mv_par08%
			AND AKD.AKD_PROCES		BETWEEN %Exp:mv_par10%	AND %Exp:mv_par11%
			AND AKD.AKD_STATUS	!= '3'
			AND AKD.%notDel%
	
		ORDER BY %exp:cOrder%
	
	EndSql
EndIf
	                   
oSection:EndQuery()

oSection:SetHeaderPage()			// Configura cabecalho para impressao no inicio de cada pagina

oReport:SetMeter( AKD->( RecCount() ) )

oReport:Section(1):Print()

Return



Function PCOR330R3(aPerg)
Local aArea		:= GetArea()
Local lOk		:= .F.
Private nLin	:= 200
Private cTitulo := STR0001 //"Relacao dos Movimentos - Cubo Gerencial"
Default aPerg := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica as Perguntas Seleciondas                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If Len(aPerg) == 0
	oPrint := PcoPrtIni(cTitulo,.T.,2,,@lOk,"PCR330") 
Else
	aEval(aPerg, {|x, y| &("MV_PAR"+StrZero(y,2)) := x})
	oPrint := PcoPrtIni(cTitulo,.T.,2,,@lOk,"") 
EndIf

If lOk
	dbSelectArea("AL1")
	dbSetOrder(1)
	lOk := dbSeek(xFilial("AL1")+MV_PAR09)
	
	If !lOk
		MsgStop(STR0018)	// Informe um cubo gerencial existente para proseguir!
	EndIf	
	
	If lOk 
		RptStatus( {|lEnd| PCOR330Imp(@lEnd,oPrint)})
	EndIf
EndIf
PcoPrtEnd(oPrint)

RestArea(aArea)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณPCOR330Impณ Autor ณ Paulo Carnelossi      ณ Data ณ09/03/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณFuncao de impressao dos movimentos (tabela AKD).            ณฑฑ
ฑฑณ          ณDefinicao do array com as quebras e com as colunas          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณPCOR330Imp(lEnd)                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ lEnd - Variavel para cancelamento da impressao pelo usuarioณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PCOR330Imp(lEnd,oPrint)
Local nX, lAlinDir := .T.
Local bProcto, bExecNotFilter, nCondRel
Local cArqInd, cKey, cCondicao, nIndOrd

Private aColPos := {}
Private aQuebra, aColuna
Private aCondRel
Private aTitQueb
Private aValQueb, aImprTot

//parametros do relatorio
//PCR330  ฆ01      ฆPeriodo de ?
//PCR330  ฆ02      ฆPeriodo ate ?
//PCR330  ฆ03      ฆC.O. de ?
//PCR330  ฆ04      ฆC.O. ate ?
//PCR330  ฆ05      ฆClasse de ?
//PCR330  ฆ06      ฆClasse ate ?
//PCR330  ฆ07      ฆOperacao de ?
//PCR330  ฆ08      ฆOperacao ate ?
//PCR330  ฆ09      ฆCubo Gerencial?
//PCR330  ฆ10      ฆProcesso de ?
//PCR330  ฆ11      ฆProcesso Ate ?

//acerta mv_par para nao dar conflito com base de dados
//porem sx1 deve ser acertado caso cliente modifique os tamanhos padroes
mv_par03 := PadR(mv_par03, Len(AKD->AKD_CO))
mv_par04 := PadR(mv_par04, Len(AKD->AKD_CO))
mv_par05 := PadR(mv_par05, Len(AKD->AKD_CLASSE))
mv_par06 := PadR(mv_par06, Len(AKD->AKD_CLASSE))
mv_par07 := PadR(mv_par07, Len(AKD->AKD_OPER))
mv_par08 := PadR(mv_par08, Len(AKD->AKD_OPER))
mv_par09 := PadR(mv_par09, Len(AL1->AL1_CONFIG))
mv_par10 := PadR(mv_par10, Len(AKD->AKD_PROCES))
mv_par11 := PadR(mv_par11, Len(AKD->AKD_PROCES))

//acerta titulo principal do relatorio
cTitCab := cTitulo
cTitCab += STR0009+DtoC(mv_par01)+STR0010+DtoC(mv_par02) //" - Periodo de: "###" a "
cTitCab += STR0002+mv_par09+" - " //"   - Cubo Gerencial: "
cTitCab += Alltrim(Posicione("AL1", 1, xFilial("AL1")+mv_par09,"AL1_DESCRI"))

//IndRegua para ordem ser igual a do cubo
dbSelectArea("AKD")
dbSetOrder(1)
cArqInd := CriaTrab(NIL,.F.)

cKey := Alltrim(AL1->AL1_CHAVER)//"AKD->AKD_FILIAL+"+
cKey := StrTran(cKey, "AKD->", "")

cCondicao := 'AKD_FILIAL == "'+xFilial("AKD")+'" .And.'

cCondicao += R330MontaFiltro()

/*
If !Empty(aReturn[7])  //qdo tiver filtro padrao
	cCondicao += ".And. "+Alltrim(aReturn[7])
EndIf
*/

IndRegua("AKD",cArqInd,cKey,,cCondicao) //"Selecionando Registros ..."
nIndOrd := RetIndex("AKD")

#IFNDEF TOP 
	dbSetIndex( cArqInd + OrdBagExt() )
#ENDIF 	

dbSetOrder(nIndOrd+1)
dbGotop()

If AKD->(Eof())
    Help(" ",1,"NOMOVIM")
    Return
Endif

//DEFINICAO DAS QUEBRAS DO RELATORIO
aQuebra := R330Quebras()

//DEFINICAO DAS COLUNAS DO RELATORIO

//1o. Elemento - Titulo da Coluna
//2o. Elemento - CodeBlock para impressao da linha detalhe
//3o. Elemento - Tamanho da Coluna (impressao grafica)
//4o. Elemento - Array com posicao da coluna de acordo ordem do relatorio
//5o. Elemento - Array com posicao da coluna de acordo ordem do relatorio
aColuna := {;
				{STR0008, ; //"Conta Orcamentaria"
					{||AKD->AKD_CO+"-"+PadR(Posicione("AK5", 1, xFilial("AK5")+AKD->AKD_CO, "AK5_DESCRI"), 40) },;
						550, ;
							{1}, !lAlinDir, .T. },;
				{STR0011,; //"Dt.Movim."
					{||DTOC(AKD->AKD_DATA)},;
						180, ;
							{2}, !lAlinDir, .F. },;
				{STR0012,; //"Classe"
					{||AKD->AKD_CLASSE+"-"+PadR(Posicione("AK6", 1, xFilial("AK6")+AKD->AKD_CLASSE,"AK6_DESCRI"),30)},;
						500, ;
							{3}, !lAlinDir, .T. },;
				{STR0013,; //"Operacao"
					{||AKD->AKD_OPER+"-"+PadR(Posicione("AKF", 1, xFilial("AKF")+AKD->AKD_OPER,"AKF_DESCRI"),30)},;
						500, ;
							{4}, !lAlinDir, .T. },;
				{STR0014,; //"Historico"
					{||PadR(AKD->AKD_HIST, 25)},;
						700, ;
							{5}, !lAlinDir, .T. },;
				{STR0015,; //"Processo"
					{||AKD->AKD_PROCES},;
						180, ;
							{6}, !lAlinDir, .F. },;  							
				{STR0016,; //"Debito"
					{||If(AKD->AKD_TIPO=="2", Transform(AKD->AKD_VALOR1, "@E 999,999,999.99"), "")},;
						300, ;
							{7}, lAlinDir, .F. },;  							
				{STR0017,; //"Credito"
					{||If(AKD->AKD_TIPO=="1", Transform(AKD->AKD_VALOR1, "@E 999,999,999.99"), "")},;
						300, ;
							{8}, lAlinDir, .F. };
			}

ASORT(aColuna,,, { |x, y| x[COL_ORDEM][1] < y[COL_ORDEM][1] })

//bloco de codigo para impressao do detalhe do relatorio
//nao pode esquecer dbskip -- senao sistema entra em loop 
bProcto := {|nNivel|If(nNivel==Len(aCondRel),; // If
								(R330ImpDet(aColuna, cTitCab, nNivel),;
								aValQueb[nNivel][1] += If(AKD->AKD_TIPO=="2", AKD->AKD_VALOR1, 0),;
								aValQueb[nNivel][2] += If(AKD->AKD_TIPO=="1", AKD->AKD_VALOR1, 0),;
								aValQueb[nNivel][3] := Eval(aQuebra[1,nNivel]),;
								AKD->(dbSkip())),;	//Else
					 			Iif(nNivel>1,aValQueb[nNivel][3] := Eval(aQuebra[1,nNivel]),Nil))}
					 
//bloco de codigo para execucao quando filtro nao satisfaz a condicao
//tradicionalmente e colocado if <condicao> -- dbskip -- loop -- endif
//funciona da mesma forma - nao pode esquecer dbskip -- senao sistema entra em loop 
bExecNotFilter :=  {|nNivel| AKD->(dbSkip())}

//array que contera as quebras e blocos de codigos a ser executado em cada nivel
//para ser utilizado na funcao DetalheRel()
aCondRel := {}

For nX := 1 TO Len(aQuebra[1])
	aAuxCond := {,,,,,,}
	//demais niveis monta a chave e a condicao do laco de cada nivel
	aAuxCond[ANTES_LACO] := R330Chave(aQuebra, nX)
	aAuxCond[COND_LACO] := R330CondLaco(aQuebra, nX)
	aAuxCond[PROC_LACO] := bProcto
	aAuxCond[DEPOIS_LACO] := {|nNivel|R330ImpSubTot(aQuebra[2][nNivel], nNivel, aValQueb[nNivel], aColuna)}
	aAuxCond[PROC_FILTRO] := {||.T.}
	aAuxCond[PROC_CARGO] := ""
	aAuxCond[BLOCK_FILTRO] := bExecNotFilter
	aAdd(aCondRel, aClone(aAuxCond))
Next
//imprime o cabecalho
R330Cab(aColuna, aColPos, cTitCab)

aValQueb := {} 	
For nX := 1 TO Len(aQuebra[1])
	aAdd(aValQueb, aClone({0,0,""}))
Next

//imprime o relatorio  -- passado array aCondicao - nNivel Inicio - ALIAS
DetalheRel(aCondRel, 1, "AKD")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR330ImpDet  บAutor  ณPaulo Carnelossi  บ Data ณ  15/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpressao da linha detalhe do relatorio                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R330ImpDet(aColuna, cTitCab, nNivel)
Local nX

If PcoPrtLim(nLin)
	nLin := 200
	R330Cab(aColuna, aColPos, cTitCab)
EndIf

//impressao do detalhe
For nX := 1 TO Len(aColuna)
	R330LinImpr(nX, aColuna)
Next	

nLin+=60

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณR330LinImpr  บAutor  ณPaulo Carnelossi  บ Data ณ 15/03/05   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณImprime conteudo do array aColuna na posicao nCol           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R330LinImpr(nCol, aColuna)
Local lTrunca   := aColuna[nCol][COL_TRUNCA]
Local nFonte 	:= 2
Local nTamImpr 	:= PcoPrtTam(nCol)
Local cImpr 	:= ""
cImpr 			:= Alltrim(Eval(aColuna[nCol][COL_IMPR]))

If lTrunca
	While nTamImpr < PcoPrtSize(cImpr,nFonte)+70 //observe q 70 eh em pixel
		cImpr := Subs(cImpr, 1, Len(cImpr)-3)  //vai decrementando 3 caracteres
	End
EndIf	

PcoPrtCell(PcoPrtPos(nCol),nLin,nTamImpr,60,cImpr,oPrint,1,nFonte,/*RgbColor*/,"",aColuna[nCol][COL_ALIGN])

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR330Cab   บAutor  ณPaulo Carnelossi    บ Data ณ  15/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime Cabecalho de acordo com array aColuna que contem as บฑฑ
ฑฑบ          ณdefinicoes das colunas a serem impressas                    บฑฑ
ฑฑบ          ณe array aColPos que contem as posicoes das colunas          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R330Cab(aColuna, aColPos, cTitCab)
Local nColIni := 20
Local nX

PcoPrtCab(oPrint)

//se receber vazio popula de acordo com array acoluna
If Empty(aColPos)
	For nX := 1 TO Len(aColuna)
		aAdd(aColPos, nColIni)
		nColIni += aColuna[nX][COL_TAM]
	Next
EndIf

If cTitCab != NIL
	PcoPrtCol({20, 1000})
	PcoPrtCell(PcoPrtPos(2),nLin,,60,cTitCab,oPrint,5,3) 
	nLin+=60
EndIf

PcoPrtCol(aColPos)
//impressao do cabecalho
For nX := 1 TO Len(aColuna)
	PcoPrtCell(PcoPrtPos(nX),nLin,PcoPrtTam(nX),60,aColuna[nX][COL_TIT],oPrint,4,2,/*RgbColor*/,) 
Next	
nLin+=60

Return(aColPos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหออออออัอออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR330MontaFiltro บAutor ณPaulo Carnelossi บ Data ณ15/03/2005 บฑฑ
ฑฑฬออออออออออุออออออออออออออออสออออออฯอออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณMonta bloco de codigo que executara os code blocks de filtroบฑฑ
ฑฑบ          ณde acordo a parametrizacao do relatorio                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R330MontaFiltro(aExc_MvPar)
Local aMvpar := {}, nPosCol
Local nX, cFiltro := ""
Local aExcMvPar := {}

DEFAULT aExc_MvPar := {}

For nX := 1 TO Len(aExc_MvPar)
	aAdd( aExcMvPar, "mv_par"+StrZero(aExc_MvPar[nX], 2) )
Next

For nX := 1 TO LIM_PERG
	aAdd( aMvPar, {"mv_par"+StrZero(nX,2), NIL, NIL})
Next

aMvPar[01][03] := "DTOS(AKD->AKD_DATA)"
aMvPar[02][03] := "DTOS(AKD->AKD_DATA)"
aMvPar[03][03] := "AKD->AKD_CO"
aMvPar[04][03] := "AKD->AKD_CO"
aMvPar[05][03] := "AKD->AKD_CLASSE"
aMvPar[06][03] := "AKD->AKD_CLASSE"
aMvPar[07][03] := "AKD->AKD_OPER"
aMvPar[08][03] := "AKD->AKD_OPER"
aMvPar[09][03] := "AL1->AL1_CONFIG"
aMvPar[10][03] := "AKD->AKD_PROCES"
aMvPar[11][03] := "AKD->AKD_PROCES"

aMvPar[01][02] := " >= "
aMvPar[02][02] := " <= "
aMvPar[03][02] := " >= "
aMvPar[04][02] := " <= "
aMvPar[05][02] := " >= "
aMvPar[06][02] := " <= "
aMvPar[07][02] := " >= "
aMvPar[08][02] := " <= "
aMvPar[09][02] := " == "
aMvPar[10][02] := " >= "
aMvPar[11][02] := " <= "


//agora monta a expressao

	cFiltro += "( "
	For nX := 1 TO LIM_PERG
		If nX == 9  //nao ha filtro para mv_par09
			Loop
		EndIf
		If Empty(aExcMvPar) .OR. (nPosCol := aScan(aExcMvPar,{|x| AllTrim(lower(x))==AllTrim(lower(aMvPar[nX][1]))})) == 0
			xParam := aMvPar[nX][01]
			xParam := &xParam
			If Valtype(xParam) == "D"   //somente caracter e data
				xParam := DTOS(xParam)
			EndIf	
			cFiltro += "PadR("+aMvPar[nX][03]+", Len("+aMvPar[nX][03] +"))"+aMvPar[nX][02]+"'"+xParam+"'"
			If nX < LIM_PERG
				cFiltro += " .And. "
			EndIf	
		EndIf
	Next
	If Right(cFiltro,7)==" .And. "
		cFiltro := Subs(cFiltro, 1, Len(cFiltro)-7)
	EndIf
	//nao considera os lanctos estornados no relatorio
	cFiltro += " .And. AKD->AKD_STATUS != '3' "
    cFiltro += " )"

Return(cFiltro)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหออออออัอออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR330Quebras()   บAutor ณPaulo Carnelossi บ Data ณ15/03/2005 บฑฑ
ฑฑฬออออออออออุออออออออออออออออสออออออฯอออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณMonta array com quebras e titulos para subtotais            บฑฑ
ฑฑบ          ณQUEBRAS E DESCRICAO SAO BASEADA NA DEFIN CUBO GERENCIAL     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R330Quebras()
Local cAlias := ALIAS()
Local aArea := GetArea()
Local bFilter
Local aRetQueb := {}, aDescQb := {}

dbSelectArea("AKW")
dbSetOrder(1)
If dbSeek(xFilial("AKW")+AL1->AL1_CONFIG)
	bFilter := MontaBlock("{||AKD->AKD_FILIAL}")
	aAdd(aRetQueb, bFilter)
	aAdd(aDescQb, STR0019)	// Total <Geral>
	
	While AKW->(!Eof() .And. AKW_COD == AL1->AL1_CONFIG)
	    bFilter := MontaBlock("{||"+Alltrim(AKW->AKW_CHAVER)+"}")
		aAdd(aRetQueb, bFilter)
		aAdd(aDescQb, STR0020 + "<"+Alltrim(AKW->AKW_DESCRI)+">")	// Total 
		AKW->(dbSkip())
	End
EndIf

RestArea(aArea)
dbSelectArea(cAlias)

Return( { aRetQueb, aDescQb } ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR330Chave    บAutor  ณPaulo Carnelossi บ Data ณ 15/03/2005  บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta bloco de codigo que executa os code blocks das quebrasบฑฑ
ฑฑบ          ณpara utilizacao na condicao do laco (While)                 บฑฑ
ฑฑบ          ณ**Nao utilizado os defines pois e montado via macro substit.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R330Chave(aQuebra, nNivel)
Local bChave, cBlock, nX
cBlock := "{||"

For nX := 1 TO Len(aQuebra[1])
	If nX > nNivel
		Exit
	EndIf
	cBlock += "Eval(aQuebra[1]["+StrZero(nX,2)+"])+"
Next

If Right(cBlock, 1) == "+"
	cBlock := Subs(cBlock, 1, Len(cBlock)-1)+"}
EndIf
	
bChave := MontaBlock(cBlock)

Return bChave

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR330CondLaco บAutor  ณPaulo Carnelossi บ Data ณ 15/03/2005  บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta bloco de codigo com condicao do laco (while......End) บฑฑ
ฑฑบ          ณpara os niveis abaixo do primeiro                           บฑฑ
ฑฑบ          ณ**Nao utilizado os defines pois e montado via macro substit.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R330CondLaco(aQuebra, nNivel)
Local bCondic, cBlock, nX
cBlock := "{|nNivel|"

For nX := 1 TO Len(aQuebra[1])
	If nX > nNivel
		Exit
	EndIf
	cBlock += "Eval(aQuebra[1]["+StrZero(nX,2)+"])+"
Next

If Right(cBlock, 1) == "+"
	cBlock := Subs(cBlock, 1, Len(cBlock)-1)+"==aCondRel[nNivel][6]}"
EndIf
	
bCondic := MontaBlock(cBlock)

Return bCondic

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR330ImpSubTotบAutor  ณPaulo Carnelossi บ Data ณ 15/03/2005  บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime subtotal apos a quebra no nivel respectivo          บฑฑ
ฑฑบ          ณde acordo com parametros imprime subtotal nivel 1...4       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R330ImpSubTot(cTitle, nNivel, aValor, aColuna)
Local cDescNiv := ""

nColDeb := Len(aColuna)-1
nColCred := Len(aColuna)

If !Empty(aValor[3])
	cDescNiv := "  <"+RTrim(aValor[3])+"> "
EndIf

PcoPrtLine(PcoPrtPos(1), nLin)
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,Space(20*(nNivel-1))+Alltrim(cTitle)+cDescNiv+Space(03)+Replicate(">", nNivel),oPrint,1,2,/*RgbColor*/,"",.F.)
PcoPrtCell(PcoPrtPos(nColDeb),nLin,PcoPrtTam(nColDeb),60, Transform(aValor[1], "@E 999,999,999.99"),oPrint,1,2,/*RgbColor*/,"",.T.)
PcoPrtCell(PcoPrtPos(nColCred),nLin,PcoPrtTam(nColCred),60, Transform(aValor[2], "@E 999,999,999.99"),oPrint,1,2,/*RgbColor*/,"",.T.)
nLin+=60

PcoPrtLine(PcoPrtPos(1), nLin)

//totaliza no nivel superior
If nNivel > 1
	aValQueb[nNivel-1][1] += aValQueb[nNivel][1]
	aValQueb[nNivel-1][2] += aValQueb[nNivel][2]
EndIf

//zera os acumuladores
aValQueb[nNivel][1] := 0
aValQueb[nNivel][2] := 0

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDetalheRel บAutor ณPaulo Carnelossi    บ Data ณ  15/03/2005 บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime detalhe do relatorio quando existir agrupamentos    บฑฑ
ฑฑบ          ณde acordo com aCondicao (array contendo blocos de codigos)  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DetalheRel(aCondicao, nNivel, cAlias)
AEVAL(aCondicao,;
				{|cX, nX| (cAlias)->(Eval(aCondicao[nX][ANTES_LACO],nX)) } ,  1,  nNivel)

aCondicao[nNivel][PROC_CARGO] := Eval(aCondicao[nNivel][ANTES_LACO])

While (cAlias)->( ! Eof() .And. AvaliaCondicao(aCondicao, nNivel, cAlias) )

		If .Not. (cAlias)->(Eval(aCondicao[nNivel][PROC_FILTRO], nNivel))
			(cAlias)->(Eval(aCondicao[nNivel][BLOCK_FILTRO], nNivel))			
		Else
			(cAlias)->(Eval(aCondicao[nNivel][PROC_LACO], nNivel))
		
			If nNivel < Len(aCondicao)  // avanca para proximo nivel
				DetalheRel(aCondicao, nNivel+1, cAlias)
			EndIf
		EndIf

End

(cAlias)->(Eval(aCondicao[nNivel][DEPOIS_LACO],nNivel))

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหออออออัออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณAvaliaCondicaoบAutor ณPaulo Carnelossi    บ Data ณ 23/09/03 บฑฑ
ฑฑฬออออออออออุออออออออออออออสออออออฯออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDesc.     ณavalia condicao while (auxiliar a funcao DetalheRel()       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AvaliaCondicao(aCondicao, nNivel, cAlias)
Local aAux := {}, lCond := .T., lRet := .T., nY

AEVAL(aCondicao,;
				{|cX, nX| aAdd(aAux,lCond:=(cAlias)->(Eval(aCondicao[nX][COND_LACO], nX))) } ,  1,  nNivel) 

For nY := 1 TO Len(aAux)
    If ! aAux[nY]
    	 lRet := .F.
    	 Exit
    EndIf
Next    

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX1 บAutor  ณ Felipe Cunha       บ Data ณ  10/10/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ajusta do Pergunte PCR330                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX1(cPerg)
Local aAreaSX1 	:= GetArea()
Local nTam 		:= TamSX3('AKD_CO')[1]

DbSelectArea("SX1")
DbSetOrder(1)

DbSeek(PadR(cPerg,Len(SX1->X1_GRUPO)) + "04")

If X1_PERGUNT == "C.O. de ?                     "
	RecLock("SX1",.F.)
	X1_PERGUNT := "C.O. at้ ?"
	X1_PERSPA  := "ฟA C.P. ?"
	X1_PERENG	:= "To budg. center ?"
	SX1->(MsUnLock())
EndIf

If X1_TAMANHO <> nTam
	RecLock("SX1",.F.)
	X1_TAMANHO := nTam
	SX1->(MsUnLock())
EndIf

If (Replicate("z", nTam)  <> AllTrim(X1_CNT01)) .and. "zzz" $ X1_CNT01
	RecLock("SX1",.F.)
	X1_CNT01 := Replicate("z", nTam)
	SX1->(MsUnLock())
EndIf


DbSelectArea("SX1")
SX1->(DbSetOrder(1))
SX1->(DbSeek(PadR(cPerg,Len(SX1->X1_GRUPO)) + "10"))

If Empty(X1_F3)
	RecLock("SX1",.F.)
	X1_F3 := "AK8"
	SX1->(MsUnLock())
EndIf


DbSelectArea("SX1")
SX1->(DbSetOrder(1))
SX1->(DbSeek(PadR(cPerg,Len(SX1->X1_GRUPO)) + "11"))

If Empty(X1_F3)
	RecLock("SX1",.F.)
	X1_F3 := "AK8"
	SX1->(MsUnLock())
EndIf

RestArea(aAreaSX1)

Return