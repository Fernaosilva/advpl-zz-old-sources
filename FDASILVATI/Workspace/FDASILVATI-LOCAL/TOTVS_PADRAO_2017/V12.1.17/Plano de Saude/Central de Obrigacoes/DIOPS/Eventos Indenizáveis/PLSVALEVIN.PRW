#Include 'totvs.ch'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDEVI01

Fonte criado para implementacao das regras de validacao da DIOPS quadro EVENTOS INDENIZAVEIS

@return lRetorno	aRetorno - array com log de erros

@author Roger C
@since 03/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSVALEVIN(aItensRegras,nB8LRecno)
Local cFuncao				:=	"" 
Local nRegras				:= 0
Local aRetorno				:= {}
Default aItensRegras	:= { '1','2','3','4','5' }
Default nB8LRecno		:= 0

	If ExisteBalDIOPS(,,B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO)

		For nRegras := 1 TO Len(aItensRegras)
		
			cFuncao := "PLVLDEVI" + StrZero(Val(aItensRegras[nRegras]),2) + "(" + AllTrim(Str(nB8LRecno)) + ")" 
			lRetorno := &cFuncao 
			aAdd(aRetorno,{aItensRegras[nRegras],lRetorno})
		
		Next nFor

	Else

		cMsgErro	:= "Balancete para o compromisso " + allTrim(B3D->B3D_CODIGO) + " do ano " + allTrim(B3D->B3D_ANO) + ", não encontrado. Por favor, enviar."
		aAdd(aRetorno,{cMsgErro,.F.})

	EndIf

Return aRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDEVI01

Funcao criada para validar Critica EI01
Valida o código do tipo de evento utilizado

@return lRetorno .F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 03/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDEVI01()
Local lRetorno	:= .F.

lRetorno	:= !Empty( getInfoCdEve( B8L->B8L_CODIGO ) )

Return lRetorno


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDEVI02

Funcao criada para validar Critica EI02
Somatório dos Novos Avisos de Eventos com o total da Conta Contábil respectiva

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 03/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDEVI02()
Local lRetorno	:= .F.
Local cWhere 	:= " AND B8L_CODIGO BETWEEN '33' AND '46' "
Local aConta	:= { '411111011','411111014','411111017','411111021','411111024','411111027','411111031','411111034','411111037','411111041','411111044','411111047','411111051',;
	'411111054','411111057','411111061','411111064','411111067','411121011','411121014','411121017','411121021','411121024','411121027','411121031','411121034','411121037',;
	'411121041','411121044','411121047','411121051','411121054','411121057','411121061','411121064','411121067' }
	
lRetorno	:= PlVldEVIGe(cWhere, aConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDEVI03

Funcao criada para validar Critica EI03
Somatório de baixas por glosa com o total da Conta Contábil respectiva

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 03/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDEVI03()
Local lRetorno	:= .F.
Local cWhere	:= " AND B8L_CODIGO BETWEEN '47' AND '60' " 
Local aConta	:= { '411111012','411111015','411111022','411111025','411111032','411111035','411111042','411111045','411111052','411111055','411111062','411111065','411121012',;
	'411121015','411121022','411121025','411121032','411121035','411121042','411121045','411121052','411121055','411121062','411121065' }

lRetorno	:= PlVldEVIGe(cWhere, aConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDEVI04

Funcao criada para validar Critica EI04
Somatório de outras recuperações com o total da Conta Contábil respectiva

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 03/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDEVI04()
Local lRetorno	:= .F.
Local cWhere	:= " AND B8L_CODIGO BETWEEN '65' AND '78' "
Local aConta	:= { '411111013','411111016','411111019','411111023','411111026','411111029','411111033','411111036','411111039','411111043','411111046','411111049','411111053',;
	'411111056','411111059','411111063','411111066','411111069','411121013','411121016','411121019','411121023','411121026','411121029','411121033','411121036','411121039',;
	'411121043','411121046','411121049','411121053','411121056','411121059','411121063','411121066','411121069' }

lRetorno	:= PlVldEVIGe(cWhere, aConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDEVI05

Funcao criada para validar Critica EI11
Somatório de outras recuperações do primeiro mês com o total da Conta Contábil respectiva

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 03/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDEVI05()
Local lRetorno	:= .F.
Local cWhere	:= " AND B8L_CODIGO = '79' "
Local aConta	:= { '211119041','231119041','211129041','231129041' } 

lRetorno	:= PlVldEVIGe(cWhere, aConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlVldEVIGe

Funcao criada para validar Critica do Eventos Indenizáveis

@Parametros recebidos:
cCampo	-> Nome do campo referente ao mês do trimestre que irá validar
aConta	-> Array contendo as contas contábeis que validarão o total dos campos  

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 22/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlVldEVIGe(cWhere, aConta,oModel)
	Local lRet := .T.
	Local cSql 	:= ""
	Local cCodOpe := ""
	Local cCodObr := ""
	Local cAnoCmp := ""
	Local cCdComp:= ""	
	Local cConta 	:= ""	
	Local nSldCob	:= 0
	Local nVez		:= 0

	Default oModel	:= Nil	
	Default cWhere	:= ''
	Default aConta	:= {}
	
	If Empty(aConta)
		Return(.F.)
	EndIf	

	For nVez := 1 to Len(aConta)
		cConta += aConta[nVez]+','   
	Next
	cConta := FormatIn(cConta,",")
	
	If oModel == Nil
		cCodOpe := AllTrim(B3D->B3D_CODOPE)
		cCodObr := AllTrim(B3D->B3D_CODIGO)
		cAnoCmp := AllTrim(B3D->B3D_ANO)
		cCdComp := AllTrim(B3D->B3D_CODIGO)	
	Else
		cCodOpe	:= AllTrim(oModel:GetValue( 'B8LMASTER', 'B8L_CODOPE' )) 
		cCodObr	:= AllTrim(oModel:GetValue( 'B8LMASTER', 'B8L_CODOBR' )) 
		cAnoCmp	:= AllTrim(oModel:GetValue( 'B8LMASTER', 'B8L_ANOCMP' )) 
		cCdComp := AllTrim(oModel:GetValue( 'B8LMASTER', 'B8L_CDCOMP' ))
	EndIf

	cSql := " SELECT SUM(B8L_VLMES1+B8L_VLMES2+B8L_VLMES3) VALOR "
	cSql += "	FROM " + RetSqlName("B8L") 
	cSql += "	WHERE B8L_FILIAL = '" + xFilial("B8L") + "' " 
	cSql += "			AND B8L_CODOPE = '" + cCodOpe + "' "
	cSql += "			AND B8L_CODOBR = '" + cCodObr + "' "
	cSql += "			AND B8L_ANOCMP = '" + cAnoCmp + "' "
	cSql += "			AND B8L_CDCOMP = '" + cCdComp + "' "
	cSql += cWhere
	cSql += " 			AND D_E_L_E_T_ = ' ' " 	
		
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCON",.F.,.T.)

	If !TRBCON->(Eof())	
		// Se há dados sobre o quadro, guarda valor para comparação com a conta	
		nSldCob	:= TRBCON->VALOR
	Else
		// Se nao há dados sobre o quadro, aborta validação retornando Verdadeiro
		Return(.T.)			
	EndIf
	TRBCON->(dbCloseArea())

	cSql := " SELECT SUM(B8A_SALFIN) AS VALCTB "
	cSql += "	FROM " + RetSqlName("B8A") 
	cSql += "	WHERE B8A_FILIAL = '" + xFilial("B8A") + "' " 
	cSql += "			AND B8A_CODOPE = '" + cCodOpe + "' "
	cSql += "			AND B8A_CODOBR = '" + cCodObr + "' "
	cSql += "			AND B8A_ANOCMP = '" + cAnoCmp + "' "
	cSql += "			AND B8A_CDCOMP = '" + cCdComp + "' "
	cSql += "			AND B8A_CONTA  IN " + cConta + " "
	cSql += " 			AND D_E_L_E_T_ = ' ' " 	
		
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBB8A",.F.,.T.)

	If !TRBB8A->(Eof())	
		lRet := ( TRBB8A->VALCTB == nSldCob )
	Else
		lRet	:= .F.			
	EndIf
	TRBB8A->(dbCloseArea())
	 
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getInfoCdEve

Retorna descrição do código de Eventos Indenizáveis - tabela de dominio ANS

@author Roger C
@since 07/12/2017
/*/
//--------------------------------------------------------------------------------------------------
function getInfoCdEve( cCodigo, lRetLogico )

local aInfoEve := {}
local cRetorno := ""
 
default cCodigo := ""
default lRetLogico	:= .F.

aAdd(aInfoEve,{"33","Novos avisos referentes a eventos ocorridos no mês " } )
aAdd(aInfoEve,{"34","Novos avisos referentes a eventos ocorridos no mês n-1 " } )
aAdd(aInfoEve,{"35","Novos avisos referentes a eventos ocorridos no mês n-2 " } )
aAdd(aInfoEve,{"36","Novos avisos referentes a eventos ocorridos no mês n-3 " } )
aAdd(aInfoEve,{"37","Novos avisos referentes a eventos ocorridos no mês n-4 " } )
aAdd(aInfoEve,{"38","Novos avisos referentes a eventos ocorridos no mês n-5 " } )
aAdd(aInfoEve,{"39","Novos avisos referentes a eventos ocorridos no mês n-6 " } )
aAdd(aInfoEve,{"40","Novos avisos referentes a eventos ocorridos no mês n-7 " } )
aAdd(aInfoEve,{"41","Novos avisos referentes a eventos ocorridos no mês n-8 " } )
aAdd(aInfoEve,{"42","Novos avisos referentes a eventos ocorridos no mês n-9 " } )
aAdd(aInfoEve,{"43","Novos avisos referentes a eventos ocorridos no mês n-10 " } )
aAdd(aInfoEve,{"44","Novos avisos referentes a eventos ocorridos no mês n-11 " } )
aAdd(aInfoEve,{"45","Novos avisos referentes a eventos ocorridos no mês n-12 " } )
aAdd(aInfoEve,{"46","Novos avisos referentes a eventos ocorridos no mês n-13 e anteriores a essa data " } )
aAdd(aInfoEve,{"47","Baixa de evento por glosa referentes a eventos ocorridos no mês " } )
aAdd(aInfoEve,{"48","Baixa de evento por glosa referentes a eventos ocorridos no mês n-1 " } )
aAdd(aInfoEve,{"49","Baixa de evento por glosa referentes a eventos ocorridos no mês n-2 " } )
aAdd(aInfoEve,{"50","Baixa de evento por glosa referentes a eventos ocorridos no mês n-3 " } )
aAdd(aInfoEve,{"51","Baixa de evento por glosa referentes a eventos ocorridos no mês n-4 " } )
aAdd(aInfoEve,{"52","Baixa de evento por glosa referentes a eventos ocorridos no mês n-5 " } )
aAdd(aInfoEve,{"53","Baixa de evento por glosa referentes a eventos ocorridos no mês n-6 " } )
aAdd(aInfoEve,{"54","Baixa de evento por glosa referentes a eventos ocorridos no mês n-7 " } )
aAdd(aInfoEve,{"55","Baixa de evento por glosa referentes a eventos ocorridos no mês n-8 " } )
aAdd(aInfoEve,{"56","Baixa de evento por glosa referentes a eventos ocorridos no mês n-9 " } )
aAdd(aInfoEve,{"57","Baixa de evento por glosa referentes a eventos ocorridos no mês n-10 " } )
aAdd(aInfoEve,{"58","Baixa de evento por glosa referentes a eventos ocorridos no mês n-11 " } )
aAdd(aInfoEve,{"59","Baixa de evento por glosa referentes a eventos ocorridos no mês n-12 " } )
aAdd(aInfoEve,{"60","Baixa de evento por glosa referentes a eventos ocorridos no mês n-13 e anteriores a data" } )
aAdd(aInfoEve,{"65","Outras recuperações referentes a eventos ocorridos no mês " } )
aAdd(aInfoEve,{"66","Outras recuperações referentes a eventos ocorridos no mês n-1 " } )
aAdd(aInfoEve,{"67","Outras recuperações referentes a eventos ocorridos no mês n-2 " } )
aAdd(aInfoEve,{"68","Outras recuperações referentes a eventos ocorridos no mês n-3 " } )
aAdd(aInfoEve,{"69","Outras recuperações referentes a eventos ocorridos no mês n-4 " } )
aAdd(aInfoEve,{"70","Outras recuperações referentes a eventos ocorridos no mês n-5 " } )
aAdd(aInfoEve,{"71","Outras recuperações referentes a eventos ocorridos no mês n-6 " } )
aAdd(aInfoEve,{"72","Outras recuperações referentes a eventos ocorridos no mês n-7 " } )
aAdd(aInfoEve,{"73","Outras recuperações referentes a eventos ocorridos no mês n-8 " } )
aAdd(aInfoEve,{"74","Outras recuperações referentes a eventos ocorridos no mês n-9 " } )
aAdd(aInfoEve,{"75","Outras recuperações referentes a eventos ocorridos no mês n-10 " } )
aAdd(aInfoEve,{"76","Outras recuperações referentes a eventos ocorridos no mês n-11 " } )
aAdd(aInfoEve,{"77","Outras recuperações referentes a eventos ocorridos no mês n-12 " } )
aAdd(aInfoEve,{"78","Outras recuperações referentes a eventos ocorridos no mês n-13 e anteriores a essa data " } )
aAdd(aInfoEve,{"79","PEONA " } )

nPos := ascan( aInfoEve, {|x| x[1] == allTrim(cCodigo) } )

if ( nPos > 0 )
	cRetorno := aInfoEve[nPos][2]
endif

Return( IIf(lRetLogico, !Empty(cRetorno), cRetorno) )

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSCRIEVIN

Funcao que cria os demais itens do quadro Eventos Indenizáveis 

@author RogerC
@since 03/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSCRIEVIN(cCodOpe,cCodObr,cCdComp,cAnoCmp)
	Local cRefere		:= B3DRefere()
	Local nFor			:= 0
	Local lRet			:= .T.
	Default cCodOpe	:= ""
	Default cCodObr	:= ""
	Default cCdComp	:= ""
	Default cAnoCmp	:= ""

	//Insere os demais itens no quadro
	For nFor := 33 TO 79

		// Descarta códigos de 61 a 64 que nao existem	
		If nFor >= 61 .and. nFor <= 64
			Loop
		EndIf

		//Monta o where para verificar se existe o item no quadro
		cWhrQuadro := GetWhrQuadro("B8L",cCodOpe,cCodObr,cAnoCmp,cCdComp)
		cWhrQuadro += " AND B8L_CODIGO = '"+StrZero(nFor,2)+"' "

		//Verifica se ja foi inserido algum item no quadro
		If !ExisteEveInd(cWhrQuadro)
			//Vou inserir o vencto nao encontrado
			InsereEveInd(cCodOpe,cCodObr,cAnoCmp,cRefere,cCdComp,StrZero(nFor,2))

		EndIf
		
	Next nFor

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExisteEveInd

Funcao verifica se existe um evento no quadro Eventos Indenizaveis

@author RogerC
@since 03/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ExisteEveInd(cWhrQuadro)
	Local cSql		:= ""
	Local cAliTrb	:= GetNextAlias()
	Local lRet		:= .F.
	Default cWhrQuadro	:= ""

	If !Empty(cWhrQuadro)

		cSql := "SELECT R_E_C_N_O_ REC FROM " + RetSqlName("B8L") + " WHERE " + cWhrQuadro
		cSql := ChangeQuery(cSql)

		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAliTrb,.F.,.T.)

		If !(cAliTrb)->(Eof())
			lRet := .T.
		EndIf

		(cAliTrb)->(dbCloseArea())

	EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} InsereEveInd

Funcao grava itens na tabela de Movimentação de Eventos Indenizaveis

@author RogerC
@since 03/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function InsereEveInd(cCodOpe,cCodObr,cAnoCmp,cRefere,cCdComp,cCodigo)
	Default cCodOpe	:= ""
	Default cCodObr	:= ""
	Default cAnoCmp	:= ""
	Default cRefere	:= ""
	Default cCdComp	:= ""
	Default cCodigo := ""

	If !Empty(cCodigo)
		RecLock("B8L",.T.)
		B8L->B8L_FILIAL := xFilial("B8L")
		B8L->B8L_CODOPE := cCodOpe
		B8L->B8L_CODOBR := cCodObr
		B8L->B8L_ANOCMP := cAnoCmp
		B8L->B8L_REFERE := cRefere
		B8L->B8L_CDCOMP := cCdComp
		B8L->B8L_CODIGO := cCodigo
		B8L->B8L_VLMES1	:= 0 //Val(cCodigo)
		B8L->B8L_VLMES2 := 0 //Val(cCodigo)*2
		B8L->B8L_VLMES3 := 0 //Val(cCodigo)*3
		B8L->B8L_STATUS := "1"
		msUnLock()
	EndIf
Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} B8LDesEve

Retorna a descrição do Evento

@author Roger C
@since 01/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Function B8LDesEve()
	Local cDesCon	:= ""
	Local cCodigo	:= ""

	If INCLUI
		cDesCod := ''
	Else
		cCodigo := B8L->B8L_CODIGO 
		cDesCod := getInfoCdEve( cCodigo, .F. ) 
	EndIf
	
Return cDesCod