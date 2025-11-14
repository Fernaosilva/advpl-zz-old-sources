#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PEJUR132 ³ Autor ³ Alexandre B. Silva    ³ Data ³31/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pontos de Entrada de Correspondentes                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA132()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function JURA132()


Local aArea		:= GetArea()
Local aAreaNU4	:= NU4->(GetArea())
Local xRet		:= .T.
Local aParam	:= {}
Local oObj		:= ""
Local cIdPonto	:= ""
Local cIdModel	:= ""
Local cCodNota  := ""
Local aAux		:= {}
Local nPos		:= 0
Local oModel
Local oModel132
Local oModelNU4
Local nLineNU4      

Local nQtdLinha := 0 //Para Grids
Local nLinha	:= 0 //Para Grids

Local cStack	:= "JURA132"

Local nLoop		:= 0

If PARAMIXB != Nil

	aParam := aClone(PARAMIXB)
	oObj		:= aParam[1]
	cIdPonto	:= aParam[2]
	cIdModel	:= aParam[3]              
	
			//flavio
			If (cIdPonto=='FORMPOS' .and. cIdModel=='NU4DETAIL') .or. (cIdPonto=='FORMPRE' .and. cIdModel=='NU6DETAIL')  ///  Grava as linhas dos grids.
		        U_GRVLINHAS(oModel)
			Endif
	
	Do Case
	
		Case cIdPonto == 'MODELVLDACTIVE'//'MODELPRE' //Chamada inicial, com os valores corretos
		
			If Type('_aNotasNU4')=='U' .Or. Empty(_aNotasNU4)

				_SetNamedPrvt('_aNotasNU4',aClone(CargaNU4(SA2->A2_COD,SA2->A2_LOJA)), cStack) 
				
			EndIf
	   
		Case cIdPonto == "MODELCANCEL"
		
			If oObj:nOperation == 3 .Or. oObj:nOperation == 4 //Inclusao ou alteracao
			
				NU4->(DbSetOrder(1))
	
				aAux := aClone(CargaNU4(SA2->A2_COD,SA2->A2_LOJA))

				//Notas alteradas ou novas
				For nLoop := 1 To Len(aAux)

					If ( (nPos := aScan(_aNotasNU4,{ | _x | _x[1] == aAux[nLoop][1] } ) ) == 0 .Or. ;
						_aNotasNU4[nPos][2] != aAux[nLoop][2] )

						NU4->(DbSeek(xFilial('NU4')+aAux[nLoop][1]))

						If aAux[nLoop][2] == '2' //Aprovada
						                      
							AprovaNU4()
							
						ElseIf aAux[nLoop][2] == '1' //Incompleta
						     
							ApagaZAA(aAux[nLoop][3],1)

						EndIf
					
					EndIf
				
				Next nLoop
				
				//Notas deletadas (existiam antes e foram apagadas)
				For nLoop := 1 To Len(_aNotasNU4)

					If (nPos := aScan(aAux,{ | _x | _x[1] == _aNotasNU4[nLoop][1] } ) ) == 0

//						NU4->(DbSeek(xFilial('NU4')+_aNotas[nLoop][1]))

//						If aAux[nLoop][2] == '2' //Aprovada
						                      
//							AprovaNU4()
							
//						ElseIf aAux[nLoop][2] == '1' //Incompleta
						     
							ApagaZAA(_aNotasNU4[nLoop][3],2)

//						EndIf
					
					EndIf
				
				Next nLoop
			
			EndIf       
			
		_aNotasNU4 := {}			

		Case cIdPonto == 'FORMCOMMITTTSPOS' .And. cIdModel == 'NU4DETAIL' //Apos gravacao do modelo, fora da transacao
		
			If oObj:oFormModel:nOperation != 5 //Menos exclusao

				NU4->(DbSetOrder(1))
	
				aAux := aClone(CargaNU4(SA2->A2_COD,SA2->A2_LOJA))

				//Notas novas ou alteradas
				For nLoop := 1 To Len(aAux)

					If ( (nPos := aScan(_aNotasNU4,{ | _x | _x[1] == aAux[nLoop][1] } ) ) == 0 .Or. ;
						_aNotasNU4[nPos][2] != aAux[nLoop][2] )

						NU4->(DbSeek(xFilial('NU4')+aAux[nLoop][1]))
						
						If aAux[nLoop][2] == '2' //Aprovada
						                      
							If AprovaNU4()
							
								oModel		:= FWModelActive()
								oModelNU4 	:= oModel:GetModel('NU4DETAIL')
								nQtdLinha	:= oModelNU4:GetQtdLine()
								
								For nLinha	:= 1 To nQtdLinha
								
									oModelNU4:GoLine(nLinha)
									
									If oModelNU4:GetValue("NU4_NUMNOT") == NU4->NU4_NUMNOT .And. ;
									   oModelNU4:GetValue("NU4_PARCEL") == NU4->NU4_PARCEL

										oModelNU4:SetValue("NU4_STSJUR","3")
										oModelNU4:SetValue("NU4__LOGAV",NU4->NU4__LOGAV)
										oModelNU4:SetValue("NU4__USUAP",NU4->NU4__USUAP)
										
										Exit
										
									EndIf
								
								Next nLinha
							
							EndIf
							
						ElseIf aAux[nLoop][2] == '1' //Incompleta
						     
							ApagaZAA(aAux[nLoop][3],1)
							
							oModel		:= FWModelActive()
							oModelNU4 	:= oModel:GetModel('NU4DETAIL')
							nQtdLinha	:= oModelNU4:GetQtdLine()
							
							For nLinha	:= 1 To nQtdLinha
							
								oModelNU4:GoLine(nLinha)
								
								If oModelNU4:GetValue("NU4_NUMNOT") == NU4->NU4_NUMNOT .And. ;
								   oModelNU4:GetValue("NU4_PARCEL") == NU4->NU4_PARCEL

									oModelNU4:SetValue("NU4__LOGAV",Space(TamSX3('NU4__LOGAV')[1]))
									oModelNU4:SetValue("NU4__USUAP",Space(TamSX3('NU4__USUAP')[1]))
									
									Exit
									
								EndIf
							
							Next nLinha
						
						EndIf
					
					EndIf
				
				Next nLoop
				
				//Notas deletadas (existiam antes e foram apagadas)
				For nLoop := 1 To Len(_aNotasNU4)

					If (nPos := aScan(aAux,{ | _x | _x[1] == _aNotasNU4[nLoop][1] } ) ) == 0

//						NU4->(DbSeek(xFilial('NU4')+_aNotas[nLoop][1]))

//						If aAux[nLoop][2] == '2' //Aprovada
						                      
//							AprovaNU4()
							
//						ElseIf aAux[nLoop][2] == '1' //Incompleta
						     
							ApagaZAA(_aNotasNU4[nLoop][3],2)

//						EndIf
					
					EndIf
				
				Next nLoop								

			EndIf       

		_aNotasNU4 := {}			
		
		Case cIdPonto == 'FORMPOS' .And. cIdModel == 'NU4DETAIL' //Validacao do formulario da NU4 (Notas Correspondentes)

			oModel    := FWModelActive()
			oModelNU4 := oModel:GetModel('NU4DETAIL')
			nQtdLinha := oModelNU4:GetQtdLine()

			For nLinha := 1 To nQtdLinha

				oModelNU4:GoLine(nLinha)
				
				If oModelNU4:IsDeleted() .And. !Empty(oModelNU4:GetValue("NU4__DTPAG"))
					cCodNota := oModelNU4:GetValue("NU4_NUMNOT")

					JurMsgErro("A nota " + cCodNota + " não pode ser excluída pois a movimentação financeira já foi efetuada.")
					xRet := .F.

					Exit

				EndIf

			Next nLinha
	   
			Case cIdPonto == 'FORMPOS' .And. cIdModel == 'NU6DETAIL' //Validação na inclusão do desdobramento
			
				oModel    := FWModelActive()  
    			oModelNU4 := oModel:GetModel('NU4DETAIL') 
    			oModel132 := FWModelActive()
    			nQtdLinha := oModelNU4:GetQtdLine()
				
			If oModelNU4:GetValue("NU4_NOTDES") == '2' 
				
				xRet:= JURA101TOk(oModel132)
				
				If xRet
					oModelNU4:GoLine(nQtdLinha)
					oModelNU4:SetValue('NU4_NOTDES','1')
					Alert("Desdobramento Manual Realizado com Sucesso!") 					
				Else
					//JurMsgErro("Problemas no processamento! Verifique o preenchimento do Pagamento ou Desdobramento da Nota") 
					oModelNU4:SetValue('NU4_NOTDES','2') 					
					
				EndIf
			EndIf			
			
		Case cIdPonto == "FORMLINEPRE" .And. cIdModel == "NU4DETAIL"

			cOpc := aParam[5]
			
			oModel    := FWModelActive()
			oModelSA2 := oModel:GetModel('SA2MASTER')
			oModelNU4 := oModel:GetModel('NU4DETAIL')
			
			cNota     := oModelNU4:GetValue( "NU4_NUMNOT" )
			cParc     := oModelNU4:GetValue( "NU4_PARCEL" )
			cCcorresp := oModelSA2:GetValue( "A2_COD"  )
			cLcorresp := oModelSA2:GetValue( "A2_LOJA" )
			
			If cOpc == 'DELETE' //!IsInserted

				//Funcao para verificacao da nota no GAV
				If !u_PE132NotaGAV( cNota, cParc, cCcorresp, cLcorresp )

					xRet := .F.
					cMsgErr := 'Esta Nota possui despesas já aprovadas no SIGAGAV. Se a origem da nota for do SIGAJURI, somente será permitida a manutenção após a aprovação ser cancelada.'
					cMsgErr +=  CRLF + CRLF + "Verificar Cód Notas: " + oModelNU4:GetValue( "NU4_COD" )
					JurMsgErro(cMsgErr)

				EndIf

			EndIf
			
		
		Case cIdPonto == "FORMLINEPOS" .And. cIdModel == "NU4DETAIL"
		
			oModel    := FWModelActive()
			oModelSA2 := oModel:GetModel('SA2MASTER')
			oModelNU4 := oModel:GetModel('NU4DETAIL')
			
			cNota     := oModelNU4:GetValue( "NU4_NUMNOT" )
			cParc     := oModelNU4:GetValue( "NU4_PARCEL" )
			cCcorresp := oModelSA2:GetValue( "A2_COD"  )
			cLcorresp := oModelSA2:GetValue( "A2_LOJA" )
			
			//Funcao para verificacao da nota no GAV
			If !u_PE132NotaGAV( cNota, cParc, cCcorresp, cLcorresp )

				xRet := .F.
				cMsgErr := 'Esta Nota possui despesas já aprovadas no SIGAGAV. Se a origem da nota for do SIGAJURI, somente será permitida a manutenção após a aprovação ser cancelada.'
				cMsgErr +=  CRLF + CRLF + "Verificar Cód Notas: " + oModelNU4:GetValue( "NU4_COD" )
				JurMsgErro(cMsgErr)

			EndIf 
		Case cIdPonto == "FORMLINEPOS" .and. cIdModel == "NU6DETAIL"
		   //FSW - JURI105 - F01016  
		   xRet := U_F010167( PARAMIXB )
		   
		Case cIdPonto == "MODELPOS"
			//FSW - JURI105 - F01016          
			xRet := U_F010168( PARAMIXB )			
	EndCase

	
/// flavio
	IF TYPE ("aSaveLinespj") == "A" .And.  cIdPonto <> "MODELVLDACTIVE" 
		IF cIdPonto == "FORMPRE" .AND. cIdModel =="SA2MASTER"
				oModel    := FWModelActive() 
			   oModelNU4 := oModel:GetModel('NU4DETAIL')
	   		oModelNU4:GoLine(nSaveLine)
     	Endif  
	Endif                        

EndIf

NU4->(RestArea(aAreaNU4))
RestArea(aArea)

Return xRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CargaNU4 ³ Autor ³ Alexandre B. Silva    ³ Data ³31/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga das notas do fornecedor e seus status          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA144()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CargaNU4(cFornece,cLoja)

Local aRet	:= {}
Local aArea	:= GetArea()
Local cQuery := ''
Local cAlias := GetNextAlias()


cQuery := "Select NU4_COD, NU4_STSJUR, NU4__LOGAV "
cQuery += "  From " + RetSqlName('NU4') + " NU4 "
cQuery += " Where NU4_FILIAL = '" + xFilial('NU4') + "' "
cQuery += "   And NU4_CFORNE = '" + cFornece + "' "
cQuery += "   And NU4_LFORNE = '" + cLoja + "' "
cQuery += "   And NU4.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select(cAlias) > 0
	(cAlias)->(DbCloseArea())
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )

(cAlias)->(DbEval( { || aAdd(aRet, { (cAlias)->NU4_COD, (cAlias)->NU4_STSJUR,(cAlias)->NU4__LOGAV } ) } ) )

(cAlias)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AprovaNU4³ Autor ³ Alexandre B. Silva    ³ Data ³31/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a aprovacao automatica de notas de correspondentes     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA144()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AprovaNU4

Local aArea		:= GetArea()
Local cQuery	:= ''
Local cAlias   	:= GetNextAlias()
Local cAprova	:= GetNewPar('MV_ADVRPPR','000000')
Local nTotal	:= 0
Local dDatIni	:= ctod('')
Local dDatFim	:= ctod('')
Local nMesIni	:= Val(Left(NU4->NU4__PINI,2))
Local nAnoIni	:= Val(Right(NU4->NU4__PINI,4))
//Local nMesFim	:= Val(Left(NU4->NU4__PFIM,2))
//Local nAnoFim	:= Val(Right(NU4->NU4__PFIM,4))
Local cPerAtu   := Right(NU4->NU4__PINI,4) + Left(NU4->NU4__PINI,2)
Local cPerFim   := Right(NU4->NU4__PFIM,4) + Left(NU4->NU4__PFIM,2)
Local lAprovAut := .T.
Local lRet		:= .F.

If NU4->NU4_VLRHON > 0

	//Loop para validacao dos valores de contratos mes a mes da nota
	While cPerAtu <= cPerFim //(nMesIni <= nMesFim) .And. (nAnoIni <= nAnoFim )
	
		dDatIni := ctod('01/' + AllTrim(Str(nMesIni)) + '/' + AllTrim(Str(nAnoIni)))
		dDatFim := LastDay(ctod('01/' + AllTrim(Str(nMesIni)) + '/' + AllTrim(Str(nAnoIni))))
	
		/*
		//Query consultando os contratos vigentes no periodo da nota
		cQuery := "Select Sum(NSU_VALOR) as VALOR, "
		cQuery += "       NSQ.NSQ__APROV"
		cQuery += "  From " + RetSqlName('NSU') + " NSU "
		cQuery += "       inner join " + RetSqlName("NSQ") + " NSQ"
		cQuery += "           on( NSQ.NSQ_FILIAL     = '" + xFilial("NSQ") + "'"
		cQuery += "               and NSQ.NSQ_COD    = NSU.NSU_CTCONT"
		cQuery += "               and NSQ.D_E_L_E_T_ = ' ')"
		cQuery += " Where NSU_FILIAL = '" + xFilial('NSU') + "' " 
		cQuery += "   And NSU_CFORNE = '" + NU4->NU4_CFORNE + "' "
		cQuery += "   And NSU_LFORNE = '" + NU4->NU4_LFORNE + "' "
		cQuery += "   And NSU_INIVGN <= '" + Dtos(dDatIni) + "' "
		cQuery += "   And (NSU_FIMVGN = ' ' Or NSU_FIMVGN >= '" + Dtos(dDatFim) + "' ) "
		cQuery += "   And Exists (Select 1 "
		cQuery += "                 From " + RetSqlName('NUQ') + " NUQ "
		cQuery += "                Where NUQ_CAJURI = NSU_CAJURI "
		cQuery += "                  And NUQ_CCORRE = NSU_CFORNE "
		cQuery += "                  And NUQ_LCORRE = NSU_LFORNE "
		cQuery += "                  And NUQ_INSTAN = NSU_INSTAN "
		cQuery += "                  And NUQ.D_E_L_E_T_ = ' ' ) "
		cQuery += "   And NSU_CAJURI IN ( Select NU6_CAJURI "
		cQuery += "                         From " + RetSqlName('NU6') + " NU6 "
		cQuery += "                        Where NU6_FILIAL = '" + xFilial('NU6') + "' "
		cQuery += "                          And NU6_CNOTA = '" + NU4->NU4_COD + "' "
		cQuery += "                          And NU6.D_E_L_E_T_ = ' ' ) "
		cQuery += "   And NSU.D_E_L_E_T_ = ' ' "
		cQuery += " Group By"
		cQuery += "   NSQ.NSQ__APROV"
		*/
		
		//Query consultando o desdobramento da nota
		cQuery := " select" + CRLF
		cQuery += "     sum(NU6.NU6_VALOR) as VALOR," + CRLF
		cQuery += "     NSQ.NSQ__APROV" + CRLF
		cQuery += " from" + CRLF
		cQuery += "     " + RetSqlName('NU6') + " NU6" + CRLF
		cQuery += "     inner join " + RetSqlName("NSQ") + " NSQ" + CRLF
		cQuery += "         on( NSQ.NSQ_FILIAL     = '" + xFilial("NSQ") + "'" + CRLF
		cQuery += "             and NSQ.NSQ_COD    = NU6.NU6_CTCONT" + CRLF
		cQuery += "             and NSQ.D_E_L_E_T_ = ' ')" + CRLF
		cQuery += " where" + CRLF
		cQuery += "     NU6.NU6_FILIAL     = '" + xFilial('NU6') + "'" + CRLF
		cQuery += "     and NU6.NU6_CNOTA  = '" + NU4->NU4_COD + "'" + CRLF
		cQuery += "     and NU6.D_E_L_E_T_ = ' '" + CRLF
		cQuery += " group by" + CRLF
		cQuery += "     NSQ.NSQ__APROV" + CRLF
		
		cQuery := ChangeQuery(cQuery)
		
		If Select(cAlias) > 0
			(cAlias)->(DbCloseArea())
		EndIf
		
		dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )
		
		TcSetField(cAlias,'VALOR','N',TamSX3('NSU_VALOR')[1],TamSX3('NSU_VALOR')[2])
		
		While !(cAlias)->(Eof())
			nTotal += (cAlias)->VALOR
			
			If (cAlias)->NSQ__APROV == "2"
				lAprovAut := .F.
			EndIf
			
			(cAlias)->(DbSkip())
		EndDo
		
		(cAlias)->(DbCloseArea())
		
		nMesIni++
		
		If (nMesIni > 12)// .And. (nAnoIni <= nAnoFim)
		
			nMesIni := 1
			nAnoIni++
			
		EndIf
		
		cPerAtu := StrZero(nAnoIni, 4)+StrZero(nMesIni,2)
	
	EndDo
	
EndIf

If (NU4->NU4_VLRHON > 0) .And. (NU4->NU4_VLRHON == nTotal)

	NU4->(RecLock('NU4',.F.))
	NU4->NU4__USUGR := __cUserID
	NU4->(MsUnlock())
	
	If lAprovAut
		U_MJR04APR(NU4->(Recno()))
		
		
		
		//// Flavio - JURI003 -13/08/2013    
		//// Abre a Tela de Lançamento de despesas do GAV quando "Enviar" a NF com aprovação automática.

		U_MGAV003Man("ZAA", , 4)
		
		
	EndIf
	
	lRet := .T.
	
Else

	NU4->(RecLock('NU4',.F.))
	
	NU4->NU4__USUAP := cAprova
	NU4->NU4__USUGR := __cUserID
	
	NU4->(MsUnlock())
	
	U_MJR004AV()
	
EndIf

RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ApagaZAA ³ Autor ³ Alexandre B. Silva    ³ Data ³31/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Apaga as despesas do GAV quando a nota volta para Incompleta±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA132()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ApagaZAA(cLote,nTipo)

Local aArea		:= GetArea()
Local cQuery	:= ''
Local cAlias   	:= GetNextAlias()

If !Empty(cLote)

	//Procura INSS patronal
	//ZAA->(DbSetOrder(3)) ALTERADO PARA VIRADA
	ZAA->(DbOrderNickName("ZAA_03"))

	If ZAA->(dbSeek(xFilial("ZAA")+cLote))

		cQuery := "Select R_E_C_N_O_ NUMREC "
		cQuery += "  From " + RetSqlName('ZAB') + " ZAB "
		cQuery += " Where ZAB_FILIAL = '" + xFilial('ZAB') + "' " 
		cQuery += "   And ZAB_LOTE = '" + ZAA->ZAA_LOTE + "' "
		cQuery += "   And ZAB.D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery(cQuery)
		
		If Select(cAlias) > 0
			(cAlias)->(DbCloseArea())
		EndIf
		
		dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )
		
		TcSetField(cAlias,'NUMREC','N',12,0)
		
		While !(cAlias)->(Eof())
		
			ZAB->(DbGoTo((cAlias)->NUMREC))
			ZAB->(RecLock('ZAB',.F.))
			ZAB->(DbDelete())
			ZAB->(MsUnlock())
		
			(cAlias)->(DbSkip())
			
		EndDo
		
		(cAlias)->(DbCloseArea())
		
		ZAA->(RecLock('ZAA',.F.))
		ZAA->(DbDelete())
		ZAA->(MsUnlock())
		
	EndIf

	//Exclui despesa principal no GAV
	cQuery := "Select R_E_C_N_O_ NUMREC "
	cQuery += "  From " + RetSqlName('ZAB') + " ZAB "
	cQuery += " Where ZAB_FILIAL = '" + xFilial('ZAB') + "' " 
	cQuery += "   And ZAB_LOTE = '" + cLote + "' "
	cQuery += "   And ZAB.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf
	
	dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )
	
	TcSetField(cAlias,'NUMREC','N',12,0)
	
	Begin Transaction

		While !(cAlias)->(Eof())
		
			ZAB->(DbGoTo((cAlias)->NUMREC))
			ZAB->(RecLock('ZAB',.F.))
			ZAB->(DbDelete())
			ZAB->(MsUnlock())
		
			(cAlias)->(DbSkip())
			
		EndDo
		
		//ZAA->(DbSetOrder(1)) ALTERADO PARA VIRADA
		ZAA->(DbOrderNickName("ZAA_01"))
		If ZAA->(DbSeek(xFilial('ZAA')+cLote))
		
			ZAA->(RecLock('ZAA',.F.))
			ZAA->(DbDelete())
			ZAA->(MsUnlock())
			
		EndIf
		
	End Transaction

	(cAlias)->(DbCloseArea())
	
	If nTipo == 1
	
		NU4->(RecLock('NU4',.F.))
		NU4->NU4__LOGAV := ''
		NU4->(MsUnlock())
		
	EndIf
	
EndIf

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AJR132CP ³ Autor ³ Alexandre B. Silva    ³ Data ³02/01/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializador padrao do campo NU4__DTPAG                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ AJR132CP()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function AJR132CP()

Local dRet		:= ctod('')
Local aArea		:= GetArea()
Local cQuery	:= ''
Local cAlias	:= GetNextAlias()

If !Empty(NU4->NU4__LOGAV)

	/*
	cQuery := "Select E2_BAIXA "
	cQuery += "  From " + RetSqlName('SE2') + " SE2 "
	cQuery += " Inner Join " + RetSqlName('FTJ') + " FTJ "
	cQuery += "    On SE2.E2_FILIAL = SubString(FTJ.FTJ_CHAVE,1,2) "
	cQuery += "   And SE2.E2_PREFIXO = SubString(FTJ.FTJ_CHAVE,3,3) "
	cQuery += "   And SE2.E2_NUM = SubString(FTJ.FTJ_CHAVE,6,9) "
	cQuery += "   And SE2.E2_PARCELA = FTJ.FTJ_PARCEL "
	cQuery += "   And SE2.E2_TIPO = SubString(FTJ.FTJ_CHAVE,15,3) "
	cQuery += "   And SE2.E2_FORNECE = SubString(FTJ.FTJ_CHAVE,18,6) "
	cQuery += "   And SE2.E2_LOJA = SubString(FTJ.FTJ_CHAVE,24,2) "
	cQuery += "   And FTJ.FTJ_LOTE = '" + NU4->NU4__LOGAV + "' "
	cQuery += "   And FTJ.D_E_L_E_T_ = ' ' "
	cQuery += " Where SE2.E2_FILIAL = '" + xFilial('SE2') + "' "
	cQuery += "   And SE2.D_E_L_E_T_ = ' ' "
   */
   
	//-- CH 7161 - Alteração na query para trazer a data da baixa apenas pelo lote do GAV, pois JOIN acima com a FTJ nao estava adequado a reestruturação das tabelas.
	cQuery := "SELECT E2_BAIXA "
	cQuery += " FROM " + RetSqlName('SE2') + " SE2 "
	cQuery += " WHERE SE2.E2_FILIAL = '" + xFilial('SE2') + "' "
	cQuery += "   AND SE2.E2_FORNECE = '" + NU4->NU4_CFORNE + "' "
	cQuery += "   AND SE2.E2_LOJA = '" + NU4->NU4_LFORNE + "' "
	cQuery += "   AND SE2.E2_LOTEGAV = '" + NU4->NU4__LOGAV + "' "
	cQuery += "   AND SE2.D_E_L_E_T_ = ' ' "

	//Chamado 7161 - Implementar o relacionamento entre as tabelas
	/*
	cQuery := " select SE2.E2_BAIXA" + CRLF //SE2.E2_LOTEGAV, SE2.E2_VALOR, ZAA.ZAA_VALOR, SE2.E2_PREFIXO, SE2.E2_NUM, SE2.E2_PARCELA, SE2.E2_FORNECE, SE2.E2_LOJA, SE2.E2_TIPO
	cQuery += " from" + CRLF
	cQuery += "    " + RetSqlName('SE2') + " SE2 (nolock)" + CRLF
	cQuery += "    inner join " + RetSqlName('ZAA') + " ZAA (nolock)" + CRLF
	cQuery += "       on(ZAA.ZAA_FILIAL     = '" + xFilial("ZAA") + "'" + CRLF
	cQuery += "          and ZAA.ZAA_SERIE  = SE2.E2_PREFIXO" + CRLF
	cQuery += "          and ZAA.ZAA_NOTA   = SE2.E2_NUM" + CRLF
	cQuery += "          and ZAA.ZAA_PARCEL = SE2.E2_PARCELA" + CRLF
	cQuery += "          and ZAA.ZAA_FORNEC = SE2.E2_FORNECE" + CRLF
	cQuery += "          and ZAA.ZAA_LOJA   = SE2.E2_LOJA" + CRLF
	cQuery += "          and ZAA.ZAA_TIPTIT = SE2.E2_TIPO" + CRLF
	cQuery += "          and ZAA.ZAA_LOTE   = '" + NU4->NU4__LOGAV + "'" + CRLF
	cQuery += "          and ZAA.D_E_L_E_T_ = ' ')" + CRLF
	cQuery += " where" + CRLF
	cQuery += "    SE2.E2_FILIAL      = '" + xFilial('SE2') + "'" + CRLF
	cQuery += "    and SE2.E2_FORNECE = '" + NU4->NU4_CFORNE + "'" + CRLF
	cQuery += "    and SE2.E2_LOJA    = '" + NU4->NU4_LFORNE + "'" + CRLF
	cQuery += "    and SE2.D_E_L_E_T_ = ' '" + CRLF
	*/


	cQuery := ChangeQuery(cQuery)
	
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf

	dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )
	
	TcSetField(cAlias,'E2_BAIXA','D',8,0)
	
	If !(cAlias)->(Eof())
	
		dRet := (cAlias)->E2_BAIXA
		
	EndIf

	(cAlias)->(DbCloseArea())

EndIf

RestArea(aArea)

Return dRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AJR132VP ³ Autor ³ Alexandre B. Silva    ³ Data ³02/01/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao dos periodos da nota fiscal                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ AJR132VP()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function AJR132VP(cPeriodo,nTipo)

Local lRet		:= .T.
Local oModel	:= FWModelActive()
Local oModelNU4	:= oModel:GetModel('NU4DETAIL')
Local cMes		:= Left(cPeriodo,2)
Local cAno		:= Right(cPeriodo,4)
Local cPerRef	:= ''

If Len(AllTrim(cPeriodo)) < 6

	JurMsgErro('O período deve estar no formato MM/AAAA')
	lRet := .F.

ElseIf ( Val(cMes) ) < 1 .Or. ( Val(cMes) > 12 )

	JurMsgErro('O mês deve estar entre 01 e 12')
	lRet := .F.
	
Else

	If nTipo == 1 //Periodo inicial
	
		cPerRef	:= oModelNU4:GetValue('NU4__PFIM')
		
		If !Empty(cPerRef)
		
			If Right(cPerRef,4) == cAno //Mesmo ano
			
				If Val(Left(cPerRef,2)) < Val(cMes) //Mes nao pode ser inferior
				
					JurMsgErro('O mês inicial não pode ser maior que o mês final')
					lRet := .F.
				
				EndIf
				
			Else //Anos diferentes
			
				If Val(Right(cPerRef,4)) < Val(cAno) //Ano nao pode ser inferior
				
					JurMsgErro('O ano inicial não pode ser maior que o ano final')
					lRet := .F.
				
				EndIf
		
			EndIf
		
		EndIf
	
	Else //Periodo final
	
		cPerRef	:= oModelNU4:GetValue('NU4__PINI')

		If !Empty(cPerRef)
		
			If Right(cPerRef,4) == cAno //Mesmo ano
			
				If Val(Left(cPerRef,2)) > Val(cMes) //Mes nao pode ser inferior
				
					JurMsgErro('O mês final não pode ser menor que o mês inicial')
					lRet := .F.
				
				EndIf
				
			Else //Anos diferentes
			
				If Val(Right(cPerRef,4)) > Val(cAno) //Ano nao pode ser inferior
				
					JurMsgErro('O ano final não pode ser menor que o ano inicial')
					lRet := .F.
				
				EndIf
		
			EndIf
		
		EndIf
	
	EndIf

EndIf

Return lRet

//----------------------------------------------------------------------------
/*/{Protheus.doc} PE132NotaGAV
Verifica a Nota de Correspondente no GAV

@author
@since 19/02/2013
@version 1.0
/*/
//----------------------------------------------------------------------------
User Function PE132NotaGAV( cNota, cParc, cCcorresp, cLcorresp )

Local lRet			:= .T.
Local aArea			:= GetArea()

Local cQuery		:= ""
Local cAlias		:= GetNextAlias()


//Pesquiso despesas no GAV da nota que esta sendo excluida, para verificar se ja foi aprovada
cQuery := " select count(*) as TOTAL "
cQuery += " from " + RetSqlName('ZAA') + " ZAA "
cQuery += " where ZAA.ZAA_FILIAL = '" + xFilial('ZAA') + "' "

//cQuery += "   And ZAA_LOTE = '" + cLote + "' "

//-- Alterada a regra de verificação das notas no SIGAGAV para evitar o pagamento de Notas em duplicidade. Por exemplo, 
//--notas que nao foram originadas no SIGAJURI.
cQuery += "   and ZAA.ZAA_NOTA   = '" + cNota + "' "
cQuery += "   and ZAA.ZAA_PARCEL = '" + cParc + "' "
cQuery += "   and ZAA.ZAA_FORNEC = '" + cCcorresp + "' "
cQuery += "   and ZAA.ZAA_LOJA   = '" + cLcorresp + "' "

cQuery += "   and exists ( select 1 "
cQuery += "                from " + RetSqlName('ZAB') + " ZAB "
cQuery += "                where ZAB.ZAB_FILIAL = ZAA.ZAA_FILIAL "
cQuery += "                  and ZAB.ZAB_LOTE   = ZAA.ZAA_LOTE "
cQuery += "                  and ZAB.ZAB_LIBERA = '1' "
//cQuery += "                  and ZAB_LOGAPR != ' ' "
cQuery += "                  and ZAB.D_E_L_E_T_ = ' ' ) "
cQuery += "   And ZAA.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select(cAlias) > 0
	(cAlias)->(DbCloseArea())
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )

TcSetField(cAlias,'TOTAL','N',12,0)

If (cAlias)->TOTAL > 0

	lRet := .F.

EndIf

(cAlias)->(DbCloseArea())

RestArea(aArea)

Return lRet                                                                  

//----------------------------------------------------------------------------
/*/{Protheus.doc} GRVLINHAS
Grava as linhas dos grids

@author
@since 28/06/2013
@version 1.0
/*/
//----------------------------------------------------------------------------

User Function  GRVLINHAS(oModel)
Local oModelNU4A
Public aSaveLinespj :={} 
Public nSaveLine

oModel		:= FWModelActive()
oModelNU4A 	:= oModel:GetModel('NU4DETAIL')
nSaveLine	:= oModelNU4A:nLine
aSaveLines	:= FWSaveRows()

Return .t.
