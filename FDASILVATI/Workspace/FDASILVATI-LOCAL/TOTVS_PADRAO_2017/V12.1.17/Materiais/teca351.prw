#include "TECA351.CH"
#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH'  

#DEFINE VAL_MAT		1
#DEFINE VAL_VERBA		2
#DEFINE VAL_VALOR		3
#DEFINE VAL_QTDTOT	4
#DEFINE VAL_QTDMIN	5
#DEFINE VAL_TIPOVERB	6
#DEFINE VAL_FILIAL	7
#DEFINE VAL_CCUSTO	8
#DEFINE VAL_AB9RECNO	9
#DEFINE VAL_PROCESSO	10

//-------------------------------------------------------------------
/*/{Protheus.doc} TECA351()
Chamada de menu. Envio de Beneficio ao RH
@author Vendas CRM
@since 20/02/2013
/*/
//-------------------------------------------------------------------- 
Function TECA351()

If Pergunte("TECA351A", .T.)
	If MV_PAR08 == 1
		Processa( { || At351Init() }, STR0004, STR0003, .F.)
	ElseIf MsgNoYes( STR0014, STR0015 )  // "A opção de exclusão removerá os lançamentos de todos os funcionários alocados no contrato no período e inclusive as edições feitas pelo RH. Deseja prosseguir?" ### "Exclusão de Lançamentos"
		Processa( { || At351Excl() }, STR0004, STR0016, .F.)
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} At351Init()
Inicializador do processo de envio de beneficio ao RH
@author Vendas CRM
@since 20/02/2013
/*/
//-------------------------------------------------------------------- 
Function At351Init( )
Local cAlias 		:= ''
Local aValores	:= {} //acumulador dos beneficios por funcionario/verba
Local nPosBenefi	:= 0 //posicao do beneficio no array aValores (auxiliar para fazer o agrupamento dos valores por atendente/verba
Local nValorBenef	:= 0 //axiliar - para calcular o valor do beneficio a ser pago (baseado na verba)
Local nFator		:= 0 //auxiliar - multiplicador (dias ou horas) para calcular o valor do beneficio
Local aBenefPagar	:= {} //beneficios que serao pagos
Local aRetirados	:= {} //beneficios que nao atingiram a qtde minima para serem pagos
Local cRetorno	:= ''
Local nPerc 	:= 100 // valor percentual a considerar do valor da verba
Local cCusto := ""//Centro de Custo
Local cCodPer 	:= MV_PAR05
Local cCodPag 	:= MV_PAR06
Local cCodRot 	:= MV_PAR07
Local lGCT 		:= .T.
Local aAtdDias 	:= {}  // lista com os dia já calculados para as a verbas por dia formato { filial, mat, { dDia1, dDia2, ... , dUltDia } }
Local nPosAtd 	:= 0
Local nPosDia 	:= 0

//----------------------------------------------------------------------------------------------
// Estrutura do aValores
// [n]
// [n][1] - matricula do funcionario
// [n][2] - codigo da verba do beneficio
// [n][3] - valor acumulado (total) do beneficio
// [n][4] - qtde acumulado (dias ou horas) trabalhadas do atendente - necessaria para validar qtde min para pagar o beneficio
// [n][5] - qtde minima exigida para pagar o beneficio da verba 
//----------------------------------------------------------------------------------------------
// Bloqueada a opção para contrato de manutenção do field service
cAlias := At351Qry( 2, .T. )

DbSelectArea(cAlias)
If (cAlias)->(EOF()) 
	MSGALERT( STR0006, STR0005)//"Benefícios do Contrato"//"Não há benefício a enviar"
Else
	
	While !(cAlias)->(EOF())
	
		//------------------------------------------------------------------
		//Calcula valor a ser pago
		//-------------------------------------------------------------------
		If (cAlias)->RV_TIPO == "H" //verba por hora
			nFator 		:= HoraToInt((cAlias)->AB9_TOTFAT) 
		ElseIf  (cAlias)->RV_TIPO == "D" //verba por dia 
			// avaliar a qtde de dias na diferença e se ele já foi considerado
			// esse formato pode acabar gerando um dia de diferença nos benefícios quando existir turnos que usem a madrugada como horário de trabalho e intervalos
			If ( nPosAtd := aScan( aAtdDias, {|x| x[1] == (cAlias)->RA_FILIAL .And. x[2] == (cAlias)->RA_MAT .And. x[3] == (cAlias)->TFF_COD } ) ) > 0
				
				// caso encontre o atendente, verifica se o dia já foi calculado
				If ( nPosDia := aScan( aAtdDias[nPosAtd, 4], {|x| x == (cAlias)->AB9_DTINI } ) ) == 0
					// adiciona somente o dia
					aAdd( aAtdDias[nPosAtd, 4], (cAlias)->AB9_DTINI )
				Else
					// quando encontra o dia, o fator é zero para não calcular
					nFator := 0
				EndIf
			Else
				nFator 		:= ((cAlias)->AB9_DTFIM - (cAlias)->AB9_DTINI) + 1
				
				// adiciona a informação do atendente e dia calculado no array
				aAdd( aAtdDias, { (cAlias)->RA_FILIAL, (cAlias)->RA_MAT, (cAlias)->TFF_COD, { (cAlias)->AB9_DTINI } } )
			EndIf
		ElseIf  (cAlias)->RV_TIPO == "V" //verba por valor (paga uma vez só no processamento todo) 
			nFator 		:= 1
		EndIf
		
		//------------------------------------------------------------------
		//  caso o percentual seja zero, considera o valor integral da verba 
		//-------------------------------------------------------------------
		If (cAlias)->RV_PERC != 0
			 nPerc := (cAlias)->RV_PERC / 100
		Else
			nPerc := 100
		EndIf
		
		nValorBenef := (cAlias)->ABP_VALOR * nFator * nPerc
		
		//-----------------------------------------------------------------------------------------------------
		//Verifica se ja foi incluido no aValores algum valor de beneficio da mesma verba para o funcionario
		//-----------------------------------------------------------------------------------------------------
		nPosBenefi := AScan(aValores, {|x| AllTrim(x[1]) == AllTrim((cAlias)->RA_MAT) .AND. Alltrim(x[2]) == Alltrim((cAlias)->RV_COD) } ) 
		
		//------------------------------------------------------------------
		//Adiciona os valores totais no aValores
		//-------------------------------------------------------------------
		If nPosBenefi == 0 //Se ainda nao tiver a verba para o atendente, adiciona no aValores
			cCusto := If(!lGCT,(cAlias)->AAH_CCUSTO,(cAlias)->ABS_CCUSTO)
			
			If Empty(cCusto)
				cCusto := (cAlias)->RA_CC//por padrão pega centro de custo do funcionário
			EndIf
			AADD(aValores, {(cAlias)->RA_MAT, (cAlias)->RV_COD, nValorBenef, nFator ,(cAlias)->ABP_QTDMIN, (cAlias)->RV_TIPO , (cAlias)->RA_FILIAL, cCusto, {(cAlias)->AB9RECNO} ,(cAlias)->RA_PROCES})
		Else
			If (cAlias)->RV_TIPO <> "V" //Se ja tiver a verba para o atendente (e a verba nao for do tipo "valor"), soma o valor ao que ja tem no aValores	 
				aValores[nPosBenefi][VAL_VALOR] += nValorBenef
				aValores[nPosBenefi][VAL_QTDTOT] += nFator
			EndIf
			Aadd(aValores[nPosBenefi][VAL_AB9RECNO], (cAlias)->AB9RECNO)
		EndIf
	
		(cAlias)->(DbSkip())
	End
	
	//valida beneficios abaixo da qtde minima para pagamento
	At351ValMin(aValores, @aBenefPagar)
	
	//envia beneficios ao RH
	cRetorno := At351EnvRH(aBenefPagar,cCodPer,cCodRot,cCodPag)
	
	//Cria log com o retorno do envio e com os beneficios que nao atingiram a quantidade mínima para pagamento
	At351Log(cRetorno)
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} At351Qry()
Gera a tabela temporaria para trazer os beneficios a serem enviados ao RH
@author Vendas CRM
@since 20/02/2013
@return 	Caracter, Identificação da tabela temporária com o resultado da query.
@param 		nOpcao, numérico, define qual tipo de contrato usar 1=Manut. Field Service, 2=GCT.
@param 		lEnvia, lógico, define se o processamento é para enviar (verdadeiro) ou excluir (falso).
/*/
//-------------------------------------------------------------------- 
Function At351Qry( nOpcao, lEnvia )

Local cAlias		:= GetNextAlias()
Local dDataIni		:= MV_PAR03
Local dDataFim 		:= MV_PAR04
Local cDataExp 		:= "%AB9.AB9_DTINI >='" + DtoS(dDataIni) + "' AND AB9.AB9_DTINI <= '" + DtoS(dDataFim) + "'%"
Local cContrGct	:= '%%'
Local cPerg		:=	"TECA351A"
Local cSitBenEnv := 'F'
Local cCusto 	:= ""

Default nOpcao := 1
Default lEnvia := .T.

If !lEnvia
	cSitBenEnv := 'T'
EndIf

If nOpcao == 1
	cCusto 	:= "%AAH.AAH_CCUSTO%"
	cOrigem	:= "%%"
	cExpCon	:= "%ABQ.ABQ_CONTRT||ABQ.ABQ_ITEM%"
	cEntida	:= '2'
	cJoinContr	:= "%JOIN "+RetSqlName("ABP")+" ABP ON (ABP.ABP_FILIAL='"+xFilial("ABP")+"' AND ABQ.ABQ_CONTRT = ABP.ABP_COD AND ABQ.ABQ_PRODUT = ABP.ABP_CODPRO AND ABP.D_E_L_E_T_= ' ')"+;
					"JOIN "+RetSqlName("AAH")+" AAH ON (AAH.AAH_FILIAL='"+xFilial("AAH")+"' AND AAH.AAH_CONTRT = ABQ.ABQ_CONTRT AND AAH.D_E_L_E_T_= ' ')%" 
Else
	cCusto 	:= "%ABS.ABS_CCUSTO%"
	cOrigem	:= "% ABQ.ABQ_ORIGEM = 'CN9' AND %"
	cExpCon	:= "%ABQ.ABQ_CONTRT||ABQ.ABQ_ITEM||ABQ.ABQ_ORIGEM%"
	cEntida	:= ''
	cJoinContr	:= "%JOIN "+RetSqlName("CN9")+" CN9 ON (CN9.CN9_FILIAL='"+xFilial("CN9")+"' AND CN9.CN9_NUMERO = ABQ.ABQ_CONTRT AND CN9.D_E_L_E_T_= ' ') "+;
					"JOIN "+RetSqlName("TFF")+" TFF ON (TFF.TFF_FILIAL=ABQ.ABQ_FILTFF AND TFF.TFF_COD=ABQ.ABQ_CODTFF AND TFF.TFF_CONTRT = CN9.CN9_NUMERO AND TFF.D_E_L_E_T_= ' ') "+;
					"JOIN "+RetSqlName("ABP")+" ABP ON (ABP.ABP_FILIAL='"+xFilial("ABP")+"' AND ABP.ABP_ITRH = TFF.TFF_COD AND ABP.D_E_L_E_T_= ' ') "+;
				   	"JOIN "+RetSqlName("TFL")+" TFL ON (TFL.TFL_FILIAL='"+xFilial("TFL")+"' AND TFL.TFL_CODIGO = TFF.TFF_CODPAI AND TFL.D_E_L_E_T_= ' ') "+;
				   	"JOIN "+RetSqlName("ABS")+" ABS ON (ABS.ABS_FILIAL='"+xFilial("ABS")+"' AND ABS.ABS_LOCAL = TFL.TFL_LOCAL AND ABS.D_E_L_E_T_= ' ')%"
EndIf	

If nOpcao == 2	
	cMvpar1	:= ALLTRIM(MV_PAR01)
	cMvpar2	:= ALLTRIM(MV_PAR02)	

	cContrGct := "%CN9.CN9_NUMERO >='" + %exp:cMvpar1% + "' AND CN9.CN9_NUMERO <= '" + %exp:cMvpar2% + "' AND %"
EndIf
	
BeginSQL alias cAlias
	Column AB9_DTINI as Date
	Column AB9_DTFIM as Date
	
SELECT
	SRA.RA_FILIAL,
	SRA.RA_MAT,
	SRA.RA_PROCES,
	SRA.RA_CC,
	%exp:cCusto%, 
	SRV.RV_COD, 
	SRV.RV_TIPO, 
	SRV.RV_PERC,
	ABP.ABP_VALOR,
	ABP.ABP_QTDMIN, 
	ABP.ABP_CODPRO, 
	AB9.AB9_TOTFAT, 
	AB9.AB9_DTINI, 
	AB9.AB9_DTFIM, 
	AB9.AB9_HRINI, 
	AB9.AB9_HRFIM,
	AB9.R_E_C_N_O_ AB9RECNO,
	TFF.TFF_COD
		
FROM 
	%table:AB9% AB9
JOIN 
	%table:ABB% ABB ON (ABB.ABB_FILIAL=%xfilial:ABB% AND ABB.ABB_CODIGO = AB9.AB9_ATAUT AND ABB.%notDel%)
JOIN 
	%table:AA1% AA1 ON (AA1.AA1_FILIAL=%xfilial:AA1% AND AA1.AA1_CODTEC = ABB.ABB_CODTEC AND AA1.%notDel%)
JOIN
	%table:SRA% SRA ON (SRA.RA_FILIAL=%xfilial:SRA% AND SRA.RA_MAT = AA1.AA1_CDFUNC AND SRA.%notDel%) 
JOIN	
	%table:ABQ% ABQ ON (ABQ.ABQ_FILIAL=%xfilial:ABQ% AND %exp:cExpCon% = ABB.ABB_IDCFAL AND %exp:cOrigem% ABQ.%notDel%) 

%exp:cJoinContr%	
	 
JOIN	
	%table:SRV% SRV ON (SRV.RV_FILIAL=%xfilial:SRV% AND SRV.RV_COD = ABP.ABP_VERBA AND SRV.%notDel%) 
WHERE
		AB9.AB9_FILIAL = %xfilial:AB9%
	AND
		AB9.%notDel%
	AND
		(AB9_ATAUT IS NOT NULL AND AB9_ATAUT != %exp:Space(TamSX3("AB9_ATAUT")[1])%)
	AND
		AB9.AB9_BENENV = %Exp:cSitBenEnv%
	AND 
		%exp:cContrGct%
		ABP_ENTIDA = %exp:cEntida%
	AND
		%exp:cDataExp%
	ORDER BY RA_FILIAL, RA_MAT
		
EndSql

Return cAlias


//-------------------------------------------------------------------
/*/{Protheus.doc} At351ValMin()

Trata o Array base retirando os registros que estiverem abaixo do valor mínimo

@param aValores , array, Acumulador de beneficios
@param aBenef , array, array com apenas os beneficios a serem pagos (removido os que nao atingiram a qtdemin)
@todo separar os registros retirados para guardar em log
    
@author Vendas CRM
@since 20/02/2013
/*/
//-------------------------------------------------------------------- 
Function At351ValMin(aValores, aBenef)
Local nI := 0

//beneficios do aBenef serao pagos
//beneficios do aRetirados nao serao pagos, mas serao logados para consulta

For nI := 1 to Len(aValores)
	
	//se a verba for do tipo "valor" ou se a quantidade minima para pagamento for atingida, separa nos registros a pagar 
	If aValores[nI][VAL_TIPOVERB] == "V" .OR. aValores[nI][VAL_QTDTOT] >= aValores[nI][VAL_QTDMIN]
		Aadd(aBenef,aValores[nI])
	EndIf
Next

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} At351EnvRH()

Envia os beneficios ao RH

@param aBenefPagar array, Apenas os beneficios a serem pagos (removido os que nao atingiram a qtdemin)
@return mensagem de erro na inclusao dos beneficios ao rh 
    
@author Vendas CRM
@since 20/02/2013
/*/
//-------------------------------------------------------------------- 
Function At351EnvRH(aBenefPagar,cCodPer,cCodRot,cCodPag)
Local cRet			:= ''
Local aCabec    	:= {}
Local aItens    	:= {}
Local aItensFinal	:= {}
Local nI			:= 0
Local nJ			:= 0
Local cUltMat		:= ''
Local lErro		:= .F.
Local lInclusao	:= .T.

Private lGPEA011 := .T.
PRIVATE lMsErroAuto := .F.

//obs: aBenefPagar esta ordenado por Filial, Matricula

For nI := 1 to Len(aBenefPagar)

	cUltMat := aBenefPagar[nI][VAL_MAT]
	nPosFunc := AScan(aCabec, {|x| AllTrim(x[2]) == AllTrim(aBenefPagar[nI][VAL_MAT]) } ) 
	
	If nPosFunc == 0 //Inclui o funcionario no aCabec apenas uma vez
		Aadd(aCabec,{"RA_FILIAL" 	, aBenefPagar[nI][VAL_FILIAL], Nil  })		
		aadd(aCabec,{"RA_MAT" 		, aBenefPagar[nI][VAL_MAT], Nil  })
		Aadd(aCabec,{"CPERIODO"		, cCodPer, Nil })
		Aadd(aCabec,{"CROTEIRO"		, cCodRot, Nil })
		Aadd(aCabec,{"CNUMPAGTO"	, cCodPag, Nil })
	End
	aItens := {} 
	Aadd(aItens,{"RGB_FILIAL"	,	xFilial("RGB")				,	Nil })
	Aadd(aItens,{"RGB_MAT"		,	aBenefPagar[nI][VAL_MAT]		,	Nil })
	Aadd(aItens,{"RGB_PD"  		,	aBenefPagar[nI][VAL_VERBA]	,	Nil })
	Aadd(aItens,{"RGB_TIPO1" 	,	"V"								,	Nil })
	Aadd(aItens,{"RGB_VALOR"	,	At351BenVa( aBenefPagar[nI], cCodPer, cCodRot, cCodPag, @lInclusao)/*aBenefPagar[nI][VAL_VALOR]*/	,	Nil })
	Aadd(aItens,{"RGB_CC"		,	aBenefPagar[nI][VAL_CCUSTO]	,	Nil })
	Aadd(aItens,{"RGB_SEMANA"	,	cCodPag	,	Nil })
	Aadd(aItensFinal, aItens)
 
	//roda o ExecAuto para cada funcionario diferente. Agrupa os dados nos arrays aCabec e aItensFinal e processa cada funcionario
	//executa esse processo quando for o ultimo registro de um determinado funcionario (olha o próximo -> nI+1)
	If (nI == Len(aBenefPagar)) .OR. (!Empty(cUltMat) .AND. (cUltMat <> aBenefPagar[nI+1][VAL_MAT]))
		
		MsExecAuto({|w,x,y,z| GPEA580(w,x,y,z)} , nil ,aCabec,aItensFinal,IIF(lInclusao,3,4) ) // 3 - Inclusão, 4 - Alteração, 5 - Exclusão
		
		//limpa arrays para guardar os dados do proximo funcionario
		aCabec 		:= {}
		aItensFinal	:= {}
		lInclusao 		:= .T.
		
		If lMsErroAuto     
			lMsErroAuto := .F.
			lErro := .T.
			cRet += STR0008 + aBenefPagar[nI][VAL_MAT] + STR0007 + aBenefPagar[nI][VAL_VERBA] + CRLF//" - Verba: "//"Matrícula: "
		Else
			//Marca os atendimentos de OS processados
			DbSelectArea("AB9")
			For nJ := 1 to Len(aBenefPagar[nI][VAL_AB9RECNO])
				DbGoTo(aBenefPagar[nI][VAL_AB9RECNO][nJ])
				If RecLock("AB9", .F.)
					REPLACE AB9_BENENV	WITH .T.
					AB9->(MsUnlock())
				EndIf 	
			Next
		EndIf
	EndIf
Next 

If lErro
	cRet+= CRLF + CRLF + MostraErro(STR0009)//"beneficio"
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} At351Log()

Exibe mensagem na finalização do envio

@param cTexto , caractere, mensagem de erro recebida

@todo implementar um controle de logs para facilitar identificação de problemas nos cadastros
    
@author Vendas CRM
@since 20/02/2013
/*/
//-------------------------------------------------------------------- 
Function At351Log(cTexto)
Local cMsg := ''
Local cTitulo := ''

If Empty(cTexto)
	//Registros enviados para o RH com sucesso
	cMsg :=  STR0010//"Registros enviados para o RH com sucesso!"
	cTitulo :=  STR0011 //"Processamento concluído"
	
Else
	//Cria arquivo de Log
	TxLogFile("BenefErro",cTexto)

	//Ocorreram erros no processamento .....
	cMsg := STR0012 + CRLF + CRLF + cTexto//"Ocorreram erros no processamento. "
	
	cTitulo := STR0013 //"Ocorreram erros"
EndIf

MSGALERT( cMsg, cTitulo )

Return

/*/{Protheus.doc} At351BenVa
@author Vendas CRM
@since 19/09/2014
@version 1.0
@param aBenefPagar, array
@param cCodPer, character
@param cCodRot, character
@param cCodPag, character
ADMIN	@param lInclusao
@return Valor
/*/
Function At351BenVa(aBenefPagar,cCodPer,cCodRot,cCodPag,lInclusao)
Local nValor  	:= aBenefPagar[VAL_VALOR]
Local cFilAux 	:= aBenefPagar[VAL_FILIAL] 
Local cMatricula	:= aBenefPagar[VAL_MAT]
Local cVerba		:= aBenefPagar[VAL_VERBA] //pd
Local cCentroC	:= aBenefPagar[VAL_CCUSTO]
Local cProcesso	:= aBenefPagar[VAL_PROCESSO]

dBSelectArea("RGB")
dbSetorder(8) // RGB_FILIAL + RGB_PD + RGB_PROCES + RGB_PERIOD + RGB_ROTEIR + RGB_MAT
If dbSeek(cFilAux+cVerba+cProcesso+cCodPer+cCodRot+cMatricula)
	nValor += RGB->RGB_VALOR
	lInclusao := .F.
EndIf

Return nValor

/*/{Protheus.doc} At351Excl
@description 	Realiza a exclusão dos lançamentos dos atendentes que tiveram agenda nos contratos dentro do período informado.
@author 		josimar.assuncao
@since 			01.06.2017
@version 		12
/*/
Function At351Excl()
Local cTmpAgAB9 	:= ""
Local aAgentes 		:= {}
Local lRet 			:= .T.
Local nI 			:= 0
Local cCodPer 		:= MV_PAR05
Local cCodPag 		:= MV_PAR06
Local cCodRot 		:= MV_PAR07
Local cRet 			:= ""
Local nPosAtd 		:= 0
Local nPosVerba 	:= 0

cTmpAgAB9 := At351Qry( 2, .F. /*lEnvia*/ )

If (cTmpAgAB9)->( EOF() )
	MsgAlert( STR0006, STR0017 ) //"Benefícios do Contrato" ### "Não há benefícios para excluir."
Else

	DbSelectArea("AB9")
	AB9->( DbSetorder( 1 ) )  // AB9_FILIAL + AB9_NUMOS + AB9_CODTEC + AB9_SEQ

	Begin Transaction

	While (cTmpAgAB9)->( !EOF() )
		
		// Guarda os atendentes que terão as informações excluídas
		If ( nPosAtd := ( aScan( aAgentes, {|x| x[1] == (cTmpAgAB9)->RA_FILIAL .And. x[2] == (cTmpAgAB9)->RA_MAT } ) ) ) == 0
			aAdd( aAgentes, { (cTmpAgAB9)->RA_FILIAL, (cTmpAgAB9)->RA_MAT, ;
								{ { If( Empty((cTmpAgAB9)->ABS_CCUSTO), (cTmpAgAB9)->ABS_CCUSTO, (cTmpAgAB9)->RA_CC ), ;
										(cTmpAgAB9)->RV_COD, ;
										(cTmpAgAB9)->RV_TIPO } } } )
		Else
			If ( nPosVerba := ( aScan( aAgentes[nPosAtd,3], {|x| x[2]==(cTmpAgAB9)->RV_COD } ) ) ) == 0
				aAdd( aAgentes[nPosAtd,3], { If( Empty((cTmpAgAB9)->ABS_CCUSTO), (cTmpAgAB9)->ABS_CCUSTO, (cTmpAgAB9)->RA_CC), ;
												(cTmpAgAB9)->RV_COD, ;
												(cTmpAgAB9)->RV_TIPO } )
			EndIf
		EndIf
		
		// Posiciona na AB9 e devolve o flag para permitir o reenvio
		AB9->( DbGoTo( (cTmpAgAB9)->AB9RECNO ) )
		RecLock("AB9", .F.)
			REPLACE AB9_BENENV	WITH .F.
		AB9->(MsUnlock())
		
		(cTmpAgAB9)->( DbSkip() )
	End

	// Remove os lançamentos dos atendentes
	For nI := 1 To Len( aAgentes )
		lRet := lRet .And. At351ExcRh( aAgentes[nI,1], aAgentes[nI,2], cCodPer, cCodRot, cCodPag, aAgentes[nI,3], @cRet )
	Next nI

	If !lRet 
		DisarmTransaction()
		Break
	EndIf

	End Transaction

	If lRet
		MsgInfo( STR0018, STR0019 )  // "Processamento finalizado com sucesso." ### "Exclusão"
	Else
		MsgAlert( cRet, STR0020 )  // "Erro no processamento"
	EndIf

EndIf

Return

/*/{Protheus.doc} At351ExcRh
@description 	Chama a execauto para exclusão dos lançamentos no RH.
@author 		josimar.assuncao
@since 			01.06.2017
@version 		12
@return 		Lógico, indica se a exclusão dos lançamentos aconteceu com sucesso.
@param 			cFilMat, Caracter, código da filial da matrícula a ter o conteúdo excluído.
@param 			cAtdMat, Caracter, matrícula do atendente para exclusão do conteúdo.
@param 			cCodPer, Caracter, código do período para a exclusão dos dados.
@param 			cCodRot, Caracter, código do roteiro para a exclusão dos dados.
@param 			cCodPag, Caracter, sequência de pagamento para a exclusão dos dados.
/*/
Static Function At351ExcRh( cFilMat, cAtdMat, cCodPer, cCodRot, cCodPag, aInfoVerba, cRet )
Local lRet 			:= .T.
Local aCabec 		:= {}
Local aItens 		:= {}
Local aItensFinal 	:= {}
Local nI 			:= 0
Local cFilRGB 		:= xFilial("RGB", cFilMat)

Private lGPEA011 	:= .T.
Private lMsErroAuto 	:= .F.

cRet := ""

DbSelectArea("SRA")
SRA->( DbSetorder( 1 ) )  // RA_FILIAL + RA_MAT

DbSelectArea("RGB")
RGB->( DbSetorder( 6 ) )  // RGB_FILIAL + RGB_MAT + RGB_PERIOD + RGB_ROTEIR + RGB_SEMANA + RGB_PD

If SRA->( DbSeek( cFilMat + cAtdMat ) ) .And. ;
	RGB->( DbSeek( cFilRGB + cAtdMat + cCodPer + cCodRot + cCodPag ) )

	Aadd(aCabec,{"RA_FILIAL", 	cFilMat, 	Nil })		
	aadd(aCabec,{"RA_MAT", 		cAtdMat, 	Nil })
	Aadd(aCabec,{"CPERIODO", 	cCodPer, 	Nil })
	Aadd(aCabec,{"CROTEIRO", 	cCodRot, 	Nil })
	Aadd(aCabec,{"CNUMPAGTO", 	cCodPag, 	Nil })

	aItens := {} 
	While RGB->( !EOF() ) .And. RGB->RGB_FILIAL == cFilRGB .And. RGB->RGB_MAT == cAtdMat .And. ;
		RGB->RGB_PERIOD == cCodPer .And. RGB->RGB_ROTEIR == cCodRot .And. RGB->RGB_SEMANA == cCodPag

		Aadd(aItens,{"RGB_FILIAL", 	cFilRGB, 			Nil })
		Aadd(aItens,{"RGB_MAT", 	cAtdMat, 			Nil })
		Aadd(aItens,{"RGB_PERIOD", 	cCodPer, 			Nil })
		Aadd(aItens,{"RGB_ROTEIR", 	cCodRot, 			Nil })
		Aadd(aItens,{"RGB_SEMANA", 	cCodPag, 			Nil })
		Aadd(aItens,{"RGB_CC", 		RGB->RGB_CC, 		Nil })
		Aadd(aItens,{"RGB_PD", 		RGB->RGB_PD, 		Nil })
		Aadd(aItens,{"RGB_TIPO1", 	RGB->RGB_TIPO1, 	Nil })
		Aadd(aItens,{"RGB_VALOR", 	RGB->RGB_VALOR, 	Nil })

		RGB->( DbSkip() )
	
	End
	// Copia para o formato de linhas correto
	Aadd(aItensFinal, aItens)
	
	// Processa a exclusão no RH
	MsExecAuto({|w,x,y,z| GPEA580(w,x,y,z)} , nil ,aCabec, aItensFinal, 5 ) // 3 - Inclusão, 4 - Alteração, 5 - Exclusão
	
	If lMsErroAuto
		lMsErroAuto := .F.
		lRet := .F.
		cRet += STR0008 + cFilMat + "/" + cAtdMat + CRLF  // "Matrícula: "
		cRet += CRLF + CRLF + MostraErro(STR0009)//"beneficio"
	EndIf
EndIf

Return lRet