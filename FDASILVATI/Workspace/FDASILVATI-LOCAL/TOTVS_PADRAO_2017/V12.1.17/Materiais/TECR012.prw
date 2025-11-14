#include 'protheus.ch'
#include 'parmtype.ch'

Static cPerg := "TECR012"

Function TECR012()
	U_TECR012()
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintReport

@author  Matheus Lando Raimundo
@version P12
@since 	 16/02/2017
@return /
/*/
//-------------------------------------------------/------------------------------------
user function TECR012()
	Local oReport
        
	If TRepInUse() 
		Pergunte(cPerg,.F.)	
		oReport := RepInit() 
		oReport:SetLandScape()
		oReport:PrintDialog()	
	EndIf
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} RepInit
Função responsavel por elaborar o layout do relatorio a ser impresso

@version P12
/*/
//-------------------------------------------------------------------------------------
Static Function RepInit()
	Local oReport
	Local oSection1
	Local oSection2
	Local oSection3
	Local oSection4
	Local cPict := PesqPict("TFL","TFL_TOTRH")
	Local aTamTot := TamSx3("TFL_TOTRH")
	Local nTam	:= aTamTot[1]
	Local cPictQtd := PesqPict("TFF","TFF_QTDVEN")
	Local aTamQtd := TamSx3("TFF_QTDVEN")
	Local nTamQtd	:= aTamQtd[1]
	Local oBreak1	:= Nil
	Local oBreak2	:= Nil
	Local oBreak3	:= Nil
	Local oBreak4	:= Nil
	
	
	oReport := TReport():New("TECR012","Relatorio de Custos",cPerg,{|oReport| PrintReport(oReport)},"Relatorio de Custos")
	oSection1 := TRSection():New(oReport	,"Orçamento",{"TFJ","TWZ"},,,,,,.T.,.T.,.T.)
	oSection2 := TRSection():New(oSection1	,"Locais de atendimento" ,{"TFL","ABS"},,,,,,,.T.)
	oSection3 := TRSection():New(oSection2	,"Custos" ,{"TWZ"},,,,,,,.T.)
	oSection4 := TRSection():New(oSection2	,"Itens" ,{"TWZ"},,,,,,,.T.)
	
	/*[ <oSection> := ] TRSection():New(<oParent>, [ <cTitle> ], [ \{<cTable>\} ], [ <aOrder> ] ,;
								 [ <.lLoadCells.> ], , [ <cTotalText> ], [ !<.lTotalInCol.> ], [ <.lHeaderPage.> ],;
								 [ <.lHeaderBreak.> ], [ <.lPageBreak.> ], [ <.lLineBreak.> ], [ <nLeftMargin> ],;
								 [ <.lLineStyle.> ], [ <nColSpace> ], [<.lAutoSize.>], [<cSeparator>],;
								 [ <nLinesBefore> ], [ <nCols> ], [ <nClrBack> ], [ <nClrFore> ])
								 */
	
	
	TRCell():New(oSection1,"TFJ_FILIAL"		,"TFJ"	,"Filial",,,,,,,,,,,,,.T.)
	TRCell():New(oSection1,"TFJ_CODIGO"		,"TFJ"	,"Orçamento",,,,,,,,,,,,,.T.)
	TRCell():New(oSection1,"TFJ_PROPOS"		,"TFJ"	,"Proposta",,,,,,,,,,,,,.T.)
	TRCell():New(oSection1,"TFJ_CONTRT"		,"TFJ"	,"Contrato",,,,,,,,,,,,,.T.)
	TRCell():New(oSection1,"TFJ_CONREV"		,"TFJ"	,"Revisao",,,,,,,,,,,,,.T.)
	TRCell():New(oSection1,"TFJ_VLROCR"		,""	,"Orçado",cPict,nTam,,,"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection1,"TFJ_TOTIMP"		,""	,"Impostos",cPict,nTam,,,"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection1,"TFJ_VLCUST"		,""	,"Custo Apurado",cPict,nTam,,,"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection1,"TFJ_VLDIF"		,""	,"Lucro",cPict,nTam,,,"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection1,"TFJ_PERLUC"		,""	,"% Lucro",cPict,nTam,,,"RIGHT",,"RIGHT",,,,,,.T.)	

	TRCell():New(oSection2,"TFL_CODIGO"		,"TFL"	,"Código",,,,,,,,,,,,,.T.)
	TRCell():New(oSection2,"ABS_LOCAL"		,"ABS"	,"Local",,,,,,,,,,,,,.T.)
	TRCell():New(oSection2,"ABS_DESCRI"		,"ABS"	,"Descricao",,,,,,,,,,,,,.T.)
	TRCell():New(oSection2,"TFL_DTINI"		,"TFL"	,"Dt Ini",,,,,,,,,,,,,.T.)
	TRCell():New(oSection2,"TFL_DTFIM"		,"TFL"	,"Dt Fim",,,,,,,,,,,,,.T.)
	TRCell():New(oSection2,"TFL_VLROCR"		,""	,"Orçado",cPict,nTam,,,"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection2,"TFL_TOTIMP"		,"TFL"	,"Impostos",,,,,,,,,,,,,.T.,,,,,,.T.)
	TRCell():New(oSection2,"TFL_VLCUST"		,""	,"Custo Apurado",cPict,nTam,,,"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection2,"TFL_VLDIF"		,""	,"Lucro",cPict,nTam,,,"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection2,"TFL_PERLUC"		,""	,"% Lucro",cPict,nTam,,,"RIGHT",,"RIGHT",,,,,,.T.)
		
	TRCell():New(oSection3,"TWZ_TPSERV"		,"TWZ"	,"Tp serv")
	TRCell():New(oSection3,"TWZ_VLRORC"		,""	,"Orçado",cPict,nTam,,,"RIGHT",,"RIGHT")
	TRCell():New(oSection3,"TWZ_VLCUST"		,""	,"Custo Apurado",cPict,nTam,,,"RIGHT",,"RIGHT")
	TRCell():New(oSection3,"TWZ_VLDIF"		,""	,"Lucro",cPict,nTam,,,"RIGHT",,"RIGHT")
	TRCell():New(oSection3,"TWZ_PERLUC"		,""	,"% Lucro",cPict  ,nTam,,,"RIGHT",,"RIGHT")

	TRCell():New(oSection4,"TWZ_TPSERV"		,"TWZ"	,"Tp serv")
	TRCell():New(oSection4,"TWZ_ITEM"		,"TWZ"	,"Item")
	TRCell():New(oSection4,"TWZ_PRODUT"		,"TWZ"	,"Produto")
	TRCell():New(oSection4,"TWZ_DESCRI"		,"TWZ"	,"Descricao")
	TRCell():New(oSection4,"TWZ_QUANT"		,""	,"Quantidade",cPictQtd,nTamQtd,,,"RIGHT",,"RIGHT")
	TRCell():New(oSection4,"TWZ_VLUNIT"		,""	,"Vlr Unitário",cPict,nTam,,,"RIGHT",,"RIGHT")
	TRCell():New(oSection4,"TWZ_VLRORC"		,""	,"Orçado",cPict,nTam,,,"RIGHT",,"RIGHT")
	TRCell():New(oSection4,"TWZ_VLCUST"		,"TWZ"	,"Custo")
	TRCell():New(oSection4,"TWZ_VLDIF"		,""	,"Lucro",cPict,nTam,,,"RIGHT",,"RIGHT")
	TRCell():New(oSection4,"TWZ_PERLUC"		,""	,"% Lucro",cPict  ,nTam,,,"RIGHT",,"RIGHT")
	//TRCell():New(oSection4,"TWZ_ROTINA"		,"TWZ"	,"Origem")
	//TRCell():New(oSection4,"TWZ_DTINC"		,"TWZ"	,"Data Inc")
	
	oBreak1 := TRBreak():New( oSection1,{|| QRY_ORC->TFJ_CODIGO} )
	oBreak2 := TRBreak():New( oSection2,{|| QRY_LOC->TFL_CODIGO} )
	oBreak3 := TRBreak():New( oSection3,{|| QRY_LOC->TFL_CODIGO} )
	oBreak4 := TRBreak():New( oSection4,{|| QRY_LOC->TFL_CODIGO} )

Return oReport


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintReport

@author  Matheus Lando Raimundo
@version P12
@since 	 16/02/2017
@return 
/*/
//-------------------------------------------------/------------------------------------
Static Function PrintReport(oReport)
	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(1):Section(1)
	Local oSection3 := oReport:Section(1):Section(1):Section(1)
	Local oSection4 := oReport:Section(1):Section(1):Section(2)
	Local cCodOrc	:= ""
	Local cCodLocal	:= ""
	Local cPict     := PesqPict("TFL","TFL_TOTRH")	
	Local nVlDif	:= 0
	Local nQtd		:= 0		
	Local cItem		:= ""
	Local nTotal	:= 0
	Local nVlrUnit := 0
	Local nVisu	   := MV_PAR01      
	Local cOrcDe	:=  MV_PAR02
	Local cOrcAte	:=  MV_PAR03
			
	//Busca os dados da Secao principal
	oSection1:BeginQuery()
	BeginSql alias "QRY_ORC"			 		 				
		SELECT TFJ_FILIAL, TFJ_CODIGO, TFJ_PROPOS, TFJ_CONTRT, TFJ_CONREV, 
				(
					SELECT  SUM(TFL_TOTRH) + SUM(TFL_TOTMI) + SUM(TFL_TOTMC) + SUM(TFL_TOTLE) TOTORC FROM %table:TFL% TFL 
						WHERE TFL.TFL_FILIAL = %xfilial:TFL%
							AND TFL.TFL_CODPAI = TFJ.TFJ_CODIGO
							AND TFL.%notDel%
							 
				) TOTORC,
				
				(
					SELECT  SUM(TFL_TOTIMP) TOTORC FROM %table:TFL% TFL 
						WHERE TFL.TFL_FILIAL = %xfilial:TFL%
							AND TFL.TFL_CODPAI = TFJ.TFJ_CODIGO
							AND TFL.%notDel%
							 
				) TOTIMP,
				
				(
					SELECT  SUM(TWZ_VLCUST)FROM %table:TWZ% TWZ 
						WHERE TWZ_FILIAL = %xfilial:TWZ%
							AND TWZ.TWZ_CODORC = TFJ.TFJ_CODIGO
							AND TWZ.%notDel%
							 
				) TOTCUS
				
							
		
			FROM %table:TFJ% TFJ
			WHERE TFJ_FILIAL = %xfilial:TFJ% 			
				AND TFJ_CODIGO BETWEEN %Exp:cOrcDe% AND %Exp:cOrcAte%   
				AND TFJ.%notDel%
	EndSql
	
	
	
	
	oSection1:EndQuery()
	oSection1:SetParentQuery(.F.)
		
	oSection1:Init()
	While QRY_ORC->(!Eof()) 	
		nVlDif := QRY_ORC->(TOTORC) - QRY_ORC->(TOTCUS)
		oSection1:Cell("TFJ_VLROCR"):SetBlock( {||QRY_ORC->(TOTORC) } )
		oSection1:Cell("TFJ_VLCUST"):SetBlock( {||QRY_ORC->(TOTCUS) } )		
		oSection1:Cell("TFJ_VLDIF"):SetBlock(  {|| nVlDif } )
		oSection1:Cell("TFJ_TOTIMP"):SetBlock( {||QRY_ORC->(TOTIMP) } )
		oSection1:Cell("TFJ_PERLUC"):SetBlock( {||(nVlDif / QRY_ORC->(TOTORC)) * 100 } )		
		oSection1:PrintLine()
		
		cCodOrc := QRY_ORC->(TFJ_CODIGO)
		If nVisu >= 2
			oSection2:BeginQuery()		
			BeginSql alias "QRY_LOC"			 		 				
			//-- Preenche a section de Locais
				SELECT  TFL_FILIAL, TFL_CODIGO, ABS_LOCAL, ABS_DESCRI, TFL_TOTRH, TFL_TOTMI, TFL_TOTMC, TFL_TOTLE, TFL_TOTIMP,
							(TFL_TOTRH + TFL_TOTMI + TFL_TOTMC + TFL_TOTLE ) TOTORC, TFL_DTINI, TFL_DTFIM,
				(
						SELECT  SUM(TWZ_VLCUST)FROM %table:TWZ% TWZ 
							WHERE TWZ_FILIAL = %xfilial:TWZ%
								AND TWZ.TWZ_CODORC = %Exp:cCodOrc%
								AND TWZ.TWZ_LOCAL = TFL.TFL_CODIGO
								AND TWZ.%notDel%
								 
					) TOTCUS			
			
				
				 FROM %table:ABS% ABS  
					INNER JOIN %table:TFL% TFL
					ON TFL.TFL_FILIAL = %xfilial:TFL%
						AND TFL.TFL_LOCAL = ABS.ABS_LOCAL  
						AND TFL.%notDel%  
						AND TFL_CODPAI =  %Exp:cCodOrc%				
						WHERE ABS_FILIAL = %xfilial:ABS%
						AND ABS.%notDel%
				UNION
				
				SELECT "", "", "", "Custos sem local informado", 0, 0, 0, 0, 0,0,"","" 
							,SUM(TWZ_VLCUST) TOTCUS FROM %table:TWZ% TWZ 
				WHERE TWZ.TWZ_FILIAL = %xfilial:TWZ%
					AND TWZ.TWZ_CODORC = %Exp:cCodOrc%
					AND TWZ.TWZ_LOCAL = %Exp:Padr('',TamSX3('TFL_CODIGO')[1])%
					AND TWZ.%notDel%
					HAVING SUM(TWZ_VLCUST) > 0
			EndSql
			
			oSection2:EndQuery()
			oSection2:SetParentQuery(.F.)		
			oSection2:Init()
		
			While QRY_LOC->(!Eof()) 	
				nVlDif :=  QRY_LOC->(TOTORC) - QRY_LOC->(TOTCUS)
				oSection2:Cell("TFL_VLROCR"):SetBlock({||QRY_LOC->(TOTORC)})
				oSection2:Cell("TFL_VLCUST"):SetBlock({||QRY_LOC->(TOTCUS)})		
				oSection2:Cell("TFL_VLDIF"):SetBlock({||nVlDif })
				oSection2:Cell("TFL_PERLUC"):SetBlock({||(nVlDif / QRY_LOC->(TOTORC)) * 100 } )
				
				oSection2:PrintLine()
				cCodLocal := QRY_LOC->(TFL_CODIGO)
			
			
				If nVisu >= 3
					oSection3:BeginQuery()			
								 		 				
					//-- Preenche a section de Locais/
					If !Empty(QRY_LOC->(ABS_LOCAL))
						BeginSql alias "QRY_CUS"
							SELECT TWZ_TPSERV, SUM(TWZ_VLCUST) TWZ_VLCUST FROM %table:TWZ% TWZ 
								WHERE TWZ.TWZ_FILIAL = %xfilial:TWZ%
									AND TWZ_CODORC = %Exp:cCodOrc%
									AND TWZ_LOCAL = %Exp:cCodLocal%
									AND TWZ.%notDel%
								 
								GROUP BY TWZ_TPSERV
							EndSql		
					Else
						BeginSql alias "QRY_CUS"
							SELECT TWZ_TPSERV, SUM(TWZ_VLCUST) TWZ_VLCUST FROM %table:TWZ% TWZ 
								WHERE TWZ.TWZ_FILIAL = %xfilial:TWZ%
									AND TWZ_CODORC = %Exp:cCodOrc%
									AND TWZ.TWZ_LOCAL = %Exp:Padr('',TamSX3('TFL_CODIGO')[1])%
									AND TWZ.%notDel%
								 
								GROUP BY TWZ_TPSERV
							EndSql	
					
					EndIf		
					oSection3:EndQuery()
					
					oSection3:SetParentQuery(.F.)		
					oSection3:Init()
					
					While QRY_CUS->(!Eof())				
						Do Case
							Case ((QRY_CUS->TWZ_TPSERV) == '1')
								nVlDif :=  QRY_LOC->TFL_TOTRH - QRY_CUS->TWZ_VLCUST
								
								oSection3:Cell("TWZ_VLRORC"):SetBlock( {||QRY_LOC->TFL_TOTRH})
								oSection3:Cell("TWZ_VLDIF"):SetBlock( {||nVlDif})
								oSection3:Cell("TWZ_PERLUC"):SetBlock( {||(nVlDif / QRY_LOC->TFL_TOTRH) * 100})
								
							Case ((QRY_CUS->TWZ_TPSERV) == '2')
								nVlDif :=  QRY_LOC->TFL_TOTMI - QRY_CUS->TWZ_VLCUST
								oSection3:Cell("TWZ_VLRORC"):SetBlock( {||QRY_LOC->TFL_TOTMI})
								oSection3:Cell("TWZ_VLDIF"):SetBlock( {||nVlDif})
								oSection3:Cell("TWZ_PERLUC"):SetBlock( {||(nVlDif / QRY_LOC->TFL_TOTMI) * 100})
								
							Case ((QRY_CUS->TWZ_TPSERV) == '3')
								nVlDif :=  QRY_LOC->TFL_TOTMC - QRY_CUS->TWZ_VLCUST
								oSection3:Cell("TWZ_VLRORC"):SetBlock( {||QRY_LOC->TFL_TOTMC})
								oSection3:Cell("TWZ_VLDIF"):SetBlock( {||nVlDif})
								oSection3:Cell("TWZ_PERLUC"):SetBlock( {||(nVlDif / QRY_LOC->TFL_TOTMC) * 100})
								
							Case ((QRY_CUS->TWZ_TPSERV) == '4')
								nVlDif :=  QRY_LOC->TFL_TOTLE - QRY_CUS->TWZ_VLCUST
								oSection3:Cell("TWZ_VLRORC"):SetBlock( {||QRY_LOC->TFL_TOTLE})
								oSection3:Cell("TWZ_VLDIF"):SetBlock( {||nVlDif})
								oSection3:Cell("TWZ_PERLUC"):SetBlock( {||(nVlDif / QRY_LOC->TFL_TOTLE) * 100})
								
							Case ((QRY_CUS->TWZ_TPSERV) == '5')
								nVlDif :=  QRY_CUS->TWZ_VLCUST * -1														
								oSection3:Cell("TWZ_VLRORC"):SetBlock( {||0,00 } )
								oSection3:Cell("TWZ_VLDIF"):SetBlock( {||-QRY_CUS->TWZ_VLCUST})
								oSection3:Cell("TWZ_PERLUC"):SetBlock( {||0})						
						EndCase
						
						oSection3:PrintLine()				
						QRY_CUS->(dbSkip())
						
					EndDo
				EndIf	
				//oSection3:Finish()
				
				If nVisu >= 4
					oSection4:BeginQuery()
					
					BeginSql alias "QRY_ITE"			 		 				
					//-- Preenche a section de Locais/
							SELECT TWZ_TPSERV, TWZ_ITEM, TWZ_PRODUT, SUM(TWZ_VLCUST) TWZ_VLCUST FROM %table:TWZ% TWZ 
								WHERE TWZ.TWZ_FILIAL = %xfilial:TWZ%
									AND TWZ_CODORC = %Exp:cCodOrc%
									AND TWZ_LOCAL = %Exp:cCodLocal%
									AND TWZ.%notDel%
									GROUP BY TWZ_TPSERV, TWZ_ITEM, TWZ_PRODUT
								 
								ORDER BY TWZ_TPSERV
					EndSql		
					
					
					oSection4:EndQuery()			
					oSection4:SetParentQuery(.F.)		
					oSection4:Init()
					
					While QRY_ITE->(!Eof())
						cItem := (QRY_ITE->TWZ_ITEM)
					 	
						oSection4:Cell("TWZ_DESCRI"):SetBlock( {|| Alltrim(Posicione( "SB1", 1, xFilial("SB1")+QRY_ITE->TWZ_PRODUT, "B1_DESC" ))})
						
						Do Case
							Case ((QRY_ITE->TWZ_TPSERV) == '1')
								TFF->(DbSetOrder(1))
								TFF->(DbSeek(xFilial("TFF")+cItem))
								
								nVlrItem := TFF->TFF_PRCVEN
								nQtd := TFF->TFF_QTDVEN						
								nTotal	:= nVlrItem * nQtd
								nVlDif :=  nTotal - QRY_ITE->TWZ_VLCUST
								
								oSection4:Cell("TWZ_QUANT"):SetBlock( {||nQtd})
								oSection4:Cell("TWZ_VLUNIT"):SetBlock( {||nVlrItem})						
								oSection4:Cell("TWZ_VLRORC"):SetBlock( {||nTotal})
								oSection4:Cell("TWZ_VLDIF"):SetBlock( {||nVlDif})
								oSection4:Cell("TWZ_PERLUC"):SetBlock( {||(nVlDif / nTotal) * 100 })
								
							Case ((QRY_ITE->TWZ_TPSERV) == '2')
								TFG->(DbSetOrder(1))
								TFG->(DbSeek(xFilial("TFG")+cItem))
								
								nVlrItem := TFG->TFG_PRCVEN
								nQtd := TFG->TFG_QTDVEN
								nTotal	:= nVlrItem * nQtd
								nVlDif :=  nTotal - QRY_ITE->TWZ_VLCUST
								
								oSection4:Cell("TWZ_QUANT"):SetBlock( {||nQtd})
								oSection4:Cell("TWZ_VLUNIT"):SetBlock( {||nVlrItem})						 
								oSection4:Cell("TWZ_VLRORC"):SetBlock( {||nTotal})
								oSection4:Cell("TWZ_VLDIF"):SetBlock( {||nVlDif})
								oSection4:Cell("TWZ_PERLUC"):SetBlock( {||(nVlDif  / nTotal) * 100 })
								
							Case ((QRY_ITE->TWZ_TPSERV) == '3')
								TFH->(DbSetOrder(1))
								TFH->(DbSeek(xFilial("TFH")+cItem))
								
								nVlrItem := TFH->TFH_PRCVEN
								nQtd := TFH->TFH_QTDVEN
								nTotal	:= nVlrItem * nQtd
								nVlDif :=  nTotal - QRY_ITE->TWZ_VLCUST
								 
								oSection4:Cell("TWZ_QUANT"):SetBlock( {||nQtd})
								oSection4:Cell("TWZ_VLUNIT"):SetBlock( {||nVlrItem})						
								oSection4:Cell("TWZ_VLRORC"):SetBlock( {||nVlrItem * nQtd})
								oSection4:Cell("TWZ_VLDIF"):SetBlock( {||nVlDif})
								oSection4:Cell("TWZ_PERLUC"):SetBlock( {||(nVlDif  / nTotal) * 100 })
														
							Case ((QRY_ITE->TWZ_TPSERV) == '4')
								
								//-- Falar com o Céééésar!!
								TFI->(DbSetOrder(1))
								TFI->(DbSeek(xFilial("TFI")+cItem))
								
								nQtd := TFI->TFI_QTDVEN
								nTotal := TFI->TFI_TOTAL
								nVlrItem := nTotal / nQtd 
								nVlDif :=  nTotal - QRY_ITE->TWZ_VLCUST
																				
								oSection4:Cell("TWZ_QUANT"):SetBlock( {||nQtd})
								oSection4:Cell("TWZ_VLUNIT"):SetBlock( {||nVlrItem})						
								oSection4:Cell("TWZ_VLRORC"):SetBlock( {||nTotal})
								oSection4:Cell("TWZ_VLDIF"):SetBlock( {||nVlDif})
								oSection4:Cell("TWZ_PERLUC"):SetBlock( {||(nVlDif  / nTotal) * 100 })
								
							Case ((QRY_ITE->TWZ_TPSERV) == '5')														
								oSection4:Cell("TWZ_QUANT"):SetBlock( {||0})
								oSection4:Cell("TWZ_VLUNIT"):SetBlock({||0,00})
								oSection4:Cell("TWZ_VLRORC"):SetBlock({||0,00})
								oSection4:Cell("TWZ_VLDIF"):SetBlock( {||-QRY_ITE->TWZ_VLCUST})
								oSection4:Cell("TWZ_PERLUC"):SetBlock({||0,00})						
						EndCase
					
						oSection4:PrintLine()
						QRY_ITE->(dbSkip())
					EndDo
				EndIf
				QRY_LOC->(dbSkip())
			EndDo
		EndIf	
		QRY_ORC->(dbSkip())
		oReport:EndPage( .T. )
	EndDo
	//oSection1:Finish()


Return