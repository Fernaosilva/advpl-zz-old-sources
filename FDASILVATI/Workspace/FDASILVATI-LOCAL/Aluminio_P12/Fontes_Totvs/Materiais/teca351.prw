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

//-------------------------------------------------------------------
/*/{Protheus.doc} TECA351()

Chamada de menu. Envio de Beneficio ao RH

 
@author Vendas CRM
@since 20/02/2013
/*/
//-------------------------------------------------------------------- 
Function TECA351()

If FindFunction("TxRelease") .AND. TxRelease()
	If MsgYesNo(STR0002,STR0001)//"Benefícios do Contrato"//"Deseja processar o envio de beneficios ao RH?"
		MsgRun(STR0004, STR0003, { || At351Init() } )//"Aguarde..."//"Enviando benefícios de contrato ao RH. Aguarde..."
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
Function At351Init()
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
Local lRel119 := (FindFunction("Tx119Rel") .And. Tx119Rel())

Local oOpcao
Local oDlg
Local oBtn
Local nOpcao		:= 1

If lRel119

	AjustaSX1()

	//----------------------------------------------------------------------------------------------
	// Estrutura do aValores
	// [n]
	// [n][1] - matricula do funcionario
	// [n][2] - codigo da verba do beneficio
	// [n][3] - valor acumulado (total) do beneficio
	// [n][4] - qtde acumulado (dias ou horas) trabalhadas do atendente - necessaria para validar qtde min para pagar o beneficio
	// [n][5] - qtde minima exigida para pagar o beneficio da verba 
	//----------------------------------------------------------------------------------------------
	
	DEFINE DIALOG oDlg TITLE "Envio dos Contratos de" FROM 00,00 TO 100,170 PIXEL // Envio dos Contratos de
	
		oDlg:LEscClose := .F.
		
		oOpcao := TRadMenu():New(05,05,{"Manutenção","Gestão Contratos"},,oDlg,,,,,,,,60,80,,,,.T.) //"Gestão de Serviços","Gestão de Contratos"
		
		oOpcao:bSetGet := {|x|IIf(PCount()==0,nOpcao,nOpcao:=x)}
		
		oBtn := TButton():New(30,15,'Confirmar',oDlg,{||nOpcao,oDlg:End()},55,15,,,.F.,.T.,.F.,,.F.,,,.F. ) //'Confirmar'
	
	ACTIVATE DIALOG oDlg CENTERED	
	
	If nOpcao == 1
		lGct := .F.
	Else
		lGct := .T.
	EndIf

EndIf

cAlias := At351Qry(nOpcao)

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
			nFator 		:= ((cAlias)->AB9_DTFIM - (cAlias)->AB9_DTINI) + 1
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
			If lRel119
				cCusto := If(!lGct,(cAlias)->AAH_CCUSTO,(cAlias)->ABS_CCUSTO)				
				If Empty(cCusto)
					cCusto := (cAlias)->RA_CC//por padrão pega centro de custo do funcionário
				EndIf
			Else
				cCusto := (cAlias)->AAH_CCUSTO
			EndIf
			AADD(aValores, {(cAlias)->RA_MAT, (cAlias)->RV_COD, nValorBenef, nFator ,(cAlias)->ABP_QTDMIN, (cAlias)->RV_TIPO , (cAlias)->RA_FILIAL, cCusto, {(cAlias)->AB9RECNO} })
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
	cRetorno := At351EnvRH(aBenefPagar)
	
	//Cria log com o retorno do envio e com os beneficios que nao atingiram a quantidade mínima para pagamento
	At351Log(cRetorno)
EndIf

Return




//-------------------------------------------------------------------
/*/{Protheus.doc} At351Qry()

Gera a tabela temporaria para trazer os beneficios a serem enviados ao RH

@return cAlias

@author Vendas CRM
@since 20/02/2013
/*/
//-------------------------------------------------------------------- 
Function At351Qry(nOpcao)

Local cAlias		:= GetNextAlias()
Local cSinalCon	:= If(Trim(Upper(TcGetDb())) $ "ORACLE,POSTGRES,DB2,INFORMIX","||","+") //Sinal de concatenação (Igual ao ADMXFUN)
Local dDataIni		
Local dDataFim
Local cDataExp 	:= ''
Local cContrGct	:= '%%'
Local cPerg		:=	"TECA351A"

If nOpcao == 1
	cCusto 	:= "%AAH.AAH_CCUSTO%"
	cOrigem	:= "%%"
	cExpCon	:= "%ABQ.ABQ_CONTRT"+cSinalCon+"ABQ.ABQ_ITEM%"
	cEntida	:= '2'
	cJoinContr	:= "%JOIN "+RetSqlName("ABP")+" ABP ON (ABP.ABP_FILIAL='"+xFilial("ABP")+"' AND ABQ.ABQ_CONTRT = ABP.ABP_COD AND ABQ.ABQ_PRODUT = ABP.ABP_CODPRO AND ABP.D_E_L_E_T_= ' ')"+;
					"JOIN "+RetSqlName("AAH")+" AAH ON (AAH.AAH_FILIAL='"+xFilial("AAH")+"' AND AAH.AAH_CONTRT = ABQ.ABQ_CONTRT AND AAH.D_E_L_E_T_= ' ')%" 
Else
	cCusto 	:= "%ABS.ABS_CCUSTO%"
	cOrigem	:= "% ABQ.ABQ_ORIGEM = 'CN9' AND %"
	cExpCon	:= "%ABQ.ABQ_CONTRT"+cSinalCon+"ABQ.ABQ_ITEM"+cSinalCon+"ABQ.ABQ_ORIGEM%"
	cEntida	:= ''
	cJoinContr	:= "%JOIN "+RetSqlName("CN9")+" CN9 ON (CN9.CN9_FILIAL='"+xFilial("CN9")+"' AND CN9.CN9_NUMERO = ABQ.ABQ_CONTRT AND CN9.D_E_L_E_T_= ' ') "+;
					"JOIN "+RetSqlName("TFF")+" TFF ON (TFF.TFF_FILIAL='"+xFilial("TFF")+"' AND TFF.TFF_CONTRT = CN9.CN9_NUMERO AND TFF.D_E_L_E_T_= ' ') "+;
					"JOIN "+RetSqlName("ABP")+" ABP ON (ABP.ABP_FILIAL='"+xFilial("ABP")+"' AND ABP.ABP_ITRH = TFF.TFF_COD AND ABP.D_E_L_E_T_= ' ') "+;
				   	"JOIN "+RetSqlName("TFL")+" TFL ON (TFL.TFL_FILIAL='"+xFilial("TFL")+"' AND TFL.TFL_CODIGO = TFF.TFF_CODPAI AND TFL.D_E_L_E_T_= ' ') "+;
				   	"JOIN "+RetSqlName("ABS")+" ABS ON (ABS.ABS_FILIAL='"+xFilial("ABS")+"' AND ABS.ABS_LOCAL = TFL.TFL_LOCAL AND ABS.D_E_L_E_T_= ' ')%"
EndIf	

If FindFunction("Tx119Rel") .And. Tx119Rel()
	If Release119() .AND. nOpcao == 2
		If Pergunte(cPerg,.T.)
			cMvpar1	:= ALLTRIM(MV_PAR01)
	 		cMvpar2	:= ALLTRIM(MV_PAR02)	
	
			cContrGct := "%CN9.CN9_NUMERO >='" + %exp:cMvpar1% + "' AND CN9.CN9_NUMERO <= '" + %exp:cMvpar2% + "' AND %"
		EndIf
	EndIf
EndIf


//Verifica Periodo de Apontamente(MV_PAPONTA)
PerAponta(@dDataIni,@dDataFim)

cDataExp := "%AB9.AB9_DTINI >='" + DtoS(dDataIni) + "' AND AB9.AB9_DTINI <= '" + DtoS(dDataFim) + "'%"


BeginSQL alias cAlias
	column AB9_DTINI as Date
	column AB9_DTFIM as Date
	
SELECT
	SRA.RA_FILIAL,
	SRA.RA_MAT,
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
	AB9.R_E_C_N_O_ AB9RECNO	
		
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
		AB9.AB9_BENENV = 'F'	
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
Function At351EnvRH(aBenefPagar)
Local cRet			:= ''
Local aCabec    	:= {}
Local aItens    	:= {}
Local aItensFinal	:= {}
Local nI			:= 0
Local nJ			:= 0
Local cUltMat		:= ''
Local lErro		:= .F.


PRIVATE lMsErroAuto := .F.


//obs: aBenefPagar esta ordenado por Filial, Matricula


For nI := 1 to Len(aBenefPagar)

	cUltMat := aBenefPagar[nI][VAL_MAT]
	nPosFunc := AScan(aCabec, {|x| AllTrim(x[2]) == AllTrim(aBenefPagar[nI][VAL_MAT]) } ) 
	
	If nPosFunc == 0 //Inclui o funcionario no aCabec apenas uma vez
		Aadd(aCabec,{"RA_FILIAL"  ,aBenefPagar[nI][VAL_FILIAL] 		,Nil  })		
		aadd(aCabec,{"RA_MAT"     ,aBenefPagar[nI][VAL_MAT] 		 	,Nil  })
	End
	aItens := {}
	Aadd(aItens,{"RC_FILIAL"		,	xFilial("SRC")				,	Nil })
	Aadd(aItens,{"RC_MAT"		,	aBenefPagar[nI][VAL_MAT]		,	Nil })
	Aadd(aItens,{"RC_PD"  		,	aBenefPagar[nI][VAL_VERBA]	,	Nil })
	Aadd(aItens,{"RC_TIPO1" 		,	"V"								,	Nil })
	Aadd(aItens,{"RC_VALOR"		,	aBenefPagar[nI][VAL_VALOR]	,	Nil })
	Aadd(aItens,{"RC_CC"			,	aBenefPagar[nI][VAL_CCUSTO]	,	Nil })
	Aadd(aItensFinal, aItens)
	
	
	//roda o ExecAuto para cada funcionario diferente. Agrupa os dados nos arrays aCabec e aItensFinal e processa cada funcionario
	//executa esse processo quando for o ultimo registro de um determinado funcionario (olha o próximo -> nI+1)
	If (nI == Len(aBenefPagar)) .OR. (!Empty(cUltMat) .AND. (cUltMat <> aBenefPagar[nI+1][VAL_MAT]))
		MsExecAuto({|w,x,y,z| GPEA090(w,x,y,z)} , nil ,aCabec,aItensFinal,4 ) // 3 - Inclusão, 4 - Alteração, 5 - Exclusão
		//limpa arrays para guardar os dados do proximo funcionario
		aCabec 		:= {}
		aItensFinal	:= {}
		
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

//------------------------------------------------------------------------------
/*/{Protheus.doc} AjustaSX1
	Cria as perguntas

@sample 	AjustaSX1()

@return	Nil 
@author	Serviços
@since		25/09/2014       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Static Function AjustaSX1()

Local cPerg := 'TECA351A'

PutSx1( cPerg,"01", "Contrato de ?"		, " ", " ", "mv_ch1", "C", TAMSX3('CN9_NUMERO')[1], 0, 0, "G", "", "CN9001"   , "", "", "MV_PAR01", Nil	, Nil,	Nil, Nil, Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Informe o Contrato de."} )
PutSx1( cPerg,"02", "Contrato Ate ?"		, " ", " ", "mv_ch2", "C", TAMSX3('CN9_NUMERO')[1], 0, 0, "G", "", "CN9001"   , "", "", "MV_PAR02", Nil	, Nil,	Nil, Nil, Nil    	, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, {"Informe o Contrato ate."} )

Return
