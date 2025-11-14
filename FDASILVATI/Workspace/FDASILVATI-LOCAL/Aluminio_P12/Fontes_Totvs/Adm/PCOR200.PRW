#INCLUDE "PCOR200.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"

STATIC lFWCodFil	:= FindFunction("FWCodFil")
Static nQtdEntid	:= Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOR200   ºAutor  ³Jair Ribeiro        º Data ³  11/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de simulacao                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPCO                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                           
Function PCOR200()
	Local olReport	:= Nil
	Local cPerg		:= "PCOR200"

	CriaSx1(cPerg)	
	If FindFunction("TRepInUse") .and. TRepInUse()
		Pergunte(cPerg,.F.)
		olReport:= ReportDef(cPerg)
		olReport:PrintDialog()
	Else
		MsgAlert( STR0042 ) // Relatorio Impresso somente em modo grafico
   EndIf 
Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Microsiga           º Data ³  11/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg)
	Local olReport		:= Nil
	Local olSection1	:= Nil
	Local olSection2	:= Nil 
	Local oBreak		:= Nil
	Local oBreak2		:= Nil 
	Local clDesc		:= OEMTOANSI(STR0001) //"Relatório da Simulação" //"Relatório da Simulação"
	Local clAx1			:= ""
	Local clAx2			:= ""
	Local cMoeda		:= ""
	Local nCount		:= 0	
			
	olReport	:= TReport():New(cPerg,clDesc,cPerg,{|olReport| FProcessaR(olReport)},clDesc,.F., /*Orientacao do Relatorio - '.T.' para paisagem*/)
	olReport:lFooterVisible		:= .F.	// Não imprime rodapé do protheus
	olReport:lParamPage			:= .F.	// Não imprime pagina de parametros
	olReport:oPage:nPaperSize	:= 9	// Ajuste para papel A4
	
	olSection1	:= TRSection():New(olReport,STR0039,"QRYPCOR200")
	olSection2	:= TRSection():New(olSection1,STR0040) 
	olSection3	:= TRSection():New(olSection2,STR0041) 

	olSection2:SetLeftMargin(5)
	olSection3:SetLeftMargin(10)
	
	TRCell():New(olSection1,"AKR_ORCAME") //Planilha Orçamentária
	TRCell():New(olSection1,"AK1_DESCRI",,STR0007) //"Descrição"
	TRCell():New(olSection1,"AKR_DESCRI",,STR0002) //"Relatório de visualização da Simulação Orçamentária."
	
	TRCell():New(olSection2,"AK3_CO",,STR0004) //"Conta Orçamentária"
	TRCell():New(olSection2,"AK3_DESCRI",,STR0007) //"Descrição"
	
	TRCell():New(olSection3,"AK2_CC") //"Centro de Custo"
	TRCell():New(olSection3,"AK2_ITCTB") //"Item Contab."
	TRCell():New(olSection3,"AK2_CLVLR") //"Classe Valor"
	TRCell():New(olSection3,"AK2_CLASSE") //"Classe Orçamentária"
	If AK2->(FieldPos("AK2_UNIORC")) > 0
		TRCell():New(olSection3,"AK2_UNIORC") //"Unid. Orçamentária"
	EndIf

	If nQtdEntid == NIL
		nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
	EndIf

	If nQtdEntid > 4

		dbSelectArea("CT0")
		CT0->(dbSetOrder(1))
		CT0->(dbSeek(xFilial("CT0")))
		CT0->(dbSkip(4))

		For nCount := 5 To nQtdEntid
			TRCell():New(olSection3,"AK2_ENT0" + CValToChar(nCount),,AllTrim(CT0->CT0_DESC))
			CT0->(DbSkip())
		Next nCount

	EndIf

	TRCell():New(olSection3,"AK6_DESCRI",,,,30,,,,.T.)
	TRCell():New(olSection3,"",,STR0020,,,,{|| &("MV_MOEDA"+ALLTRIM(STR(AK2_MOEDA)))}) //"Desc.Moeda 1"
	TRCell():New(olSection3,"AK2_DATAI",,STR0012) //"Inic.Períodos"
	TRCell():New(olSection3,"AK2_DATAF",,STR0013) //"Fin.Períodos"
	TRCell():New(olSection3,"AK2_VALOR")

	olSection1:SetLineCondtion({|| IIF(QRYPCOR200->AKR_ORCAME == clAx1,.F.,clAx1:=QRYPCOR200->AKR_ORCAME)})
	oBreak := TRBreak():New(olSection1,olSection1:Cell("AKR_ORCAME"),STR0044,.F.) //"Total Simulacao"
	TRFunction():New(olSection3:Cell("AK2_VALOR"),NIL,"SUM",oBreak,,,,.F.,.F.)	

	olSection2:SetParentFilter({|| QRYPCOR200->AKR_ORCAME == clAx1})
	olSection2:SetParentQuery()	
	olSection2:SetLineCondtion({|| IIF(QRYPCOR200->AK3_CO == clAx2,.F.,clAx2:=QRYPCOR200->AK3_CO)})	
	
   	olSection3:SetParentFilter({|| QRYPCOR200->AK3_CO == clAx2})
	oBreak2 := TRBreak():New(olSection3,olSection2:Cell("AK3_CO"),STR0008,.F.) //"TOTAL C.O"
	TRFunction():New(olSection3:Cell("AK2_VALOR"),NIL,"SUM",oBreak2,,,,.F.,.T.)	
	olSection3:SetParentQuery()	
	
	olReport:SetLandScape()
	olReport:DisableOrientation()
	
Return olReport 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FProcessaRºAutor  ³Microsiga           º Data ³  11/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FProcessaR(olReport)   
	Local olSection1	:= olReport:Section(1) 
	Local cQry			:= ""
	Local cAddSelect	:= ""
	Local nX			:= 0
	Local cIdEntAd		:= ""
	Local nNumPerg		:= 0	

	olSection1:BeginQuery()
	
	If X3Usado("AK2_UNIORC")
		cAddSelect += ", AK2.AK2_UNIORC "
		cQry += " AND AK2.AK2_UNIORC >= '" + MV_PAR19 + "' " //"Unidade Orçamentária de?"
		cQry += " AND AK2.AK2_UNIORC <= '" + MV_PAR20 + "' " //"Unidade Orçamentária ate?"
	EndIf

	If nQtdEntid == NIL
		nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
	EndIf

	nNumPerg := 20
	For nX := 5 To nQtdEntid
		cIdEntAd := StrZero(nX,2)
		cAddSelect += ", AK2.AK2_ENT" + cIdEntAd + " "
		cQry += " AND AK2.AK2_ENT" + cIdEntAd + " >= '" + &("MV_PAR"+StrZero(++nNumPerg,2)) + "' "
		cQry += " AND AK2.AK2_ENT" + cIdEntAd + " <= '" + &("MV_PAR"+StrZero(++nNumPerg,2)) + "' "
	Next nX	

	cAddSelect	:= "% " + cAddSelect + " %"
	cQry		:= "% " + cQry + " %"
	
	BeginSql Alias "QRYPCOR200"
	
		SELECT AKR.AKR_ORCAME
				, AKR.AKR_DESCRI
				, AK1.AK1_DESCRI
				, AK3.AK3_CO
				, AK3.AK3_DESCRI 
				, AK2.AK2_CC
				, AK2.AK2_ITCTB
   				, AK2.AK2_CLVLR
				, AK2.AK2_CLASSE 
				, AK6.AK6_DESCRI
				, AK2.AK2_MOEDA 
				, AK2.AK2_DATAI
				, AK2.AK2_DATAF 
				, AK2.AK2_VALOR
				%exp:cAddSelect%
			FROM %table:AKR% AKR
		
			INNER JOIN %table:AK1% AK1
			ON(
				AK1.AK1_CODIGO = AKR.AKR_ORCAME
				AND AK1.AK1_FILIAL = AKR.AKR_FILIAL
				AND AK1.%NotDel% 
				)
		
			INNER JOIN %table:AK3% AK3
			ON(
				AK3.AK3_ORCAME = AKR.AKR_ORCAME
				AND AK3.AK3_FILIAL = AKR.AKR_FILIAL
		   		AND AK3.AK3_VERSAO = AKR.AKR_REVISA
		  		AND AK3_CO	>= %exp:MV_PAR09%	   	 		//"Conta de?"
		   		AND AK3_CO	<= %exp:MV_PAR10%	   			//"Conta ate?"
		   		AND AK3.AK3_CO <> AKR.AKR_ORCAME 
		   		AND AK3.%NotDel%
		   		)
	
			INNER JOIN %table:AK2% AK2
			ON(
				AK2.AK2_ORCAME 		= AK3.AK3_ORCAME
				AND AK2.AK2_CO 		= AK3.AK3_CO
				AND AK2.AK2_FILIAL 	= AKR.AKR_FILIAL
				AND AK2.AK2_VERSAO	= AKR.AKR_REVISA
				AND AK2.AK2_DATAI	>= %exp:MV_PAR03%		//"Periodo de?"
				AND AK2.AK2_DATAF	<= %exp:MV_PAR04%		//"Periodo ate?"
				AND AK2.AK2_CC		>= %exp:MV_PAR11%		//"Centro de Custo de?"
				AND AK2.AK2_CC		<= %exp:MV_PAR12%		//"Centro de Custo ate?"
				AND AK2.AK2_ITCTB	>= %exp:MV_PAR13%		//"Item Contábil de?"		
				AND AK2.AK2_ITCTB	<= %exp:MV_PAR14%		//"Item Contábil ate?"
				AND AK2.AK2_CLVLR	>= %exp:MV_PAR15%		//"Classe de Valor de?"
				AND AK2.AK2_CLVLR	<= %exp:MV_PAR16%		//"Classe de Valor ate?"
				AND AK2.AK2_CLASSE	>= %exp:MV_PAR17%		//"Classe Orçamentária de?"
				AND AK2.AK2_CLASSE	<= %exp:MV_PAR18%		//"Classe Orçamentária ate?"
				AND AK2.%NotDel%
				%exp:cQry%
				)
			
			INNER JOIN %table:AK6% AK6
			ON(
				AK6.AK6_CODIGO		= AK2.AK2_CLASSE
				AND AK6.AK6_FILIAL 	= AKR.AKR_FILIAL
				AND AK6.%NotDel%
				)
			
			WHERE AKR.AKR_FILIAL 	>= %exp:MV_PAR01%		//"Filial de?"
				AND AKR.AKR_FILIAL 	<= %exp:MV_PAR02%		//"Filial ate?"
				AND AKR.AKR_ORCAME	>= %exp:MV_PAR05%		//"Simulação de?"
				AND AKR.AKR_ORCAME	<= %exp:MV_PAR06%		//"Simulação ate?"
				AND AKR.AKR_REVISA	>= %exp:MV_PAR07%		//"Versao de?"
				AND AKR.AKR_REVISA	<= %exp:MV_PAR08%		//"Versao ate?"
				AND AKR.%NotDel%
		
			ORDER BY AKR.AKR_ORCAME, AK3.AK3_NIVEL ASC
	EndSql

	olSection1:EndQuery()
	olSection1:Print()

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuSx1	ºAutor  ³Microsiga           º Data ³  01/12/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria grupo de perguntas no SX1		                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGCT                      	                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaSx1(cPerg)
Local aHelpPor 		:= {}
Local aHelpSpa 		:= {}
Local aHelpEng 		:= {}
Local aAreaSX1		:= {}
Local nTamFilial	:= IIf( lFWCodFil, FWGETTAMFILIAL, TamSx3( "CT2_FILIAL" )[1] )   
Local aArea			:= GetArea()
Local nPar 			:= 0 
Local nPerg 		:= 5
Local nX			:= 0
Local nSkip			:= 0    

DbSelectArea("SX1")
SX1->(DbSetOrder(1))
SX1->( DbSeek( PadR(cPerg,Len(X1_GRUPO),' ')) )

While !Eof("SX1") .And. UPPER(AllTrim(X1_GRUPO)) == UPPER(AllTrim(cPerg))
	nSkip++
	SX1->(DbSkip())		
EndDo		

//Verifica se há entidades novas, se houver apaga os dados no SX1 e cria novamente com os novos dados.

If nQtdEntid == NIL
	nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
EndIf

If ((nQtdEntid - 4)*2) <> nSkip-20  

	If SX1->( DbSeek( PadR(cPerg,Len(X1_GRUPO),' ')) )	            
	
		While !Eof("SX1") .And. UPPER(AllTrim(X1_GRUPO)) == UPPER(AllTrim(cPerg))

			RecLock("SX1", .F.)
			DbDelete()
			MsUnlock()

		SX1->(DbSkip())
		EndDo

	EndIf

EndIf			


aAreaSX1 := SX1->(GetArea())
SX1->( DbSetOrder(1) )
If SX1->( DbSeek( PadR(cPerg,Len(X1_GRUPO),' ')+"01" ) )
	If AllTrim(SX1->X1_F3) <> "SM0_01" .Or. SX1->X1_TAMANHO <> nTamFilial
		RecLock("SX1",.F.)
		SX1->( DbDelete() )
		SX1->( MsUnLock() )
	EndIf
EndIf
SX1->( DbSetOrder(1) )
If SX1->( DbSeek( PadR(cPerg,Len(X1_GRUPO),' ')+"02" ) )
	If AllTrim(SX1->X1_F3) <> "SM0_01" .Or. SX1->X1_TAMANHO <> nTamFilial
		RecLock("SX1",.F.)
		SX1->( DbDelete() )
		SX1->( MsUnLock() )
	EndIf
EndIf
SX1->( DbSetOrder(1) )
If SX1->( DbSeek( PadR(cPerg,Len(X1_GRUPO),' ')+"05" ) )
	If AllTrim(SX1->X1_F3) <> "AKR"
		RecLock("SX1",.F.)
		SX1->( DbDelete() )
		SX1->( MsUnLock() )
	EndIf
EndIf
SX1->( DbSetOrder(1) )
If SX1->( DbSeek( PadR(cPerg,Len(X1_GRUPO),' ')+"06" ) )
	If AllTrim(SX1->X1_F3) <> "AKR"
		RecLock("SX1",.F.)
		SX1->( DbDelete() )
		SX1->( MsUnLock() )
	EndIf
EndIf
SX1->( DbSetOrder(1) )
If SX1->( DbSeek( PadR(cPerg,Len(X1_GRUPO),' ')+"07" ) )
	If AllTrim(SX1->X1_F3) <> "AKRVS"
		RecLock("SX1",.F.)
		SX1->( DbDelete() )
		SX1->( MsUnLock() )
	EndIf
EndIf
SX1->( DbSetOrder(1) )
If SX1->( DbSeek( PadR(cPerg,Len(X1_GRUPO),' ')+"08" ) )
	If AllTrim(SX1->X1_F3) <> "AKRVS"
		RecLock("SX1",.F.)
		SX1->( DbDelete() )
		SX1->( MsUnLock() )
	EndIf
EndIf
RestArea(aAreaSX1)

PutSx1(cPerg,"01",OEMTOANSI("Filial de?")		   		,OEMTOANSI("¿De Sucursal ?")  	   			,OEMTOANSI("From Branch ?")   			,"MV_CH1"	,"C",nTamFilial					,0,0,"G","","SM0_01","033"	,"S","MV_PAR01","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"02",OEMTOANSI("Filial até?") 				,OEMTOANSI("¿A Sucursal ?")   				,OEMTOANSI("To Branch ?") 	   			,"MV_CH2"	,"C",nTamFilial					,0,0,"G","","SM0_01","033"	,"S","MV_PAR02","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"03",OEMTOANSI("Periodo de?") 				,OEMTOANSI("¿De Periodo ?")   	  			,OEMTOANSI("From Period?") 	   			,"MV_CH3"	,"D",8							,0,0,"G","",""		,""		,"S","MV_PAR03","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"04",OEMTOANSI("Periodo até?")				,OEMTOANSI("¿A Periodo ?") 	   	   			,OEMTOANSI("To Period?") 	   			,"MV_CH4"	,"D",8							,0,0,"G","",""		,""		,"S","MV_PAR04","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"05",OEMTOANSI("Simulação de?")			,OEMTOANSI("¿De Simulación?") 	   			,OEMTOANSI("From Simulation?")  		,"MV_CH5"	,"C",TamSx3("AK2_ORCAME")[1]	,0,0,"G","","AKR"	,""		,"S","MV_PAR05","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"06",OEMTOANSI("Simulação até?")			,OEMTOANSI("¿A Simulación?")	   			,OEMTOANSI("To Simulation?") 	   		,"MV_CH6"	,"C",TamSx3("AK2_ORCAME")[1]	,0,0,"G","","AKR"	,""		,"S","MV_PAR06","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"07",OEMTOANSI("Versao de?")	   			,OEMTOANSI("¿De Version?")	   				,OEMTOANSI("From Version?") 	 		,"MV_CH7"	,"C",TamSx3("AK2_VERSAO")[1]	,0,0,"G","","AKRVS"	,""		,"S","MV_PAR07","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"08",OEMTOANSI("Versao até?")	   			,OEMTOANSI("¿A Version?")					,OEMTOANSI("To Version?")			 	,"MV_CH8"	,"C",TamSx3("AK2_VERSAO")[1]	,0,0,"G","","AKRVS"	,""		,"S","MV_PAR08","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"09",OEMTOANSI("Conta de?")	   			,OEMTOANSI("¿De Cuenta Presupuestaria?")	,OEMTOANSI("From Budgetary Account ?") 	,"MV_CH9"	,"C",TamSx3("AK3_CO")[1]		,0,0,"G","","AK5"	,""		,"S","MV_PAR09","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"10",OEMTOANSI("Conta até?")	   			,OEMTOANSI("¿A Cuenta Presupuestaria?")		,OEMTOANSI("To Budgetary Account ?")  	,"MV_CHA"	,"C",TamSx3("AK3_CO")[1]		,0,0,"G","","AK5"	,""		,"S","MV_PAR10","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"11",OEMTOANSI("Centro de Custo de?")		,OEMTOANSI("¿De Centro de Costo?")	   		,OEMTOANSI("From Cost Center?") 		,"MV_CHB"	,"C",TamSx3("AK2_CC")[1]		,0,0,"G","","CTT"	,""		,"S","MV_PAR11","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"12",OEMTOANSI("Centro de Custo até?")		,OEMTOANSI("¿A Centro de Costo?")	   		,OEMTOANSI("To Cost Center?") 			,"MV_CHC"	,"C",TamSx3("AK2_CC")[1]		,0,0,"G","","CTT"	,""		,"S","MV_PAR12","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"13",OEMTOANSI("Item Contábil de?")		,OEMTOANSI("¿De Item Contable?")	   		,OEMTOANSI("From Accounting Item?")		,"MV_CHD"	,"C",TamSx3("AK2_ITCTB")[1]		,0,0,"G","","CTD"	,""		,"S","MV_PAR13","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"14",OEMTOANSI("Item Contábil até?")		,OEMTOANSI("¿A Item Contable?")	   	  		,OEMTOANSI("To Accounting Item?") 		,"MV_CHE"	,"C",TamSx3("AK2_ITCTB")[1]		,0,0,"G","","CTD"	,""		,"S","MV_PAR14","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"15",OEMTOANSI("Classe de Valor de?")		,OEMTOANSI("¿De Clase de Valor?")	  		,OEMTOANSI("From Value Class?") 		,"MV_CHF"	,"C",TamSx3("AK2_CLVLR")[1]		,0,0,"G","","CTH"	,""		,"S","MV_PAR15","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"16",OEMTOANSI("Classe de Valor até?")		,OEMTOANSI("¿A Clase de Valor?")	   		,OEMTOANSI("To Value Class?")  			,"MV_CHG"	,"C",TamSx3("AK2_CLVLR")[1]		,0,0,"G","","CTH"	,""		,"S","MV_PAR16","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"17",OEMTOANSI("Classe Orçamentária de?")	,OEMTOANSI("¿De Clase Presupuestaria?")		,OEMTOANSI("From Budget Class?") 		,"MV_CHH"	,"C",TamSx3("AK2_CLVLR")[1]		,0,0,"G","","AK6"	,""		,"S","MV_PAR17","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"18",OEMTOANSI("Classe Orçamentária até?")	,OEMTOANSI("¿A Clase Presupuestaria?")		,OEMTOANSI("To Budget Class?") 			,"MV_CHI"	,"C",TamSx3("AK2_CLVLR")[1]		,0,0,"G","","AK6"	,""		,"S","MV_PAR18","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"19",OEMTOANSI("Unidade Orçamentária de?")	,OEMTOANSI("¿A Unidaded Presupuestaria?")	,OEMTOANSI("From Budget Unit?") 		,"MV_CHJ"	,"C",TamSx3("AMF_CODIGO")[1]	,0,0,"G","","AMF"	,""		,"S","MV_PAR19","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"20",OEMTOANSI("Unidade Orçamentária até?"),OEMTOANSI("¿A Unidaded Presupuestaria?")	,OEMTOANSI("To Budget Unit?") 			,"MV_CHK"	,"C",TamSx3("AMF_CODIGO")[1]	,0,0,"G","","AMF"	,""		,"S","MV_PAR20","","","","","","","","","","","","","","","","","","","","")

nPar := 76 //ASCII 74

nPerg := 21 

For nX := 5 To nQtdEntid
	DbSelectArea("CT0")
	DbSetOrder(1)
	If DbSeek(XFilial("CT0")+StrZero(nX,2))

		PutSx1(cPerg,StrZero(nPerg,2),OEMTOANSI(Alltrim(CT0->CT0_DESC) + " de ?"),"¿De " + OEMTOANSI(Alltrim(CT0->CT0_DESC) + " ?"),"From " + OEMTOANSI(Alltrim(CT0->CT0_DESC) + " ?"),"MV_CH" + Chr(nPar),"C",TamSXG(CT0->CT0_GRPSXG)[1],0,0,"G","",CT0->CT0_F3ENTI,"","S","MV_DENT" + StrZero(nX,2),"","","","","","","","","","","","","","","","","","","","")

		aHelpPor := {"Informe o código inicial."	}
		aHelpSpa := {"Informe el codigo inicial."	}
		aHelpEng := {"Enter the initial code."		}
		PutSX1Help("P."+cPerg+StrZero(nPerg,2)+".",aHelpPor,aHelpEng,aHelpSpa,.T.)

		nPerg++
		nPar++
		PutSx1(cPerg,StrZero(nPerg,2),OEMTOANSI(Alltrim(CT0->CT0_DESC) + " até ?"),"¿A " + OEMTOANSI(Alltrim(CT0->CT0_DESC) + " ?"),"To " + OEMTOANSI(Alltrim(CT0->CT0_DESC) + " ?"),"MV_CH" + Chr(nPar),"C",TamSXG(CT0->CT0_GRPSXG)[1],0,0,"G","",CT0->CT0_F3ENTI,"","S","MV_AENT" + StrZero(nX,2),"","","","","","","","","","","","","","","","","","","","")

		aHelpPor := {"Informe o código final."	}
		aHelpSpa := {"Informe el codigo final."	}
		aHelpEng := {"Enter the final code."	}
		PutSX1Help("P."+cPerg+CValToChar(nPerg)+".",aHelpPor,aHelpEng,aHelpSpa,.T.)

		nPerg++
		nPar++

	EndIf
	
Next nX

aHelpPor := {"Informe a filial inicial do sistema."}
aHelpSpa := {"Informe la Sucursal inicial del Sistema."}
aHelpEng := {"Enter initial system branch."}

PutSX1Help("P."+cPerg+"01.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20001.
//-------------------------------------------------------------------------

aHelpPor := {"Informe a filial final do sistema."}
aHelpSpa := {"Informe la Sucursal final del Sistema."}
aHelpEng := {"Enter final system branch."}

PutSX1Help("P."+cPerg+"02.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20002.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o periodo inicial em que a"	,"simulação da planilha orçamentária foi"	,"cadastrada."}
aHelpSpa := {"Informe el periodo inicial en que se"	,"registro la simulacion de la planilla"	,"presupuestaria."}
aHelpEng := {"Enter the start period in which the"	,"budget sheet simulation has been"			,"registered."}

PutSX1Help("P."+cPerg+"03.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20003.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o periodo final em que a"			,"simulação da planilha orçamentária foi"	,"cadastrada."}
aHelpSpa := {"Informe el periodo final en que se"		,"registro la simulacion de la planilla"	,"presupuestaria."}
aHelpEng := {"Enter the end period in which the budget"	,"sheet simulation has been registered."}

PutSX1Help("P."+cPerg+"04.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20004.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código inicial da Simulação"	,"Estatística."}
aHelpSpa := {"Informe el codigo inicial de la"		,"Simulacion Estadistica."}
aHelpEng := {"Enter the initial code of Statistical"	,"Simulation."}

PutSX1Help("P."+cPerg+"05.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20005.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código final da Simulação"		,"Estatística."}
aHelpSpa := {"Informe el codigo final de la Simulacion"	,"Estadistica."}
aHelpEng := {"Enter the final code of Statistical"		,"Simulation."}

PutSX1Help("P."+cPerg+"06.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20006.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código inicial da Versão da"	,"Simulação Estatística."}
aHelpSpa := {"Informe el codigo inicial de la Version"	,"de la Simulacion Estadistica. "}
aHelpEng := {"Enter the initial code of the"			,"Statistical Simulation Version."}

PutSX1Help("P."+cPerg+"07.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20007.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código final da Versão da"		,"Simulação Estatística."}
aHelpSpa := {"Informe el codigo final de la Version de"	,"la Simulacion Estadistica."}
aHelpEng := {"Enter the final code of the Statistical"	,"Simulation Version."}

PutSX1Help("P."+cPerg+"08.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20008.
//-------------------------------------------------------------------------

aHelpPor := {"Infome o código inicial da Conta"			,"Orçamentária, cadastrado na Simulação"	,"Estatística."}
aHelpSpa := {"Informe el codigo inicial de la Cuenta"	,"Presupuestaria, registrado en la"			,"Simulacion Estadistica."}
aHelpEng := {"Enter the initial code of the Budget"		,"Account registered in the Statistical"	,"Simulation."}

PutSX1Help("P."+cPerg+"09.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20009.
//-------------------------------------------------------------------------

aHelpPor := {"Infome o código final da Conta"		,"Orçamentária, cadastrado na Simulação"	,"Estatística."}
aHelpSpa := {"Infome el codigo final de la Cuenta"	,"Presupuestaria, registrado en la"			,"Simulacion Estadistica."}
aHelpEng := {"Enter the final code of the Budget"	,"Account registered in the Statistical"	,"Simulation."}

PutSX1Help("P."+cPerg+"10.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20010.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código inicial do Centro de"	,"Custo, cadastrado na Simulação"		,"Estatística."}
aHelpSpa := {"Infome el codigo inicial del Centro de"	,"Costo, registrado en la Simulacion"	,"Estadistica."}
aHelpEng := {"Enter the initial code of the Cost"		,"Center registered in the Statistical"	,"Simulation."}

PutSX1Help("P."+cPerg+"11.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20011.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código final do Centro de"		,"Custo, cadastrado na Simulação"		,"Estatística."}
aHelpSpa := {"Infome el codigo final del Centro de"		,"Costo, registrado en la Simulacion"	,"Estadistica."}
aHelpEng := {"Enter the final code of the Cost Center"	,"registered in the Statistical"		,"Simulation."}

PutSX1Help("P."+cPerg+"12.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20012.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código inicial do Item"			,"Contábil, cadastrado na Simulação"		,"Estatística."}
aHelpSpa := {"Infome el codigo inicial del Item"		,"Contable, registrado en la Simulacion"	,"Estadistica."}
aHelpEng := {"Enter the initial code of the Accounting"	,"Item registered in the Statistical"		,"Simulation."}

PutSX1Help("P."+cPerg+"13.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20013.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código final do Item Contábil,"	,"cadastrado na Simulação Estatística."}
aHelpSpa := {"Infome el codigo final del Item"			,"Contable, registrado en la Simulacion"	,"Estadistica."}
aHelpEng := {"Enter the end code of the Accounting"		,"Item registered in the Statistical"		,"Simulation."}

PutSX1Help("P."+cPerg+"14.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20014.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código inicial da Classe de"	,"Valor, cadastrada na Simulação"		,"Estatística."}
aHelpSpa := {"Infome el codigo inicial de la Clase de"	,"Valor, registrado en la Simulacion"	,"Estadistica."}
aHelpEng := {"Enter the initial code of the Value"		,"Class registered in the Statistical"	,"Simulation."}

PutSX1Help("P."+cPerg+"15.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20015.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código final da Classe de"		,"Valor, cadastrada na Simulação"		,"Estatística."}
aHelpSpa := {"Infome el codigo final de la Clase de"	,"Valor, registrado en la Simulacion"	,"Estadistica."}
aHelpEng := {"Enter the end code of the Value Class"	,"registered in the Statistical"		,"Simulation."}

PutSX1Help("P."+cPerg+"16.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20016.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código inicial da Classe"	,"Orçamentária, cadastrada na Simulação"	,"Estatística."}
aHelpSpa := {"Infome el codigo inicial de la Clase"	,"Presupuestaria, registrado en la"			,"Simulacion Estadistica."}
aHelpEng := {"Enter the initial code of the Budget"	,"Class registered in the Statistical"		,"Simulation."}

PutSX1Help("P."+cPerg+"17.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20017.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código final da Classe"			,"Orçamentária, cadastrada na Simulação"	,"Estatística."}
aHelpSpa := {"Infome el codigo final de la Clase"		,"Presupuestaria, registrado en la"			,"Simulacion Estadistica."}
aHelpEng := {"Enter the final code of the Budget Class"	,"registered in the Statistical"			,"Simulation."}

PutSX1Help("P."+cPerg+"18.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20018.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código inicial da Unidade"		,"Orçamentária, cadastrada na Simulação"	,"Estatística."}
aHelpSpa := {"Informe el codigo inicial de la Unidad"	,"Presupuestaria, registrada en la"			,"Simulacion Estadistica."}
aHelpEng := {"Enter the initial code of the initial"	,"Budget Unit registered in the"			,"Statistical Simulation."}
	
PutSX1Help("P."+cPerg+"19.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20019.
//-------------------------------------------------------------------------

aHelpPor := {"Informe o código final da Unidade"		,"Orçamentária, cadastrada na Simulação"	,"Estatística."}
aHelpSpa := {"Infome el codigo final de la Unidad"		,"Presupuestaria, registrada en la"			,"Simulacion Estadistica."}
aHelpEng := {"Enter the final code of the final Budget"	,"Unit registered in the Statistical"		,"Simulation."}

PutSX1Help("P."+cPerg+"20.",aHelpPor,aHelpEng,aHelpSpa,.T.) // .PCOR20020.

RestArea(aArea)

Return Nil