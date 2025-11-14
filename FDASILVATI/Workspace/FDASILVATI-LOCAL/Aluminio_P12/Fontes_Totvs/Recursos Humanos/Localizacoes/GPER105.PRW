#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER105.CH"
#INCLUDE "Report.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER105   ºAutor  ³Tania Bronzeri          º Data ³ 29/10/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para tratar a emissao do relatorio de Incidências.       º±±
±±º          ³ Formato Horizontal                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Folha de pagamento  - Mexico                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º              ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³ Data     ³ BOPS/FNC   | Motivo da Alteracao                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±  
±±º Erika K.   ³ 02/06/08 ³------------|Alteracao do nome do pergunte para inteº±±
±±º            ³          ³            |gracao de dicionarios Mexico e R 1.2   º±±
±±ºValdeci Lira³04/06/2008³------------|Ordens que continham quebras por Centroº±±
±±º            ³          ³            |de Custo Cadastro foram alteradas para º±±
±±º            ³          ³            |Centro de Custo Movimento e otimizado oº±±
±±º            ³          ³            |desempenho do relatorio                º±±
±±ºAdilson S.  ³08/09/2009³0022559/2009|Acerto no uso do campo RA_CODRPAT      º±±
±±º            ³          ³            |somente para o Mexico.                 º±±
±±ºMarcelo     ³23/12/2009³0019350/2009|Ajustes para imprimir o campo Valor ou º±±
±±º            ³          ³            |Dias/Horas para as verbas selecionadas.º±±
±±ºFrancisco Jr³29/12/2009³0030390/2009|Compatibilizado para uso na Gestao Cor-º±±
±±º            ³          ³            |porativa.                              º±±
±±ºMarcelo     ³04/03/2010³0019350/2009|Ajuste p/ exibir as verbas selecionadasº±±
±±º            ³          ³            |com zero se nao houver valor a exibir. º±±
±±ºAdemar Jr.  ³17/11/2012³Requisito:  ³BRA-Utilizacao do mv_par16 em cCodDeptoº±±
±±º            ³          ³RHU210      ³ independente do MV_ORGCFG.            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPER105()

Local	oReport   
Local	aArea 		:= GetArea()
Private cPerg		:= "GPE105R"
Private cProcesso	:= ""
Private cPeriodo	:= ""
Private cPagamento	:= ""
Private cRoteiro	:= ""
Private cAliasQry	:= ""
Private cRepete		:= ""
Private cTitulo		:= OemToAnsi(STR0012)	//"Incidências por Verba no Período"
Private nOrdem		:= 1
Private lRepete		:= .F.
Private lImpEmpr  	:= .T.
Private lVlDiaHor	:= .F.
Private lUsaArqui	:= Iif(GetMv("MV_ORGCFG",,"0")=="0",.F.,.T.)	// 0-Nao utiliza	1-Utiliza Postos e Deptos	2-Utiliza so Deptos.

Private aOrd		:={	OemToAnsi(STR0004)												,;//1 - "Matrícula"	
						OemToAnsi(STR0006)												,;//2 - "Nome"
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0004)						,;//3 - "C.Custo + Matrícula"
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0006)						,;//4 - "C.Custo + Nome"
						OemToAnsi(STR0008)+"+"+OemToAnsi(STR0004)						,;//5 - "Depto + Matrícula"
						OemToAnsi(STR0008)+"+"+OemToAnsi(STR0006) 						,;//6 - "Departamento + Nome"
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0008)+"+"+OemToAnsi(STR0004),;//7 - "C. Custo+Departamento+Matricula"
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0008)+"+"+OemToAnsi(STR0006),;//8 - "C. Custo+Departamento+Matricula"
						OemToAnsi(STR0026)+"+"+OemToAnsi(STR0004)                       ,;//9 - "Reg. Patronal+Matricula"
						OemToAnsi(STR0026)+"+"+OemToAnsi(STR0006)                       ;//10 - "Reg. Patronal+Nome"
						}
AjustSX1()						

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
±±³Fun‡ao    ³ ReportDef  ³ Autor ³ Tania Bronzeri        ³ Data ³29/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Incidências por Verba Horizontal                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER105                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()

Local oReport 
Local oSecFun 
Local oSecNom
Local oSecCtt
Local oSecSqb 
Local oSectionh        
Local cDesc1	:= OemToAnsi(STR0001) + OemToAnsi(STR0003) + OemToAnsi(STR0002) 
					//"Relatorio por Codigo" ### "Este relatório imprime as incidências por período, referente às verbas selecionadas." ### "Ser  impresso de acordo com os parâmetros solicitados pelo usu rio."

cPeriodo	:= mv_par09 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao dos componentes de impressao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE REPORT oReport NAME "GPER105" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| R105Imp(oReport)} DESCRIPTION cDesc1	

	oReport:SetTotalInLine(.F.)     // para totalizar em linhas
	oReport:nFontBody	:= 7
	oReport:SetDynamic()

	DEFINE SECTION oSecFun OF oReport TITLE OemToAnsi(STR0022) TABLES "SRA", "SQB" ORDERS aOrd	//Processo / Periodo

		DEFINE CELL NAME "RA_FILIAL"  OF oSecFun ALIAS "SRA" BLOCK {||Iif(lRepete,"",(cAliasQry)->RA_FILIAL)} TITLE OemToAnsi(STR0020)	//"Fil."
		DEFINE CELL NAME "RA_MAT"     OF oSecFun ALIAS "SRA" TITLE OemToAnsi(STR0011)	//"Matric."
		DEFINE CELL NAME "RA_NOME"    OF oSecFun ALIAS "SRA" 
		DEFINE CELL NAME "SINAL"      OF oSecFun TITLE "."
		DEFINE CELL NAME "STATUS"     OF oSecFun TITLE "."
		DEFINE CELL NAME "RA_CC"      OF oSecFun ALIAS "SRA" 
		DEFINE CELL NAME "RA_DEPTO"   OF oSecFun ALIAS "SRA"
		DEFINE CELL NAME "QB_DESCRIC" OF oSecFun ALIAS "SQB"

		oSecFun:SetTotalInLine(.F.)
		oSecFun:Cell("SINAL"     ):Disable()              
		oSecFun:Cell("STATUS"    ):Disable()
		oSecFun:Cell("QB_DESCRIC"):Disable()
		oSecFun:Disable()
		oSecFun:SetDynamicKey(OemToAnsi(STR0004))	//"Matrícula"
 
                                         
	DEFINE SECTION oSectionh OF oReport TITLE OemToAnsi(STR0022) TABLE "SRA" ORDERS aOrd	PAGE HEADER	//Processo / Periodo

		DEFINE CELL NAME "PROCESSO"   OF oSectionh TITLE OemToAnsi(STR0014) SIZE 5 BLOCK {||cProcesso} 		//Processo: 
		DEFINE CELL NAME "PERIODO" 	  OF oSectionh TITLE OemToAnsi(STR0015) SIZE 6 BLOCK {||cPeriodo}		//Periodo: 
		DEFINE CELL NAME "PAGAMENTO"  OF oSectionh TITLE OemToAnsi(STR0016) SIZE 2 BLOCK {||cPagamento} 	//Pagamento:
		DEFINE CELL NAME "ROTEIRO"    OF oSectionh TITLE OemToAnsi(STR0017) SIZE 3 BLOCK {||cRoteiro}		//Roteiro:
    
		oSectionh:SetLineStyle()   
		

	DEFINE SECTION oSecNom OF oReport TITLE OemToAnsi(STR0022) TABLES "SRA", "SQB" ORDERS aOrd	//Processo / Periodo

		DEFINE CELL NAME "RA_FILIAL"  OF oSecNom ALIAS "SRA" BLOCK {||Iif(lRepete,"",(cAliasQry)->RA_FILIAL)} TITLE OemToAnsi(STR0020)	//"Fil."
		DEFINE CELL NAME "RA_NOME"    OF oSecNom ALIAS "SRA" 
		DEFINE CELL NAME "RA_MAT"     OF oSecNom ALIAS "SRA" TITLE OemToAnsi(STR0011)	//"Matric."
		DEFINE CELL NAME "SINAL"      OF oSecNom TITLE "."
		DEFINE CELL NAME "STATUS"     OF oSecNom TITLE "."
		DEFINE CELL NAME "RA_CC"      OF oSecNom ALIAS "SRA" 
		DEFINE CELL NAME "RA_DEPTO"   OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "QB_DESCRIC" OF oSecNom ALIAS "SQB"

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
		DEFINE CELL NAME "RA_DEPTO"   	OF oSecSqb ALIAS "SRA"
		DEFINE CELL NAME "QB_DESCRIC"	OF oSecSqb ALIAS "SQB" BLOCK {|| (cAliasQry)->QB_DESCRIC}

		oSecSqb:Cell("RA_FILIAL"):Disable()
		oSecSqb:Disable()
		oSecSqb:SetDynamicKey(OemToAnsi(STR0008))	//"Depto."

	DEFINE SECTION oSecRco OF oReport TABLES "RCO" ORDERS aOrd TITLE OemToAnsi(STR0025) TOTAL IN COLUMN // "Registro Patronal"
		
		DEFINE CELL NAME "RCO_FILIAL" 	OF oSecRco ALIAS "RCO"
		DEFINE CELL NAME "RCO_CODIGO"  	OF oSecRco ALIAS "RCO"
		DEFINE CELL NAME "RCO_NREPAT"	OF oSecRco ALIAS "RCO"
		DEFINE CELL NAME "RCO_NOME" 	OF oSecRco ALIAS "RCO"

		oSecRco:SetLineStyle()                                                         	
		oSecRco:Cell("RCO_FILIAL"):Disable()
		oSecRco:Disable()
		oSecRco:SetDynamicKey(OemToAnsi(STR0026))	//"Reg.Patronal"
Return(oReport)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ R105Imp    ³ Autor ³ Tania Bronzeri        ³ Data ³29/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Incidências por Verba                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER105                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R105Imp(oReport)

Local aAreaRep 		:= GetArea()
Local oSectionh		:= oReport:Section(2)
Local oSectDet  	
Local lShar
Local cChaveArq     := ""
Local aChaveArq     := {}
Local cVisaoDepto   := ""              
Local cCpoAdic		:= "%%"
Local cFiltro 		:= ""   
Local cSitQuery		:= ""
Local cCatQuery		:= ""
Local cVerQry		:= ""
Local cVerQry0		:= ""
Local cUnion		:= "" 
Local cJoinDepto	:= "" 
Local cOrgJoin		:= ""
Local cSum			:= ""
Local cDiasHor		:= ""
Local cQVerba		:= ""
Local cCellVerba	:= ""
Local cIndCond		:= ""
Local cDescrVerbas	:= ""
Local cTitFil		:= ""
Local cTitCC		:= ""
Local cTitDp		:= ""
Local cSinal		:= ""
Local cStatus		:= ""
Local cCodigos		:= ""
Local cOrdem		:= ""
Local cCountQ		:= ""
Local cCpoQuebra	:= "" 
Local cCpoDelim		:= "" 
Local nReg			:= 0
Local nCont			:= 0
Local nExist		:= 0
Local nHrsMes		:= 0
Local nSalario		:= 0  
Local aQryVerba		:= {}
Local aVerQry		:= {}
Local lTpHora		:= .F.

Private oSectHead 
Private oSectH2
Private aVerbas		:= {}

cSituacao   := mv_par06					
cCategoria 	:= mv_par07					
cProcesso	:= mv_par08        		
cPeriodo	:= mv_par09        
cPagamento	:= mv_par10        			
cRoteiro	:= mv_par11        
cCodigos  	:= AllTrim(mv_par12)			// Codigos ( Verbas )
lImpEmpr  	:= If(mv_par13=1,.T.,.F.)		// Listar total empresa
lVlDiaHor	:= If(mv_par14=1,.F.,.T.)		// Imprime Valor ou Horas/Dias (para verbas do tipo H/D)

If Empty(cCodigos)
	MsgAlert(OemToAnsi(STR0024),OemToAnsi(STR0023))	//"N'ao foi selecionada nenhuma verba para impress'ao." ### "Aten;'ao!"
	RestArea(aAreaRep)
	Return
Endif

cCodDepto	:= mv_par16
If lUsaArqui 	//Se uas Arquitetura Organizadional (SIGAORG)
	cCodVisao	:= mv_par15
//-	cCodDepto	:= mv_par16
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
	cVisaoDepto	:=	OemToAnsi(STR0029) + AllTrim(cCodVisao) + " / " + 	;	//"Visão: "
					OemToAnsi(STR0008) + AllTrim(cCodDepto)					//"Depto.: "  	
					
	DEFINE CELL NAME "ARQORG"  OF oSectionh TITLE OemToAnsi(STR0028) SIZE 125	;	//"Arquitetura Organizacional - " 
				BLOCK {|| cVisaoDepto}

EndIf
       
nOrdem		:= oReport:GetOrder()
// Consiste Ordem de Impressao de 9 a 10 Somente para Mexico - // RA_CODRPAT = MEX
If !( cPaisLoc $ "MEX" ) .And. nOrdem >= 9
	Aviso(STR0023,STR0030,{"Ok"})		// "Atencao"###"Ordem de Impressão Indisponível!"
	Return
EndIf

#IFDEF TOP
	If nOrdem == 1		//Matrícula
		oSectDet 	:= oReport:Section(1)
	ElseIf nOrdem == 2	//Nome
		oSectDet	:= oReport:Section(3)
	ElseIf nOrdem == 3	//C.Custo + Matrícula
		oSectHead:= oReport:Section(4)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
		oSectDet	:= oReport:Section(1)
	ElseIf nOrdem == 4	//C.Custo + Nome
		oSectHead:= oReport:Section(4)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
		oSectDet	:= oReport:Section(3)
	ElseIf nOrdem == 5	//Depto + Matrícula
		oSectHead	:= oReport:Section(5)
		oSectDet	:= oReport:Section(1) 
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
	ElseIf nOrdem == 6	//Depto + Nome
		oSectHead	:= oReport:Section(5)
		oSectDet	:= oReport:Section(3)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
	ElseIf nOrdem == 7 //C.Custo + Depto + Matricula
		oSectHead:= oReport:Section(4)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ") 
		oSectH2	:= oReport:Section(5)
		oSectH2:SetLineStyle()
		oSectH2:SetCharSeparator(": ")
		oSectDet	:= oReport:Section(1)	     
	ElseIf nOrdem == 8 //C.Custo + Depto + Nome
		oSectHead:= oReport:Section(4)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ") 
		oSectH2	:= oReport:Section(5)
		oSectH2:SetLineStyle()
		oSectH2:SetCharSeparator(": ")
		oSectDet	:= oReport:Section(3)	
	ElseIf nOrdem == 9 //RegPatronal + Matricula             
		oSectHead:= oReport:Section(6)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ") 
		oSectDet	:= oReport:Section(1)	    
	ElseIf nOrdem == 10 //RegPatronal + Nome
		oSectHead:= oReport:Section(6)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ") 
		oSectDet	:= oReport:Section(3)    
	EndIf
#ENDIF


If !(AllTrim(oReport:Title()) == cTitulo)
	cTitulo	:= oReport:Title()
Endif

If nOrdem == 3 .Or. nOrdem == 4
	oSectDet:Cell( "RA_CC"):Disable()

	DEFINE BREAK oBreakCC OF oSectDet WHEN  {||(cAliasQry)->CCUSTO} TITLE OemToAnsi(STR0013) //"Total do Centro de Custo "
		oBreakCc:OnBreak({|x,y|cTitCC:=x})
    	oBreakCc:SetTotalText({||cTitCC:=OemToAnsi(STR0013)+" "+cTitCC})
    	oBreakCc:SetTotalInLine(.F.)                                                                

ElseIf nOrdem == 5 .Or. nOrdem == 6
	oSectDet:Cell( "RA_DEPTO"  ):Disable() 
	oSectDet:Cell( "QB_DESCRIC"):Disable()
	oSectHead:Cell("QB_DESCRIC"):Enable()

	DEFINE BREAK oBreakDp OF oSectHead WHEN  {||(cAliasQry)->RA_DEPTO} TITLE STR0018 //"Total do Departamento"
		oBreakDp:OnBreak({|x,y|cTitDp:=x})	
    	oBreakDp:SetTotalText({||cTitDp:=OemToAnsi(STR0018)+" "+cTitDp})

ElseIf nOrdem == 7 .Or. nOrdem == 8
	oSectDet:Cell( "RA_DEPTO"  ):Disable() 
	oSectDet:Cell( "QB_DESCRIC"):Disable()
	oSectH2:Cell("QB_DESCRIC"):Enable()

	DEFINE BREAK oBreakDp OF oSectHead WHEN  {||(cAliasQry)->RA_DEPTO} TITLE STR0018 //"Total do Departamento"
		oBreakDp:OnBreak({|x,y|cTitDp:=x})	
    	oBreakDp:SetTotalText({||cTitDp:=OemToAnsi(STR0018)+" "+cTitDp})
    	oBreakDp:SetTotalInLine(.F.)                                                                
EndIf
                                  
If nOrdem == 1 .Or. nOrdem == 2
	DEFINE BREAK oBreakFil OF oSectDet  WHEN {||(cAliasQry)->RA_FILIAL} TITLE OemToAnsi(STR0019) //"Total da Filial "
Else
	DEFINE BREAK oBreakFil OF oReport WHEN {||(cAliasQry)->RA_FILIAL} TITLE OemToAnsi(STR0019) //"Total da Filial "
EndIf
	
	oBreakFil:OnBreak({|x,y|cTitFil:=x,	oSectDet:SetHeaderSection(.T.)})	
   	oBreakFil:SetTotalText({||cTitFil:=OemToAnsi(STR0019)+" "+cTitFil})
   	oBreakFil:SetTotalInLine(.F.)

For nCont:= 1 to Len(Alltrim(cCodigos)) Step 3
	cCellVerba	:= Substr(cCodigos,nCont,3)
	If PosSrv(cCellVerba,xFilial("SRA"),"RV_COD" ) == cCellVerba
                          
		lTpHora  := PosSrv(cCellVerba,xFilial("SRA"),"RV_TIPO") == "H" //Verba do tipo Dias/Horas
		
		DEFINE CELL NAME (cCellVerba) OF oSectDet TITLE cCellVerba PICTURE "@E 99,999,999,999.99" SIZE 20 ;
				BLOCK {||(cAliasQry)->&(cCellVerba)}
		oSectDet:Cell(cCellVerba):SetHeaderAlign("RIGHT")
		oSectDet:Cell(cCellVerba):SetAutoSize()		
		oSectDet:Cell(cCellVerba):SetTitle(cCellVerba+"-"+DescPd(cCellVerba,xFilial("SRA"),10))	//Cod.+Descricao

		If !lTpHora .Or. !lVlDiaHor
			If lImpEmpr
				DEFINE FUNCTION NAME ("T"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM PICTURE "@E 99,999,999,999.99"	NO END SECTION 
			EndIf
			If nOrdem == 3 .Or. nOrdem == 4
				DEFINE FUNCTION NAME ("C"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM BREAK oBreakCC NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
			ElseIf nOrdem == 5 .Or. nOrdem == 6
				DEFINE FUNCTION NAME ("D"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM BREAK oBreakDp NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
			EndIf
			DEFINE FUNCTION NAME ("F"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM BREAK oBreakFil NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
		Else
			If lImpEmpr
				DEFINE FUNCTION NAME ("T"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION TIMESUM PICTURE "@E 99,999,999,999.99"	NO END SECTION 
			EndIf
			If nOrdem == 3 .Or. nOrdem == 4
				DEFINE FUNCTION NAME ("C"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION TIMESUM BREAK oBreakCC NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
			ElseIf nOrdem == 5 .Or. nOrdem == 6
				DEFINE FUNCTION NAME ("D"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION TIMESUM BREAK oBreakDp NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
			EndIf
			DEFINE FUNCTION NAME ("F"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION TIMESUM BREAK oBreakFil NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
		EndIf
		aAdd(aQryVerba,AllTrim(cCellVerba))                                                               
	EndIf
Next

If Len(aQryVerba) == 0
	MsgAlert(OemToAnsi(STR0024),OemToAnsi(STR0023))	//"N'ao foi selecionada nenhuma verba para impress'ao." ### "Aten;'ao!"
	RestArea(aAreaRep)
	Return
EndIf

oSectDet:Cell("RA_MAT"    ):Enable()
oSectDet:Cell("RA_NOME"   ):Enable()
oSectDet:Cell("RA_CC"     ):Disable()
oSectDet:Cell("RA_DEPTO"  ):Disable()
oSectDet:Cell("RA_MAT"    ):SetBlock({||Iif(lRepete,"",(cAliasQry)->RA_MAT )})
oSectDet:Cell("RA_NOME"   ):SetBlock({||Iif(lRepete,"",(cAliasQry)->RA_NOME)})
	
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

#IFDEF TOP

	MakeSqlExpr(cPerg)    

	If nOrdem == 1
		cOrdem := "%TRB.RA_FILIAL,TRB.RA_MAT"
		cTitulo += " - " + OemToAnsi(STR0004)	//Matrícula
	ElseIf nOrdem == 2
		cOrdem := "%TRB.RA_FILIAL,TRB.RA_NOME,TRB.RA_MAT"
		cTitulo += " - " + OemToAnsi(STR0006)	//Nome
	ElseIf nOrdem == 3
		cOrdem := "%TRB.RA_FILIAL,TRB.CCUSTO,TRB.RA_MAT"
		cTitulo += " - " + OemToAnsi(STR0007) 	//"Centro de Custo"
		cTitulo += " + " + OemToAnsi(STR0004)	//" + Matrícula"
	ElseIf nOrdem == 4                    
		cOrdem := "%TRB.RA_FILIAL,TRB.CCUSTO,TRB.RA_NOME,TRB.RA_MAT"
		cTitulo += " - " + OemToAnsi(STR0007)	//"Centro de Custo"
		cTitulo += " + " + OemToAnsi(STR0006)	//" + Nome"
	ElseIf nOrdem == 5
		cOrdem := "%TRB.RA_FILIAL,TRB.RA_DEPTO,TRB.RA_MAT" 
		cTitulo += " - " + OemToAnsi(STR0009)	//"Departamento"
		cTitulo += " + " + OemToAnsi(STR0004)	//" + Matrícula"
	ElseIf nOrdem == 6
		cOrdem := "%TRB.RA_FILIAL,TRB.RA_DEPTO,TRB.RA_NOME,TRB.RA_MAT"
		cTitulo += " - " + OemToAnsi(STR0009) 	//"Departamento"
		cTitulo += " + " + OemToAnsi(STR0006)	//" + Nome"
	ElseIf nOrdem == 7
		cOrdem  := "%TRB.RA_FILIAL,TRB.CCUSTO,TRB.RA_DEPTO,TRB.RA_MAT"		
		cTitulo += " - " + OemToAnsi(STR0007)	//"Centro de Custo"
		cTitulo += " + " + OemToAnsi(STR0009) 	//"Departamento"
		cTitulo += " + " + OemToAnsi(STR0004)	//"Matrícula"
	ElseIf nOrdem == 8
		cOrdem  := "%TRB.RA_FILIAL,TRB.CCUSTO,TRB.RA_DEPTO,TRB.RA_NOME, TRB.RA_MAT"		
		cTitulo += " - " + OemToAnsi(STR0007)	//"Centro de Custo"
		cTitulo += " + " + OemToAnsi(STR0009) 	//"Departamento"
		cTitulo += " + " + OemToAnsi(STR0006)	//"Nome" 
	ElseIf nOrdem == 9
		cOrdem  := "%TRB.RA_FILIAL,TRB.RA_CODRPAT,TRB.RA_MAT,TRB.RA_DEPTO"		
		cTitulo += " - " + OemToAnsi(STR0026)	//"Registro Patronal"
		cTitulo += " + " + OemToAnsi(STR0004) 	//"Matricula" 
	ElseIf nOrdem == 10
		cOrdem  := "%TRB.RA_FILIAL,TRB.RA_CODRPAT,TRB.RA_NOME,TRB.RA_DEPTO"		
		cTitulo += " - " + OemToAnsi(STR0026)	//"Registro Patronal"
		cTitulo += " + " + OemToAnsi(STR0006) 	//"Matricula"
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
 
	cVerQry	+= "RGB.RGB_SEMANA SEMANA, " 
	cVerQry	+= "RGB.RGB_PROCES PROCES, "
	cVerQry	+= "RGB.RGB_PERIOD PERIODO, " 
	cVerQry	+= "RGB.RGB_ROTEIR ROTEIR, " 
	cVerQry	+= "RGB.RGB_SEQ SEQ "                            	
	cVerQry	+= "FROM " 
	cVerQry	+= RetSqlName("SRA")  + " SRA "
	cVerQry	+= "INNER JOIN  " 
	cVerQry	+= RetSqlName("RGB")  + " RGB ON "
	cVerQry	+= "SRA.RA_FILIAL = RGB.RGB_FILIAL AND "
	cVerQry	+= "SRA.RA_MAT = RGB.RGB_MAT "
	cVerQry	+= "WHERE " 
	cVerQry	+= Iif(Empty(cFiltro),"",cFiltro + " AND ")  
	cVerQry	+= "RGB.RGB_PROCES  = Upper('" + cProcesso  + "') AND "
	cVerQry	+= "RGB.RGB_PERIOD  = Upper('" + cPeriodo   + "') AND " 
	cVerQry	+= "RGB.RGB_ROTEIR  = Upper('" + cRoteiro   + "') AND "
	cVerQry	+= "RGB.RGB_SEMANA  = Upper('" + cPagamento + "') AND " 
	cVerQry	+= "SRA.D_E_L_E_T_= ' ' AND RGB.D_E_L_E_T_= ' ' "
	
	cVerQry0	:= "SELECT DISTINCT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_CC, SRA.RA_NOME, SRA.RA_DEPTO, "
	cVerQry0	+= "SRA.RA_SITFOLH, RGB.RGB_FILIAL FILIAL, RGB.RGB_MAT MAT, RGB.RGB_CC CCUSTO, " 
	If cPaisLoc == "MEX"
	 	cVerQry0 	+= "SRA.RA_CODRPAT,"		    
    EndIf

	aVerQry	:= Array(Len(aQryVerba))
	For nReg	:= 1 to Len(aVerQry)
		aVerQry[nReg] := cVerQry0	
	Next
	
	For nReg := 1 to Len(aQryVerba)
		cSum	 += Iif(Empty(cSum),"",", ")
		cDiasHor += Iif(Empty(cDiasHor),"",", ")
		cSum	 += " SUM(V" + aQryVerba[nReg] + ") V" + aQryVerba[nReg]
		cDiasHor += " SUM(H" + aQryVerba[nReg] + ") H" + aQryVerba[nReg]		
		    
		For nCont	:= 1 to Len(aVerQry)
			If nReg == nCont
			    aVerQry[nReg]	+= "RGB.RGB_HORAS H" + aQryVerba[nReg] + ", " + "RGB.RGB_VALOR V" + aQryVerba[nReg] + ", "
			Else
				aVerQry[nCont]	+= "0 H" + aQryVerba[nReg] + ", " + "0 V" + aQryVerba[nReg] + ", " 
			EndIf
		Next
	Next
    
	cUnion	:= Iif(!Empty(aVerQry[1]), " (" + aVerQry[1] + cVerQry + " AND " + "RGB.RGB_PD = '" + aQryVerba[1]  + "' ", "")

	For nCont	:= 2 to Len(aVerQry)
		cUnion	+= Iif(!Empty(aVerQry[nCont]), " UNION ALL " + aVerQry[nCont] + cVerQry + " AND " + "RGB.RGB_PD = '" + aQryVerba[nCont] + "' ", "")
	Next
	        
	cUnion		+= ") TRB " 
	If nOrdem == 9 .Or. nOrdem == 10   
		cUnion += " Inner Join "+ RetSqlName("RCO") +" RCO On RCO.RCO_CODIGO=TRB.RA_CODRPAT "
		If RhFilial("RCO" , SRA->RA_FILIAL)!= Space(FWGETTAMFILIAL)
			cUnion += " And RCO.RCO_FILIAL=TRB.RA_FILIAL "		
		EndIf
		cCpoAdic	:= "%,RCO.RCO_FILIAL , RCO.RCO_CODIGO, RCO.RCO_NREPAT, RCO.RCO_NOME%"
	end if                                                                                          
	
	If nOrdem == 5 .OR. nOrdem == 6 .OR. nOrdem == 7 .OR. nOrdem == 8 
		cCpoAdic := "%,SQB.QB_DESCRIC %"
		cJoinDepto := " INNER JOIN " + retSqlName("SQB") + " SQB "
		cJoinDepto += "ON SQB.QB_DEPTO=TRB.RA_DEPTO "
		cJoinDepto += "AND SQB.QB_FILIAL="+Iif(RhFilial("SQB",SRA->RA_FILIAL) == Space(FWGETTAMFILIAL), "'"+Space(FWGETTAMFILIAL)+"'","TRB.RA_FILIAL")

		cUnion += cJoinDepto
	EndIf
	            	
	cUnion		+= Iif(Empty(cOrgJoin),"",cOrgJoin)                                                
	cUnion		:= "%" + cUnion		+ "%"
	cFiltro		:= "%" + cFiltro	+ "%"
	cSitQuery	:= "%" + cSitQuery	+ "%"
	cCatQuery	:= "%" + cCatQuery	+ "%"
	cSum		:= "%" + cSum 		+ "%"
	cDiasHor	:= "%" + cDiasHor	+ "%"	
               
	cCpoDelim	:= "%RA_FILIAL "
	cCpoDelim	+= Iif(!Empty(cCpoQuebra),","+AllTrim(cCpoQuebra)+"%","%")
/*
	SRA->( dbCloseArea() ) //Fecha o SRA para uso da Query
	RGB->( dbCloseArea() ) //Fecha o RGB para uso da Query
*/
	//-- Altera o titulo do relatorio
	oReport:SetTitle(cTitulo)

	If nOrdem == 1 .Or. nOrdem == 2
		BEGIN REPORT QUERY oSectDet
	Else
		BEGIN REPORT QUERY oSectHead
	EndIf
    
	If cPaisLoc == "MEX"
		BeginSql alias cAliasQry
			SELECT 	TRB.RA_FILIAL, TRB.RA_MAT, TRB.RA_CC,  		TRB.RA_NOME, 	TRB.RA_DEPTO, 	TRB.RA_SITFOLH,	TRB.FILIAL, 
					TRB.MAT,       TRB.CCUSTO, %exp:cDiasHor%, %exp:cSum%, 	TRB.SEMANA,  	TRB.PROCES,   	TRB.PERIODO,    
					TRB.ROTEIR,    TRB.SEQ, 	TRB.RA_CODRPAT 	%exp:cCpoAdic%
			FROM  	%exp:cUnion% 
			GROUP BY TRB.RA_FILIAL, TRB.RA_MAT, TRB.RA_CC,  TRB.RA_NOME, TRB.RA_DEPTO, TRB.RA_SITFOLH, TRB.FILIAL, 
					TRB.MAT,        TRB.CCUSTO, TRB.SEMANA, TRB.PROCES,  TRB.PERIODO,  TRB.ROTEIR,    TRB.SEQ, 
				   	TRB.RA_CODRPAT %exp:cCpoAdic%
			ORDER BY %exp:cOrdem%
		EndSql   
    Else
		BeginSql alias cAliasQry
			SELECT 	TRB.RA_FILIAL, TRB.RA_MAT, TRB.RA_CC,  TRB.RA_NOME, TRB.RA_DEPTO, TRB.RA_SITFOLH, TRB.FILIAL, 
					TRB.MAT,       TRB.CCUSTO, %exp:cDiasHor%, %exp:cSum%, TRB.SEMANA,  TRB.PROCES,   TRB.PERIODO,    
					TRB.ROTEIR,    TRB.SEQ %exp:cCpoAdic%
			FROM  	%exp:cUnion% 
			GROUP BY TRB.RA_FILIAL, TRB.RA_MAT, TRB.RA_CC,  TRB.RA_NOME, TRB.RA_DEPTO, TRB.RA_SITFOLH, TRB.FILIAL, 
					TRB.MAT,        TRB.CCUSTO, TRB.SEMANA, TRB.PROCES,  TRB.PERIODO,  TRB.ROTEIR,    TRB.SEQ %exp:cCpoAdic%
			ORDER BY %exp:cOrdem%
		EndSql   
    EndIf
    
	If nOrdem == 1 .Or. nOrdem == 2
		END REPORT QUERY oSectDet
	ElseIf nOrdem == 3 .Or. nOrdem == 4
		END REPORT QUERY oSectHead
		oSectDet:SetParentQuery()
		oSectDet:SetParentFilter({|cParam|RA_FILIAL+CCUSTO==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->CCUSTO})
	ElseIf nOrdem == 5 .Or. nOrdem == 6                             
		END REPORT QUERY oSectHead
		oSectDet:SetParentQuery()
		oSectDet:SetParentFilter({|cParam|RA_FILIAL+RA_DEPTO==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_DEPTO})
	ElseIf nOrdem == 7 .OR. nOrdem == 8             
		END REPORT QUERY oSectHead
		oSectH2:SetParentQuery()                                                                                       
		oSectDet:SetParentQuery() 
		oSectH2:SetParentFilter({|cParam|RA_FILIAL+CCUSTO==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->CCUSTO})                                                                                       
		oSectDet:SetParentFilter({|cParam|RA_FILIAL+RA_DEPTO+CCUSTO==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_DEPTO+(cAliasQry)->CCUSTO})
	ElseIf nOrdem == 9 .Or. nOrdem == 10
		END REPORT QUERY oSectHead	
		oSectDet:SetParentQuery()                                                                                      
		oSectDet:SetParentFilter({|cParam|RA_CODRPAT==cParam},{||(cAliasQry)->RCO_CODIGO})
	EndIf


#ENDIF

oReport:OnPageBreak({||	oSectionh:Init(), oSectionh:PrintLine(), oSectionh:Finish(), oReport:ThinLine(), ;
						oSectDet:SetHeaderSection(.T.)})	
	
#IFDEF TOP

	//-- Verifica se o usuário cancelou a impressão do relatorio
	If oReport:Cancel()
		Return
	EndIf               

	dbSelectArea( cAliasQry )

	For nCont:= 1 to Len(Alltrim(cCodigos)) Step 3
		oSectDet:Cell(Substr(cCodigos,nCont,3)):SetTitle(Substr(cCodigos,nCont,3)+"-"+DescPd(Substr(cCodigos,nCont,3),(cAliasQry)->RA_FILIAL,8))	//Cod.+Descricao
	Next

	If (nOrdem == 3 .Or. nOrdem == 4) 
		oSectHead:SetLineCondition({||!Empty((cAliasQry)->CCUSTO)})
	EndIf
	oSectDet:SetLineCondition({||fAcumValores(@oSectDet,cCodigos)})

	//-- Define o total da regua da tela de processamento do relatorio
//	cCountQ := " SELECT COUNT(*) NRECS FROM ( "+ SUBSTR(GetLastQuery()[2],1,At("ORDER BY",GetLastQuery()[2])-1) + ") Y"
//	dbUseArea(.T., 'TOPCONN', TcGenQry(,,cCountQ), 'QTREGIS', .F., .F. ) 
//	oReport:SetMeter(QTREGIS->NRECS)  
//	QTREGIS->( dbCloseArea() ) 

	If nOrdem == 1 .Or. nOrdem == 2 
	    oSectDet:Print()
	Else
		oSectHead:Print()
	EndIf
#ENDIF

RestArea(aAreaRep)
	        
Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fAcumValores() ³ Autor ³ Tania Bronzeri   ³ Data ³29/10/2007³±±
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
Local nAcum		:= 0
Local lRet		:= .T.
           
For nCont	:= 1 to Len(Alltrim(cCodigos)) Step 3
	cPd		:= Substr(cCodigos,nCont,3)
	If !lVlDiaHor
		oSection1:Cell(cPd):SetValue((cAliasQry)->&("V"+cPd))
		nAcum += (cAliasQry)->&("V"+cPd)
	Else
		oSection1:Cell(cPd):SetValue((cAliasQry)->&("H"+cPd))
		nAcum += (cAliasQry)->&("H"+cPd)		
	EndIf
Next

//lRet	:= Iif( !(nAcum == 0),.T.,.F.)
If !(nAcum == 0) 
	If cRepete == ((cAliasQry)->RA_FILIAL + (cAliasQry)->RA_MAT)
		lRepete	:= .T.
	Else
		lRepete := .F.
		cRepete := ((cAliasQry)->RA_FILIAL + (cAliasQry)->RA_MAT)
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
±±³ Uso      ³ GPER105                                                         ³±±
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

Local aArea  := GetArea()
Local aRegs  := {}
Local aHelpP := {}
Local aHelpI := {}
Local aHelpE := {}
Local cHelp  := ""

dbSelectArea("SX1")
dbSetOrder(1)

If SX1->(dbSeek("GPE105R   "+"04"))
	If ( AllTrim(SX1->X1_F3) != AllTrim("SRA05") )
		RecLock("SX1",.F.)
			SX1->X1_F3 := "SRA05"
		SX1->(MsUnlock())
	EndIf
EndIf

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ "Verbas Tipo Horas/Dias?"                                 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
If !SX1->( dbSeek( PADR("GPE105R", 10) + "14") ) .Or. !( AllTrim(SX1->X1_PERGUNT) == "Verbas Tipo Horas/Dias?" )
	
	aHelpP:= {	"Informe se deseja imprimir as verbas ",;
				"com o valor ou a quantidade de Horas ",;
				"ou Dias." }
	aHelpI:= {	"Informe se deseja imprimir as verbas ",;
				"com o valor ou a quantidade de Horas ",;
				"ou Dias." }
	aHelpE:= {	"Informe se desea imprimir los        ",;
				"conceptos con el valor o la cantidad ",;
				"de horas o dias." }
	PutSX1Help("P"+".GPE105R14.",aHelpP,aHelpI,aHelpE,.T.)
	aAdd(aRegs,{"GPE105R   ","14","Verbas Tipo Horas/Dias?"	,"¿Conceptos Tp. Horas/Dias?","Verbas Tipo Horas/Dias?"	,"MV_CHE","C",1,0,1,"C","NaoVazio()","MV_PAR14","Valor","Valor","Valor","","","Horas/Dias","Horas/Dias","Horas/Dias","","","","","","","","","","","","","","","","","","","S",{},{},{},".GPE105R14."})

EndIf

If SX1->( dbSeek( PADR("GPE105R", 10) + "05") )
	If !( AllTrim(SX1->X1_GSC) == "R" ) .Or. !( AllTrim(SX1->X1_CNT01) == "RA_NOME" )
		RecLock("SX1",.F.)
			SX1->X1_GSC := "R"
			SX1->X1_CNT01 := "RA_NOME"
		SX1->(MsUnlock())
	EndIf	
Else
	aHelpP:= {"Informe intervalo de Nomes ou ",;
				"funcionários que deseja considerar para ",;
				"impressão de relatório."}
	aHelpI:= {"Informe intervalo de Nomes ou ",;
				"funcionários que deseja considerar para ",;
				"impressão de relatório."}
	aHelpE:= {	"Informe el intervalo de nombres de  ",;
				"empleados que desea considerar para ",;
				"imprimir el informe." }
	PutSX1Help("P"+".GPE105R05.",aHelpP,aHelpI,aHelpE,.T.)
	Aadd(aRegs,{cPerg,"05" ,"Nome ?"  ,"¿Nombre ?","Name ?" ,"MV_CH5","C" ,99      ,0      ,0     ,"R"  ,""     ,"MV_PAR05",""    ,""      ,""     ,"RA_NOME",""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"","" ,"S"  ,""      ,""      ,""     ,""})
EndIf

aHelpP:= {	"Informe intervalo de Departamentos ",;
			"que deseja considerar para impressão ",;
			"do relatório." }
aHelpE:= {	"Informe intervalo de departamentos ",;
			"que desea considerar para impresion ",;
			"del informe." }
aHelpI:= {	"Enter the Department range to be ",;
			"considered for printing the report." }
cHelp := ".RHDEPTO."
PutSX1Help("P"+cHelp,aHelpP,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel Tipo Tamanho  Decimal Presel  GSC   Valid   Var01      Def01 DefSPA1  DefEng1  Cnt01      Var02  Def02  DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3  GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"03" ,"Departamento ?"  ,"¿Departamento ?","Departmento ?" ,"MV_CH3","C" ,99      ,0      ,0     ,"R"  ,""     ,"MV_PAR03",""    ,""      ,""     ,"RA_DEPTO",""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"SQB","022" ,"S"  ,""      ,""      ,""     ,cHelp})



aHelpP:= {	"Informe o Roteiro de Cálculo que ",;
			"deseja considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el Procedimiento que desea ",;
			"considerar para impresion del informe." }
aHelpI:= {	"Enter the Roteiro to be considered ",;
			"for printing the report." }
cHelp := ".RHROTEIR."
PutSX1Help("P"+cHelp,aHelpP,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues     Pergunta Espanhol  Pergunta Ingles Variavel Tipo Tamanho Decimal Presel GSC   Valid Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
//Aadd(aRegs,{cPerg,"05" ,"Nome ?"  ,"¿Nombre ?","Name ?" ,"MV_CH5","C" ,99      ,0      ,0     ,"R"  ,""     ,"MV_PAR05",""    ,""      ,""     ,"RA_NOME",""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"","" ,"S"  ,""      ,""      ,""     ,cHelp})


ValidPerg(aRegs,"GPE105R",.T.)


RestArea(aArea)

Return (Nil)



