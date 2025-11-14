#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER103.CH"
#INCLUDE "Report.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   ³GPER103   ºAutor     ³Tania Bronzeri      º Data ³ 08/08/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.      ³ Rotina para tratar a emissao do relatorio mensal.              º±±
±±º           ³ Formato Horizontal                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso        ³ Folha de pagamento  - Mexico                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º              ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³ Data     ³ BOPS      | Motivo da Alteracao                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±± 
±±ºErika K.    ³02/06/2008³--------   | Alteracao no nome do pergunte para inteº±±
±±º            ³          ³           | grar dicionarios Mexico e R 1.2.       º±±
±±ºValdeci L.  |16/07/2009³017217/2009| Alterado para que o relatorio passe a  º±±
±±º            ³          ³           |considerar valores negativos.           º±±
±±ºAdilson S.  ³08/09/2009³022559/2009| Acerto no uso dos campos RA_KEYLOC e   º±±
±±º            ³          ³           | RA_CODRPAT somente para COL e MEX.     º±±
±±ºIgorFranzoi ³25/09/2009³23869	  |Impressao de Verbas - Valor Dia e Hora  º±±  
±±ºClaudinei S.³03/02/2012³001032/2012|Ajuste nos campos relatorios analitico eº±±
±±º            ³          ³     TEIQKK|sintetico estavam invertidos.           º±±
±±ºGlaucia M.  ³22/05/2012³013060/2012|O campo RA_KEYLOC só é usado nos paises:º±±
±±º            ³          ³     TFALDD|"COL/COS/MEX/DOM", e RA_CODRPAT em:     º±±
±±º            ³          ³           |"MEX/COS"                               º±±
±±ºAdemar Jr.  ³11/02/2013³Projeto:   |-Implementado para sempre tratar o campoº±±
±±º			   ³		  ³RHU210     | RA_DEPTO, independente do ORG.         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPER103()

Local	oReport   
Local	aArea 		:= GetArea()
Private cPerg		:= "GPE103R"
Private cProcesso	:= ""
Private cPeriodo	:= ""
Private cPagamento	:= ""
Private cRoteiro	:= ""
Private cAliasQry	:= ""
Private cRepete		:= ""
Private cTitulo		:= OemToAnsi(STR0012)	//"Valores por Verba no Período"
Private nOrdem		:= 1
Private nTotLiq		:= 0
Private lRepete		:= .F.
Private lImpEmpr  	:= .T.
Private lImpLiq		:= .T.
Private lUsaArqui	:= Iif(GetMv("MV_ORGCFG",,"0")=="0",.F.,.T.)	// 0-Nao utiliza	1-Utiliza Postos e Deptos	2-Utiliza so Deptos.

Private aOrd		:={	OemToAnsi(STR0004)													,;	//1 - "Matrícula"	
						OemToAnsi(STR0006)													,;	//2 - "Nome"
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0004)							,;	//3 - "C.Custo + Matrícula"
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0006)							,;	//4 - "C.Custo + Nome"
						OemToAnsi(STR0008)+"+"+OemToAnsi(STR0004)							,;	//5 - "Depto + Matrícula"
						OemToAnsi(STR0008)+"+"+OemToAnsi(STR0006) 							,;	//6 - "Departamento + Nome"
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0008)+"+"+OemToAnsi(STR0004)	,;	//7 - "C.Custo + Depto + Matricula"
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0008)+"+"+OemToAnsi(STR0006) 	,;	//8 - "C.Custo + Depto + Nome"
						OemToAnsi(STR0028)+"+"+OemToAnsi(STR0004)							,;	//9 - "Loc.Pago + Matrícula"
						OemToAnsi(STR0028)+"+"+OemToAnsi(STR0006)							,; 	//10 - "Loc.Pago + Nome"
						OemToAnsi(STR0031)+"+"+OemToAnsi(STR0004)							,;	//11 - "Reg.Patronal + Matricula"
						OemToAnsi(STR0031)+"+"+OemToAnsi(STR0006) 							} 	//12 - "Reg.Patronal + Nome"

AjustSX1()

Gp103RAjustaSx1()
Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:SetLandScape()
oReport:PrintDialog()

RestArea( aArea )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ReportDef  ³ Autor ³ Tania Bronzeri        ³ Data ³15/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Valores por Verba Horizontal                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER103                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()
Local oReport 
Local oSecFun 
Local oSecNom
Local oSecCtt
Local oSecSqb 
Local oSecRgc 
Local oSecRco
Local oSectionh        
Local cDesc1	:= OemToAnsi(STR0001) + OemToAnsi(STR0025) + OemToAnsi(STR0002) + OemToAnsi(STR0003)
					//"Relatorio por Codigo" ### "Este relatório imprime os valores por período, referente às verbas selecionadas." ### "Ser  impresso de acordo com os parametros solicitados pelo" ### "usu rio."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao dos componentes de impressao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE REPORT oReport NAME "GPER103" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| R103Imp(oReport)} DESCRIPTION cDesc1	

	oReport:SetTotalInLine(.F.)     // para totalizar em linhas
	oReport:nFontBody	:= 7
	oReport:SetDynamic()

	DEFINE SECTION oSecFun OF oReport TITLE OemToAnsi(STR0024) TABLES "SRA", "SQB", "RGC", "RCO" ORDERS aOrd	//Processo / Periodo

		DEFINE CELL NAME "RA_FILIAL"  OF oSecFun ALIAS "SRA" BLOCK {||Iif(lRepete,"",(cAliasQry)->RA_FILIAL)} TITLE OemToAnsi(STR0020)	//"Fil."
		DEFINE CELL NAME "RA_MAT"     OF oSecFun ALIAS "SRA" TITLE OemToAnsi(STR0011)	//"Matric."
		DEFINE CELL NAME "RA_NOME"    OF oSecFun ALIAS "SRA" 
		DEFINE CELL NAME "SINAL"      OF oSecFun TITLE "."
		DEFINE CELL NAME "STATUS"     OF oSecFun TITLE "."
		DEFINE CELL NAME "RA_CC"      OF oSecFun ALIAS "SRA" 
		DEFINE CELL NAME "RA_DEPTO"   OF oSecFun ALIAS "SRA"
		DEFINE CELL NAME "QB_DESCRIC" OF oSecFun ALIAS "SQB"
		If cPaisLoc $ "COL/COS/MEX/DOM"
			DEFINE CELL NAME "RA_KEYLOC"  OF oSecFun ALIAS "SRA"
			DEFINE CELL NAME "RGC_DESLOC" OF oSecFun ALIAS "RGC"
		EndIf

		If cPaisLoc $ "MEX/COS"
			DEFINE CELL NAME "RA_CODRPAT" OF oSecFun ALIAS "SRA"
			DEFINE CELL NAME "RCO_NREPAT" OF oSecFun ALIAS "RCO"
			DEFINE CELL NAME "RCO_NOME"   OF oSecFun ALIAS "RCO"
		EndIf


		oSecFun:SetTotalInLine(.F.)
		oSecFun:Cell("SINAL"     ):Disable()              
		oSecFun:Cell("STATUS"    ):Disable()
		oSecFun:Cell("QB_DESCRIC"):Disable()

		If cPaisLoc $ "COL/COS/MEX/DOM"
			oSecFun:Cell("RGC_DESLOC"):Disable() 
		Endif
		
		If cPaisLoc $ "MEX/COS"
			oSecFun:Cell("RCO_NOME"  ):Disable()
		EndIf
		
		oSecFun:Disable()
		oSecFun:SetDynamicKey(OemToAnsi(STR0004))	//"Matrícula"
 
                                         
	DEFINE SECTION oSectionh OF oReport TITLE OemToAnsi(STR0024) TABLE "SRA" ORDERS aOrd	PAGE HEADER	//Processo / Periodo

		DEFINE CELL NAME "PROCESSO"   OF oSectionh TITLE OemToAnsi(STR0014) SIZE 5 BLOCK {||cProcesso} 		//Processo: 
		DEFINE CELL NAME "PERIODO" 	  OF oSectionh TITLE OemToAnsi(STR0015) SIZE 6 BLOCK {||cPeriodo}		//Periodo: 
		DEFINE CELL NAME "PAGAMENTO"  OF oSectionh TITLE OemToAnsi(STR0016) SIZE 2 BLOCK {||cPagamento} 	//Pagamento:
		DEFINE CELL NAME "ROTEIRO"    OF oSectionh TITLE OemToAnsi(STR0017) SIZE 3 BLOCK {||cRoteiro}		//Roteiro:
    
		oSectionh:SetLineStyle()  

	DEFINE SECTION oSecNom OF oReport TITLE OemToAnsi(STR0024) TABLES "SRA", "SQB", "RGC", "RCO" ORDERS aOrd	//Processo / Periodo

		DEFINE CELL NAME "RA_FILIAL"  OF oSecNom ALIAS "SRA" BLOCK {||Iif(lRepete,"",(cAliasQry)->RA_FILIAL)} TITLE OemToAnsi(STR0020)	//"Fil."
		DEFINE CELL NAME "RA_NOME"    OF oSecNom ALIAS "SRA" 
		DEFINE CELL NAME "RA_MAT"     OF oSecNom ALIAS "SRA" TITLE OemToAnsi(STR0011)	//"Matric."
		DEFINE CELL NAME "SINAL"      OF oSecNom TITLE "."
		DEFINE CELL NAME "STATUS"     OF oSecNom TITLE "."
		DEFINE CELL NAME "RA_CC"      OF oSecNom ALIAS "SRA" 
		DEFINE CELL NAME "RA_DEPTO"   OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "QB_DESCRIC" OF oSecNom ALIAS "SQB"
		If cPaisLoc $ "COL/COS/MEX/DOM"
			DEFINE CELL NAME "RA_KEYLOC"  OF oSecNom ALIAS "SRA"
			DEFINE CELL NAME "RGC_DESLOC" OF oSecNom ALIAS "RGC"
			oSecNom:Cell("RGC_DESLOC"):Disable()
		EndIf

		If cPaisLoc $ "MEX/COS"
			DEFINE CELL NAME "RA_CODRPAT" OF oSecNom ALIAS "SRA"
			DEFINE CELL NAME "RCO_NREPAT" OF oSecNom ALIAS "RCO"
			DEFINE CELL NAME "RCO_NOME"   OF oSecNom ALIAS "RCO"
			oSecNom:Cell("RCO_NOME"  ):Disable()
		EndIf

	

		oSecNom:SetTotalInLine(.F.)
		oSecNom:Cell("SINAL"     ):Disable()
		oSecNom:Cell("STATUS"    ):Disable()
		oSecNom:Cell("QB_DESCRIC"):Disable() 

	


		oSecNom:Disable()
		oSecNom:SetDynamicKey(OemToAnsi(STR0006))	//"Nome"


	DEFINE SECTION oSecCtt OF oReport TABLES "SRA" ORDERS aOrd TITLE OemToAnsi(STR0007) TOTAL IN COLUMN // "Centro de Custo"
		
		DEFINE CELL NAME "RA_FILIAL" 	OF oSecCtt ALIAS "SRA"
		DEFINE CELL NAME "RA_CC"    	OF oSecCtt ALIAS "SRA" 
		DEFINE CELL NAME "SINAL"    	OF oSecCtt TITLE "."
		DEFINE CELL NAME "STATUS"   	OF oSecCtt TITLE "."

		oSecCtt:Cell("SINAL"     ):Disable()
		oSecCtt:Cell("STATUS"    ):Disable()
		oSecCtt:Disable()
		oSecCtt:SetDynamicKey(OemToAnsi(STR0005))	//"C.Custo"


	DEFINE SECTION oSecSqb OF oReport TABLES "SRA", "SQB" ORDERS aOrd TITLE OemToAnsi(STR0009) TOTAL IN COLUMN // "Departamento"
		
		DEFINE CELL NAME "RA_FILIAL" 	OF oSecSqb ALIAS "SRA"
		DEFINE CELL NAME "RA_CC"		OF oSecSqb ALIAS "SQB"
		DEFINE CELL NAME "RA_DEPTO"   	OF oSecSqb ALIAS "SRA"
		DEFINE CELL NAME "QB_DEPTO"		OF oSecSqb ALIAS "SQB"
		DEFINE CELL NAME "QB_DESCRIC"	OF oSecSqb ALIAS "SQB"

		oSecSqb:Cell("RA_FILIAL"):Disable()                  
		oSecSqb:Cell("RA_CC"    ):Disable() 
		oSecSqb:Cell("QB_DEPTO" ):Disable()
		oSecSqb:Disable()
		oSecSqb:SetDynamicKey(OemToAnsi(STR0008))	//"Depto."
		TRPosition():New(oSecSqb,"SQB",1,{|| RhFilial("SQB",(cAliasQry)->RA_FILIAL)+(cAliasQry)->RA_DEPTO},.T.)

		If cPaisLoc $ "COL/COS/MEX/DOM"
			DEFINE SECTION oSecRgc OF oReport TABLES "RGC", "SRA" ORDERS aOrd TITLE OemToAnsi(STR0029) TOTAL IN COLUMN // "Localidade Pagamento"
			DEFINE CELL NAME "RA_FILIAL" 	OF oSecRgc ALIAS "SRA"
			DEFINE CELL NAME "RA_KEYLOC" 	OF oSecRgc ALIAS "RGC"
			DEFINE CELL NAME "RGC_DESLOC"	OF oSecRgc ALIAS "RGC"
        

			oSecRgc:Cell("RA_FILIAL"):Disable()
			oSecRgc:Disable()
			oSecRgc:SetDynamicKey(OemToAnsi(STR0028))	//"Loc.Pago"
			TRPosition():New(oSecRgc,"RGC",1,{|| RhFilial("RGC",(cAliasQry)->RA_FILIAL)+(cAliasQry)->RA_KEYLOC},.T.)
		EndIf

		If cPaisLoc $ "MEX/COS"
			DEFINE SECTION oSecRco OF oReport TABLES "RCO" ORDERS aOrd TITLE OemToAnsi(STR0032) TOTAL IN COLUMN // "Registro Patronal"
		
			DEFINE CELL NAME "RA_FILIAL" 	OF oSecRco ALIAS "RCO"
			DEFINE CELL NAME "RA_CODRPAT"   OF oSecRco ALIAS "SRA"
			DEFINE CELL NAME "RCO_CODIGO"  	OF oSecRco ALIAS "RCO"
			DEFINE CELL NAME "RCO_NREPAT"	OF oSecRco ALIAS "RCO"
			DEFINE CELL NAME "RCO_NOME" 	OF oSecRco ALIAS "RCO"

			oSecRco:Cell("RA_FILIAL" ):Disable()
			oSecRco:Cell("RCO_CODIGO"):Disable()
			oSecRco:Disable()
			oSecRco:SetDynamicKey(OemToAnsi(STR0031))	//"Reg.Patronal"
		EndIf


Return(oReport)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ R103Imp    ³ Autor ³ Tania Bronzeri        ³ Data ³15/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Valores por Verba                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER103                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R103Imp(oReport)
Local aAreaRep 		:= GetArea()
Local oSectionh		:= oReport:Section(2)
Local oSectDet
Local cFiltro 		:= ""   
Local cSitQuery		:= ""
Local cCatQuery		:= ""
Local cVerQry		:= ""
Local cVerQry0		:= ""
Local cUnion		:= ""
Local cSum			:= ""
Local cQVerba		:= ""
Local cCellVerba	:= ""
Local cIndCond		:= ""
Local cDescrVerbas	:= ""
Local cTitFil		:= ""
Local cTitCC		:= ""
Local cTitDp		:= ""
Local cTitLp		:= ""
Local cTitRpt		:= ""
Local cSinal		:= ""
Local cStatus		:= ""
Local cCodigos		:= ""
Local cOrdem		:= ""
Local cAls			:= ""
Local cPref			:= ""
Local cCountQ		:= ""
Local cCpoQuebra	:= "" 
Local cCpoQuebr2	:= ""
Local cCpoDelim		:= "" 
Local cOrgJoin		:= ""
Local cChaveArq		:= ""
Local cVisaoDepto	:= ""
Local nReg			:= 0
Local nCont			:= 0
Local nExist		:= 0
Local nHrsMes		:= 0
Local nSalario		:= 0  
Local aQryVerba		:= {}
Local aVerQry		:= {}
Local aChaveArq		:= array(2)
Local lShar			:= .T.

Private oSectHead
Private oSectSubHd
Private nSinAna		:= 0
Private aVerbas		:= {}
Private aVerbasRet	:= {}
Private aVerbasSin	:= {}
Private aPerAberto	:= {}
Private aPerFechado	:= {} 
Private cCodVisao	:= ""
Private cCodDepto	:= ""

cSituacao   := mv_par06					
cCategoria 	:= mv_par07					
nSinAna   	:= mv_par08						// 1-Analitico ou 2-Sintetico
cProcesso	:= mv_par09        		
cPeriodo	:= mv_par10        
cPagamento	:= mv_par11        			
cRoteiro	:= mv_par12        
cCodigos  	:= AllTrim(mv_par13)			// Codigos ( Verbas )
lImpEmpr  	:= Iif(mv_par14=1,.T.,.F.)		// Listar total empresa
lImpLiq  	:= Iif(mv_par15=1,.T.,.F.)		// Listar totais / líquidos das verbas

If Len(AllTrim(cCodigos)) == 0
	Aviso(OemToAnsi(STR0034), OemToAnsi(STR0035), {"OK"})	//"Atenção!" ### "Não foi selecionada nenhuma verba para impressão. Favor selecionar pelo menos uma verba."
	Return
EndIf
   
cCodDepto	:= mv_par17
If lUsaArqui 	//Se uas Arquitetura Organizadional (SIGAORG)
	cCodVisao	:= mv_par16
//-	cCodDepto	:= mv_par17
Else
	cCodVisao	:= ""
//-	cCodDepto	:= ""
EndIf  

If !Empty(cCodVisao + cCodDepto)
	aChaveArq	:= fQueryVisao()
	cChaveArq	:= aChaveArq[2]
	lShar		:= Iif(Empty(aChaveArq[1]),.T.,.F.)
	cOrgJoin	:= " INNER JOIN (SELECT RD4.RD4_FILIDE, RD4.RD4_CODIDE, RD4.RD4_CHAVE "
	cOrgJoin	+= " FROM " + RetSqlName("RD4") + " RD4 "
	cOrgJoin	+= " WHERE RD4_CHAVE LIKE '" + AllTrim(cChaveArq) + "%' AND RD4.D_E_L_E_T_ <> '*' ) TVRD4 "
	cOrgJoin	+= " ON TRB.RA_DEPTO = TVRD4.RD4_CODIDE "
	If !lShar
		cOrgJoin+= " AND TRB.RA_FILIAL = TVRD4.RD4_FILIDE "
	EndIf
	
    oSectionh:Cell("ROTEIRO"):SetCellBreak(.T.)
	cVisaoDepto	:=	OemToAnsi(STR0037) + AllTrim(cCodVisao) + " / " + 	;	//"Visão: "
					OemToAnsi(STR0008) + AllTrim(cCodDepto)					//"Depto.: "  	
					
	DEFINE CELL NAME "ARQORG"  OF oSectionh TITLE OemToAnsi(STR0036) SIZE 125	;	//"Arquitetura Organizacional - " 
				BLOCK {|| cVisaoDepto}

EndIf

cCodigos	:= Iif(lImpLiq,AllTrim(Left(cCodigos+space(30),30)),AllTrim(Left(cCodigos+space(33),33)))
nOrdem		:= oReport:GetOrder()

// Consiste Ordem de Impressao de 9 a 12 
If !( cPaisLoc $ "COL/COS/MEX/DOM" ) .And. nOrdem >= 9
	Aviso(STR0034,STR0038,{"Ok"})	// "Atencao"###"Ordem de Impressão Indisponível!"
	Return
EndIf
// Consiste Ordem de Impressao de 11 a 12 
If !( cPaisLoc $ "MEX/COS" ) .And. nOrdem >= 11
	Aviso(STR0034,STR0038,{"Ok"})	// "Atencao"###"Ordem de Impressão Indisponível!"
	Return
EndIf

If nOrdem == 1		//Matrícula
	oSectDet 	:= oReport:Section(1)
ElseIf nOrdem == 2	//Nome
	oSectDet	:= oReport:Section(3)
ElseIf nOrdem == 3	//C.Custo + Matrícula
	If nSinAna == 1	//Analitico
		oSectHead:= oReport:Section(4)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
		oSectDet	:= oReport:Section(1)
	Else	//Sintetico
		oSectDet	:= oReport:Section(4)
		oSectHead	:= oReport:Section(1) 
		oSectDet:HideHeader()
		oSectDet:SetHeaderSection(.T.)
	EndIf
ElseIf nOrdem == 4	//C.Custo + Nome
	If nSinAna == 1	//Analitico
		oSectHead:= oReport:Section(4)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
		oSectDet	:= oReport:Section(3)
	Else	//Sintetico
		oSectDet	:= oReport:Section(4)
		oSectHead	:= oReport:Section(3) 
		oSectDet:HideHeader()
		oSectDet:SetHeaderSection(.T.)
	EndIf
ElseIf nOrdem == 5	//Depto + Matrícula
	If nSinAna == 1	//Analitico
		oSectHead	:= oReport:Section(5)
		oSectDet	:= oReport:Section(1) 
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
	Else	//Sintetico
		oSectDet	:= oReport:Section(5)
		oSectHead	:= oReport:Section(1) 
		oSectDet:HideHeader()
		oSectDet:SetHeaderSection(.T.)
	EndIf
ElseIf nOrdem == 6	//Depto + Nome
	If nSinAna == 1	//Analitico
		oSectHead	:= oReport:Section(5)
		oSectDet	:= oReport:Section(3)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
	Else	//Sintetico
		oSectDet	:= oReport:Section(5)
		oSectHead	:= oReport:Section(3) 
		oSectDet:HideHeader()
		oSectDet:SetHeaderSection(.T.)
	EndIf
ElseIf nOrdem == 7	//C.Custo + Depto + Matrícula
	If nSinAna == 1	//Analitico
		oSectHead	:= oReport:Section(4)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
		oSectSubHd	:= oReport:Section(5)
		oSectSubHd:SetLineStyle()
		oSectSubHd:SetCharSeparator(": ")
		oSectDet	:= oReport:Section(1)
	Else	//Sintetico
		oSectHead	:= oReport:Section(4)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
		oSectSubHd	:= oReport:Section(5)
		oSectSubHd:SetLineStyle()
		oSectSubHd:SetCharSeparator(": ")
		oSectDet	:= oReport:Section(1) 
	EndIf
ElseIf nOrdem == 8	//C.Custo + Depto + Nome
	If nSinAna == 1	//Analitico
		oSectHead:= oReport:Section(4)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
		oSectSubHd	:= oReport:Section(5)
		oSectSubHd:SetLineStyle()
		oSectSubHd:SetCharSeparator(": ")
		oSectDet	:= oReport:Section(3)
	Else	//Sintetico
		oSectHead	:= oReport:Section(4)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
		oSectSubHd	:= oReport:Section(5)
		oSectSubHd:SetLineStyle()
		oSectSubHd:SetCharSeparator(": ")
		oSectDet	:= oReport:Section(3) 
	EndIf
ElseIf nOrdem == 9	//Local.Pago + Matrícula
	If nSinAna == 1	//Analitico
		oSectHead	:= oReport:Section(6)
		oSectDet	:= oReport:Section(1) 
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
	Else	//Sintetico
		oSectDet	:= oReport:Section(6)
		oSectHead	:= oReport:Section(1) 
		oSectDet:HideHeader()
		oSectDet:SetHeaderSection(.T.)
	EndIf
ElseIf nOrdem == 10	//Local.Pago + Nome
	If nSinAna == 1	//Analitico
		oSectHead	:= oReport:Section(6)
		oSectDet	:= oReport:Section(3)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
	Else	//Sintetico
		oSectDet	:= oReport:Section(6)
		oSectHead	:= oReport:Section(3) 
		oSectDet:HideHeader()
		oSectDet:SetHeaderSection(.T.)
	EndIf
ElseIf nOrdem == 11	//Reg.Patronal + Matrícula
	If nSinAna == 1	//Analitico
		oSectHead	:= oReport:Section(7)
		oSectDet	:= oReport:Section(1) 
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
	Else	//Sintetico
		oSectDet	:= oReport:Section(7)
		oSectHead	:= oReport:Section(1) 
		oSectDet:HideHeader()
		oSectDet:SetHeaderSection(.T.)
	EndIf
ElseIf nOrdem == 12	//Reg.Patronal + Nome
	If nSinAna == 1	//Analitico
		oSectHead	:= oReport:Section(7)
		oSectDet	:= oReport:Section(3)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
	Else	//Sintetico
		oSectDet	:= oReport:Section(7)
		oSectHead	:= oReport:Section(3) 
		oSectDet:HideHeader()
		oSectDet:SetHeaderSection(.T.)
	EndIf
EndIf

If nSinAna == 1	//Analitico
	If cPaisLoc $ "MEX/COS"
		oSectDet:Cell("RA_CODRPAT"):Disable()
		oSectDet:Cell("RCO_NREPAT"):Disable()
		oSectDet:Cell("RCO_NOME"  ):Disable()
	EndIf

	
	If cPaisLoc $ "COL/COS/MEX/DOM"
		oSectDet:Cell("RA_KEYLOC" ):Disable()
	EndIf
EndIf

If !(AllTrim(oReport:Title()) == cTitulo)
	cTitulo	:= oReport:Title()
Endif

If nOrdem == 5 .Or. nOrdem == 6 .Or. nOrdem == 7 .Or. nOrdem == 8		//Departamento
	If nSinAna == 2	//Sintetico
		If nOrdem == 7 .Or. nOrdem == 8
			cCpoQuebr2	:= "RA_DEPTO"
			oSectDet:Cell( "RA_FILIAL"  ):Disable()
			oSectDet:Cell( "RA_MAT"     ):Disable()
			oSectDet:Cell( "RA_NOME"    ):Disable()
			oSectDet:Cell( "RA_CC"      ):Disable()
			
			If cPaisLoc $ "MEX/COS"
				oSectDet:Cell( "RA_CODRPAT" ):Disable() 
				oSectDet:Cell( "RCO_NREPAT" ):Disable()
				oSectDet:Cell( "RCO_NOME"   ):Disable()
			EndIf
			
			If cPaisLoc $ "COL/COS/MEX/DOM"
				oSectDet:Cell( "RA_KEYLOC"  ):Disable()
			EndIf
			
			oSectSubHd:Cell("RA_DEPTO"  ):Disable()
			oSectSubHd:Cell("QB_DESCRIC"):Disable()
			oSectSubHd:Cell("RA_FILIAL" ):Enable()
			oSectSubHd:Cell("RA_CC"     ):Enable()
		Else
			cCpoQuebra	:= "RA_DEPTO" 
			oSectHead:Cell("QB_DESCRIC"):Disable()
		EndIf
		oSectDet:Cell( "RA_DEPTO"  ):Enable() 
		oSectDet:Cell( "QB_DESCRIC"):Enable()
		TRPosition():New(oSectDet,"SQB",1,{|| RhFilial("SQB",(cAliasQry)->RA_FILIAL)+(cAliasQry)->RA_DEPTO},.T.)
	Else			//Analitico
		oSectDet:Cell( "RA_DEPTO"  ):Disable() 
		oSectDet:Cell( "QB_DESCRIC"):Disable()
		If nOrdem == 7 .Or. nOrdem == 8
			oSectSubHd:Cell("QB_DESCRIC"):Enable()
			DEFINE BREAK oBreakDp OF oReport WHEN  {||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CC+(cAliasQry)->RA_DEPTO} TITLE OemToAnsi(STR0018) //"Total do Departamento"
		Else 
			oSectHead:Cell("QB_DESCRIC"):Enable()
			DEFINE BREAK oBreakDp OF oSectHead WHEN  {||(cAliasQry)->RA_DEPTO} TITLE OemToAnsi(STR0018) //"Total do Departamento"
		EndIf

			oBreakDp:OnBreak({|x,y|cTitDp:=Substr(x,TamSx3("RA_FILIAL ")[1]+TamSx3("RA_CC     ")[1]+1,TamSx3("RA_DEPTO  ")[1])})	
	    	oBreakDp:SetTotalText({||cTitDp:=OemToAnsi(STR0018)+" "+cTitDp})
	    	oBreakDp:SetTotalInLine(.F.)                                                                
	EndIf
EndIf

If nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 7 .Or. nOrdem == 8		//Centro de Custo
	If nSinAna == 2	//Sintetico	
		cCpoQuebra := "RA_CC" 
		If nOrdem == 7 .Or. nOrdem == 8
			DEFINE BREAK oBreakCC OF oReport WHEN  {||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CC} TITLE OemToAnsi(STR0013) //"Total do Centro de Custo "
			oBreakCc:OnBreak({|x,y|cTitCC:=Substr(x,TamSx3("RA_FILIAL ")[1]+1,TamSx3("RA_CC     ")[1])})
	    	oBreakCc:SetTotalText({||cTitCC:=OemToAnsi(STR0013)+" "+cTitCC})
	    	oBreakCc:SetTotalInLine(.F.)                                                                
	  	Else
  			oSectDet:Cell("RA_CC"):Enable()
		EndIf
	Else			//Analitico
		oSectDet:Cell( "RA_CC"):Disable()

		If nOrdem == 7 .Or. nOrdem == 8
			DEFINE BREAK oBreakCC OF oReport WHEN  {||(cAliasQry)->RA_CC} TITLE OemToAnsi(STR0013) //"Total do Centro de Custo "
		Else
			DEFINE BREAK oBreakCC OF oSectDet WHEN  {||(cAliasQry)->RA_CC} TITLE OemToAnsi(STR0013) //"Total do Centro de Custo "
		EndIf
		oBreakCc:OnBreak({|x,y|cTitCC:=x})
    	oBreakCc:SetTotalText({||cTitCC:=OemToAnsi(STR0013)+" "+cTitCC})
    	oBreakCc:SetTotalInLine(.F.)                                                                
	EndIf

EndIf
                                 
If (cPaisLoc $ "COL/COS/MEX/DOM") .AND. (nOrdem == 9 .Or. nOrdem == 10) 		//Loc.Pago
	If nSinAna == 2	//Sintetico
		cCpoQuebra	:= "RA_KEYLOC" 
		oSectDet:Cell( "RA_KEYLOC" ):Enable() 
		oSectDet:Cell( "RGC_DESLOC"):Enable()
		TRPosition():New(oSectDet,"RGC",1,{|| RhFilial("RGC",(cAliasQry)->RA_FILIAL)+(cAliasQry)->RA_KEYLOC},.T.)

	Else			//Analitico
		oSectDet:Cell("RA_FILIAL"  ):Disable()
		oSectDet:Cell( "RGC_DESLOC"):Disable()
		oSectHead:Cell("RA_FILIAL" ):Enable()
		oSectHead:Cell("RGC_DESLOC"):Enable()
		DEFINE BREAK oBreakLp OF oSectHead WHEN  {||(cAliasQry)->RA_KEYLOC} TITLE OemToAnsi(STR0030) //"Total da Localidade de Pagamento"
		oBreakLp:OnBreak({|x,y|cTitLp:=x})	
    	oBreakLp:SetTotalText({||cTitLp:=OemToAnsi(STR0030)+" "+cTitLp})
    	oBreakLp:SetTotalInLine(.F.)                                                                
	EndIf
EndIf
                                 
If (cPaisLoc $ "MEX/COS") .AND. (nOrdem == 11 .Or. nOrdem == 12) 		//Reg.Patronal
	If nSinAna == 2	//Sintetico
		cCpoQuebra	:= "RA_CODRPAT" 
		oSectDet:Cell( "RA_FILIAL" ):Enable()
		oSectDet:Cell( "RA_CODRPAT"):Enable() 
		oSectDet:Cell( "RCO_NREPAT"):Enable()
		oSectDet:Cell( "RCO_NOME"  ):Enable()
		TRPosition():New(oSectDet,"RCO",1,{|| RhFilial("RCO",(cAliasQry)->RA_FILIAL)+(cAliasQry)->RA_CODRPAT},.T.)
	Else			//Analitico
		oSectDet:Cell( "RA_FILIAL" ):Disable()
		oSectDet:Cell( "RA_CODRPAT"):Disable() 
		oSectHead:Cell("RA_CODRPAT"):Disable() 
		oSectHead:Cell("RA_FILIAL" ):Enable()
		oSectHead:Cell("RCO_CODIGO"):Enable()
		DEFINE BREAK oBreakRpt OF oSectHead WHEN  {||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CODRPAT} TITLE OemToAnsi(STR0033) //"Total do Registro Patronal"
		oBreakRpt:OnBreak({|x,y|cTitRpt:=Substr(x,TamSx3("RA_FILIAL")[1]+1,TamSx3("RA_CODRPAT")[1])})	
    	oBreakRpt:SetTotalText({||cTitRpt:=OemToAnsi(STR0033)+" "+cTitRpt})
    	oBreakRpt:SetTotalInLine(.F.)                                                                
	EndIf
EndIf

If (cPaisLoc $ "COL/COS/MEX/DOM") .AND. (nSinAna == 1)	//Analitico
	If nOrdem == 1 .Or. nOrdem == 2
		oSectDet:Cell( "RGC_DESLOC"):Disable()
		oSectDet:Cell( "RA_FILIAL" ):Disable()
		DEFINE BREAK oBreakFil OF oSectDet  WHEN {||(cAliasQry)->RA_FILIAL} TITLE OemToAnsi(STR0019) //"Total da Filial "
	Else   
		DEFINE BREAK oBreakFil OF oReport WHEN {||(cAliasQry)->RA_FILIAL} TITLE OemToAnsi(STR0019) //"Total da Filial "
	EndIf
Else   //Sintetico
	If nOrdem == 1 .Or. nOrdem == 2   
		oSectDet:Cell( "RA_MAT"	   ):Disable()
		oSectDet:Cell( "RA_NOME"   ):Disable() 
		
		If cPaisLoc $ "MEX/COS"
			oSectDet:Cell( "RA_CODRPAT"):Disable() 
			oSectDet:Cell( "RCO_NREPAT"):Disable()
		EndIf
		
		oSectDet:Cell( "RA_CC"     ):Disable()	
		oSectDet:Cell( "RA_DEPTO"  ):Disable()	
		
		If (cPaisLoc $ "COL/COS/MEX/DOM")
			oSectDet:Cell( "RA_KEYLOC" ):Disable()		
		EndIf
		
	Endif	
	DEFINE BREAK oBreakFil OF oReport WHEN {||(cAliasQry)->RA_FILIAL} TITLE OemToAnsi(STR0019) //"Total da Filial "
EndIf
	
	oBreakFil:OnBreak({|x,y|cTitFil:=x,	oSectDet:SetHeaderSection(.T.)})	
   	oBreakFil:SetTotalText({||cTitFil:=OemToAnsi(STR0019)+" "+cTitFil})
   	oBreakFil:SetTotalInLine(.F.)

For nCont:= 1 to Len(Alltrim(cCodigos)) Step 3
	cCellVerba	:= Substr(cCodigos,nCont,3)
	DEFINE CELL NAME (cCellVerba) OF oSectDet TITLE Substr(cCellVerba,2,3) PICTURE "@E 99,999,999,999.99" SIZE 20 ;
			BLOCK {||(cAliasQry)->("V"+&(cCellVerba))}
	oSectDet:Cell(cCellVerba):SetHeaderAlign("RIGHT")
	oSectDet:Cell(cCellVerba):SetAutoSize()		
	oSectDet:Cell(cCellVerba):SetTitle(cCellVerba+"-"+DescPd(cCellVerba,xFilial("SRA"),8))	//Cod.+Descricao
	DEFINE FUNCTION NAME ("T"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM PICTURE "@E 99,999,999,999.99"	NO END SECTION
	If nSinAna == 1	//Analitico
		If nOrdem == 5 .Or. nOrdem == 6 .Or. nOrdem == 7 .Or. nOrdem == 8	//Depto ou C.Custo + Depto
			DEFINE FUNCTION NAME ("D"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM BREAK oBreakDp NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
		EndIf
		If nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 7 .Or. nOrdem == 8	//C.Custo ou C.Custo + Depto
			DEFINE FUNCTION NAME ("C"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM BREAK oBreakCC NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
		EndIf
		If nOrdem == 9 .Or. nOrdem == 10 	//Localidade Pagamento
			DEFINE FUNCTION NAME ("L"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM BREAK oBreakLp NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
		EndIf
		If nOrdem == 11 .Or. nOrdem == 12 	//Registro Patronal
			DEFINE FUNCTION NAME ("R"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM BREAK oBreakRpt NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
		EndIf
	Else			//Sintetico
		If nOrdem == 7 .Or. nOrdem == 8
			DEFINE FUNCTION NAME ("C"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM BREAK oBreakCC NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
		EndIf
	EndIf
	DEFINE FUNCTION NAME ("F"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM BREAK oBreakFil NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
	aAdd(aQryVerba,AllTrim(cCellVerba))
Next

If nSinAna == 2	//Sintetico
	cTitulo	+= " - " + OemToAnsi(STR0027)	//Sintético
Else		//Analitico
	oSectDet:Cell("RA_MAT"    ):Enable()
	oSectDet:Cell("RA_NOME"   ):Enable()
	oSectDet:Cell("RA_CC"     ):Disable()
	oSectDet:Cell("RA_DEPTO"  ):Disable()
	oSectDet:Cell("RA_MAT"    ):SetBlock({||Iif(lRepete,"",(cAliasQry)->RA_MAT )})
	oSectDet:Cell("RA_NOME"   ):SetBlock({||Iif(lRepete,"",(cAliasQry)->RA_NOME)})
	cTitulo	+= " - " + OemToAnsi(STR0026)	//Analáitico
EndIf
	
If lImpLiq
	DEFINE CELL NAME "TOTLIQ" OF oSectDet TITLE OemToAnsi(STR0010) PICTURE "@E 99,999,999,999.99" SIZE 20 BLOCK {||nTotLiq} 	//Total Líquido
	oSectDet:Cell("TOTLIQ"):SetHeaderAlign("RIGHT")
	oSectDet:Cell("TOTLIQ"):SetAutoSize()		
	If lImpEmpr	
		DEFINE FUNCTION NAME ("TTOTLIQ") FROM oSectDet:Cell("TOTLIQ") FUNCTION SUM PICTURE "@E 99,999,999,999.99" NO END SECTION
	EndIf
	If nSinAna == 1	//Analitico
		If nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 7 .Or. nOrdem == 8	//C.Custo ou C.Custo + Depto
			DEFINE FUNCTION NAME ("CTOTLIQ") FROM oSectDet:Cell("TOTLIQ") FUNCTION SUM BREAK oBreakCC NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
		EndIf
		If nOrdem == 5 .Or. nOrdem == 6 .Or. nOrdem == 7 .Or. nOrdem == 8	//Depto ou C.Custo + Depto
			DEFINE FUNCTION NAME ("DTOTLIQ") FROM oSectDet:Cell("TOTLIQ") FUNCTION SUM BREAK oBreakDp NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
		EndIf
		If nOrdem == 9 .Or. nOrdem == 10 	//Localidade Pago
			DEFINE FUNCTION NAME ("LTOTLIQ") FROM oSectDet:Cell("TOTLIQ") FUNCTION SUM BREAK oBreakLp NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
		EndIf
		If nOrdem == 11 .Or. nOrdem == 12 	//Registro Patronal
			DEFINE FUNCTION NAME ("RTOTLIQ") FROM oSectDet:Cell("TOTLIQ") FUNCTION SUM BREAK oBreakRpt NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
		EndIf
	EndIf
	DEFINE FUNCTION NAME ("FTOTLIQ") FROM oSectDet:Cell("TOTLIQ") FUNCTION SUM BREAK oBreakFil NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
EndIf
	
cSitQuery	:= ""
For nReg:=1 to Len(cSituacao)
	cSitQuery += "'"+Subs(cSituacao,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cSituacao)
		cSitQuery += "," 
	Endif
Next nReg     

cCatQuery	:= ""
For nReg:=1 to Len(cCategoria)
	cCatQuery += "'"+Subs(cCategoria,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cCategoria)
		cCatQuery += "," 
	Endif
Next nReg

dbSelectArea("SRA")
dbSetOrder(1)

SRA->( DbGoTop() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta função busca todos os periodos em aberto e fechado dos funcionarios.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetPerAbertFech(cProcesso,cRoteiro,cPeriodo,cPagamento,,,@aPerAberto,@aPerFechado)
	
If Empty(aPerAberto) .And. Empty(aPerFechado)
	MsgAlert(OemToAnsi(STR0022),OemToAnsi(STR0023))	//"Não foi encontrado nenhum período" ### "Falta parâametro"
	RestArea(aAreaRep)
	Return
Endif
	
If !Empty(aPerAberto)
	cAls	:= "SRC"
	cPref	:= "RC_"
Else
	cAls	:= "SRD"
	cPref	:= "RD_"
EndIf
	
MakeSqlExpr(cPerg)    

If nOrdem == 1
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_MAT"
	cTitulo += " - " + OemToAnsi(STR0004)	//Matrícula
ElseIf nOrdem == 2
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_NOME,TRB.RA_MAT"
	cTitulo += " - " + OemToAnsi(STR0006)	//Nome
ElseIf nOrdem == 3
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_CC,TRB.RA_MAT"
	cTitulo += " - " + OemToAnsi(STR0007) 	//"Centro de Custo"
	cTitulo += Iif(nSinAna == 1, " + " + OemToAnsi(STR0004), "")	//" + Matrícula"
ElseIf nOrdem == 4                    
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_CC,TRB.RA_NOME,TRB.RA_MAT"
	cTitulo += " - " + OemToAnsi(STR0007)	//"Centro de Custo"
	cTitulo += Iif(nSinAna == 1, " + " + OemToAnsi(STR0006), "")	//" + Nome"
ElseIf nOrdem == 5
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_DEPTO,TRB.RA_MAT" 
	cTitulo += " - " + OemToAnsi(STR0009)	//"Departamento"
	cTitulo += Iif(nSinAna == 1, " + " + OemToAnsi(STR0004), "")	//" + Matrícula"
ElseIf nOrdem == 6
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_DEPTO,TRB.RA_NOME,TRB.RA_MAT"
	cTitulo += " - " + OemToAnsi(STR0009) 	//"Departamento"
	cTitulo += Iif(nSinAna == 1, " + " + OemToAnsi(STR0006), "")	//" + Nome"
ElseIf nOrdem == 7
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_CC,TRB.RA_DEPTO,TRB.RA_MAT"
	cTitulo += " - " + OemToAnsi(STR0005) + " + " + OemToAnsi(STR0008)	//"C.Custo" ## "Depto."
	cTitulo += Iif(nSinAna == 1, " + " + OemToAnsi(STR0004), "")	//" + Matrícula"
ElseIf nOrdem == 8                    
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_CC,TRB.RA_DEPTO,TRB.RA_NOME,TRB.RA_MAT"
	cTitulo += " - " + OemToAnsi(STR0005) + " + " + OemToAnsi(STR0008)	//"C.Custo" ## "Depto."
	cTitulo += Iif(nSinAna == 1, " + " + OemToAnsi(STR0006), "")	//" + Nome"
ElseIf (cPaisLoc $ "COL/COS/MEX/DOM") .AND. (nOrdem == 9)
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_KEYLOC,TRB.RA_MAT"
	cTitulo += " - " + OemToAnsi(STR0028) 	//"Loc.Pago"
	cTitulo += Iif(nSinAna == 1, " + " + OemToAnsi(STR0004), "")	//" + Matrícula"
ElseIf (cPaisLoc $ "COL/COS/MEX/DOM") .AND. nOrdem == 10                    
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_KEYLOC,TRB.RA_NOME,TRB.RA_MAT"
	cTitulo += " - " + OemToAnsi(STR0028)	//"Loc.Pago"
	cTitulo += Iif(nSinAna == 1, " + " + OemToAnsi(STR0006), "")	//" + Nome"
ElseIf (cPaisLoc $ "MEX/COS") .AND. (nOrdem == 11)
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_CODRPAT,TRB.RA_MAT" 
	cTitulo += " - " + OemToAnsi(STR0031)	//"Reg.Patronal"
	cTitulo += Iif(nSinAna == 1, " + " + OemToAnsi(STR0004), "")	//" + Matrícula"
ElseIf (cPaisLoc $ "MEX/COS") .AND. nOrdem == 12
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_CODRPAT,TRB.RA_NOME,TRB.RA_MAT"
	cTitulo += " - " + OemToAnsi(STR0031) 	//"Reg.Patronal"
	cTitulo += Iif(nSinAna == 1, " + " + OemToAnsi(STR0006), "")	//" + Nome"
Endif                        
cOrdem		:= cOrdem + ",TRB.SEQ%"
		
cAliasQry	:= GetNextAlias()

//-- Filial
If !Empty(mv_par01)
	cFiltro += mv_par01
EndIf

//-- Centro de Custo
If !Empty(mv_par02)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro += mv_par02
EndIf

//-- Departamento
If !Empty(mv_par03)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro += mv_par03
EndIf

//=== Matricula   
If !Empty(mv_par04)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro	+= mv_par04
EndIf

//=== Nome   
If !Empty(mv_par05)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro += mv_par05
EndIf
 
cVerQry	+= cAls + "." + cPref + "SEMANA SEMANA, " 
cVerQry	+= cAls + "." + cPref + "PROCES PROCES, "
cVerQry	+= cAls + "." + cPref + "PERIODO PERIODO, " 
cVerQry	+= cAls + "." + cPref + "ROTEIR ROTEIR, " 
cVerQry	+= cAls + "." + cPref + "SEQ SEQ, "
cVerQry	+= cAls + "." + cPref + "NUMID NUMID "                            	
cVerQry	+= "FROM " 
cVerQry	+= RetSqlName("SRA")  + " SRA "
cVerQry	+= "INNER JOIN  " 
cVerQry	+= RetSqlName(cAls)   + " " + cAls + " ON "
cVerQry	+= "SRA.RA_FILIAL = " + cAls + "." + cPref + "FILIAL AND "
cVerQry	+= "SRA.RA_MAT = " + cAls + "." + cPref + "MAT "
cVerQry	+= "WHERE " 
cVerQry	+= Iif(Empty(cFiltro),"",cFiltro + " AND ")  
cVerQry	+= cAls + "." + cPref + "PROCES  = Upper('" + cProcesso  + "') AND "
cVerQry	+= cAls + "." + cPref + "PERIODO = Upper('" + cPeriodo   + "') AND " 
cVerQry	+= cAls + "." + cPref + "ROTEIR  = Upper('" + cRoteiro   + "') AND "
cVerQry	+= cAls + "." + cPref + "SEMANA  = Upper('" + cPagamento + "') AND " 
cVerQry	+= "SRA.D_E_L_E_T_= ' ' AND " + cAls + ".D_E_L_E_T_= ' ' "

cVerQry0	:= "SELECT DISTINCT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_CC, SRA.RA_NOME, SRA.RA_DEPTO, "

If cPaisLoc $ "COL/COS/MEX/DOM"
	cVerQry0	+= "SRA.RA_KEYLOC, "
EndIf

If cPaisLoc $ "MEX/COS"
	cVerQry0	+= "SRA.RA_CODRPAT, "
EndIf

cVerQry0	+= "SRA.RA_SITFOLH, " + cAls + "." + cPref + "FILIAL FILIAL, " + cAls + "." + cPref 
cVerQry0	+= "MAT MAT, " + cAls + "." + cPref + "CC CCUSTO, " 

aVerQry	:= Array(Len(aQryVerba))
For nReg	:= 1 to Len(aVerQry)
	aVerQry[nReg] := cVerQry0	
Next

For nReg	:= 1 to Len(aQryVerba)

	cSum	+= Iif(Empty(cSum),"",", ")
	cSum	+= " SUM(V" + aQryVerba[nReg] + ") V" + aQryVerba[nReg] //+ "' "
	    
	For nCont	:= 1 to Len(aVerQry)
		If nReg == nCont
		    aVerQry[nReg]	+= cAls + "." + cPref + "VALOR V" + aQryVerba[nReg] + ", "
		Else
			aVerQry[nCont]	+= "0 V" + aQryVerba[nReg] + ", "
		EndIf
	Next
Next
    
cUnion	:= Iif(!Empty(aVerQry[1]), " (" + aVerQry[1] + cVerQry + " AND " + cAls + "." + cPref + ;
			"PD = '" + aQryVerba[1]  + "' ", "")

For nCont	:= 2 to Len(aVerQry)
	cUnion	+= Iif(!Empty(aVerQry[nCont]), " UNION ALL " + aVerQry[nCont] + cVerQry + " AND " + cAls + ;
			"." + cPref + "PD = '" + aQryVerba[nCont] + "' ", "")
Next
        
cUnion		+= ") TRB "
cUnion		:= "%" + cUnion		
cUnion		+= Iif(Empty(cOrgJoin),"%",cOrgJoin+"%")
cSitQuery	:= "%" + cSitQuery	+ "%"
cCatQuery	:= "%" + cCatQuery	+ "%"
cSum		:= "%" + cSum 		+ "%"
               
cCpoDelim	:= "%RA_FILIAL "
cCpoDelim	+= Iif(!Empty(cCpoQuebra),","+AllTrim(cCpoQuebra),"")
cCpoDelim	+= Iif(!Empty(cCpoQuebr2),","+AllTrim(cCpoQuebr2),"")
cCpoDelim	+= "%"

SRA->( dbCloseArea() ) //Fecha o SRA para uso da Query
SRC->( dbCloseArea() ) //Fecha o SRC para uso da Query
SRD->( dbCloseArea() ) //Fecha o SRD para uso da Query

//-- Altera o titulo do relatorio
oReport:SetTitle(cTitulo)

If nSinAna == 1	//Analitico
	If nOrdem == 1 .Or. nOrdem == 2
		BEGIN REPORT QUERY oSectDet
	Else
		BEGIN REPORT QUERY oSectHead
	EndIf

	If cPaisLoc == "MEX/COS"
		BeginSql alias cAliasQry
			SELECT 	TRB.RA_FILIAL,  TRB.RA_MAT,     TRB.RA_CC,   TRB.RA_NOME, TRB.RA_DEPTO, TRB.RA_KEYLOC,
					TRB.RA_SITFOLH, TRB.RA_CODRPAT, TRB.FILIAL,  TRB.MAT,     TRB.CCUSTO,   %exp:cSum%,
					TRB.SEMANA,     TRB.PROCES,     TRB.PERIODO, TRB.ROTEIR,  TRB.SEQ
			FROM  	%exp:cUnion% 
			GROUP BY TRB.RA_FILIAL, TRB.RA_MAT,     TRB.RA_CC,  TRB.RA_NOME, TRB.RA_DEPTO, TRB.RA_KEYLOC,
					TRB.RA_SITFOLH, TRB.RA_CODRPAT, TRB.FILIAL, TRB.MAT,     TRB.CCUSTO,   TRB.SEMANA,   
					TRB.PROCES,     TRB.PERIODO,    TRB.ROTEIR, TRB.SEQ         
			ORDER BY %exp:cOrdem%
		EndSql   
	ElseIf cPaisLoc == "COL/DOM"
		BeginSql alias cAliasQry
			SELECT 	TRB.RA_FILIAL,  TRB.RA_MAT,     TRB.RA_CC,   TRB.RA_NOME, TRB.RA_DEPTO, TRB.RA_KEYLOC,
					TRB.RA_SITFOLH, TRB.FILIAL,  TRB.MAT,     TRB.CCUSTO,      %exp:cSum%,
					TRB.SEMANA,     TRB.PROCES,     TRB.PERIODO, TRB.ROTEIR,  TRB.SEQ
			FROM  	%exp:cUnion% 
			GROUP BY TRB.RA_FILIAL, TRB.RA_MAT,     TRB.RA_CC,  TRB.RA_NOME, TRB.RA_DEPTO, TRB.RA_KEYLOC,
					TRB.RA_SITFOLH, TRB.FILIAL, TRB.MAT,     TRB.CCUSTO,   TRB.SEMANA,   
					TRB.PROCES,     TRB.PERIODO,    TRB.ROTEIR, TRB.SEQ         
			ORDER BY %exp:cOrdem%
		EndSql   
	Else
		BeginSql alias cAliasQry
			SELECT 	TRB.RA_FILIAL,  TRB.RA_MAT,     TRB.RA_CC,   TRB.RA_NOME, TRB.RA_DEPTO,
					TRB.RA_SITFOLH, TRB.FILIAL,  TRB.MAT,     TRB.CCUSTO,      %exp:cSum%,
					TRB.SEMANA,     TRB.PROCES,     TRB.PERIODO, TRB.ROTEIR,  TRB.SEQ
			FROM  	%exp:cUnion% 
			GROUP BY TRB.RA_FILIAL, TRB.RA_MAT,     TRB.RA_CC,  TRB.RA_NOME, TRB.RA_DEPTO,
					TRB.RA_SITFOLH, TRB.FILIAL, TRB.MAT,     TRB.CCUSTO,   TRB.SEMANA,   
					TRB.PROCES,     TRB.PERIODO,    TRB.ROTEIR, TRB.SEQ         
			ORDER BY %exp:cOrdem%
		EndSql   
	EndIf

	If nOrdem == 1 .Or. nOrdem == 2
		END REPORT QUERY oSectDet
	ElseIf nOrdem == 3 .Or. nOrdem == 4
		END REPORT QUERY oSectHead
		oSectDet:SetParentQuery()
		oSectDet:SetParentFilter({|cParam|RA_FILIAL+RA_CC==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CC})
	ElseIf nOrdem == 5 .Or. nOrdem == 6
		END REPORT QUERY oSectHead
		oSectDet:SetParentQuery()
		oSectDet:SetParentFilter({|cParam|RA_FILIAL+RA_DEPTO==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_DEPTO})
	ElseIf nOrdem == 7 .Or. nOrdem == 8
		END REPORT QUERY oSectHead
		oSectSubHd:SetParentQuery()
		oSectSubHd:SetParentFilter({|cParam|(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CC==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->CCUSTO})
		oSectDet:SetParentQuery()   
		oSectDet:SetParentFilter({|cParam|(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CC+(cAliasQry)->RA_DEPTO==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->CCUSTO+(cAliasQry)->RA_DEPTO})
	ElseIf (cPaisLoc $ "COL/COS/MEX/DOM") .AND. (nOrdem == 9 .Or. nOrdem == 10)
		END REPORT QUERY oSectHead
		oSectDet:SetParentQuery()
		oSectDet:SetParentFilter({|cParam|RA_FILIAL+RA_KEYLOC==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_KEYLOC})
	ElseIf (cPaisLoc $ "MEX/COS") .AND. (nOrdem == 11 .Or. nOrdem == 12)
		END REPORT QUERY oSectHead
		oSectDet:SetParentQuery()
		oSectDet:SetParentFilter({|cParam|RA_FILIAL+RA_CODRPAT==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CODRPAT})
	EndIf

Else	//Sintético

	If nOrdem == 7 .Or. nOrdem == 8
	
		BEGIN REPORT QUERY oSectHead
		BeginSql alias cAliasQry

			SELECT 	TRB.FILIAL, %exp:cSum%, TRB.SEMANA, TRB.PROCES, TRB.PERIODO, TRB.ROTEIR,     
					TRB.%exp:cCpoDelim%
			FROM  	%exp:cUnion% 
			GROUP BY TRB.SEMANA, TRB.PROCES, TRB.PERIODO, TRB.ROTEIR, %exp:cCpoDelim%, TRB.FILIAL         
			ORDER BY %exp:cCpoDelim%
	
		EndSql   
		END REPORT QUERY oSectHead
		oSectDet:SetParentQuery()   
		oSectDet:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RA_CC==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CC})

	Else

		BEGIN REPORT QUERY oSectDet
		BeginSql alias cAliasQry

			SELECT 	TRB.FILIAL, %exp:cSum%, TRB.SEMANA, TRB.PROCES, TRB.PERIODO, TRB.ROTEIR,     
					TRB.%exp:cCpoDelim%
			FROM  	%exp:cUnion% 
			GROUP BY TRB.SEMANA, TRB.PROCES, TRB.PERIODO, TRB.ROTEIR, %exp:cCpoDelim%, TRB.FILIAL         
			ORDER BY %exp:cCpoDelim%
	
		EndSql   

		END REPORT QUERY oSectDet
		
	EndIf

EndIf

oReport:OnPageBreak({||	oSectionh:Init(), oSectionh:PrintLine(), oSectionh:Finish(), oReport:ThinLine(), ;
						oSectDet:SetHeaderSection(.T.)})	
	
//-- Verifica se o usuário cancelou a impressão do relatorio
If oReport:Cancel()
	Return
EndIf               

dbSelectArea( cAliasQry )

For nCont:= 1 to Len(Alltrim(cCodigos)) Step 3
	oSectDet:Cell(Substr(cCodigos,nCont,3)):SetTitle(Substr(cCodigos,nCont,3)+"-"+DescPd(Substr(cCodigos,nCont,3),(cAliasQry)->RA_FILIAL,8))	//Cod.+Descricao
Next

If nSinAna == 1	//Analitico
	If nOrdem == 3 .Or. nOrdem == 4	//Centro de Custo 
		oSectHead:SetLineCondition({||!Empty((cAliasQry)->RA_CC)})
	EndIf
EndIf
oSectDet:SetLineCondition({||fAcumValores(@oSectDet,cCodigos)})

//-- Define o total da regua da tela de processamento do relatorio
cCountQ := " SELECT COUNT(*) NRECS FROM ( "+ SUBSTR(GetLastQuery()[2],1,At("ORDER BY",GetLastQuery()[2])-1) + ") Y"
dbUseArea(.T., 'TOPCONN', TcGenQry(,,cCountQ), 'QTREGIS', .F., .F. ) 
oReport:SetMeter(QTREGIS->NRECS)  
QTREGIS->( dbCloseArea() ) 

If nOrdem == 1 .Or. nOrdem == 2
    oSectDet:Print()
ElseIf nOrdem == 7 .Or. nOrdem == 8
	If nSinAna == 1	//Analitico
		oSectHead:Print()
	Else			//Sintetico
		oSectSubHd:Print()
	EndIf
Else
	If nSinAna == 1	//Analitico
		oSectHead:Print()
	Else			//Sintetico
		oSectDet:Print()
	EndIf
EndIf


RestArea(aAreaRep)
	        
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gp103RAjustaSx1³ Autor ³ Tania Bronzeri   ³ Data ³08/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta SX1                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Folha Mexico                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gp103RAjustaSx1()

Local aRegs		:= {}
Local aHelp		:= {}
Local aHelpE	:= {}
Local aHelpI	:= {}   
Local cHelp		:= ""

aHelp := {	"Informe intervalo de filiais que ",;
			"deseja considerar para impressão ",;
			"do relatório." }
aHelpE:= {	"Informe el intervalo de sucursales ",;
			"que desea considerar para imprimir ",;
			"el informe." }
aHelpI:= {	"Enter the branch interval to be ",;
			"considered for the report printing." }
cHelp := ".RHFILIAL."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol Pergunta Ingles Variavel Tipo Tamanho Decimal Presel GSC   Valid  Var01      Def01 DefSPA1 DefEng1 Cnt01       Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"01" ,"Filial ?"         ,"¿Sucursal ?"    ,"Branch ?"     ,"MV_CH1","C" ,99     ,0     ,0     ,"R"  ,""    ,"MV_PAR01",""   ,""     ,""     ,"RA_FILIAL",""  ,""   ,""     ,""     ,""   ,""   ,""   ,""    ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"XM0",""    ,"S"  ,""     ,""      ,""      ,cHelp})


aHelp := {	"Informe intervalo de Centros de Custo ",;
			"que deseja considerar para impressão ",;
			"do relatório." }
aHelpE:= {	"Informe el intervalo de centros de ",;
			"costo que desea considerar para ",;
			"imprimir el informe." }
aHelpI:= {	"Enter Cost Center range considered ",;
			"for printing report." }
cHelp := ".RHCCUSTO."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol   Pergunta Ingles Variavel Tipo Tamanho  Decimal Presel  GSC   Valid   Var01      Def01 DefSPA1  DefEng1  Cnt01   Var02  Def02  DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3  GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"02" ,"Centro de Custo ?","¿Centro de Costo ?","Cost Center?","MV_CH2","C" ,99      ,0      ,0     ,"R"  ,""     ,"MV_PAR02",""    ,""      ,""     ,"RA_CC",""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"CTT","004"  ,"S"  ,""      ,""      ,""     ,cHelp})


aHelp := {	"Informe intervalo de Departamentos ",;
			"que deseja considerar para impressão ",;
			"do relatório." }
aHelpE:= {	"Informe intervalo de departamentos ",;
			"que desea considerar para impresion ",;
			"del informe." }
aHelpI:= {	"Enter the Department range to be ",;
			"considered for printing the report." }
cHelp := ".RHDEPTO."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel Tipo Tamanho  Decimal Presel  GSC   Valid   Var01      Def01 DefSPA1  DefEng1  Cnt01      Var02  Def02  DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3  GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"03" ,"Departamento ?"  ,"¿Departamento ?","Department ?" ,"MV_CH3","C" ,99      ,0      ,0     ,"R"  ,""     ,"MV_PAR03",""    ,""      ,""     ,"RA_DEPTO",""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"SQB","022" ,"S"  ,""      ,""      ,""     ,cHelp})


aHelp := {	"Informe intervalo de matrículas que ",;
			"deseja considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el intervalo de matriculas ",;
			"que desea considerar para imprimir ",;
			"el informe." }
aHelpI:= {	"Enter the registration interval to be ",;
			"considered to print the report." }
cHelp := ".RHMATRIC."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles  Variavel  Tipo  Tamanho Decimal Presel GSC   Valid   Var01      Def01  DefSPA1  DefEng1  Cnt01   Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3     GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"04" ,"Matrícula ?"     ,"¿Matricula ?"   ,"Registration?" ,"MV_CH4" ,"C"  ,99     ,0     ,0     ,"R"  ,""     ,"MV_PAR04",""    ,""      ,""     ,"RA_MAT",""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"SRA05",""    ,"S" ,""      ,""      ,""       ,cHelp})


aHelp := {	"Informe intervalo de nomes de funcio-",;
			"nários que deseja considerar para im-",;
			"pressão do relatório." }
aHelpE:= {	"Informe el intervalo de nombres de ",;
			"empleados que desea considerar para ",;
			"imprimir el informe." }
aHelpI:= {	"Enter the employee names interval ",;
			"to be considered to print the report." }
cHelp := ".RHNOME."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol  Pergunta Ingles  Variavel  Tipo Tamanho Decimal Presel GSC   Valid   Var01      Def01  DefSPA1  DefEng1 Cnt01     Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05  Def05 DefSpa5 DefEng5 Cnt05 XF3 GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"05" ,"Nome ?"           ,"¿Nombre?"        ,"Name?"         ,"MV_CH5" ,"C" ,99     ,0     ,0     ,"R"  ,""     ,"MV_PAR05",""    ,""      ,""     ,"RA_NOME",""    ,""   ,""     ,""     ,""  ,""   ,""   ,""     ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""    ,""    ,""     ,""   ,"" ,""    ,"S"   ,""     ,""      ,""      ,cHelp})


aHelp := {	"Informe ou Selecione as Situações ",;
			"dos Funcionários para Filtro dos ",;
			"dados." }
aHelpE:= {	"Informe o seleccione las situaciones ",;
			"de los empleados para filtrar los datos." }
aHelpI:= {	"Enter or select the employees´ status ",;
			"to filter the data." }
cHelp := ".RHSITUA."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol  Pergunta Ingles  Variavel  Tipo  Tamanho Decimal Presel  GSC  Valid         Var01      Def01  DefSPA1  DefEng1  Cnt01  Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"06" ,"Situações ?"      ,"¿Situaciones ?"  ,"Status?"       ,"MV_CH6" ,"C"  ,6      ,0     ,0      ,"G" ,"fSituacao()","MV_PAR06",""    ,""      ,""     ,""    ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""      ,""      ,""      ,cHelp})


aHelp := {	"Informe ou Selecione as Categorias ",;
			"dos Funcionários para Filtro dos dados." }
aHelpE:= {	"Informe o seleccione las categorias ",;
			"de los empleados en el filtro de los ",;
			"datos." }
aHelpI:= {	"Indicate or select the employees ",;
			"categories to filter the data." }
cHelp := ".RHCATEG."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel Tipo Tamanho  Decimal Presel  GSC   Valid          Var01      Def01 DefSPA1  DefEng1  Cnt01  Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"07" ,"Categorias ?"    ,"¿Categorias ?"  ,"Classes?"     ,"MV_CH7","C" ,18      ,0      ,0     ,"G"  ,"fCategoria()","MV_PAR07",""    ,""      ,""     ,""   ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""     ,""      ,""      ,cHelp})


aHelp := {	"Informe se deseja que o Relatório",;
			"seja impresso de Forma Analítica",;
			"onde será descriminado com detalhes",;
			"ou Sintético, onde será descriminado",;
			"Resumidamente." }
aHelpE:= {	"Informe si desea que el informe se",;
		    "imprima de forma analitica, con ",;
		    "detalles o sintetico, resumido." }
aHelpI:= {	"Indicate if you want the report to",;
			"be printed in Detailed or ",;
			"Summarized way." }
cHelp := ".RHTPREL."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol    Pergunta Ingles      Variavel Tipo Tamanho Decimal Presel GSC Valid        Var01      Def01       DefSPA1     DefEng1    Cnt01 Var02 Def02       DefSpa2      DefEng2      Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3 GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"08" ,"Tipo de Relação ?","¿Tipo de Detalle ?","Relationship Type?","MV_CH8","C" ,1      ,0      ,1    ,"C","NaoVazio()","MV_PAR08","Analítico","Analitico","Detailed",""   ,""   ,"Sintético","Sintetico","Summarized",""   ,""   ,""   ,""     ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""    ,""   ,"" ,""    ,"S"  ,""      ,""      ,""      ,cHelp})


aHelp := {	"Informe o Processo que deseja ",;
			"considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el Proceso que desea considerar ",;
			"para impresion del informe." }
aHelpI:= {	"Enter the Process to be considered for ",;
			"printing the report." }
cHelp := ".RHPROCES."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel  Tipo  Tamanho Decimal Presel GSC   Valid   Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"09" ,"Processo ?"      ,"¿Proceso ?"     ,"Process ?"    ,"MV_CH9" ,"C"  ,5      ,0     ,0     ,"G"  ,""     ,"MV_PAR09",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCJ",""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe o Período que deseja ",;
			"considerar para impressão do ",;
			"relatório, no formato AAAAMM." }
aHelpE:= {	"Informe el periodo, en formato ",;
			"AAAAMM, para impresion del informe." }
aHelpI:= {	"Enter the Period to be considered for ",;
			"printing the report, in the format ",;
			"AAAAMM." }
cHelp := ".RHPERPAG."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel  Tipo  Tamanho Decimal Presel GSC   Valid               Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"10" ," Período  ? "       ,"¿Periodo ?"     ,"Period ?"     ,"MV_CHA" ,"C"  ,6      ,0     ,0     ,"G"  ,"PagRot('11','12')","MV_PAR10",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH",""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe o Número do Pagamento que ",;
			"deseja considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el numero de pago que desea ",;
			"considerar para impresion del informe." }
aHelpI:= {	"Enter the Payment Number to be considered ",;
			"for printing the report." }
cHelp := ".RHNUMPAG."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues   Pergunta Espanhol Pergunta Ingles      Variavel Tipo Tamanho Decimal Presel GSC   Valid Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3     GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"11" ,"Número Pagamento ?","¿Numero Pago ?" ,"Numero Pagamento ?","MV_CHB","C" ,2      ,0     ,0     ,"G"  ,""   ,"MV_PAR11",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH01",""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe o Roteiro de Cálculo que ",;
			"deseja considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el Procedimiento que desea ",;
			"considerar para impresion del informe." }
aHelpI:= {	"Enter the Roteiro to be considered ",;
			"for printing the report." }
cHelp := ".RHROTEIR."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues     Pergunta Espanhol  Pergunta Ingles Variavel Tipo Tamanho Decimal Presel GSC   Valid Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"12" ,"Roteiro de Cálculo ?","¿Procedimiento ?","Roteiro ?"    ,"MV_CHC","C" ,3      ,0     ,0     ,"G"  ,""   ,"MV_PAR12",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"SRY",""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Selecione os Códigos das Verbas que ",;
			"serão utilizadas para Filtro dos dados." }
aHelpE:= {	"Seleccione los codigos de los ",;
			"recursos que se utilizaran para ",;
			"filtrar los datos."} 
aHelpI:= {	"Select the codes of the allocated ",;
			"amounts that will be used to filter ",;
			"the data." }
cHelp := ".RHVERBA."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo Ordem Pergunta Portugues  Pergunta Espanhol       Pergunta Ingles      Variavel Tipo Tamanho Decimal Presel GSC Valid                 Var01      Def01 DefSPA1 DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3 GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"13","Verbas a Listar ?","¿Conceptos a Listar ?","Lista de Verbas ?" ,"MV_CHD","C" ,33     ,0     ,0     ,"G","fVerbas(Nil,Nil,11)","MV_PAR13",""   ,""     ,""     ,""   ,""   ,""  ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""    ,""     ,""   ,"" ,""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe se deseja imprimir o total ",;
			"da Empresa." }
aHelpE:= {	"Informe si desea imprimir el total ",;
			"de la empresa." }
aHelpI:= {	"Informe se deseja imprimir o total ",;
			"da Empresa." }
cHelp := ".RHTOTEMP."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues      Pergunta Espanhol        Pergunta Ingles        Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01      Def01 DefSPA1  DefEng1  Cnt01  Var02  Def02  DefSpa2  DefEng2  Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"14" ,"Lista Total Empresa ?","¿Lista Total Empresa ?","Company Total List ?","MV_CHE" ,"C" ,1      ,0     ,1      ,"C"  ,"NaoVazio()","MV_PAR14","Sim","Si"    ,"Yes"   ,""    ,""    ,"Não","No"    ,"No"    ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe se deseja imprimir os totais/",;
			"líquidos das vebas selecionadas." }
aHelpE:= {	"Informe si desea imprimir los totales/",;
			"netos de los conceptos seleccionados. " }
aHelpI:= {	"Informe se deseja imprimir os totais/",;
			"líquidos das vebas selecionadas." }
cHelp := ".GPE103R15."
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues          Pergunta Espanhol            Pergunta Ingles             Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01      Def01 DefSPA1  DefEng1  Cnt01  Var02  Def02  DefSpa2  DefEng2  Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"15" ,"Lista Totais / Líquidos ?","¿Lista Totais / Líquidos ?","Lista Totais / Líquidos ?","MV_CHF" ,"C" ,1      ,0      ,1      ,"C" ,"NaoVazio()","MV_PAR15","Sim","Si"    ,"Yes"   ,""    ,""    ,"Não","No"    ,"No"    ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp   ,aHelpI   ,aHelpE  ,cHelp})


If lUsaArqui
	aHelp := {	"Informe o código da Visão que deseja ",;
				"considerar para habilitar a impressão ",;
				"pela Arquitetura Organizacional." }
	aHelpE:= {	"Informe el código de la Vision que  ",;
				"desea considerar para habilitar la  ",;
				"impression por Arq. Organizacional." }
	aHelpI:= {	"Informe o código da Visão que deseja ",;
				"considerar para habilitar a impressão ",;
				"pela Arquitetura Organizacional." }
	cHelp := ".RHVISAO."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol    Pergunta Ingles     Variavel Tipo Tamanho Decimal Presel GSC   Valid                          Var01      Def01 DefSPA1 DefEng1 Cnt01  Var02  Def02 DefSpa2 DefEng2  Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3     GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp      ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Aadd(aRegs,{cPerg,"16" ,"Código da Visão ?","¿Código de la Visión ?","Código da Visão ?","MV_CHG","C" ,6      ,0      ,0    ,"G"  ,"Vazio() .Or. ExistCpo('RDK')","MV_PAR16",""   ,""     ,""     ,""    ,""    ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""    ,""   ,""   ,""   ,""     ,""     ,""  ,"RDKFOL",""   ,"S"  ,""      ,""       ,""      ,cHelp})

EndIf

	aHelp := {	"Informe o código do Departamento inicial ",;
				"para ponto de partida da impressão pela ",;
				"Arquitetura Organizacional." }
	aHelpE:= {	"Informe el código del Departamento inicial ",;
				"para punto de partida de la impression por ",;
				"Arquitectura Organizacional." }
	aHelpI:= {	"Informe o código do Departamento inicial ",;
				"para ponto de partida da impressão pela ",;
				"Arquitetura Organizacional." }
	cHelp := ".RHDEPORG."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³           Grupo  Ordem Pergunta Portugues         Pergunta Espanhol           Pergunta Ingles            Variavel Tipo Tamanho Decimal Presel GSC   Valid Var01      Def01 DefSPA1 DefEng1 Cnt01  Var02  Def02 DefSpa2 DefEng2  Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3      GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp      ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Aadd(aRegs,{cPerg,"17" ,"Código do Departamento ?","¿Código del Departamento ?","Código do Departamento ?","MV_CHH","C" ,9      ,0      ,0    ,"G"  ,""   ,"MV_PAR17",""   ,""     ,""     ,""    ,""    ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""    ,""   ,""   ,""   ,""     ,""     ,""  ,"RD4FOL",""   ,"S"  ,""       ,""       ,""     ,cHelp})
       	
ValidPerg(aRegs,"GPE103R",.T.)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fAcumValores() ³ Autor ³ Tania Bronzeri   ³ Data ³27/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Acumula os valores das Verbas selecionadas.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Folha Mexico                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fAcumValores(oSection1,cCodigos)
Local aArea 	:= GetArea()
Local cPd		:= ""
Local cTpCod	:= ""	//Sinal - Retorna 1,2,3 ou 4
Local cTpval	:= ""	//Status - Retorna H,D ou V
Local nCont		:= 0	    
Local lRet		:= .T.
nTotLiq			:= 0
           
For nCont	:= 1 to Len(Alltrim(cCodigos)) Step 3
	cPd		:= Substr(cCodigos,nCont,3)
	oSection1:Cell(cPd):SetValue((cAliasQry)->&("V"+cPd))
	cTpCod	:= PosSrv(cPd,(cAliasQry)->RA_FILIAL,"RV_TIPOCOD")	//Retorna 1,2,3 ou 4
	cTpval	:= PosSrv(cPd,(cAliasQry)->FILIAL   ,"RV_TIPO")	//Retorna H,D ou V

	//If cTpval <> "H" .And. cTpval <> "D"
		If cTpCod == "1"
			nTotLiq	+= (cAliasQry)->&("V"+cPd)
		ElseIf cTpCod == "2"
			nTotLiq -= (cAliasQry)->&("V"+cPd)			
		EndIf
	//EndIf
Next

If nSinAna == 1
	If cRepete == ((cAliasQry)->RA_FILIAL + (cAliasQry)->RA_MAT)
		lRepete	:= .T.
	Else
		lRepete := .F.
		cRepete := ((cAliasQry)->RA_FILIAL + (cAliasQry)->RA_MAT)
	EndIf                 
EndIf
                                   
If nSinAna == 2	//Sintetico
	If nOrdem == 3 .Or. nOrdem == 4
		oSection1:Cell("RA_CC"):SetValue((cAliasQry)->RA_CC)
		oSectHead:Disable() 
		oSection1:SetHeaderSection(.F.)
	ElseIf nOrdem == 5 .Or. nOrdem == 6
		oSection1:Cell("RA_DEPTO"):SetValue((cAliasQry)->RA_DEPTO)
		oSectHead:Disable() 
		oSection1:SetHeaderSection(.F.)
	ElseIf nOrdem == 7 .Or. nOrdem == 8
		oSection1:Cell("RA_CC"):SetValue((cAliasQry)->RA_CC)
		oSectHead:Disable() 
	ElseIf (cPaisLoc $ "COL/COS/MEX/DOM") .AND. (nOrdem == 9 .Or. nOrdem == 10)
		oSection1:Cell("RA_KEYLOC"):SetValue((cAliasQry)->RA_KEYLOC)
		oSectHead:Disable() 
		oSection1:SetHeaderSection(.F.)
	ElseIf (cPaisLoc $ "MEX/COS") .AND. (nOrdem == 11 .Or. nOrdem == 12)
		oSection1:Cell("RA_CODRPAT"):SetValue((cAliasQry)->RA_CODRPAT)
		oSectHead:Disable() 
		oSection1:SetHeaderSection(.F.)
	EndIf
EndIf

RestArea(aArea)
Return lRet                


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ fQueryVisao   ³ Autor ³ Tania Bronzeri        ³ Data ³19/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Pesquisa Visao / Departamento para a Arquitetura Organizacional.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER103                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fQueryVisao() 

Local aArea		:= GetArea()
Local aChave	:= array(2)
Local cQuery 	:= ""
Local cQryAlias	:= GetNextAlias()

dbSelectArea("RD4")
dbCloseArea()               
cQuery := "SELECT RD4.RD4_CHAVE, RD4.RD4_FILIDE FROM " + RetSqlName("RD4") + " RD4 "
cQuery += "INNER JOIN " + RetSqlName("RDK") + " RDK "
cQuery += "ON RD4_CODIGO = RDK_CODIGO AND RD4_FILIAL = RDK_FILIAL "
cQuery += "WHERE RD4_CODIDE = '" + cCodDepto + "' AND RDK_HIERAR = '1' AND RDK_CODIGO = '" + cCodVisao + "' "
cQuery += "AND RD4.D_E_L_E_T_ <> '*' AND RDK.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQryAlias,.T.,.T.)

aChave[1]	:= (cQryAlias)->RD4_FILIDE
aChave[2]	:= (cQryAlias)->RD4_CHAVE

(cQryAlias)->(DbCloseArea())

RestArea( aArea )

Return aChave

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ AjustSX1	     ³ Autor ³ Igor Franzoi		     ³ Data ³08/12/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Ajuste SX1 para consulta da matricula do funcionario			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER103                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustSX1()

Local aArea := GetArea()

dbSelectArea("SX1")
dbSetOrder(1)

If SX1->(dbSeek("GPE103R   "+"04"))
	If ( SX1->X1_F3 != "SRA05" )
		RecLock("SX1",.F.)
			SX1->X1_F3 := "SRA05"
		SX1->(MsUnlock())
	EndIf
EndIf

RestArea(aArea)

Return (Nil)