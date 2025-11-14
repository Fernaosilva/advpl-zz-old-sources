#INCLUDE "TECXFUNA.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE 'FWMVCDEF.CH'    
           
#DEFINE T_ENTIDADE		1
#DEFINE T_INDICE		2
#DEFINE T_CHAVE			3

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TxEntPerm()

Retorna as entidades permitidas para agendamento no sigatec, tabela ABB

@return ExpC: Entidades permitidas para agendamento. Ex: AB6|AB7|AAT
/*/
//--------------------------------------------------------------------------------------------------------------------
Function TxEntPerm() 
Return "AAT|AB6|AB7"

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TxEntABB()

@param cEntidade Parametro Opcional. Código da Entidade de Agendamento (X2_CHAVE). Quando informado retornara apenas os dados daquela entidade. 

Funcao utilizada para montar o array das entidades de agendamento do sigatec.
Retornara informacoes de indice e chava utilizada para todas as entidades que for permitido realizar agendamento via ABB

@return ExpA: Entidades de agendamento. Ex: aEntidad[1][T_ENTIDADE], aEntidad[1][T_INDICE], aEntidad[1][T_CHAVE]
/*/
//--------------------------------------------------------------------------------------------------------------------
Function TxEntABB(cEntidade) 
	
Local nX		:= 1
Local aEntPerm	:= StrTokArr(TxEntPerm(),"|")
Local aArea		
Local aAreaSX2	
Local aAreaSIX
Local nPos
Local aRet

Default cEntidade	:= ""	

Static aEntidade	:= {} //Dados das Entidades

If Len(aEntidade) == 0
	aArea		:= GetArea()
	aAreaSX2	:= SX2->(GetArea())
	aAreaSIX	:= SIX->(GetArea())
	
	For nX := 1 To Len(aEntPerm)							
		SIX->(DbSeek(aEntPerm[nX]))
		AAdd(aEntidade,{aEntPerm[nX],1,SIX->CHAVE}) //Ordem conforme defines
	Next nX		
	
	RestArea(aAreaSX2)
	RestArea(aAreaSIX)
	RestArea(aArea)    
EndIf

If !Empty(cEntidade) .AND. Len(aEntidade) > 0
	If (nPos := aScan(aEntidade,{|x| x[1] == cEntidade})) > 0
		aRet := aEntidade[nPos]
	EndIf
Else
	aRet := aEntidade 
EndIf

Return aRet


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TxSeekEnt()

@param cEntidade Código da Entidade de Agendamento (X2_CHAVE)
@param cChave Chave da Tabela para posicionamento

Retorna Posiciona e retorna o registro da entidade de agendamento a partir da Entidade/Chave

@return ExpL:.T. para quando encontrar a chave na entidade, .F. para quando não encontrar

/*/
//--------------------------------------------------------------------------------------------------------------------
Function TxSeekEnt(cEntidade,cChave)
Local lRet		:= .F.
Local aArea		:= GetArea()
Local aEnt		:= TxEntABB(cEntidade)
	
If Len(aEnt) > 0
	DbSelectArea(aEnt[T_ENTIDADE])
	DbSetOrder(aEnt[T_INDICE])
	lRet := DbSeek(XFilial(cEntidade)+cChave)
EndIf
	 			
RestArea(aArea)

Return lRet


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TXSelEnt()

Consulta Padrão especifica ABBENT do campo ABB_CHAVE - Aciona a Conpad Entidade + "ABB".
De acordo com a entidade escolhida na tabela ABB acionará a conpad adequada.
Exemplos:
Quando ABB_ENTIDA for preenchida com AAT, acionará a conpad AATABB. 
Quando ABB_ENTIDA for preenchida com AB6 acionará conpad AB6ABB.

@return ExpL: Retornara .T. quando a chave for válida.

/*/
//--------------------------------------------------------------------------------------------------------------------
Function TXSelEnt(cVar)
Local lRet		:= .T.
Local cMVar		:= ReadVar()
Local nPosEnt
Local aArea		:= GetArea()
Local cVal
Local cTabela

Default cVar 	:= ""

SaveInter()

If Empty(cVar)
	cVar := TxGetVar("ABB_ENTIDA")
EndIf

If !Empty(cVar)
	cF3 := cVar+"ABB" //Conpad sempre será Entidade+ABB. Ex. AATABB 
	
	DbSelectArea("SXB")
	SXB->(dbSetOrder(1))
	If SXB->(dbSeek(cF3+"1"))
		cTabela := Trim(SXB->XB_CONTEM)
	EndIf
	If SXB->(dbSeek(cF3+"5"))
		If Trim(SXB->XB_CONTEM) != ""
			cVal := Trim(SXB->XB_CONTEM)
		EndIf 			
		SXB->(DbSkip())
	EndIf
		
	lRet := Conpad1( NIL,NIL,NIL,cF3)
	If lRet 		
		&(cMVar) := PadR(&(cVal),TamSX3("ABB_CHAVE")[1])		
	EndIf		
Else
	Help(,,'HELP', 'TXSELENT', STR0042, 1, 0) //"É necessário Escolher uma Entidade de Agendamento para utilizar a consulta padrão."	 		
EndIf

RestInter()

Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TxVldChave()

Valida a Chave da Entidade de Agendamento. Uso: X3_VALID do campo ABB_CHAVE

@return ExpL: Retornara .T. quando a chave for válida.

/*/
//--------------------------------------------------------------------------------------------------------------------
Function TxVldChave(cChv,cVar,cNumOs,cMsgHlp)

Local lRet		:= .F.
Local aEnt		:= {}
Local aChv		:= {} 
Local nX		:= 0
Local nPosEnt 	:= 0
Local aArea		:= GetArea()
Local aAreaEnt	:= {}
Local cChave	:= "" 

Default cVar	:= ""
Default cChv	:= ""
Default cNumOs  := ""
Default cMsgHlp := STR0001 //"Item de Agendamento Inválido. O Item agendado deve ser correspondente à entidade escolhida."

//Quando vazio procura no M-> ou Acols ou Dicionario
If Empty(cVar)
	cVar := TxGetVar("ABB_ENTIDA")
EndIf

//Retorna os dados da Entidade
aEnt := TxEntABB(Trim(cVar))

If Len(aEnt) > 0	.AND. ValType(aEnt) == "A" .AND. ValType(aEnt[1]) != "A"			
	aAreaEnt := &(aEnt[T_ENTIDADE]+"->(GetArea())")
	DbSelectArea(aEnt[T_ENTIDADE])
	DbSetOrder(aEnt[T_INDICE])
	
	If Empty(cChv) 
		If ReadVar() == "M->ABB_CHAVE" 		
			cChv := &(ReadVar())
		Else
			aChv := StrTokArr(aEnt[T_CHAVE],"+")			
			For nX := 2 To Len(aChv) //Todos menos filial				 
				cChv += &("ABB->"+aChv[nX])
			Next nX
		EndIf   		
	EndIf		
	
	lRet := DbSeek(XFilial(aEnt[T_ENTIDADE])+RTrim(cChv))	//Busca pela chave informada
	
	// Quando cNumOs informado Valida se a O.S. bate com a chave
	If Trim(cNumOs) != "" 
		lRet := (cNumOs == &(aEnt[T_ENTIDADE]+"->"+PrefixoCpo(aEnt[T_ENTIDADE])+"_NUMOS"))
	EndIf
	RestArea(aAreAEnt) 
EndIf

If !lRet .AND. !Empty(cVar)
	Help(,,'HELP', 'TXVLDCHV', cMsgHlp, 1, 0)	
ElseIf Empty(cVar)
	lRet := .T. 	
EndIf

RestArea(aArea)
Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TxGatNOS()

Funcao acionada pelo gatilho de ABB_CHAVE para retornar o número da Ordem de Serviço em ABB_NUMOS.

@return ExpC: Retorna o número da O.S. AB6_NUMOS para ABB_NUMOS 
/*/
//--------------------------------------------------------------------------------------------------------------------
Function TxGatNumOS()
Local cEnt
Local cRet := Space(TamSX3("ABB_NUMOS")[1])

cVar := TxGetVar("ABB_CHAVE")
cEnt := TxGetVar("ABB_ENTIDA")

If !Empty(cVar) .AND. cEnt $ "AB6|AB7" //Numero De O.S apenas para AB6 e AB7
	If TxSeekEnt(cEnt,cVar)
		If cEnt == "AB6"
			cRet := AB6->AB6_NUMOS
		Else
			cRet := AB7->AB7_NUMOS
		EndIf	
	EndIf			
EndIf

Return cRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TxGetVar()

Retorna Varivel da ABB conforme escopo. Procura no model, em M->, Acols ou Tabela

@param cVar:Campo da abb. Ex: "ABB_ENTIDA" procura no model, em M->, Acols ou Tabela 

@return ExpX: Retorna o Conteudo da Variavel da ABB com o Tipo da Variavel 
/*/
//--------------------------------------------------------------------------------------------------------------------
Function TxGetVar(cVar)
Local xRetVar
Local oModel	:= FwModelActive()
Local nPosChv	:= 0

If ValType(oModel) == "O"
	xRetVar := FwFldGet(cVar) 
ElseIf Type("M->"+cVar) != "U"
	xRetVar := &("M->"+cVar)	
ElseIf Type("aHeader") != "U" .AND. (nPosChv := aScan(aHeader,{|x| AllTrim(x[2])==cVar})) > 0
	If (nPosChv := aScan(aHeader,{|x| AllTrim(x[2])==cVar})) > 0		
		xRetVar := &("aCols[N]["+cValToChar(nPosChv)+"]")
	EndIf
ElseIf Select("ABB") .AND. !Empty(&("ABB->"+cVar))
	xRetVar := &("ABB->"+cVar)
EndIf

Return xRetVar

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TxExistAloc()

Verifica se ja existe alocação na ABB para o Tecnico no Periodo Informado

@param ExpC:Codigo do Tecnico (ABB_CODTEC)
@param ExpD:Data Inicial (ABB_DTINI)
@param ExpC:Hora Inicial (ABB_HRINI)
@param ExpD:Data Final (ABB_DTFIM)
@param ExpC:Hora Final (ABB_HRFIM)
@param ExpN:Recno da ABB a ser Ignorado (Caso seja uma alteração, informe o recno para ignorar o proprio na consulta) 
@param ExpC:Local de atendimento para busca
@param ExpÇ:Indica se irá considerar somente agendas ativas
@return ExpL: Retorna .T. quando há alocação 
/*/
//--------------------------------------------------------------------------------------------------------------------
Function TxExistAloc(cCodTec,dDtIni,cHrIni,dDtFim,cHrFim,nRecno,cLocal, lAtiva)
Local nX
Local cAlias		:= GetNextAlias()
Local lRet			:= .F.
Local aSM0 		:= FWArrFilAtu()
Local aFilPesq	:= {}
Local cFilPesq	:= "" 
Local cExpConc	:= If(Trim(Upper(TcGetDb())) $ "ORACLE,POSTGRES,DB2,INFORMIX","%ABB.ABB_DTINI||ABB.ABB_HRINI%","%ABB.ABB_DTINI+ABB.ABB_HRINI%") //Sinal de concatenação (Igual ao ADMXFUN)
Local cExpConcF	:= If(Trim(Upper(TcGetDb())) $ "ORACLE,POSTGRES,DB2,INFORMIX","%ABB.ABB_DTFIM||ABB.ABB_HRFIM%","%ABB.ABB_DTFIM+ABB.ABB_HRFIM%") //Sinal de concatenação (Igual ao ADMXFUN)
Local cCompE		:= FWModeAccess("ABB",1)
Local cCompU		:= FWModeAccess("ABB",2)
Local cCompF		:= FWModeAccess("ABB",3)
Local cAgenAtiv 	:= '1'
Local cWhere		:= ""
Local cFiltroAge	:= ""

Default nRecno := 0
Default cLocal := ""
Default lAtiva := .T.

If !Empty (cLocal)
	cWhere := " AND ABB_LOCAL = '" + cLocal + "' "
Endif	

cWhere := "%"+ cWhere+"%"

If lAtiva
	cFiltroAge := "%AND ABB.ABB_ATIVO = '"+cAgenAtiv+"'%"
Else
	cFiltroAge := "%%"
EndIf

#IFDEF TOP	
	If cCompE == 'C' .AND. cCompU == 'C' .AND. cCompF == 'C'
		cFilPesq := XFilial("ABB")
	ElseIf cCompU == 'E'
		aFilPesq := FWAllFilial(aSM0[SM0_EMPRESA],aSM0[SM0_UNIDNEG])
	ElseIf cCompE == 'E'
		aFilPesq := FWAllUnitBusiness(aSM0[SM0_EMPRESA])
	EndIf	
	
	For nX := 1 To Len(aFilPesq)
		If nX > 1
			cFilPesq+="','"
		EndIf
		If cCompF == 'E'
			cFilPesq += aSM0[SM0_EMPRESA]+aSM0[SM0_UNIDNEG]+aFilPesq[nX]
		ElseIf cCompU == 'E'
			cFilPesq += aSM0[SM0_EMPRESA]+aSM0[SM0_UNIDNEG]+Space(Len(aFilPesq[nX]))
		ElseIf cCompE == 'E'
			cFilPesq += aSM0[SM0_EMPRESA]+Space(Len(aSM0[SM0_UNIDNEG]))+Space(Len(aSM0[SM0_FILIAL]))
		EndIf
	Next nX 
	
	BeginSQL alias cAlias							
		SELECT COUNT(*) CT FROM
			%table:ABB% ABB
		WHERE
				ABB.%notDel%
			
			%Exp:cFiltroAge%
			
			AND
				ABB.ABB_CODTEC=%exp:cCodTec%
			AND	
				ABB.R_E_C_N_O_ != %exp:nRecno%
			AND
				ABB.ABB_FILIAL IN (%exp:cFilPesq%)
			AND
			(
				(%exp:dDtIni% > ABB.ABB_DTINI AND %exp:dDtIni% < ABB.ABB_DTFIM)
				OR
				(%exp:dDtFim% > ABB.ABB_DTINI AND %exp:dDtFim% < ABB.ABB_DTFIM)
				OR
				(ABB.ABB_DTINI > %exp:dDtIni% AND ABB.ABB_DTINI < %exp:dDtFim%)
				OR
				(ABB.ABB_DTFIM > %exp:dDtIni% AND ABB.ABB_DTFIM < %exp:dDtFim%)
				OR 
				(%exp:DTOS(dDtIni)+cHrIni% BETWEEN %exp:cExpConc% AND %exp:cExpConcF% )
				OR 
				(%exp:DTOS(dDtFim)+cHrFim% BETWEEN %exp:cExpConc% AND %exp:cExpConcF% )
				OR 			
				(%exp:cExpConc% BETWEEN %exp:DTOS(dDtIni)+cHrIni% AND %exp:DTOS(dDtFim)+cHrFim%)
				OR
				(%exp:cExpConc% BETWEEN %exp:DTOS(dDtIni)+cHrIni% AND %exp:DTOS(dDtFim)+cHrFim%)
			)		
			
			%Exp:cWhere%
			
	EndSQL		
	
	DbSelectArea(cAlias)
	
	If (cAlias)->(!Eof()) .AND. (cAlias)->CT > 0
		lRet := .T.
	EndIf
	
	(cAlias)->(DbCloseArea())
							
#ENDIF

Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TxPrefix()

A partir do campo retorna o prefixo da tabela, Ex. para A1_COD retorna SA1. Para ABB_CODTEC retorna ABB

@param ExpC:Campo. Ex. ABB_CODTEC 

@return ExpC: Retorna a Tabela a qual o campo pertence 
/*/
//--------------------------------------------------------------------------------------------------------------------
Function TxPrefix(cCampo)
Local aParte := StrTokArr(cCampo,"_")
Local cRet	:= ""
If Len(aParte) == 2
	cRet := aParte[1]
	If Len(cRet) == 2
		cRet := "S"+cRet
	EndIf
EndIf
Return cRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} ListarApoio
Função para criar tabela temporária com registros de recursos do 
Banco de Apoio para uso em rotinas do SIGATEC.

@sample 	ListarApoio( 	dIniAloc, dFimAloc, cCargo, cFuncao,;
							cDisponib, cContrato, lApoio, lOutros ) 
@param		dIniAloc	Data inicial do período de alocação.
			dFimAloc	Data final do período de alocação.
			cCargo		Cargo do recurso
			cFuncao	Função que será exercida.
			aHabil		Array com dados da habilidade que deve ser filtrada.
						Integrado ao RH ([1]Habilidade - [2]Item da Escala
						Não integrado ao RH ([1]Habilidade - [2]Nível)
			cDisponib	Indica se deve filtrar apenas os recursos Disponíveis(D),
						apenas os Indisponíveis(I), Alocados(A) ou Todos(T)
			cContIni	Indica o contrato inicial para filtrar os recursos do mesmo 
						Centro de Custo.
			cContFim	Indica o contrato final para filtrar os recursos do mesmo 
						Centro de Custo.
			cCCusto	Indica um centro de custo para filtrar os recursos.
			cLista		Indica quais atendentes deverão ser listados.
						(1)Lista apenas Banco de Apoio (Atendentes não relacionados a um contrato)
						(2)Lista apenas Reserva Técnica (Atendentes relacionados ao contrato informado)
						(3)Lista Banco de Apoio e Reserva Técnica
						(4)Lista todos os atendentes do Banco de Apoio e Reserva técnica (Inclusive de outros contratos) 
			nLegenda	Indica como será montada a legenda.
						(1) Legenda de alocação
						(2) Legenda de recursos alocados
			cItemOS	Item da OS para filtrar os atendentes alocados
			cTurno		Turno do atendente
			lEstrut	Indica se deve retornar apenas a estrutura
						(F) Consulta completa
						(T) Apenas a estrutura 
			
			cIdCfAbq	Indica o relacionamento com a tabela ABQ
			cLocOrc	Local onde serão listados os atendentes
			aSeqTrn	Array com dados da Sequencia do turno a serem filtradas
			aPeriodRes Periodo a ser considerado quando consulta for por reserva Tecnica
			
@return	aRet 		Array de 3 posições
			aRet[1]	Tabela temporária com Banco de Apoio
			aRet[2]	Índice da tabela temporária
			aRet[3]	Estrutura das colunas para uso com FwFormBrowse

@author	Danilo Dias
@since		30/05/2012
@version	P12
/*/
//------------------------------------------------------------------------------
Function ListarApoio( dIniAloc, dFimAloc, aCargos, aFuncoes, aHabil, cDisponib,;
						 cContIni, cContFim, cCCusto, cLista, nLegenda, cItemOS,;
						 aTurnos, aRegiao, lEstrut, aPeriodos, cIdCfAbq, cLocOrc, aSeqTrn, aPeriodRes )

Local lRH 				:= SuperGetMv("MV_TECXRH",,.F.)
Local cAlias			:= GetNextAlias()
Local cTempTab		:= ''	   								//Tabela temporária criada
Local cTempIdx		:= ''	   								//indice da tabela temporária
Local cTempKey		:= ''									//Chave para o índice da tabela temporária
Local aCampos			:= {}									//Campos retornados na consulta
Local aColumns		:= {}									//Estrutura dos campos retornada de acordo com os campos em aCampos
Local aStructure		:= {}									//Estrutura da tabela para criação do arquivo temporário
Local nI				:= 1									//Contador de uso geral
Local cSim				:= STR0036								//Indica o sim de acordo com o idioma corrente
Local cNao				:= STR0037								//Indica o não de acordo com o idioma corrente
Local cWhereDisp		:= ''									//Condição de filtro para os atendentes disponíveis
Local cWhereIndisp	:= ''									//Condição de filtro para os atendentes indisponíveis
Local cWhereABB		:= ''									//Condição para filtrar apenas agendamentos para um determinado Item da OS
Local cWhereHabRH		:= '' 									//Condição de where da consulta para filtrar atendentes por Habilidade com integração RH
Local cWhereHab		:= '' 									//Condição de where da consulta para filtrar atendentes por Habilidade sem integração RH
Local cWhereReg		:= ''									//Condição de where da consulta para filtrar atendentes por Região de Atendimento
Local cFiltroCC		:= '' 									//Condição de where da consulta para filtrar atendentes por Centro de Custo
Local nHabil			:= 0									//Indica qual a habilidade será usada, do RH ou do FieldService
Local cCCVazio		:= Space( TamSX3('AA1_CC')[1] )		//Cria campo de Centro de Custo vazio
Local aHabAtd 		:= {}									//Retorna as habilidades do atendente
Local aRegAtd			:= {}									//Retorna as regioes de atendimento do atendimento.
Local aRet				:= {}									//Array de retorno.
Local cTableAlias		:= ''
Local cJoinHabil		:= ''
Local dDtIni			:= nil
Local dDtFim			:= nil
Local cHrIni			:= nil
Local cHrFim			:= nil
Local nX				:= 0
Local aEquipe 			:={}
Local cAtend			:= ''
Local nPerc				:= 1   
Local cReserva			:= "1"
Local cApoio			:= "2"
Local lDispRH			:= .T.//Controle de disponibilidade no RH 
Local lFunVldRH		:= FindFunction("At570VldRh") 
Local lSeqTrnAA1		:= AA1->(FieldPos("AA1_SEQTUR")) > 0
Local l119				:= FindFunction("Tx119Rel") .AND. Tx119Rel()//Versão 11.9

//--------------------------------------------------------------------------
// Inicialização de valores padrão para os parâmetros da função
//-------------------------------------------------------------------------
Default dIniAloc 		:= ''												//Por padrão filtra recursos agendados apenas para a data atual.
Default dFimAloc		:= ''												//Por padrão filtra recursos agendados apenas para a data atual.
Default cDisponib		:= 'T'												//Por padrão lista todos os recursos (Disponíveis e Indisponíveis).
Default cContIni		:= Space( TamSX3('AAH_CONTRT')[1] )			//Por padrão filtra recursos de todos os contratos
Default cContFim		:= Replicate( '9', TamSX3('AAH_CONTRT')[1] )	//Por padrão filtra recursos de todos os contratos
Default aHabil		:= {}												//Por padrão não filtra habilidades.
Default cCCusto		:= cCCVazio										//Por padrão não filtra Centro de Custo.
Default cLista			:= '3'												//Por padrão lista todos os atendentes (Banco de Apoio e Reserva de qualquer contrato)
Default nLegenda		:= 1												//Por padrão monta legenda de alocação.
Default cItemOS		:= ''												//Por padrão não filtra por item da OS
Default aRegiao		:= {}												//Por padrão não filtra por regiao
Default lEstrut		:= .F.												//Indica como a tabela será retornada
Default aPeriodos		:= {}
Default aCargos		:= {}
Default aFuncoes		:= {}
Default aTurnos		:= {}
Default aSeqTrn		:= {}												//Filtro por sequencia do turno
Default cIdCfAbq 		:= ''
Default cLocOrc 		:= ''
Default aPeriodRes	:= {}												//Periodo para reserva Tecnica

IIf( lRH, nHabil = 1, nHabil = 2 )

//-----------------------------------------------------------------------------------------
// Estrutura de campos da tabela temporária
//-----------------------------------------------------------------------------------------

//Campos retornados
AAdd( aCampos, { 'TMP_LEGEN'	, ''	} )
AAdd( aCampos, { 'TMP_FILIAL'	, TxDadosCpo( 'AA1_FILIAL' )[1]	} )
AAdd( aCampos, { 'TMP_CODTEC'	, TxDadosCpo( 'AA1_CODTEC' )[1]	} )
AAdd( aCampos, { 'TMP_NOMTEC'	, TxDadosCpo( 'AA1_NOMTEC' )[1]	} )
AAdd( aCampos, { 'TMP_CDFUNC'	, TxDadosCpo( 'AA1_CDFUNC' )[1]	} )
AAdd( aCampos, { 'TMP_TURNO'	, TxDadosCpo( 'AA1_TURNO'  )[1]	} )
AAdd( aCampos, { 'TMP_FUNCAO'	, TxDadosCpo( 'AA1_FUNCAO' )[1]	} )
AAdd( aCampos, { 'TMP_CARGO'	, TxDadosCpo( 'RA_CARGO'   )[1]	} )
AAdd( aCampos, { 'TMP_DISP'		, STR0038 	} )						//'Disponível?'
AAdd( aCampos, { 'TMP_ALOC'		, STR0039 	} )	   					//'Alocado?'
AAdd( aCampos, { 'TMP_DISPRH'		, STR0043 	} )	   					//'Disponivel RH?'
AAdd( aCampos, { 'TMP_SITFOL'	, TxDadosCpo( 'RA_SITFOLH' )[1]	} )
AAdd( aCampos, { 'TMP_DESC'		, STR0040 } )						//'Descrição'
AAdd( aCampos, { 'TMP_OK'		, STR0041 } ) 						// "OK"  


//Estrutura para criação do arquivo temporário
AAdd( aStructure, { aCampos[1][1]	, 'C', 15, 0 } )
AAdd( aStructure, { aCampos[2][1]	, 'C', TamSX3('AA1_FILIAL')[1], TamSX3('AA1_FILIAL')[2] } )
AAdd( aStructure, { aCampos[3][1]	, 'C', TamSX3('AA1_CODTEC')[1], TamSX3('AA1_CODTEC')[2] } )
AAdd( aStructure, { aCampos[4][1]	, 'C', TamSX3('AA1_NOMTEC')[1], TamSX3('AA1_NOMTEC')[2] } )
AAdd( aStructure, { aCampos[5][1]	, 'C', TamSX3('AA1_CDFUNC')[1], TamSX3('AA1_CDFUNC')[2] } )
AAdd( aStructure, { aCampos[6][1]	, 'C', TamSX3('AA1_TURNO')[1], TamSX3('AA1_TURNO')[2] } )
AAdd( aStructure, { aCampos[7][1]	, 'C', TamSX3('AA1_FUNCAO')[1], TamSX3('AA1_FUNCAO')[2] } )
AAdd( aStructure, { aCampos[8][1]	, 'C', TamSX3('RA_CARGO')[1], TamSX3('RA_CARGO')[2] } )
AAdd( aStructure, { aCampos[9][1]	, 'C', 1, 0 } )
AAdd( aStructure, { aCampos[10][1]	, 'C', 1, 0 } )
AAdd( aStructure, { aCampos[11][1]	, 'C', 1, 0 } )
AAdd( aStructure, { aCampos[12][1]	, 'C', TamSX3('RA_SITFOLH')[1], TamSX3('RA_SITFOLH')[2] } )
AAdd( aStructure, { aCampos[13][1]	, 'C', 55, 0 } )
AAdd( aStructure, { aCampos[14][1]	, 'C', 2, 0 } )

//-----------------------------------------------------------------------------------------
//-----------------------------------------------------------------------------------------
// Monta filtros dinâmicos da consulta
//-----------------------------------------------------------------------------------------
//-----------------------------------------------------------------------------------------

//------------------------------------------------------------------
// Filtra atendentes disponíveis pela agenda e RH
//------------------------------------------------------------------
cWhereDisp := "ABB_CODTEC IS NULL "		//Filtra apenas atendentes sem agenda
If !lFunVldRH
	cWhereDisp += " AND ( RA_SITFOLH NOT IN ( 'A', 'F', 'T' ) OR RA_SITFOLH IS NULL ) " 	//Filtra as situações de folha Afastado, Férias e Transferido
EndIf

//------------------------------------------------------------------	
// Filtra atendentes indisponíveis no RH
//------------------------------------------------------------------
If ( Upper(cDisponib) == 'A' )
	cWhereIndisp := "ABB.ALOCADO = '" + cSim + "' "
Else
	If !lFunVldRH
		cWhereIndisp := "( RA_SITFOLH IN ( 'A', 'F', 'T' ) OR ABB.ALOCADO = '" + cSim + "' ) "		//Filtra as situações de folha Afastado, Férias e Transferido
	Else
		cWhereIndisp := "(  ABB.ALOCADO = '" + cSim + "' ) "		//Filtra as situações de folha Afastado, Férias e Transferido
	EndIf
	
EndIf

//-----------------------------------------------------------------------------------------
// Filtro por Centro de Custo, de acordo com o parâmetro cLista
//-----------------------------------------------------------------------------------------
If ( !Empty(cCCusto) )
	cWhereDisp += "AND AA1_CC = '" + cCCusto + "' "
	cWhereIndisp += "AND AA1_CC = '" + cCCusto + "' "
EndIf         

//Filtra apenas Banco de Apoio ( Atendentes não ligados a um contrato )
If ( cLista == '1' )     
    
    If Aliasindic("AAY") .AND. Aliasindic("AAX")  .AND. checkSIX("AAX", 2)
		DbSelectArea("AAX")
		AAX->(DbSetOrder(2)) //AAX_FILIAL+AAX_TPGRUP
		AAX->(DbSeek(xFilial("AAX")+cApoio))
	
		While AAX->(!Eof()) .AND. AAX->(AAX_FILIAL+AAX_TPGRUP) == xFilial("AAX")+cApoio
		   aAdd(aEquipe,AAX->AAX_CODEQU)
		AAX->(DbSkip())   
		End
	      
		For nX:= 1 To Len(aEquipe) 
			DbSelectArea("AAY")   
			AAY->(DbSetOrder(1)) //AAY_FILIAL+AAY_CODEQU
			DbSeek(xFilial("AAY")+aEquipe[nX])
			While AAY->(!Eof()) .AND. xFilial("AAY") == AAY->AAY_FILIAL .AND. aEquipe[nX] == AAY->AAY_CODEQU
				If nPerc == 1
			   		cAtend += "'"+AAY->AAY_CODTEC+"'"
			   	Else
			   		cAtend += ",'"+AAY->AAY_CODTEC+"'" 
			   	EndIf	
			   	nPerc++
			AAY->(DbSkip())   
			End
			AAY->(DbCloseArea())   
		Next          
		
		If !Empty(cAtend)
			cWhereDisp += "AND AA1_CODTEC IN (" + cAtend + ") "
			cWhereIndisp += "AND AA1_CODTEC IN (" + cAtend + ") " 
		Else
			cWhereDisp += "AND AA1_CODTEC = '      ' "
			cWhereIndisp += "AND AA1_CODTEC = '      ' " 
		EndIf	
	EndIf	
	
//Filtra apenas Reserva Técnica ( Atendentes ligados ao contrato )
ElseIf ( cLista == '2' )	

	If Aliasindic("AAY") .AND. Aliasindic("AAX") .AND. checkSIX("AAX", 2) 
		DbSelectArea("AAX")
		AAX->(DbSetOrder(2)) //AAX_FILIAL+AAX_TPGRUP
		AAX->(DbSeek(xFilial("AAX")+cReserva))
		
		While AAX->(!Eof()) .AND. AAX->(AAX_FILIAL+AAX_TPGRUP) == xFilial("AAX")+cReserva
		   aAdd(aEquipe,AAX->AAX_CODEQU)
		AAX->(DbSkip())   
		End
	      
		For nX:= 1 To Len(aEquipe) 
			DbSelectArea("AAY")   
			AAY->(DbSetOrder(1)) //AAY_FILIAL+AAY_CODEQU
			AAY->(DbSeek(xFilial("AAY")+aEquipe[nX]))
			While AAY->(!Eof()) .AND. xFilial("AAY") == AAY->AAY_FILIAL .AND. aEquipe[nX] == AAY->AAY_CODEQU
				If nPerc == 1
			   		cAtend += "'"+AAY->AAY_CODTEC+"'"
			   	Else
			   		cAtend += ",'"+AAY->AAY_CODTEC+"'" 
			   	EndIf	
			   	nPerc++
			AAY->(DbSkip())   
			End
			AAY->(DbCloseArea())   
		Next          
		
		If !Empty(cAtend)
			cWhereDisp += "AND AA1_CODTEC IN (" + cAtend + ") "
			cWhereIndisp += "AND AA1_CODTEC IN (" + cAtend + ") "
		Else
			cWhereDisp += "AND AA1_CODTEC = '      ' "
			cWhereIndisp += "AND AA1_CODTEC = '      ' " 
		EndIf	 
	EndIf	
EndIf

//Se for igual a 3 ou estiver em branco, 
//lista todos os atendentes independente do centro de custo

//------------------------------------------------------------------
// Filtra por função
//------------------------------------------------------------------
If ( Len( aFuncoes ) > 0 )
	
	If ( !lRH )
		cWhereDisp 	+= " AND AA1_FUNCAO IN ("
		cWhereIndisp 	+= " AND AA1_FUNCAO IN ("
	Else
		cWhereDisp 	+= " AND RA_CODFUNC IN ("
		cWhereIndisp 	+= " AND RA_CODFUNC IN ("
	EndIf
	
	For nI := 1 To Len( aFuncoes )
	
		cWhereDisp 	+= " '" + aFuncoes[nI] + "'"
		cWhereIndisp 	+= " '" + aFuncoes[nI] + "'"
		
		If ( nI < Len( aFuncoes ) )
			cWhereDisp 	+= ","
			cWhereIndisp 	+= ","
		EndIf
		
	Next nI
	
	cWhereDisp 	+= " )"
	cWhereIndisp 	+= " )"
	
EndIf

//------------------------------------------------------------------
// Filtra por cargo, apenas se integrado ao RH
//------------------------------------------------------------------
If ( lRH ) .And. ( Len( aCargos ) > 0 )
	
	cWhereDisp 	+= " AND RA_CARGO IN ("
	cWhereIndisp 	+= " AND RA_CARGO IN ("

	For nI := 1 To Len( aCargos )
	
		cWhereDisp 	+= " '" + aCargos[nI] + "'"
		cWhereIndisp 	+= " '" + aCargos[nI] + "'"
		
		If ( nI < Len( aCargos ) )
			cWhereDisp 	+= ","
			cWhereIndisp 	+= ","
		EndIf
		
	Next nI
	
	cWhereDisp 	+= " )"
	cWhereIndisp 	+= " )"
	
EndIf

//------------------------------------------------------------------
// Filtra por turno
//------------------------------------------------------------------
If ( Len( aTurnos ) > 0 )

	If ( !lRH )
		cWhereDisp 	+= " AND AA1_TURNO IN ("
		cWhereIndisp 	+= " AND AA1_TURNO IN ("
	Else
		cWhereDisp 	+= " AND RA_TNOTRAB IN ("
		cWhereIndisp 	+= " AND RA_TNOTRAB IN ("
	EndIf
	
	For nI := 1 To Len( aTurnos )
	
		cWhereDisp 	+= " '" + aTurnos[nI] + "'"
		cWhereIndisp 	+= " '" + aTurnos[nI] + "'"
		
		If ( nI < Len( aTurnos ) )
			cWhereDisp 	+= ","
			cWhereIndisp 	+= ","
		EndIf
		
	Next nI
	
	cWhereDisp 	+= " )"
	cWhereIndisp 	+= " )"
	
EndIf

//------------------------------------------------------------------
// Filtro por Sequencia do Turno
//------------------------------------------------------------------
If ( l119 .AND. Len( aSeqTrn ) > 0 )

	If ( !lRH )
		If lSeqTrnAA1
			cWhereDisp 	+= " AND AA1_SEQTUR IN ("
			cWhereIndisp 	+= " AND AA1_SEQTUR IN ("
		EndIf
	Else
		cWhereDisp 	+= " AND RA_SEQTURN IN ("
		cWhereIndisp 	+= " AND RA_SEQTURN IN ("
	EndIf
	
	If lRh .OR. lSeqTrnAA1
		For nI := 1 To Len( aSeqTrn )
		
			cWhereDisp 	+= " '" + aSeqTrn[nI] + "'"
			cWhereIndisp 	+= " '" + aSeqTrn[nI] + "'"
			
			If ( nI < Len( aSeqTrn ) )
				cWhereDisp 	+= ","
				cWhereIndisp 	+= ","
			EndIf
			
		Next nI
	
		cWhereDisp 	+= " )"
		cWhereIndisp 	+= " )"
	EndIf
	
EndIf

//------------------------------------------------------------------
// Filtro por Habilidade
//------------------------------------------------------------------
//Verifica se foi informada alguma habilidade no filtro		
If ( Len(aHabil) > 0 )

	cJoinHabil := ''
	
	For nI := 1 To Len( aHabil )
	
		//Verifica se está integrado com RH
		//Se sim busca Habilidades na tabela RBI
		//Se não busca na AA2
		If ( lRH )	
			cTableAlias	:= "RBI" + cValToChar(nI)		
			cJoinHabil 	+= " JOIN " + RetSQLName('RBI') + " " + cTableAlias + " ON AA1.AA1_FUNFIL = " + cTableAlias 
			cJoinHabil 	+= ".RBI_FILIAL AND AA1.AA1_CDFUNC = " + cTableAlias + ".RBI_MAT AND " + cTableAlias + ".RBI_HABIL = '" 
			cJoinHabil 	+= aHabil[nI][1] + "' AND " + cTableAlias + ".RBI_ITESCA = '" + aHabil[nI][3] + "'"
		Else
			cTableAlias 	:= "AA2" + cValToChar(nI)  
			cJoinHabil 	+= " JOIN " + RetSQLName('AA2') + " " + cTableAlias + " ON AA1.AA1_FILIAL = " + cTableAlias 
			cJoinHabil 	+= ".AA2_FILIAL AND AA1.AA1_CODTEC = " + cTableAlias + ".AA2_CODTEC AND " + cTableAlias + ".AA2_HABIL = '" 
			cJoinHabil		+= aHabil[nI][1] + "' AND " + cTableAlias + ".AA2_NIVEL >= " + cValToChar(aHabil[nI][2])
		EndIf
	
	Next nI
	
EndIf

//------------------------------------------------------------------
If l119 .AND. !Empty(cIdCfAbq) // Estrutura nova de alocação	
	cWhereABB 	:= "AND ( ABB_IDCFAL = '" + cIdCfAbq + "')"
	If !Empty(cLocOrc) .And. ABB->(FieldPos("ABB_LOCAL")) > 0
		cWhereABB += " AND ABB_LOCAL = '" + cLocOrc + "'"
	EndIf
ElseIf ( !Empty(cItemOS) )	// Filtro por Item da OS
	cWhereABB 	:= "AND ( ABB_ENTIDA = 'AB7' AND ABB_CHAVE = '" + cItemOS + "')"
EndIf 
//------------------------------------------------------------------

//------------------------------------------------------------------
// Filtro por Data do agendamento da alocação
//------------------------------------------------------------------
If ( !Empty(dIniAloc) ) .And. ( !Empty(dFimAloc) )

	cWhereABB	+= " AND ( ABB_DTINI BETWEEN '" + DtoS(dIniAloc) + "' AND '" + DToS(dFimAloc) + "'"
	cWhereABB	+= " OR ABB_DTFIM BETWEEN '" + DToS(dIniAloc) + "' AND '" + DToS(dFimAloc) + "' )"

//
ElseIf ( Len( aPeriodos ) > 0 .OR. Len(aPeriodRes) > 0)
	//Caso seja listagem de Reserva considera as informações do periodo da reserva
	If l119 .AND. cLista == "2" .AND. Len(aPeriodRes) > 0//Reserva
		cWhereABB += GetSqlPeri(aPeriodRes)
	Else
		cWhereABB += GetSqlPeri(aPeriodos)
	EndIf
	
EndIf

//------------------------------------------------------------------
// Filtra apenas agendamentos ativos e que nao foi atendido.
//------------------------------------------------------------------ 
cWhereABB	+= " AND ABB.ABB_ATIVO <> '2'"

If cDisponib == "A"
	cWhereABB += " AND ABB.ABB_ATENDE <> '1'"
EndIf

//------------------------------------------------------------------
// Filtro por região de atendimento
//------------------------------------------------------------------
If ( Len(aRegiao) > 0 )
	
	cWhereReg := " AND ( "
	
	For nI := 1 To Len(aRegiao)
		cWhereReg += " ABU_REGIAO = '" + aRegiao[nI] + "'"
		
		If ( nI == Len(aRegiao) )
			cWhereReg += " )"
		Else
			cWhereReg += " OR"
		EndIf
	Next nI
	
	cWhereDisp		+= " AND ABU.ABU_CODTEC IS NOT NULL"
	cWhereIndisp	+= " AND ABU.ABU_CODTEC IS NOT NULL"
EndIf

cWhereDisp 	+= " AND '" + cDisponib + "' IN ('T','D') "		//Se for "A" ou "I", ignora a consulta de disponíveis
cWhereIndisp 	+= " AND '" + cDisponib + "' IN ('T','A','I') "	//Se for "A" ou "I", ignora a consulta de disponíveis

If ( lEstrut )
	cWhereDisp		+= " AND 1 = 2"
	cWhereIndisp	+= " AND 1 = 2"
EndIf


cJoinHabil		:= '%' + cJoinHabil + '%'
cWhereDisp		:= '%' + cWhereDisp + '%'
cWhereIndisp	:= '%' + cWhereIndisp + '%'
cWhereABB		:= '%' + cWhereABB + '%'
cWhereHab		:= '%' + cWhereHab + '%'
cWhereHabRH	:= '%' + cWhereHabRH + '%'
cWhereReg		:= '%' + cWhereReg + '%'

//-------------------------------------------------------------------------------------
// Query de consulta de recursos
//-------------------------------------------------------------------------------------
BeginSql alias cAlias

	//-----------------------------------------------------------
	// Seleciona os Atendentes disponíveis para alocação
	//-----------------------------------------------------------	   
	   SELECT DISTINCT '               '	AS TMP_LEGEN,
	   		   AA1_FILIAL 		AS TMP_FILIAL,
	          AA1_CODTEC 		AS TMP_CODTEC,
	          AA1_NOMTEC 		AS TMP_NOMTEC,
	          AA1_CDFUNC 		AS TMP_CDFUNC,
	          CASE WHEN RA_TNOTRAB IS NULL
	              THEN AA1_TURNO
	              ELSE RA_TNOTRAB
	          END  				AS TMP_TURNO,
	          CASE WHEN RA_CODFUNC IS NULL
	              THEN AA1_FUNCAO
	              ELSE RA_CODFUNC
	          END  				AS TMP_FUNCAO,
	          RA_CARGO			AS TMP_CARGO,	
	          %Exp:cSim% 		AS TMP_DISP,
	          %Exp:cSim% 		AS TMP_DISPRH,
	          %Exp:cNao% 		AS TMP_ALOC,
	          CASE WHEN RA_SITFOLH IS NULL THEN ' ' 
	          		ELSE RA_SITFOLH 
	          END 				AS TMP_SITFOL,
	          CASE WHEN X5_DESCRI IS NULL THEN ' ' 
	          		ELSE X5_DESCRI 
	          END 				AS TMP_DESC,	          
	          '  ' AS TMP_OK
	       
	     FROM %Table:AA1% AA1
	//Contratos de Manutenção
	LEFT JOIN %Table:AAH% AAH  
	       ON AA1.AA1_FILIAL = AAH.AAH_FILIAL
	      AND AA1.AA1_CC = AAH.AAH_CCUSTO
	      AND AA1.AA1_CC <> %Exp:cCCVazio%
	      AND AAH.%NotDel%
	//Agenda de Atendimentos
	LEFT JOIN ( SELECT DISTINCT
	                   ABB_FILIAL, ABB_CODTEC       
	              FROM %Table:ABB% ABB
	             WHERE ABB.%NotDel% %Exp:cWhereABB% ) ABB
	       ON AA1.AA1_FILIAL = ABB.ABB_FILIAL
	      AND AA1.AA1_CODTEC = ABB.ABB_CODTEC
	//Funcionários
	LEFT JOIN %Table:SRA% SRA  
	       ON AA1.AA1_FUNFIL = SRA.RA_FILIAL
	      AND AA1.AA1_CDFUNC = SRA.RA_MAT
	      AND SRA.%NotDel%
	//Programação de Férias
	LEFT JOIN %Table:SRF% SRF  
	       ON SRA.RA_MAT = SRF.RF_MAT
	      AND SRA.RA_FILIAL = SRF.RF_FILIAL
	      AND SRF.%NotDel%
	//Tabelas genéricas
	LEFT JOIN %Table:SX5% SX5  
	       ON SX5.X5_TABELA = '31'	//31 - Tabela de Situações da Folha
	      AND SX5.X5_CHAVE = SRA.RA_SITFOLH
	      AND SX5.%NotDel%
	//Habilidades dos funcionários
	%Exp:cJoinHabil%		      
	//Região de atendimento
	LEFT JOIN ( SELECT DISTINCT
			            ABU_FILIAL,
	                   ABU_CODTEC
	              FROM %Table:ABU% ABU
	             WHERE ABU.%NotDel% %Exp:cWhereReg% ) ABU
	       ON AA1.AA1_FILIAL = ABU.ABU_FILIAL
	      AND AA1.AA1_CODTEC = ABU.ABU_CODTEC
	      
	    WHERE %Exp:cWhereDisp%
	      AND AA1.%NotDel%
	      
	UNION ALL
	
	//-----------------------------------------------------------
	//Seleciona os Atendentes indisponíveis para alocação
	//-----------------------------------------------------------
	SELECT DISTINCT '               '	AS TMP_LEGEN,
	   		AA1_FILIAL 		AS TMP_FILIAL,
	       AA1_CODTEC 		AS TMP_CODTEC,
	       AA1_NOMTEC 		AS TMP_NOMTEC,
	       AA1_CDFUNC 		AS TMP_CDFUNC,
	       CASE WHEN RA_TNOTRAB IS NULL
	              THEN AA1_TURNO
	              ELSE RA_TNOTRAB
	          END  			AS TMP_TURNO,
	          CASE WHEN RA_CODFUNC IS NULL
	              THEN AA1_FUNCAO
	              ELSE RA_CODFUNC
	          END  			AS TMP_FUNCAO,
          	RA_CARGO			AS TMP_CARGO,		       
	       %Exp:cNao% 		AS TMP_DISP,
	       %Exp:cSim% 		AS TMP_DISPRH,
	       CASE WHEN ABB.ALOCADO IS NULL THEN %Exp:cNao% 
	       	ELSE ABB.ALOCADO 
	       END 				AS TMP_ALOC,
	       CASE WHEN RA_SITFOLH IS NULL THEN ' ' 
	       	ELSE RA_SITFOLH 
	       END			       AS TMP_SITFOL,
	       CASE WHEN X5_DESCRI IS NULL THEN ' ' 
	       	ELSE X5_DESCRI 
	       END 				AS TMP_DESC,	       
	       '  ' 				AS TMP_OK
	       
	     FROM %Table:AA1% AA1
	//Contratos de Manutenção
	LEFT JOIN %Table:AAH% AAH  
	       ON AA1.AA1_FILIAL = AAH.AAH_FILIAL
	      AND AA1.AA1_CC = AAH.AAH_CCUSTO
	      AND AA1.AA1_CC <> %Exp:cCCVazio%
	      AND AAH.%NotDel%
	//Agenda de Atendimentos
	LEFT JOIN ( SELECT DISTINCT
	                   ABB_FILIAL, ABB_CODTEC, %Exp:cSim% AS ALOCADO       
	              FROM %Table:ABB% ABB
	             WHERE ABB.%NotDel% %Exp:cWhereABB% ) ABB
	       ON AA1.AA1_FILIAL = ABB.ABB_FILIAL 
	      AND AA1.AA1_CODTEC = ABB.ABB_CODTEC
	//Funcionários
	LEFT JOIN %Table:SRA% SRA  
	       ON AA1.AA1_FUNFIL = SRA.RA_FILIAL
	      AND AA1.AA1_CDFUNC = SRA.RA_MAT
	//Programação de Férias
	LEFT JOIN %Table:SRF% SRF  
	       ON SRA.RA_MAT = SRF.RF_MAT
	      AND SRA.RA_FILIAL = SRF.RF_FILIAL
	//Tabelas genéricas
	LEFT JOIN %Table:SX5% SX5  
	       ON SX5.X5_TABELA = '31'	//31 - Tabela de Situações da Folha
	      AND SX5.X5_CHAVE = SRA.RA_SITFOLH	
	//Habilidades dos funcionários
	%Exp:cJoinHabil%
	//Região de atendimento	
	LEFT JOIN ( SELECT DISTINCT
			            ABU_FILIAL,
	                   ABU_CODTEC
	              FROM %Table:ABU% ABU
	             WHERE ABU.%NotDel% %Exp:cWhereReg% ) ABU
	       ON AA1.AA1_FILIAL = ABU.ABU_FILIAL
	      AND AA1.AA1_CODTEC = ABU.ABU_CODTEC
	            
	    WHERE %Exp:cWhereIndisp%
	      AND AA1.%NotDel%	 	           
	
EndSql

//----------------------------------------------------------------------
// Cria arquivo de dados temporário
//----------------------------------------------------------------------
cTempTab := CriaTrab( aStructure, .T. )
COPY TO &cTempTab

If ( Select( cAlias ) > 0 )
	DbSelectArea(cAlias)
	DbCloseArea()
EndIf

DbUseArea( .T.,,cTempTab,cTempTab, .T., .F. )  

cTempIdx 	:= cTempTab + OrdBagExt()
cTempKey	:= "TMP_FILIAL + TMP_CODTEC"
DBCreateIndex( cTempIdx, cTempKey, { || &cTempKey }, .F. )

//----------------------------------------------------------------------
// Monta estrutura para a criação do FormBrowse
//----------------------------------------------------------------------
For nI := 1 To Len( aCampos )
	
	If ( aCampos[nI][1] != 'TMP_OK' )
	
		AAdd( aColumns, FWBrwColumn():New() )
		aColumns[nI]:SetData( &("{||" + aCampos[nI][1] + "}") )
		aColumns[nI]:SetTitle( aCampos[nI][2] )
		aColumns[nI]:SetSize(5)
		aColumns[nI]:SetDecimal(0)
	
		If ( aCampos[nI][1] == 'TMP_LEGEN' )
			aColumns[nI]:SetPicture("@BMP")
			aColumns[nI]:SetImage(.T.)
		EndIf
	EndIf	
	
Next nI

//----------------------------------------------------------------------
// Monta legenda da consulta
//----------------------------------------------------------------------
(cTempTab)->(DbGoTop())   
While (cTempTab)->(!Eof())
	
	(cTempTab)->(Reclock( cTempTab, .F.))
	
	//Integração com RH
	If l119 .AND. lRH .AND. lFunVldRH		
		
		//Verificação pela data de alocação
		If ( !Empty(dIniAloc) ) .And. ( !Empty(dFimAloc) )				
			lDispRH := At570VldRh((cTempTab)->TMP_CODTEC, dIniAloc, dFimAloc )
			
		//Verificação pelos periodos informados
		ElseIf Len( aPeriodos ) > 0
			For nI := 1 To Len( aPeriodos )
				lDispRh := At570VldRh((cTempTab)->TMP_CODTEC, aPeriodos[nI][1], aPeriodos[nI][3] )
				If !lDispRh
					Exit
				EndIf
			Next nI
		EndIf
		
		If !lDispRh
			(cTempTab)->TMP_DISP := cNao
			(cTempTab)->TMP_DISPRH := cNao
		EndIf
		
	EndIf
	
	//Monta legenda para tela de alocação com status dos atendentes
	If ( nLegenda == 1 )		
		//Recurso indisponível (RH)
		If l119 .AND. lFunVldRH .AND. UPPER((cTempTab)->TMP_DISPRH) == UPPER(cNao)
		 	(cTempTab)->TMP_LEGEN := 'BR_VERMELHO'		
		//Recurso disponível
		ElseIf ( UPPER((cTempTab)->TMP_DISP) == UPPER(cSim) ) .And. ( UPPER((cTempTab)->TMP_ALOC) == UPPER(cNao) )
			(cTempTab)->TMP_LEGEN := 'BR_BRANCO'
		//Recurso indisponível (Alocado)
		ElseIf ( UPPER((cTempTab)->TMP_DISP) == UPPER(cNao) ) .And. ( UPPER((cTempTab)->TMP_ALOC) == UPPER(cSim) )
			(cTempTab)->TMP_LEGEN := 'BR_AMARELO'
		//Recurso indisponível (RH)				
		Else
			(cTempTab)->TMP_LEGEN := 'BR_VERMELHO'
		EndIf
		
	//Monta legenda de tela de recursos alocados com apenas uma cor
	ElseIf ( nLegenda == 2 )
		(cTempTab)->TMP_LEGEN := 'BR_PRETO'
	EndIf
	
	(cTempTab)->(MsUnlock())
	
		aRet := TxAHabil((cTempTab)->TMP_CODTEC)
	
		If Len(aRet) > 0
			aAdd(aHabAtd,aRet[1])
		EndIf 
	
		aRet := TxARegiao((cTempTab)->TMP_CODTEC)
	
		If Len(aRet) > 0
			aAdd(aRegAtd,aRet[1])
		EndIf 

	(cTempTab)->(DbSkip())
	
EndDo 
  
Return { cTempTab, cTempIdx, aColumns, aHabAtd, aRegAtd  }


//------------------------------------------------------------------------------
/*/{Protheus.doc} TxDadosCpo
Função auxiliar que retorna dados de um campo no SX3.

@sample 	TxDadosCpo( cCampo )

@param		cCampo	Nome do campo que deseja obter informações.
			
@return	aDados Dados do campo.
					[1] Título do campo.
					[2] Descrição do campo.

@since		13/11/2012
@version	P12
/*/
//------------------------------------------------------------------------------
Function TxDadosCpo( cCampo )

Local aArea	:= GetArea()
Local aDados	:= {}

DbSelectArea('SX3')		//Campos da tabela
SX3->( DbSetOrder(2) )	//X3_CAMPO
SX3->( DbGoTop() )

If ( SX3->( MsSeek( cCampo ) ) )

	AAdd( aDados, X3Titulo() )	//Retorna título do campo no X3
	AAdd( aDados, X3Descric() )	//Retorna descrição do campo no X3

EndIf

RestArea( aArea )

Return aDados         


//------------------------------------------------------------------------------
/*/{Protheus.doc} ApagarTemp
Função auxiliar que exclui arquivo temporário.

@sample 	ApagarTemp( cArquivo )

@param		cArquivo	Arquivo que deve ser apagado.
			
@return	aRet 		Resultado da operação.
						[1] Resultado - (0)Sucesso | (-1) Erro.
						[2] Descrição do erro, caso o resultado seja -1.

@since		23/11/2012
@version	P12
/*/
//------------------------------------------------------------------------------
Function ApagarTemp( cArquivo )

Local aRet 	:= {}
Local nResult	:= 0
Local cErro	:= ''

Default cArquivo := Nil

If ( cArquivo != Nil )

	If ( File( cArquivo + '.DBF' ) )
	
		(cArquivo)->(DbCloseArea())
		
		nResult := FErase( cArquivo + '.DBF' )
		
		If ( nResult != 0 )
			cErro = FError()
		Else
			If ( File( cArquivo + '.IDX' ) )
				FErase( cArquivo + '.IDX' )
			EndIf
		EndIf
		
		AAdd( aRet, { nResult, cErro } )
		
	EndIf
		
EndIf

Return aRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} TxAHabil
Função para criar tabela temporária com registros de recursos do 
Banco de Apoio para uso em rotinas do SIGATEC.

@sample TxAHabil(cCodAtend)

@param	ExpC1	Codigo do atendente.
			
@return	ExpA	Habilidades do Atendente.

@author		Anderson Silva	
@since		13/11/2012
@version	P12
/*/
//------------------------------------------------------------------------------
Function TxAHabil(cCodAtend)

Local aHabAtd 	 := {}
Local cDescHab	 := ""
Local nLinha 	 	 := 0
Local lTecXRh	 	 := SuperGetMv("MV_TECXRH",,.F.)	   			// Integracao Gestao de Servicos com RH?.
Local cDescHabil	 := ""
Local cDescEscal	 := ""
Local cDescItEsc	 := ""

If lTecXRh
	
	DbSelectArea("AA1")
	DbSetOrder(1)  
	
	DbSelectArea("RBI")
	DbSetOrder(1)
	
		
	If AA1->(DbSeek(xFilial("AA1")+cCodAtend))
			
		DbSelectArea("RBI")
		DbSetOrder(1)
			
		If RBI->(DbSeek(xFilial("RBI")+AA1->AA1_CDFUNC))
			
			aAdd(aHabAtd,{cCodAtend})
					
			While ( RBI->(!Eof()) .AND. RBI->RBI_FILIAL == xFilial("RBI") .AND. RBI->RBI_MAT == AA1->AA1_CDFUNC )
					
				cDescHabil := Capital(AllTrim(FDesc("RBG",RBI->RBI_HABIL,"RBG_DESC")))
				cDescEscal := Capital(AllTrim(FDesc("RBK",RBI->RBI_ESCALA,"RBK_DESCRI")))
				cDescItEsc := Capital(AllTrim(FDesc("RBL",RBI->RBI_ESCALA + RBI->RBI_ITESCA,"RBL_DESCRI")))
				nLinha := Len(aHabAtd)
				aAdd(aHabAtd[nLinha],{RBI->RBI_HABIL,cDescHabil,0,RBI->RBI_ESCALA,cDescEscal,RBI->RBI_ITESCA,cDescItEsc})
					
				RBI->(DbSkip())
			End
				
		EndIf
	EndIf
			
Else
	
	DbSelectArea("AA2")
	DbSetOrder(1)
	
	If AA2->(DbSeek(xFilial("AA2")+cCodAtend))
			
		aAdd(aHabAtd,{cCodAtend})
			
		While ( AA2->(!Eof()) .AND. AA2->AA2_FILIAL == xFilial("AA2") .AND. AA2->AA2_CODTEC == cCodAtend )
				
			cDescHab :=	Posicione("SX5",1,xFilial("SX5")+"A4"+AA2->AA2_HABIL,"X5_DESCRI")
			cDescHab := Capital(Alltrim(cDescHab))
			nLinha := Len(aHabAtd)
			aAdd(aHabAtd[nLinha],{AA2->AA2_HABIL,cDescHab,AA2->AA2_NIVEL,"","","",""})
				
			AA2->(DbSkip())
		End
			
	EndIf
			
EndIf

Return( aHabAtd )

//------------------------------------------------------------------------------
/*/{Protheus.doc} TxARegiao
Função que retorna as regioes de atendimento do atendentes.

@sample	TxARegiao(cCodAtend)

@param	ExpC1	Codigo do atendente.
			
@return	ExpA	Regiao de Atendimento.

@author		Anderson Silva	
@since		13/11/2012
@version	P12
/*/
//------------------------------------------------------------------------------
Function TxARegiao(cCodAtend)

Local aRegiao 	 := {}
Local nLinha 		 := 0
Local cDescReg 	 := ""
	
DbSelectArea("AA1")
DbSetOrder(1)

If AA1->(DbSeek(xFilial("AA1")+cCodAtend))
	If !Empty(AA1->AA1_REGIAO)	
		aAdd(aRegiao,{cCodAtend})
		cDescReg :=	Posicione("SX5",1,xFilial("SX5")+"A2"+AA1->AA1_REGIAO,"X5_DESCRI")
		cDescReg := Capital(Alltrim(cDescReg))
		nLinha := Len(aRegiao)
		aAdd(aRegiao[nLinha],{AA1->AA1_REGIAO,cDescReg+STR0028}) //" (Residência)"			
	EndIf
EndIf

DbSelectArea("ABU")
DbSetOrder(1)

If ABU->(DbSeek(xFilial("ABU")+cCodAtend)) 	
	If Len(aRegiao) == 0
		aAdd(aRegiao,{cCodAtend})
	EndIf	
	
	While ( ABU->(!Eof()) .AND. ABU->ABU_FILIAL == xFilial("ABU") .AND. ABU->ABU_CODTEC == cCodAtend )		
		If ABU->ABU_REGIAO <> AA1->AA1_REGIAO 
			cDescReg :=	Posicione("SX5",1,xFilial("SX5")+"A2"+ABU->ABU_REGIAO,"X5_DESCRI")
			cDescReg := Capital(Alltrim(cDescReg))
			nLinha := Len(aRegiao)
			aAdd(aRegiao[nLinha],{ABU->ABU_REGIAO,cDescReg})
		EndIf		
		ABU->(DbSkip())
	End		
EndIf
		
Return( aRegiao )

//------------------------------------------------------------------------------
/*/{Protheus.doc} TxRtDiaSem
Retorna o dia da semana.

@sample	TxRtDiaSem(dData)

@param	ExpD1	Data.
			
@return	ExpC	Dia da Semana.

@author		Anderson Silva	
@since		13/11/2012
@version	P12
/*/
//------------------------------------------------------------------------------
Function TxRtDiaSem(dData)
Local aSemana	:= {}
Local nPos		:= 0

aSemana := {{1,STR0029}	,;	//"Domingo"
			{2,STR0030}	,;	//"Segunda-feira"
			{3,STR0031}	,;	//"Terça-feira"
			{4,STR0032}	,;	//"Quarta-feira"
			{5,STR0033}	,;	//"Quinta-feira"
			{6,STR0034}	,;	//"Sexta-feira"
			{7,STR0035}} 	//"Sábado"
				
nPos := aScan(aSemana,{|x| x[1] == Dow(dData)})


Return( aSemana[nPos][2] )     

//------------------------------------------------------------------------------
/*/{Protheus.doc} TxCalenAtd
Funcao para criar o calendario do atendente utilizado CriaCalend.

@sample 	TxCalenAtd(dAlocDe,dAlocAte,cCodAtend,aCalendAtd,aCalendInf)

@param		ExpD1	Alocacao De. 
			ExpD2	Alocacao Ate.
			ExpC3	Codigo do atendente.
			ExpA4	Calendario do atendente (Referencia).
			ExpA5	Informacoes do calendario do atendente (Referencia).
			ExpC6	Turno a ser considerado para montar o calendario.
			ExpC7	Sequencia a ser considerada para montar o calendario. 
			ExpL8	Utiliza o CriaCalend para transferencia.
			ExpL9	Exibe a mensagem de help quando existir conflito de alocação?
			
@return		ExpL	Verdadeiro / Falso.

@author		Anderson Silva					
@since		23/11/2012
@version	P12
/*/ 
//------------------------------------------------------------------------------
Function TxCalenAtd(dAlocDe,dAlocAte,cCodAtend,aCalendAtd,aCalendInf,cTurno,cSequen,lTransf,lExibeHelp)

Local lRetorno  	:= .F.												//	Retorno da rotina.
Local aTabPadrao	:= {}        										//	Tabela de horario padrao.
Local aTabCalend	:= {}   											//	Calendario do atendente retornando pelo CriaCalend.
Local aPeriodos		:= {}   											// 	Calendario do atendente (Tratato). 
Local nX			:= 0       											//	Incremento utilizado no for.
Local lTecXRh 		:= SuperGetMv("MV_TECXRH",,.F.) 					//	Integracao Gestao de Servicos com RH?.
Local nTotalHrs	 	:= 0    											// 	Total de horas.
Local nDiasTrab	 	:= 0												//	Total de dias trabalhados. 			
Local nTotHrsTrb	:= 0												//	Total de horas trabalhadas.
Local cTurnoTrb		:= ""												//	Turno de trabalho.
Local cSeqTurno		:= "" 												//	Sequencia do turno.	
Local cHrEntrada	:= ""												//	Hora de entrada.
Local cHrSaida		:= ""	
Local l119			:= FindFunction("Tx119Rel") .AND. Tx119Rel()//Versão 11.9										//	Hora de saida.

Default dAlocDe 	:= cTod("//")  										//	Alocacao de.
Default dAlocAte	:= cTod("//") 										//	Alocacao ate.
Default cCodAtend	:= "" 												//	Codigo do atendente.
Default cTurno		:= "" 												//	Turno de trabalho.
Default cSequen		:= "" 												//	Sequencia do turno.   
Default aCalendAtd 	:= {}												//	Calendario do atendente (Referencia)
Default aCalendInf 	:= {}  												//	Informacoes do calendario (Referencia)
Default lTransf		:= .F. 												//	Utiliza o CriaCalend para transferencia de atendentes.
Default lExibeHelp 	:= .T.

DbSelectArea("AA1")
DbSetOrder(1)

If DbSeek(xFilial("AA1")+cCodAtend)
	
	If lTecXRh .And. !lTransf
		
		DbSelectArea("SRA")
		DbSetOrder(1)
		
		If DbSeek(xFilial("SRA")+AA1->AA1_CDFUNC)

			If l119
				If 	!Empty(cTurno)
			
					If cTurno == SRA->RA_TNOTRAB .AND. cSequen == SRA->RA_SEQTURN
							lRetorno := CriaCalend(	dAlocDe	   		,;	//01 -> Data Inicial do Periodo
												dAlocAte		,;	//02 -> Data Final do Periodo
												SRA->RA_TNOTRAB	,;	//03 -> Turno Para a Montagem do Calendario
												SRA->RA_SEQTURN ,;	//04 -> Sequencia Inicial para a Montagem Calendario
												@aTabPadrao		,;	//05 -> Array Tabela de Horario Padrao
												@aTabCalend		,;	//06 -> Array com o Calendario de Marcacoes
												SRA->RA_FILIAL  ,;	//07 -> Filial para a Montagem da Tabela de Horario
												SRA->RA_MAT		,;	//08 -> Matricula para a Montagem da Tabela de Horario
												SRA->RA_CC 		,;	//09 -> Centro de Custo para a Montagem da Tabela
												)
					
					Else					
							lRetorno := CriaCalend(	dAlocDe	   		,;	//01 -> Data Inicial do Periodo
													dAlocAte				,;	//02 -> Data Final do Periodo
													cTurno					,;	//03 -> Turno Para a Montagem do Calendario
													cSequen 				,;	//04 -> Sequencia Inicial para a Montagem Calendario
													@aTabPadrao			,;	//05 -> Array Tabela de Horario Padrao
													@aTabCalend			,;	//06 -> Array com o Calendario de Marcacoes
													SRA->RA_FILIAL  		,;	//07 -> Filial para a Montagem da Tabela de Horario
														)						
					EndIf
			
				EndIf
			Else
				lRetorno := CriaCalend(	dAlocDe	   		,;	//01 -> Data Inicial do Periodo
										dAlocAte		,;	//02 -> Data Final do Periodo
										SRA->RA_TNOTRAB	,;	//03 -> Turno Para a Montagem do Calendario
										SRA->RA_SEQTURN ,;	//04 -> Sequencia Inicial para a Montagem Calendario
										@aTabPadrao		,;	//05 -> Array Tabela de Horario Padrao
										@aTabCalend		,;	//06 -> Array com o Calendario de Marcacoes
										SRA->RA_FILIAL  ,;	//07 -> Filial para a Montagem da Tabela de Horario
										SRA->RA_MAT		,;	//08 -> Matricula para a Montagem da Tabela de Horario
										SRA->RA_CC 		,;	//09 -> Centro de Custo para a Montagem da Tabela
										)
			EndIf
			
				
			
		EndIf
	Else                    
		
		cTurnoTrb	:= IIF(Empty(cTurno),AA1->AA1_TURNO,cTurno)
		cSeqTurno	:= IIF(Empty(cSequen),"01",cSequen)
		
		lRetorno := CriaCalend(	dAlocDe	   		,;	//01 -> Data Inicial do Periodo
								dAlocAte		,;	//02 -> Data Final do Periodo
								cTurnoTrb		,;	//03 -> Turno Para a Montagem do Calendario
								cSeqTurno		,;	//04 -> Sequencia Inicial para a Montagem Calendario
								@aTabPadrao		,;	//05 -> Array Tabela de Horario Padrao
								@aTabCalend		,;	//06 -> Array com o Calendario de Marcacoes  
								xFilial("SR6")	,;	//07 -> Filial para a Montagem da Tabela de Horario
								)	
	EndIf 
	          
	If lRetorno
			             
		For nX := 1 To Len(aTabCalend) Step 2  
			If aTabCalend[nX][6] == "S"
				cHrEntrada := IntToHora(TxAjtHoras(aTabCalend[nX][3]))
				cHrSaida   := IntToHora(TxAjtHoras(aTabCalend[nX+1][3]))
				nTotHrsTrb := SubtHoras(aTabCalend[nX][1],cHrEntrada,aTabCalend[nX+1][1],cHrSaida)
				
				//Criar validação para o dia a dia.
				If l119 .AND. lExibeHelp .And. TxExistAloc(cCodAtend,aTabCalend[nX][1],cHrEntrada,aTabCalend[nX+1][1],cHrSaida,0)
						Help( ,, "TxExistAloc",, ;
							I18N( STR0055,;  // "Já existe alocação para o atendente no período de '#1[diaEnt]# - #2[horaEnt]#' a '#3[diaSai]# - #4[horaSai]#'"
							{aTabCalend[nX][1],cHrEntrada,aTabCalend[nX+1][1],cHrSaida}), 1, 0 )
						Return .F.	
				EndIf
				
				aAdd(aPeriodos,{aTabCalend[nX][1],TxRtDiaSem(aTabCalend[nX][1]),cHrEntrada,cHrSaida,IntToHora(nTotHrsTrb),aTabCalend[nX][8]})
				nTotalHrs	+= nTotHrsTrb   
				If aTabCalend[nX][4] == "1E"
					nDiasTrab	+= 1 
				EndIf	
			EndIf	
		Next nX
		
		aCalendAtd	:= aPeriodos
		aCalendInf	:= {nTotalHrs,nDiasTrab}   
		
	EndIf 
	
EndIf

Return( lRetorno )

/*/{Protheus.doc} TxSaldoCfg
Funcao para controlar o saldo de horas da configuracao da alocacao.

@sample 	TxSaldoCfg(cIdAloc,nValor,lSoma)

@param		ExpC1	Id. da configuracao da alocacao. 
			ExpN2	Quantidade de horas para compor o saldo.
			ExpL3	Tipo de operacao (.T. para devolver horas para o saldo / .F. para consumir o saldo de horas.) .F.(Default)
			
@return		ExpN	 Saldo de Horas.

@author		Anderson Silva					
@since		23/11/2012
@version	P12
*/
Function TxSaldoCfg(cIdAloc,nQtdHrs,lSoma)

Local aAreaABQ 	:= ABQ->(GetArea())
Local nSaldo	:= 0

Default cIdAloc := ""
Default nQtdHrs	:= 0
Default lSoma	:= .F.
                                 

DbSelectArea("ABQ")
DbSetOrder(1)   

If DbSeek(xFilial("ABQ")+cIdAloc)
 	nSaldo := IIF(lSoma,(ABQ->ABQ_SALDO+nQtdHrs),(ABQ->ABQ_SALDO-nQtdHrs))
	RecLock("ABQ",.F.)
	Replace ABQ->ABQ_SALDO With nSaldo
	MsUnLock()
EndIf

RestArea(aAreaABQ)

Return( nSaldo )    

/*/{Protheus.doc} TxAjtHoras
Ajusta o formato da horas. (Exemplo 1.3 para 1.5)

@sample TxAjtHoras(nHoras)

@param	ExpN1	Horas sem o ajuste.
			
@return	ExpN	Saldo de Horas. 

@author		Anderson Silva						
@since		23/11/2012
@version	P12
*/
Function TxAjtHoras(nHoras)

Local nHrsInt 	:= 0 
Local nResul	:= 0  
Local nHrsAjt	:= 0  

Default nHoras	:= 0

nHrsInt := Int(nHoras)   

nResul 	:= ( nHoras - nHrsInt ) * 100

nHrsAjt :=  ( nResul + ( nHrsInt * 60 ) ) / 60 

Return( nHrsAjt )

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TxLogFile()

Cria um Arquivo de Log dentro da pasta do startpath do appserver.ini.
O arquivo sera nomeado de acordo com o parametro + "-" + 

@param ExpC:Nome do Arquivo de Log. Ex: "atendimento" para gerar atendimento-20130131.log
@param ExpC:Texto a ser gravado no arquivo de log

/*/
//--------------------------------------------------------------------------------------------------------------------
Function TxLogFile(cLogName,cText)

Local cFileLog := ""		//Path do arquivo de log a ser gravado
Local nAux					//Auxilia na construcao do arquivo de log                                                                                  

cFileLog := TxLogPath(cLogName)
	
If File(cFileLog)
	nAux := FOpen(cFileLog, FO_READWRITE+FO_SHARED)		
Else
	nAux := FCreate(cFileLog,0)
EndIf
	
If nAux != -1
	FSeek(nAux,0,2)
	FWrite(nAux, AllTrim(DtoC(Date())) + " " + TIME() + " - " + cText + CRLF)
	FClose(nAux)	
EndIf
	
Return(.T.)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TxLogPath()

Retorna o nome do arquivo de log a partir do prefixo informado.

@param ExpC:Nome do Arquivo de Log. Ex: "atendimento" para gerar atendimento-20130131.log

@return cFileLog nome-data.log

/*/
//--------------------------------------------------------------------------------------------------------------------
Function TxLogPath(cLogName)

cFileLog  := ALLTRIM(GetPvProfString(GetEnvServer(),"startpath","",GetADV97()))

If Subs(cFileLog,Len(cFileLog),1) <> "\"
	cFileLog += "\"
EndIf
cFileLog += "GestaoServicos\"

MakeDir(cFileLog)

cFileLog += cLogName + "-" + AllTrim(DToS(Date())) + ".LOG"	  

Return cFileLog


//------------------------------------------------------------------------------
/*/{Protheus.doc} TxSX3Campo
Função auxiliar que retorna dados de um campo no SX3.

@sample 	TxSX3Campo( cCampo )

@param		cCampo	Nome do campo que deseja obter informações.
			
@return	aDados Dados do campo.
					[1] Título do campo.
					[2] Descrição do campo.
					[3] Tamanho do campo.
					[4] Decimais do campo.
					[5] Picture do campo.

@author	Danilo Dias
@since		13/11/2012
@version	P12
/*/
//------------------------------------------------------------------------------
Function TxSX3Campo( cCampo )

Local aArea	:= GetArea()
Local aDados	:= {}

DbSelectArea('SX3')		//Campos da tabela
SX3->( DbSetOrder(2) )	//X3_CAMPO
SX3->( DbGoTop() )

If ( SX3->( MsSeek( cCampo ) ) )

	AAdd( aDados, X3Titulo() )			//Retorna título do campo no X3
	AAdd( aDados, X3Descric() )			//Retorna descrição do campo no X3
	AAdd( aDados, TamSX3(cCampo)[1] )	//Retorna tamanho do campo
	AAdd( aDados, TamSX3(cCampo)[2] )	//Retorna quantidade de casas decimais do campo
	AAdd( aDados, Alltrim(X3Picture(cCampo)) )	//Retorna a picture do campo
	AAdd( aDados, SX3->X3_TIPO ) 
	AAdd( aDados, X3CBox() )

EndIf

RestArea( aArea )

Return aDados

/*
{Protheus.doc} checkSIX

Verifica se indice informado existe no dicionário.
Rotina utilizada para a realização de proteção dos indices novos no fonte

@param cALias  String - Tabela do dicionario
@param nOrder Integer - numero do indice a ser verificado.
	
@owner  rogerio.souza
@author  rogerio.souza
@version V11
@since   12/06/2013 
@return lRet Boolean
@history 
*/
Function checkSIX(cAlias, nOrder)
	Local aArea := GetArea()
	Local aAreaSIX := SIX->(GetArea())
	Local lRet := .F.
	
	SIX->(DbSetOrder(1))//INDICE+ORDEM
	If SIX->(MSSeek(cAlias+cValToChar(nOrder)))
		lRet := .T.
	EndIf
	
	RestArea(aAreaSIX)
	RestArea(aArea)
Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} AtCpyData
	Realiza a cópia dos dados de um modelo para outro
evitando sobrepor conteudo de alguns campos, informados na exceção

@sample 	CpyData

@since		23/09/2013
@version	P11.90

@param 		oMdlFrom, Objeto, Modelo de origem dos dados a serem copiado
@param 		oMdlTo, Objeto, Modelo destino dos dados
@param 		aNoCpos, Array, lista com os campos que não devem ter o conteúdo copiado

@return 	lRet, Logico, status da cópia dos dados

/*/
//------------------------------------------------------------------------------
Function AtCpyData( oMdlFrom, oMdlTo, aNoCpos )

Local lRet  := .T.
Local nCpos := 0

Local aStruFrom := oMdlFrom:GetStruct():GetFields()
Local aStruTo   := oMdlTo:GetStruct():GetFields()

Local lExAllStru := .F. 
Local xTmpValue   := Nil

Local lOkWhen   := .F.

lRet := ( Len( aStruFrom ) > 0 .And. Len( aStruTo ) > 0 )

If lRet
	For nCpos := 1 To Len( aStruTo )
		
		lExAllStru := ( aScan( aStruFrom, {|x| x[MODEL_FIELD_IDFIELD]==aStruTo[ nCpos, MODEL_FIELD_IDFIELD ] } ) > 0 .And. ;
						aScan( aNoCpos, aStruTo[ nCpos, MODEL_FIELD_IDFIELD ] ) == 0 )
		
		lOkWhen := If( Valtype(aStruTo[ nCpos, MODEL_FIELD_WHEN ]) == 'B', ; 
					Eval( aStruTo[ nCpos, MODEL_FIELD_WHEN ], oMdlTo ), ;
					.T. )
		
		If lExAllStru .And. lOkWhen
			xTmpValue := oMdlFrom:GetValue( aStruTo[ nCpos, MODEL_FIELD_IDFIELD ] )
			lRet := oMdlTo:SetValue( aStruTo[ nCpos, MODEL_FIELD_IDFIELD ], xTmpValue )
		EndIf
		
	Next nCpos
Else
	Help(,,'CPYMDL01',,STR0024,1,0)  // 'Estrutura dos campos vazia'
EndIf

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} Release119
	Verificação de Release,Campos e Tabelas para o GS

@sample 	Release119

@since		24/01/2014
@version	P11.90

@return 	lRet, Logico, validação do release

/*/		  
//------------------------------------------------------------------------------
Function Release119()
Local lRet	:= .F.

lRet := ABP->(FieldPos("ABP_ITRH"))> 0 .AND. AliasInDic("TFF") .AND. AliasInDic("TFL")

Return (lRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} AtErroMvc
	Captura o erro no objeto do mvc e gera o log. Pode ser usado tbm em execauto 

@sample 	AtErroMvc(oModel)

@since		24/02/2014
@version	P12

@param 		oMdl, Objeto, objeto do mvc MpFormModel/FwFormModel

/*/		  
//------------------------------------------------------------------------------
Function AtErroMvc( oMdl )

Local aMsgErro := {}

DEFAULT oMdl := FwModelActive()

		aMsgErro := oMdl:GetErrorMessage()

		AutoGrLog( STR0044 + ' [' + AllToChar( aMsgErro[1] ) + ']' )	//"Id do formulário de origem:"
		AutoGrLog( STR0045 + ' [' + AllToChar( aMsgErro[2] ) + ']' )	//"Id do campo de origem: "
		AutoGrLog( STR0046 + ' [' + AllToChar( aMsgErro[3] ) + ']' )	//"Id do formulário de erro: "
		AutoGrLog( STR0047 + ' [' + AllToChar( aMsgErro[4] ) + ']' )	//"Id do campo de erro: "
		AutoGrLog( STR0048 + ' [' + AllToChar( aMsgErro[5] ) + ']' )	//"Id do erro: "
		AutoGrLog( STR0049 + ' [' + AllToChar( aMsgErro[6] ) + ']' )	//"Mensagem do erro: "
		AutoGrLog( STR0050 + ' [' + AllToChar( aMsgErro[7] ) + ']' )	//"Mensagem da solução: "
		AutoGrLog( STR0051 + ' [' + AllToChar( aMsgErro[8] ) + ']' )	//"Valor atribuído: "
		AutoGrLog( STR0052 + ' [' + AllToChar( aMsgErro[9] ) + ']' )	//"Valor anterior: "
		
		If oMdl:GetModel(AllToChar( aMsgErro[3] )):ClassName() == 'FWFORMGRID' .And. ;
			oMdl:GetModel(AllToChar( aMsgErro[3])):GetLine() > 0
			
			AutoGrLog( STR0053 + ' [' + AllTrim( AllToChar( oMdl:GetModel(AllToChar( aMsgErro[3]) ):GetLine() ) ) + ']' )	//"Erro no Item: "
		EndIf

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} TxDiaTrab()
	Verfica se o dia informado é um dia trabalhado de acordo com o turno

@sample 	TxDiaTrab(dData, cTurno, cSeq)

@since		26/02/2014
@version	P12

@param 		dData dia a ser verificado
@param		cTurno turno que será verificado
@param		cSeq sequencia dos dias do turno 

/*/		  
//------------------------------------------------------------------------------

Function TxDiaTrab(dData, cTurno, cSeq)
       Local lRet := .F.
       Local aTabPadrao:= {}
       Local aTabCalend := {}
       Local lRetorno := .T.
       
       Default cSeq := "01"
       
       lRetorno := CriaCalend( dData              ,;    //01 -> Data Inicial do Periodo
                                                      dData        ,;    //02 -> Data Final do Periodo
                                                      cTurno             ,;    //03 -> Turno Para a Montagem do Calendario
                                                      cSeq         ,;    //04 -> Sequencia Inicial para a Montagem Calendario
                                                      @aTabPadrao        ,;    //05 -> Array Tabela de Horario Padrao
                                                      @aTabCalend        ,;    //06 -> Array com o Calendario de Marcacoes  
                                                      xFilial("SR6")    ,;    //07 -> Filial para a Montagem da Tabela de Horario
                                                      )
                                                      
       If Len(aTabCalend) > 0 .AND. Len(aTabCalend[1])>=6           
             If aTabCalend[1][6] == "S"
                    lRet := .T.
             EndIf        
       EndIf
       
Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} At020AltRH()
Monta o array aCampos para replicar as informações no cadastro de atendente

@since 18/03/2014
@version 1.0
/*/
//------------------------------------------------------------------------------
Function TxTransfAA1(cEmpAnt, cEmpAte,cFilDe, cFilAte,  cMatDe, cMatAte, cCcDe, cCcuAte, cFuncDe, cFuncAte,;
						cTurnDe, cTurnAte, cSeqDe, cSeqAte, cNomDe, cNomAte)
Local aCampos := {}
Local lInteRHAA1	:= If(FindFunction("IntegRHAA1"),IntegRHAA1(),.F.)
Default cEmpAnt	:= ""
Default cEmpAte	:= ""
Default cFilDe	:= ""
Default cFilAte	:= ""
Default cMatDe	:= ""
Default cMatAte	:= ""
Default cCcDe		:= ""
Default cCcuAte	:= ""

If lInteRHAA1

	//Mudança de Filial
	If cEmpAte == cEmpAnt .And. cFilDe <> cFilAte 
		Aadd(aCampos,{"RA_FILIAL",cFilAte})
	EndIf			
	
	//Mudança de Centro de Custo
	If cEmpAte == cEmpAnt .And. cCcDe <> cCcuAte
		Aadd(aCampos,{"RA_CC",cCcuAte})
	EndIf
	
	//Mudança de Matricula
	If cEmpAte == cEmpAnt .And. cMatDe <> cMatAte
		Aadd(aCampos,{"RA_MAT",cMatAte})
	EndIf
	
	//Mudança de Funçao
	If cEmpAte == cEmpAnt .And. cFuncDe <> cFuncAte
		Aadd(aCampos,{"RA_CODFUNC",cFuncAte})
	EndIf
	
	//Mudança de Turno
	If cEmpAte == cEmpAnt .And. cTurnDe <> cTurnAte
		Aadd(aCampos,{"RA_TNOTRAB",cTurnAte})
	EndIf
	
	//Mudança de Sequencia
	If cEmpAte == cEmpAnt .And. cSeqDe <> cSeqAte
		Aadd(aCampos,{"RA_SEQTURN",cSeqAte})
	EndIf
	
	//Mudança de Nome
	If cEmpAte == cEmpAnt .And. cNomDe <> cNomAte
		Aadd(aCampos,{"RA_NOME",cNomAte})
	EndIf
	
	At020AltRH(cMatDe,cFilDe, aCampos)

EndIf

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} IntegRHAA1()
Validação de integração Gest.Serv. com RH para replicar as informações no cadastro de atendente

@since 03/07/2014
@version 1.0
/*/
//------------------------------------------------------------------------------
Function IntegRHAA1()
Local lRet := SuperGetMv("MV_TECXRH",,.F.) .And. FindFunction("At020AltRH")

Return lRet

Static Function GetSqlPeri(aPeriodos)
	Local cRet := ""
	Local nI := 1
	Local dDtIni := Nil	
	Local cHrIni := Nil
	Local dDtFim := Nil
	Local cHrFim := Nil
	
	If Len(aPeriodos)> 0
		cRet += " AND ( "
		
		For nI := 1 To Len( aPeriodos )
		
			dDtIni := aPeriodos[nI][1]
			cHrIni := aPeriodos[nI][2]
			dDtFim := aPeriodos[nI][3]
			cHrFim := aPeriodos[nI][4]
		
			If ( dDtIni = dDtFim )	//Quando as datas de início e fim do período forem iguais
		
				cRet += " ( ( ABB_DTINI = '" + DtoS(dDtIni) + "' AND ABB_HRINI >= '" + cHrIni + "' AND ABB_HRINI <= '" + cHrFim + "' ) OR" 					//Agendas que comecem dentro do período
				cRet += " ( ABB_DTFIM = '" + DtoS(dDtIni) + "' AND ABB_HRFIM >= '" + cHrIni + "' AND ABB_HRFIM <= '" + cHrFim + "' ) OR" 							//Agendas que terminem dentro do período
				cRet += " ( ABB_DTINI = '" + DtoS(dDtIni) + "' AND ABB_HRINI < '" + cHrIni + "' AND ABB_DTFIM = '" + DtoS(dDtFim) + "' AND ABB_HRFIM > '" + cHrFim + "' ) OR"	//Agendas que comecem antes e termine depois do período, tendo a mesma data de início e fim
		       cRet += " ( ABB_DTINI < '" + DtoS(dDtIni) + "' AND ABB_DTFIM > '" + DtoS(dDtFim) + "' ) )"			  											//Agendas que comecem antes e termine depois do período, tendo data de início e fim diferentes
		
			Else					//Quando as datas de início e fim do período forem diferentes
		
				cRet += " ( ( ABB_DTINI = '" + DtoS(dDtIni) + "' AND ABB_HRINI >= '" + cHrIni + "' ) OR"		//Agendas que comecem dentro do período (Data Inicial)
				cRet += " ( ABB_DTINI = '" + DtoS(dDtFim) + "' AND ABB_HRINI <= '" + cHrFim + "' ) OR"				//Agendas que comecem dentro do período (Data Final)
			   	cRet += " ( ABB_DTFIM = '" + DtoS(dDtIni) + "' AND ABB_HRFIM >= '" + cHrIni + "' ) OR"				//Agendas que terminem dentro do período
				cRet += " ( ABB_DTINI = '" + DtoS(dDtIni) + "' AND ABB_DTFIM = '" + DtoS(dDtFim) + "' ) )"				//Agendas que comecem e terminem nas mesmas datas do período
		
			EndIf
			
			If ( Len(aPeriodos) > nI )
				cRet += " OR"
			Else
				cRet += " )"
			EndIf
			
		Next nI
	EndIf
	
Return cRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} ExistFilTFF()
Verifica se o campo ABQ_FILTFF existe no banco

@since 24/02/2015
@version 11.9
/*/
//------------------------------------------------------------------------------
Function ExistFilTFF()

Local lRet     := .F.
Local aAreaABQ := GetArea()

DbSelectArea("ABQ")
lRet := ABQ->(FieldPos("ABQ_FILTFF"))>0 // Filial do Recursos Humanos 

RestArea(aAreaABQ)

RETURN lRet