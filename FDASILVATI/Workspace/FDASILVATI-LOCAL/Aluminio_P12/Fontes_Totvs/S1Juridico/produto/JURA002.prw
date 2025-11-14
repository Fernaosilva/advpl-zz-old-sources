#INCLUDE "JURA002.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA002
Correção Monetária

@param aCodigos    Array de códigos dos processos a filtrar os registros
para correção
@param aTabelas    Array de tabelas para filtrar os valores atualizáveis
@param lMsg    	   Indica se mostrará mensagens, utilizar como .T. quando
a rotina partir de um botão na browse; e como .F. quando
for executada internamente
@param cDataCorte  Data de corte
@param aCamposV    Array de campos para se verificar a correção. Utilizado
na exportação personalizada, para corrigir apenas os campos
selecionados para tal

@author Juliana Iwayama Velho
@since 26/01/10
@version 1.0

FN_Equacao 			 - JA002Equac
FN_FORMULA 			 - JA002Frmla
FN_QTDEMESES 		 - DateDiffMonth
FN_SE_TEXTO 		 - JA002Decod
FN_SE_VALOR 		 - JA002Decod
FN_SUBROTINA 		 - JA002SubRN
FN_VALORINDICE 		 - JA002VInd
FN_VALORJUROSMES 	 - JA002JMes
FN_VALORFORMULA 	 - JA002Valor
FN_VER_QTDEMESES     - JA002QtMes
FN_VER_SETEXTO 		 - JA002TxVlr
FN_VER_SEVALOR 		 - JA002TxVlr
FN_VER_SEVALORINDICE - JA002VVInd

/*/
//-------------------------------------------------------------------
Function JURA002(aCodigos,aTabelas,lMsg,cDataCorte,aCamposV)
Local aAtualizar := JA002NW8(aTabelas,aCamposV)
Local aCampoCorr := {}
Local aArea      := GetArea()
Local cQuery     := ""
Local cCodigo    := ""
Local cSQL       := ""
Local cFormaCor  := ""
Local cAlias     := GetNextAlias()
Local lRet       := .T.
Local lExecuta   := .T.
Local lErroInd   := .F.
Local cDataJuros := ''
Local nValor     := 0
Local nX, nY
Local lMulta     := .F.  
Local lDtMulta   := .F. 
Local cPerMulta  := '0'
Local cDtMulta   := ''
Local cPath      := "C:\LogCorrecVal_"+DTOS(dDataBase())+".txt"

Static cMulAtu   := ''
Static cCod      := ''  
Static cTabela   := ''

Default lMsg      := .F.
Default aCamposV  := {}
Default aTabelas  := {}
Default cDataCorte:= DTOS(DATE())

Private cErro      := ""
Private oFile      := BufferedWriter():New(cPath)

If lMsg
	If !MsgYesNo(STR0005)
		lExecuta := .F.
	EndIf
EndIf

If lExecuta
	
	If !Empty ( aAtualizar )
		
		If !Empty ( aCodigos )
			
			For nX:= 1 to Len(aCodigos)
				
				For nY := 1 to Len (aAtualizar)
					If IsInCallStack("ProcCMonet")
						IncProc()
					EndIf
					
					aCampoCorr := JURSX9(aAtualizar[nY][1], 'NW7')
					lMulta   := .F.
					lDtMulta := .F.
					
					If !Empty( aCampoCorr )
						
						cQuery := "SELECT "+PrefixoCpo(aAtualizar[nY][1])+"_COD CODIGO, "+AllTrim(aAtualizar[nY][9])+" CORRECAO, "+CRLF
						cQuery += aAtualizar[nY][2]+" CAMPOVLR, "+aAtualizar[nY][3]+" CAMPODT "   
						
						if !Empty(aAtualizar[nY][8])
						  cQuery += ", "+aAtualizar[nY][8]+" CAMPOMULTA	"	
						  lMulta := .T.				
						Endif
						
						if !Empty(aAtualizar[nY][10])
						  cQuery += ", "+aAtualizar[nY][10]+" DATA_MULTA "	
						  lDtMulta := .T.				
						Endif						
						If PrefixoCpo(aAtualizar[nY][1]) == 'NT2'
							cQuery += ", "+PrefixoCpo(aAtualizar[nY][1])+"_MOVFIN MOV " 
						EndIf
						If aAtualizar[nY][5] == '4'
              				cQuery += ", "+aAtualizar[nY][6]+" CAMPOJUROS" 
						EndIf
						cQuery += "  FROM "+RetSqlName(aAtualizar[nY][1])+ " "+aAtualizar[nY][1] + CRLF
						cQuery += " WHERE "+PrefixoCpo(aAtualizar[nY][1])+"_FILIAL = '"+xFilial(aAtualizar[nY][1])+"'" + CRLF
						cQuery += "   AND "+PrefixoCpo(aAtualizar[nY][1])+".D_E_L_E_T_ = ' ' AND "
						
						If PrefixoCpo(aAtualizar[nY][1]) == 'NSZ'
							cCodigo := " NSZ_COD = '"+aCodigos[nX]+"'
						Else
							cCodigo := +PrefixoCpo(aAtualizar[nY][1])+"_CAJURI = '"+aCodigos[nX]+"'
						EndIf
						
						cQuery += cCodigo
						
						cQuery := ChangeQuery(cQuery)
						
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
						
						NSZ->(DbSeek(xFilial("NSZ")+aCodigos[nX]))
						If !Empty(NSZ->NSZ_CFCORR)
							While !(cAlias)->( EOF() )
		  						cCod := (cAlias)->CODIGO  
		  						cTabela := PrefixoCpo(aAtualizar[nY][1])
		  						
								If PrefixoCpo(aAtualizar[nY][1]) == 'NT2'
									cDataCorte := JA002DtCorte((cAlias)->CODIGO)
								Endif	 
								
								Do Case
									Case aAtualizar[nY][5] == '1'
										cDataJuros := DTOS(Posicione('NUQ', 2 , xFilial('NUQ') + aCodigos[nX] + '1', 'NUQ_DTDIST'))
									Case aAtualizar[nY][5] == '2'
										cDataJuros := DTOS(Posicione('NSZ', 1 , xFilial('NSZ') + aCodigos[nX] , 'NSZ_DTENTR'))
									Case aAtualizar[nY][5] == '3'
										cDataJuros := (cAlias)->CAMPODT
									Case aAtualizar[nY][5] == '4' 
										cDataJuros := (cAlias)->CAMPOJUROS								
									/*
									  If aAtualizar[nY][1] == 'NSY' 								
										  cDataJuros := DTOS(Posicione(aAtualizar[nY][1], 3 , xFilial(aAtualizar[nY][1]) + (cAlias)->CODIGO + aCodigos[nX], aAtualizar[nY][6]))
										Elseif aAtualizar[nY][1] == 'NT2'	
										  cDataJuros := DTOS(Posicione(aAtualizar[nY][1], 5 , xFilial(aAtualizar[nY][1]) + (cAlias)->CODIGO + aCodigos[nX], aAtualizar[nY][6]))
										Else
										  cDataJuros := DTOS(Posicione(aAtualizar[nY][1], 1 , xFilial(aAtualizar[nY][1]) + aCodigos[nX] , aAtualizar[nY][6]))								    
										Endif  
									*/	
								EndCase
								
								If Empty(cDataJuros)
									cDataJuros := (cAlias)->CAMPODT
								EndIf
								
								cFormaCor := (cAlias)->CORRECAO
								
								//Se o cadastro não tiver forma de correção, utilizar o do processo
								If Empty( cFormaCor ) .And. !PrefixoCpo(aAtualizar[nY][1]) == 'NSZ'     
									cFormaCor := Posicione('NSZ', 1 , xFilial('NSZ') + aCodigos[nX] , 'NSZ_CFCORR')
									If PrefixoCpo(aAtualizar[nY][1]) == 'NT2' .And. (cAlias)->MOV == '2'
										cFormaCor := ''
									EndIf
								EndIf
								
								If !Empty( cFormaCor ) .And. !Empty( (cAlias)->CAMPOVLR ) .And. !Empty( (cAlias)->CAMPODT )
									
									If !ValType(cDataCorte) == 'C'
										cDataCorte := DTOS(cDataCorte)
									EndIf
									        
									if lMulta
									  cPerMulta := (cAlias)->CAMPOMULTA
									Endif  
									
									if lDtMulta
									  cDtMulta := (cAlias)->DATA_MULTA
									Endif  
									
									if !Empty(aAtualizar[nY][11])
	  								cMulAtu	:= aAtualizar[nY][11]
	  							Endif	
									
									nValor := JA002Valor( cFormaCor, (cAlias)->CAMPOVLR, (cAlias)->CAMPODT, cDataCorte, cDataJuros, cPerMulta, cDtMulta)
									
									If nValor <= 0
										If nValor == -1
											lErroInd := .T.
										EndIf
										nValor := (cAlias)->CAMPOVLR
									EndIf
									
								Else
									nValor := (cAlias)->CAMPOVLR
								EndIf
								
								If nValor > 0
									cSQL := "UPDATE " + RetSqlName(aAtualizar[nY][1])+CRLF+;
									" SET " + aAtualizar[nY][4]+" = "+AllTrim(Str(nValor))+CRLF+;
									", "+ aAtualizar[nY][7]+" = '"+DTOS(DATE())+"'"+CRLF+;
									" WHERE " + cCodigo
									
									If At('CAJURI',	cCodigo) > 0
										cSQL += " AND "+PrefixoCpo(aAtualizar[nY][1])+"_COD ='"+(cAlias)->CODIGO+"'
									EndIf
									
									If tcSQLExec(cSQL) == 0
										nValor := 0
									Else
										lRet := .F.
										JurMsgErro(STR0007)
										Exit
									End
									If lErroInd
										lRet := .F.
										Exit
									EndIf
								EndIf
								
								(cAlias)->( dbSkip() )
								
							End
						Else
							cErro := "Erro: O processo com código " + NSZ->NSZ_COD +" não foi processado pois não possui uma Fórmula de Correção"
							oFile:Write(cErro+CRLF)
						EndIf
						
						If Empty(NSZ->NSZ_DTCAUS) .And. !Empty(NSZ->NSZ_VLCAUS)
							cErro := "Erro: O processo com código " + NSZ->NSZ_COD +" não foi processado pois o campo Data Vlr Cau não foi preenchido."
					        oFile:Write(cErro+CRLF)
						EndIf  
							    						
						(cAlias)->( dbcloseArea() )
					EndIf
				Next
			Next
		Else
			lRet := .F.
			JurMsgErro(STR0001)//É necessário filtrar o registro a ser corrigido
		EndIf
		
	ElseIf lMsg
		lRet := .F.
		JurMsgErro(STR0003)//Não há valores atualizáveis configurados, verificar
	EndIf
	
	If lRet .And. lMsg .And. Empty(cErro)
		JurMsgErro(STR0002)//Correção de valores realizada com       sucesso
	ElseIf !Empty(cErro)
		Help(2,"ATUVAL",STR0008,STR0009 + cPath + STR0010)
	EndIf
EndIf

oFile:Close()

RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA002NW8
Monta o array com os campos de valores atualizáveis

@param aTabelas    Array de tabelas para filtrar os valores atualizáveis
@param aCamposV    Array de campos para filtrar os valores atualizáveis

@return aCampos    Array de campos de valores

@author Juliana Iwayama Velho
@since 26/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002NW8(aTabelas,aCamposV)
Local cQuery  := ""
Local cAlias  := GetNextAlias()
Local cFiltro := 'T'
Local aArea   := GetArea()
Local aCampos := {}
Local nAte    := 0
Local nI

Default aCamposV := {}

If !Empty(aTabelas)
	nAte    := Len(aTabelas)
ElseIf !Empty(aCamposV)
	nAte    := Len(aCamposV)
	cFiltro := 'C'
EndIf

For nI:= 1 to nAte
	
	cQuery := "SELECT NW8_CTABEL TABELA ,NW8_CCAMPO CAMPO, NW8_CDATA CDATA, NW8_CCMPAT CAMPOAT, "+ CRLF
	cQuery += "  NW8_DJUROS TIPOJUROS, NW8_CDATAJ DTJUROS,NW8_CDATAU DTULTIMA, NW8_CMULTA PERMULTA, "+ CRLF
	cQuery += "  NW8_CFORMA FORMA, NW8_CDTMUL DATA_MULTA, NW8_MULATU MULTAATU  FROM "+RetSqlName("NW8")+" NW8 "+ CRLF
	cQuery += " WHERE NW8_FILIAL = '"+xFilial("NW8")+"' AND NW8.D_E_L_E_T_ = ' ' "
	
	If cFiltro == 'T'
	   cQuery += " AND NW8_CTABEL ='"+aTabelas[nI]+"'"
	ElseIf cFiltro == 'C'
	      cQuery += " AND NW8_CCAMPO ='"+aCamposV[nI]+"'"
		
	EndIf
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	(cAlias)->( dbGoTop() )
	
	While !(cAlias)->( EOF() )
		
		aAdd(aCampos,{ (cAlias)->TABELA, AllTrim( (cAlias)->CAMPO ), AllTrim( (cAlias)->CDATA ),;
		(cAlias)->CAMPOAT, (cAlias)->TIPOJUROS, (cAlias)->DTJUROS, (cAlias)->DTULTIMA, (cAlias)->PERMULTA,;
		(cAlias)->FORMA, (cAlias)->DATA_MULTA, (cAlias)->MULTAATU })
		
		(cAlias)->( dbSkip() )
		
	End
	
	(cAlias)->( dbcloseArea() )
	
Next
  

RestArea(aArea)

Return aCampos

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VInd
Retorna o valor do índice a partir de período e código. Verifica até
2 meses anteriores no cadastro, caso contrário, alertar o usuário
para verificar cadastro

@param cIndice  	Código do índice
@param cDt    		Data

@return nValorInd   Valor do índice

@author Juliana Iwayama Velho
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002VInd(cIndice,cDt)
Local cQuery    := ""
Local cAlias    := GetNextAlias()
Local cDescInd  := ''
Local aArea     := GetArea()
Local aAreaNW6  := NW6->( GetArea() )
Local nAno      := Year(STOD(cDt))
Local nMes      := Month(STOD(cDt))
Local cData     := StrZero(nAno,4) + StrZero(nMes,2) +'01'
Local cNvData   := cData
Local nI        := 1
Local nJ        := 0
Local fValorInd := DEC_CREATE("0",12,11)
Local lAchou    := .F.               

While nI <= 3
	
	cQuery := "SELECT NW6_PVALOR VALOR FROM "+RetSqlName("NW6")+" NW6 "+ CRLF
	cQuery += " WHERE NW6_FILIAL = '"+xFilial("NW6")+"' AND NW6.D_E_L_E_T_ = ' '"+ CRLF
	cQuery += "   AND NW6_CINDIC ='"+cIndice+"' AND NW6_DTINDI ='"+cNvData+"'"
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	(cAlias)->( dbGoTop() )
	
	If (cAlias)->( EOF() )
		nJ++
		If nI < 3    		
			cNvData  :=	 JurCalcRef( AllTrim( StrZero(nAno,4) )+ AllTrim( StrZero(nMes,2) ), nJ, 2 ) +'01'
		EndIf
	Else
	  //nValorInd := (cAlias)->VALOR
		fValorInd := DEC_CREATE((StrTran(((cAlias)->VALOR), ',', '.')),12,11)
		lAchou   := .T.                                
		(cAlias)->( dbcloseArea() )
		Exit
	EndIf
	
	(cAlias)->( dbcloseArea() )
	nI++
	
End

If !lAchou
	fValorInd := DEC_CREATE("0",12,11)
	cDescInd  := Posicione('NW5', 1 , xFilial('NW5') + cIndice , 'NW5_DESC')
	JurMsgErro(STR0006+cDescInd)
EndIf

RestArea(aAreaNW6)
RestArea(aArea)

Return fValorInd
                   
//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VIndPlus
Retorna o valor do índice a partir de período e código. Verifica até
2 meses anteriores no cadastro, caso contrário, alertar o usuário
para verificar cadastro

@param cIndice  	Código do índice
@param cDt    		Data         
@param cSubMes    Quantidade de meses a adicionar ou subtrair de determinada data
@return nValorInd   Valor do índice
@author Clóvis Eduardo Teixeira
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002VPInd(cIndice,cDt,cSubMes)
Local cQuery    := ""
Local cAlias    := GetNextAlias()
Local cDescInd  := ''
Local aArea     := GetArea()
Local aAreaNW6  := NW6->( GetArea() )
Local nI        := 1
Local nJ        := 0
Local fValorInd := DEC_CREATE("0",12,11)
Local lAchou    := .F.               
Local nAno, nMes, cData, cNvData
                         
  cDt     := JurDtAdd(cDt, 'M', Val(cSubMes)) 
	nAno    := Year(STOD(cDt))
	nMes    := Month(STOD(cDt))
	cData   := StrZero(nAno,4) + StrZero(nMes,2) +'01'
	cNvData := cData

	While nI <= 3
		
		cQuery := "SELECT NW6_PVALOR VALOR FROM "+RetSqlName("NW6")+" NW6 "+ CRLF
		cQuery += " WHERE NW6_FILIAL = '"+xFilial("NW6")+"' AND NW6.D_E_L_E_T_ = ' '"+ CRLF
		cQuery += "   AND NW6_CINDIC ='"+cIndice+"' AND NW6_DTINDI ='"+cNvData+"'"
		
		cQuery := ChangeQuery(cQuery)		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)	
		(cAlias)->( dbGoTop() )
		
		If (cAlias)->( EOF() )
			nJ++
			If nI < 3    		
				cNvData  :=	 JurCalcRef( AllTrim( StrZero(nAno,4) )+ AllTrim( StrZero(nMes,2) ), nJ, 2 ) +'01'
			EndIf
		Else
			fValorInd := DEC_CREATE((StrTran(((cAlias)->VALOR), ',', '.')),12,11)
			lAchou   := .T.                                
			(cAlias)->( dbcloseArea() )
			Exit
		EndIf
		
		(cAlias)->( dbcloseArea() )
		nI++		
	End

	If !lAchou
		fValorInd := DEC_CREATE("0",12,11)
		cDescInd  := Posicione('NW5', 1 , xFilial('NW5') + cIndice , 'NW5_DESC')
		JurMsgErro(STR0006+cDescInd)
	EndIf
	
RestArea(aAreaNW6)
RestArea(aArea)

Return fValorInd
//-------------------------------------------------------------------
/*/{Protheus.doc} JA002Valor
Calcula o valor atualizado

@param cFCorrecao  	Código da forma de correção 
@param nValor    	Valor a ser corrigido
@param cDataIn    	Data inicial de atualização
@param cDataCorte   Data limite de atualização
@param cDataCorte   Data de juros da atualização

@return nValorAt    Valor atualizado

@author Juliana Iwayama Velho
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA002Valor(cFCorrecao,nValor,cDataIn,cDataCorte,cDataJuros,nVlrMulta, cDtMulta)
Local aArea     := GetArea()
Local cFormula  := ''
Local cFormPart := ''
Local cValorTemp:= ''
Local nValorAt  := nValor
Local nTam      := 0
Local nValorTemp:= 0
Local nPosLeit  := 1
Local nPosIni   := nPosLeit
Local nPosFim   := 0
Local nParent   := 0            

if nVlrMulta <> '0'
  nVlrMulta := AllTrim(nVlrMulta)
Endif             

cFormula := JA002SubRN( JA002NW7(cFCorrecao) )
cFormula := StrTran(cFormula,' ','')
cFormula := StrTran(cFormula,Chr(13)+Chr(10),'')
cFormula := StrTran(cFormula,'#VALOR'  ,AllTrim(Str(nValor)))
cFormula := StrTran(cFormula,'#DTINI'  ,Chr(39)+cDataIn+Chr(39))
cFormula := StrTran(cFormula,'#DTFIM'  ,Chr(39)+cDataCorte+Chr(39))
cFormula := StrTran(cFormula,'#DTJUROS',Chr(39)+cDataJuros+Chr(39))
cFormula := StrTran(cFormula,'#DTATUAL',Chr(39)+DTOS(DATE())+Chr(39))
cFormula := StrTran(cFormula,Chr(39)+Chr(39),Chr(39))  
cFormula := StrTran(cFormula,'#VLRMULTA',Chr(39)+nVlrMulta+Chr(39))
if !Empty(cDtMulta)
	cFormula := StrTran(cFormula,'#DTMULTA',Chr(39)+cDtMulta+Chr(39))
Endif

nTam := Len(cFormula)

While nPosLeit <= nTam

	If (SUBSTR(cFormula,nPosLeit,12)) = 'FN_QTDEMESES'
		nPosIni  := nPosLeit
		nPosLeit := nPosLeit +13
		
		While (nPosLeit <= nTam) .And. ((SUBSTR(cFormula,nPosLeit,1)) <> ')')
			nPosLeit++
		End
		
		nPosFim  := nPosLeit - nPosIni + 1
		cFormPart:= SUBSTR(cFormula,nPosIni,nPosFim)
		
		nValorTemp := Val(JA002QtMes(cFormPart))
		cFormula   := StrTran(cFormula, cFormPart, AllTrim( Str(nValorTemp) ) )
		
		nTam     := Len(cFormula)
		cFormPart:= ''
		nPosLeit := -1
		nPosIni  := nPosLeit
		
	ElseIf (SUBSTR(cFormula,nPosLeit,11)) = 'FN_QTDEDIAS'
		nPosIni  := nPosLeit
		nPosLeit := nPosLeit +12
		
		While (nPosLeit <= nTam) .And. ((SUBSTR(cFormula,nPosLeit,1)) <> ')')
			nPosLeit++
		End
		
		nPosFim   := nPosLeit - nPosIni + 1
		cFormPart := SUBSTR(cFormula,nPosIni,nPosFim)
		
		nValorTemp:= Val(JA002QtDia(cFormPart))
		
		cFormula  := StrTran(cFormula, cFormPart, AllTrim( Str(nValorTemp) ) )
		
		nTam     := Len(cFormula)
		cFormPart:= ''
		nPosLeit := -1
		nPosIni  := nPosLeit
		
	ElseIf (SUBSTR(cFormula,nPosLeit,14)) = 'FN_VALORINDICE'
		nPosIni  := nPosLeit
		nPosLeit := nPosLeit +15
		
		While (nPosLeit <= nTam) .And. ((SUBSTR(cFormula,nPosLeit,1)) <> ')')
			nPosLeit++
		End
		
		nPosFim  := nPosLeit - nPosIni + 1
		cFormPart:= SUBSTR(cFormula,nPosIni,nPosFim)
		
		nValorTemp:= Val(JA002VVInd(cFormPart))
		
		If nValorTemp == 0
			nValorAt := -1
			Exit
		EndIf
		
		cFormula  := StrTran(cFormula, cFormPart, AllTrim( Str(nValorTemp) ) )
		
		nTam     := Len(cFormula)
		cFormPart:= ''
		nPosLeit := -1
		nPosIni  := nPosLeit    			
		                       
	ElseIf (SUBSTR(cFormula,nPosLeit,13)) = 'FN_INDICEPLUS'
		nPosIni  := nPosLeit
		nPosLeit := nPosLeit +14
		
		While (nPosLeit <= nTam) .And. ((SUBSTR(cFormula,nPosLeit,1)) <> ')')
			nPosLeit++
		End
		
		nPosFim  := nPosLeit - nPosIni + 1
		cFormPart:= SUBSTR(cFormula,nPosIni,nPosFim)
		
		nValorTemp:= Val(JA002VVPInd(cFormPart))
		
		If nValorTemp == 0
			nValorAt := -1
			Exit
		EndIf
		
		cFormula  := StrTran(cFormula, cFormPart, AllTrim( Str(nValorTemp) ) )
		
		nTam     := Len(cFormula)
		cFormPart:= ''
		nPosLeit := -1
		nPosIni  := nPosLeit  		
				
	ElseIf (SUBSTR(cFormula,nPosLeit,11)) = 'FN_SE_VALOR' .Or. (SUBSTR(cFormula,nPosLeit,15)) = 'FN_SE_TEXTO'
		cFuncao  :=SUBSTR(cFormula,nPosLeit,11)
		nParent  := 0
		nPosIni  := nPosLeit
		nPosLeit := nPosLeit + 11
		cFormPart:= ''
		
		While (nPosLeit <= nTam)
			If ((SUBSTR(cFormula,nPosLeit,1)) = '(')
				nParent++
				cFormPart := cFormPart+'+'+Alltrim( Str(nParent) )
			ElseIf ((SUBSTR(cFormula,nPosLeit,1)) = ')')
				nParent--
				cFormPart := cFormPart+'-'+Alltrim( Str(nParent) )
			EndIf
			
			IF nParent == 0
				nPosFim   := nPosLeit - nPosIni - 12
				cFormPart := (SUBSTR(cFormula,nPosIni+12,nPosFim))
				
				cValorTemp:= JA002Decod(cFormPart,cFuncao+'(')
				
				If Empty( cValorTemp)
					cValorTemp := 0
				EndIf
				
				If !ValType(cValorTemp) == 'C'
					cFormula  := StrTran(cFormula, ''+cFuncao+'('+cFormPart+')', AllTrim( Str( cValorTemp ) ) )
				Else
					cFormula  := StrTran(cFormula, ''+cFuncao+'('+cFormPart+')', cValorTemp )
				EndIf
				
				nTam     := Len(cFormula)
				cFormPart:= ''
				nPosLeit := -1
				nPosIni  := nPosLeit
				Exit
			EndIf
			nPosLeit++
		End
	ElseIf (SUBSTR(cFormula,nPosLeit,10)) = 'FN_MESAMES'
		nPosIni  := nPosLeit
		nPosLeit := nPosLeit + 11
		
		While (nPosLeit <= nTam) .And. ((SUBSTR(cFormula,nPosLeit,1)) <> ')')
			nPosLeit++
		End
		
		nPosFim  := nPosLeit - nPosIni + 1
		cFormPart:= SUBSTR(cFormula,nPosIni,nPosFim)
		
		nValorTemp:= Val(JA002VTmes(cFormPart))
		
		cFormula  := StrTran(cFormula, cFormPart, AllTrim( Str(nValorTemp) ) )
		
		nTam     := Len(cFormula)
		cFormPart:= ''
		nPosLeit := -1
		nPosIni  := nPosLeit
	ElseIf (SUBSTR(cFormula,nPosLeit,9)) = 'FN_PROV26' .Or. (SUBSTR(cFormula,nPosLeit,9)) = 'FN_JMISTO'
		cFuncao  := SUBSTR(cFormula,nPosLeit,9)
		nPosIni  := nPosLeit
		nPosLeit := nPosLeit + 10
		
		While (nPosLeit <= nTam) .And. ((SUBSTR(cFormula,nPosLeit,1)) <> ')')
			nPosLeit++
		End
		
		nPosFim  := nPosLeit - nPosIni + 1
		cFormPart:= SUBSTR(cFormula,nPosIni,nPosFim)
		
		If cFuncao = 'FN_PROV26'
			nValorTemp:= Val(JA002VPR26(cFormPart))
		ElseIf cFuncao = 'FN_JMISTO'
			nValorTemp:= Val(JA002VJMTO(cFormPart))
		EndIf
		
		cFormula  := StrTran(cFormula, cFormPart, AllTrim( Str(nValorTemp) ) )
		
		nTam     := Len(cFormula)
		cFormPart:= ''
		nPosLeit := -1
		nPosIni  := nPosLeit	
		                    
	ElseIf (SUBSTR(cFormula,nPosLeit,11)) = 'FN_COMPOSTO'
		nPosIni  := nPosLeit
		nPosLeit := nPosLeit + 11
		
		While (nPosLeit <= nTam) .And. ((SUBSTR(cFormula,nPosLeit,1)) <> ')')
			nPosLeit++
		End
		
		nPosFim  := nPosLeit - nPosIni + 1
		cFormPart:= SUBSTR(cFormula,nPosIni,nPosFim)
		
		nValorTemp:= Val(JA002VPRCOM(cFormPart))
		
		cFormula  := StrTran(cFormula, cFormPart, AllTrim( Str(nValorTemp) ) )
		
		nTam     := Len(cFormula)
		cFormPart:= ''
		nPosLeit := -1
		nPosIni  := nPosLeit		                                           			   
		
	ElseIf (SUBSTR(cFormula,nPosLeit,11)) = 'FN_VALORPRO' .Or. (SUBSTR(cFormula,nPosLeit,11)) = 'FN_VALORIND';
    .Or. (SUBSTR(cFormula,nPosLeit,11)) = 'FN_VALORCGS'	.Or. (SUBSTR(cFormula,nPosLeit,11)) = 'FN_VALORPTJ'; 
    .Or. (SUBSTR(cFormula,nPosLeit,11)) = 'FN_VALORASP'
    cFuncao  := SUBSTR(cFormula,nPosLeit,11)   
		nPosIni  := nPosLeit
		nPosLeit := nPosLeit + 11
		
		While (nPosLeit <= nTam) .And. ((SUBSTR(cFormula,nPosLeit,1)) <> ')')
			nPosLeit++
		End
		
		nPosFim  := nPosLeit - nPosIni + 1
		cFormPart:= SUBSTR(cFormula,nPosIni,nPosFim)    
		
		If cFuncao == 'FN_VALORPRO'
			nValorTemp:= Val(JA002VPROR(cFormPart))
		ElseIf cFuncao == 'FN_VALORIND'
			nValorTemp:= Val(JA002VIndT(cFormPart))    
		Elseif cFuncao == 'FN_VALORCGS'
			nValorTemp:= Val(JA002VCGSel(cFormPart))
		Elseif cFuncao == 'FN_VALORPTJ'
			nValorTemp:= Val(JA002VTJPro(cFormPart)) 
		Elseif cFuncao == 'FN_VALORASP'
			nValorTemp:= Val(JA002VAutSP(cFormPart))						
		EndIf	
		
		cFormula  := StrTran(cFormula, cFormPart, AllTrim( Str(nValorTemp) ) )
		
		nTam     := Len(cFormula)
		cFormPart:= ''
		nPosLeit := -1
		nPosIni  := nPosLeit								
		                           
	ElseIf (SUBSTR(cFormula,nPosLeit,10)) = 'FN_VALORAF'
		nPosIni  := nPosLeit
		nPosLeit := nPosLeit + 10
		
		While (nPosLeit <= nTam) .And. ((SUBSTR(cFormula,nPosLeit,1)) <> ')')
			nPosLeit++
		End
		
		nPosFim  := nPosLeit - nPosIni + 1
		cFormPart:= SUBSTR(cFormula,nPosIni,nPosFim)
		
		nValorTemp:= Val(JA002VPRAF(cFormPart))
		
		cFormula  := StrTran(cFormula, cFormPart, AllTrim( Str(nValorTemp) ) )
		
		nTam     := Len(cFormula)
		cFormPart:= ''
		nPosLeit := -1
		nPosIni  := nPosLeit		
		
	ElseIf (SUBSTR(cFormula,nPosLeit,1)) = '('
		nPosIni := nPosLeit
	ElseIf (SUBSTR(cFormula,nPosLeit,1)) = ')'
		nPosFim := nPosLeit
	EndIf
	
	nPosLeit++
	
End

If nValorAt <> -1
	cFormula := StrTran(cFormula,chr(39),'')
	nValorAt := JA002Frmla(cFormula)
ElseIf nValorAt == -1   //ch:5427
	nValorAt :=	0	
EndIf

RestArea(aArea)

Return nValorAt

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002NW7
Retorna a fórmula da forma de correção

@param cCodigo  	Código da forma de correção
@return cFormula    Fórmula

@author Juliana Iwayama Velho
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002NW7(cCodigo)
//Local cQuery   := ""
//Local cAlias   := GetNextAlias()
Local aArea    := GetArea()
Local aAreaNW7 := NW7->( GetArea() )
Local cFormula := ''

NW7->(DBSetOrder(1))
If NW7->(DBSeek(xFILIAL('NW7') + cCodigo))
	cFormula := AllTrim( NW7->NW7_FORMUL )
EndIf

/*
//cQuery := "SELECT CONVERT(VARCHAR(4000),CONVERT(VARBINARY(4000),NW7_FORMUL)) FORMULA"+ CRLF
cQuery := "SELECT NW7_FORMUL FORMULA"+ CRLF
cQuery += "  FROM "+RetSqlName("NW7")+" NW7 "+ CRLF
cQuery += " WHERE NW7_FILIAL = '"+xFilial("NW7")+"' AND NW7.D_E_L_E_T_ = ' '"+ CRLF
cQuery += "   AND NW7_COD ='"+cCodigo+"'"

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbGoTop() )

If !(cAlias)->( EOF() )
cFormula := AllTrim( (cAlias)->FORMULA )
EndIf

(cAlias)->( dbcloseArea() )*/

RestArea(aAreaNW7)
RestArea(aArea)

Return cFormula

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002SubRN
Substitui as fórmulas de outras formas de correção na fórmula

@param cFormula    Fórmula
@return cCompleta  Fórmula completa

@author Juliana Iwayama Velho
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002SubRN(cFormula)
Local aArea     := GetArea()
Local cCompleta := ''
Local cParam1   := ''
Local cParam2   := ''
Local nPosIni   := 0
Local nPosFim   := 0

While At('{', cFormula) > 0
	nPosIni  := At('{', cFormula)
	nPosFim  := At('}', cFormula)
	cParam1  := SubStr(@cFormula,nPosIni+1,nPosFim-nPosIni-1)
	cParam2  := JA002NW7(cParam1)
	cFormula := StrTran(cFormula,'{'+cParam1+'}','('+LTrim(RTrim(cParam2))+')')
End

cCompleta := cFormula

RestArea(aArea)

Return cCompleta

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002Oper
Verifica qual a operação da expressão para retornar a fórmula

@param cExpressao    Expressão
@param cOperad    	 Operação
@param cFuncao       Indica se é a função de texto ou valor

@return cFormula     Fórmula

@author Juliana Iwayama Velho
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002Oper(cExpressao,cOperad,cFuncao)
Local aArea   := GetArea()
Local nPos1   := At(cOperad,cExpressao)
Local nParent := 0
Local nPos2   := 0
Local nPos3   := 0
Local nTam    := Len(cExpressao)
Local nValor1 := 0
Local nValor2 := 0
Local cPart1  := ''
Local cPart2  := ''
Local cFormula:= ''

nPos2 := nPos1 + 1

While (nPos2 <= nTam)
	If SUBSTR(cExpressao,nPos2,1) == '('
		nParent++
	ElseIf SUBSTR(cExpressao,nPos2,1) == ')'
		nParent--
	ElseIf (SUBSTR(cExpressao,nPos2,1) == ',') .And. (nParent == 0)
		Exit
	EndIf
	nPos2++
End

nParent := 0
nPos3   := nPos2 + 1

WHILE (nPos3 <= nTam)
	If SUBSTR(cExpressao,nPos3,1) == '('
		nParent++
	ElseIf SUBSTR(cExpressao,nPos3,1) == ')'
		nParent--
	ElseIf (SUBSTR(cExpressao,nPos3,1) == ',') .And. (nParent == 0)
		Exit
	EndIf
	nPos3++
End

If cFuncao == 'FN_SE_TEXTO('
	
	cPart1 := SUBSTR(cExpressao,2,nPos1-2)
	cPart2 := SUBSTR(cExpressao,nPos1+2,nPos2-nPos1-2)
	
	Do Case
		Case cOperad == '>='
			IF (cPart1 >= cPart2)
				cFormula := SUBSTR(cExpressao,nPos2+1,nPos3-nPos2-1)
			Else
				cFormula := SUBSTR(cExpressao,nPos3+1,Len(cExpressao)-nPos3)//-1)
			EndIf
		Case cOperad == '<='
			IF (cPart1 <= cPart2)
				cFormula := SUBSTR(cExpressao,nPos2+1,nPos3-nPos2-1)
			Else
				cFormula := SUBSTR(cExpressao,nPos3+1,Len(cExpressao)-nPos3)//-1)
			EndIf
		Case cOperad == '='
			IF (cPart1 == cPart2)
				cFormula := SUBSTR(cExpressao,nPos2+1,nPos3-nPos2-1)
			Else
				cFormula := SUBSTR(cExpressao,nPos3+1,Len(cExpressao)-nPos3)//-1)
			EndIf
		Case cOperad == '>'
			IF (cPart1 > cPart2)
				cFormula := SUBSTR(cExpressao,nPos2+1,nPos3-nPos2-1)
			Else
				cFormula := SUBSTR(cExpressao,nPos3+1,Len(cExpressao)-nPos3)//-1)
			EndIf
		Case cOperad == '<'
			IF (cPart1 < cPart2)
				cFormula := SUBSTR(cExpressao,nPos2+1,nPos3-nPos2-1)
			Else
				cFormula := SUBSTR(cExpressao,nPos3+1,Len(cExpressao)-nPos3)//-1)
			EndIf
	EndCase
	
ElseIf cFuncao == 'FN_SE_VALOR('
	
	cFormula := substr(cExpressao,1,(nPos1-1))
	cFormula := JA002VVInd(cFormula)
	cFormula := JA002VTmes(cFormula)
	cFormula := JA002VJMTO(cFormula)
	cFormula := JA002QtDia(cFormula)
	cFormula := JA002QtMes(cFormula)
	cFormula := JA002TxVlr(cFormula) // texto
	cFormula := JA002TxVlr(cFormula) // valor
	nValor1  := JA002Frmla(cFormula)
	
	If cOperad == '>='
		
		cFormula := Substr(cExpressao,nPos1+2,nPos2-nPos1-2)
		cFormula := JA002VVInd(cFormula)
		cFormula := JA002VTmes(cFormula)
		cFormula := JA002VJMTO(cFormula)
		cFormula := JA002QtDia(cFormula)
		cFormula := JA002QtMes(cFormula)
		cFormula := JA002TxVlr(cFormula) // texto
		cFormula := JA002TxVlr(cFormula) // valor
		nValor2  := JA002Frmla(cFormula)
		
		If (nValor1 >= nValor2)
			cFormula := Substr(cExpressao,nPos2+1,nPos3-nPos2-1)
		Else
			cFormula := Substr(cExpressao,nPos3+1,Len(cExpressao))
		EndIf
		
	ElseIf cOperad == '<='
		
		cFormula := Substr(cExpressao,nPos1+2,nPos2-nPos1-2)
		cFormula := JA002VVInd(cFormula)
		cFormula := JA002VTmes(cFormula)
		cFormula := JA002VJMTO(cFormula)
		cFormula := JA002QtDia(cFormula)
		cFormula := JA002QtMes(cFormula)
		cFormula := JA002TxVlr(cFormula) // texto
		cFormula := JA002TxVlr(cFormula) // valor
		nValor2  := JA002Frmla(cFormula)
		
		If (nValor1 <= nValor2)
			cFormula := Substr(cExpressao,nPos2+1,nPos3-nPos2-1)
		Else
			cFormula := Substr(cExpressao,nPos3+1,Len(cExpressao))
		EndIf
		
	ElseIf cOperad == '='
		
		cFormula := Substr(cExpressao,nPos1+1,nPos2-nPos1-1)
		cFormula := JA002VVInd(cFormula)
		cFormula := JA002VTmes(cFormula)
		cFormula := JA002VJMTO(cFormula)
		cFormula := JA002QtDia(cFormula)
		cFormula := JA002QtMes(cFormula)
		cFormula := JA002TxVlr(cFormula) // texto
		cFormula := JA002TxVlr(cFormula) // valor
		nValor2  := JA002Frmla(cFormula)
		
		If (nValor1 = nValor2)
			cFormula := Substr(cExpressao,nPos2+1,nPos3-nPos2-1)
		Else
			cFormula := Substr(cExpressao,nPos3+1,Len(cExpressao))
		EndIf
		
	ElseIf cOperad == '>'
		
		cFormula := Substr(cExpressao,nPos1+1,nPos2-nPos1-1)
		cFormula := JA002VVInd(cFormula)
		cFormula := JA002VTmes(cFormula)
		cFormula := JA002VJMTO(cFormula)
		cFormula := JA002QtDia(cFormula)
		cFormula := JA002QtMes(cFormula)
		cFormula := JA002TxVlr(cFormula) // texto
		cFormula := JA002TxVlr(cFormula) // valor
		nValor2  := JA002Frmla(cFormula)
		
		If (nValor1 > nValor2)
			cFormula := Substr(cExpressao,nPos2+1,nPos3-nPos2-1)
		Else
			cFormula := Substr(cExpressao,nPos3+1,Len(cExpressao))
		EndIf
		
	ElseIf cOperad == '<'
		
		cFormula := Substr(cExpressao,nPos1+1,nPos2-nPos1-1)
		cFormula := JA002VVInd(cFormula)
		cFormula := JA002VTmes(cFormula)
		cFormula := JA002VJMTO(cFormula)
		cFormula := JA002QtDia(cFormula)
		cFormula := JA002QtMes(cFormula)
		cFormula := JA002TxVlr(cFormula) // texto
		cFormula := JA002TxVlr(cFormula) // valor
		nValor2  := JA002Frmla(cFormula)
		
		If (nValor1 < nValor2)
			cFormula := Substr(cExpressao,nPos2+1,nPos3-nPos2-1)
		Else
			cFormula := Substr(cExpressao,nPos3+1,Len(cExpressao))
		EndIf
		
	EndIf
	
	cFormula := JA002VVInd(cFormula)
	cFormula := JA002VTmes(cFormula)
	cFormula := JA002VJMTO(cFormula)
	cFormula := JA002QtDia(cFormula)
	cFormula := JA002QtMes(cFormula)
	cFormula := JA002TxVlr(cFormula) // texto
	cFormula := JA002TxVlr(cFormula) // valor
	cFormula := JA002Frmla(cFormula)
	
EndIf

RestArea(aArea)

Return cFormula

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002Decod
Verifica o operador utilizado na expressão para montar fórmula

@param cExpressao    Expressão
@param cFuncao       Indica se é a função de texto ou valor

@return cFormula     Fórmula

@author Juliana Iwayama Velho
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002Decod(cExpressao,cFuncao)
Local cFormula := ''
Local cOperador:= ''
Local aArea    := GetArea()

Do Case
	Case At('>=',cExpressao) > 0
		cOperador := '>='
	Case At('<=',cExpressao) > 0
		cOperador := '<='
	Case At('=',cExpressao) > 0
		cOperador := '='
	Case At('>',cExpressao) > 0
		cOperador := '>'
	Case At('<',cExpressao) > 0
		cOperador := '<'
EndCase

cFormula := JA002Oper(cExpressao,cOperador,cFuncao)

RestArea(aArea)

Return cFormula

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002TxVlr
Substitui o resultado da expressão da função de texto ou valor

@param cFormula    Fórmula

@return cResult    Resultado

@author Juliana Iwayama Velho
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002TxVlr(cFormula)
Local aArea   := GetArea()
Local cResult := cFormula
Local nPosIni := 0
Local nPosFin := 0
Local cParam  := ''
Local nValor  := 0
Local cFuncao := ''

If At('FN_SE_TEXTO(', cResult) > 0
	cFuncao := 'FN_SE_TEXTO('
ElseIf At('FN_SE_VALOR(', cResult) > 0
	cFuncao := 'FN_SE_VALOR('
EndIf

If !Empty (cFuncao)
	While At(cFuncao, cResult) > 0
		nPosIni := At(cFuncao, cResult) + 12
		nPosFin := Len(cResult)-nPosIni
		cParam  := SubStr(cResult,nPosIni+1,nPosFin-2)
		nValor  := JA002Decod(cParam,cFuncao)
		cResult := SubStr(cResult,1,nPosIni-13)+AllTrim( Str(nValor) )+SubStr(cResult,nPosIni+nPosFin+1,Len(cResult))
	End
EndIf

RestArea(aArea)

Return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VVInd
Substitui o resultado da expressão da função de valor do índice

@param cFormula    Fórmula

@return cResult    Resultado

@author Juliana Iwayama Velho
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002VVInd(cFormula)
Local aArea   := GetArea()
Local cResult := cFormula
Local nPosIni := 0
Local nPosFin := 0
Local nPosIni2:= 0
Local nPosFin2:= 0
Local cParam  := ''
Local cParam2 := ''
Local nValor  := 0

While At('FN_VALORINDICE(', cResult) > 0
	nPosIni := At('FN_VALORINDICE(', cResult) + 15
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	nPosIni2:= nPosIni + nPosFin
	nPosFin2:= At(')', SubStr(cResult,nPosIni2,Len(cResult)))
	
	cParam  := SubStr(cResult,nPosIni+1,nPosFin-1-2)
	cParam2 := SubStr(cResult,nPosIni2+1,nPosFin2-1-2)
//	nValor  := JA002VInd(cParam,cParam2)
	nValor  := Val(cValToChar(DEC_RESCALE(JA002VInd(cParam,cParam2), 8, 0 ))) 

    cResult := SubStr(cResult,1,nPosIni-16)+AllTrim( Str(nValor) )+ SubStr(cResult,nPosIni2+nPosFin2,Len(cResult))
End

RestArea(aArea)

Return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VVPInd
Substitui o resultado da expressão da função de valor do índice

@param cFormula    Fórmula
@return cResult    Resultado
@author Clóvis Eduardo Teixeira
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002VVPInd(cFormula)
Local aArea    := GetArea()
Local cResult  := cFormula
Local nPosIni  := 0
Local nPosFin  := 0
Local nPosIni2 := 0
Local nPosFin2 := 0
Local nPosIni3 := 0
Local nPosFin3 := 0
Local cParam   := ''
Local cParam2  := ''   
Local cParam3  := ''
Local nValor   := 0

While At('FN_INDICEPLUS(', cResult) > 0
	nPosIni := At('FN_INDICEPLUS(', cResult) + 15
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	
	nPosIni2:= nPosIni + nPosFin 	
	nPosFin2:= At(',', SubStr(cResult,nPosIni2,Len(cResult))) 
	
	nPosIni3:= nPosIni2 + nPosFin2
	nPosFin3:= At(')', SubStr(cResult,nPosIni3,Len(cResult)))
		
	cParam  := SubStr(cResult,nPosIni,nPosFin-1-1)	
	cParam2 := SubStr(cResult,nPosIni2+1,nPosFin2-1-2)
  cParam3 := SubStr(cResult,nPosIni3,nPosFin3-1)	
//	nValor  := JA002VInd(cParam,cParam2)
	nValor  := Val(cValToChar(DEC_RESCALE(JA002VPInd(cParam,cParam2,cParam3), 8, 0 ))) 

  cResult := SubStr(cResult,1,nPosIni-16)+AllTrim( Str(nValor) )+ SubStr(cResult,nPosIni2+nPosFin2+nPosIni3+nPosFin3,Len(cResult))
End

RestArea(aArea)

Return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002QtMes
Substitui o resultado da expressão da função de quantidade de meses

@param cFormula    Fórmula

@return cResult    Resultado

@author Juliana Iwayama Velho
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002QtMes(cFormula)
Local aArea   := GetArea()
Local cResult := cFormula
Local nPosIni := 0
Local nPosFin := 0
Local nPosIni2:= 0
Local nPosFin2:= 0
Local nValor  := 0
Local cParam  := ''
Local cParam2 := ''
Local cData   := ''

While At('FN_QTDEMESES(', cResult) > 0
	
	nPosIni := RAt('FN_QTDEMESES(', cResult) + 12
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	nPosIni2:= nPosIni + nPosFin
	nPosFin2:= At(')', SubStr(cResult,nPosIni2,Len(cResult)))
	
	cParam  := SubStr(cResult,nPosIni+2,nPosFin-4)
	cParam2 := SubStr(cResult,nPosIni2+1,nPosFin2-3)
	
	If At(Chr(39), cParam2) > 0
		cParam2 := StrTran(cParam2,Chr(39),'')
	EndIf
	
	If At(Chr(39), cParam) > 0
		cParam := StrTran(cParam,Chr(39),'')
	EndIf
	
	If STOD(cParam2) > STOD(cParam)
		nValor := 1
	Else
		nValor  := DateDiffMonth(STOD(cParam), STOD(cParam2))
		If Day(STOD(cParam)) < Day(STOD(cParam2))
			nValor--
		EndIf
	EndIf   
	
	if nValor == 0
	  nValor := 1
	Endif  
	
	If !Empty(cData)
		cResult := SubStr(cResult,1,nPosIni-14)+AllTrim( Str(nValor) )+ SubStr(cResult,nPosIni2+nPosFin2+1,Len(cResult))
	Else
		cResult := SubStr(cResult,1,nPosIni-13)+AllTrim( Str(nValor) )+ SubStr(cResult,nPosIni2+nPosFin2,Len(cResult))
	EndIf
End

RestArea(aArea)

Return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002QtDia
Substitui o resultado da expressão da função de quantidade de dias

@param cFormula	   Fórmula
@return cResult    Resultado da expressão

@author Juliana Iwayama Velho
@since 03/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002QtDia(cFormula)
Local aArea   := GetArea()
Local cResult := cFormula
Local nPosIni := 0
Local nPosFin := 0
Local nPosIni2:= 0
Local nPosFin2:= 0
Local cParam  := ''
Local cParam2 := ''
Local nValor  := 0

While At('FN_QTDEDIAS(', cResult) > 0
	nPosIni := At('FN_QTDEDIAS(', cResult) + 11
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	nPosIni2:= nPosIni + nPosFin
	nPosFin2:= At(')', SubStr(cResult,nPosIni2,Len(cResult)))
	
	cParam  := SubStr(cResult,nPosIni+2,nPosFin-4)
	cParam2 := SubStr(cResult,nPosIni2+1,nPosFin2-3)
	
	If At(Chr(39), cParam2) > 0
		cParam2 := SubStr(cResult,nPosIni2+2,nPosFin2-4)
	EndIf
	
	If STOD(cParam2) > STOD(cParam)
		nValor := 0
	Else
		nValor  := DateDiffDay(STOD(cParam), STOD(cParam2))
	EndIf
	
	cResult := SubStr(cResult,1,nPosIni-12)+AllTrim( Str(nValor) )+ SubStr(cResult,nPosIni2+nPosFin2,Len(cResult))
	
End

RestArea(aArea)

Return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002TdMes
Calcula o valor do índice mês a mês, conforme campo de flag

@param cDataInd    Data do índice
@param cDataBase   Data base
@param cIndice     Código do índice

@return fValor     Valor do índice decimal de ponto fixo

@author Juliana Iwayama Velho
@since 03/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002TdMes(cDataInd, cDataBase, cIndice)
Local aArea      := GetArea()
Local aAreaNW5   := NW5->( GetArea() )
Local fValor     := DEC_CREATE("0",12,11)
Local nAnoBase   := Year(STOD(cDataBase))
Local nAnoIndic  := Year(STOD(cDataInd))
Local nAnoAtual  := Year(DATE())
Local nMesBase   := Month(STOD(cDataBase))
Local nMesIndic  := Month(STOD(cDataInd))
Local nMesAtual  := Month(DATE())
Local nMesAnter  := Month(DATE())- 1
Local cNovaDtBas := ''
Local cDescIndic := AllTrim(Upper(Posicione('NW5', 1 , xFilial('NW5') + cIndice , 'NW5_DESC')))

If nMesAnter == 0
	nMesAnter := 12
EndIf

If (nAnoBase == nAnoAtual .And. nMesBase == nMesAtual) .Or. (nAnoBase == nAnoAtual .And. nMesBase == nMesAnter) .Or.;
	(nAnoBase == nAnoIndic .And. nMesBase == nMesIndic)
	cNovaDtBas := JurCalcRef( StrZero(nAnoBase,4) + StrZero(nMesBase,2),1,2) +'01'
Else
	cNovaDtBas := StrZero(nAnoBase,4) + StrZero(nMesBase,2) +'01'
EndIf

fValor := JA002SQLId(cNovaDtBas,StrZero(nAnoIndic,4)+StrZero(nMesIndic,2)+'01',cIndice) //já atribuida variavel de ponto decimal

//If nValor == 0 //.And. cNovaDtBas == DTOS(DATE())
If Val(cValToChar(fValor)) == 0 //.And. cNovaDtBas == DTOS(DATE())
	fValor := JA002SQLId(DTOS(JurPrxData(STOD(cNovaDtBas),1,'M',2)),;
	          JurCalcRef( StrZero(nAnoIndic,4) + StrZero(nMesIndic,2),1,2)+'01',cIndice)
EndIf                                                                                  

//If nValor < 1 .And. cDescIndic == 'SELIC'
If Val(cValToChar(fValor)) < 1 .And. cDescIndic == 'SELIC' 
		fValor := DEC_CREATE("0",12,11)
EndIf
RestArea(aAreaNW5)
RestArea(aArea)



Return fValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002SQLId
Rotina SQL para realizar o cálculo do índice
substituta da SSJR.JUR_FN_TABIND

@param cDataInd    Data do índice
@param cDataBase   Data base
@param cIndice     Código do índice

@return fValor     Valor do índice decimal de ponto fixo

@author Juliana Iwayama Velho
@since 03/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002SQLId(cDataBase,cDataInd,cIndice)
Local cQuery    := ''
Local aArea     := GetArea()
Local cAlias    := GetNextAlias()
Local fValor    := DEC_CREATE(0,12,11)
Local fVlAux1   := DEC_CREATE(0,12,11)
Local nI        := 1
Local nJ        := 0
Local cNvData   := cDataBase
Local nAno      := Year(STOD(cNvData))
Local nMes      := Month(STOD(cNvData))
Local lAchou    := .F.
Local cDescInd  := AllTrim(Upper(Posicione('NW5', 1 , xFilial('NW5') + cIndice , 'NW5_DESC')))

While nI <= 3
 	
 //	cQuery := "SELECT (CASE WHEN NW5.NW5_ATUTAB = '2' THEN NW6_A.NW6_VALOR ELSE (NW6_A.NW6_VALOR - NW6_B.NW6_VALOR) + 1 END) VALOR FROM "+CRLF
   	cQuery := "SELECT NW5.NW5_ATUTAB ATUTAB, NW6_A.NW6_PVALOR VALORA, NW6_B.NW6_PVALOR VALORB FROM "+CRLF
	cQuery +=   RetSqlName("NW6")+" NW6_A, "+RetSqlName("NW6")+" NW6_B, "+ RetSqlName("NW5")+" NW5 "
	cQuery += " WHERE NW6_A.NW6_FILIAL = '"+xFilial("NW6")+"' AND NW6_A.D_E_L_E_T_ = ' '"+ CRLF
	cQuery += "   AND NW6_B.NW6_FILIAL = '"+xFilial("NW6")+"' AND NW6_B.D_E_L_E_T_ = ' '"+ CRLF
	cQuery += "   AND NW5.NW5_FILIAL   = '"+xFilial("NW5")+"' AND NW5.D_E_L_E_T_ = ' '"+ CRLF
	cQuery += "   AND NW6_A.NW6_CINDIC = NW6_B.NW6_CINDIC AND NW6_A.NW6_CINDIC = NW5.NW5_COD "+ CRLF
	cQuery += "   AND NW6_A.NW6_CINDIC ='"+cIndice+"' AND NW6_A.NW6_DTINDI ='"+cDataInd +"'"+ CRLF
	cQuery += "   AND NW6_B.NW6_DTINDI ='"+cNvData+"'
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
	If (cAlias)->( EOF() )
		nJ++
		If nI < 3
			cNvData  := JurCalcRef( AllTrim( StrZero(nAno,4) )+ AllTrim( StrZero(nMes,2) ), nJ, 2 ) +'01'
		EndIf
	Else
	 //	nValor := (cAlias)->VALOR
      	IF(cAlias)->ATUTAB == '2'                              //substitui a tomada de decisão realizada na cQuery
	 		fValor  := DEC_CREATE((StrTran(((cAlias)->VALORA), ',', '.')),12,11)
	  	Else
	    	//substitui a operação matematica realizada na cQuery utilizando decimal de ponto fixo
	        fVlAux1    := DEC_SUB(DEC_CREATE((StrTran(((cAlias)->VALORA), ',', '.')),12,11),DEC_CREATE((StrTran(((cAlias)->VALORB), ',', '.')),12,11))
	       	fValor     := DEC_ADD(fVlAux1,DEC_CREATE("1",12,11))
	  	EndIf
		
		lAchou := .T.
		Exit
	EndIf
	
	(cAlias)->( dbcloseArea() )
	
	nI++
	
End

If !lAchou
	fValor := DEC_CREATE("0",12,11)
	JurMsgErro(STR0006+cDescInd)
EndIf

RestArea(aArea)

Return fValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VTmes
Substitui o resultado da expressão da função de mes a mes

@param cFormula	   Fórmula
@return cResult    Resultado da expressão

@author Juliana Iwayama Velho
@since 03/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002VTmes(cFormula)
Local aArea   := GetArea()
Local cResult := cFormula
Local nPosIni := 0
Local nPosFin := 0
Local nPosIni2:= 0
Local nPosFin2:= 0
Local nPosIni3:= 0
Local nPosFin3:= 0
Local cParam  := ''
Local cParam2 := ''
Local cParam3 := ''
Local nValor  := 0

While At('FN_MESAMES(', cResult) > 0
	nPosIni := At('FN_MESAMES(', cResult) + 11
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	nPosIni2:= nPosIni + nPosFin
	nPosFin2:= At(',', SubStr(cResult,nPosIni2,Len(cResult)))
	nPosIni3:= nPosIni2 + nPosFin2
	nPosFin3:= At(')', SubStr(cResult,nPosIni3,Len(cResult)))
	
	cParam  := SubStr(cResult,nPosIni+1,nPosFin-1-2)
	cParam2 := SubStr(cResult,nPosIni2+1,nPosFin2-1-2)
	cParam3 := SubStr(cResult,nPosIni3+1,nPosFin3-1-2)
	
	nValor  := Val(cValToChar(DEC_RESCALE(JA002TdMes(cParam,cParam2,cParam3), 8, 0 ))) 
	cResult := SubStr(cResult,1,nPosIni-12)+AllTrim( Str(nValor) )+ SubStr(cResult,nPosIni3+nPosFin3,Len(cResult))
End

RestArea(aArea)

Return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VPR26
Substitui o resultado da expressão da função do tributário estadual
ou federal

@param cFormula	   Fórmula
@return cResult    Resultado da expressão

@author Juliana Iwayama Velho
@since 04/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002VPR26(cFormula)
Local aArea   := GetArea()
Local cResult := cFormula
Local nPosIni := 0
Local nPosIni2:= 0
Local nPosIni3:= 0
Local nPosIni4:= 0
Local nPosIni5:= 0
Local nPosIni6:= 0
Local nPosIni7:= 0
Local nPosIni8:= 0
Local nPosFin := 0
Local nPosFin2:= 0
Local nPosFin3:= 0
Local nPosFin4:= 0
Local nPosFin5:= 0
Local nPosFin6:= 0
Local nPosFin7:= 0
Local nPosFin8:= 0
Local cParam  := ''
Local cParam2 := ''
Local cParam3 := ''
Local cParam4 := ''
Local cParam5 := ''
Local cParam6 := ''
Local cParam7 := ''
Local cParam8 := ''
Local nValor  := 0

While At('FN_PROV26(', cResult) > 0
	
	nPosIni := At('FN_PROV26(', cResult) + 10
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	
	nPosIni2:= nPosIni + nPosFin
	nPosFin2:= At(',', SubStr(cResult,nPosIni2,Len(cResult)))
	
	nPosIni3:= nPosIni2 + nPosFin2
	nPosFin3:= At(',', SubStr(cResult,nPosIni3,Len(cResult)))
	
	nPosIni4:= nPosIni3 + nPosFin3
	nPosFin4:= At(',', SubStr(cResult,nPosIni4,Len(cResult)))
	
	nPosIni5:= nPosIni4 + nPosFin4
	nPosFin5:= At(',', SubStr(cResult,nPosIni5,Len(cResult)))
	
	nPosIni6:= nPosIni5 + nPosFin5
	nPosFin6:= At(',', SubStr(cResult,nPosIni6,Len(cResult)))
	
	nPosIni7:= nPosIni6 + nPosFin6
	nPosFin7:= At(',', SubStr(cResult,nPosIni7,Len(cResult)))
	
	nPosIni8:= nPosIni7 + nPosFin7
	nPosFin8:= At(')', SubStr(cResult,nPosIni8,Len(cResult)))
	
	cParam  := SubStr(cResult,nPosIni+1,nPosFin-1-2)
	cParam2 := SubStr(cResult,nPosIni2+1,nPosFin2-1-2)
	cParam3 := SubStr(cResult,nPosIni3+1,nPosFin3-1-2)
	cParam4 := SubStr(cResult,nPosIni4+1,nPosFin4-1-2)
	cParam5 := SubStr(cResult,nPosIni5+1,nPosFin5-1-2)
	cParam6 := SubStr(cResult,nPosIni6+1,nPosFin6-1-2)
	cParam7 := SubStr(cResult,nPosIni7+1,nPosFin7-1-2)
	cParam8 := SubStr(cResult,nPosIni8,nPosFin8-1)
	
	nValor  := JA002PRV26(cParam,cParam2,cParam3,cParam4,cParam5,cParam6,cParam7,Val(cParam8))
	cResult := SubStr(cResult,1,nPosIni-11)+AllTrim( Str(nValor) )+ SubStr(cResult,nPosIni8+nPosFin8,Len(cResult))
End

RestArea(aArea)

Return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002PRV26
Calcula o valor do índice do tributário conforme esfera estadual ou
federal

@param cData       Data do valor
@param cDataBase   Primera Data base para verificação em primeiro índice
@param cDataBase2  Segunda Data base para verificação em segundo índice
@param cDataCorte  Data de corte
@param cInd1  	   Código do primeiro índice
@param cInd2  	   Código do segundo índice
@param cInd3  	   Código do terceiro índice
@param nValorBase  Valor

@return nValor     Valor do índice

@author Juliana Iwayama Velho
@since 04/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002PRV26(cData, cDataBase, cDataBase2, cDataCorte, cInd1, cInd2, cInd3, nValorBase)
Local aArea   := GetArea()
Local fIndInf := DEC_CREATE("0",12,11)
Local fIndSup := DEC_CREATE("0",12,11)
//Local nValor  := nValorBase
Local fValor  := DEC_CREATE(nValorBase,12,11)
Local nValor  := 0
Local cDtValor:= cData
Local nMeses  := 0
Local fIndAux1:= DEC_CREATE("0",12,11)
Local fIndAux2:= DEC_CREATE("0",12,11)

//Primeiro índice
If STOD(cDtValor) < STOD(cDataBase)
	fIndInf := JA002VInd(cInd1,cDtValor)
	fIndSup := JA002VInd(cInd1,DTOS(JurPrxData(STOD(cDataBase),1,'M',2)))
  //nValor  := nValor / nIndInf  * nIndSup
	fValor  := DEC_MUL(DEC_DIV(fValor,fIndInf),fIndSup)
	cDtValor:= cDataBase
EndIf

//Segundo índice
If STOD(cDtValor) >= STOD(cDataBase) .And. STOD(cDtValor) <= STOD(cDataBase2)
	fIndInf := JA002VInd(cInd2,cDtValor)
	fIndSup := JA002VInd(cInd2,StrZero(Year(STOD(cDataBase2)),4)+StrZero(Month(STOD(cDataBase2)),2)+'01')
  //nValor  := nValor / nIndInf  * nIndSup
	fValor  := DEC_MUL(DEC_DIV(fValor,fIndInf),fIndSup)
	cDtValor:= DTOS(STOD(cDataBase2)+1)
EndIf

//Terceiro índice
If cDtValor == cData
//	nValor  := nValor*(1+JA002TdMes(cDtValor, cDataCorte, cInd3)/100) 
    fIndAux1 := DEC_ADD(DEC_CREATE("1",12,11),DEC_DIV(JA002TdMes(cDtValor, cDataCorte, cInd3),DEC_CREATE("100",12,11)))
    fValor   := DEC_MUL(fIndAux1,fValor)
 
Else
	If STOD(cData) > STOD(cDtValor)
		nMeses := 0
	Else
		nMeses  := DateDiffMonth(STOD(cDtValor), STOD(cData))
		If Day(STOD(cDtValor)) < Day(STOD(cData))
			nMeses--
		EndIf
	EndIf
//	nValor  := (((nMeses - 1)*0.01)*nValor)+((nValor*JA002TdMes(cDtValor, cDataCorte, cInd3))/100)+nValor
	fIndAux1 := DEC_MUL(DEC_CREATE(((nMeses - 1)*0.01),12,11),fValor)
    fIndAux2 := DEC_DIV(DEC_MUL(fValor,JA002TdMes(cDtValor, cDataCorte, cInd3)),DEC_CREATE("100",12,11))
    fIndAux3 := DEC_ADD(fIndAux2,fIndAux1)
    fValor   := DEC_ADD(fIndAux3,fValor)
       
EndIf

nValor :=  Val(cValToChar(DEC_RESCALE (fValor, 8, 0 ))) 

RestArea(aArea)

Return nValor

Static Function JA002VJMTO(cFormula)
Local aArea   := GetArea()
Local cResult := cFormula
Local nPosIni := 0
Local nPosIni2:= 0
Local nPosIni3:= 0
Local nPosFin := 0
Local nPosFin2:= 0
Local nPosFin3:= 0
Local cParam  := ''
Local cParam2 := ''
Local cParam3 := ''
Local nValor  := 0

While At('FN_JMISTO(', cResult) > 0
	
	nPosIni := At('FN_JMISTO(', cResult) + 10
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	
	nPosIni2:= nPosIni + nPosFin
	nPosFin2:= At(',', SubStr(cResult,nPosIni2,Len(cResult)))
	
	nPosIni3:= nPosIni2 + nPosFin2
	nPosFin3:= At(')', SubStr(cResult,nPosIni3,Len(cResult)))
	
	cParam  := SubStr(cResult,nPosIni+1,nPosFin-1-2)
	cParam2 := SubStr(cResult,nPosIni2+1,nPosFin2-1-2)
	cParam3 := SubStr(cResult,nPosIni3+1,nPosFin3-1-2)
	nValor  := JA002Misto(cParam,cParam2,cParam3)
	cResult := SubStr(cResult,1,nPosIni-11)+AllTrim( Str(nValor) )+ SubStr(cResult,nPosIni3+nPosFin3,Len(cResult))
End

RestArea(aArea)

Return cResult

Static Function JA002Misto(cDataJuros,cDataBase,cDataCorte)
Local aArea     := GetArea()
Local nValor    := 1
Local dNvJuros  := JurPrxData(STOD(cDataJuros))
Local nMeses    := 0
Local nJuros    := 0
Local cDataBase2:= ''

If dNvJuros <= STOD(cDataBase)
	cDataBase2 := StrZero(Year(JurPrxData(STOD(cDataBase))),4) + StrZero(Month(JurPrxData(STOD(cDataBase))),2)+'31'
	nMeses     := DateDiffMonth(STOD(cDataBase2),dNvJuros)
	If Day(STOD(cDataBase2)) < Day(dNvJuros)
		nMeses--
	EndIf
	nJuros := nJuros + nMeses * 0.5
	dNvJuros := JurPrxData(dNvJuros,nMeses)
EndIf

If dNvJuros >  STOD(cDataBase)
	nMeses  := DateDiffMonth(STOD(cDataCorte),dNvJuros)
	If Day(STOD(cDataCorte)) < Day(dNvJuros)
		nMeses--
	EndIf
	If nMeses > 0
		nJuros := nJuros + nMeses * 1
		nValor := (1+nJuros/100)
	EndIf
EndIf

RestArea(aArea)

Return nValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002Equac
Monta a equação da expressão e realiza a operação

@param cEquacao    Equação a ser realizada

@return nValor     Valor da equação

@author Juliana Iwayama Velho
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002Equac(cEquacao)
Local aArea  := GetArea()
Local nValor := 0
Local nValor1:= 0
Local nValor2:= 0
Local nPos   := 0

Do Case
	Case At('+',cEquacao) > 0
		nPos := At('+',cEquacao)
		nValor1:= Val(AllTrim(Substr(cEquacao,1,(nPos-1))))
		nValor2:= Val(AllTrim(Substr(cEquacao,nPos+1,Len(cEquacao))))
		nValor := nValor1 + nValor2
	Case At('-',cEquacao) > 1
		nPos := At('-',cEquacao)
		nValor1:= Val(AllTrim(Substr(cEquacao,1,(nPos-1))))
		nValor2:= Val(AllTrim(Substr(cEquacao,nPos+1,Len(cEquacao))))
		nValor := nValor1 - nValor2
	Case At('*',cEquacao) > 0
		nPos := At('*',cEquacao)
		nValor1:= Val(AllTrim(Substr(cEquacao,1,(nPos-1))))
		nValor2:= Val(AllTrim(Substr(cEquacao,nPos+1,Len(cEquacao))))
		nValor := nValor1 * nValor2
	Case At('/',cEquacao) > 0
		nPos := At('/',cEquacao)
		nValor1:= Val(AllTrim(Substr(cEquacao,1,(nPos-1))))
		nValor2:= Val(AllTrim(Substr(cEquacao,nPos+1,Len(cEquacao))))
		nValor := nValor1 / nValor2
	Otherwise
		nValor := Val(cEquacao)
EndCase

If !IsInCallStack("JA068CriaS")//se passou pela rotina de garantia/alvará não entra na mensagem de erro.
	If nValor == 0
		cErro := STR0011 + NSZ->NSZ_COD + STR0012+cValToChar(NSZ->NSZ_VLCAUS)//atualizado com o valor 0
		oFile:Write(cErro+CRLF)
	ElseIf nValor < NSZ->NSZ_VLCAUS
		cErro := STR0011 + NSZ->NSZ_COD + STR0013 +cValToChar(NSZ->NSZ_VLCAUS)+STR0014+cValToChar(nValor)+STR0015//atualizado com valor inferior
		oFile:Write(cErro+CRLF)
	EndIf
EndIf

RestArea(aArea)

Return nValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002Frmla
Desenvolve a fórmula de atualização

@param cFormula    Fórmula
@return nValor     Valor

@author Juliana Iwayama Velho
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002Frmla(cFormula)
Local aArea     := GetArea()
Local nValor    := 0
Local cFormula2 := cFormula
Local cFormulaF := cFormula2
Local nPos      := At('(',cFormula2)
Local cEquacao  := ''

While nPos <> 0
	nPos := At('(',cFormula2)
	If nPos > 0
		cFormula2:= Substr(cFormula2,nPos+1,Len(cFormula2))
	Else
		cEquacao := Substr(cFormula2,1,At(')',cFormula2)-1)
		nPos     := At('(',cFormula2)
		IF nPos > 0
			cEquacao := JA002Frmla(cEquacao)
		EndIf
		cFormulaF := StrTran(cFormulaF,'('+cEquacao+')',AllTrim( Str(JA002Equac(cEquacao)) ) )
		cFormula2 := cFormulaF
	EndIf
	nPos := At('(',cFormula2)
	If nPos == 0
		nPos := At(')',cFormula2)
	EndIf
END

nValor := JA002Equac(cFormulaF)

RestArea(aArea)

Return nValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002JMes
Calcula os juros do período de meses

@param cDataIni    Data inicial
@param cDataFim    Data final
@param nTaxa       Valor da Taxa

@return nResult    Resultado de juros

@author Juliana Iwayama Velho
@since 03/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002JMes(cDataIni,cDataFim,nTaxa)
Local dDataIni := STOD(cDataIni)
Local dDataFim := STOD(cDataFim)
Local nResult  := 1

While dDataIni < dDataFim
	
	nResult := nResult * (1+(nTaxa / 100))
	dDataIni:= MsSomaMes(dDataIni,1)
	
End

Return nResult

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002Job
Rotina agendada para atualização dos valores (correção monetária)

@param cEmpJob    Código da empresa
@param cFilJob    Código da filial

@author Juliana Iwayama Velho
@since 13/04/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA002Job( aParam )
Local cAlias  := ''
Local aArea   := {}
Local aCodigos:= {}
Local aTabelas:= {}
Local lManual := IIf( aParam == NIL,.T., aParam[1] )
Local cEmpJOB := IIf( lManual, cEmpAnt,  aParam[2] )
Local cFilJOB := IIf( lManual, cFilAnt,  aParam[3] )

If !lManual
	RpcSetType( 3 )
	RpcSetEnv( cEmpJob, cFilJob,,, 'JURI' )
EndIf

aTabelas := JURRELASX9('NSZ', .F.)
aArea    := GetArea()
cAlias   := GetNextAlias()

cQuery   := "SELECT DISTINCT NSZ_COD CODIGO "+ CRLF
cQuery   += "  FROM "+RetSqlName("NSZ")+" NSZ "+ CRLF
cQuery   += " WHERE NSZ_FILIAL = '"+xFilial("NSZ")+"' AND NSZ.D_E_L_E_T_ = ' ' "

cQuery   := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	//conout((cAlias)->CODIGO)
	aAdd(aCodigos, (cAlias)->CODIGO )
	(cAlias)->( dbSkip() )
End

(cAlias)->( dbcloseArea() )

RestArea( aArea )

lRet := JURA002( aCodigos, aTabelas )

If !lManual
	RpcClearEnv()
EndIf

Return NIL

//Teste rotina de job
User Function TesteJ02()
JA002Job( { .F., '01', '00'} )
Return NIL
        
//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VPRCOM
Substitui o resultado da expressão da função composta
@param cFormula	Fórmula
@return cResult Resultado da expressão
@author Clóvis Eduardo Teixeira
@since 04/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002VPRCOM(cFormula)
Local aArea   := GetArea()
Local cResult := cFormula
Local nPosIni := 0
Local nPosIni2:= 0
Local nPosIni3:= 0
Local nPosIni4:= 0
Local nPosIni5:= 0
Local nPosIni6:= 0
Local nPosFin := 0
Local nPosFin2:= 0
Local nPosFin3:= 0
Local nPosFin4:= 0
Local nPosFin5:= 0 
Local nPosFin6:= 0
Local cParam  := ''
Local cParam2 := ''
Local cParam3 := ''
Local cParam4 := ''
Local cParam5 := ''
Local cParam6 := ''
Local nValor  := 0

While At('FN_COMPOSTO(', cResult) > 0  

	nPosIni := At('FN_COMPOSTO(', cResult) + 11
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	
	nPosIni2:= nPosIni + nPosFin
	nPosFin2:= At(',', SubStr(cResult,nPosIni2,Len(cResult)))
	
	nPosIni3:= nPosIni2 + nPosFin2
	nPosFin3:= At(',', SubStr(cResult,nPosIni3,Len(cResult)))
	
	nPosIni4:= nPosIni3 + nPosFin3
	nPosFin4:= At(',', SubStr(cResult,nPosIni4,Len(cResult)))
	
	nPosIni5:= nPosIni4 + nPosFin4
	nPosFin5:= At(',', SubStr(cResult,nPosIni5,Len(cResult)))
	
	nPosIni6:= nPosIni5 + nPosFin5
	nPosFin6:= At(')', SubStr(cResult,nPosIni6,Len(cResult)))	
	
	cParam  := SubStr(cResult,nPosIni+2,nPosFin-1-3)
	cParam2 := SubStr(cResult,nPosIni2,nPosFin2-1)
	cParam3 := SubStr(cResult,nPosIni3+1,nPosFin3-1-2)
	cParam4 := SubStr(cResult,nPosIni4+1,nPosFin4-1-2)
	cParam5 := SubStr(cResult,nPosIni5,nPosFin5-1)
	cParam6 := SubStr(cResult,nPosIni6+1,nPosFin6-1-2)	
	
	nValor  := JA002PRVCOM(cParam,Val(cParam2),cParam3,cParam4,Val(cParam5), cParam6)
	cResult := SubStr(cResult,1,nPosIni-12)+AllTrim( Str(nValor) )+ SubStr(cResult,nPosIni6+nPosFin6,Len(cResult))
End

RestArea(aArea)

Return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002PRVCOM(cDtValor, nValorBase, cDtCorte, cIndice, cJuros)
Rotina de calculo de juros compostos

@param cDtValor   Data Base do Valor 
@param nValorBase Valor Base a ser corrigido
@param cDtCorte   Data de Corte (até que data o valor será corrigido)
@param cIndice    Indice monetário que será utilizado para correção
@author Clóvis Eduardo Teixeira
@since 28/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002PRVCOM(cDtValor, nValorBase, cDtCorte, cIndice, cJuros, cDtJuros)
Local nVlrInd := JA002PInd(cDtValor, cDtCorte, cIndice, .T., 0) 
Local nVlrJur := JA002PJur(cDtJuros, cDtCorte, cIndice, .T., 0, cJuros)  
Local nValInd := nVlrInd * nVlrJur
Local nValorAtu := 0              

	nValorAtu := nValorBase * nValInd  

Return nValorAtu

//---------------------------------------------------------------------
/*/{Protheus.doc} JA002PInd(cDtValor, cDtCorte, cIndice, lSoma, nIndAcum)
Rotina para calculo de Indice Acumulado enre dois periodos
@param cDtValor  Data Base do Valor 
@param cDtCorte  Data de Corte (até que data o valor será corrigido)
@param cIndice   Indice monetário que será utilizado para correção
@param lSoma     Flag para determinar se deve ser somado o valor do mes anterior
@param nIndAcum  Valor do Indice Acumulado
@author Clóvis Eduardo Teixeira
@since 23/03/2011
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function JA002PInd(cDtValor, cDtCorte, cIndice, lSoma, nIndAcum) 
Local nVldInd := JA002VInd(cIndice,cDtCorte)  
Local cMesAnt := cDtCorte  
Local nAno    := Year(STOD(cDtCorte))
Local nMes    := Month(STOD(cDtCorte))
Local cData   := StrZero(nAno,4) + StrZero(nMes,2) +'01'

  //JurDtAdd(cDtCorte, 'M', -1)
/*
Local nAno    := Year(STOD(cDtCorte))
Local nMes    := Month(STOD(cDtCorte))
Local cData   := StrZero(nAno,4) + StrZero(nMes,2) +'01'
                                                                                  
If Empty(Posicione('NW6', 3 , xFilial('NW6') + cIndice + cData, 'NW6_COD'))       
	cMesAnt := JurDtAdd(cMesAnt, 'M', -1)  
	nAno    := Year(STOD(cMesAnt))
	nMes    := Month(STOD(cMesAnt))
	cData   := StrZero(nAno,4) + StrZero(nMes,2) +'01'                                
	If Empty(Posicione('NW6', 3 , xFilial('NW6') + cIndice + cData, 'NW6_COD'))
		cMesAnt := JurDtAdd(cMesAnt, 'M', -1)  
	EndIf
EndIf
	
If lSoma
	nIndAcum := (Val(cValToChar(DEC_RESCALE (nVldInd, 8, 0 )))/100) + 1
Else
	nIndAcum := nIndAcum * ((Val(cValToChar(DEC_RESCALE (nVldInd, 8, 0 )))/100) + 1)
Endif

If JSToFormat(cDtValor,'YYYYMM') <= JSToFormat(cMesAnt,'YYYYMM')
	nIndAcum := JA002PInd(cDtValor, cMesAnt, cIndice, .F., nIndAcum)
Endif
*/  

If Empty(Posicione('NW6', 3 , xFilial('NW6') + cIndice + cData, 'NW6_COD'))       
	cMesAnt := JurDtAdd(cMesAnt, 'M', -1)  
	nAno    := Year(STOD(cMesAnt))
	nMes    := Month(STOD(cMesAnt))
	cData   := StrZero(nAno,4) + StrZero(nMes,2) +'01'                                
	If Empty(Posicione('NW6', 3 , xFilial('NW6') + cIndice + cData, 'NW6_COD'))
		cMesAnt := JurDtAdd(cMesAnt, 'M', -1)  
	EndIf
EndIf
   
While JSToFormat(cMesAnt,'YYYYMM') >= JSToFormat(cDtValor,'YYYYMM')
	 
	If lSoma
		nIndAcum := (Val(cValToChar(DEC_RESCALE (nVldInd, 8, 0 )))/100) + 1
	Else
		nIndAcum := nIndAcum * ((Val(cValToChar(DEC_RESCALE (nVldInd, 8, 0 )))/100) + 1)
	Endif	 
	
	cMesAnt := JurDtAdd(cMesAnt, 'M', -1)
	nVldInd := JA002VInd(cIndice, cMesAnt) 
	lSoma   := .F.
		
End

Return nIndAcum 

//---------------------------------------------------------------------
/*/{Protheus.doc} JA002PJur(cDtValor, cDtCorte, cIndice, lSoma, nIndAcum)
Rotina para calculo de juros compostos entre dois periodos
@param cDtValor  Data Base do Valor 
@param cDtCorte  Data de Corte (até que data o valor será corrigido)
@param cIndice   Indice monetário que será utilizado para correção
@param lSoma     Flag para determinar se deve ser somado o valor do mes anterior
@param nIndAcum  Valor do Indice Acumulado
@author Clóvis Eduardo Teixeira
@since 23/03/2011
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function JA002PJur(cDtValor, cDtCorte, cIndice, lSoma, nJurAcum, nJuros) 
Local cMesAnt := cDtCorte    
Local nAno    := Year(STOD(cDtCorte))
Local nMes    := Month(STOD(cDtCorte))
Local cData   := StrZero(nAno,4) + StrZero(nMes,2) +'01'
/* 
If lSoma
	nJurAcum := (nJuros/100) + 1
Else
	nJurAcum := nJurAcum * ((nJuros/100) + 1)
Endif

If JSToFormat(cDtValor,'YYYYMM') < JSToFormat(cMesAnt,'YYYYMM')
	nJurAcum := JA002PJur(cDtValor, cMesAnt, cIndice, .F., nJurAcum, nJuros)
Endif
  */

If Empty(Posicione('NW6', 3 , xFilial('NW6') + cIndice + cData, 'NW6_COD'))       
	cMesAnt := JurDtAdd(cMesAnt, 'M', -1)  
	nAno    := Year(STOD(cMesAnt))
	nMes    := Month(STOD(cMesAnt))
	cData   := StrZero(nAno,4) + StrZero(nMes,2) +'01'                                
	If Empty(Posicione('NW6', 3 , xFilial('NW6') + cIndice + cData, 'NW6_COD'))
		cMesAnt := JurDtAdd(cMesAnt, 'M', -1)  
	EndIf
EndIf
 
While JSToFormat(cMesAnt,'YYYYMM') >= JSToFormat(cDtValor,'YYYYMM')

	If lSoma
		nJurAcum := (nJuros/100) + 1
	Else
		nJurAcum := nJurAcum * ((nJuros/100) + 1)
	Endif
	
	cMesAnt := JurDtAdd(cMesAnt, 'M', -1)
	lSoma   := .F.
	
End

Return nJurAcum
                
//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VPRAF
Substitui o resultado da expressão da função composta
@param cFormula	Fórmula
@return cResult Resultado da expressão
@author Clóvis Eduardo Teixeira
@since 04/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002VPRAF(cFormula)
Local aArea    := GetArea()
Local cResult  := cFormula
Local nPosIni  := 0
Local nPosIni2 := 0
Local nPosIni3 := 0
Local nPosIni4 := 0
Local nPosFin  := 0
Local nPosFin2 := 0
Local nPosFin3 := 0
Local nPosFin4 := 0
Local nPosIni5 := 0
Local nPosFin5 := 0
Local nPosIni6 := 0
Local nPosFin6 := 0
Local nPosIni7 := 0
Local nPosFin7 := 0  
Local nPosIni8 := 0
Local nPosFin8 := 0
Local nPosIni9 := 0 
Local nPosFin9 := 0
Local nPosIni10:= 0
Local nPosFin10:= 0
Local cParam   := ''
Local cParam2  := ''
Local cParam3  := ''
Local cParam4  := ''  
Local cParam5  := ''  
Local cParam6  := ''  
Local cParam7  := ''  
Local cParam8  := '' 
Local cParam9  := '' 
Local cParam10 := '' 
Local nValor   := 0

While At('FN_VALORAF(', cResult) > 0  

	nPosIni := At('FN_VALORAF(', cResult) + 11
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	
	nPosIni2:= nPosIni + nPosFin
	nPosFin2:= At(',', SubStr(cResult,nPosIni2,Len(cResult)))
	
	nPosIni3:= nPosIni2 + nPosFin2
	nPosFin3:= At(',', SubStr(cResult,nPosIni3,Len(cResult)))
	
	nPosIni4:= nPosIni3 + nPosFin3
	nPosFin4:= At(',', SubStr(cResult,nPosIni4,Len(cResult)))   
	
	nPosIni5:= nPosIni4 + nPosFin4
	nPosFin5:= At(',', SubStr(cResult,nPosIni5,Len(cResult)))
	
	nPosIni6:= nPosIni5 + nPosFin5
	nPosFin6:= At(',', SubStr(cResult,nPosIni6,Len(cResult)))

	nPosIni7:= nPosIni6 + nPosFin6
	nPosFin7:= At(',', SubStr(cResult,nPosIni7,Len(cResult)))	 
	
	nPosIni8:= nPosIni7 + nPosFin7	
	nPosFin8:= At(',', SubStr(cResult,nPosIni8,Len(cResult)))			
	
	nPosIni9:= nPosIni8 + nPosFin8
	nPosFin9:= At(',', SubStr(cResult,nPosIni9,Len(cResult)))
    nPosIni10:= nPosIni9 + nPosFin9
	nPosFin10:= At(')', SubStr(cResult,nPosIni10,Len(cResult)))
		
	cParam  := SubStr(cResult,nPosIni+1,nPosFin-1-2)
	cParam2 := SubStr(cResult,nPosIni2,nPosFin2-1)
	cParam3 := SubStr(cResult,nPosIni3+1,nPosFin3-1-2)
	cParam4 := SubStr(cResult,nPosIni4+1,nPosFin4-1-2)
	cParam5 := SubStr(cResult,nPosIni5,nPosFin5-1)	
	cParam6 := SubStr(cResult,nPosIni6+1,nPosFin6-1-2)
	cParam7 := SubStr(cResult,nPosIni7,nPosFin7-1)     
	cParam8 := SubStr(cResult,nPosIni8,nPosFin8-1)     
	cParam9 := SubStr(cResult,nPosIni9+1,nPosFin9-1-2)     	
	cParam10 := SubStr(cResult,nPosIni10+1,nPosFin10-2)
			
	nValor  := JA002AutFed(cParam,Val(cParam2),cParam3,cParam4,cParam5,Val(cParam6),cParam7,cParam8,cParam9, cParam10)
	cResult := SubStr(cResult,1,nPosIni-12)+AllTrim( Str(nValor) )+ SubStr(cResult,nPosIni9+nPosFin9,Len(cResult))
End

RestArea(aArea)

Return cResult  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002AutFed(cDtValor, nValorBase, cInd, cInd2)
Rotina de calculo de valores da Autuação Federal DF

@param cDtValor   Data Base do Valor 
@param nValorBase Valor Base a ser corrigido
@param cDtCorte   Data de Corte (até que data o valor será corrigido)
@param cInd       Código do Indice monetário que será utilizado para correção 
@param cInd2      Código do Indice Monetário Correspondente ao SELIC
@author Clóvis Eduardo Teixeira
@since 28/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002AutFed(cDtValor, nValorBase, cInd, cDtCorte, cMesInd, nPerMul, cPorcJur, cTipo, cDtJuros, cDtMul)
Local nValorInd  := 0
Local nValorMul  := 0
Local nValorJur  := 0
Local nValorAtu  := 0
Local nQtdMeses  := 0
Local nMulta     := 0
Local nIndJurMu  := 0

If cTipo = 'DF' .Or. cTipo = 'SP'    
	If DateDiffDay(STOD(cDtValor), STOD(cDtCorte)) <= 30     
		nQtdMeses := DateDiffMonth(STOD(cDtValor), STOD(cDtCorte))
	
		if nQtdMeses == 0
			nQtdMeses := 1
		Endif
	Else                                                                            
		nQtdMeses  := DateDiffMonth(STOD(cDtValor), STOD(cDtCorte)) + 1			
	EndIf
Else	
	If DateDiffDay(STOD(cDtJuros), STOD(cDtCorte)) <= 30 
		nQtdMeses := DateDiffMonth(STOD(cDtJuros), STOD(cDtCorte))
	
		if nQtdMeses == 0
			nQtdMeses := 1
		Endif
	Else
		nQtdMeses  := DateDiffMonth(STOD(cDtJuros), STOD(cDtCorte)) + 1		
	EndIf
Endif

If cTipo = 'DF' .Or. cTipo = 'SP' .Or. cTipo = 'AF'
	if !cMesInd == '0'
		nValorInd := JA002VPInd(cInd, cDtValor, cMesInd)
	Else
		nValorInd := JA002VInd(cInd,cDtValor)
	Endif
Elseif cTipo = 'RJ'
	nValorInd  := JA002VInd(cInd,cDtCorte)
Endif

nVlrCor := nValorBase * (Val(cValToChar(DEC_RESCALE (nValorInd,8,0))))

If cTipo = 'SP'
	
	nValorMul := (nVlrCor * (nPerMul / 100)) + nVlrCor
	nValorJur := nQtdMeses * Val(cPorcJur) * nValorMul
	nValorAtu := nValorMul + nValorJur
	
Elseif cTipo == 'AF'
	
	nMulta := (nValorBase * nPerMul / 100)
	nIndJurMu := JA002VInd(cInd,cDtMul)
	nValorMul := nMulta * (Val(cValToChar(DEC_RESCALE (nIndJurMu,8,0))))
	nValorAtu := nValorBase + nValorMul	+ nMulta + nVlrCor
	
Else
	
	nValorMul := nVlrCor * (nPerMul / 100)
	nValorJur := nQtdMeses * Val(cPorcJur) * nVlrCor
	nValorAtu := nVlrCor + nValorMul + nValorJur
Endif

if Empty(nPerMul)
	nValorMul := 0
Endif

JA002AtuMulta(nValorMul) //Function de atualizar a multa atul.

Return nValorAtu 
                 
//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VPROR
Substitui o resultado da expressão da função composta
@param cFormula	Fórmula
@return cResult Resultado da expressão
@author Clóvis Eduardo Teixeira
@since 04/03/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002VPROR(cFormula)
Local aArea    := GetArea()
Local cResult  := cFormula
Local nPosIni  := 0
Local nPosIni2 := 0
Local nPosIni3 := 0
Local nPosIni4 := 0
Local nPosIni5 := 0
Local nPosIni6 := 0   
Local nPosIni7 := 0
Local nPosFin  := 0
Local nPosFin2 := 0
Local nPosFin3 := 0
Local nPosFin4 := 0  
Local nPosFin5 := 0  
Local nPosFin6 := 0
Local nPosFin7 := 0  
Local cParam   := ''
Local cParam2  := ''
Local cParam3  := ''
Local cParam4  := ''
Local cParam5  := ''
Local cParam6  := ''
Local cParam7  := ''
Local nValor   := 0

While At('FN_VALORPRO(', cResult) > 0  

	nPosIni := At('FN_VALORPRO(', cResult) + 12
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	
	nPosIni2:= nPosIni + nPosFin
	nPosFin2:= At(',', SubStr(cResult,nPosIni2,Len(cResult)))
	
	nPosIni3:= nPosIni2 + nPosFin2
	nPosFin3:= At(',', SubStr(cResult,nPosIni3,Len(cResult)))
	
	nPosIni4:= nPosIni3 + nPosFin3
	nPosFin4:= At(',', SubStr(cResult,nPosIni4,Len(cResult)))
	
	nPosIni5:= nPosIni4 + nPosFin4
	nPosFin5:= At(',', SubStr(cResult,nPosIni5,Len(cResult)))	
	
	nPosIni6:= nPosIni5 + nPosFin5
	nPosFin6:= At(',', SubStr(cResult,nPosIni6,Len(cResult)))
	
	nPosIni7:= nPosIni6 + nPosFin6
	nPosFin7:= At(')', SubStr(cResult,nPosIni7,Len(cResult)))	
		
	cParam  := SubStr(cResult,nPosIni+1,nPosFin-1-2)
	cParam2 := SubStr(cResult,nPosIni2,nPosFin2-1)
	cParam3 := SubStr(cResult,nPosIni3+1,nPosFin3-1-2)
	cParam4 := SubStr(cResult,nPosIni4,nPosFin4-1)
	cParam5 := SubStr(cReSult,nPosIni5+1,nPosFin5-3)
	cParam6 := SubStr(cReSult,nPosIni6,nPosFin6-1)
	cParam7 := SubStr(cResult,nPosIni7+1,nPosFin7-3)
	
	nValor  := JA002ProRata(cParam,Val(cParam2),cParam3,cParam4,cParam5,cParam6, cParam7)
	cResult := SubStr(cResult,1,nPosIni-13)+AllTrim(Str(nValor))
End

RestArea(aArea)

Return cResult  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002ProRata(cDtValor, nValorBase, cDtCorte, cPorcJur, cIndice, cMesInd, cJuros)
Rotina de calculo de juros Pró-Rata-Die

@param cDtValor   Data Base do Valor 
@param nValorBase Valor Base a ser corrigido
@param cDtCorte   Data de Corte (até que data o valor será corrigido)
@param cPorcJur   Porcentagem de juros a ser aplicado sobre o valor
@param cIndice    Código do Indice Monetário 
@param cMesInd    Quantidade de meses a adicionar o subtrair para calculo do indice
@author Clóvis Eduardo Teixeira
@since 01/03/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002ProRata(cDtValor, nValorBase, cDtCorte, cPorcJur, cIndice, cMesInd, cDtJuros)
Local nValorInd  := 0 
Local nValorAtu  := 0
Local nValorJur  := 0
Local nValorTot  := 0
                           
	if !cMesInd == '0'
	  nValorInd := JA002VInd(cIndice,JurDtAdd(cDtValor, 'M', Val(cMesInd)))  
	Else
	  nValorInd := JA002VInd(cIndice,cDtValor)    
	Endif

  nValorAtu := (Val(cValToChar(DEC_RESCALE (nValorInd, 8, 0 ))) * nValorBase)  
  
  nValorJur := (DateDiffDay(STOD(cDtJuros), STOD(cDtCorte))) * Val(cPorcJur) / 30
                                  
  nValorTot := nValorAtu * nValorJur

Return nValorTot

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VIndT
Substitui o resultado da expressão da função composta
@param cFormula	Fórmula
@return cResult Resultado da expressão
@author Clóvis Eduardo Teixeira
@since 04/03/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002VIndT(cFormula)
Local aArea    := GetArea()
Local cResult  := cFormula
Local nPosIni  := 0
Local nPosIni2 := 0
Local nPosIni3 := 0
Local nPosIni4 := 0
Local nPosIni5 := 0
Local nPosIni6 := 0
Local nPosFin  := 0
Local nPosFin2 := 0
Local nPosFin3 := 0
Local nPosFin4 := 0  
Local nPosFin5 := 0  
Local nPosFin6 := 0  
Local cParam   := ''
Local cParam2  := ''
Local cParam3  := ''
Local cParam4  := ''
Local cParam5  := ''
Local cParam6  := ''
Local nValor   := 0

While At('FN_VALORIND(', cResult) > 0  

	nPosIni := At('FN_VALORIND(', cResult) + 12
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	
	nPosIni2:= nPosIni + nPosFin
	nPosFin2:= At(',', SubStr(cResult,nPosIni2,Len(cResult)))
	
	nPosIni3:= nPosIni2 + nPosFin2
	nPosFin3:= At(',', SubStr(cResult,nPosIni3,Len(cResult)))
	
	nPosIni4:= nPosIni3 + nPosFin3
	nPosFin4:= At(',', SubStr(cResult,nPosIni4,Len(cResult)))
	
	nPosIni5:= nPosIni4 + nPosFin4
	nPosFin5:= At(',', SubStr(cResult,nPosIni5,Len(cResult)))	
	
	nPosIni6:= nPosIni5 + nPosFin5
	nPosFin6:= At(')', SubStr(cResult,nPosIni6,Len(cResult)))	
		
	cParam  := SubStr(cResult,nPosIni+1,nPosFin-1-2)
	cParam2 := SubStr(cResult,nPosIni2,nPosFin2-1)
	cParam3 := SubStr(cResult,nPosIni3+1,nPosFin3-1-2)
	cParam4 := SubStr(cResult,nPosIni4,nPosFin4-1)
	cParam5 := SubStr(cReSult,nPosIni5+1,nPosFin5-3)
	cParam6 := SubStr(cReSult,nPosIni6+1,nPosFin6-3)
	
	nValor  := JA002IndTrib(cParam,Val(cParam2),cParam3,cParam4,cParam5,cParam6)
	cResult := SubStr(cResult,1,nPosIni-13)+AllTrim(Str(nValor))
End

RestArea(aArea)

Return cResult  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002IndTrib(cDtValor, nValorBase, cDtCorte, cPorcJur, cInd, cIndSel)
Rotina de calculo de valores do Indébito Tributário
@param cDtValor   Data Base do Valor 
@param nValorBase Valor Base a ser corrigido
@param cDtCorte   Data de Corte (até que data o valor será corrigido)
@param cPorcJur   Porcentagem de juros a ser aplicado
@param cInd       Código do Indice referente ao Indébito Tributário
@Param cIndSel    Código do Indice Monetário Correspondente ao SELIC
@author Clóvis Eduardo Teixeira
@since 03/03/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002IndTrib(cDtValor, nValorBase, cDtCorte, cPorcJur, cInd, cIndSel)
Local nValorInd := JA002VInd(cInd,cDtValor) 
Local nValorSel := JA002VInd(cIndSel,cDtValor)    
Local nValorPar := nValorBase * Val(cValToChar(DEC_RESCALE (nValorInd, 8, 0 )))
Local nValorAtu := (nValorPar * Val(cValToChar(DEC_RESCALE (nValorSel, 8, 0 )))) + nValorPar
Local nValorJur := 0
Local nValorTot := 0
                    
  //nValorJur := ((DateDiffDay(STOD(cDtValor), STOD(cDtCorte))) * Val(cPorcJur) / 30) * nValorAtu  
  If DateDiffDay(STOD(cDtValor), STOD(cDtCorte)) <= 30  
  	nValorJur := Int((DateDiffDay(STOD(cDtValor), STOD(cDtCorte))) * Val(cPorcJur) / 30) * nValorAtu  
  Else	
  	nValorJur := Int((DateDiffDay(STOD(cDtValor), STOD(cDtCorte)) /30) +1) * Val(cPorcJur) * nValorAtu
  Endif	
                                  	
  nValorTot := nValorAtu + nValorJur

Return nValorTot
                 
//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VCGSel
Substitui o resultado da expressão da função composta
@param cFormula	Fórmula
@return cResult Resultado da expressão
@author Clóvis Eduardo Teixeira
@since 04/03/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002VCGSel(cFormula)
Local aArea    := GetArea()
Local cResult  := cFormula
Local nPosIni  := 0
Local nPosIni2 := 0
Local nPosIni3 := 0
Local nPosIni4 := 0
Local nPosIni5 := 0
Local nPosIni6 := 0
Local nPosFin  := 0
Local nPosFin2 := 0
Local nPosFin3 := 0
Local nPosFin4 := 0  
Local nPosFin5 := 0  
Local nPosFin6 := 0  
Local cParam   := ''
Local cParam2  := ''
Local cParam3  := ''
Local cParam4  := ''
Local cParam5  := ''
Local cParam6  := ''
Local nValor   := 0

While At('FN_VALORCGS(', cResult) > 0  

	nPosIni := At('FN_VALORCGS(', cResult) + 12
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	
	nPosIni2:= nPosIni + nPosFin
	nPosFin2:= At(',', SubStr(cResult,nPosIni2,Len(cResult)))
	
	nPosIni3:= nPosIni2 + nPosFin2
	nPosFin3:= At(',', SubStr(cResult,nPosIni3,Len(cResult)))
	
	nPosIni4:= nPosIni3 + nPosFin3
	nPosFin4:= At(',', SubStr(cResult,nPosIni4,Len(cResult)))
	
	nPosIni5:= nPosIni4 + nPosFin4
	nPosFin5:= At(',', SubStr(cResult,nPosIni5,Len(cResult)))	
	
	nPosIni6:= nPosIni5 + nPosFin5
	nPosFin6:= At(')', SubStr(cResult,nPosIni6,Len(cResult)))	
		
	cParam  := SubStr(cResult,nPosIni+1,nPosFin-1-2)
	cParam2 := SubStr(cResult,nPosIni2,nPosFin2-1)
	cParam3 := SubStr(cResult,nPosIni3+1,nPosFin3-1-2)
	cParam4 := SubStr(cResult,nPosIni4,nPosFin4-1)
	cParam5 := SubStr(cReSult,nPosIni5+1,nPosFin5-3)
	cParam6 := SubStr(cReSult,nPosIni6+1,nPosFin6-3)
	
	nValor  := JA002CGSelic(cParam,Val(cParam2),cParam3,cParam4,cParam5,cParam6)
	cResult := SubStr(cResult,1,nPosIni-13)+AllTrim(Str(nValor))
End

RestArea(aArea)

Return cResult  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002CGSelic(cDtValor, nValorBase, cDtCorte, cPorcJur, cInd, cIndSel)
Rotina de calculo de valores de Condenatória Geral com Selic
@param cDtValor   Data Base do Valor 
@param nValorBase Valor Base a ser corrigido
@param cDtCorte   Data de Corte (até que data o valor será corrigido)
@param cPorcJur   Porcentagem de juros a ser aplicado
@param cInd       Código do Indice referente ao Indébito Tributário
@Param cIndSel    Código do Indice Monetário Correspondente ao SELIC
@author Clóvis Eduardo Teixeira
@since 03/03/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002CGSelic(cDtValor, nValorBase, cDtCorte, cPorcJur, cInd, cIndSel)
Local nValorInd := JA002VInd(cInd,cDtValor)  
Local nValorAtu := nValorBase * Val(cValToChar(DEC_RESCALE (nValorInd, 8, 0 ))) 
Local nValorSel := JA002VInd(cIndSel,cDtValor) 
Local nValor1   := 0
Local nValor2   := 0
Local nValor3   := 0 
Local cDtJur1   := '31/12/2002'   
Local cDTSelic  := '30/06/2009'
Local cDtJur2   := '01/07/2009'

if sTod(cDtValor) <= cTod(cDtJur1)
  nValor1 := ((DateDiffDay(cTod(cDtJur1), STOD(cDtValor))) * Val(cPorcJur) / 30) * nValorAtu
Endif

if sTod(cDtValor) <= cTod(cDTSelic)
  nValor2 := nValorAtu * Val(cValToChar(DEC_RESCALE (nValorSel, 8, 0 ))) 
Endif

if sTod(cDtValor) >= cTod(cDtJur2)
  nValor3 := ((DateDiffDay(sTod(cDtCorte), sTod(cDtValor))) * Val(cPorcJur) / 30) * nValorAtu 
Else
  nValor3 := ((DateDiffDay(sTod(cDtCorte), cTod(cDtJur2))) * Val(cPorcJur) / 30) * nValorAtu     
Endif
                                  	
  nValorTot := nValor1 + nValor2 + nValor3 + nValorAtu

Return nValorTot
//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VCGSel
Substitui o resultado da expressão da função composta
@param cFormula	Fórmula
@return cResult Resultado da expressão
@author Clóvis Eduardo Teixeira
@since 04/03/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002VTJPro(cFormula)
Local aArea    := GetArea()
Local cResult  := cFormula
Local nPosIni  := 0
Local nPosIni2 := 0
Local nPosIni3 := 0
Local nPosIni4 := 0
Local nPosIni5 := 0
Local nPosIni6 := 0
Local nPosIni7 := 0
Local nPosFin  := 0
Local nPosFin2 := 0
Local nPosFin3 := 0
Local nPosFin4 := 0  
Local nPosFin5 := 0  
Local nPosFin6 := 0  
Local nPosFin7 := 0  
Local cParam   := ''
Local cParam2  := ''
Local cParam3  := ''
Local cParam4  := ''
Local cParam5  := ''
Local cParam6  := '' 
Local cParam7  := ''
Local nValor   := 0

While At('FN_VALORPTJ(', cResult) > 0  

	nPosIni := At('FN_VALORPTJ(', cResult) + 12
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	
	nPosIni2:= nPosIni + nPosFin
	nPosFin2:= At(',', SubStr(cResult,nPosIni2,Len(cResult)))
	
	nPosIni3:= nPosIni2 + nPosFin2
	nPosFin3:= At(',', SubStr(cResult,nPosIni3,Len(cResult)))
	
	nPosIni4:= nPosIni3 + nPosFin3
	nPosFin4:= At(',', SubStr(cResult,nPosIni4,Len(cResult)))
	
	nPosIni5:= nPosIni4 + nPosFin4
	nPosFin5:= At(',', SubStr(cResult,nPosIni5,Len(cResult)))	
	
	nPosIni6:= nPosIni5 + nPosFin5
	nPosFin6:= At(',', SubStr(cResult,nPosIni6,Len(cResult)))	   
	
	nPosIni7:= nPosIni6 + nPosFin6
	nPosFin7:= At(')', SubStr(cResult,nPosIni7,Len(cResult)))		
		
	cParam  := SubStr(cResult,nPosIni+1,nPosFin-1-2)
	cParam2 := SubStr(cResult,nPosIni2,nPosFin2-1)
	cParam3 := SubStr(cResult,nPosIni3+1,nPosFin3-1-2)
	cParam4 := SubStr(cResult,nPosIni4+1,nPosFin4-3)
	cParam5 := SubStr(cReSult,nPosIni5,nPosFin5-1)
	cParam6 := SubStr(cReSult,nPosIni6+1,nPosFin6-3) 
  cParam7 := SubStr(cResult,nPosIni7+1,nPosFin7-1-2) 	
	
	nValor  := JA002TJPro(cParam,Val(cParam2),cParam3,cParam4,cParam5,cParam6, cParam7)
	cResult := SubStr(cResult,1,nPosIni-13)+AllTrim(Str(nValor))
End

RestArea(aArea)

Return cResult 
//-------------------------------------------------------------------
/*/{Protheus.doc} JA002TJPro(cDtValor, nValorBase, cDtCorte, cInd, cPorcJur, cTipo)
Rotina de calculo de valores do TJ com Pró-RataDie
@param cDtValor   Data Base do Valor 
@param nValorBase Valor Base a ser corrigido
@param cDtCorte   Data de Corte (até que data o valor será corrigido)
@param cInd       Código do Indice referente ao Indébito Tributário
@Param cPorcJur   Porcentagem de Juros
@Param cTipo      Código do tipo de correção do TJ, S - Simples, M - Mistos, C- Compostos
@author Clóvis Eduardo Teixeira
@since 03/03/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002TJPro(cDtValor, nValorBase, cDtCorte, cInd, cPorcJur, cTipo, cDtJuros)
Local nVlrIndAtu := JA002VInd(cInd,cDtCorte) 
Local nVlrIndAnt := JA002VInd(cInd,cDtValor)   
Local nVlrCorig  := nValorBase/Val(cValToChar(DEC_RESCALE (nVlrIndAnt, 8, 0 ))) * Val(cValToChar(DEC_RESCALE (nVlrIndAtu, 8, 0 )))   
Local nVlrJuros  := 0
Local nVlrAtu    := 0 
Local nVlrMisto1 := 0
Local nVlrMisto2 := 0           
Local nQtdDias   := 0 
Local nQtdJuros  := 0
Local cDtJurM1   := '10/01/2003'   
Local cDtJurM2   := '11/01/2003'

If cTipo == 'S'       
 
	nVlrJuros := (DateDiffDay(sTod(cDtCorte), sTod(cDtJuros))) * (Val(cPorcJur) / 30) * nVlrCorig
	nVlrAtu   := nVlrCorig + nVlrJuros
  
Elseif cTipo == 'M'
                               
  if sTod(cDtJuros) <= cTod(cDtJurM1)                              
                               
    nVlrMisto1 := ((DateDiffDay(cTod(cDtJurM1), STOD(cDtJuros))) * Val('0.005') / 30) * nVlrCorig
  
  Endif  
 	
  If sTod(cDtCorte) >= cTod(cDtJurM2) 
 
    nVlrMisto2 := ((DateDiffDay(cTod(cDtJurM2), STOD(cDtCorte))) * Val(cPorcJur) / 30) * nVlrCorig       
  
  Endif
 
  nVlrAtu := nVlrMisto1 + nVlrMisto2 + nVlrCorig
  
Elseif cTipo == 'C' 
 
  nQtdDias  := (DateDiffDay(sTod(cDtCorte), sTod(cDtJuros))) 
  nQtdJuros := (( 1 + Val(cPorcJur)) ^ (nQtdDias/30)-1)
  nVlrJuros := nVlrCorig * nQtdJuros 
  nVlrAtu   := nVlrCorig + nVlrJuros

Endif     

Return nVlrAtu   

//-------------------------------------------------------------------
/*/{Protheus.doc} JA002VAutSP
Substitui o resultado da expressão da função composta
@param cFormula	Fórmula
@return cResult Resultado da expressão
@author Clóvis Eduardo Teixeira
@since 28/03/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002VAutSP(cFormula)
Local aArea    := GetArea()
Local cResult  := cFormula
Local nPosIni  := 0
Local nPosIni2 := 0
Local nPosIni3 := 0
Local nPosIni4 := 0
Local nPosIni5 := 0
Local nPosFin  := 0
Local nPosFin2 := 0
Local nPosFin3 := 0
Local nPosFin4 := 0  
Local nPosFin5 := 0   
Local cParam   := ''
Local cParam2  := ''
Local cParam3  := ''
Local cParam4  := ''
Local cParam5  := ''
Local nValor   := 0

While At('FN_VALORASP(', cResult) > 0  

	nPosIni := At('FN_VALORASP(', cResult) + 12
	nPosFin := At(',', SubStr(cResult,nPosIni,Len(cResult)))
	
	nPosIni2:= nPosIni + nPosFin
	nPosFin2:= At(',', SubStr(cResult,nPosIni2,Len(cResult)))
	
	nPosIni3:= nPosIni2 + nPosFin2
	nPosFin3:= At(',', SubStr(cResult,nPosIni3,Len(cResult)))
	
	nPosIni4:= nPosIni3 + nPosFin3
	nPosFin4:= At(',', SubStr(cResult,nPosIni4,Len(cResult)))
	
	nPosIni5:= nPosIni4 + nPosFin4
	nPosFin5:= At(')', SubStr(cResult,nPosIni5,Len(cResult)))	
			
	cParam  := SubStr(cResult,nPosIni+1,nPosFin-1-2)
	cParam2 := SubStr(cResult,nPosIni2,nPosFin2-1)
	cParam3 := SubStr(cResult,nPosIni3+1,nPosFin3-1-2)
	cParam4 := SubStr(cResult,nPosIni4+1,nPosFin4-3)
	cParam5 := SubStr(cReSult,nPosIni5+1,nPosFin5-1-2)
	
	nValor  := JA002AutSP(cParam,Val(cParam2),cParam3,cParam4,cParam5)
	cResult := SubStr(cResult,1,nPosIni-13)+AllTrim(Str(nValor))
End

RestArea(aArea)

Return cResult 
//-------------------------------------------------------------------
/*/{Protheus.doc} JA002AutSP(cDtValor, nValorBase, cDtCorte, cInd, cDtJuros)
Rotina de calculo de valores da Autuação Estadual SP
@param cDtValor   Data Base do Valor 
@param nValorBase Valor Base a ser corrigido
@param cDtCorte   Data de Corte (até que data o valor será corrigido)
@param cInd       Código do Indice referente ao Indébito Tributário
@Param cDtJuros   Data de incidencia de Juros
@author Clóvis Eduardo Teixeira
@since 03/03/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA002AutSP(cDtValor, nValorBase, cDtCorte, cInd, cDtJuros)
Local nVlrInd    := JA002VInd(cInd,cDtValor)    
Local nVlrJuros  := nValorBase * Val(cValToChar(DEC_RESCALE (nVlrInd, 8, 0 )))
Local nVlrAtu    := 0 
Local nVlrJur13  := 0
Local nVlrJur10  := 0           
Local cDt13Ini   := '22/12/2009'   
Local cDt13Fim   := '08/01/2010'    
  
  //Se a data do valor for anterior a 08/01/2010 é aplicado juros de 0.13% ao dia
	If sTod(cDtJuros) < cTod(cDt13Fim) 
		if sTod(cDtJuros) >= cTod(cDt13Ini)	 .And. sTod(cDtJuros) <= cTod(cDt13Fim) 	
			nVlrJur13 := (0.0013 * (DateDiffDay(sTod(cDtJuros), cTod(cDt13Ini)))) * nValorBase
  	Else		
      nVlrJur13 := (0.0013 * (DateDiffDay(cTod(cDt13Fim), cTod(cDt13Ini)))) * nValorBase 
    Endif
  Endif  	
  
  If sTod(cDtJuros) >= cTod(cDt13Fim)   
		nVlrJur10 := (0.0010 * (DateDiffDay(sTod(cDtCorte), sTod(cDtJuros)))) * nValorBase  
	Else
	  nVlrJur10 := (0.0010 * (DateDiffDay(sTod(cDtCorte), cTod(cDt13Fim)))) * nValorBase  
	Endif  
		  
  nVlrAtu := nValorBase + nVlrJuros + nVlrJur13 + nVlrJur10
  
Return nVlrAtu   

//*****************************************************************
Static Function JA002AtuMulta(nJurMulta)
Local lRet := .T.  

  if !Empty(cTabela)

		if cTabela <> 'NSZ'
			(cTabela)->(DbSetOrder(2))
			(cTabela)->(DbGoTop())  
	
			If (cTabela)->(DbSeek(xFilial(cTabela)+cCod))
				RecLock(cTabela,.F.)
				(cTabela)->&(cMulAtu):= nJurMulta
				MsUnlock()
			Else
				lRet := .F.			
	  	Endif  	
	  Endif 	
	Endif
	
Return lRet
 
//-------------------------------------------------------------------
//-------------------------------------------------------------------
Static Function JA002DtCorte(cCod)
Local cAliasQry  := GetNextAlias()
Local cDataCorte := ''

	BeginSql Alias cAliasQry
		SELECT NT2_DATA
		  FROM %Table:NT2% NT2
		 WHERE NT2_CGARAN = %Exp:cCod%
		   AND NT2.NT2_FILIAL = %xFilial:NT2% 
       AND NT2_MOVFIN = '2'		   
		   AND NT2.%notDel%
		 ORDER BY NT2_COD
	EndSql

	dbSelectArea(cAliasQry)
	(cAliasQry)->(DbgoTop())

	If (cAliasQry)->(EOF())
	  cDataCorte := DTOS(DATE())
	Else
	  cDataCorte := (cAliasQry)->NT2_DATA
	Endif	
	          
  (cAliasQry)->(dbCloseArea())	
	
Return cDataCorte	
