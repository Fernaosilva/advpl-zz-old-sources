#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA755.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA755
Grava Informacoes da reducao Z enviada pelo POS

@param cWebService	WebService para a importacao                 
@param cMetodo 		Metodo para a importacao                         
@param cXML 		XML que ira gerar o cadastro
@param aMatriz 		Array com os campos para processamento
@param cXML 		String XML de processamento
@param cMensagem	Mensagem de erro no processo.                  

@author Leandro.Moura
@since 03/04/2014
@version P11.80
*/
//-------------------------------------------------------------------		
Function LOJA755(cWebService, cMetodo, oXML, aMatriz,cXML, cMensagem)

Local aArea			:= GetArea()   				// Armazena ultima area utilizada
Local aRedZ			:= {}		 				// Array com os dados da redução Z
Local dDTMovto		:= CtoD("")	   				// Data real de movimento
Local cFilSF1		:= ""						// Filial da tabela SFI
Local cCOOIni		:= ""		  	  			// Numero inicial do cupom da data do movimento
Local cPafMD5		:= ""		   				// Chave MD5
Local cPDV			:= ""						// Numero do PDV
Local nGtIni      	:= 0          				// Contador do Grande Total (ECF)
Local nTamFICRO		:= TamSx3("FI_CRO")[1]		// Tamanho do campo FI_CRO

ConOut("[LOJA755] - " + STR0001 ) 	// "Iniciando processamento..." 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento das informacoes e montagem do array com a Reducao Z ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("Lj160AjusC")
	cNumRedZ 	:= Lj160AjusC(aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_NUMREDZ"} )][2])
Else
	cNumRedZ 	:= StaticCall(LOJA160,Lj160AjusC,aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_NUMREDZ"} )][2])
EndIf

cDocFin		:= RemoveASC0(aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_NUMFIM"	} )][2]	 )

cPDV		:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_PDV"		} )][2]
cPDV		:= Pad(cPDV,TamSX3( "FI_PDV")[1])

cQtdAliq	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_NCRED"	} )][2]
cQtdAliq	:= AllTrim( SubStr(cQtdAliq,;
				   		IIf( (Len(cQtdAliq) - nTamFICRO) < 0,	1, (Len(cQtdAliq) - nTamFICRO) + 1 ),;
						Len(cQtdAliq)) )
						
cFilSF1		:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_FILIAL"	} )][2]
dDTMovto	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_DTMOVTO"	} )][2]
cCOOIni	  	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_NUMINI"	} )][2]
nGtIni      := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_GTINI"		} )][2]

aRedZ := { 	dDTMovto																,;		// [1]  Data do movimento
			cPDV																	,;		// [2]  Numero do ECF
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_SERPDV"	} )][2]	,;		// [3]  Serie do ECF
			cNumRedZ																,;		// [4]  Numero da Reducao
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_GTFINAL" 	} )][2]	,;		// [5]  GT Final
			cCOOIni																	,;		// [6]  Numero Doc. Inicial
			cDocFin																	,;		// [7]  Numero Doc. Final
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_CANCEL"	} )][2]	,;		// [8]  Valor do Cancelamento
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_VALCON"	} )][2]	,;		// [9]  Valor Contabil
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_DESC"		} )][2]	,;		// [10] Desconto
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_SUBTRIB"	} )][2]	,;		// [11] Nao tributado - Substituicao Trib.
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_ISENTO"	} )][2]	,;		// [12] Nao tributado - Isento
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_NTRIB"	} )][2]	,;		// [13] Nao tributado
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_DTREDZ"	} )][2]	,;		// [14] Data Reducao Z
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_COO"		} )][2]	,;		// [15] Contador Ordem de Operacao
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_OUTROSR"	} )][2]	,;		// [16] Outros Recebimentos
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_NCREDA"	} )][2]	,;		// [17] Contador de Ordem de Reinicio
			cQtdAliq																,;		// [18] Qtd. aliquotas programadas
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_IVANCC"	} )][2]	,;		// [19] Valor desconto de ISS
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_IINTNCC"	} )][2]	,;		// [20] Valor cancelamento de ISS
			aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "FI_PERCNCC"	} )][2]	 }		// [21] Todas as Aliquotas e seus valores

ConOut("[LOJA755] - " + STR0002 ) 	// "Gravando a redução Z no sistema..." 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para gravacao da Reducao Z ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lj160Grv(dDTMovto,cCOOIni,nGtIni,aRedZ,,,,,cPafMD5,cFilSF1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se gravou a Reducao Z ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SFI")
SFI->( dbSetOrder(1) )		//FI_FILIAL+DTOS(FI_DTMOVTO)+FI_PDV+FI_NUMREDZ
If !SFI->( dbSeek( cFilSF1 +  Dtos(dDTMovto) + cPDV  + cNumRedZ ) )
	cMensagem := STR0003		// "Nao foi possivel gravar a reducao Z."

	ConOut("[LOJA755] - " + cMensagem )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera log de erro na tabela MEZ ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ741LgEr(.T., AllTrim(cWebService), AllTrim(cMetodo), "", cMensagem)

Else
	ConOut("[LOJA755] - " + STR0004  ) 	// "Redução Z incluída com sucesso."
EndIf

ConOut("[LOJA755] - " + STR0005 ) 	// "Fim de processamento." 

RestArea(aArea)

Return

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA755
Tratamento da filial da SFI enviada no XML de integracao

@param cFilXML	Filial enviada no XML

@author Leandro.Moura
@since 04/04/2014
@version P11.80
*/
//-------------------------------------------------------------------		
Function LJ755Fil(cFilXML,cAlias)

Local cRet		:= ""					// Variavel de retorno
Local cFWXFil	:= FWXFilial(cAlias)	// Filial da tabela no sistema

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso a tabela seja exclusiva e a filial do XML estiver em branco ou  ³
//³Caso a tabela seja compartilhada e a filial do XML estiver preenchida³
//³Assume filial do sistema                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( !Empty(cFWXFil) .AND. Empty(cFilXML) ) .OR. ( Empty(cFWXFil) .AND. !Empty(cFilXML) )
	cRet := cFWXFil 
Else
	cRet := cFilXML 
EndIf

Return cRet
