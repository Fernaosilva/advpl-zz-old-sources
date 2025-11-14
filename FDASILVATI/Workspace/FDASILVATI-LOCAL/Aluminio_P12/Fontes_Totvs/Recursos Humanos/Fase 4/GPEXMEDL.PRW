#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEXMEDL ³ Autor ³ Recursos Humanos                ³ Data ³ 20/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcular Medias de Paises Localizados.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³  FNC           ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tiago Malta ³15/03/10³00000005588/2010³Criado Validacao para buscar os perioddos ³±± 
±±³            ³        ³                ³para Media.                               ³±± 
±±³Ademar Jr.  ³06/04/10³00000007354/2010³-Implementado busca de verbas da rescisao ³±± 
±±³            ³        ³                ³que entram pra base de calculo de medias. ³±± 
±±³Ademar Jr.  ³26/05/10³00000026256/2009³-ARG-Melhoria na funcao MEDXARG, onde foi ³±± 
±±³            ³        ³                ³ feito o tratamento para buscar verbas no ³±± 
±±³            ³        ³                ³ mes de calculo, caso a opcao esteja mar- ³±± 
±±³            ³        ³                ³ cada como SIM no cabecalho de Ferias e/ou³±± 
±±³            ³        ³                ³ Rescisao, alem de buscar os dias ou horas³±± 
±±³            ³        ³                ³ do periodo corrente.                     ³±± 
±±³Tiago/Ademar³28/07/10³00000016942/2010³-Loc.ARG-Melhoria na funcao MEDXARG, afim ³±± 
±±³            ³        ³                ³ de encontrar um periodo inicial valido e ³±± 
±±³            ³        ³                ³ considerar Data Admissao do funcionario. ³±± 
±±³Erika K.    ³14/10/10³00000022250/2010³- Ajuste na funcao MEDXPER para seguir re-³±± 
±±³            ³        ³                ³ gra de RV_REMCOMP.                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MEDXPER  |Autor  ³ Ademar Fernandes      ³ Data ³ 14/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca as verbas para compor media semestral.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MEDXPER() 				 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³cStrSrv   ³ Condicao do cadastro de verbas para somatorio dos valores  ³±±
±±³dDtIni    ³ Data Inicial para considerar a busca dos acumulados        ³±±
±±³dDtFim    ³ Data Final para considerar a busca dos acumulados          ³±±
±±³nOcorre   ³ Numero de ocorrencias a considerar pra verba               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Peru                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MEDXPER(	cStrSrv		,;	// 01-Condicao do cadastro de verbas para somatorio dos valores
					dDtIni		,;	// 02-Data Inicial para considerar a busca dos acumulados
					dDtFim		,;	// 03-Data Final para considerar a busca dos acumulados
					nOcorre		,;	// 04-Numero de ocorrencias a considerar pra verba
					nDiasRem	;	// 05-Numero de dias que o funcionário trabalhou (quando admissão)
				)
Local nX := 0
Local nAUX := 0
Local nVezes := 0
Local nSemestre := 1
Local cAlias := Alias()
Local dDtAUX := CTOD("//")
Local aValores := {}
Local aVerbas  := {}
Local aVrbAUX  := {}
Local APERFECHA := {}
Local cPerVerba := ""

DEFAULT cStrSrv := 'SRV->RV_COD > "   "'
DEFAULT dDtIni	:= MonthSub( dDataRef, 6 )
DEFAULT dDtFim	:= dDataRef
DEFAULT nOcorre	:= 3

dDtAUX := dDtIni
nMeses := INT((dDtFim - dDtIni) / 30)

While SubStr(DtoS(dDtAUX),1,6) <= SubStr(DtoS(dDtFim),1,6) 
	
	fRetPerComp( SubStr(DtoS(dDtAUX),5,2), SubStr(DtoS(dDtAUX),1,4), NIL , SRA->RA_PROCES, NIL, , @aPerFecha )
	
	dDtAUX := MonthSum(dDtAUX, 1)
	
	IF !(EMPTY(aPerFecha))
	
		IF ( SRA->RA_TIPOPGT == "M" )
			
			aVrbAUX := fBuscaAcmPer( , cStrSrv, "V", , , aPerFecha[Len(aPerFecha), 1], aPerFecha[Len(aPerFecha), 1], "  ", "  ", NIL, .T. )
			
		Elseif ( SRA->RA_TIPOPGT == "S" )
			
			aVrbAUX := fBuscaAcmPer( , cStrSrv, "V", , , aPerFecha[Len(aPerFecha), 1], aPerFecha[Len(aPerFecha), 1], aPerFecha[Len(aPerFecha), 2], aPerFecha[Len(aPerFecha), 2], NIL, .T. )
			
		EndIF
		
		IF !( len(aVrbAUX) < 1 )
    		nAux:= 1
    		While nAux <= LEN(aVrbAUX)    
    			If PosSRV( aVrbAUX[nAux, 1], SRA->RA_FILIAL, "RV_REMCOMP" ) == " "  //pega somente o valor do ultimo mes
      				If nSemestre == 6 
      					aAdd( aValores, {aVrbAux[nAux, 1], Round(aVrbAux[nAux,3],2)} )
      				Endif
      			Else  
    				aAdd( aVerbas, aVrbAUX[nAux] )
    			EndIF
    		
    			nAux++
    		End
    
    	EndIf   
	EndIF
	
	nSemestre += 1
		
EndDo
	
IF !Empty(aVerbas)
	
	aSort(aVerbas,,,{|x,y| x[1]+x[4] < y[1]+y[4] })
	aAdd(aVerbas, { , , })
	cVerba:= aVerbas[1,1]
	nVezes := 0
	nValAcum := 0
	
	For nAux := 1 to len(aVerbas)
		
		If AllTrim(cPerVerba) # AllTrim(cVerba)
			cPerVerba := PosSRV( cVerba, SRA->RA_FILIAL, "RV_REMCOMP" )
		EndIf
		
		IF cVerba == aVerbas[nAux, 1]
  			nVezes++
    		nValAcum+= aVerbas[nAux, 3]
    	Else
    		Do Case
    			Case cPerVerba == "1"
	           		aAdd(aValores, {cVerba, Round(((nValAcum/nDiasRem) * 30),2)} ) 
	           		
	          	Case cPerVerba == "2"
    				IF ( nVezes >= nOcorre )
    					aAdd(aValores, {cVerba, Round(nValAcum/6,2)} )
 					EndIF
 				
 				Case cPerVerba == "3"
    				aAdd(aValores, {cVerba, Round(nValAcum/12*2,2)} )
    				
    			Case cPerVerba == "4" 
    				aAdd(aValores, {cVerba, Round(nValAcum/12,2)} )
    		EndCase
    
  			cVerba:= aVerbas[nAux, 1]
    		nValAcum:= aVerbas[nAux, 3]
  			nVezes:= 1
    
    	EndIF 
	Next nAux
EndIF

If !Empty( cAlias )
	dbSelectArea( cAlias )
EndIf

Return(aValores)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MEDXARG  |Autor  ³ Kelly Soares          ³ Data ³ 20/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compoe media dos ultimos N meses.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MEDXARG() 				 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³cAnoMes   ³ Ano e mes atuais.                                          ³±±
±±³nMeses    ³ Quantidade de meses anterior ao atual para compor media.   ³±±
±±³lMesAtu   ³ Inclui mes atual para compor media.                        ³±±
±±³cCond     ³ Condicao para busca das verbas acumuladas.                 ³±±
±±³cTipo     ³ Tipo do Retorno (em (H) horas ou em (V) valores)           ³±±
±±³nValor    ³ Variavel do retorno em valor.                              ³±±
±±³nQtde     ³ Variavel do retorno em quantidade.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Argentina                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MEDXARG(	cAnoMes		,;	// 01-Ano e mes atuais
					nMeses		,;	// 02-Qtde de meses anterior ao atual para compor media
					lMesAtu		,;	// 03-Inclui mes atual para compor media                 
					cCond		,;  // 04-Condicao para busca das verbas acumuladas
					cTipo		,;  // 05-Tipo do Retorno (em (H) horas ou em (V) valores)
					nValor		,;  // 06-Variavel do Retorno em Valor
					nQtde		,;  // 07-Variavel do Retorno em Horas
					lSalario	 ;  // 08-Adiciona Verbas de Salario
				)

Local nAux, nX, nY
Local cMes, cAno
Local cPerIni, cNPagIni
Local cPerFim, cNPagFim
Local aVerbas	:= {}
Local aVrbSal	:= {}
Local i			:= 0
Local dDtIni	:= Ctod("//")
Local dDtFim	:= Ctod("//")

DEFAULT lSalario := .F.

//# Carrega as verbas do Acumulados (SRD)
If lMesAtu  
	cMes := SubStr(cAnoMes,5,2)
	cAno := SubStr(cAnoMes,1,4)
Else
	If Val(SubStr(cAnoMes,5,2))-1 <= 0
		cMes := "12"
		cAno := StrZero(Val(SubStr(cAnoMes,1,4))-1,4)
	Else
		cMes := StrZero(Val(SubStr(cAnoMes,5,2))-1,2)
		cAno := SubStr(cAnoMes,1,4)
	Endif
Endif

FRETPERCOMP(cMes , cAno , NIL , SRA->RA_PROCES, NIL, @APERABERTO, @APERFECHADO)
Asort( APERABERTO,,, { |x,y| x[1] + x[2] < y[1] + y[2] } )
Asort( APERFECHADO,,, { |x,y| x[1] + x[2] < y[1] + y [2] } )

If !Empty(APERABERTO)
	cPerFim  := APERABERTO[Len(APERABERTO),1]
	cNPagFim := APERABERTO[Len(APERABERTO),2]
	dDtFim   := APERABERTO[Len(APERABERTO),6]

ElseIf !Empty(APERFECHADO)
	cPerFim  := APERFECHADO[Len(APERFECHADO),1]
	cNPagFim := APERFECHADO[Len(APERFECHADO),2]		
	dDtFim   := APERFECHADO[Len(APERFECHADO),6]
Endif

nAux := (Val(cMes) - nMeses) + 1
If nAux <= 0
	nAux := 12 + nAux
	cAno := StrZero(Val(SubStr(cAnoMes,1,4))-1,4)
Endif
cMes := StrZero(nAux,2)

//# Verifica se o funcionario foi admitido depois da dDtIni
If AnoMes(SRA->RA_ADMISSA) > (cAno+cMes)
	cAno := StrZero(Year(SRA->RA_ADMISSA),4)
	cMes := StrZero(Month(SRA->RA_ADMISSA),2)
EndIf

//# Executa o FOR ateh encontrar um mes com periodo inicial valido
For i=1 to nMeses

	FRETPERCOMP(cMes , cAno , NIL , SRA->RA_PROCES, NIL, @APERABERTO, @APERFECHADO)
	Asort( APERABERTO,,, { |x,y| x[1] + x[2] < y[1] + y[2] } )
	Asort( APERFECHADO,,, { |x,y| x[1] + x[2] < y[1] + y [2] } )
	
	IF !Empty(APERABERTO) .or. !Empty(APERFECHADO)
		i:= nMeses
	Endif

	IF cMes == "12"
		cAno := soma1(cAno)
		cMes := "01"
	Else
   		cMes := soma1(cMes)
	Endif	

Next i

IF Empty(APERABERTO) .And. Empty(APERFECHADO)
	Return aVerbas
Endif

If !Empty(APERABERTO)
	cPerIni  := APERABERTO[1,1]
	cNPagIni := APERABERTO[1,2]
	dDtIni   := APERABERTO[1,5]

ElseIf !Empty(APERFECHADO)
	cPerIni  := APERFECHADO[1,1]
	cNPagIni := APERFECHADO[1,2]		
	dDtIni   := APERFECHADO[1,5]
Endif

If( !Empty(dDtFim) .And. !Empty(dDtIni) )

	If Year(dDtFim) == Year(dDtIni)
		nMeses  := Month(dDtFim) - Month(dDtIni) + 1
	Else 
		cAnoMesIni 	:= MesAno(dDtIni) 
		cAnoMesFim 	:= MesAno(dDtFim)
		nMeses 		:= 0
	  	cAnoAux 	:= soma1(substr(cAnoMesIni,1,4))
		
		While cAnoMesIni <= cAnoMesFim
			nMeses ++
		 	cMesAux := substr(cAnoMesIni,5,2)
		      
		   	If cMesAux == "12"    
		    	cAnoMesIni 	:= cAnoAux+"01"	
			Else
				cMesAux 	:= Soma1(cMesAux)
				cAnoMesIni 	:= substr(cAnoMesIni,1,4)+cMesAux		
			EndIf
	   EndDo
	EndIf	
	
	aVerbas := FBUSCAACMPER( , cCond , cTipo , @nValor , @nQtde , cPerIni , cPerFim , cNPagIni , cNPagFim , , .T. )
	
	//# Carrega as verbas do Mes de Ferias e/ou Rescisao (SRR)
	If lMesAtu .And. cTipoRot $ "3/4"
		For nY := 1 to Len(oSRR:aCols)
			
			If !(oSRR:aCols[nY, Len(oSRR:aHeader)+1])
	
				If PosSrv(oSRR:aCols[nY,03], SRA->RA_FILIAL, "RV_MEDFER") = "S"
					aAdd(aVerbas, {	oSRR:aCols[nY,03],;
									oSRR:aCols[nY,06],;
									oSRR:aCols[nY,07],;
									cAnoMes ;
									})
				EndIf
			EndIf
		Next nY
	EndIf
	
	//# Carrega as verbas de Salario no array
	If lSalario
		If SRA->RA_CATFUNC $ "H*G"
			cCond := "SRV->RV_COD = '"+FGETCODFOL("0032")+"'"
		Else
			cCond := "SRV->RV_COD = '"+FGETCODFOL("0031")+"'"
		EndIf
		
		aVrbSal := FBUSCAACMPER( , cCond , cTipo , @nValor , @nQtde , cPerIni , cPerFim , cNPagIni , cNPagFim , , .T. )
		
		For nX := 1 to Len(aVrbSal)
			aAdd(aVerbas, {	aVrbSal[nX,01],;	//Cod.Verba
							aVrbSal[nX,02],;	//Dias/Horas
							aVrbSal[nX,03],;	//Valor
							aVrbSal[nX,04] ;	//AnoMes
							})
		Next nX
		
		If lMesAtu
			If (NHORASTRAB+DIASTRAB) > 0
				aAdd(aVerbas, { Iif(SRA->RA_CATFUNC $ "H*G", FGETCODFOL("0032"), FGETCODFOL("0031")),;
								Iif(SRA->RA_CATFUNC $ "H*G", NHORASTRAB, DIASTRAB),;
								0,;
								"";
								})
			EndIf
		EndIf
	EndIf

EndIf

Return aVerbas
