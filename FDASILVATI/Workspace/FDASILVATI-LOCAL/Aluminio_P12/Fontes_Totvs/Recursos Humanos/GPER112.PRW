#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER112.CH"
#INCLUDE "Report.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER112   ºAutor  ³Mohanad Odeh        º Data ³ 20/04/2011   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para tratar a emissao do relatorio mensal.           º±±
±±º          ³ Formato Horizontal                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Folha de pagamento                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador³ Data     ³    FNC    | Motivo da Alteracao                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           ³          ³           |                                     º±±
±±ºFabio G.   ³23/07/2013³     THNOAK|Ajuste de Query para trazer correta- º±±
±±º           ³          ³           |mente parametros Situacao e Categoriaº±±
±±º           ³          ³           |de Funcionários.                     º±±
±±º           ³          ³           |                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                             

Function GPER112()

Local	oReport
Local	aArea 		:= GetArea()
Private cPerg		:= "GP112R"
Private cExists 	:= ""
Private cPagamento	:= ""
Private aInfo		:= {}
Private cAliasQry	:= ""
Private cRepete		:= ""
Private cTitulo		:= OemToAnsi(STR0001)	//"RELATORIO POR CODIGO"
Private nOrdem		:= 1
Private nTotLiq		:= 0
Private nTotal		:= 0
Private lRepete		:= .F.
Private lImpEmpr  	:= .T.
Private lImpLiq		:= .T.

Private aOrd		:={	OemToAnsi(STR0004)													,;	//1 - "Matrícula"
						OemToAnsi(STR0005)+"+"+OemToAnsi(STR0004)							,;	//2 - "C.Custo" + "Matrícula"
						OemToAnsi(STR0006)						   							} 	//3 - "Nome"

If !__cRDD == "TOPCONN"  // Verifica se esta utilizando ambiente TOP
	Help(" ",1,"ONLYTOP")
	Return
EndIf

Pergunte(cPerg,.F.)

If TRepInUse()
	oReport := ReportDef()
	oReport:SetLandScape()
	oReport:PrintDialog()
Endif

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³Fun‡ao    ³ ReportDef  ³ Autor ³ MOHANAD ODEH            Data ³20/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio por codigos Horizontal                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER112                                                      ³±±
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
Local cDesc1	:= OemToAnsi(STR0001) + OemToAnsi(STR0002) + OemToAnsi(STR0003)
//"RELATORIO POR CODIGO" ### "SERA IMPRESSO DE ACORDO COM OS PARAMETROS SOLICITADOS PELO" ### "USUARIO."

//CRIACAO DOS COMPONENTES DE IMPRESSAO
DEFINE REPORT oReport NAME "GPER112" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| R112Imp(oReport)} DESCRIPTION cDesc1

	oReport:SetTotalInLine(.F.)     // PARA TOTALIZAR EM LINHAS
	oReport:SetDynamic()

	DEFINE SECTION oSecFun OF oReport TITLE OemToAnsi(STR0004) TABLES "SRA"  ORDERS aOrd	//Matrícula

		DEFINE CELL NAME "RA_FILIAL"  OF oSecFun ALIAS "SRA" BLOCK {||Iif(lRepete,"",(cAliasQry)->RA_FILIAL)} TITLE OemToAnsi(STR0013)	//"Filial"
		DEFINE CELL NAME "RA_MAT"     OF oSecFun ALIAS "SRA" TITLE OemToAnsi(STR0009)	//"Matric."
		DEFINE CELL NAME "RA_NOME"    OF oSecFun ALIAS "SRA" 
		DEFINE CELL NAME "SINAL"      OF oSecFun TITLE "."
		DEFINE CELL NAME "STATUS"     OF oSecFun TITLE "."
		DEFINE CELL NAME "RA_CC"      OF oSecFun ALIAS "SRA" 

		oSecFun:SetTotalInLine(.F.)
		oSecFun:Cell("SINAL"     ):Disable()
		oSecFun:Cell("STATUS"    ):Disable()
		oSecFun:Disable()
		oSecFun:SetDynamicKey(OemToAnsi(STR0004))	//"Matrícula"
 
	DEFINE SECTION oSecNom OF oReport TITLE OemToAnsi(STR0006) TABLES "SRA" ORDERS aOrd	//Nome

		DEFINE CELL NAME "RA_FILIAL"  OF oSecNom ALIAS "SRA" BLOCK {||Iif(lRepete,"",(cAliasQry)->RA_FILIAL)} TITLE OemToAnsi(STR0013)	//"Filial"
		DEFINE CELL NAME "RA_NOME"    OF oSecNom ALIAS "SRA" 
		DEFINE CELL NAME "RA_MAT"     OF oSecNom ALIAS "SRA" TITLE OemToAnsi(STR0009)	//"Matric."
		DEFINE CELL NAME "SINAL"      OF oSecNom TITLE "."
		DEFINE CELL NAME "STATUS"     OF oSecNom TITLE "."
		DEFINE CELL NAME "RA_CC"      OF oSecNom ALIAS "SRA" 

		oSecNom:SetTotalInLine(.F.)
		oSecNom:Cell("SINAL"     ):Disable()
		oSecNom:Cell("STATUS"    ):Disable()
		oSecNom:Disable()
		oSecNom:SetDynamicKey(OemToAnsi(STR0006))	//"NOME"

	DEFINE SECTION oSecCtt OF oReport TABLES "SRA" ORDERS aOrd TITLE OemToAnsi(STR0007) TOTAL IN COLUMN // "Centro de Custo"
		
		DEFINE CELL NAME "RA_FILIAL" 	OF oSecCtt ALIAS "SRA"
		DEFINE CELL NAME "RA_CC"    	OF oSecCtt ALIAS "SRA" 
		DEFINE CELL NAME "SINAL"    	OF oSecCtt TITLE "."
		DEFINE CELL NAME "STATUS"   	OF oSecCtt TITLE "."

		oSecCtt:Cell("SINAL"     ):Disable()
		oSecCtt:Cell("STATUS"    ):Disable()
		oSecCtt:Disable()
		oSecCtt:SetDynamicKey(OemToAnsi(STR0005))	//"C.Custo"

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³Fun‡ao    ³ R112Imp    ³ Autor ³ MOHANAD ODEH        ³ Data 20/04/2011³   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio por codigos Horizontal                              ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER112                                                       ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R112Imp(oReport)
Local aAreaRep 		:= GetArea()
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
Local cOrdFunc		:= ""
Local cCpoDelim		:= "" 
Local cOrgJoin		:= ""
Local cChaveArq		:= ""
Local cVisaoDepto	:= ""
Local cStrings		:= ""
Local nx			:= 0
Local nReg			:= 0
Local nCont			:= 0
Local nExist		:= 0
Local nHrsMes		:= 0
Local nSalario		:= 0  
Local nCodigos		:= 0
Local aQryVerba		:= {}
Local aVerQry		:= {}
Local aChaveArq		:= array(2)
Local lShar			:= .T.

Private oSectHead
Private nSinAna		:= 0
Private aVerbas		:= {}
Private cVerQuery	:= ""

cSituacao   := mv_par10
cCategoria 	:= mv_par11					
nSinAna   	:= mv_par08						// 2=ANALITICO OU 1=SINTETICO
nRelat      := mv_par05                     // 1==FOLHA # 2==2ªPARCELA 13º # 3==VALORES EXTRAS
nTipo		:= mv_par07                     // 1= VALORES OU 2 = HORAS
cCodigos  	:= AllTrim(mv_par12)			// CODIGOS (VERBAS)
lSalario  	:= If(mv_par09=1,.T.,.F.)		// SALARIO CADASTRO
lImpLiq		:= If(mv_par14=1,.T.,.F.)		// IMPRIMIR LIQUIDO
lImpTot		:= If(mv_par13=1,.T.,.F.)		// IMPRIMIR TOTAIS
lImpEmpr  	:= If(mv_par15=1,.T.,.F.)		// LISTAR TOTAL EMPRESA 
lBrkCc		:= Iif(mv_par16 == 1,.T.,.F.)	// SALTA PAG. QUEBRA C.CUSTO: 1=SIM; 2=NAO 

// REMOVE CARACTERES INVALIDOS
cStrings := "*/@#$%&()+?!"
For nx := 0 to Len(cStrings)
	cCodigos := AllTrim(StrTran(cCodigos, substr(cStrings, nx,1), ""))
Next nx
// VALIDA QUANTAS VERBAS PODEM SER IMPRESSAS
nCodigos := (Len(cCodigos)/3)
If lImpLiq
	nCodigos += 1
EndIf

If lSalario
	nCodigos += 1
EndIf

If lImpTot
	nCodigos += 1
EndIf

If nCodigos > 10 .AND. nTipo  = 1
	Aviso(OemToAnsi(STR0016), OemToAnsi(STR0020),{"OK"}) //"ATENCAO" ### "Não é possível listar mais do que 10 verbas quando escolher a opção Listar Valores"
	RestArea(aAreaRep)
	oReport:CancelPrint()
	Return
ElseIf nCodigos > 15 .AND. nTipo = 2
	Aviso(OemToAnsi(STR0016), OemToAnsi(STR0021),{"OK"}) //"ATENCAO" ### "Não é possível listar mais do que 15 verbas quando escolher a opção Listar Horas"
	RestArea(aAreaRep)
	oReport:CancelPrint()
	Return 
Endif    


If Len(AllTrim(cCodigos)) == 0
	Aviso(OemToAnsi(STR0016), OemToAnsi(STR0017), {"OK"})	//"Atenção!" ### "Não foi selecionada nenhuma verba para impressão. Favor selecionar pelo menos uma verba."
	Return
EndIf

cCodigos	:= Iif(lImpLiq,AllTrim(Left(cCodigos+space(30),30)),AllTrim(Left(cCodigos+space(33),33)))
nOrdem		:= oReport:GetOrder()

For nReg:=1 to Len(cCodigos) step 3
	cVerQuery += "'"+Subs(cCodigos,nReg,3)+"'"
	If ( nReg+1 ) <= Len(cCodigos)
		cVerQuery += "," 
	Endif
Next nReg 
cVerQuery	:= Subs(cVerQuery,1,Len(cVerQuery)-1)

If nOrdem == 1		//Matrícula
	oSectDet 	:= oReport:Section(1)
ElseIf nOrdem == 3	//Nome
	oSectDet := oReport:Section(2)
ElseIf nOrdem == 2	//C.Custo + Matrícula             	
	If nSinAna == 2	//Analitico
		oSectHead:= oReport:Section(3)
		oSectHead:SetLineStyle()
		oSectHead:SetCharSeparator(": ")
		oSectDet	:= oReport:Section(1)
  	Else	//Sintetico
		oSectDet	:= oReport:Section(3)
  		oSectHead	:= oReport:Section(1) 
//		oSectDet:HideHeader()
	  	//oSectDet:SetHeaderSection(.T.)
	EndIf
EndIf

If !(AllTrim(oReport:Title()) == cTitulo)
	cTitulo	:= oReport:Title()
Endif

If nOrdem == 2 //CENTRO DE CUSTO
	If nSinAna == 1	//SINTETICO
		cCpoQuebra := "RA_CC" 
		oSectDet:Cell("RA_CC"):Enable()
	Else			//ANALITICO
		oSectDet:Cell( "RA_CC"):Disable()
	EndIf

	DEFINE BREAK oBreakCC OF oSectDet WHEN  {||(cAliasQry)->RA_CC} TITLE OemToAnsi(STR0010) //"Total do Centro de Custo "
	oBreakCc:lPageBreak := lBrkCc

	oBreakCc:OnBreak({|x,y|cTitCC:=x})
    oBreakCc:SetTotalText({||cTitCC:=OemToAnsi(STR0010)+" "+cTitCC}) //"Total do Centro de Custo "
    oBreakCc:SetTotalInLine(.F.)                                                                	
EndIf

If nSinAna == 2	//ANALITICO
	If nOrdem == 1 .Or. nOrdem == 3
		oSectDet:Cell( "RA_FILIAL" ):Disable()
		DEFINE BREAK oBreakFil OF oSectDet  WHEN {||(cAliasQry)->RA_FILIAL} TITLE OemToAnsi(STR0012) //"TOTAL DA FILIAL "
	Else
		DEFINE BREAK oBreakFil OF oReport WHEN {||(cAliasQry)->RA_FILIAL} TITLE OemToAnsi(STR0012) //"TOTAL DA FILIAL "
	EndIf
Else
	DEFINE BREAK oBreakFil OF oReport WHEN {||(cAliasQry)->RA_FILIAL} TITLE OemToAnsi(STR0012) //"TOTAL DA FILIAL "
EndIf


	oBreakFil:OnBreak({|x,y|cTitFil:=x,	oSectDet:SetHeaderSection(.T.)})
   	oBreakFil:SetTotalText({||cTitFil:=OemToAnsi(STR0012)+" "+cTitFil}) //"TOTAL DA FILIAL "
   	oBreakFil:SetTotalInLine(.F.)

If lSalario
	If nTipo == 1
		DEFINE CELL NAME "SALBAS" OF oSectDet TITLE OemToAnsi(STR0022) PICTURE "@E 99,999,999,999.99" SIZE 20 BLOCK {||((cAliasQry)->RA_SALARIO) } 	// "Sal. Base"
	Else
		DEFINE CELL NAME "SALBAS" OF oSectDet TITLE OemToAnsi(STR0022) PICTURE "@E 99,999,999,999.99" SIZE 20 BLOCK {||((cAliasQry)->RA_HRSMES) } 	//"Sal. Base"
	Endif	
	oSectDet:Cell("SALBAS"):SetHeaderAlign("RIGHT")
	oSectDet:Cell("SALBAS"):SetAutoSize()		
	If nOrdem == 2 		//C.Custo 
		DEFINE FUNCTION NAME ("CSALBAS") FROM oSectDet:Cell("SALBAS") FUNCTION SUM BREAK oBreakCC NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
	EndIf
	If !lImpEmpr
		DEFINE FUNCTION NAME ("FSALBAS") FROM oSectDet:Cell("SALBAS") FUNCTION SUM BREAK oBreakFil NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"
	Else
		DEFINE FUNCTION NAME ("FSALBAS") FROM oSectDet:Cell("SALBAS") FUNCTION SUM BREAK oBreakFil NO END SECTION PICTURE "@E 99,999,999,999.99"
	EndIf	
EndIf

For nCont:= 1 to Len(Alltrim(cCodigos)) Step 3
	cCellVerba	:= Substr(cCodigos,nCont,3)
	DEFINE CELL NAME (cCellVerba) OF oSectDet TITLE Substr(cCellVerba,2,3) PICTURE "@E 99,999,999,999.99" SIZE 20 ;
			BLOCK {||(cAliasQry)->("V"+&(cCellVerba))}
	oSectDet:Cell(cCellVerba):SetHeaderAlign("RIGHT")
	oSectDet:Cell(cCellVerba):SetAutoSize()		
	oSectDet:Cell(cCellVerba):SetTitle(cCellVerba+"-"+DescPd(cCellVerba,xFilial("SRA"),8))	//Cod.+Descricao
	If nOrdem == 2 	//C.Custo
		DEFINE FUNCTION NAME ("C"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM BREAK oBreakCC NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
	EndIf

	If !lImpEmpr
		DEFINE FUNCTION NAME ("F"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM BREAK oBreakFil NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
	Else 
		DEFINE FUNCTION NAME ("F"+cCellVerba) FROM oSectDet:Cell(cCellVerba) FUNCTION SUM BREAK oBreakFil NO END SECTION PICTURE "@E 99,999,999,999.99"  
	Endif		
	aAdd(aQryVerba,AllTrim(cCellVerba))
Next

If nRelat == 1
	cTitulo += OemToAnsi(STR0023)// DA FOLHA
ElseIf nRelat == 2
	cTitulo += OemToAnsi(STR0024)// DA 2ª PARCELA 13° SALARIO
Else
	cTitulo += OemToAnsi(STR0025)// DE VALORES EXTRAS
EndIf

If nSinAna == 1	//Sintetico
	cTitulo	+= " - " + OemToAnsi(STR0015)	//Sintético 
	If nOrdem == 2
		oSectDet:Cell("RA_CC"     ):Enable()	
	Else
		oSectDet:Cell("RA_MAT"    ):Disable()
		oSectDet:Cell("RA_NOME"   ):SetBlock({||aInfo[1]})
		oSectDet:Cell("RA_CC"     ):Disable()	
	Endif
Else		//Analitico
	oSectDet:Cell("RA_MAT"    ):Enable()
	oSectDet:Cell("RA_NOME"   ):Enable()
	oSectDet:Cell("RA_CC"     ):Disable()
	oSectDet:Cell("RA_MAT"    ):SetBlock({||Iif(lRepete,"",(cAliasQry)->RA_MAT )})
	oSectDet:Cell("RA_NOME"   ):SetBlock({||Iif(lRepete,"",(cAliasQry)->RA_NOME)})
	cTitulo	+= " - " + OemToAnsi(STR0014)	//Analítico
EndIf

If lImpLiq .And. nTipo == 1
	DEFINE CELL NAME "TOTLIQ" OF oSectDet TITLE OemToAnsi(STR0008) PICTURE "@E 99,999,999,999.99" SIZE 20 BLOCK {||nTotLiq} 	//Total Líquido
	oSectDet:Cell("TOTLIQ"):SetHeaderAlign("RIGHT")
	oSectDet:Cell("TOTLIQ"):SetAutoSize()		

	If nOrdem == 2 		//C.Custo 
		DEFINE FUNCTION NAME ("CTOTLIQ") FROM oSectDet:Cell("TOTLIQ") FUNCTION SUM BREAK oBreakCC NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
	EndIf

	If !lImpEmpr
		DEFINE FUNCTION NAME ("FTOTLIQ") FROM oSectDet:Cell("TOTLIQ") FUNCTION SUM BREAK oBreakFil NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
	Else
		DEFINE FUNCTION NAME ("FTOTLIQ") FROM oSectDet:Cell("TOTLIQ") FUNCTION SUM BREAK oBreakFil NO END SECTION PICTURE "@E 99,999,999,999.99"
	EndIf		
EndIf

If lImpTot 
	DEFINE CELL NAME "TOTAL" OF oSectDet TITLE OemToAnsi(STR0008) PICTURE "@E 99,999,999,999.99" SIZE 20 BLOCK {||nTotal} 	//Total Líquido
	oSectDet:Cell("TOTAL"):SetHeaderAlign("RIGHT")
	oSectDet:Cell("TOTAL"):SetAutoSize()		
	If nOrdem == 2 		//C.Custo 
		DEFINE FUNCTION NAME ("CTOTAL") FROM oSectDet:Cell("TOTAL") FUNCTION SUM BREAK oBreakCC NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"  
	EndIf

	If !lImpEmpr
		DEFINE FUNCTION NAME ("FTOTAL") FROM oSectDet:Cell("TOTAL") FUNCTION SUM BREAK oBreakFil NO END SECTION NO END REPORT PICTURE "@E 99,999,999,999.99"
	Else
		DEFINE FUNCTION NAME ("FTOTAL") FROM oSectDet:Cell("TOTAL") FUNCTION SUM BREAK oBreakFil NO END SECTION PICTURE "@E 99,999,999,999.99"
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

dbSelectArea("SRA")
dbSetOrder(1)

SRA->( DbGoTop() )

If nRelat == 1
	cAls	:= "SRC"
	cPref	:= "RC_"
ElseIf nRelat == 2
	cAls	:= "SRI"
	cPref	:= "RI_"
Else
	cAls	:= "SR1"
	cPref	:= "R1_"
EndIf	

MakeSqlExpr(cPerg)

If nOrdem == 1
	cOrdem 	 := "%TRB.RA_FILIAL,TRB.RA_MAT"
	cOrdFunc := "%SRA.RA_FILIAL"
	cTitulo += " - " + OemToAnsi(STR0026) + OemToAnsi(STR0004)	// "Ordem: " ### "Matrícula"
ElseIf nOrdem == 2
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_CC,TRB.RA_MAT"
	cOrdFunc := "%SRA.RA_FILIAL,SRA.RA_CC"
	cTitulo += " - " + OemToAnsi(STR0026) + OemToAnsi(STR0007) 	// "Ordem: " ### "Centro de Custo"
	cTitulo += Iif(nSinAna == 2, " + " + OemToAnsi(STR0004), "")	//" + Matrícula"
ElseIf nOrdem == 3
	cOrdem := "%TRB.RA_FILIAL,TRB.RA_NOME,TRB.RA_MAT"
	cOrdFunc := "%SRA.RA_FILIAL"
	cTitulo += " - " + OemToAnsi(STR0026) + OemToAnsi(STR0006)	// "Ordem: " ### "Nome"
Endif                        
cOrdem		:= cOrdem + "%"
cOrdFunc	:= cOrdFunc + "%"

cAliasQry	:= GetNextAlias()

//=== Filial
If !Empty(mv_par01)
	cFiltro += mv_par01
EndIf

//=== Centro de Custo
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

//=== Semana
If !Empty(mv_par06) .And. !mv_par06 == "99"
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro += cAls +"."+ cPref + "SEMANA = '" + MV_PAR06 + "' "
Endif

cExists := " EXISTS ( SELECT " + cPref +"FILIAL FROM "
cExists += RetSqlName(cAls) + " " + cAls
cExists += " WHERE SRA.RA_FILIAL = "+ cPref +"FILIAL AND SRA.RA_MAT ="+ cPref +"MAT AND " + cAls +".D_E_L_E_T_= ' ' AND "  
If nSinAna == 1 .And. nOrdem == 2
	cExists += " SRA.RA_CC = " + cPref + "CC AND "
Endif
cExists += cPref +"PD IN (" + cVerQuery + ") )"

cVerQry	+= "FROM " 
cVerQry	+= RetSqlName("SRA")  + " SRA "
cVerQry	+= "INNER JOIN  " 
cVerQry	+= RetSqlName(cAls)   + " " + cAls + " ON "
cVerQry	+= "SRA.RA_FILIAL = " + cAls + "." + cPref + "FILIAL AND "
cVerQry	+= "SRA.RA_MAT = " + cAls + "." + cPref + "MAT "
cVerQry	+= "WHERE " 
cVerQry	+= Iif(Empty(cFiltro),"",cFiltro + " AND ")
cVerQry	+= "SRA.RA_SITFOLH IN ("+ cSitQuery + ") AND "
cVerQry	+= "SRA.RA_CATFUNC IN ("+ cCatQuery + ") AND "
cVerQry	+= "SRA.D_E_L_E_T_= ' ' AND " + cAls + ".D_E_L_E_T_= ' ' "

cVerQry0	:= "SELECT DISTINCT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_CC, SRA.RA_NOME, SRA.RA_SITFOLH, "
cVerQry0	+= cAls + "." + cPref + "FILIAL FILIAL, " + cAls + "." + cPref
cVerQry0	+= "MAT MAT, " + cAls + "." + cPref + "CC CCUSTO, "
If nSinAna == 2 // Analítico
	cVerQry0 += "SRA.RA_SALARIO, SRA.RA_HRSMES, "   
Else                                                
	cVerQry0 += "0 RA_SALARIO, 0 RA_HRSMES, "   
Endif

aVerQry	:= Array(Len(aQryVerba))
For nReg	:= 1 to Len(aVerQry)
	aVerQry[nReg] := cVerQry0
Next

For nReg	:= 1 to Len(aQryVerba)
	cSum	+= Iif(Empty(cSum),"",", ")
	cSum	+= " SUM(V" + aQryVerba[nReg] + ") V" + aQryVerba[nReg] //+ "' "

	For nCont	:= 1 to Len(aVerQry)
		If nReg == nCont
			If nReg == Len(aVerQry) 
				If nTipo == 1
				    aVerQry[nReg]	+= cAls + "." + cPref + "VALOR V" + aQryVerba[nReg] + " "
				Else 
				    aVerQry[nReg]	+= cAls + "." + cPref + "HORAS V" + aQryVerba[nReg] + " "
				Endif
			Else                                                                          
			    If nTipo == 1
					aVerQry[nReg]	+= cAls + "." + cPref + "VALOR V" + aQryVerba[nReg] + ", "
				Else
					aVerQry[nReg]	+= cAls + "." + cPref + "HORAS V" + aQryVerba[nReg] + ", "
				Endif
			Endif
		Else
			If nReg == Len(aVerQry)	
				aVerQry[nCont]	+= "0 V" + aQryVerba[nReg] + " "
			Else
				aVerQry[nCont]	+= "0 V" + aQryVerba[nReg] + ", "
			Endif
		EndIf
	Next
Next

cUnion	:= Iif(!Empty(aVerQry[1]), " (" + aVerQry[1] + cVerQry + " AND " + cAls + "." + cPref + ;
			"PD = '" + aQryVerba[1]  + "' ", "")

For nCont	:= 2 to Len(aVerQry)
	cUnion	+= Iif(!Empty(aVerQry[nCont]), " UNION ALL " + aVerQry[nCont] + cVerQry + " AND " + cAls + ;
			"." + cPref + "PD = '" + aQryVerba[nCont] + "' ", "")
Next

If lSalario .And. nSinAna == 1
	cUnion += " UNION ALL SELECT DISTINCT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_CC, SRA.RA_NOME, SRA.RA_SITFOLH, "
	cUnion	+= cAls + "." + cPref + "FILIAL FILIAL, " + cAls + "." + cPref
	cUnion	+= "MAT MAT, " + cAls + "." + cPref + "CC CCUSTO, "
	cUnion += "SRA.RA_SALARIO, SRA.RA_HRSMES, "
	cVerQry += " AND " + cAls + "." + cPref + "PD IN ( "
	For nReg	:= 1 to Len(aQryVerba)
		If nReg == Len(aQryVerba)	
			cUnion	+= "0 V" + aQryVerba[nReg] + " "
			cVerQry += "'"+aQryVerba[nReg]+"'"+ " )"
		Else
			cUnion	+= "0 V" + aQryVerba[nReg] + ", "
			cVerQry += "'"+aQryVerba[nReg]+"'"+ ", "
		Endif	
	Next
	cUnion +=  cVerQry
	cSum	+= ", SUM(TRB.RA_SALARIO) RA_SALARIO, SUM(TRB.RA_HRSMES) RA_HRSMES"
Endif

cUnion		+= ") TRB "
cUnion		:= "%" + cUnion
cUnion		+= Iif(Empty(cOrgJoin),"%",cOrgJoin+"%")
cSitQuery	:= "%" + cSitQuery	+ "%"
cCatQuery	:= "%" + cCatQuery	+ "%"
cVerQuery	:= "%" + cVerQuery	+ "%"
cSum		:= "%" + cSum 		+ "%"
cExists		:= "%" + cExists	+ "%"   
cFiltro		:= "%" + cFiltro    + "%"

cCpoDelim	:= "%RA_FILIAL "
cCpoDelim	+= Iif(!Empty(cCpoQuebra),","+AllTrim(cCpoQuebra),"")
cCpoDelim	+= "%"

SRA->( dbCloseArea() ) //Fecha o SRA para uso da Query
SRC->( dbCloseArea() ) //Fecha o SRC para uso da Query

If nTipo == 1
	cTitulo += " - " + OemToAnsi(STR0019)// VALORES
Else
	cTitulo += " - " + OemToAnsi(STR0018)// HORAS
EndIf	

If !Empty(AllTrim(mv_par06))
	cTitulo += " - " + OemToAnsi(STR0027) + AllTrim(mv_par06) // "Semana: "
Else
	cTitulo += " - " + OemToAnsi(STR0027) + "99"
EndIf

//=== ALTERA O TITULO DO RELATORIO
oReport:SetTitle(cTitulo)

If nSinAna == 2	//Analitico

	If nOrdem == 1 .Or. nOrdem == 3
		BEGIN REPORT QUERY oSectDet
	Else
		BEGIN REPORT QUERY oSectHead
	EndIf

	BeginSql alias cAliasQry
		SELECT 	TRB.RA_FILIAL,  TRB.RA_MAT,     TRB.RA_CC,   TRB.RA_NOME, 
				TRB.RA_SITFOLH, TRB.FILIAL,  	TRB.MAT,     TRB.CCUSTO, 
				TRB.RA_SALARIO, TRB.RA_HRSMES,	%exp:cSum%
		FROM  	%exp:cUnion% 
		GROUP BY TRB.RA_FILIAL, TRB.RA_MAT,     TRB.RA_CC,  TRB.RA_NOME, 
				TRB.RA_SITFOLH, TRB.FILIAL, 	TRB.MAT,    TRB.CCUSTO,
				TRB.RA_SALARIO, TRB.RA_HRSMES
		ORDER BY %exp:cOrdem%
	EndSql

	If nOrdem == 1 .Or. nOrdem == 3
		END REPORT QUERY oSectDet
	ElseIf nOrdem == 2 
		END REPORT QUERY oSectHead
		oSectDet:SetParentQuery()
		oSectDet:SetParentFilter({|cParam|RA_FILIAL+RA_CC==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CC})
	EndIf

Else	//Sintético
	BEGIN REPORT QUERY oSectDet
	BeginSql alias cAliasQry

		SELECT 	TRB.FILIAL,	TRB.%exp:cCpoDelim%, %exp:cSum%
		FROM  	%exp:cUnion%
		GROUP BY TRB.FILIAL, %exp:cCpoDelim%        
		ORDER BY TRB.FILIAL, %exp:cCpoDelim%

	EndSql

	END REPORT QUERY oSectDet

EndIf

fInfo(@aInfo,(cAliasQry)->RA_FILIAL)


// VERIFICA SE O USUARIO CANCELOU A IMPRESSAO DO RELATORIO
If oReport:Cancel()
	Return
EndIf               

dbSelectArea(cAliasQry)

For nCont:= 1 to Len(Alltrim(cCodigos)) Step 3
	oSectDet:Cell(Substr(cCodigos,nCont,3)):SetTitle(Substr(cCodigos,nCont,3)+"-"+DescPd(Substr(cCodigos,nCont,3),(cAliasQry)->RA_FILIAL,8))	//COD.+DESCRICAO
Next

If nSinAna == 2	//ANALITICO
	If nOrdem == 2 //CENTRO DE CUSTO 
		oSectHead:SetLineCondition({||!Empty((cAliasQry)->RA_CC)})
	EndIf
EndIf
oSectDet:SetLineCondition({||fAcumValores(@oSectDet,cCodigos)})


//DEFINE O TOTAL DA REGUA DA TELA DE PROCESSAMENTO DO RELATORIO
cCountQ := " SELECT COUNT(*) NRECS FROM ( "+ SUBSTR(GetLastQuery()[2],1,At("ORDER BY",GetLastQuery()[2])-1) + ") Y"
dbUseArea(.T., 'TOPCONN', TcGenQry(,,cCountQ), 'QTREGIS', .F., .F. ) 
oReport:SetMeter(QTREGIS->NRECS)  
QTREGIS->( dbCloseArea() ) 

If nOrdem == 1 .Or. nOrdem == 3
    oSectDet:Print()
Else
	If nSinAna == 2	//Analitico
		oSectHead:Print()
	Else			//Sintetico
	  	oSectDet:Print()
	EndIf
EndIf

RestArea(aAreaRep)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³Fun‡…o    ³fAcumValores() ³ Autor ³ MOHANAD ODEH   ³ Data ³20/04/2011   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Acumula os valores das Verbas selecionadas.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER112                                                    ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fAcumValores(oSection1,cCodigos)
Local aArea 	:= GetArea()
Local cPd		:= ""
Local cTpCod	:= ""	//Sinal - Retorna 1,2,3 ou 4
Local cTpval	:= ""	//Status - Retorna H,D ou V
Local nCont		:= 0	    
Local lRet		:= .T.
nTotLiq			:= 0
nTotal			:= 0

For nCont	:= 1 to Len(Alltrim(cCodigos)) Step 3
	cPd		:= Substr(cCodigos,nCont,3)
	oSection1:Cell(cPd):SetValue((cAliasQry)->&("V"+cPd))
	cTpCod	:= PosSrv(cPd,(cAliasQry)->RA_FILIAL,"RV_TIPOCOD")	//Retorna 1,2,3 ou 4
	cTpval	:= PosSrv(cPd,(cAliasQry)->FILIAL   ,"RV_TIPO")	//Retorna H,D ou V

		If cTpCod == "1"
			nTotLiq	+= (cAliasQry)->&("V"+cPd)
		ElseIf cTpCod == "2"
			nTotLiq -= (cAliasQry)->&("V"+cPd)			
		EndIf                                 
		nTotal	+= (cAliasQry)->&("V"+cPd)
Next

If nSinAna == 2
	If cRepete == ((cAliasQry)->RA_FILIAL + (cAliasQry)->RA_MAT)
		lRepete	:= .T.
	Else
		lRepete := .F.
		cRepete := ((cAliasQry)->RA_FILIAL + (cAliasQry)->RA_MAT)
	EndIf                 
EndIf

If nSinAna == 1	//Sintetico
	If nOrdem == 2
		oSection1:Cell("RA_CC"):SetValue((cAliasQry)->RA_CC)
		oSectHead:Disable() 
//		oSection1:SetHeaderSection(.F.)
	EndIf
EndIf

RestArea(aArea)
Return lRet                