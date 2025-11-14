#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

//FIX para acerto da tributação de PIS/COFINS para documento de frete

Function GFEFIX13()
	Local oSay
	Local oGet
	Private cDataInicio := "DD/MM/AAAA"
	Private cDataFim := "DD/MM/AAAA"	
				
	//+--------------------------------------------------------------------+
	//| Monta tela para seleção da data de acerto dos documentos de frete |
	//+--------------------------------------------------------------------+
 
	DEFINE MSDIALOG oDlg TITLE "Seleção Documentos de Frete" STYLE DS_MODALFRAME From 145,0 To 250,470 /*OF oMainWnd*/ PIXEL
    
    oSay:= TSay():New(5,15,{||'Data Docto Frete: '},oDlg,,/*oFont*/,,,,.T.,/*CLR_RED*/,CLR_WHITE,200,20) 
   	oGet:= TGet():New(5,60,{|u| If(PCount()>0,cDataInicio:=u,cDataInicio)},/*oPanelE*/,40,5,'@R 99/99/9999'        ,,,,,,,.T.,,,{|| .T.},,,,,,,"cDataInicio",,,,,.T.,.T.)
   	oSay:= TSay():New(5,102,{||'<> '},oDlg,,/*oFont*/,,,,.T.,/*CLR_RED*/,CLR_WHITE,200,20) 
	oGet:= TGet():New(5,110,{|u| If(PCount()>0,cDataFim:=u,cDataFim)},/*oPanelE*/,40,5,'@R 99/99/9999'        ,,,,,,,.T.,,,{|| .T.},,,,,,,"cDataFim",,,,,.T.,.T.)
			
	@ 40,145 BUTTON "Processar" SIZE 40 , 11 PIXEL OF oDlg ACTION ( GFEFIX13PRO(), oDlg:End())
	@ 40,190 BUTTON "Sair"      SIZE 40 , 11 PIXEL OF oDlg ACTION oDlg:End()
  
	ACTIVATE MSDIALOG oDlg CENTERED
	
	RETURN
	
	GFEUFIXATU("GFEFIX13")
Return

Static Function GFEFIX13PRO()
	Local cQuery
	Local cAlias := GetNextAlias()
	Local cParamRat := GetNewPar('MV_CRIRAT', '5')
	Local nQtdPISCOF := 0
	Local nQtdTotal := 0
	Local nVlDoc := 0
	Local nVlBasePIS := 0
	Local nVlBaseCO := 0
	Local nVlPIS := 0
	Local nVlCO := 0
	Local lPCIni := .F.
	Local lTrechoPC
	Local lTribPC := .F.
	Local lFaturaAtualizada := .F.
	
	Help( ,, 'HELP',, "Iniciando Processo.", 1, 0)
	
	cDataInicio := Substr(cDataInicio,1,2) + "/" + Substr(cDataInicio,3,2) + "/" + Substr(cDataInicio,5,4)
	cDataFim := Substr(cDataFim,1,2) + "/" + Substr(cDataFim,3,2) + "/" + Substr(cDataFim,5,4)
	cDataInicio := CToD(cDataInicio)
	cDataFim := CToD(cDataFim)
	
	cQuery := "	SELECT *"
	cQuery += "	FROM " + RetSQLName("GW3") + " GW3"
	cQuery += "	WHERE GW3.GW3_DTENT >= " + DToS(cDataInicio)
	cQuery += "   AND GW3.GW3_DTENT <= " + DToS(cDataFim)
	cQuery += "   AND GW3.GW3_SITFIS <> 4 "
	cQuery += "   AND GW3.GW3_SITREC = 6 "   
	cQuery += "   AND D_E_L_E_T_ <> '*'"

	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
	// Busca os documentos de frete relacinados ao período escolhido 
	dbSelectArea("GW3")
	GW3->(dbSetOrder(5))
	(cAlias)->(dbGoTop())
	dbSeek((cAlias)->GW3_FILIAL+(cAlias)->GW3_DTENT)
	While !Eof() .AND. GW3->GW3_FILIAL + DToS(GW3->GW3_DTENT) == (cAlias)->GW3_FILIAL +  (cAlias)->GW3_DTENT
		
		If GW3->GW3_VLCOF == 0 .AND. GW3->GW3_VLPIS == 0
			lPCIni := .T.
		EndIf
		
		// Busca a fatura vinculada ao documento de frete
		dbSelectArea("GW6")
		GW6->(dbSetOrder(1))
		dbSeek(GW3->GW3_FILIAL+GW3->GW3_EMIFAT+GW3->GW3_SERFAT+GW3->GW3_NRFAT+DTOS(GW3->GW3_DTEMIS))
		If GW6->GW6_SITFIN == "4"
			lFaturaAtualizada := .T.
		EndIf
		
		If !lFaturaAtualizada
		
			// Busca as tabelas de relacionamento entre o documento de frete e os documentos de carga
			dbSelectArea("GW4")
			GW4->(dbSetOrder(1))
			dbSeek(GW3->GW3_FILIAL+GW3->GW3_EMISDF+GW3->GW3_CDESP+GW3->GW3_SERDF+GW3->GW3_NRDF+DToS(GW3->GW3_DTEMIS))
			While !Eof() .AND. GW3->GW3_FILIAL + GW3->GW3_EMISDF + GW3->GW3_CDESP + GW3->GW3_SERDF + GW3->GW3_NRDF + DTOS(GW3->GW3_DTEMIS) == ;
								 GW4->GW4_FILIAL + GW4->GW4_EMISDF + GW4->GW4_CDESP + GW4->GW4_SERDF + GW4->GW4_NRDF + DTOS(GW4->GW4_DTEMIS)
				
				//Verificação para que caso o Parametro de Rateio seja por peso ou volume e os mesmos
				//venham zerados, seja atribuido a quantidade.
				dbSelectArea("GW8")
				dbSetOrder(1)
				dbSeek(GW4->GW4_FILIAL+GW4->GW4_TPDC+GW4->GW4_EMISDC+GW4->GW4_SERDC+GW4->GW4_NRDC)
				While !Eof() .And. GW4->GW4_FILIAL + GW4->GW4_TPDC   + GW4->GW4_EMISDC + GW4->GW4_SERDC + GW4->GW4_NRDC == ;
									 GW8->GW8_FILIAL + GW8->GW8_CDTPDC + GW8->GW8_EMISDC + GW8->GW8_SERDC + GW8->GW8_NRDC
									 
					If cParamRat == '1' //Peso
						If GW8->GW8_TRIBP == '1'
							If GW8->GW8_PESOR > GW8->GW8_PESOC
								nQtdPISCOF += GW8->GW8_PESOR
							Else
								nQtdPISCOF += GW8->GW8_PESOC
							EndIf
						EndIf
	
					ElseIf cParamRat == '3' //Volume
						If GW8->GW8_TRIBP == '1'
							nQtdPISCOF += GW8->GW8_VOLUME
						EndIf
					EndIf

					GW8->( dbSkip() )
				EndDo
				
				GW4->( dbSkip())
			EndDo

			If nQtdPISCOF == 0
				cParamRat := '4'
			Else
				//Zera a variavel para não influenciar no cálculo de PIS e Cofins
				nQtdPISCOF := 0	
			EndIf
				
			// Busca as tabelas de relacionamento entre o documento de frete e os documentos de carga
			dbSelectArea("GW4")
			GW4->(dbSetOrder(1))
			dbSeek(GW3->GW3_FILIAL+GW3->GW3_EMISDF+GW3->GW3_CDESP+GW3->GW3_SERDF+GW3->GW3_NRDF+DToS(GW3->GW3_DTEMIS))
			While !Eof() .AND. GW3->GW3_FILIAL + GW3->GW3_EMISDF + GW3->GW3_CDESP + GW3->GW3_SERDF + GW3->GW3_NRDF + DTOS(GW3->GW3_DTEMIS) == ;
							 	 GW4->GW4_FILIAL + GW4->GW4_EMISDF + GW4->GW4_CDESP + GW4->GW4_SERDF + GW4->GW4_NRDF + DTOS(GW4->GW4_DTEMIS)
								
				//Realização da soma para que se chegue ao correto valor do critério de rateio
				dbSelectArea("GW8")
				dbSetOrder(1)
				dbSeek(GW4->GW4_FILIAL+GW4->GW4_TPDC+GW4->GW4_EMISDC+GW4->GW4_SERDC+GW4->GW4_NRDC)
				While !Eof() .And. GW4->GW4_FILIAL + GW4->GW4_TPDC   + GW4->GW4_EMISDC + GW4->GW4_SERDC + GW4->GW4_NRDC == ;
								 	GW8->GW8_FILIAL + GW8->GW8_CDTPDC + GW8->GW8_EMISDC + GW8->GW8_SERDC + GW8->GW8_NRDC

					If GW8->GW8_TRIBP == '1'
						lTrechoPC := .T.
					EndIf	
	
					If cParamRat == '1' //Peso
						If GW8->GW8_TRIBP== '1' .Or. lTribPC
							If GW8->GW8_PESOR > GW8->GW8_PESOC
								nQtdPISCOF += GW8->GW8_PESOR
							Else
								nQtdPISCOF += GW8->GW8_PESOC
							EndIf
						EndIf
		
						If GW8->GW8_PESOR > GW8->GW8_PESOC
							nQtdTotal += GW8->GW8_PESOR
						Else
							nQtdTotal += GW8->GW8_PESOC
						EndIf
					
					ElseIf cParamRat == '2' //Valor
						If GW8->GW8_TRIBP== '1' .Or. lTribPC
							nQtdPISCOF += GW8->GW8_VALOR
						EndIf
		
						nQtdTotal += GW8->GW8_VALOR
	
		         	ElseIf cParamRat == '4' //Quantidade
	
						If GW8->GW8_TRIBP== '1' .Or. lTribPC
							nQtdPISCOF += GW8->GW8_QTDE
						EndIf
							
						nQtdTotal += GW8->GW8_QTDE
		
					ElseIf cParamRat == '3' //Volume 
						
						If GW8->GW8_TRIBP== '1' .Or. lTribPC
							nQtdPISCOF += GW8->GW8_VOLUME
						EndIf
								
						nQtdTotal += GW8->GW8_VOLUME
								
					EndIf
	
					dbSelectArea("GW8")
					DbSkip()
				EndDo
				
				dbSelectArea("GW4")
				dbSkip()
			EndDo
						
			// Atribuindo o valor para o documento de frete
			nVlDoc := GW3->GW3_VLDF
	
			If nVlDoc != 0 .And. GW3->GW3_PEDAG != 0 .And. Posicione("GVT", 1, xFilial('GVT') + GW3->GW3_CDESP, "GVT_TPIMP") != '2'
				If GW3->GW3_PDGFRT == "1" .And. GW3->GW3_PDGPIS == "2"
					nVlDoc -= GW3->GW3_PEDAG
				ElseIf GW3->GW3_PDGFRT == "2" .And. GW3->GW3_PDGPIS == "1"
					nVlDoc += GW3->GW3_PEDAG
				EndIf
			EndIf
			
			If Posicione("GVT", 1, xFilial("GVT") + GW3->GW3_CDESP, "GVT_TPIMP") == "2" .And. SuperGetMV('MV_ISSBAPI',,'2') $ "2N"
				nVlDoc -= GW3->GW3_VLIMP
				If nVlDoc < 0
					nVlDoc := 0
				EndIf
			EndIf
	
			nVlBasePIS := nVlDoc * nQtdPISCOF / nQtdTotal
			nVlBaseCO  := nVlDoc * nQtdPISCOF / nQtdTotal
					
			nVlPIS := GFETratDec((nVlBasePIS * (GetNewPar('MV_PCPIS' , 0) / 100)),0,.T.)
			nVlCO	:= GFETratDec((nVlBaseCO  * (GetNewPar('MV_PCCOFI', 0) / 100)),0,.T.)
			
			RecLock("GW3",.F.) 
				GW3->GW3_BASCOF := nVlBaseCO
				GW3->GW3_VLCOF := nVlCO
				GW3->GW3_BASPIS := nVlBasePIS
				GW3->GW3_VLPIS := nVLPIS
				If lPCIni .AND. nVlCO <> 0 .AND. nVlPIS <> 0
					GW3->GW3_CRDPC := "1"
				EndIf
			MsUnLock("GW3")
		
		EndIf
		
		nQtdPISCOF := 0
		nQtdTotal := 0
		nVlDoc := 0
		nVlBasePIS := 0
		nVlBaseCO := 0
		nVlPIS := 0
		nVlCO := 0
		lFaturaAtualizada := .F.
		
		dbSelectArea("GW3")
		GW3->(dbSkip())
	EndDo
	
	Help( ,, 'HELP',, "Processo finalizado.", 1, 0)	
Return