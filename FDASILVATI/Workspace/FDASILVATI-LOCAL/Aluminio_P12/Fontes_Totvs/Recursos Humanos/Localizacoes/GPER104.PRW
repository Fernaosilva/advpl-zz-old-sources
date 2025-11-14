#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER104.CH"
#INCLUDE "Report.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER104   ºAutor  ³Tania Bronzeri      º Data ³ 10/09/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de Incidencias por Funcionario.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Folha de pagamento  - Mexico                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³ Data     ³ BOPS   | Motivo da Alteracao                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºValdeci Lira³30/05/2008³--------|Ordens que continham quebras por Centroº±±
±±º            ³          ³        |de Custo Cadastro foram alteradas para º±±
±±º            ³          ³        |Centro de Custo Movimento e otimizado oº±±
±±º            ³          ³        |desempenho do relatorio                º±±
±±ºErika K.    ³ 02/06/08 ³--------| Alteracao de nome do pergunte para comº±±
±±º            ³          ³        | patibilizar dicionarios Mexico e R1.2.º±±
±±ºFrancisco Jr³ 28/12/09 ³--030370|Compatibilizar fonte com Versao Corpo- º±±
±±º            ³          ³    2009|rativa.                                º±± 
±±ºRaquel Hager³ 21/05/12 ³00011236|Declaracao da var. cCond  para funcao  º±±
±±º            ³          ³    2012|F3 filtrar so periodos fechados. Alteraº±±  
±±º            ³          ³        |cao na captura de filial alias SRV.    º±±
±±ºRaquel Hager³ 30/05/12 ³00011236|Declaracao da var. cCond  para funcao  º±±
±±º            ³          ³    2012|F3 filtrar so periodos abertos. Altera º±±  
±±º            ³          ³        |cao no AjustaSX1 para nova ordem das   º±±   
±±º            ³          ³        |perguntas para o MEX. Declaracao da    º±± 
±±º            ³          ³        |var cRot para gpRCHFiltro F3 RCH.      º±± 
±±ºAdemar Jr.  ³17/11/2012³Req.    ³BRA-Utilizacao do mv_par17 em cCodDeptoº±±
±±º            ³          ³RHU210  ³independente do MV_ORGCFG.             º±±
±±ºM. Silveira ³07/03/2013³TGREY5  ³Ajuste na validacao das perguntas para º±±
±±º            ³          ³        ³a Argentina.                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPER104()

Local	oReport   
Local	aArea 		:= GetArea()
Private cPerg		:= "GPE104R"     
Private cCond       := "1" // Seta variavel para funcao gpRCHFiltro utilizada na pergunta Periodo, para mostrar apenas periodos fechados

Private aOrd		:={	OemToAnsi(STR0004)+"+"+OemToAnsi(STR0003)													,;//1 - "Matricula + "Incidências"	
						OemToAnsi(STR0006)+"+"+OemToAnsi(STR0003)													,;//2 - "Nome + "Incidências"
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0003)							,;//3 - "C.Custo + Matrícula + "Incidências"
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0003)							,;//4 - "C.Custo + Nome + "Incidências"
						OemToAnsi(STR0007)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0003)							,;//5 - "Depto + Matricula + "Incidências"
						OemToAnsi(STR0007)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0003) 							,;//6 - "Depto + Nome + "Incidências"
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0003)	,;//7 - "C.Custo + Depto + Matrícula + Incidências"
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0003)	,;//8 - "C.Custo + Depto + Nome + Incidências"
						OemToAnsi(STR0035)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0003)							,;//9 - "Loc.Pago + Matricula + Incidências"	
						OemToAnsi(STR0035)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0003)							,;//10 - "Loc.Pago + Nome + Incidências"	
						OemToAnsi(STR0038)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0003)							,;//11 - "Reg. Patronal + Matricula + Incidências"	
						OemToAnsi(STR0038)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0003)							,;//12 - "Reg. Patronal + Nome + Incidências"	
						OemToAnsi(STR0013)+"+"+OemToAnsi(STR0003)													; //13 - "Verba + "Incidências"
					  }	
					
Private cProcesso	:= ""
Private cPeriodo	:= ""
Private cPagamento	:= ""
Private cRoteiro	:= ""
Private cRot        := ""
Private cHDV		:= ""	//Horas / Dias / Valores
Private cPDB		:= ""	//Proventos / Descontos / Bases
Private cAliasQry	:= ""
Private cTitulo		:= OemToAnsi(STR0012)	//"Incidências por Funcionário"
Private nOrdem		:= 1
Private nSinAna   	:= 0
Private lUsaArqui	:= Iif(GetMv("MV_ORGCFG",,"0")=="0",.F.,.T.)	// 0-Nao utiliza	1-Utiliza Postos e Deptos	2-Utiliza so Deptos.

If (cPaisLoc $ "MEX/COS/ARG")
	AjustSX1()     
EndIf
Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

RestArea( aArea )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ReportDef  ³ Autor ³ Tania Bronzeri        ³ Data ³10/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Incidencias por Funcionario.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER104                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()

Local oReport 
Local oSecFun 
Local oSecInc      
Local oSecNom
Local oSecCtt
Local oSecSqb 
Local oSecSrv
Local oSecProc  
Local cDesc1	:= OemToAnsi(STR0001) + OemToAnsi(STR0008) + OemToAnsi(STR0002)
					//"Relatorio de Incidências por Funcionário"  
					//"Imprime a Relação das Incidências por Funcionário no Período." 
					//"Ser  impresso de acordo com os parametros solicitados pelo usu rio."
					
Local cTitulo	:= OemToAnsi(STR0012)	//"Incidências por Funcionário"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao dos componentes de impressao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE REPORT oReport NAME "GPER104" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| R104Imp(oReport)} DESCRIPTION cDesc1	

	oReport:SetTotalInLine(.F.)     // para totalizar em linhas
	oReport:nFontBody	:= 8
	oReport:SetDynamic()

	DEFINE SECTION oSecFun OF oReport TITLE OemToAnsi(STR0011) TABLES "SRA", "SQB" ORDERS aOrd	//"Filial / Funcionário"

		DEFINE CELL NAME "RA_FILIAL"  OF oSecFun ALIAS "SRA"
		DEFINE CELL NAME "FILIAL" 	  OF oSecFun TITLE " - " SIZE 30 BLOCK {||fDesc("SM0",(cAliasQry)->RA_FILIAL,"M0_FILIAL")}	//Filial
		DEFINE CELL NAME "RA_CC"      OF oSecFun ALIAS "SRA" 
		DEFINE CELL NAME "RA_DEPTO"   OF oSecFun ALIAS "SRA"
		DEFINE CELL NAME "QB_DESCRIC" OF oSecFun ALIAS "SQB"
		DEFINE CELL NAME "RA_MAT"     OF oSecFun ALIAS "SRA" 
		DEFINE CELL NAME "RA_NOME"    OF oSecFun ALIAS "SRA"

		DEFINE CELL NAME "RA_HRSMES"   OF oSecFun ALIAS "SRA" 
		DEFINE CELL NAME "RA_SALARIO"  OF oSecFun ALIAS "SRA" 

		oSecFun:SetLineStyle()  
		oSecFun:SetCols(3)
		oSecFun:SetTotalInLine(.F.)
		oSecFun:Cell("QB_DESCRIC"):SetCellBreak(.T.)
		oSecFun:Disable()
		oSecFun:SetDynamicKey(OemToAnsi(STR0004))	//"Matrícula"        


	DEFINE SECTION oSecInc OF oReport TITLE OemToAnsi(STR0027) TABLES "RGB", "SRV", "SRA"	//Verbas do Funcionário

		DEFINE CELL NAME "RA_FILIAL" 	OF oSecInc ALIAS "SRA"
		DEFINE CELL NAME "RA_MAT" 		OF oSecInc ALIAS "SRA"
		DEFINE CELL NAME "RA_NOME"		OF oSecInc ALIAS "SRA"

		DEFINE CELL NAME "PD"     OF oSecInc TITLE OemToAnsi(STR0009) SIZE 03	PICTURE "@!"	; 	//"Cod."
			BLOCK {||Upper((cAliasQry)->RGB_PD)}		
		DEFINE CELL NAME "DESC"   OF oSecInc TITLE OemToAnsi(STR0026) SIZE 20	PICTURE "@!" 	;	//"Descrição"
			BLOCK {|| Left((cAliasQry)->RV_DESC,20)}
		DEFINE CELL NAME "HORAS"  OF oSecInc TITLE OemToAnsi(STR0022) SIZE 08 PICTURE "@E 999,999.99"	;	//"Horas"
			BLOCK {||Iif(cHDV=="H",(cAliasQry)->RGB_HORAS,0)}
		DEFINE CELL NAME "DIAS"   OF oSecInc TITLE OemToAnsi(STR0023) SIZE 08 PICTURE "@E 999,999.99"	;	//"Dias"
			BLOCK {||Iif(cHDV=="D",(cAliasQry)->RGB_HORAS,0)}
		DEFINE CELL NAME "REFER"  OF oSecInc TITLE OemToAnsi(STR0019) SIZE 08 PICTURE "@E 999,999.99"	;	//"Referência"
			BLOCK {||Iif(cHDV<>"H" .And. cHDV<>"D",(cAliasQry)->RGB_HORAS,0)}
		DEFINE CELL NAME "PROVEN" OF oSecInc TITLE OemToAnsi(STR0024) SIZE 20 PICTURE "@E 99,999,999,999.99"	;	//"Provento"
			BLOCK {||Iif(cPDB=="1" .Or. cPDB=="3",(cAliasQry)->RGB_VALOR,0)}
		DEFINE CELL NAME "DESCON" OF oSecInc TITLE OemToAnsi(STR0025) SIZE 20 PICTURE "@E 99,999,999,999.99"	;	//"Desconto"
			BLOCK {||Iif(cPDB=="2" .Or. cPDB=="4",(cAliasQry)->RGB_VALOR,0)}
		DEFINE CELL NAME "SINAL"  OF oSecInc TITLE "."   BLOCK {||cPDB} PICTURE "@!"
		DEFINE CELL NAME "STATUS" OF oSecInc TITLE "HDV" BLOCK {||cHDV}

		oSecInc:Cell("HORAS" ):SetHeaderAlign("RIGHT")
		oSecInc:Cell("DIAS"  ):SetHeaderAlign("RIGHT")
		oSecInc:Cell("PROVEN"):SetHeaderAlign("RIGHT")
		oSecInc:Cell("DESCON"):SetHeaderAlign("RIGHT")
		oSecInc:Cell("SINAL" ):Disable()  
		oSecInc:Cell("STATUS"):Disable()
		oSecInc:Cell("RA_FILIAL"):Disable()
		oSecInc:Cell("RA_MAT"   ):Disable()
		oSecInc:Cell("RA_NOME"  ):Disable()
		oSecInc:SetTotalInLine(.F.)
		oSecInc:SetLineCondition({|| cPDB:=(cAliasQry)->RV_TIPOCOD, cHDV:=(cAliasQry)->RV_TIPO })
		oSecInc:Disable()
		oSecInc:SetDynamicKey(OemToAnsi(STR0003))	//"Incidências"
                                      
                                     
	DEFINE SECTION oSecProc OF oReport TITLE OemToAnsi(STR0031) TABLE "SRA" ORDERS aOrd	PAGE HEADER	//Processo / Periodo

		DEFINE CELL NAME "PROCESSO"   OF oSecProc TITLE OemToAnsi(STR0014) SIZE 5 BLOCK {||cProcesso} 		//Processo: 
		DEFINE CELL NAME "PERIODO" 	  OF oSecProc TITLE OemToAnsi(STR0015) SIZE 6 BLOCK {||cPeriodo}					//Periodo: 
		DEFINE CELL NAME "PAGAMENTO"  OF oSecProc TITLE OemToAnsi(STR0016) SIZE 2 BLOCK {||cPagamento} 					//Pagamento:
		DEFINE CELL NAME "ROTEIRO"    OF oSecProc TITLE OemToAnsi(STR0017) SIZE 3 BLOCK {||cRoteiro}					//Roteiro:
    
		oSecProc:SetLineStyle()  
		oSecProc:Cell("ROTEIRO"):SetCellBreak(.T.)
		

	DEFINE SECTION oSecNom OF oReport TITLE OemToAnsi(STR0011) TABLES "SRA", "SQB" ORDERS aOrd	//"Filial / Funcionário"

		DEFINE CELL NAME "RA_FILIAL"  OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "FILIAL" 	  OF oSecNom TITLE " - " SIZE 30 BLOCK {||fDesc("SM0",(cAliasQry)->RA_FILIAL,"M0_FILIAL")}	//Filial
		DEFINE CELL NAME "RA_CC"      OF oSecNom ALIAS "SRA" 
		DEFINE CELL NAME "RA_DEPTO"   OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "QB_DESCRIC" OF oSecNom ALIAS "SQB"
		DEFINE CELL NAME "RA_NOME"    OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "RA_MAT"     OF oSecNom ALIAS "SRA" 

		DEFINE CELL NAME "RA_HRSMES"   OF oSecNom ALIAS "SRA" 
		DEFINE CELL NAME "RA_SALARIO"  OF oSecNom ALIAS "SRA" 

		oSecNom:SetLineStyle()  
		oSecNom:SetTotalInLine(.F.)
		oSecNom:Cell("QB_DESCRIC"):SetCellBreak(.T.)
		oSecNom:Disable()
		oSecNom:SetDynamicKey(OemToAnsi(STR0006))	//"Nome"


	DEFINE SECTION oSecCtt OF oReport TABLES "CTT" ORDERS aOrd TITLE OemToAnsi(STR0020) TOTAL IN COLUMN // "Centro de Custo"
		
		DEFINE CELL NAME "CTT_FILIAL" 	OF oSecCtt ALIAS "CTT"
		DEFINE CELL NAME "CTT_CUSTO"   	OF oSecCtt ALIAS "CTT" 

		oSecCtt:Disable()
		oSecCtt:SetLineStyle()  
		oSecCtt:SetDynamicKey(OemToAnsi(STR0005))	//"C.Custo"


	DEFINE SECTION oSecSqb OF oReport TABLES "SQB" ORDERS aOrd TITLE OemToAnsi(STR0021) TOTAL IN COLUMN // "Departamento"
		
		DEFINE CELL NAME "QB_FILIAL" 	OF oSecSqb ALIAS "SQB"
		DEFINE CELL NAME "QB_DEPTO"   	OF oSecSqb ALIAS "SQB"
		DEFINE CELL NAME "QB_DESCRIC"	OF oSecSqb ALIAS "SQB"

		oSecSqb:Disable()
		oSecSqb:SetLineStyle()  
		oSecSqb:Cell("QB_FILIAL"):Disable()
		oSecSqb:SetDynamicKey(OemToAnsi(STR0007))	//"Depto."


	DEFINE SECTION oSecSrv OF oReport TABLES "SRV", "RGB" TITLE OemToAnsi(STR0013)	// "Verba"
		
		DEFINE CELL NAME "RV_COD" 		OF oSecSRV ALIAS "SRV" TITLE OemToAnsi(STR0013) BLOCK {|| (cAliasQry)->RGB_PD} 	// "Verba"
		DEFINE CELL NAME "RV_DESC"		OF oSecSRV ALIAS "SRV" BLOCK {|| Left((cAliasQry)->RV_DESC, 20)} 

		oSecSrv:SetLineStyle()
		oSecSrv:Disable()
		oSecSrv:SetDynamicKey(OemToAnsi(STR0013))	//"Verba" 

		
	DEFINE SECTION oSecRgc OF oReport TABLES "RGC" ORDERS aOrd TITLE OemToAnsi(STR0034) TOTAL IN COLUMN // "Localidade Pagamento"
		
		DEFINE CELL NAME "RGC_FILIAL" 	OF oSecRgc ALIAS "RGC"
		DEFINE CELL NAME "RGC_KEYLOC"  	OF oSecRgc ALIAS "RGC"
		DEFINE CELL NAME "RGC_DESLOC"	OF oSecRgc ALIAS "RGC"

		oSecRgc:SetLineStyle()                                                         	
		oSecRgc:Cell("RGC_FILIAL"):Disable()
		oSecRgc:Disable()
		oSecRgc:SetDynamicKey(OemToAnsi(STR0035))	//"Loc.Pago"

	DEFINE SECTION oSecRco OF oReport TABLES "RCO" ORDERS aOrd TITLE OemToAnsi(STR0037) TOTAL IN COLUMN // "Registro Patronal"
		
		DEFINE CELL NAME "RCO_FILIAL" 	OF oSecRco ALIAS "RCO"
		DEFINE CELL NAME "RCO_CODIGO"  	OF oSecRco ALIAS "RCO"
		DEFINE CELL NAME "RCO_NREPAT"	OF oSecRco ALIAS "RCO"
		DEFINE CELL NAME "RCO_NOME" 	OF oSecRco ALIAS "RCO"

		oSecRco:SetLineStyle()                                                         	
		oSecRco:Cell("RCO_FILIAL"):Disable()
		oSecRco:Disable()
		oSecRco:SetDynamicKey(OemToAnsi(STR0038))	//"Reg.Patronal"

Return(oReport)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ R104Imp    ³ Autor ³ Tania Bronzeri        ³ Data ³10/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Valores por Funcionario                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER104                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R104Imp(oReport)
Local oSectProc		:= oReport:Section(3)
Local oSectIncid	
Local oSectFunc
Local oSectCcus 
Local oSectDept 
Local oSectVerb 
Local oSectRgc 
Local oSectRco
Local cFiltro 		:= "" 
Local cFilPD		:= ""  
Local cSitQuery		:= ""
Local cCatQuery		:= ""
Local cVerQuery		:= ""
Local cIndCond		:= ""
Local cOrdem		:= ""
Local cDescrVerbas	:= ""
Local cTitFil		:= ""
Local cTitCC		:= ""
Local cTitDp		:= "" 
Local cTitPd		:= ""
Local cTitFun		:= ""
Local cSinal		:= ""
Local cStatus		:= "" 
Local cBrFil		:= ""
Local cBrCc			:= ""
Local cBrDep		:= ""
Local cAuxPrc		:= ""
Local cRProc		:= ""
Local cCountQ		:= ""
Local cCpoAdic		:= ""
Local cJoin			:= ""
Local cFilJoin		:= ""
Local cOrgJoin		:= ""
Local cNotDel		:= ""
Local cChaveArq		:= ""
Local nReg			:= 0
Local nCont			:= 0 
Local nExist		:= 0
Local nTamCod		:= 0
Local lQ			:= .T.
Local lShar			:= .T.
Local aChaveArq		:= array(2)
Local cVisaoDepto	:= ""

Private cCodVisao	:= ""
Private cCodDepto	:= ""
Private aVerbas		:= {}
Private aVerbasRet	:= {}
Private aVerbasSin	:= {}
Private nHrsMes		:= 0
Private nSalario	:= 0 

nOrdem		:= oReport:GetOrder()

If nOrdem == 1		//Matrícula
	oSectFunc 	:= oReport:Section(1)
	oSectIncid 	:= oReport:Section(2)
ElseIf nOrdem == 2	//Nome
	oSectFunc	:= oReport:Section(4)
	oSectIncid	:= oReport:Section(2)
ElseIf nOrdem == 3	//C.Custo + Matrícula
	oSectCcus:= oReport:Section(5)
	oSectCcus:SetLineStyle()
	oSectCcus:SetCharSeparator(": ")
	oSectFunc	:= oReport:Section(1)
	oSectIncid	:= oReport:Section(2) 
	oSectFunc:Cell("RA_FILIAL"):Disable()
	oSectFunc:Cell("RA_CC"    ):Disable()
	oSectFunc:Cell("FILIAL"   ):Disable()
	oSectFunc:SetLineStyle()
ElseIf nOrdem == 4	//C.Custo + Nome
	oSectCcus:= oReport:Section(5)
	oSectCcus:SetLineStyle()
	oSectCcus:SetCharSeparator(": ")
	oSectFunc	:= oReport:Section(4)
	oSectIncid	:= oReport:Section(2) 
	oSectFunc:Cell("RA_FILIAL"):Disable()
	oSectFunc:Cell("RA_CC"    ):Disable()
	oSectFunc:Cell("FILIAL"   ):Disable()
	oSectFunc:SetLineStyle()
ElseIf nOrdem == 5	//Depto + Matrícula
	oSectDept	:= oReport:Section(6)
	oSectFunc	:= oReport:Section(1)
	oSectIncid	:= oReport:Section(2) 
	oSectFunc:Cell("RA_FILIAL" ):Disable()
	oSectFunc:Cell("RA_DEPTO"  ):Disable()
	oSectFunc:Cell("QB_DESCRIC"):Disable()
	oSectFunc:Cell("FILIAL"    ):Disable()
	oSectFunc:Cell("RA_CC"     ):Disable()
	oSectDept:SetLineStyle()
	oSectFunc:SetLineStyle()
ElseIf nOrdem == 6	//Depto + Nome
	oSectDept	:= oReport:Section(6)
	oSectFunc	:= oReport:Section(4)
	oSectIncid	:= oReport:Section(2) 
	oSectFunc:Cell("RA_FILIAL" ):Disable()
	oSectFunc:Cell("RA_DEPTO"  ):Disable()
	oSectFunc:Cell("QB_DESCRIC"):Disable()
	oSectFunc:Cell("FILIAL"    ):Disable()
	oSectFunc:Cell("RA_CC"     ):Disable()
	oSectDept:SetLineStyle()
	oSectFunc:SetLineStyle()
ElseIf nOrdem == 7 //Centro Custo + Depto + Matricula + Incidencias
	oSectCcus:= oReport:Section(5)
	oSectCcus:SetLineStyle()
	oSectCcus:SetCharSeparator(": ")
	oSectDept	:= oReport:Section(6)
	oSectFunc	:= oReport:Section(1)
	oSectIncid	:= oReport:Section(2) 
	oSectFunc:Cell("RA_FILIAL"):Disable()
	oSectFunc:Cell("RA_DEPTO"):Disable()
	oSectFunc:Cell("QB_DESCRIC"):Disable()
	oSectFunc:Cell("RA_CC"    ):Disable()
	oSectFunc:Cell("FILIAL"   ):Disable()
	oSectFunc:SetLineStyle() 
ElseIf nOrdem == 8                       
	oSectCcus:= oReport:Section(5)
	oSectCcus:SetLineStyle()
	oSectCcus:SetCharSeparator(": ")
	oSectDept	:= oReport:Section(6)
	oSectFunc	:= oReport:Section(4)
	oSectIncid	:= oReport:Section(2) 
	oSectFunc:Cell("RA_FILIAL"):Disable()
	oSectFunc:Cell("RA_DEPTO"):Disable()
	oSectFunc:Cell("QB_DESCRIC"):Disable()
	oSectFunc:Cell("RA_CC"    ):Disable()
	oSectFunc:Cell("FILIAL"   ):Disable()
	oSectFunc:SetLineStyle()
ElseIf nOrdem == 9 
	//Loc.Pago + Matrícula
	oSectRgc:= oReport:Section(8)
	oSectRgc:SetLineStyle()
	oSectRgc:SetCharSeparator(": ")
	oSectFunc	:= oReport:Section(1)
	oSectIncid	:= oReport:Section(2) 
	oSectFunc:Cell("RA_FILIAL"):Disable()
	oSectFunc:Cell("RA_CC"    ):Disable()
	oSectFunc:Cell("FILIAL"   ):Disable()
	oSectFunc:SetLineStyle()
	oSectRgc:OnPrintLine({||oReport:SkipLine(), oReport:FatLine()})
ElseIf nOrdem == 10
	//Loc.Pago + Nome
	oSectRgc:= oReport:Section(8)
	oSectRgc:SetLineStyle()
	oSectRgc:SetCharSeparator(": ")
	oSectFunc	:= oReport:Section(4)
	oSectIncid	:= oReport:Section(2) 
	oSectFunc:Cell("RA_FILIAL"):Disable()
	oSectFunc:Cell("RA_CC"    ):Disable()
	oSectFunc:Cell("FILIAL"   ):Disable()
	oSectFunc:SetLineStyle()
	oSectRgc:OnPrintLine({||oReport:SkipLine(), oReport:FatLine()})  
ElseIf nOrdem == 11 
	//Reg.Patronal + Matrícula
	oSectRco:= oReport:Section(9)
	oSectRco:SetLineStyle()
	oSectRco:SetCharSeparator(": ")
	oSectFunc	:= oReport:Section(1)
	oSectIncid	:= oReport:Section(2) 
	oSectFunc:Cell("RA_FILIAL"):Disable()
	oSectFunc:Cell("RA_CC"    ):Disable()
	oSectFunc:Cell("FILIAL"   ):Disable()
	oSectFunc:SetLineStyle()
	oSectRco:OnPrintLine({||oReport:SkipLine(), oReport:FatLine()})
ElseIf nOrdem == 12
	//Reg.Patronal + Nome
	oSectRco:= oReport:Section(9)
	oSectRco:SetLineStyle()
	oSectRco:SetCharSeparator(": ")
	oSectFunc	:= oReport:Section(4)
	oSectIncid	:= oReport:Section(2) 
	oSectFunc:Cell("RA_FILIAL"):Disable()
	oSectFunc:Cell("RA_CC"    ):Disable()
	oSectFunc:Cell("FILIAL"   ):Disable()
	oSectFunc:SetLineStyle()
	oSectRco:OnPrintLine({||oReport:SkipLine(), oReport:FatLine()})
ElseIf nOrdem == 13	//Verba + Nome
	oSectVerb:= oReport:Section(7)
	oSectVerb:SetLineStyle()
	oSectIncid:= oReport:Section(2) 
	oSectIncid:AutoSize()
EndIf  

If nOrdem == 13
	oSectVerb:OnPrintLine({||oReport:SkipLine(),oReport:ThinLine()})
Else
	oSectFunc:OnPrintLine({||oReport:SkipLine(),oReport:ThinLine()})
EndIf

cSituacao   := mv_par06					
cCategoria 	:= mv_par07					
cProcesso	:= Iif(Empty(mv_par08),"",AllTrim(mv_par08))
cRoteiro	:= mv_par09
cPeriodo	:= mv_par10
cPagamento	:= mv_par11
cCodigos  	:= AllTrim(mv_par12)			// Codigos ( Verbas )
cCodigos  	+= AllTrim(mv_par13)		
lAllVerbas 	:= If(("*" $ AllTrim(mv_par12) .Or. "*" $ AllTrim(mv_par13)),.T.,.F.)		// Imprimir todas as verbas
lSalario  	:= If(mv_par14=1,.T.,.F.)		// Salario Cadastro
lImpEmpr  	:= If(mv_par15=1,.T.,.F.)		// Listar total empresa


If !(AllTrim(oReport:Title()) == cTitulo)
	cTitulo	:= oReport:Title()
Endif
   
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
	cOrgJoin	+= " ON SRA.RA_DEPTO = TVRD4.RD4_CODIDE "
	If !lShar
		cOrgJoin+= " AND SRA.RA_FILIAL = TVRD4.RD4_FILIDE "
	EndIf
	
	cVisaoDepto	:= OemToAnsi(STR0041) + AllTrim(cCodVisao) + " / " + OemToAnsi(STR0007) + AllTrim(cCodDepto)
					//"Visão: " ## "Depto.: "
					
	DEFINE CELL NAME "ARQORG"  OF oSectProc TITLE OemToAnsi(STR0040) SIZE 125  	;	//"Arquitetura Organizacional - " 
				BLOCK {|| cVisaoDepto }	

EndIf

If nOrdem == 1
	cTitulo += " - " + OemToAnsi(STR0004)	//Matrícula
ElseIf nOrdem == 2
	cTitulo += " - " + OemToAnsi(STR0006)	//Nome
EndIf		              
If nOrdem ==1 .Or. nOrdem ==2
	oSectFunc:Cell("RA_FILIAL" ):Enable()
	oSectFunc:Cell("FILIAL"    ):Disable()
	oSectFunc:Cell("RA_CC"     ):Enable() 
	oSectFunc:Cell("RA_DEPTO"  ):Enable()
	oSectFunc:Cell("QB_DESCRIC"):Enable()
	oSectFunc:SetCharSeparator(": ")
EndIf
If nOrdem <> 13
	oSectFunc:Cell("RA_MAT"    ):Enable()
	oSectFunc:Cell("RA_NOME"   ):Enable()
	If lSalario
		oSectFunc:Cell("RA_HRSMES" ):Enable()
		oSectFunc:Cell("RA_SALARIO"):Enable()
	Else
		oSectFunc:Cell("RA_HRSMES" ):Disable()
		oSectFunc:Cell("RA_SALARIO"):Disable()
	EndIf 

	DEFINE BREAK oBreakFun OF oSectFunc WHEN  oSectFunc:Cell("RA_MAT") TITLE OemToAnsi(STR0018) //"Total do Funcionário "
		DEFINE FUNCTION NAME "UTOTHORAS"  FROM oSectIncid:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
		DEFINE FUNCTION NAME "UTOTDIAS"   FROM oSectIncid:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
		DEFINE FUNCTION NAME "UPROVVALOR" FROM oSectIncid:Cell("PROVEN") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectIncid:Cell("SINAL" ):GetText() == "1" } 	//"Provento:"
		DEFINE FUNCTION NAME "UDESCVALOR" FROM oSectIncid:Cell("DESCON") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectIncid:Cell("SINAL" ):GetText() == "2" } 	//"Desconto:
		oBreakFun:OnBreak({|x,y|cTitFun:=OemToAnsi(STR0018)+" "+x})	//"Total do Funcionário"
    	oBreakFun:SetTotalText({||cTitFun})
    	oBreakFun:SetTotalInLine(.F.)                                                                
Endif

If nOrdem == 5 .Or. nOrdem == 6 .Or. nOrdem == 7 .Or. nOrdem == 8		//Departamento
	If nOrdem == 5 .Or. nOrdem == 6
		cTitulo 	+= " - " + OemToAnsi(STR0021)
	EndIf
	cCpoQuebra	:= "RA_DEPTO"
	oSectDept:SetCharSeparator(": ")
	DEFINE BREAK oBreakDp  OF oSectDept WHEN  oSectDept:Cell("QB_DEPTO" ) TITLE OemToAnsi(STR0010) //"Total do Departamento"
//	DEFINE BREAK oBreakFil OF oReport   WHEN  oSectDept:Cell("QB_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "
	DEFINE BREAK oBreakFil OF oReport	WHEN {||(cAliasQry)->RA_FILIAL }  TITLE OemToAnsi(STR0030) //"Total da Filial "
	DEFINE FUNCTION NAME "DTOTHORAS"  FROM oSectIncid:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
	DEFINE FUNCTION NAME "DTOTDIAS"   FROM oSectIncid:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
	DEFINE FUNCTION NAME "DPROVVALOR" FROM oSectIncid:Cell("PROVEN") FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectIncid:Cell("SINAL" ):GetText() == "1" } 	//"Provento:"
	DEFINE FUNCTION NAME "DDESCVALOR" FROM oSectIncid:Cell("DESCON") FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectIncid:Cell("SINAL" ):GetText() == "2" } 	//"Desconto:

		oBreakDp:OnBreak({|x,y|cTitDp:=OemToAnsi(STR0010)+" "+x})	
    	oBreakDp:SetTotalText({||cTitDp})	//"Total do Departamento "
    	oBreakDp:SetTotalInLine(.F.)                                                                
   	
	DEFINE COLLECTION OF oSectIncid FUNCTION COUNT FORMULA {|| oSectIncid:Cell("PD"):GetText() + " - " + oSectLanc:Cell("DESC"):GetText()} CONTENT {|| oSectLanc:Cell("PD"):GetText()} BREAK oBreakDp TITLE OemToAnsi(STR0005) PICTURE "9999"	NO END REPORT	NO END SECTION	//"Verba"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("HORAS" ):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0022) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Horas"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("DIAS"  ):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0023) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Dias"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0024) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//Provento"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0025) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//"Desconto"                                                               

EndIf

If nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 7 .Or. nOrdem == 8 //Centro de Custo
	cTitulo 	+= " - " + OemToAnsi(STR0020)
	If nOrdem == 7 .Or. nOrdem == 8
		cTitulo	+= " + " + OemToAnsi(STR0007)	//"Depto."  
	EndIf
	cCpoQuebra	:= "RGB_CC"
	DEFINE BREAK oBreakCc  OF oSectCcus WHEN  oSectCcus:Cell("CTT_CUSTO" ) TITLE OemToAnsi(STR0029) //"Total do Centro de Custo "
	DEFINE BREAK oBreakFil OF oReport   WHEN  oSectCcus:Cell("CTT_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "
	DEFINE FUNCTION NAME "CTOTHORAS"  FROM oSectIncid:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
	DEFINE FUNCTION NAME "CTOTDIAS"   FROM oSectIncid:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
	DEFINE FUNCTION NAME "CPROVVALOR" FROM oSectIncid:Cell("PROVEN") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectIncid:Cell("SINAL" ):GetText() == "1" } 	//"Provento:"
	DEFINE FUNCTION NAME "CDESCVALOR" FROM oSectIncid:Cell("DESCON") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectIncid:Cell("SINAL" ):GetText() == "2" } 	//"Desconto:

	oBreakCc:OnBreak({|x,y|cTitCC:=OemToAnsi(STR0029)+" "+x})	//"Total Centro de Custo"
   	oBreakCc:SetTotalText({||cTitCC})
   	oBreakCc:SetTotalInLine(.F.) 
   	
	DEFINE COLLECTION OF oSectIncid FUNCTION COUNT FORMULA {|| oSectIncid:Cell("PD"):GetText() + " - " + oSectLanc:Cell("DESC"):GetText()} CONTENT {|| oSectLanc:Cell("PD"):GetText()} BREAK oBreakCc TITLE OemToAnsi(STR0005) PICTURE "9999"	NO END REPORT	NO END SECTION	//"Verba"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("HORAS" ):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0022) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Horas"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("DIAS"  ):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0023) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Dias"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0024) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//Provento"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0025) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//"Desconto"                                                               
EndIf

If nOrdem == 9 .Or. nOrdem == 10 //Loc Pago
	cTitulo 	+= " - " + OemToAnsi(STR0035)
	cCpoQuebra	:= "RA_KEYLOC"
	DEFINE BREAK oBreakRgc OF oSectRgc WHEN  oSectRgc:Cell("RGC_KEYLOC" ) TITLE OemToAnsi(STR0036) //"Total da Loc Pago "
	DEFINE BREAK oBreakFil OF oReport  WHEN  oSectRgc:Cell("RGC_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "
	DEFINE FUNCTION NAME "CTOTHORAS"  FROM oSectIncid:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakRgc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
	DEFINE FUNCTION NAME "CTOTDIAS"   FROM oSectIncid:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakRgc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
	DEFINE FUNCTION NAME "CPROVVALOR" FROM oSectIncid:Cell("PROVEN") FUNCTION SUM     BREAK oBreakRgc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectIncid:Cell("SINAL" ):GetText() == "1" } 	//"Provento:"
	DEFINE FUNCTION NAME "CDESCVALOR" FROM oSectIncid:Cell("DESCON") FUNCTION SUM     BREAK oBreakRgc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectIncid:Cell("SINAL" ):GetText() == "2" } 	//"Desconto:

	oBreakRgc:OnBreak({|x,y| cTitCC:=OemToAnsi(STR0036)+" "+x})	//"Total da Loc Pago"
   	oBreakRgc:SetTotalText({||cTitCC})
   	oBreakRgc:SetTotalInLine(.F.)   
   	
	DEFINE COLLECTION OF oSectIncid FUNCTION COUNT FORMULA {|| oSectIncid:Cell("PD"):GetText() + " - " + oSectLanc:Cell("DESC"):GetText()} CONTENT {|| oSectLanc:Cell("PD"):GetText()} BREAK oBreakRgc TITLE OemToAnsi(STR0005) PICTURE "9999"	NO END REPORT	NO END SECTION	//"Verba"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("HORAS" ):GetValue(.T.)}	BREAK oBreakRgc TITLE OemToAnsi(STR0022) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Horas"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("DIAS"  ):GetValue(.T.)}	BREAK oBreakRgc TITLE OemToAnsi(STR0023) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Dias"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakRgc TITLE OemToAnsi(STR0024) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//Provento"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakRgc TITLE OemToAnsi(STR0025) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//"Desconto"                                                                                                                            
EndIf  

If nOrdem == 11 .Or. nOrdem == 12 //Reg Patronal
	cTitulo 	+= " - " + OemToAnsi(STR0037)
	cCpoQuebra	:= "RA_CODRPAT"
	DEFINE BREAK oBreakRco OF oSectRco WHEN  oSectRco:Cell("RCO_CODIGO" ) TITLE OemToAnsi(STR0039) //"Total do Reg Patronal "
	DEFINE BREAK oBreakFil OF oReport   WHEN  oSectRco:Cell("RCO_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "
	DEFINE FUNCTION NAME "CTOTHORAS"  FROM oSectIncid:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakRco NO END SECTION NO END REPORT TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
	DEFINE FUNCTION NAME "CTOTDIAS"   FROM oSectIncid:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakRco NO END SECTION NO END REPORT TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
	DEFINE FUNCTION NAME "CPROVVALOR" FROM oSectIncid:Cell("PROVEN") FUNCTION SUM     BREAK oBreakRco NO END SECTION NO END REPORT TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectIncid:Cell("SINAL" ):GetText() == "1" } 	//"Provento:"
	DEFINE FUNCTION NAME "CDESCVALOR" FROM oSectIncid:Cell("DESCON") FUNCTION SUM     BREAK oBreakRco NO END SECTION NO END REPORT TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectIncid:Cell("SINAL" ):GetText() == "2" } 	//"Desconto:

	oBreakRco:OnBreak({|x,y| cTitCC:=OemToAnsi(STR0039)+" "+x})	//"Total Reg Patronal"
   	oBreakRco:SetTotalText({||cTitCC})
   	oBreakRco:SetTotalInLine(.F.)                                                                

	DEFINE COLLECTION OF oSectIncid FUNCTION COUNT FORMULA {|| oSectIncid:Cell("PD"):GetText() + " - " + oSectLanc:Cell("DESC"):GetText()} CONTENT {|| oSectLanc:Cell("PD"):GetText()} BREAK oBreakRco TITLE OemToAnsi(STR0005) PICTURE "9999"	NO END REPORT	NO END SECTION	//"Verba"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("HORAS" ):GetValue(.T.)}	BREAK oBreakRco TITLE OemToAnsi(STR0022) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Horas"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("DIAS"  ):GetValue(.T.)}	BREAK oBreakRco TITLE OemToAnsi(STR0023) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Dias"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakRco TITLE OemToAnsi(STR0024) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//Provento"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakRco TITLE OemToAnsi(STR0025) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//"Desconto"                                                                                                                            
EndIf

If nOrdem == 13	//Verba
	cTitulo 	+= " - " + OemToAnsi(STR0032)	//"Por Verba"
	oSectIncid:Cell("PD"        ):Disable()
	oSectIncid:Cell("DESC"      ):Disable()
	oSectIncid:Cell("RA_FILIAL" ):Enable()
	oSectIncid:Cell("RA_MAT"    ):Enable()
	oSectIncid:Cell("RA_NOME"   ):Enable()
	oSectVerb:SetCharSeparator(": ")
	DEFINE BREAK oBreakPd OF oSectVerb WHEN  oSectVerb:Cell("RV_COD") TITLE OemToAnsi(STR0033) //"Total da Verba"
		DEFINE FUNCTION NAME "VTOTHORAS"  FROM oSectIncid:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakPd NO END SECTION NO END REPORT TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
		DEFINE FUNCTION NAME "VTOTDIAS"   FROM oSectIncid:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakPd NO END SECTION NO END REPORT TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
		DEFINE FUNCTION NAME "VPROVVALOR" FROM oSectIncid:Cell("PROVEN") FUNCTION SUM     BREAK oBreakPd NO END SECTION NO END REPORT TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" 	//"Provento:"
		DEFINE FUNCTION NAME "VDESCVALOR" FROM oSectIncid:Cell("DESCON") FUNCTION SUM     BREAK oBreakPd NO END SECTION NO END REPORT TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" 	//"Desconto:
		oBreakPd:OnBreak({|x,y|cTitPd:=OemToAnsi(STR0033)+" "+x})	//"Total da Verba"
    	oBreakPd:SetTotalText({||cTitPd})
    	oBreakPd:SetTotalInLine(.F.)                                        

	DEFINE BREAK oBreakFil OF oReport WHEN  oSectIncid:Cell("RA_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "

EndIf

If nOrdem == 1 .Or. nOrdem == 2	
	cCpoQuebra	:= "RGB_CC"
	DEFINE BREAK oBreakFil OF oReport WHEN  oSectFunc:Cell("RA_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "
EndIf

DEFINE FUNCTION NAME "FTOTHORAS"  FROM oSectIncid:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
DEFINE FUNCTION NAME "FTOTDIAS"   FROM oSectIncid:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
If nOrdem == 13
	DEFINE FUNCTION NAME "FPROVVALOR" FROM oSectIncid:Cell("PROVEN") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" 	//"Provento:"
	DEFINE FUNCTION NAME "FDESCVALOR" FROM oSectIncid:Cell("DESCON") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" 	//"Desconto:
Else
	DEFINE FUNCTION NAME "FPROVVALOR" FROM oSectIncid:Cell("PROVEN") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectIncid:Cell("SINAL" ):GetText() == "1" } 	//"Provento:"
	DEFINE FUNCTION NAME "FDESCVALOR" FROM oSectIncid:Cell("DESCON") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectIncid:Cell("SINAL" ):GetText() == "2" } 	//"Desconto:
EndIf
	oBreakFil:OnBreak({|x,y|cTitFil:=OemToAnsi(STR0030)+" "+x})	//"Total da Filial"
    	oBreakFil:SetTotalText({||cTitFil})
    	oBreakFil:SetTotalInLine(.F.)     
    	
If lImpEmpr
	DEFINE COLLECTION OF oSectIncid FUNCTION COUNT FORMULA {|| oSectIncid:Cell("PD"):GetText() + " - " + oSectIncid:Cell("DESC"):GetText()} CONTENT {|| oSectIncid:Cell("PD"):GetText()}	BREAK oBreakFil TITLE OemToAnsi(STR0013) PICTURE "9999"	NO END SECTION	//"Verba"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("HORAS" ):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0022) PICTURE "@E 9,999,999.99"		NO END SECTION	//"Horas"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("DIAS"  ):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0023) PICTURE "@E 9,999,999.99"		NO END SECTION	//"Dias"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0024) PICTURE "@E 9,999,999,999,999.99"	NO END SECTION	//Provento"
	DEFINE COLLECTION OF oSectIncid FUNCTION SUM   FORMULA {|| oSectIncid:Cell("PD"):GetText()} CONTENT {|| oSectIncid:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0025) PICTURE "@E 9,999,999,999,999.99"	NO END SECTION	//"Desconto"
EndIf
	
If nOrdem == 3 .Or. nOrdem == 5 .Or. nOrdem == 7
	cTitulo += " + " + OemToAnsi(STR0004)	//Matrícula
ElseIf nOrdem == 4 .Or. nOrdem == 6 .Or. nOrdem == 8
	cTitulo += " + " + OemToAnsi(STR0006)	//Nome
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

cFiltro := ""

MakeSqlExpr(cPerg)    

If nOrdem == 1
	cOrdem := "%RGB_PROCES,RA_FILIAL,RA_MAT,RGB_PD%"
ElseIf nOrdem == 2
	cOrdem := "%RGB_PROCES,RA_FILIAL,RA_NOME,RA_MAT,RGB_PD%"
ElseIf nOrdem == 3
	cOrdem := "%RGB_PROCES,RA_FILIAL,RGB_CC,RA_MAT,RGB_PD%"
ElseIf nOrdem == 4
	cOrdem := "%RGB_PROCES,RA_FILIAL,RGB_CC,RA_NOME,RA_MAT,RGB_PD%"
ElseIf nOrdem == 5
	cOrdem := "%RGB_PROCES,RA_FILIAL,RA_DEPTO,RA_MAT,RGB_PD%" 
ElseIf nOrdem == 6
	cOrdem := "%RGB_PROCES,RA_FILIAL,RA_DEPTO,RA_NOME,RA_MAT,RGB_PD%"
ElseIf nOrdem == 7
	cOrdem := "%RGB_PROCES,RA_FILIAL,RGB_CC,RA_DEPTO,RA_MAT,RGB_PD%"
ElseIf nOrdem == 8
	cOrdem := "%RGB_PROCES,RA_FILIAL,RGB_CC,RA_DEPTO,RA_NOME,RGB_PD%"
ElseIf nOrdem == 9
	cOrdem := "%RGB_PROCES,RA_FILIAL,RA_KEYLOC,RA_MAT,RGB_PD%"
ElseIf nOrdem == 10
	cOrdem := "%RGB_PROCES,RA_FILIAL,RA_KEYLOC,RA_NOME,RGB_PD%"  
ElseIf nOrdem == 11
	cOrdem := "%RCO_FILIAL, RCO_CODIGO,RA_FILIAL,RA_MAT,RGB_PD%"
ElseIf nOrdem == 12
	cOrdem := "%RCO_FILIAL, RCO_CODIGO,RA_FILIAL,RA_NOME,RGB_PD%"	
ElseIf nOrdem == 13
	cOrdem := "%RGB_PROCES,RGB_FILIAL,RGB_PD,RGB_MAT%"				
Endif

If !lAllVerbas
	For nReg:=1 to Len(cCodigos) step 3
		cVerQuery += "'"+Subs(cCodigos,nReg,3)+"'"
		If ( nReg+1 ) <= Len(cCodigos)
			cVerQuery += "," 
		Endif
	Next nReg 
	cVerQuery	:= Subs(cVerQuery,1,Len(cVerQuery)-1) 
EndIf
	
//== Verbas
If !lAllVerbas                            
	cFiltro += 	cFiltro + ;
				Iif(!Empty(cVerQuery) .And. !Empty(cFiltro)," AND ","") + ;
				Iif(!Empty(cVerQuery)," RGB.RGB_PD IN ("+cVerQuery+")","")
EndIf
cFiltro	:= 	Iif(!Empty(cFiltro  ),"%"+cFiltro+" AND %","%%")

cSitQuery	:= "%" + cSitQuery + "%"
cCatQuery	:= "%" + cCatQuery + "%"

cAliasQry	:= GetNextAlias()

//SRA->( dbCloseArea() ) //Fecha o SRA para uso da Query

If nOrdem == 3 .Or. nOrdem == 5
	cTitulo += " + " + OemToAnsi(STR0004)	//Matrícula
ElseIf nOrdem == 4 .Or. nOrdem == 6
	cTitulo += " + " + OemToAnsi(STR0006)	//Nome
EndIf

If nOrdem == 1 .Or. nOrdem == 2
	cCpoAdic	:= "%%"
	cJoin		:= "%%"
	cNotDel		:= "%%"
	BEGIN REPORT QUERY oSectFunc
ElseIf nOrdem == 3 .Or. nOrdem == 4
	cCpoAdic	:= "% , RGB.RGB_CC,CTT.CTT_FILIAL, CTT.CTT_CUSTO %"
	cJoin		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON CTT.CTT_FILIAL = " + Iif(RhFilial("RGB",RGB->RGB_FILIAL) == Space(FWGETTAMFILIAL), "'" + Space(FWGETTAMFILIAL) + "'","RGB.RGB_FILIAL" )+"	AND RGB.RGB_CC = CTT.CTT_CUSTO %"
	cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
	BEGIN REPORT QUERY oSectCcus
ElseIf nOrdem == 5 .Or. nOrdem == 6
	cCpoAdic	:= "% , SQB.QB_FILIAL, SQB.QB_DEPTO, SQB.QB_DESCRIC %"
	cJoin		:= "% INNER JOIN " + RetSqlName("SQB") + " SQB ON SRA.RA_DEPTO = SQB.QB_DEPTO %"
	cNotDel		:= "% AND SQB.D_E_L_E_T_= ' ' %"
	BEGIN REPORT QUERY oSectDept
ElseIf nOrdem == 7 .Or. nOrdem == 8
	cCpoAdic	:= "% , RGB.RGB_CC,CTT.CTT_FILIAL, CTT.CTT_CUSTO "  
	cCpoAdic	+= "  , SQB.QB_FILIAL, SQB.QB_DEPTO, SQB.QB_DESCRIC %"
	cJoin		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON CTT.CTT_FILIAL= " + Iif(RhFilial("RGB",RGB->RGB_FILIAL) == Space(FWGETTAMFILIAL), "'" + Space(FWGETTAMFILIAL) + "'","RGB.RGB_FILIAL" )+"	AND RGB.RGB_CC = CTT.CTT_CUSTO "
	cJoin		+= "  INNER JOIN " + RetSqlName("SQB") + " SQB ON SRA.RA_DEPTO = SQB.QB_DEPTO %"
	cNotDel		:= "% AND CTT.D_E_L_E_T_= ' '  "
	cNotDel		+= "  AND SQB.D_E_L_E_T_= ' ' %"
	BEGIN REPORT QUERY oSectCcus 
ElseIf nOrdem == 9 .Or. nOrdem == 10
	cFilJoin    := Iif(RhFilial("RGC",SRA->RA_FILIAL) == Space(FWGETTAMFILIAL), " ON ", " ON RGC.RGC_FILIAL = SRA.RA_FILIAL AND ")
	cCpoAdic	:= "% , SRA.RA_KEYLOC, RGC.RGC_FILIAL, RGC.RGC_KEYLOC, RGC.RGC_DESLOC %"
	cJoin		:= "% INNER JOIN " + RetSqlName("RGC") + " RGC " + cFilJoin + " SRA.RA_KEYLOC = RGC.RGC_KEYLOC %"
	cNotDel		:= "% AND RGC.D_E_L_E_T_= ' ' %"
	BEGIN REPORT QUERY oSectRgc 
ElseIf nOrdem == 11 .Or. nOrdem == 12   
	cFilJoin    := Iif(RhFilial("RCO",SRA->RA_FILIAL) == Space(FWGETTAMFILIAL), " ON ", " ON RCO.RCO_FILIAL = SRA.RA_FILIAL AND ")
	cCpoAdic	:= "% , SRA.RA_CODRPAT, RCO.RCO_FILIAL, RCO.RCO_CODIGO, RCO.RCO_NREPAT, RCO.RCO_NOME %"
	cJoin		:= "% INNER JOIN " + RetSqlName("RCO") + " RCO " + cFilJoin + " SRA.RA_CODRPAT = RCO.RCO_CODIGO %"
	cNotDel		:= "% AND RCO.D_E_L_E_T_= ' ' %"
	BEGIN REPORT QUERY oSectRco
ElseIf nOrdem == 13
	cFilJoin	:= ""
	cCpoAdic	:= "%, SRV.RV_FILIAL, SRV.RV_COD %"
	cJoin		:= "%%"
	cNotDel		:= "% AND SRV.D_E_L_E_T_= ' ' %"
	BEGIN REPORT QUERY oSectVerb 
EndIf

cJoin		:= Iif(Empty(cOrgJoin),cJoin,Left(AllTrim(cJoin),Len(AllTrim(cJoin))-1)+cOrgJoin+"%")
cFilPd	    := xFilial("SRV",SRA->RA_FILIAL)  

BeginSql alias cAliasQry
	SELECT	SRA.RA_FILIAL,  SRA.RA_MAT,     SRA.RA_CC,     SRA.RA_NOME,    SRA.RA_DEPTO,   SRA.RA_HRSMES, 
			SRA.RA_SALARIO, RGB.RGB_FILIAL, RGB.RGB_MAT,   RGB.RGB_PROCES, RGB.RGB_PERIOD, RGB.RGB_SEMANA, 
			RGB.RGB_ROTEIR, RGB.RGB_PD,     RGB.RGB_VALOR, RGB.RGB_HORAS,  RGB.RGB_TIPO1 ,
			SRV.RV_TIPO, SRV.RV_TIPOCOD, SRV.RV_DESC	 %exp:cCpoAdic%
	FROM %table:SRA% SRA	INNER JOIN    	%table:RGB% RGB ON
			SRA.RA_FILIAL = RGB.RGB_FILIAL	AND
			SRA.RA_MAT	  = RGB.RGB_MAT		%exp:cJoin% 
	INNER JOIN %table:SRV% SRV
		ON		SRV.RV_FILIAL = %exp:cFilPd%	AND
				SRV.RV_COD    = RGB.RGB_PD
	WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery )%) AND
	   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery )%) AND
	   		RGB.RGB_PROCES =  (%exp:Upper(cProcesso )%) AND
	   		RGB.RGB_PERIOD =  (%exp:Upper(cPeriodo  )%) AND
	   		RGB.RGB_ROTEIR =  (%exp:Upper(cRoteiro  )%) AND
	   		RGB.RGB_SEMANA =  (%exp:Upper(cPagamento)%) AND  
	    	%exp:Upper(cFiltro)%	                   
	   		SRA.%notDel%   AND RGB.%notDel% AND SRV.%notDel% %exp:cNotDel%
	ORDER BY %exp:cOrdem%
EndSql

If nOrdem == 1 .Or. nOrdem == 2

	END REPORT QUERY oSectFunc PARAM mv_par01, mv_par02, mv_par03, mv_par04, mv_par05
	//-- Funcionário x Lançamentos
	oSectIncid:SetParentQuery()
	oSectIncid:SetParentFilter({|cParam|RGB_FILIAL+RGB_MAT == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT})

ElseIf nOrdem == 3 .Or. nOrdem == 4
	
	END REPORT QUERY oSectCcus PARAM mv_par01, mv_par02, mv_par03, mv_par04, mv_par05
	//-- C.Custo x Matrícula
	oSectFunc:SetParentQuery()    
	oSectFunc:SetParentFilter({|cParam|RGB_FILIAL+RGB_CC==cParam},{||(cAliasQry)->CTT_FILIAL+(cAliasQry)->CTT_CUSTO})
	//-- Matrícula x Lançamentos
	oSectIncid:SetParentQuery()
	oSectIncid:SetParentFilter({|cParam|RGB_FILIAL+RGB_MAT==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT})
	
ElseIf nOrdem == 5 .Or. nOrdem == 6
	
	END REPORT QUERY oSectDept PARAM mv_par01, mv_par02, mv_par03, mv_par04, mv_par05
	//-- Depto x Matrícula
	oSectFunc:SetParentQuery()    
	oSectFunc:SetParentFilter({|cParam|RA_DEPTO==cParam},{||(cAliasQry)->QB_DEPTO})
	//-- Matrícula x Lançamentos
	oSectIncid:SetParentQuery()
	oSectIncid:SetParentFilter({|cParam|RGB_FILIAL+RGB_MAT==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT})

ElseIf nOrdem == 7 .Or. nOrdem == 8
	
	END REPORT QUERY oSectCcus PARAM mv_par01, mv_par02, mv_par03, mv_par04, mv_par05
	//-- C.Custo x Matricula x Matrícula
	oSectFunc:SetParentQuery()    
	oSectFunc:SetParentFilter({|cParam|RGB_FILIAL+RGB_CC==cParam},{||(cAliasQry)->CTT_FILIAL+(cAliasQry)->CTT_CUSTO})
	//-- Departamento
	oSectDept:SetParentQuery()
	oSectDept:SetParentFilter({|cParam| RGB_FILIAL+RGB_CC+RA_DEPTO==cParam},{|| (cAliasQry)->CTT_FILIAL+(cAliasQry)->CTT_CUSTO+(cAliasQry)->QB_DEPTO})
	//-- Matrícula x Lançamentos
	oSectIncid:SetParentQuery()
	oSectIncid:SetParentFilter({|cParam| RGB_FILIAL+RGB_MAT==cParam},{||(cAliasQry)->RA_FILIAL+(	cAliasQry)->RA_MAT})
	
ElseIf nOrdem == 9 .Or. nOrdem == 10
	
	END REPORT QUERY oSectRgc PARAM mv_par01, mv_par02, mv_par03, mv_par04, mv_par05
	//-- LocPago x Matrícula              
	oSectFunc:SetParentQuery()    
	oSectFunc:SetParentFilter({|cParam|RA_KEYLOC==cParam},{||(cAliasQry)->RGC_KEYLOC})
	//-- Matrícula x Lançamentos
	oSectIncid:SetParentQuery()
	oSectIncid:SetParentFilter({|cParam|RGB_FILIAL+RGB_MAT==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT})

ElseIf nOrdem == 11 .Or. nOrdem == 12
	
	END REPORT QUERY oSectRco PARAM mv_par01, mv_par02, mv_par03, mv_par04, mv_par05
	//-- RegPatronal x Matrícula
	oSectFunc:SetParentQuery()    
	oSectFunc:SetParentFilter({|cParam|RA_FILIAL+RA_CODRPAT==cParam},{||(cAliasQry)->RCO_FILIAL+(cAliasQry)->RCO_CODIGO})
	//-- Matrícula x Lançamentos
	oSectIncid:SetParentQuery()
	oSectIncid:SetParentFilter({|cParam|RGB_FILIAL+RGB_MAT==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT})
		
ElseIf nOrdem == 13

	END REPORT QUERY oSectVerb PARAM mv_par01, mv_par02, mv_par03, mv_par04, mv_par05
	//-- Verba x Lançamentos 
	oSectIncid:SetParentQuery()
	oSectIncid:SetParentFilter({|cParam|RGB_FILIAL+RGB_PD==cParam},{||Iif((cAliasQry)->RV_FILIAL== Space(FWGETTAMFILIAL),(cAliasQry)->RA_FILIAL,(cAliasQry)->RV_FILIAL)+(cAliasQry)->RV_COD})

EndIf

//-- Seleciona tabela de funcionarios  
dbSelectArea( "SM0" )
dbSelectArea( cAliasQry )
                                 
//-- Define o total da regua da tela de processamento do relatorio
//	cCountQ := " SELECT COUNT(*) NRECS FROM ( "+ SUBSTR(GetLastQuery()[2],1,At("ORDER BY",GetLastQuery()[2])-1) + ") X"
//	dbUseArea(.T., 'TOPCONN', TcGenQry(,,cCountQ), 'QTREGIS', .F., .F. ) 
//	oReport:SetMeter(QTREGIS->NRECS)  
//	QTREGIS->( dbCloseArea() ) 

oReport:OnPageBreak({|| oSectProc:Init(), oSectProc:PrintLine(), oSectProc:Finish(), oReport:ThinLine() })

//-- Altera o titulo do relatorio
oReport:SetTitle(cTitulo)

If nOrdem == 1 .Or. nOrdem == 2
	oSectFunc:Print()
ElseIf nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 7 .Or. nOrdem == 8
	oSectCcus:Print()
ElseIf nOrdem == 5 .Or. nOrdem == 6  
	oSectDept:Print()
ElseIf nOrdem == 13 
	oSectVerb:Print()  
ElseIf nOrdem == 9 .Or. nOrdem == 10
	oSectRgc:Print()                 
ElseIf nOrdem == 11 .Or. nOrdem == 12
	oSectRco:Print()	
EndIf

Return





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ fQueryVisao   ³ Autor ³ Tania Bronzeri        ³ Data ³25/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Pesquisa Visao / Departamento para a Arquitetura Organizacional.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER104                                                         ³±±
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
±±³Fun‡ao    ³ AjustSX1	     ³ Autor ³ Igor Franzoi		     ³ Data ³17/12/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Ajuste SX1 para consulta da matricula do funcionario			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER104                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustSX1()
Local aRegs		:= {}
Local aHelp		:= {}
Local aHelpE	:= {}
Local aHelpI	:= {}   
Local cHelp		:= ""
Local aArea := GetArea()

dbSelectArea("SX1")
dbSetOrder(1)

If SX1->(dbSeek("GPE104R   "+"04"))
	If ( AllTrim(SX1->X1_F3) != AllTrim("SRA05") )
		RecLock("SX1",.F.)
			SX1->X1_F3 := "SRA05"
		SX1->(MsUnlock())
	EndIf
EndIf

RestArea(aArea)     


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
Aadd(aRegs,{cPerg,"08" ,"Processo?"      ,"¿ Proceso?"     ,"Process ?"     ,"MV_CH0" ,"C"  ,5      ,0     ,0     ,"G"  ,"NaoVazio() .and. Gpm020SetVar()"     ,"MV_PAR08",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCJ",""    ,"S"  ,""      ,""       ,""      ,cHelp})
 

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
Aadd(aRegs,{cPerg,"09" ,"Roteiro de Cálculo ?","¿Procedimiento de Calculo ?","Roteiro ?"    ,"MV_CH0","C" ,3      ,0     ,0     ,"G"  ,"NaoVazio() .and. Gp102SetVar()"   ,"MV_PAR09",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"SRY",""    ,"S"  ,""      ,""       ,""      ,cHelp})
 
  
aHelp := {	"Informe o Período que deseja ",;
			"considerar para impressão do ",;
			"relatório, no formato AAAAMM." }
aHelpE:= {	"Informe periodo, en formato AAAAMM, ",;
			"que desea considerar para impresion ",;
			"del informe." }
aHelpI:= {	"Enter the Period to be considered for ",;
			"printing the report, in the format ",;
			"AAAAMM." }
cHelp := ".RHPERPAG."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE) 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel  Tipo  Tamanho Decimal Presel GSC   Valid               Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"10" ,"Período?"       ,"¿ Periodo?"     ,"Period ?"      ,"MV_CH0" ,"C"  ,6      ,0     ,0     ,"G"  ,"PagRot('11','09')","MV_PAR10",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH",""    ,"S"  ,""      ,""       ,""      ,cHelp})

aHelp := {	"Informe o Número do Pagamento que ",;
			"deseja considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el Numero Pago que desea ",;
			"considerar para impresion del informe." }
aHelpI:= {	"Enter the Payment Number to be considered ",;
			"for printing the report." }
cHelp := ".RHNUMPAG."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues   Pergunta Espanhol Pergunta Ingles      Variavel Tipo Tamanho Decimal Presel GSC   Valid Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3     GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"11" ,"Número Pagamento ?","¿Numero Pago ?" ,"Numero Pagamento?" ,"MV_CH1","C" ,2      ,0     ,0     ,"G"  ,"Gpem020Per(2, MV_PAR10, MV_PAR11, 'MV_PAR09')"   ,"MV_PAR11",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"",""    ,"S"  ,""      ,""       ,""      ,cHelp})


ValidPerg(aRegs,"GPE104R",.T.)

Return (Nil)
