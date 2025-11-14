#include 'protheus.ch'
#include 'parmtype.ch'

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFB_A
//TODO Função principal para fonte ser listado nos fontes do TDS
@author André Luis W
@since 10/06/15
@version 1.0
/*///------------------------------------------------------------------------------------------------
function GFEXFBA()
	/* **********************************
		AS VARIAVEIS UTILIZADAS NESTE FONTE DEVE SER 
		DECLARADAS COMO PRIVATE NO FONTE CHAMADOR
	   ********************************** */
return

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFB_1AREA
//TODO Seleciona a area da tabela temporia. O array não precisa fazer tratamento.

@param  lTabTmp		Indica se é tabela temporária ou array 
@param  cTabTmp 	Nome da tabela temporia que será manipulada
@param  aTabTmp		Array que deve ser manipulado

@author André Luis W
@since 10/06/15
@version 1.0
/*///------------------------------------------------------------------------------------------------
function GFEXFB_1AREA(lTabTmp, cTabTmp, aTabTmp)
	IF lTabTmp
		dbSelectArea(cTabTmp)
	Else
		// Não precisa fazer seleção do array
	ENDIF
Return

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFB_2TOP
//TODO Vai para o primeiro registro da tabela e do array

@param  lTabTmp		Indica se é tabela temporária ou array 
@param  cTabTmp 	Nome da tabela temporia que será manipulada
@param  aTabTmp		Array que deve ser manipulado
@param  nArray		Código do array que será manipulado

@author André Luis W
@since 10/06/15
@version 1.0
/*///------------------------------------------------------------------------------------------------
function GFEXFB_2TOP(lTabTmp, cTabTmp, aTabTmp, nArray)
	IF lTabTmp
		(cTabTmp)->(dbGoTop())
	Else
		IF nArray == 0
			idpGRU := 1
		ELSEIF nArray == 1
			idpDOC := 1
		ELSEIF nArray == 2
			idpSTF := 1
		ELSEIF nArray == 3
			idpSIM := 1
		ELSEIF nArray == 4
			idpGRB := 1
		ELSEIF nArray == 5
			idpTCF := 1
		ELSEIF nArray == 6
			idpUNC := 1
		ELSEIF nArray == 7
			idpTRE := 1
		ELSEIF nArray == 8
			idpITE := 1
		ELSEIF nArray == 9
			idpCCF := 1
		ELSEIF nArray == 10
			idpPED := 1
		ELSEIF nArray == 11
			idpSEL := 1
		ELSEIF nArray == 12
			idpENT := 1
		ENDIF 
	ENDIF
Return

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFB_3EOF
//TODO Verificar se não é final do arquivo ou do array

@param  lTabTmp		Indica se é tabela temporária ou array 
@param  cTabTmp 	Nome da tabela temporia que será manipulada
@param  aTabTmp		Array que deve ser manipulado
@param  nArray		Código do array que será manipulado

@author André Luis W
@since 10/06/15
@version 1.0
/*///------------------------------------------------------------------------------------------------
function GFEXFB_3EOF(lTabTmp, cTabTmp, aTabTmp, nArray)
	IF lTabTmp
		Return (cTabTmp)->(Eof())
	Else
		Return GFEXFB_4IDX(nArray,.F.) > Len(aTabTmp) 
	EndIf
Return

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFB_4IDX
//TODO Retorna a posição do Index do array

@param  nArray		Código do array que será manipulado
@param  lInc		Informa se deve incrementar ou não antes de retornar.

@author André Luis W
@since 10/06/15
@version 1.0
/*///------------------------------------------------------------------------------------------------
Function GFEXFB_4IDX(nArray, lInc, nInc)
	Default nInc := 1
	IF nArray == 0
		IIF(lInc, idpGRU += nInc ,idpGRU)
		Return idpGRU
	ELSEIF nArray == 1
		IIF(lInc, idpDOC += nInc ,idpDOC)
		Return idpDOC
	ELSEIF nArray == 2
		IIF(lInc, idpSTF += nInc ,idpSTF)
		Return idpSTF
	ELSEIF nArray == 3
		IIF(lInc, idpSIM += nInc ,idpSIM)
		Return idpSIM
	ELSEIF nArray == 4
		IIF(lInc, idpGRB += nInc ,idpGRB)
		Return idpGRB
	ELSEIF nArray == 5
		IIF(lInc, idpTCF += nInc ,idpTCF)
		Return idpTCF
	ELSEIF nArray == 6
		IIF(lInc, idpUNC += nInc ,idpUNC)
		Return idpUNC
	ELSEIF nArray == 7
		IIF(lInc, idpTRE += nInc ,idpTRE)
		Return idpTRE
	ELSEIF nArray == 8
		IIF(lInc, idpITE += nInc ,idpITE)
		Return idpITE
	ELSEIF nArray == 9
		IIF(lInc, idpCCF += nInc ,idpCCF)
		Return idpCCF
	ELSEIF nArray == 10
		IIF(lInc, idpPED += nInc ,idpPED)
		Return idpPED
	ELSEIF nArray == 11
		IIF(lInc, idpSEL += nInc ,idpSEL)
		Return idpSEL
	ELSEIF nArray == 12
		IIF(lInc, idpENT += nInc ,idpENT)
		Return idpENT
	ENDIF 
Return

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFB_5CMP
//TODO Retorna o conteudo de um campo

@param  lTabTmp		Indica se é tabela temporária ou array 
@param  cTabTmp 	Nome da tabela temporia que será manipulada
@param  aTabTmp		Array que deve ser manipulado
@param  nArray		Código do array que será manipulado
@param  cCampo		Descrição 

@author André Luis W
@since 10/06/15
@version 1.0
/*///------------------------------------------------------------------------------------------------
function GFEXFB_5CMP(lTabTmp, cTabTmp, aTabTmp, nArray, cCampo, cValor)
	Local nX := GFEXFB_4IDX(nArray,.F.)
	Private cTabTmp2 := cTabTmp
	IF lTabTmp
		if cValor == Nil
			Return &("(cTabTmp2)->" + cCampo)
		Else
			&("(cTabTmp2)->" + cCampo) := cValor
		EndIf 
	Else
		if cValor == Nil
			if nX <= 0 .OR. nX > Len(aTabTmp)
				Return ''
			Else
				Return aTabTmp[nX,GFEXFB_7CMPARRAY(nArray,cCampo)]
			EndIf
		Else
			aTabTmp[nX,GFEXFB_7CMPARRAY(nArray,cCampo)] := cValor
		EndIf
	EndIf
Return

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFB_7CMPARRAY
//TODO Retorna qual campo do array é para retornar a informação

@param  cCampo		Campo a ser procurado no array 

@author André Luis W
@since 10/06/15
@version 1.0
/*///------------------------------------------------------------------------------------------------
function GFEXFB_7CMPARRAY(nArray, cCampo)
	IF nArray == 0
		Return ASCAN(_aCmpGRU,{|X| UPPER(X) == UPPER(cCampo)})
	ELSEIF nArray == 1
		Return ASCAN(_aCmpDOC,{|X| UPPER(X) == UPPER(cCampo)})
	ELSEIF nArray == 2
		Return ASCAN(_aCmpSTF,{|X| UPPER(X) == UPPER(cCampo)})
	ELSEIF nArray == 3
		Return ASCAN(_aCmpSIM,{|X| UPPER(X) == UPPER(cCampo)})
	ELSEIF nArray == 4
		Return ASCAN(_aCmpGRB,{|X| UPPER(X) == UPPER(cCampo)})
	ELSEIF nArray == 5
		Return ASCAN(_aCmpTCF,{|X| UPPER(X) == UPPER(cCampo)})
	ELSEIF nArray == 6
		Return ASCAN(_aCmpUNC,{|X| UPPER(X) == UPPER(cCampo)})
	ELSEIF nArray == 7
		Return ASCAN(_aCmpTRE,{|X| UPPER(X) == UPPER(cCampo)})
	ELSEIF nArray == 8
		Return ASCAN(_aCmpITE,{|X| UPPER(X) == UPPER(cCampo)})
	ELSEIF nArray == 9
		Return ASCAN(_aCmpCCF,{|X| UPPER(X) == UPPER(cCampo)})
	ELSEIF nArray == 10
		Return ASCAN(_aCmpPED,{|X| UPPER(X) == UPPER(cCampo)})
	ELSEIF nArray == 11
		Return ASCAN(_aCmpSEL,{|X| UPPER(X) == UPPER(cCampo)})
	ELSEIF nArray == 12
		Return ASCAN(_aCmpENT,{|X| UPPER(X) == UPPER(cCampo)})
	ENDIF 
Return

/*/{Protheus.doc} GFEXFB_8SKIP
//TODO Retorna qual campo do array é para retornar a informação
@author andre.wisnheski
@since 19/06/2015
@version 
@param lTabTmp, Logico, Indica se é tabela temporária ou array
@param cTabTmp, Caracter, Nome da tabela temporia que será manipulada
@param nArray, Numerico, Código do array que será manipulado
@type function
/*/
Function GFEXFB_8SKIP(lTabTmp, cTabTmp, nArray, nInc)
	Default nInc := 1
	IF lTabTmp
		(cTabTmp)->(dbSkip(nInc))
	Else
		GFEXFB_4IDX(nArray,.T.,nInc)
	EndIf
Return

/*/{Protheus.doc} GFEXFB_9GETAREA
//TODO Pega a area atual do array ou da tabela temporária
@author andre.wisnheski
@since 19/06/2015
@version 1.0 
@param lTabTmp, Logico, Indica se é tabela temporária ou array
@param cTabTmp, Caracter, Nome da tabela temporia que será manipulada
@param nArray, Numerico, Código do array que será manipulado
@type function
/*/
function GFEXFB_9GETAREA(lTabTmp, cTabTmp, nArray)
	IF lTabTmp
		Return (cTabTmp)->(getArea()) 
	Else
		Return GFEXFB_4IDX(nArray,.F.)
	EndIf
Return

/*/{Protheus.doc} GFEXFB_ARESTAREA
//TODO Restaura a area que foi congelada
@author andre.wisnheski
@since 19/06/2015
@version 1.0
@param lTabTmp, Logico, Indica se é tabela temporária ou array
@param aAreaTmp, Array/Numerico, Posição que deve ser retornada
@param nArray, Numerico, Código do array que será manipulado
@type function
/*/
function GFEXFB_ARESTAREA(lTabTmp, aAreaTmp, nArray)
	IF lTabTmp
		RestArea(aAreaTmp) 
	Else
		IF nArray == 0
			idpGRU := aAreaTmp
		ELSEIF nArray == 1
			idpDOC := aAreaTmp
		ELSEIF nArray == 2
			idpSTF := aAreaTmp
		ELSEIF nArray == 3
			idpSIM := aAreaTmp
		ELSEIF nArray == 4
			idpGRB := aAreaTmp
		ELSEIF nArray == 5
			idpTCF := aAreaTmp
		ELSEIF nArray == 6
			idpUNC := aAreaTmp
		ELSEIF nArray == 7
			idpTRE := aAreaTmp
		ELSEIF nArray == 8
			idpITE := aAreaTmp
		ELSEIF nArray == 9
			idpCCF := aAreaTmp
		ELSEIF nArray == 10
			idpPED := aAreaTmp
		ELSEIF nArray == 11
			idpSEL := aAreaTmp
		ELSEIF nArray == 12
			idpENT := aAreaTmp
		ENDIF 
	EndIf
Return

/*/{Protheus.doc} GFEXFB_BORDER
//TODO Indica a ordem do indice a ser utilizada
@author andre.wisnheski
@since 19/06/2015
@version 1.0 
@param lTabTmp, Logico, Indica se é tabela temporária ou array
@param cTabTmp, Caracter, Nome da tabela temporia que será manipulada
@param nOrdem, Numérico, Ordem do indice
@param nArray, Numerico, Código do array que será manipulado
@type function
/*/
function GFEXFB_BORDER(lTabTmp, cTabTmp, nOrdem, nArray)
	IF lTabTmp
		If !Empty(cTabTmp)
			(cTabTmp)->(dbSetOrder(nOrdem))
		Else
			dbSetOrder(nOrdem)
		EndIf
	Else
		IF nArray == 0
			idxGRU := nOrdem
		ELSEIF nArray == 1
			idxDOC := nOrdem
		ELSEIF nArray == 2
			idxSTF := nOrdem
		ELSEIF nArray == 3
			idxSIM := nOrdem
		ELSEIF nArray == 4
			idxGRB := nOrdem
		ELSEIF nArray == 5
			idxTCF := nOrdem
		ELSEIF nArray == 6
			idxUNC := nOrdem
		ELSEIF nArray == 7
			idxTRE := nOrdem
		ELSEIF nArray == 8
			idxITE := nOrdem
		ELSEIF nArray == 9
			idxCCF := nOrdem
		ELSEIF nArray == 10
			idxPED := nOrdem
		ELSEIF nArray == 11
			idxSEL := nOrdem
		ELSEIF nArray == 12
			idxENT := nOrdem
		ENDIF 
	EndIf
Return

/*/{Protheus.doc} GFEXFB_CSEEK
//TODO Semelhante a função dbSeek. Executa o dbSeek na tabela temporária. no Array executa a busca no o ASCAN()
@author andre.wisnheski
@since 19/06/2015
@version 1.0 
@param lTabTmp, Logico, Indica se é tabela temporária ou array
@param cTabTmp, Caracter, Nome da tabela temporia que será manipulada
@param aTabTmp, Array, Array que deve ser manipulado
@param nArray, Numerico, Código do array que será manipulado
@param aChave, Array, Array com a chave de busca
@type function
/*/
function GFEXFB_CSEEK(lTabTmp, cTabTmp, aTabTmp, nArray, aChave)
	Local nX := 0
	Local cChv := ""
	Local nChave := 0
	IF lTabTmp
		for nX:= 1 to Len(aChave)
			cChv := cChv + aChave[nX]
		next
		Return (cTabTmp)->(dbSeek(cChv))
	Else
		nChave := Len(aChave)
		if nArray == 0
			idpGRU := (ASCAN(aTabTmp,{|X| AllTrim(UPPER(X[1])) == AllTrim(UPPER(aChave[1]))}))
			Return idpGRU > 0
		ElseIf nArray == 1
			// INDICES -	1 - "NRAGRU"
			//				2 - "CDTPDC+EMISDC+SERDC+NRDC"
			IF idxDOC == 1
				idpDOC := (ASCAN(aTabTmp,{|X| AllTrim(UPPER(X[16])) == AllTrim(UPPER(aChave[1]))}))
			Else
				idpDOC := (ASCAN(aTabTmp,{|X| IIF(nChave>=1,AllTrim(UPPER(X[4])) == AllTrim(UPPER(aChave[1])),.T.) .AND.;
											  IIF(nChave>=2,AllTrim(UPPER(X[1])) == AllTrim(UPPER(aChave[2])),.T.) .AND.;
											  IIF(nChave>=3,AllTrim(UPPER(X[2])) == AllTrim(UPPER(aChave[3])),.T.) .AND.;
											  IIF(nChave>=4,AllTrim(UPPER(X[3])) == AllTrim(UPPER(aChave[4])),.T.)  }))
			EndIf
			Return idpDOC > 0
		ElseIf nArray == 2
			// INDICES -	1 - "NRROM+NRTAB+NRNEG+NRROTA"
			//				2 - "NRCALC+CDCLFR+CDTPOP"
			//				3 - "EMIVIN+TABVIN+NRNEG+NRROTA"
			IF idxSTF == 1
				idpSTF := (ASCAN(aTabTmp,{|X| 	IIF(nChave>=1,AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[1])),.T.) .AND.;
										  		IIF(nChave>=2,AllTrim(UPPER(X[04])) == AllTrim(UPPER(aChave[2])),.T.) .AND.;
										  		IIF(nChave>=3,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[3])),.T.) .AND.;
										  		IIF(nChave>=4,AllTrim(UPPER(X[11])) == AllTrim(UPPER(aChave[4])),.T.)  }))
			ElseIf idxSTF == 2
				idpSTF := (ASCAN(aTabTmp,{|X| IIF(nChave>=1,AllTrim(UPPER(X[06])) == AllTrim(UPPER(aChave[1])),.T.) .AND.;
											  IIF(nChave>=2,AllTrim(UPPER(X[07])) == AllTrim(UPPER(aChave[2])),.T.) .AND.;
											  IIF(nChave>=3,AllTrim(UPPER(X[08])) == AllTrim(UPPER(aChave[3])),.T.)  }))
			ElseIf idxSTF == 3
					idpSTF := (ASCAN(aTabTmp,{|X|   IIF(nChave>=1,AllTrim(UPPER(X[18])) == AllTrim(UPPER(aChave[1])),.T.) .AND.;
											  		IIF(nChave>=2,AllTrim(UPPER(X[19])) == AllTrim(UPPER(aChave[2])),.T.) .AND.;
											  		IIF(nChave>=3,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[3])),.T.) .AND.;
											  		IIF(nChave>=4,AllTrim(UPPER(X[11])) == AllTrim(UPPER(aChave[4])),.T.)  }))
			EndIf
			Return idpSTF > 0

		ElseIf nArray == 3
			// INDICES -	1 - "NRROM + NRTAB + NRNEG + NRCALC + NRROTA + SELEC"
			//				2 - "NRCALC + CDCLFR + CDTPOP + EMIVIN + TABVIN + NRNEG + NRROTA"
			//				3 - "NRCALC + CDCLFR + CDTPOP"
			IF idxSIM == 1
				idpSIM := (ASCAN(aTabTmp,{|X| IIF(nChave>=1,AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[1])),.T.) .AND.;
											  IIF(nChave>=2,AllTrim(UPPER(X[04])) == AllTrim(UPPER(aChave[2])),.T.) .AND.;
											  IIF(nChave>=3,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[3])),.T.) .AND.;
											  IIF(nChave>=4,AllTrim(UPPER(X[06])) == AllTrim(UPPER(aChave[4])),.T.) .AND.;
											  IIF(nChave>=5,AllTrim(UPPER(X[11])) == AllTrim(UPPER(aChave[5])),.T.) .AND.;
											  IIF(nChave>=6,AllTrim(UPPER(X[28])) == AllTrim(UPPER(aChave[6])),.T.)  }))
			ElseIf idxSIM == 2 .OR. idxSIM == 3
					idpSIM := (ASCAN(aTabTmp,{|X| IIF(nChave>=1,AllTrim(UPPER(X[06])) == AllTrim(UPPER(aChave[1])),.T.) .AND.;
												  IIF(nChave>=2,AllTrim(UPPER(X[07])) == AllTrim(UPPER(aChave[2])),.T.) .AND.;
												  IIF(nChave>=3,AllTrim(UPPER(X[08])) == AllTrim(UPPER(aChave[3])),.T.) .AND.;
												  IIF(nChave>=4,AllTrim(UPPER(X[18])) == AllTrim(UPPER(aChave[4])),.T.) .AND.;
												  IIF(nChave>=5,AllTrim(UPPER(X[19])) == AllTrim(UPPER(aChave[5])),.T.) .AND.;
												  IIF(nChave>=6,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[6])),.T.) .AND.;
												  IIF(nChave>=7,AllTrim(UPPER(X[11])) == AllTrim(UPPER(aChave[7])),.T.)  }))
			EndIf
			Return idpSIM > 0

		ElseIf nArray == 4
			// INDICES -	1 - "NRAGRU+CDREM+CDDEST+CDTPDC+TPFRET+NRREG+USO+CARREG+ENTNRC+ENTBAI+ENTEND"
			//				2 - "CDTPDC+EMISDC+SERDC+NRDC"
			//				3 - "NRGRUP"
			//				4 - "NRAGRU+CDREM+CDDEST+ENTNRC+ENTBAI+ENTEND"
			IF idxGRB == 1
					idpGRB := (ASCAN(aTabTmp,{|X| IIF(nChave>=01,AllTrim(UPPER(X[16])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
												  IIF(nChave>=02,AllTrim(UPPER(X[06])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
												  IIF(nChave>=03,AllTrim(UPPER(X[07])) == AllTrim(UPPER(aChave[03])),.T.) .AND.;
												  IIF(nChave>=04,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[04])),.T.) .AND.;
												  IIF(nChave>=05,AllTrim(UPPER(X[13])) == AllTrim(UPPER(aChave[05])),.T.) .AND.;
												  IIF(nChave>=06,AllTrim(UPPER(X[12])) == AllTrim(UPPER(aChave[06])),.T.) .AND.;
												  IIF(nChave>=07,AllTrim(UPPER(X[14])) == AllTrim(UPPER(aChave[07])),.T.) .AND.;
												  IIF(nChave>=08,AllTrim(UPPER(X[15])) == AllTrim(UPPER(aChave[08])),.T.) .AND.;
												  IIF(nChave>=09,AllTrim(UPPER(X[10])) == AllTrim(UPPER(aChave[09])),.T.) .AND.;
												  IIF(nChave>=10,AllTrim(UPPER(X[09])) == AllTrim(UPPER(aChave[10])),.T.) .AND.;
												  IIF(nChave>=11,AllTrim(UPPER(X[08])) == AllTrim(UPPER(aChave[11])),.T.)  }))
			ElseIf idxGRB == 2 
				idpGRB := (ASCAN(aTabTmp,{|X| IIF(nChave>=1,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[1])),.T.) .AND.;
											  IIF(nChave>=2,AllTrim(UPPER(X[02])) == AllTrim(UPPER(aChave[2])),.T.) .AND.;
											  IIF(nChave>=3,AllTrim(UPPER(X[03])) == AllTrim(UPPER(aChave[3])),.T.) .AND.;
											  IIF(nChave>=4,AllTrim(UPPER(X[04])) == AllTrim(UPPER(aChave[4])),.T.)  }))
			ElseIf idxGRB == 3 
				idpGRB := (ASCAN(aTabTmp,{|X| AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[1]))}))
			ElseIf idxGRB == 4 
				idpGRB := (ASCAN(aTabTmp,{|X| IIF(nChave>=1,AllTrim(UPPER(X[16])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
											  IIF(nChave>=2,AllTrim(UPPER(X[06])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
											  IIF(nChave>=3,AllTrim(UPPER(X[07])) == AllTrim(UPPER(aChave[03])),.T.) .AND.;
											  IIF(nChave>=4,AllTrim(UPPER(X[10])) == AllTrim(UPPER(aChave[04])),.T.) .AND.;
											  IIF(nChave>=5,AllTrim(UPPER(X[09])) == AllTrim(UPPER(aChave[05])),.T.) .AND.;
											  IIF(nChave>=6,AllTrim(UPPER(X[08])) == AllTrim(UPPER(aChave[06])),.T.)  }))
			EndIf
			Return idpGRB > 0

		ElseIf nArray == 5
			// INDICES -	1 - NRCALC + CDCLFR + CDTPOP + SEQ",
			//				2 - "NRGRUP"
			IF idxTCF == 1
				if Len(aChave) == 1
					idpTCF := (ASCAN(aTabTmp,{|X| AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[01]))}))
				else
					idpTCF := (ASCAN(aTabTmp,{|X| IIF(nChave>=1,AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
											  	  IIF(nChave>=2,AllTrim(UPPER(X[02])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
											  	  IIF(nChave>=3,AllTrim(UPPER(X[03])) == AllTrim(UPPER(aChave[03])),.T.)  }))
				EndIf
			ElseIf idxTCF == 2 
				idpTCF := (ASCAN(aTabTmp,{|X| AllTrim(UPPER(X[20])) == AllTrim(UPPER(aChave[1]))}))
			EndIf
			Return idpTCF > 0


		ElseIf nArray == 6
			// INDICES -	1 - NRCALC
			//				2 - NRAGRU+NRCALC
			//				3 - NRAGRU+SEQTRE+NRCALC
			IF idxUNC == 1
				idpUNC := (ASCAN(aTabTmp,{|X| AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[01]))}))
			ElseIf idxUNC == 2 
					idpUNC := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[19])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
											 		IIF(nChave>=2,AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[02])),.T.) }))
			ElseIf idxUNC == 3 
					idpUNC := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[19])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
											 		IIF(nChave>=2,AllTrim(UPPER(X[21])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
											 		IIF(nChave>=3,AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[03])),.T.) }))
			ElseIf idxUNC == 4 
					idpUNC := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[26])) == AllTrim(UPPER(aChave[01])),.T.)}))
			EndIf
			Return idpUNC > 0

		ElseIf nArray == 7
			// INDICES -	1 - NRCALC
			//				2 - CDTPDC+EMISDC+SERDC+NRDC+SEQ
			//				3 - NRGRUP+SEQ+ORIGEM+DESTIN
			//				4 - NRGRUP+NRDC+SEQ+ORIGEM+DESTIN
			IF idxTRE == 1
				idpTRE := (ASCAN(aTabTmp,{|X| AllTrim(UPPER(X[13])) == AllTrim(UPPER(aChave[01]))}))
			ElseIf idxTRE == 2
				idpTRE := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[04])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
												IIF(nChave>=2,AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
												IIF(nChave>=3,AllTrim(UPPER(X[02])) == AllTrim(UPPER(aChave[03])),.T.) .AND.;
												IIF(nChave>=4,AllTrim(UPPER(X[03])) == AllTrim(UPPER(aChave[04])),.T.) .AND.;
										 		IIF(nChave>=5,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[05])),.T.) }))
			ElseIf idxTRE == 3 
				idpTRE := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[12])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
												IIF(nChave>=2,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
												IIF(nChave>=3,AllTrim(UPPER(X[10])) == AllTrim(UPPER(aChave[03])),.T.) .AND.;
												IIF(nChave>=4,AllTrim(UPPER(X[11])) == AllTrim(UPPER(aChave[04])),.T.)  }))
			ElseIf idxTRE == 4 
				idpTRE := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[12])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
												IIF(nChave>=2,AllTrim(UPPER(X[03])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
												IIF(nChave>=3,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[03])),.T.) .AND.;
												IIF(nChave>=4,AllTrim(UPPER(X[10])) == AllTrim(UPPER(aChave[04])),.T.) .AND.;
												IIF(nChave>=5,AllTrim(UPPER(X[11])) == AllTrim(UPPER(aChave[05])),.T.)  }))
			EndIf
			Return idpTRE > 0


		ElseIf nArray == 8
			// INDICES -	1 - CDTPDC + EMISDC + SERDC + NRDC + ITEM
			//				2 - NRGRUP + CDCLFR + ITEM
			IF idxITE == 1
				idpITE := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[04])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
												IIF(nChave>=2,AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
												IIF(nChave>=3,AllTrim(UPPER(X[02])) == AllTrim(UPPER(aChave[03])),.T.) .AND.;
												IIF(nChave>=4,AllTrim(UPPER(X[03])) == AllTrim(UPPER(aChave[04])),.T.) .AND.;
										 		IIF(nChave>=5,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[05])),.T.) }))
			Else
				idpITE := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[15])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
												IIF(nChave>=2,AllTrim(UPPER(X[06])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
												IIF(nChave>=3,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[03])),.T.) }))
			EndIf
			Return idpITE > 0


		ElseIf nArray == 9
			// INDICES -	1 - NRCALC + CDCLFR + CDTPOP + CDCOMP
			//				2 - NRCALC + CDCOMP
			//				3 - NRCALC + CDCLFR + CDTPOP + SEQ
			IF idxCCF == 1
				idpCCF := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
												IIF(nChave>=2,AllTrim(UPPER(X[02])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
												IIF(nChave>=3,AllTrim(UPPER(X[03])) == AllTrim(UPPER(aChave[03])),.T.) .AND.;
												IIF(nChave>=4,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[04])),.T.) }))
			ElseIf idxCCF == 2
				idpCCF := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
												IIF(nChave>=2,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[02])),.T.) }))
			ElseIf idxCCF == 3
				idpCCF := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
												IIF(nChave>=2,AllTrim(UPPER(X[02])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
												IIF(nChave>=3,AllTrim(UPPER(X[03])) == AllTrim(UPPER(aChave[03])),.T.) .AND.;
												IIF(nChave>=4,AllTrim(UPPER(X[04])) == AllTrim(UPPER(aChave[04])),.T.) }))
			EndIf
			Return idpCCF > 0

		ElseIf nArray == 10
			// INDICES -	1 - NRCALC + CDCLFR + CDTPOP
			idpPED := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
											IIF(nChave>=2,AllTrim(UPPER(X[02])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
											IIF(nChave>=3,AllTrim(UPPER(X[03])) == AllTrim(UPPER(aChave[03])),.T.) }))
			Return idpPED > 0

		ElseIf nArray == 11
			// INDICES -	1 - CDTPDC + EMISDC + SERDC + NRDC
			idpSEL := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[04])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
											IIF(nChave>=2,AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
											IIF(nChave>=3,AllTrim(UPPER(X[02])) == AllTrim(UPPER(aChave[03])),.T.) .AND.;
											IIF(nChave>=4,AllTrim(UPPER(X[03])) == AllTrim(UPPER(aChave[04])),.T.) }))
			Return idpSEL > 0

		ElseIf nArray == 12
			//aIndexes := {"NRLCENT+CDCOMP","CDTRP+SEQTRE+ORIGEM+DESTIN+CDREM+CDDEST","CDTRP+SEQTRE+ORIGEM+DESTIN+CDREM+CDDEST+CDCOMP+CDCLFR+CDTPOP"}
			If idxEnt == 1
				idpENT := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[01])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
											IIF(nChave>=2,AllTrim(UPPER(X[11])) == AllTrim(UPPER(aChave[02])),.T.) }))
			ElseIf idxEnt == 2
				idpENT := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[02])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
											IIF(nChave>=2,AllTrim(UPPER(X[03])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
											IIF(nChave>=3,AllTrim(UPPER(X[04])) == AllTrim(UPPER(aChave[03])),.T.) .AND.;
											IIF(nChave>=4,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[04])),.T.) .AND.;
											IIF(nChave>=5,AllTrim(UPPER(X[06])) == AllTrim(UPPER(aChave[05])),.T.) .AND.;
											IIF(nChave>=6,AllTrim(UPPER(X[07])) == AllTrim(UPPER(aChave[06])),.T.) }))
			ElseIf  idxEnt == 3
				idpENT := (ASCAN(aTabTmp,{|X|	IIF(nChave>=1,AllTrim(UPPER(X[02])) == AllTrim(UPPER(aChave[01])),.T.) .AND.;
											IIF(nChave>=2,AllTrim(UPPER(X[03])) == AllTrim(UPPER(aChave[02])),.T.) .AND.;
											IIF(nChave>=3,AllTrim(UPPER(X[04])) == AllTrim(UPPER(aChave[03])),.T.) .AND.;
											IIF(nChave>=4,AllTrim(UPPER(X[05])) == AllTrim(UPPER(aChave[04])),.T.) .AND.;
											IIF(nChave>=5,AllTrim(UPPER(X[06])) == AllTrim(UPPER(aChave[05])),.T.) .AND.;
											IIF(nChave>=6,AllTrim(UPPER(X[07])) == AllTrim(UPPER(aChave[06])),.T.) .AND.;
											IIF(nChave>=7,AllTrim(UPPER(X[11])) == AllTrim(UPPER(aChave[07])),.T.) .AND.;
											IIF(nChave>=8,AllTrim(UPPER(X[12])) == AllTrim(UPPER(aChave[08])),.T.) .AND.;
											IIF(nChave>=9,AllTrim(UPPER(X[13])) == AllTrim(UPPER(aChave[09])),.T.) }))
			EndIf 
			
			Return idpENT > 0

		EndIf
	EndIf
Return

/*/{Protheus.doc} GFEXFB_DRECLOCK
//TODO Similar ao comando RecLock. Para Array não ha necessidade de fazer tratamento
@author andre.wisnheski
@since 22/06/2015
@version 1.0
@param lTabTmp, Logico, Indica se é tabela temporária ou array
@param cTabTmp, Caracter, Nome da tabela temporia que será manipulada
@param lInsEdt, Logico, Indica Insert (.T.) Edit (.F.)
@type function
/*/
function GFEXFB_DRECLOCK(lTabTmp, cTabTmp, lInsEdt)
	IF lTabTmp
		RecLock(cTabTmp,lInsEdt)
	EndIf
Return

/*/{Protheus.doc} GFEXFB_EMSUNLOCK
//TODO Similar ao comando MsUnLock. Para Array não ha necessidade de fazer tratamento
@author andre.wisnheski
@since 22/06/2015
@version 1.0
@param lTabTmp, Logico, Indica se é tabela temporária ou array
@param cTabTmp, Caracter, Nome da tabela temporia que será manipulada
@type function
/*/
function GFEXFB_EMSUNLOCK(lTabTmp, cTabTmp)
	IF lTabTmp
		MsUnLock(cTabTmp)
	EndIf
Return

/*/{Protheus.doc} GFEXFB_FRECCOUNT
//TODO Similar ao comando RecCount. Retorna a quantidade de registros
@author andre.wisnheski
@since 22/06/2015
@version 1.0
@param lTabTmp, Logico, Indica se é tabela temporária ou array
@param cTabTmp, Caracter, Nome da tabela temporia que será manipulada
@param aTabTmp, Array, Array que deve ser manipulado
@type function
/*/
function GFEXFB_FRECCOUNT(lTabTmp, cTabTmp, aTabTmp)
	IF lTabTmp
		Return (cTabTmp)->(RecCount())
	Else
		Return Len(aTabTmp)
	EndIf
Return

/*/{Protheus.doc} GFEXFB_GRECNO
//TODO Retorna o RecNo Atual da Tabela/Array
@author andre.wisnheski
@since 29/06/2015
@version 
@param lTabTmp, Logico, Indica se é tabela temporária ou array
@param cTabTmp, Caracter, Nome da tabela temporia que será manipulada
@param nArray, Numerico, Código do array que será manipulado
@type function
/*/
function GFEXFB_GRECNO(lTabTmp, cTabTmp, nArray)
	IF lTabTmp
		Return (cTabTmp)->(RecNo())
	Else
		Return GFEXFB_4IDX(nArray,.F.)
	EndIf
Return

/*/{Protheus.doc} GFEXFB_HGOTO
//TODO Simular a função dbGoTo()
@author andre.wisnheski
@since 29/06/2015
@version 
@param lTabTmp, Logico, Indica se é tabela temporária ou array
@param cTabTmp, Caracter, Nome da tabela temporia que será manipulada
@param nArray, Numerico, Código do array que será manipulado
@param nRec, Numerico, Posição que deverá retornar a tabela/array
@type function
/*/
function GFEXFB_HGOTO(lTabTmp, cTabTmp, nArray, nRec)
	IF lTabTmp
		(cTabTmp)->(dbGoTo(nRec))
	Else
		IF nArray == 0
			idpGRU := nRec
		ELSEIF nArray == 1
			idpDOC := nRec
		ELSEIF nArray == 2
			idpSTF := nRec
		ELSEIF nArray == 3
			idpSIM := nRec
		ELSEIF nArray == 4
			idpGRB := nRec
		ELSEIF nArray == 5
			idpTCF := nRec
		ELSEIF nArray == 6
			idpUNC := nRec
		ELSEIF nArray == 7
			idpTRE := nRec
		ELSEIF nArray == 8
			idpITE := nRec
		ELSEIF nArray == 9
			idpCCF := nRec
		ELSEIF nArray == 10
			idpPED := nRec
		ELSEIF nArray == 11
			idpSEL := nRec
		ELSEIF nArray == 12
			idpENT := nRec
		ENDIF 
	EndIf
Return

/*/{Protheus.doc} GFEXFB_IBOTTOM
//TODO Função Similar a DBGOBOTTOM
@author andre.wisnheski
@since 28/07/2015
@version 1.0 
@param  lTabTmp		Indica se é tabela temporária ou array 
@param  cTabTmp 	Nome da tabela temporia que será manipulada
@param  aTabTmp		Array que deve ser manipulado
@param  nArray		Código do array que será manipulado

@type function
/*/
function GFEXFB_IBOTTOM(lTabTmp, cTabTmp, aTabTmp, nArray)
	IF lTabTmp
		(cTabTmp)->(dbGoBottom())
	Else
		IF nArray == 0
			idpGRU := Len(aTabTmp)
		ELSEIF nArray == 1
			idpDOC := Len(aTabTmp)
		ELSEIF nArray == 2
			idpSTF := Len(aTabTmp)
		ELSEIF nArray == 3
			idpSIM := Len(aTabTmp)
		ELSEIF nArray == 4
			idpGRB := Len(aTabTmp)
		ELSEIF nArray == 5
			idpTCF := Len(aTabTmp)
		ELSEIF nArray == 6
			idpUNC := Len(aTabTmp)
		ELSEIF nArray == 7
			idpTRE := Len(aTabTmp)
		ELSEIF nArray == 8
			idpITE := Len(aTabTmp)
		ELSEIF nArray == 9
			idpCCF := Len(aTabTmp)
		ELSEIF nArray == 10
			idpPED := Len(aTabTmp)
		ELSEIF nArray == 11
			idpSEL := Len(aTabTmp)
		ELSEIF nArray == 12
			idpENT := Len(aTabTmp)
		ENDIF 
	ENDIF
Return
/*/{Protheus.doc} GFEXFB_JCLONE
@author siegklenes.beulke
@since 28/07/2015
@version 1.0
@description Clona um array, mantendo a referência entre os campos, sendo possível reordenar sem afetar o original, mas afetando quando o conteúdo de um campo é alterado 
@param  aArray		aArray a ser clonado por referencia

@type function
/*/
Function GFEXFB_JCLONE(aArray)
Local nX
Local aRet := {}
For nX := 1 To Len(aArray)
	aAdd(aRet,@aArray[nX])
Next nX
Return aRet
/* comitado */