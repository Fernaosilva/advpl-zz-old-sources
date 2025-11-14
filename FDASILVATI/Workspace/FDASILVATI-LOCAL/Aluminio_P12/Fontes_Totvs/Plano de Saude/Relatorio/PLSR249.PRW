#Include "PLSR249.ch"

#Define ALIGN_LEFT   1
#Define ALIGN_CENTER 2
#Define ALIGN_RIGHT  3
#Define HEADER_SEP "|"

#Define SIP_CLA    1
#Define SIP_VLR    2
#Define SIP_GIH    3
#Define SIP_QTD    4
#Define SIP_CODRDA 5
#Define SIP_NOMRDA 6

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³ PLSR249  ³ Autor ³ PLS-Team              ³ Data ³ 06/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio para conferencia dos itens do SIP.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPLS                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PLSR249()
	Local oSIP_Report := Nil

	If FindFunction("TRepInUse") .And. TRepInUse()
		oSIP_Report := oReportDef()
		oSIP_Report:PrintDialog()  
	Else
		MsgAlert(STR0001+Chr(13)+STR0002) //"Função TReport não esta em uso."###"Não é possivel executar o relatório."
	EndIf
	
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄ-ÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄ--ÄÄÄÄÄ¿±±±
±±³Funcao    ³oReportDef³ Autor ³PLS Team             ³ Data ³ 06/01/2011 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄ--ÄÄÄ´±±±
±±³Descricao ³ Retorna o objeto de relatorio                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ oReportDef()                                               ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ SIGAPLS                                                    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function oReportDef()
	Local cDesRel	:= STR0003 //"Gera o relatório para conferência dos valores do SIP."
	Local oReport	:= TReport():New("PLSR249",STR0004,"PLR249",{|oReport| ReportPrint(oReport)},cDesRel)  //"Relatório Análitico do SIP"
	
	oReport:SetTotalInLine(.F.)
	oReport:SetLandscape()
	oReport:nColSpace := 0
	oReport:DisableOrientation()
	//Definicao da sessao 1 = oReport:Section(1) => oSecSIP => Sessao SIP
	TRSection():New(oReport,STR0046,{"TRB"},{},/*Campos do SX3*/,/*Campos do SIX*/) //Guias
	//Definicao da sessao 2 = oReport:Section(2) => oSecDetGIH => Detalhamento da composicao da internacao
	TRSection():New(oReport,STR0005,{"TRB"},{},/*Campos do SX3*/,/*Campos do SIX*/) 	 //"Detalhamento internação"

	AjustaSXB()
	AjustaSX1()
	
	Pergunte(oReport:uParam,.F.)
	
Return oReport                                                                     

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄ--ÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³PLS-Team             ³ Data ³06/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄ--ÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para impressao do corpo do relatorio.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport)
	Local cAliasBZW := GetNextAlias() 
    Local cAliasBD7 := GetNextAlias() 	
	Local cGuiaGIH	:= ""
	Local cGIHAnt	:= ""	
	Local cCodPro	:= ""
	Local cClaSip	:= ""
	Local cGuiGIH	:= ""
	Local cGuiAnt	:= ""
	Local cBenCod	:= ""	
	Local cBenNome	:= ""
	Local cRdaCod	:= ""
	Local cRdaNome	:= ""
	Local nQtdPro	:= 0
	Local nVlrPag	:= 0
	Local nSeq		:= 0
	Local nQtdProc	:= 0
	Local nSeek		:= 0
	Local nClaSip	:= 0	
	Local lMosProGIH:= mv_par04==1
	Local oSecSIP	:= oReport:Section(1)  
	Local aClasInt	:= {}
	
	oSecSIP:SetAutoSize(.F.)	
	oSecSIP:SetEdit(.F.)
	oSecSIP:SetEditCell(.F.)
	oSecSIP:SetReadOnly(.T.)
	oSecSIP:lForceLineStyle	:= .T.
	oSecSIP:lLineStyle		:= .F.
	
	//
	Private aProcType := RetSx3Box(X3CBox(Posicione('SX3' , 2 ,"BR8_TPPROC",'X3_CBOX')	),,,1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Definicao das colunas da Sessao                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRCell():New(oSecSIP,"SEQ"			,,STR0007    ,,00,,{||nSeq      })//"Sequencia"
	TRCell():New(oSecSIP,"SEPARADOR"	,,HEADER_SEP ,,00,,{||HEADER_SEP})
	TRCell():New(oSecSIP,"GUIA"   	    ,,STR0008    ,,25,,{||cGuiaGIH  })//"Guia GIH"
	TRCell():New(oSecSIP,"SEPARADOR"	,,HEADER_SEP ,,00,,{||HEADER_SEP})
	TRCell():New(oSecSIP,"COD_RDA"   	,,STR0009    ,,15,,{||Left(cRdaCod,06)})//"Cod. RDA"
	TRCell():New(oSecSIP,"SEPARADOR"	,,HEADER_SEP ,,00,,{||HEADER_SEP})
	TRCell():New(oSecSIP,"NOM_RDA"   	,,STR0010    ,,15,,{||Left(cRdaNome,13)})//"Nome RDA"
	TRCell():New(oSecSIP,"SEPARADOR"	,,HEADER_SEP ,,00,,{||HEADER_SEP})
	TRCell():New(oSecSIP,"COD_BENE"   	,,STR0011    ,,20,,{||cBenCod })//"Cód. Beneficiario "
	TRCell():New(oSecSIP,"SEPARADOR"	,,HEADER_SEP ,,00,,{||HEADER_SEP})   
    TRCell():New(oSecSIP,"NOME_BENE"   	,,STR0012    ,,15,,{||Left(cBenNome,15) })//"Nom. Beneficiario  "
	TRCell():New(oSecSIP,"SEPARADOR"	,,HEADER_SEP ,,00,,{||HEADER_SEP})
	TRCell():New(oSecSIP,"CODPRO"   	,,STR0013    ,,00,,{||cCodPro   })//"Cod.Proc."
	TRCell():New(oSecSIP,"SEPARADOR"	,,HEADER_SEP ,,00,,{||HEADER_SEP})	
	TRCell():New(oSecSIP,"NOME_PRO"   	,,STR0014    ,,25,,{||Left((cAliasBZW)->BR8_DESCRI,20)})//"Nome Proc."
	TRCell():New(oSecSIP,"SEPARADOR"	,,HEADER_SEP ,,00,,{||HEADER_SEP})
	TRCell():New(oSecSIP,"DATA_EVE"   	,,STR0015    ,,17,,{||(cAliasBZW)->BZW_DATPRO})//"Data Evento"
	TRCell():New(oSecSIP,"SEPARADOR"	,,HEADER_SEP ,,00,,{||HEADER_SEP})
	TRCell():New(oSecSIP,"CLASIP"   	,,STR0016    ,,10,,{||cClaSip   })//"Clas.SIP"
	TRCell():New(oSecSIP,"SEPARADOR"	,,HEADER_SEP ,,00,,{||HEADER_SEP})
	TRCell():New(oSecSIP,"QTDPRO"   	,,STR0017    ,,00,,{||nQtdPro   })//"Qd Proc."
	TRCell():New(oSecSIP,"SEPARADOR"	,,HEADER_SEP ,,00,,{||HEADER_SEP})
	TRCell():New(oSecSIP,"VLRPAF"   	,,STR0018    ,,15,,{||nVlrPag   })//"Vl Proc."
	//
	FormSecSip(oSecSIP)
	//Consulta principal do relatorio, abre o RecordSet cAliasBZW
	If ! DoBZWConsulta(oSecSIP,cAliasBZW)	
		Return .F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Impressao do relatorio.                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:SetMeter((cAliasBZW)->(LastRec()))	
	oSecSIP:Init()	
	While ! oReport:Cancel() .And. !(cAliasBZW)->(Eof())
		oReport:IncMeter()
		
		If oReport:Cancel() 
			Exit
		EndIf 
	
		If cGuiAnt != (cAliasBZW)->(GUIA_SERV)
			nSeq++
	 	EndIf

		cGuiGIH   := GetGIHNum(cAliasBZW)
		cBenCod	  := (cAliasBZW)->(BZW_OPEUSR+BZW_CODEMP+BZW_MATRIC+BZW_TIPREG+BZW_DIGITO)
		cBenNome  := (cAliasBZW)->BA1_NOMUSR
		
    	If ! Empty(cGuiGIH)
			GroupGIH(cAliasBZW,cGuiGIH,aClasInt)
			//Imprimindo a classificacao que foi aplicada a guia principal
			cCodPro   := ""			         
            For nClaSip := 1 to Len(aClasInt)
				If nClaSip == 1
					cGuiaGIH  := aClasInt[nClaSip,SIP_GIH]
					cRdaCod   := aClasInt[nClaSip,SIP_CODRDA]
					cRdaNome  := aClasInt[nClaSip,SIP_NOMRDA]
				Else
					cGuiaGIH  := ""
					cRdaCod   := ""
					cRdaNome  := ""
					cBenCod	  := ""
					cBenNome  := ""
				EndIf
				cClaSip   := aClasInt[nClaSip,SIP_CLA]
				nVlrPag   := aClasInt[nClaSip,SIP_VLR]				
				nQtdPro   := aClasInt[nClaSip,SIP_QTD]
				oSecSIP:PrintLine()				
            Next nClaSip            

			cGuiAnt := "_"    
			//Impressao dos procedimentos da GIH
			If lMosProGIH
				ImpProGIH(oReport,cGuiGIH,cAliasBD7)
			EndIf
		Else
			cRdaCod   := (cAliasBZW)->(BD5_CODRDA)
			cRdaNome  := (cAliasBZW)->(BD5_NOMRDA)
			cGuiaGIH  := (cAliasBZW)->(GUIA_SERV)
			cCodPro   := (cAliasBZW)->(BZW_CODPRO)			
			nQtdPro   := (cAliasBZW)->(BZW_QTDPRO)			
			cClaSip   := (cAliasBZW)->(BZW_CLASIP)
			nVlrPag   := (cAliasBZW)->(BZW_VLRPAG)
			cGuiAnt   := (cAliasBZW)->(GUIA_SERV)
			oSecSIP:PrintLine()

			(cAliasBZW)->(DBSkip())						
		EndIf		
	Enddo
	oSecSIP:Finish()

	(cAliasBZW)->(DbCloseArea())

Return .T. 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄ--ÄÄÄÄÄÄ¿±±
±±³Programa  ³DoBZWConsut³ Autor ³PLS-Team             ³ Data ³14/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄ--ÄÄÄÄ´±±
±±³Descri‡…o ³Realiza a consulta para retorno das classificacoes registra-³±±
±±³          ³das na tabela BZW.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function DoBZWConsulta(oSecSIP,cAliasBZW)
	Local cAnoTri   := Alltrim(Str(mv_par01)) + StrZero(mv_par02,2)
	Local cClaSip   := ""
	Local cSipStaSel:= ""
	Local cStGuia	:= ParseToDB("%BZW_CODOPE+BZW_CODLDP+BZW_CODPEG+BZW_NUMERO%")
	Local cStSeBE4  := ParseToDB("%BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO%")
	Local aClaSipSel:= aBIToken(mv_par03,";")
	Local nItem     := 0
	Local lProOK	:= .T.

	For nItem := 1 To Len(aClaSipSel)
		cClaSip := Alltrim(aClaSipSel[nItem])
   		If nItem <> 1
			cSipStaSel += " Or "   		
   		EndIf
   		
   		If  cClaSip == "A"
			cSipStaSel  += " BZW_CLASIP like 'A%'"
   		ElseIf cClaSip == "B"
			cSipStaSel  += " BZW_CLASIP like 'B%'"   		
   		ElseIf cClaSip == "C"
			cSipStaSel  += " BZW_CLASIP like 'C%'"   		
   		ElseIf cClaSip == "D"
			cSipStaSel  += " BZW_CLASIP like 'D%'"   		
   		ElseIf cClaSip == "E"
			cSipStaSel  += " BZW_CLASIP like 'E%'"                 
			cSipStaSel  += " Or BZW_CLASIP like 'F%'" 
			cSipStaSel  += " Or BZW_CLASIP like 'G%'" 
   		ElseIf cClaSip == "H"
			cSipStaSel  += " BZW_CLASIP like 'H%'"   		
   		ElseIf cClaSip == "I"
			cSipStaSel  += " BZW_CLASIP like 'I%'" 
		Else
			cSipStaSel  := " BZW_CLASIP = '"+Alltrim(mv_par03)+"'"
   		EndIf
   Next nItem
   
   If ! Empty(cSipStaSel)
      cSipStaSel  := "%("+cSipStaSel+")%"
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³Consulta analitica do SIP.                    ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  oSecSIP:BeginQuery()	
		
	  BeginSql Alias cAliasBZW
    	Select  BZW_FILIAL
				,%Exp:cStGuia% GUIA_SERV
				,(Case When  BD5_GUIINT is null then
					%Exp:cStSeBE4%
				  Else
		            BD5_GUIINT
                  End) GUIA_GIH
				,BZW_CLASIP
				,BZW_CODPRO				
				,BZW_QTDPRO
				,BZW_VLRPAG
				,BZW_DATPRO
				,BZW_OPEUSR
				,BZW_CODEMP
                ,BZW_MATRIC
				,BZW_TIPREG
				,BZW_DIGITO
				,BA1_NOMUSR
				,BR8_DESCRI 
				,BD5_CODRDA
				,BD5_NOMRDA
				,BE4_CODRDA
                ,BE4_NOMRDA
		From %table:BZW% BZW
			 Left Join %table:BD5% BD5
				On	BD5.BD5_FILIAL = %xfilial:BD5%
					And BD5.D_E_L_E_T_ = ' '				
				    And BZW_CODOPE = BD5_CODOPE
					And BZW_CODPEG = BD5_CODPEG
					And BZW_CODLDP = BD5_CODLDP 
					And BZW_NUMERO = BD5_NUMERO
			 Left Join %table:BE4% BE4
				On	BE4.BE4_FILIAL = %xfilial:BE4%
					And BE4.D_E_L_E_T_ = ' '
				    And BZW_CODOPE = BE4_CODOPE
					And BZW_CODPEG = BE4_CODPEG
					And BZW_CODLDP = BE4_CODLDP
					And BZW_NUMERO = BE4_NUMERO
             Left Join %table:BA1% BA1
		        On BA1.BA1_FILIAL = %xfilial:BA1%
                   And BA1.D_E_L_E_T_ = ' '		        
		           And BZW_OPEUSR = BA1_CODINT
		           And BZW_CODEMP = BA1_CODEMP
			       And BZW_MATRIC = BA1_MATRIC
                   And BZW_TIPREG = BA1_TIPREG
                   And BZW_DIGITO = BA1_DIGITO
             Left Join %table:BR8% BR8
                On BR8.BR8_FILIAL = %xfilial:BR8%
                   And BR8.D_E_L_E_T_ = ' '                
                   And BZW_CODPAD = BR8_CODPAD
                   And BZW_CODPRO = BR8_CODPSA
		Where	BZW_FILIAL = %xFilial:BZW% 
				And BZW_PERIOD = %Exp:cAnoTri% 
				And %Exp:cSipStaSel%
				And (BZW_QTDPRO > 0 Or BZW_VLRPAG > 0)
				And BZW.D_E_L_E_T_ = ' '
		Order By GUIA_GIH
      EndSql 
	  //MemoWrit("PLSR249.SQL",GetLastQuery()[2])//Debug Query
	  oSecSIP:EndQuery(/*Array com os parametros do tipo Range*/)      
   Else	      
      MsgInfo(STR0044) //"Por favor, selecione a classificação desejada no parametro do relatório."
      lProOK := .F.
   EndIf
		
Return lProOK

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄ--ÄÄÄÄÄÄ¿±±
±±³Programa  ³FormSecSip ³ Autor ³PLS-Team             ³ Data ³17/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄ--ÄÄÄÄ´±±
±±³Descri‡…o ³Faz a formatacao das celulas.                               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oSection = Secao que contem as celulas que serao formatadas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FormSecSip(oSection)
	Local cTmpPic	:= ""
	Local aCells	:= oSection:aCell
	Local nCell		:= 0
	Local oCell		:= Nil
	Local oBrkSeq   := TRBreak():New(oSection,oSection:Cell("SEQ"),STR0019,.F.) //"Total da guia:"
	
	For nCell := 1 to Len(aCells)
		oCell := aCells[nCell]
		oCell:lAutoSize    := .F.
		
		//Formatacao especifica para cada celula
		If oCell:cName == "SEQ"
			oCell:nAlign   := ALIGN_CENTER
			oCell:cPicture := "@99999"
		ElseIf oCell:cName == "QTDPRO"
			oCell:cPicture := "@E 999.99"
		ElseIf oCell:cName == "VLRPAF"
			cTmpPic        := BD7->(X3Picture("BD7_VLRPAG"))
			oCell:SetAlign("RIGHT")			
			oCell:cPicture := cTmpPic
			//Totalizador			
			TRFunction():New(oCell,"FUN_BRK_SEQ","SUM",oBrkSeq,,cTmpPic,/*uFormula*/,.F.,.T.)
		ElseIf oCell:cName == "SEPARADOR"
			oCell:cPicture := "@X"			
		EndIf					
	Next nCell
		
Return .T. 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄ--ÄÄÄÄÄÄ¿±±
±±³Programa  ³ImpProGIH  ³ Autor ³PLS-Team             ³ Data ³28/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄ--ÄÄÄÄ´±±
±±³Descri‡…o ³Imprime os procedimentos relacionados a internacao.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±³          ³ExpC2 Numero da guia de interncao.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpProGIH(oReport,cGIHNum,cAliasBD7)
	Local oSecDetGIH:= oReport:Section(2)
	Local cGuiaNum	:= ""
	Local cProcType := ""
	Local nSeek     := 0
	
	oSecDetGIH:SetAutoSize(.F.)
	
	If Len(oSecDetGIH:aCell) == 0//Define as coluna uma unica vez.
		oSecDetGIH:SetAutoSize(.F.)
		oSecDetGIH:SetEdit(.F.)
		oSecDetGIH:SetEditCell(.F.)
		oSecDetGIH:SetReadOnly(.T.)
		//
		oSecDetGIH:lForceLineStyle	:= .T.
		oSecDetGIH:lLineStyle		:= .F.
		
		TRCell():New(oSecDetGIH,"LEFT_MARG",,STR0020       ,,25,,{||""        }) //"Detalhamento dos procedimentos executados na GIH:"
		TRCell():New(oSecDetGIH,"GUIA"     ,,STR0008       ,,35,,{||(cAliasBD7)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)})//Numero da Guia
		TRCell():New(oSecDetGIH,"SEPARADOR",,HEADER_SEP    ,,00,,{||HEADER_SEP})
		TRCell():New(oSecDetGIH,"CODPRO"   ,,STR0013       ,,00,,{||(cAliasBD7)->BD7_CODPRO })//"Cod Proc."
		TRCell():New(oSecDetGIH,"SEPARADOR",,HEADER_SEP    ,,00,,{||HEADER_SEP})
		TRCell():New(oSecDetGIH,"NOME_PRO" ,,STR0014       ,,40,,{||Left((cAliasBD7)->BR8_DESCRI ,33)})//"Nome Proc."
		TRCell():New(oSecDetGIH,"SEPARADOR",,HEADER_SEP    ,,00,,{||HEADER_SEP})
		TRCell():New(oSecDetGIH,"DATA_EVE" ,,STR0015       ,,15,,{||(cAliasBD7)->BD7_DATPRO})//"Data Evento"
		TRCell():New(oSecDetGIH,"SEPARADOR",,HEADER_SEP    ,,00,,{||HEADER_SEP})
		TRCell():New(oSecDetGIH,"CLA_SIPIN",,STR0016       ,,15,,{||(cAliasBD7)->BR8_CLASP2 })//Classificacao do SIP no cadastro
		TRCell():New(oSecDetGIH,"SEPARADOR",,HEADER_SEP    ,,00,,{||HEADER_SEP})
		TRCell():New(oSecDetGIH,"TIPO_PROC",,STR0051       ,,15,,{||GetProTypeName(cAliasBD7)})//Tipo do procedimento
		TRCell():New(oSecDetGIH,"SEPARADOR",,HEADER_SEP    ,,00,,{||HEADER_SEP})
		TRCell():New(oSecDetGIH,"BLOPAG"   ,,STR0045       ,,10,,{||IsProBloq(cAliasBD7)})//Classificacao do SIP no cadastro //"Bloqueado"
		TRCell():New(oSecDetGIH,"SEPARADOR",,HEADER_SEP    ,,00,,{||HEADER_SEP})
		TRCell():New(oSecDetGIH,"VLPAGIH"  ,,STR0018       ,,00,,{||(cAliasBD7)->VLR_PAG })//"Vl Proc."
		
		FormSecGIH(oSecDetGIH)
	EndIf
	
	SelGIHProc(oSecDetGIH,cGIHNum,cAliasBD7)
	
	oSecDetGIH:Init()
	While ! oReport:Cancel() .And. !(cAliasBD7)->(Eof())
		If oReport:Cancel()
			Exit
		EndIf
		oSecDetGIH:PrintLine()
		
		(cAliasBD7)->(DBSkip())
	EndDo
	
	oSecDetGIH:Finish()
	(cAliasBD7)->(DbCloseArea())
	
Return .T.   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄ--ÄÄÄÄÄÄ¿±±
±±³Programa  ³GetProTypeN³ Autor ³PLS-Team             ³ Data ³10/02/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄ--ÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o nome do tipo de um procedimento.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias da tabela que esta sendo processada.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetProTypeName(cAliasBD7)
	Local cProcName := STR0046 //"Não encontrado"
	
	nSeek     := Ascan(aProcType,{|xValue| Alltrim(xValue[2])== Alltrim((cAliasBD7)->BR8_TPPROC)})
	If nSeek > 0
		cProcName := aProcType[nSeek,3]
	EndIf		

Return cProcName 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄ--ÄÄÄÄÄÄ¿±±
±±³Programa  ³IsProBloq  ³ Autor ³PLS-Team             ³ Data ³10/02/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄ--ÄÄÄÄ´±±
±±³Descri‡…o ³Retorna se o procedimento esta bloqueado ou nao.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias da tabela que esta sendo processada.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function IsProBloq(cAliasBD7)

	Local cStatus := Iif((cAliasBD7)->BD7_BLOPAG == "1",STR0042,STR0043) //"Sim"###"Não"

Return cStatus 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄ--ÄÄÄÄÄÄ¿±±
±±³Programa  ³SelGIHProc ³ Autor ³PLS-Team             ³ Data ³28/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄ--ÄÄÄÄ´±±
±±³Descri‡…o ³Executa a consulta para obtencao de todos os procedimentos  ³±±
±±³          ³relacionadas a interncao.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Sessao do relatorio.                                 ³±±
±±³          ³ExpC1: Numero da guia de interncao.                         ³±±
±±³          ³ExpC2: Nome do alias para a tabela BD7.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SelGIHProc(oSecDetGIH,cGIHNum,cAliasBD7)
	Local cExpBloq := "%BD7_BLOPAG <> '1'%"
	Local lShowBloq:= mv_par05 == 1

	If lShowBloq 
		cExpBloq := "%BD7_BLOPAG <> 'L'%"		
	EndIf
	
	oSecDetGIH:BeginQuery()	
	BeginSql Alias cAliasBD7
		Select BD7_CODPRO,
		       Sum(BD7_VLRPAG) VLR_PAG,
		       BD7_DATPRO,
		       BD7_BLOPAG,
		       BD7_CODOPE,
			   BD7_CODPEG,
			   BD7_CODLDP,
			   BD7_NUMERO,
		       BR8_TPPROC,
		       BR8_DESCRI,
		       BR8_CLASP2
		From   %table:BD7% BD7
			 Left Join  %table:BD5% BD5
				On BD5_FILIAL = %xFilial:BD5%
					And BD5_CODOPE = BD7_CODOPE
					And BD5_CODLDP = BD7_CODLDP
					And BD5_CODPEG = BD7_CODPEG
					And BD5_NUMERO = BD7_NUMERO
					And BD5.D_E_L_E_T_ = ' '
		      Left Join %table:BR8% BR8
		         On BR8.BR8_FILIAL = %xfilial:BR8%
		            And BR8.D_E_L_E_T_ = ' '
		            And BR8_CODPAD = BD7_CODPAD
		            And BR8_CODPSA = BD7_CODPRO
		Where  BD7_FILIAL = %xFilial:BD7% 
				 And ( BD5_GUIINT = %Exp:cGIHNum%
					  Or ( BD7_CODOPE = %Exp:Substring(cGIHNum,01,04)%
							 And BD7_CODLDP = %Exp:Substring(cGIHNum,05,04)%
							 And BD7_CODPEG = %Exp:Substring(cGIHNum,09,08)%
							 And BD7_NUMERO = %Exp:Substring(cGIHNum,17,08)% ) )
		       And %Exp:cExpBloq%
		       And BD7.D_E_L_E_T_ = ' '
		Group  By BD7_CODOPE,
		          BD7_CODLDP,
		          BD7_CODPEG,
		          BD7_NUMERO,
		          BD7_CODPRO,
		          BD7_DATPRO,
		          BR8_TPPROC,
		          BD7_BLOPAG,
		          BR8_DESCRI,
		          BR8_CLASP2
		Order By  BD7_CODOPE,
		          BD7_CODLDP,
		          BD7_CODPEG,
		          BD7_NUMERO,
		          BD7_CODPRO 
		
	EndSql 
	//MemoWrit("det"+cGIHNum+".sql",GetLastQuery()[2])//Debug Query
	oSecDetGIH:EndQuery(/*Array com os parametros do tipo Range*/)
	
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄ--ÄÄÄÄÄÄ¿±±
±±³Programa  ³FormSecGIH ³ Autor ³PLS-Team             ³ Data ³28/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄ--ÄÄÄÄ´±±
±±³Descri‡…o ³Faz a formatacao das celulas.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oSection = Secao que contem as celulas que serao formatadas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/                      
Static Function FormSecGIH(oSection)
	Local aCells	:= oSection:aCell
	Local nCell		:= 0
	Local oCell		:= Nil
	
	For nCell := 1 to Len(aCells)
		oCell := aCells[nCell]
		oCell:lAutoSize    := .F.
		//Formatacao especifica para cada celula
		If oCell:cName == "CODPRO"
			oCell:cPicture := "@XXXXXXXX"
		ElseIf oCell:cName == "VLPAGIH"
			oCell:cPicture := BD7->(X3Picture("BD7_VLRPAG"))
			oCell:SetAlign("RIGHT")
		ElseIf oCell:cName == "SEPARADOR"
			oCell:cPicture := "@X"
		EndIf
	Next nCell

Return .T.
                 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄ--ÄÄÄÄÄÄ¿±±
±±³Programa  ³GroupGIH   ³ Autor ³PLS-Team             ³ Data ³14/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄ--ÄÄÄÄ´±±
±±³Descri‡…o ³Agrupa todos as classificacoes do SIP,somando os totais.    ³±±
±±³          ³Retorna todas as guias relacionadas a GIH.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GroupGIH(cAliasBZW,cGuiInt,aClasInt)	
	Local nSeek	:= 0
	
	aClasInt	:= {}
	
	While !(cAliasBZW)->(Eof()) .And. GetGIHNum(cAliasBZW) == Left(cGuiInt,24)
		//Agrupando as classificacoes que sao iguais para a mesma internacao.
		nSeek	:= Ascan(aClasInt,{|x| Alltrim(x[SIP_CLA]) == Alltrim((cAliasBZW)->(BZW_CLASIP))})
		If nSeek == 0
			(cAliasBZW)->(aadd(aClasInt,{BZW_CLASIP,BZW_VLRPAG,GetGIHNum(cAliasBZW),BZW_QTDPRO,BE4_CODRDA,BE4_NOMRDA}))
		Else
			aClasInt[nSeek,SIP_VLR] += (cAliasBZW)->BZW_VLRPAG
			aClasInt[nSeek,SIP_QTD] += (cAliasBZW)->BZW_QTDPRO
		EndIf
		(cAliasBZW)->(DBSkip())
	EndDo

Return .T.	

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄ--ÄÄÄÄÄÄ¿±±
±±³Programa  ³GetGIHNum  ³ Autor ³PLS-Team             ³ Data ³14/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄ--ÄÄÄÄ´±±
±±³Descri‡…o ³Retira os 2 digitos de ordenacao                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Obs. Tabela cAliasBZW, posicionada.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetGIHNum(cAliasBZW)
	
	Local cGuiNum	:=	Left((cAliasBZW)->(GUIA_GIH),24)	
	
Return cGuiNum

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLR249CLSIºAutor  ³PLS-Team            º Data ³ 17/01/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna as classificações disponiveis para a geracao do re- º±±
±±º          ³torio do SIP.(Consulta SXB)                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSR249                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PLR249CLSIP(cRetValue)
	Local lRet      := .F.
	Local nOpcA     := 0
	Local nInd      := 0
	Local aLista    := {}
	Local oSelSIP   := Nil
	Local bOK       := { || nOpca := 1, oDlg:End() }
	Local bCancel   := { || oDlg:End() }
	Local aClaSipSel:= aBIToken(cRetValue,";")
	
	//
	aAdd(aLista, {"A", STR0021,Ascan(aClaSipSel,"A") > 0}) //"Consultas Médicas         "
	aAdd(aLista, {"B", STR0022,Ascan(aClaSipSel,"B") > 0}) //"Atendimentos Ambulatoriais"
	aAdd(aLista, {"C", STR0023,Ascan(aClaSipSel,"C") > 0}) //"Exames                    "
	aAdd(aLista, {"D", STR0024,Ascan(aClaSipSel,"D") > 0}) //"Terapias                  "
	aAdd(aLista, {"E", STR0025,Ascan(aClaSipSel,"E") > 0}) //"Internações               "
	aAdd(aLista, {"H", STR0026,Ascan(aClaSipSel,"H") > 0}) //"Demais Despesas           "
	aAdd(aLista, {"I", STR0027,Ascan(aClaSipSel,"I") > 0}) //"Odontológicos             "
	
	Define MsDialog oDlg Title STR0028 From 050, 150 To 400,600 Of oMainWnd Pixel  //"Classificação SIP"
	
		oSelSIP := TcBrowse():New(015,005,220,140,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
		
		oSelSIP:AddColumn(TcColumn():New(" ",{ || IF(aLista[oSelSIP:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },;
			"@c",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))
		
		oSelSIP:AddColumn(TcColumn():New(STR0029,{ || OemToAnsi(aLista[oSelSIP:nAt,1]) },; //"Código"
			"@!",nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil))
		
		oSelSIP:AddColumn(TcColumn():New(STR0030,{ || OemToAnsi(aLista[oSelSIP:nAt,2]) },; //"Classificação"
			"@C",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))
		
		oSelSIP:SetArray(aLista)
		oSelSIP:bLDblClick   := { ||aLista[oSelSIP:nAt,3] := ! aLista[oSelSIP:nAt,3] }
		oSelSIP:bHeaderClick := { |a,b| iif(b == 1, MarkAll(aLista),), oSelSIP:Refresh()}
	
	Activate MSDialog oDlg Centered On Init EnChoiceBar(oDlg,bOK,bCancel,.F.,{})
	
	If nOpcA == 1
		cRetValue := ""
		For nInd := 1 to Len(aLista)
			If aLista[nInd,3] .And. aLista[nInd,1] <> "T"
				If Len(cRetValue) > 0
					cRetValue += ";"
				EndIf
				cRetValue += aLista[nInd,1]
			EndIf
		Next nInd
		lRet := .T.
	EndIf
	
Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MarkClaSIPºAutor  ³PLS-Team            º Data ³ 18/01/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a marcacao da classificacao.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSR249                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MarkAll(aLista)
	Local lMark := .f. 
    
    aEval(aLista, {|x| iif (!x[3], lMark := .t.,)  }) 
    aEval(aLista, {|x,i| aLista[i,3] := lMark }) 

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ParseToDB ºAutor  ³PLS-Team            º Data ³ 18/01/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Trata a concatenacao de campo em banco diferente de MSSQL.  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSR249                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ParseToDB(cStatement)
	Local cNewStat := cStatement

	If TCGetDB() != "MSSQL"
        cNewStat := StrTran(cStatement, "+", " || ")
	EndIf
	
Return cNewStat

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³PLS-Team            º Data ³ 17/01/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta grupo de perguntas                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSR249                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1()    
	Local aHelpP  := {}
	Local aHelpE  := {}
	Local aHelpS  := {}   
	Local cPerg	  := "PLR249"
	
	//mv_par01
    aHelpP := {STR0031,"",""}//"Informe o ano desejado.            "
    aHelpE := {STR0031,"",""}//"Informe o ano desejado.            "
    aHelpS := {STR0031,"",""}//"Informe o ano desejado.            "
	PutSX1(cPerg,"01",STR0032,STR0032,STR0032,"mv_ch1","N",4,0,0,"G"," "," "," "," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS)  //"Ano?"
	//
    aHelpP := {STR0033,"" ,"" } //"Selecione o trimestre desejado.     "
    aHelpE := {STR0033,"" ,"" } //"Selecione o trimestre desejado.     "
    aHelpS := {STR0033,"" ,"" } //"Selecione o trimestre desejado.     "
	PutSX1(cPerg,"02",STR0034,STR0034,STR0034,"mv_ch2","N",1,0,2,"C"," "," "," "," ","mv_par02",STR0035,STR0035,STR0035,STR0036,STR0036,STR0036,STR0037,STR0037,STR0037,STR0038,STR0038,STR0038," "," "," "," ",aHelpP,aHelpE,aHelpS)  //"Trimestre ?"###"1º Trimestre"###"2º Trimestre"###"3º Trimestre"
	//	
    aHelpP := {STR0039,"" ,"" } //"Selecione a classificação desejada."
    aHelpE := {STR0039,"" ,"" } //"Selecione a classificação desejada."
    aHelpS := {STR0039,"" ,"" } //"Selecione a classificação desejada."
	PutSX1(cPerg,"03",STR0016,STR0016,STR0016,"mv_ch3","C",30,0,0,"G","","PLSSIP",""," ","mv_par03","","","","","","","","",""," "," "," "," ","","","",aHelpP,aHelpE,aHelpS)
	//	
    aHelpP := {STR0040,"" ,"" } //"Mostar procedimentos da GIH?"
    aHelpE := {STR0040,"" ,"" } //"Mostar procedimentos da GIH?"
    aHelpS := {STR0040,"" ,"" } //"Mostar procedimentos da GIH?"
	PutSX1(cPerg,"04",STR0041,STR0041,STR0041,"mv_ch4","N",1,0,2,"C"," "," "," "," ","mv_par04",STR0042,STR0042,STR0042,STR0043,STR0043,STR0043,"","","","","",""," "," "," "," ",aHelpP,aHelpE,aHelpS)  //"Most.Poc.GIH?"
	//
    aHelpP := {STR0047,STR0048 ,"" }  //"Na GIH mostrar os procedimentos que "###"estão com bloqueio de pagamento."
    aHelpE := {STR0047,STR0048 ,"" }  //"Na GIH mostrar os procedimentos que "###"estão com bloqueio de pagamento."
    aHelpS := {STR0047,STR0048 ,"" }  //"Na GIH mostrar os procedimentos que "###"estão com bloqueio de pagamento."
	PutSX1(cPerg,"05",STR0049,STR0049,STR0049,"mv_ch5","N",1,0,2,"C"," "," "," "," ","mv_par05",STR0042,STR0042,STR0042,STR0043,STR0043,STR0043,"","","","","",""," "," "," "," ",aHelpP,aHelpE,aHelpS)  //"Most.Pag. Bloq." //"Mostrar Pag.Bloq?"

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSXB ºAutor  ³PLS-Team            º Data ³ 18/01/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta no grupo consulta padrao.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |PLSR249                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSXB()
	Local aEstrut := {}
	Local aSXB    := {}
	Local i       := 0
	Local j       := 0

	aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}	
	aAdd(aSXB,{"PLSSIP","1","01","RE",	STR0041,STR0050,"Grupo Clas. SIP","BF0"} ) //"Grupo Clas. SIP" //"Grupo Clas. SIP"
	aAdd(aSXB,{"PLSSIP","2","01","01",	"               ","               ","               ","PLR249CLSIP(@mv_par03,.T.)" })
	aAdd(aSXB,{"PLSSIP","5","01","  ",	"               ","               ","               ",".T." })
	
	SXB->(dbSetOrder(1))
	If ! SXB->(dbSeek("PLSSIP101RE"))
		For i:= 1 To Len(aSXB)
			If ! dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
				RecLock("SXB",.T.)
				For j:=1 To Len(aSXB[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
					EndIf
				Next j
				SXB->(dbCommit())
				SXB->(MsUnLock())
			EndIf
		Next i                                                                                     
	EndIf   
	
Return .T.