#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER111.CH"
#INCLUDE "REPORT.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER111   ºAutor  ³Mohanad Odeh        º Data ³ 04/04/2011   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para tratar a emissao do relatorio mensal.           º±±
±±º          ³ Formato Vertical                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Folha de pagamento  - Mexico                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador³ Data     ³    FNC    | Motivo da Alteracao                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMohanad O. ³16/03/2012³00000039492012|URU: Inclusão de AjustaSX1() para º±±
±±º           ³          ³     TENXQ3|acerto de opção de pergunte          º±±
±±ºFabio G.   ³05/07/2013³THNSZE     |Ajuste para correcao de Error.log da º±±
±±º           ³          ³           |referente a variavel oBreakFil.	   º±±
±±ºRicardo D. ³25/10/2016³TVNSHZ     |Inclusao do campo de CC para a ordem º±±
±±º           ³          ³           |2 para impressao da quebra de CC.    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPER111()

Local	oReport
Local	aArea 		:= GetArea()
Private cPerg		:= "GP100R"
Private aOrd		:={	OemToAnsi(STR0004)+"+"+OemToAnsi(STR0030)													,;	//1 - "Matricula + Lançamentos"	
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0030)							,;	//2 - "C.Custo + Matrícula + Lançamentos"
						OemToAnsi(STR0006)+"+"+OemToAnsi(STR0030) 	}													//3 - "Nome + Lançamentos"
						
Private cHDV		:= ""	//HORAS / DIAS / VALORES
Private cPDB		:= ""	//PROVENTOS / DESCONTOS / BASES
Private cAliasQry	:= ""
Private cTitulo		:= OemToAnsi(STR0001)	//"RELATÓRIO POR CÓDIGO"
Private nOrdem		:= 1
Private nSinAna   	:= 0
Private lCorpManage	:= fIsCorpManage( FWGrpCompany() )	// VERIFICA SE O CLIENTE POSSUI GESTÃO CORPORATIVA NO GRUPO LOGADO
If lCorpManage
	Private lEmpFil	  	:= !Empty(FWSM0Layout(cEmpAnt, 1)) // VERIFICA SE POSSUI TRATAMENTO PARA EMPRESA
	Private cLayoutGC 	:= FWSM0Layout(cEmpAnt)
	Private nStartEmp	:= At("E",cLayoutGC)
	Private nStartUnN	:= At("U",cLayoutGC)
	Private nEmpLength:= Len(FWSM0Layout(cEmpAnt, 1))
	Private nUnNLength:= Len(FWSM0Layout(cEmpAnt, 2))
EndIf 

If cPaisLoc == "URU"
	AjustaSx1()
EndIf

If !__cRDD == "TOPCONN"  // Verifica se esta utilizando ambiente TOP
	Help(" ",1,"ONLYTOP")
	Return
Endif

Pergunte(cPerg,.F.)

If TRepInUse()
	oReport := ReportDef()
	oReport:PrintDialog()
Endif

RestArea( aArea )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ReportDef  ³ Autor ³ Mohanad Odeh          ³ Data ³04/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Valores por Verba Vertical                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER111                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()
Local oReport 
Local oSecFun 
Local oSecLan      
Local oSecNom
Local oSecCtt
Local oSectionh  
Local cDesc1	:= OemToAnsi(STR0001) + OemToAnsi(STR0002) + OemToAnsi(STR0003)
					//"RELATORIO POR CODIGO" ### "SERA  IMPRESSO DE ACORDO COM OS PARAMETROS SOLICITADOS PELO" ### "USUARIO."

//CRIACAO DOS COMPONENTES DE IMPRESSAO
DEFINE REPORT oReport NAME "GPER111" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| R111Imp(oReport)} DESCRIPTION cDesc1

	oReport:SetTotalInLine(.F.)     // PARA TOTALIZAR EM LINHAS
	oReport:SetDynamic()   

	DEFINE SECTION oSecFun OF oReport TITLE OemToAnsi(STR0023) TABLES "SRA" ORDERS aOrd	//"FILIAL / FUNCIONARIO"

		DEFINE CELL NAME "RA_FILIAL"  OF oSecFun ALIAS "SRA"
		DEFINE CELL NAME "RA_CC"      OF oSecFun ALIAS "SRA" SIZE 15
		DEFINE CELL NAME "RA_MAT"     OF oSecFun ALIAS "SRA" SIZE 15 
		DEFINE CELL NAME "RA_NOME"    OF oSecFun ALIAS "SRA"
		DEFINE CELL NAME "RA_HRSMES"  OF oSecFun ALIAS "SRA" 
		DEFINE CELL NAME "RA_SALARIO" OF oSecFun ALIAS "SRA" 
	
		oSecFun:SetTotalInLine(.F.)
		oSecFun:Cell("RA_NOME"   ):SetCellBreak(.T.)
		oSecFun:Disable()
		oSecFun:SetDynamicKey(OemToAnsi(STR0004))	//"MATRICULA"

	DEFINE SECTION oSecLan OF oReport TITLE OemToAnsi(STR0029) TABLES "SRC", "SRD", "SRV", "SRA"	//VERBAS DO FUNCIONÁRIO

		DEFINE CELL NAME "RA_FILIAL" 	OF oSecLan ALIAS "SRA"
		DEFINE CELL NAME "RA_MAT" 		OF oSecLan ALIAS "SRA"
		DEFINE CELL NAME "RA_NOME"		OF oSecLan ALIAS "SRA"

		DEFINE CELL NAME "PXD"     OF oSecLan TITLE OemToAnsi(STR0024) SIZE 03	PICTURE "@!"	; 	//"Cod."
			BLOCK {||Upper((cAliasQry)->PXD)}		
		DEFINE CELL NAME "DESC"   OF oSecLan TITLE OemToAnsi(STR0025) SIZE 20	PICTURE "@!" 	;	//"Descrição"
			BLOCK {||Upper((cAliasQry)->DESCPD)}
		DEFINE CELL NAME "HORAS"  OF oSecLan TITLE OemToAnsi(STR0014) SIZE 08 PICTURE "@E 999,999.99"	;	//"HORAS"
			BLOCK {||(cAliasQry)->HORAS}
		DEFINE CELL NAME "PROVEN" OF oSecLan TITLE OemToAnsi(STR0026) SIZE 20 PICTURE "@E 99,999,999,999.99"	;	//"PROVENTO"
			BLOCK {||Iif(cPDB=="1" .Or. cPDB=="3",(cAliasQry)->VALOR,0)}
		DEFINE CELL NAME "DESCON" OF oSecLan TITLE OemToAnsi(STR0027) SIZE 20 PICTURE "@E 99,999,999,999.99"	;	//"DESCONTO"
			BLOCK {||Iif(cPDB=="2" .Or. cPDB=="4",(cAliasQry)->VALOR,0)}
		DEFINE CELL NAME "LIQUI"  OF oSecLan TITLE OemToAnsi(STR0028) SIZE 20 PICTURE "@E 99,999,999,999.99"		//"LIQUIDO"
		DEFINE CELL NAME "SINAL"  OF oSecLan TITLE "."   BLOCK {||cPDB} PICTURE "@!"
		
		oSecLan:Cell("HORAS" ):SetHeaderAlign("RIGHT")
		oSecLan:Cell("PROVEN"):SetHeaderAlign("RIGHT")		
		oSecLan:Cell("DESCON"):SetHeaderAlign("RIGHT")		
		oSecLan:Cell("LIQUI" ):SetHeaderAlign("RIGHT")
		oSecLan:Cell("SINAL" ):Disable()  
		oSecLan:Cell("RA_FILIAL"):Disable()
		oSecLan:Cell("RA_MAT"   ):Disable()
		oSecLan:Cell("RA_NOME"  ):Disable()

		oSecLan:SetTotalInLine(.F.)
	   	oSecLan:SetLineCondition({||	cPDB:=(cAliasQry)->TIPOCOD	})
		oSecLan:SetCharSeparator(": ")     
		oSecLan:Disable()
		oSecLan:SetDynamicKey(OemToAnsi(STR0030))	//"LANÇAMENTOS"
                                         
                                      
	DEFINE SECTION oSecNom OF oReport TITLE OemToAnsi(STR0023) TABLES "SRA" ORDERS aOrd	//"FILIAL / FUNCIONÁRIO"

		DEFINE CELL NAME "RA_FILIAL"  OF oSecNom ALIAS "SRA" 
		DEFINE CELL NAME "RA_CC"      OF oSecNom ALIAS "SRA" SIZE 15
		DEFINE CELL NAME "RA_NOME"    OF oSecNom ALIAS "SRA" 
		DEFINE CELL NAME "RA_MAT"     OF oSecNom ALIAS "SRA" SIZE 15
		DEFINE CELL NAME "RA_HRSMES"  OF oSecNom ALIAS "SRA" 
		DEFINE CELL NAME "RA_SALARIO" OF oSecNom ALIAS "SRA" 

		oSecNom:SetLineStyle()
		oSecNom:SetTotalInLine(.F.)
		oSecNom:Cell("RA_MAT"    ):SetCellBreak(.T.)
		oSecNom:Disable()
		oSecNom:SetDynamicKey(OemToAnsi(STR0006))	//"NOME"


	DEFINE SECTION oSecCtt OF oReport TABLES "CTT", "SRA" ORDERS aOrd TITLE OemToAnsi(STR0005) TOTAL IN COLUMN // "CENTRO DE CUSTO"
		
		DEFINE CELL NAME "CTT_FILIAL" 	OF oSecCtt ALIAS "CTT"
		DEFINE CELL NAME "RA_FILIAL" 	OF oSecCtt ALIAS "SRA"
		DEFINE CELL NAME "CTT_CUSTO"   	OF oSecCtt ALIAS "CTT" 

		oSecCtt:Disable()
		oSecCtt:SetDynamicKey(OemToAnsi(STR0005))	//"CENTRO DE CUSTO"

Return(oReport)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³Fun‡ao    ³ R111Imp    ³ Autor ³ Mohanad Odeh          ³ Data ³08/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Valores por Verba                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER102                                                      ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R111Imp(oReport)
Local oSectLanc	
Local oSectFunc
Local oSectCcus 
Local cFiltro 		:= ""   
Local cFiltroC 		:= ""   
Local cFiltroI 		:= ""   
Local cFiltro1 		:= ""   
Local cSitQuery		:= ""
Local cCatQuery		:= ""
Local cVerQuery		:= ""
Local cOrdem		:= ""
Local cTitFil		:= ""
Local cTitCC		:= ""
Local cTitFun		:= ""
Local cTitEFil		:= ""
Local cSinal		:= ""
Local cBrFil		:= ""
Local cBrCc			:= ""
Local cCpoQuebra	:= ""
Local cCpoQuebrI	:= ""  
Local cCpoQuebr1	:= ""
Local cCpoDelim		:= ""
Local cCpoDelI		:= ""
Local cCpoDel1		:= ""
Local cCpoDelD		:= ""
Local cCpoAdic		:= ""
Local cJoin			:= ""
Local cJoinC		:= ""
Local cJoinI		:= ""
Local cJoin1		:= ""
Local cNotDel		:= ""
Local cFilPd		:= ""
Local cFilCTT		:= ""
Local cAuxFil		:= ""
Local cStrings 		:= ""
Local nReg			:= 0
Local nX			:= 0
Local nY			:= 0

Private aVerbas		:= {}
Private aVerbasRet	:= {}
Private aVerbasSin	:= {}
Private nHrsMes		:= 0
Private nSalario	:= 0

nOrdem		:= oReport:GetOrder()

cSituacao   := mv_par10
cCategoria 	:= mv_par11
nSinAna   	:= mv_par07						// 1=ANALITICO OU 2=SINTETICO 
nRelat		:= mv_par05
cCodigos  	:= AllTrim(mv_par12)			// CODIGOS (VERBAS)
cCodigos  	+= AllTrim(mv_par13)
lAllVerbas 	:= If(mv_par08=1,.T.,.F.)		// IMPRIMIR TODAS AS VERBAS
lSalario  	:= If(mv_par09=1,.T.,.F.)		// SALARIO CADASTRO    
lImpLiq  	:= If(mv_par14=1,.T.,.F.)		// LISTAR TOTAL LÍQUIDO
lImpEmpr  	:= If(mv_par15=1,.T.,.F.)		// LISTAR TOTAL EMPRESA 
lBrkCc		:= Iif(mv_par16 == 1,.T.,.F.)	//Salta Pag. quebra C.Custo: 1=Sim; 2=Nao

If nOrdem == 1		//Matrícula
	oSectFunc 	:= oReport:Section(1)
	oSectLanc 	:= oReport:Section(2)
ElseIf nOrdem == 2	//C.Custo + Matrícula
	oSectCcus:= oReport:Section(4)
	oSectCcus:SetLineStyle()
	oSectCcus:SetCharSeparator("")
	oSectFunc	:= oReport:Section(1)
	oSectLanc	:= oReport:Section(2) 
	oSectFunc:Cell("RA_FILIAL"):Disable()
	oSectCcus:Cell("RA_FILIAL"):Disable()
	oSectFunc:Cell("RA_CC"    ):Disable()
ElseIf nOrdem == 3	//Nome
	oSectFunc	:= oReport:Section(3)
	oSectLanc	:= oReport:Section(2)
	oSectFunc:SetLineStyle(.F.)
EndIf

If !lImpLiq
	oSectLanc:Cell("LIQUI" ):Disable()
Endif

If !(AllTrim(oReport:Title()) == cTitulo)
	cTitulo	:= oReport:Title()
Endif

If nRelat == 1
	cTitulo += " " + OemToAnsi(STR0008)// DA FOLHA
ElseIf nRelat == 2
	cTitulo += " " + OemToAnsi(STR0009)// DA 2ª PARCELA 13° SALARIO
Else
	cTitulo += " " + OemToAnsi(STR0010)// DE VALORES EXTRAS
EndIf

If nSinAna == 1	//SINTETICO
	cTitulo	+= " - " + OemToAnsi(STR0032)	//SINTÉTICO

	oSectFunc:Cell("RA_CC"     ):Disable()
	oSectFunc:Cell("RA_MAT"    ):Disable()
	oSectFunc:Cell("RA_NOME"   ):Disable()
	oSectFunc:Cell("RA_HRSMES" ):Disable()
	oSectFunc:Cell("RA_SALARIO"):Disable()
	oSectFunc:SetCharSeparator("")          
	oSectFunc:Disable()       

	If nOrdem == 2 //C.CUSTO
		oSectFunc:Cell("RA_FILIAL"):Enable()
		oSectFunc:Cell("RA_CC"    ):Enable()
	Else
		oSectLanc:Hide()
	EndIf

Else		//ANALITICO
	cTitulo += " - " + OemToAnsi(STR0033) //ANALITICO
	If nOrdem == 1
		cTitulo += " - " + OemToAnsi(STR0011) + ": "  + OemToAnsi(STR0004)	// "ORDEM" ### "MATRICULA"
	ElseIf nOrdem == 3
		cTitulo += " - " + OemToAnsi(STR0011) + ": "  + OemToAnsi(STR0006)	// "ORDEM" ### "NOME"
	EndIf		              
	If nOrdem ==1 .Or. nOrdem ==2
		oSectFunc:Cell("RA_FILIAL" ):Enable()
		oSectFunc:Cell("RA_CC"     ):Enable() 
		oSectFunc:SetCharSeparator(": ")
	EndIf

	oSectFunc:Cell("RA_MAT"    ):Enable()
	oSectFunc:Cell("RA_NOME"   ):Enable()
	If lSalario
		oSectFunc:Cell("RA_HRSMES" ):Enable()
		oSectFunc:Cell("RA_SALARIO"):Enable()
	Else
		oSectFunc:Cell("RA_HRSMES" ):Disable()
		oSectFunc:Cell("RA_SALARIO"):Disable()
	EndIf

	DEFINE BREAK oBreakFun OF oSectFunc WHEN  oSectFunc:Cell("RA_MAT") TITLE STR0016 //"TOTAL DO FUNCIONÁRIO"

	DEFINE FUNCTION NAME "UTOTHORAS"  FROM oSectLanc:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0014) PICTURE "@E 999,999.99"         	//"HORAS"
	DEFINE FUNCTION NAME "UPROVVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0026) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "1" .Or. oSectLanc:Cell("SINAL" ):GetText() == "3" } 	//"PROVENTO"
	DEFINE FUNCTION NAME "UDESCVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0027) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "2" .Or. oSectLanc:Cell("SINAL" ):GetText() == "4" } 	//"DESCONTO"
	DEFINE FUNCTION NAME "ULIQVALOR"  FROM oSectLanc:Cell("LIQUI" ) FUNCTION ONPRINT BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0028) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("UPROVVALOR"):GetLastValue() - oSectLanc:GetFunction("UDESCVALOR"):GetLastValue()) } 	//"LIQUIDO"

	oBreakFun:OnBreak({|x,y|cTitFun:=OemToAnsi(STR0016)+" "+x})	 //"TOTAL DO FUNCIONÁRIO"
   	oBreakFun:SetTotalText({||cTitFun})
   	oBreakFun:SetTotalInLine(.F.)
	oBreakFun:OnPrintTotal({|| (oReport:SkipLine(), oReport:ThinLine()) })
EndIf

If nOrdem == 2 	//CENTRO DE CUSTO
	cTitulo 	+= " - " + OemToAnsi(STR0011) + ": " + OemToAnsi(STR0005) //CENTRO DE CUSTO
	If nRelat == 1
		cCpoQuebra	:= "RC_CC"
		If nSinAna == 1
			oSectFunc:Cell("RA_CC"):SetBlock({||(cAliasQry)->RC_CC})
		Endif
	ElseIf nRelat == 2
		cCpoQuebra := "RI_CC"
		If nSinAna == 1
			oSectFunc:Cell("RA_CC"):SetBlock({||(cAliasQry)->RI_CC})
		Endif		
	Else
		cCpoQuebra := "R1_CC"	  
		If nSinAna == 1
			oSectFunc:Cell("RA_CC"):SetBlock({||(cAliasQry)->R1_CC})
		Endif		
	Endif

	If nSinAna == 2		//ANALITICO
		DEFINE BREAK oBreakCc  OF oReport   WHEN  oSectCcus:Cell("CTT_CUSTO" ) TITLE OemToAnsi(STR0018) //"TOTAL DO CENTRO DE CUSTO"
		DEFINE BREAK oBreakFil OF oReport   WHEN  oSectCcus:Cell("RA_FILIAL" ) TITLE OemToAnsi(STR0017) //"TOTAL DA FILIAL"
	Else			//Sintetico  
		DEFINE BREAK oBreakCc  OF oSectFunc WHEN  oSectFunc:Cell("RA_CC"    ) TITLE OemToAnsi(STR0018) //"TOTAL DO CENTRO DE CUSTO"
		DEFINE BREAK oBreakFil OF oReport   WHEN  oSectFunc:Cell("RA_FILIAL") TITLE OemToAnsi(STR0017) //"TOTAL DA FILIAL"   
	EndIf         
	oBreakCc:lPageBreak := lBrkCc    

	DEFINE FUNCTION NAME "CTOTHORAS"  FROM oSectLanc:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0014) PICTURE "@E 999,999.99"         	//"HORAS"
	DEFINE FUNCTION NAME "CPROVVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0026) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "1" .Or. oSectLanc:Cell("SINAL" ):GetText() == "3" } 	//"PROVENTO"
	DEFINE FUNCTION NAME "CDESCVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0027) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "2" .Or. oSectLanc:Cell("SINAL" ):GetText() == "4" } 	//"DESCONTO"
 	DEFINE FUNCTION NAME "CLIQVALOR"  FROM oSectLanc:Cell("LIQUI" ) FUNCTION ONPRINT BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0028) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("CPROVVALOR"):GetLastValue() - oSectLanc:GetFunction("CDESCVALOR"):GetLastValue()) } 	//"LIQUIDO"

	oBreakCc:OnBreak({|x,y|cTitCC:=OemToAnsi(STR0018)+" "+x})	//"TOTAL CENTRO DE CUSTO"
    oBreakCc:SetTotalText({||cTitCC})
    oBreakCc:SetTotalInLine(.F.)                                                                

	If nSinAna == 2
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PXD"):GetValue(.T.) + "  " + oSectLanc:Cell("DESC"):GetValue(.T.)} CONTENT oSectLanc:Cell("HORAS") BREAK oBreakCc TITLE (OemToAnsi(STR0024) + " " + OemToAnsi(STR0025)) PICTURE "@E 9,999,999.99" NO END SECTION NO END REPORT //"HORAS"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0026) PICTURE "@E 9,999,999,999,999.99" NO END SECTION NO END REPORT	//"PROVENTOS"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0027) PICTURE "@E 9,999,999,999,999.99" NO END SECTION NO END REPORT	//"DESCONTOS"
	Endif
	
Endif

If nOrdem == 1 .Or. nOrdem == 3
	If nRelat == 1
		cCpoQuebra	:= "RC_FILIAL"
	ElseIf nRelat == 2
		cCpoQuebra	:= "RI_FILIAL"         
	Else
		cCpoQuebra	:= "R1_FILIAL" 
	Endif
	DEFINE BREAK oBreakFil OF oReport WHEN  oSectFunc:Cell("RA_FILIAL") TITLE STR0017 //"TOTAL DA FILIAL"
Endif

If lCorpManage .And. lImpEmpr
	If lEmpFil
		DEFINE BREAK oBreakEFil OF oReport   WHEN  { || Substr((cAliasQry)->FILIAL, nStartEmp, nEmpLength) }
	EndIf
EndIf

If lCorpManage .And. lImpEmpr .And. lEmpFil
	DEFINE FUNCTION NAME "FTOTHORAS"  FROM oSectLanc:Cell("HORAS")  FUNCTION SUM     BREAK oBreakEFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0014) PICTURE "@E 999,999.99"         	//"HORAS"
	DEFINE FUNCTION NAME "FPROVVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakEFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0026) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "1" .Or. oSectLanc:Cell("SINAL" ):GetText() == "3" } 	//"DESCONTO"
	DEFINE FUNCTION NAME "FDESCVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakEFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0027) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "2" .Or. oSectLanc:Cell("SINAL" ):GetText() == "4" } 	//"DESCONTO"
	DEFINE FUNCTION NAME "FLIQVALOR"  FROM oSectLanc:Cell("LIQUI" ) FUNCTION ONPRINT BREAK oBreakEFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0028) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("FPROVVALOR"):GetLastValue() - oSectLanc:GetFunction("FDESCVALOR"):GetLastValue()) } 	//"LIQUIDO"
ElseIf !lImpEmpr
	DEFINE FUNCTION NAME "FTOTHORAS"  FROM oSectLanc:Cell("HORAS")  FUNCTION SUM     BREAK oBreakFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0014) PICTURE "@E 999,999.99"         	//"HORAS"
	DEFINE FUNCTION NAME "FPROVVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0026) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "1" .Or. oSectLanc:Cell("SINAL" ):GetText() == "3" } 	//"DESCONTO"
	DEFINE FUNCTION NAME "FDESCVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0027) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "2" .Or. oSectLanc:Cell("SINAL" ):GetText() == "4" } 	//"DESCONTO"
	DEFINE FUNCTION NAME "FLIQVALOR"  FROM oSectLanc:Cell("LIQUI" ) FUNCTION ONPRINT BREAK oBreakFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0028) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("FPROVVALOR"):GetLastValue() - oSectLanc:GetFunction("FDESCVALOR"):GetLastValue()) } 	//"LIQUIDO"	
Else 
	DEFINE FUNCTION NAME "FTOTHORAS"  FROM oSectLanc:Cell("HORAS")  FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0014) PICTURE "@E 999,999.99"         	//"HORAS"
	DEFINE FUNCTION NAME "FPROVVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0026) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "1" .Or. oSectLanc:Cell("SINAL" ):GetText() == "3" } 	//"DESCONTO"
	DEFINE FUNCTION NAME "FDESCVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0027) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "2" .Or. oSectLanc:Cell("SINAL" ):GetText() == "4" } 	//"DESCONTO"
	DEFINE FUNCTION NAME "FLIQVALOR"  FROM oSectLanc:Cell("LIQUI" ) FUNCTION ONPRINT BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0028) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("FPROVVALOR"):GetLastValue() - oSectLanc:GetFunction("FDESCVALOR"):GetLastValue()) } 	//"LIQUIDO"
Endif	
 

oBreakFil:OnBreak({|x,y|cTitFil:=OemToAnsi(STR0017)+" "+x })	//"TOTAL FILIAL"
oBreakFil:SetTotalText({||cTitFil})
oBreakFil:SetTotalInLine(.F.)

If lCorpManage .Or. !lImpEmpr
	DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PXD"):GetValue(.T.) + "  " + oSectLanc:Cell("DESC"):GetValue(.T.)} CONTENT oSectLanc:Cell("HORAS") BREAK oBreakFil TITLE (OemToAnsi(STR0024) + " " + OemToAnsi(STR0025)) PICTURE "@E 9,999,999.99" NO END SECTION  NO END REPORT 	//"HORAS"
	DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0026) PICTURE "@E 9,999,999,999,999.99" NO END SECTION NO END REPORT	//"PROVENTOS"
	DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0027) PICTURE "@E 9,999,999,999,999.99" NO END SECTION NO END REPORT	//"DESCONTOS"
Else
	DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PXD"):GetValue(.T.) + "  " + oSectLanc:Cell("DESC"):GetValue(.T.)} CONTENT oSectLanc:Cell("HORAS") BREAK oBreakFil TITLE (OemToAnsi(STR0024) + " " + OemToAnsi(STR0025)) PICTURE "@E 9,999,999.99" NO END SECTION  	//"HORAS"
	DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0026) PICTURE "@E 9,999,999,999,999.99" NO END SECTION 	//"PROVENTOS"
	DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0027) PICTURE "@E 9,999,999,999,999.99" NO END SECTION 	//"DESCONTOS"
Endif	

If lCorpManage .And. lImpEmpr
   	If lEmpFil
		DEFINE FUNCTION NAME "FTEFLHORA"  FROM oSectLanc:Cell("HORAS")  FUNCTION SUM     BREAK oBreakFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0014) PICTURE "@E 999,999.99"        	//"HORAS"
		DEFINE FUNCTION NAME "FTEPRVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0026) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "1" .Or. oSectLanc:Cell("SINAL" ):GetText() == "3" } 	//"DESCONTO"
		DEFINE FUNCTION NAME "FTEDSVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0027) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "2" .Or. oSectLanc:Cell("SINAL" ):GetText() == "4" } 	//"DESCONTO"
        DEFINE FUNCTION NAME "FLEFLVALB"  FROM oSectLanc:Cell("LIQUI") FUNCTION ONPRINT BREAK oBreakFil NO END SECTION NO END REPORT TITLE OemToAnsi(STR0028)  PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("FTEPRVALOR"):GetLastValue() - oSectLanc:GetFunction("FTEDSVALOR"):GetLastValue()) }        //"LIQUIDO"

		oBreakEFil:OnBreak({ |x,y| cTitEFil := OemToAnsi(STR0019) + " " + x, oReport:ThinLine()})	//"TOTAL DA EMPRESA"
		oBreakEFil:SetTotalText({ || cTitEFil })
		oBreakEFil:SetTotalInLine(.F.) 

		DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {||oSectLanc:Cell("PXD"):GetValue(.T.) + "  " + oSectLanc:Cell("DESC"):GetValue(.T.)} CONTENT oSectLanc:Cell("HORAS") BREAK oBreakEFil TITLE (OemToAnsi(STR0024) + " " + OemToAnsi(STR0025)) PICTURE "@E 9,999,999.99" NO END SECTION NO END REPORT 	//"HORAS"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakEFil TITLE OemToAnsi(STR0026) PICTURE "@E 9,999,999,999,999.99" NO END SECTION NO END REPORT	//"PROVENTOS"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakEFil TITLE OemToAnsi(STR0027) PICTURE "@E 9,999,999,999,999.99" NO END SECTION NO END REPORT	//"DESCONTOS"
	EndIf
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

MakeSqlExpr(cPerg)

If nOrdem == 1
	cOrdem := "%RA_FILIAL,RA_MAT,PXD%"
ElseIf nOrdem == 3
	cOrdem := "%RA_FILIAL,RA_NOME,RA_MAT,PXD%"
ElseIf nOrdem == 2
	cOrdem := "%RA_FILIAL,CCUSTO,RA_MAT,PXD%"
Endif

// REMOVE CARACTERES INVALIDOS
cStrings := "*/@#$%&()+?!"
For nY := 0 to Len(cStrings)
	cCodigos := AllTrim(StrTran(cCodigos, substr(cStrings, nY,1), ""))
Next nY


If !lAllVerbas
	For nReg:=1 to Len(cCodigos) step 3
		cVerQuery += "'"+Subs(cCodigos,nReg,3)+"'"
		If ( nReg+1 ) <= Len(cCodigos)
			cVerQuery += "," 
		Endif
	Next nReg 
	cVerQuery	:= Subs(cVerQuery,1,Len(cVerQuery)-1)
EndIf
	
cSitQuery	:= "%" + cSitQuery + "%"
cCatQuery	:= "%" + cCatQuery + "%"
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

//=== Matricula
If !Empty(mv_par03)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro	+= mv_par03
EndIf

//=== Nome
If !Empty(mv_par04)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro += mv_par04
EndIf

//Semana
If !Empty(mv_par06) .And. !mv_par06 == "99"
	cFiltroC := " AND SRC.RC_SEMANA = '" + MV_PAR06 + "' "
	cFiltro1 := " AND SR1.R1_SEMANA = '" + MV_PAR06 + "' "	
Endif

//== Verbas
If !lAllVerbas
	cFiltroC += cFiltro + ;
				Iif(!Empty(cVerQuery) .And. !Empty(cFiltro)," AND ","") + ;
				Iif(!Empty(cVerQuery)," SRC.RC_PD IN ("+cVerQuery+")","")
	cFiltroI += cFiltro + ;
				Iif(!Empty(cVerQuery) .And. !Empty(cFiltro)," AND ","") + ;
				Iif(!Empty(cVerQuery)," SRI.RI_PD IN ("+cVerQuery+")","")
	cFiltro1 += cFiltro + ;
				Iif(!Empty(cVerQuery) .And. !Empty(cFiltro)," AND ","") + ;
				Iif(!Empty(cVerQuery)," SR1.R1_PD IN ("+cVerQuery+")","")

	cFiltroC	:= Iif(!Empty(cFiltroC)," AND "+cFiltroC+"","")
	cFiltroI	:= Iif(!Empty(cFiltroI)," AND "+cFiltroI+"","")
	cFiltro1	:= Iif(!Empty(cFiltro1)," AND "+cFiltro1+"","")
	cFiltro		:= Iif(!Empty(cFiltro )," AND "+cFiltro +"","")
Else
	If !Empty(cFiltro)
		cFiltroC	+= " AND "+cFiltro
		cFiltroI	+= " AND "+cFiltro
		cFiltro1	+= " AND "+cFiltro		
	EndIf
EndIf

cCpoDelim	:= "%RA_FILIAL "
cCpoDelim	+= Iif(!Empty(cCpoQuebra),","+AllTrim(cCpoQuebra),"")
cCpoDelim	+= "%"

If lCorpManage
	cFilPd	:= "%" + FWJoinFilial("SRA", "SRV") + "%"
	cFilCTT	:= FWJoinFilial("SRC", "CTT")
Else
	cFilPd	:= Iif(xFilial("SRV",SRA->RA_FILIAL) == "  ", "%SRV.RV_FILIAL = '  '%","%SRV.RV_FILIAL = SRA.RA_FILIAL%")
	cFilCTT	:= " SRC.RC_FILIAL = CTT.CTT_FILIAL "
Endif
SRA->( dbCloseArea() ) //Fecha o SRA para uso da Query

If nOrdem == 1 .Or. nOrdem == 3
	cCpoAdic	:= "%%"
	cJoin		:= "%%"
	cNotDel		:= "%%"
	BEGIN REPORT QUERY oSectFunc
ElseIf nOrdem == 2
	cCpoAdic	:= "% , CTT.CTT_FILIAL, CTT.CTT_CUSTO %"
	cJoin		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON " + cFilCTT +  "	AND SRC.RC_CC = CTT.CTT_CUSTO %"
	cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
	BEGIN REPORT QUERY oSectCcus
EndIf
cJoinC		:= Iif(Empty(cJoinC),cJoin,"%"+cJoinC+"%")
cJoinI		:= Iif(Empty(cJoinI),cJoin,"%"+cJoinI+"%")
cJoin1		:= Iif(Empty(cJoin1),cJoin,"%"+cJoin1+"%")

cJoinI		:= StrTran(cJoinI, "SRC", "SRI")
cJoinI		:= StrTran(cJoinI, "RC_", "RI_")

cJoin1		:= StrTran(cJoin1, "SRC", "SR1")
cJoin1		:= StrTran(cJoin1, "RC_", "R1_")

If nSinAna == 2  //Analitico

	cFiltroC	:= Iif(Empty(cFiltroC),"%%","%"+cFiltroC+"%")
	cFiltroI	:= Iif(Empty(cFiltroI),"%%","%"+cFiltroI+"%")
	cFiltro1	:= Iif(Empty(cFiltro1),"%%","%"+cFiltro1+"%")	
	cFiltro		:= Iif(Empty(cFiltro ),"%%","%"+cFiltro +"%")
	If nOrdem == 2
		cTitulo += " + " + OemToAnsi(STR0004)	//MATRICULA
	EndIf

	If nRelat == 1
		BeginSql alias cAliasQry
			SELECT	SRA.RA_FILIAL,          SRA.RA_MAT,         SRA.RA_CC,              SRA.RA_NOME,
					SRA.RA_HRSMES,      	SRA.RA_SALARIO,     SRA.RA_SITFOLH,
					SRC.RC_FILIAL FILIAL,   SRC.RC_MAT MAT, 	SRC.RC_FILIAL,      
					SRC.RC_CC CCUSTO,       SRC.RC_PD PXD,      SRC.RC_TIPO1 TIPO1,     
					SRC.RC_HORAS HORAS, 	SRC.RC_VALOR VALOR, SRC.RC_SEMANA SEMANA, 
					SRV.RV_COD CODPD,       SRV.RV_DESC DESCPD, SRV.RV_TIPOCOD TIPOCOD
					%exp:cCpoAdic%
			FROM %table:SRA% SRA
			INNER JOIN %table:SRC% SRC
			ON 	    SRA.RA_FILIAL = SRC.RC_FILIAL	AND
					SRA.RA_MAT    = SRC.RC_MAT		
			INNER JOIN %table:SRV% SRV
			ON		%exp:cFilPd%	AND
					SRV.RV_COD    = SRC.RC_PD		
			%exp:cJoinC%
			WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
			   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
					SRA.%notDel% %exp:cFiltroC% AND SRC.%notDel% %exp:cNotDel% AND SRV.%notDel%
			ORDER BY %exp:cOrdem%
		EndSql   
	Elseif nRelat == 2
		BeginSql alias cAliasQry
			SELECT	SRA.RA_FILIAL,          SRA.RA_MAT,         SRA.RA_CC,              SRA.RA_NOME,            
					SRA.RA_HRSMES,      	SRA.RA_SALARIO,     SRA.RA_SITFOLH,
					SRI.RI_FILIAL FILIAL,   SRI.RI_MAT MAT, 	SRI.RI_FILIAL,      
					SRI.RI_CC CCUSTO,       SRI.RI_PD PXD,      SRI.RI_TIPO1 TIPO1,     
					SRI.RI_HORAS HORAS, 	SRI.RI_VALOR VALOR, 
					SRV.RV_COD CODPD,       SRV.RV_DESC DESCPD, SRV.RV_TIPOCOD TIPOCOD
					%exp:cCpoAdic%
			FROM %table:SRA% SRA
			INNER JOIN %table:SRI% SRI
			ON 	    SRA.RA_FILIAL = SRI.RI_FILIAL	AND
					SRA.RA_MAT    = SRI.RI_MAT		
			INNER JOIN %table:SRV% SRV
			ON		%exp:cFilPd%	AND
					SRV.RV_COD    = SRI.RI_PD
			%exp:cJoinI%
			WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
			   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
					SRA.%notDel% %exp:cFiltroI% AND SRI.%notDel% %exp:cNotDel% AND SRV.%notDel%
			ORDER BY %exp:cOrdem%
		EndSql
	Else
		BeginSql alias cAliasQry
			SELECT	SRA.RA_FILIAL,          SRA.RA_MAT,         SRA.RA_CC,              SRA.RA_NOME,
					SRA.RA_HRSMES,      	SRA.RA_SALARIO,     SRA.RA_SITFOLH,
					SR1.R1_FILIAL FILIAL,   SR1.R1_MAT MAT, 	SR1.R1_FILIAL,      
					SR1.R1_CC CCUSTO,       SR1.R1_PD PXD,      SR1.R1_TIPO1 TIPO1,     
					SR1.R1_HORAS HORAS, 	SR1.R1_VALOR VALOR, SR1.R1_SEMANA SEMANA, 
					SRV.RV_COD CODPD,       SRV.RV_DESC DESCPD, SRV.RV_TIPOCOD TIPOCOD
					%exp:cCpoAdic%
			FROM %table:SRA% SRA    
			INNER JOIN %table:SR1% SR1
			ON 	    SRA.RA_FILIAL = SR1.R1_FILIAL	AND
					SRA.RA_MAT    = SR1.R1_MAT		
			INNER JOIN %table:SRV% SRV
			ON		%exp:cFilPd%	AND
					SRV.RV_COD    = SR1.R1_PD
			%exp:cJoin1%
			WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
			   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
					SRA.%notDel% %exp:cFiltro1% AND SR1.%notDel% %exp:cNotDel% AND SRV.%notDel%
			ORDER BY %exp:cOrdem%
		EndSql
	Endif

	If nOrdem == 1 .Or. nOrdem == 3
		END REPORT QUERY oSectFunc
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|FILIAL+MAT == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT})

	ElseIf nOrdem == 2
		END REPORT QUERY oSectCcus
		//-- C.Custo x Matrícula
		oSectFunc:SetParentQuery()
		oSectFunc:SetParentFilter({|cParam|RC_FILIAL+CCUSTO==cParam},{||(cAliasQry)->CTT_FILIAL+(cAliasQry)->CTT_CUSTO})
		oSectFunc:SetParentFilter({|cParam|xFilial("CTT", FILIAL)+CCUSTO==cParam},{||((cAliasQry)->CTT_FILIAL+(cAliasQry)->CTT_CUSTO)}) // HAVER
		//-- Matrícula x Lançamentos
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|FILIAL+MAT==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT})

	EndIf

Else	//Sintetico

	cFiltroC	:= Iif(Empty(cFiltroC),"%%","%"+cFiltroC+"%")
	cFiltroI	:= Iif(Empty(cFiltroI),"%%","%"+cFiltroI+"%")
	cFiltro1	:= Iif(Empty(cFiltro1),"%%","%"+cFiltro1+"%")	
	cFiltro		:= Iif(Empty(cFiltro ),"%AND 1=1%","%AND "+ cFiltro +"%")

	If nOrdem == 1 .Or. nOrdem == 3
		BEGIN REPORT QUERY oSectFunc
	ElseIf nOrdem == 2
		BEGIN REPORT QUERY oSectCcus
	EndIf

	If nRelat == 1
		If nOrdem == 2
			cCC_Ordem := "%, SRC.RC_CC %"
		Else 
		 	cCC_Ordem := "%%"
		EndIf	
		BeginSql alias cAliasQry
			SELECT 	SUM(SRA.RA_SALARIO) SALARIO %exp:cCC_Ordem%,  SRC.RC_PD PXD,        SUM(SRC.RC_HORAS) HORAS, 
					SUM(SRC.RC_VALOR) VALOR,     SRC.RC_FILIAL FILIAL, SRA.RA_FILIAL, SRC.RC_FILIAL,
					SRV.RV_TIPOCOD TIPOCOD,      SRV.RV_DESC DESCPD
			FROM  %table:SRA% SRA	
					INNER JOIN %table:SRC% SRC 
			ON 		SRA.RA_FILIAL = SRC.RC_FILIAL AND SRA.RA_MAT = SRC.RC_MAT 		
					%exp:cJoinC%
			INNER JOIN %table:SRV% SRV
			ON		%exp:cFilPd%  AND SRV.RV_COD = SRC.RC_PD     
			WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND 
					SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND 
					SRA.%notDel% %exp:cFiltroC% AND SRC.%notDel% 
			GROUP BY %exp:cCpoDelim%, RC_PD, RC_FILIAL,	RV_TIPOCOD, RV_DESC

			ORDER BY %exp:cCpoDelim%, PXD
		EndSql
	ElseIf nRelat == 2
		If nOrdem == 2
			cCC_Ordem := "%, SRI.RI_CC %"
		Else 
		 	cCC_Ordem := "%%"
		EndIf 
		BeginSql alias cAliasQry
			SELECT 	SUM(SRA.RA_SALARIO) SALARIO %exp:cCC_Ordem%, SRI.RI_PD PXD,        SUM(SRI.RI_HORAS) HORAS, 
					SUM(SRI.RI_VALOR) VALOR, SRI.RI_FILIAL FILIAL, SRA.RA_FILIAL, SRI.RI_FILIAL,
					SRV.RV_TIPOCOD TIPOCOD,  SRV.RV_DESC DESCPD
			FROM  %table:SRA% SRA	
					INNER JOIN %table:SRI% SRI
			ON 		SRA.RA_FILIAL = SRI.RI_FILIAL AND SRA.RA_MAT = SRI.RI_MAT
					%exp:cJoinI%
			INNER JOIN %table:SRV% SRV
			ON		%exp:cFilPd%  AND SRV.RV_COD = SRI.RI_PD     
			WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND 
					SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND 
					SRA.%notDel% %exp:cFiltroI% AND SRI.%notDel%
			GROUP BY %exp:cCpoDelim%, RI_PD, RI_FILIAL,	RV_TIPOCOD, RV_DESC

			ORDER BY %exp:cCpoDelim%, PXD
		EndSql
	Else
		If nOrdem == 2
			cCC_Ordem := "%, SR1.R1_CC %"
		Else 
		 	cCC_Ordem := "%%"
		EndIf 
		BeginSql alias cAliasQry
			SELECT 	SUM(SRA.RA_SALARIO) SALARIO %exp:cCC_Ordem%, SR1.R1_PD PXD,        SUM(SR1.R1_HORAS) HORAS,
					SUM(SR1.R1_VALOR) VALOR,     SR1.R1_FILIAL FILIAL, SRA.RA_FILIAL, SR1.R1_FILIAL,
					SRV.RV_TIPOCOD TIPOCOD,      SRV.RV_DESC DESCPD
			FROM  %table:SRA% SRA	
					INNER JOIN %table:SR1% SR1
			ON 		SRA.RA_FILIAL = SR1.R1_FILIAL AND SRA.RA_MAT = SR1.R1_MAT
					%exp:cJoin1%
			INNER JOIN %table:SRV% SRV
			ON		%exp:cFilPd%  AND SRV.RV_COD = SR1.R1_PD     
			WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND 
					SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND 
					SRA.%notDel% %exp:cFiltro1% AND SR1.%notDel% 
			GROUP BY %exp:cCpoDelim%, R1_PD, R1_FILIAL,	RV_TIPOCOD, RV_DESC

			ORDER BY %exp:cCpoDelim%, PXD
		EndSql	
	Endif

	If nOrdem == 1 .Or. nOrdem == 3			//Mat. / Nome
		END REPORT QUERY oSectFunc
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL + &(cAliasQry+"->"+cCpoQuebra) == cParam},{||(cAliasQry)->RA_FILIAL+&(cAliasQry+"->"+cCpoQuebra)})
	ElseIf nOrdem == 2 						//C.Custo 
		END REPORT QUERY oSectCcus
	EndIf  

	oSectLanc:SetParentQuery()
	oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL + &(cAliasQry+"->"+cCpoQuebra) == cParam},{||(cAliasQry)->RA_FILIAL+&(cAliasQry+"->"+cCpoQuebra)})
EndIf      

//-- Define o total da regua da tela de processamento do relatorio
oReport:SetMeter(LastRec())

//oReport:OnPageBreak({|| oSectionh:Init	(), oSectionh:PrintLine(), oSectionh:Finish(), oReport:ThinLine() })

If !Empty(MV_PAR06)
	cTitulo += " - " + OemToAnsi(STR0035) + MV_PAR06 // "Semana: "
Else
	cTitulo += " - " + OemToAnsi(STR0035) + "99"  // "Semana: "
EndIf

//-- Altera o titulo do relatório
oReport:SetTitle(cTitulo)

If nOrdem == 1 .Or. nOrdem == 3
	oSectFunc:Print()
ElseIf nOrdem == 2
	If nSinAna	== 2	//Analítico
		oSectCcus:OnPrintLine({||oReport:SkipLine()})
		oSectCcus:Print()
	Else				//Sintético
		oSectFunc:OnPrintLine({||oReport:SkipLine()})
		oSectFunc:Print()
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx1 ºAutor  ³Mohanad Odeh        º Data ³  16/03/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajuste de  perguntas.                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPER111                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function AjustaSx1()
Local aAreaSX1	:= SX1->( GetArea() )
Local cPerg

Local nTamGrupo := len(SX1->X1_GRUPO)

cPerg := If (nTamGrupo > 6, PadR("GP100R",10,""),"GP100R")

SX1->(dbSetOrder(1))
IF SX1->(dbSeek(cPerg + "08")) // TAMANHO DO CAMPO "GRUPO" FOI ALTERADO PARA 10.
	IF !(Upper(AllTrim(SX1->X1_DEFSPA1)) == Upper(AllTrim("Si")))
		RecLock("SX1",.F.)
		SX1->X1_DEFSPA1	:= "Si"
		SX1->(MsUnLock())
    EndIf
EndIf
   
RestArea(aAreaSX1)

Return
