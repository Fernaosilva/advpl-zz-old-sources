#INCLUDE "PROTHEUS.CH"
#INCLUDE "JURA172.CH"

Function JURA172(aParam)
Local oWS 	   := TJurWSKurier():New()
Local aDados   := {}
Local nCt      := 0
Local lRet     := .T.
Local nCodSeq
Local cSituac

Default aParam := {"01","01"}

If Type("oMainWnd") == "U"
  //varinfo('aParam', aParam)
  RPCSetType(3)
  RPCSetEnv(aParam[1],aParam[2])
EndIf

oWS:cLogin := SuperGetMv('MV_JKUSER',.T.,"")
oWS:cSenha := SuperGetMv('MV_JKPASS',.T.,"")
oWS:RecuperarPublicacao()

//valida se houve retorno do web service
If oWS:oWSRecuperarPublicacaoResult != Nil
	aDados := oWS:oWSRecuperarPublicacaoResult:_RECUPERARPUBLICACAORESULT:_DIFFGR_DIFFGRAM:_NewDataset:_table
	nCodSeq := J172CodSeq()
Else
	lRet := .F.
	JurConOut(STR0001,{JurTimeStamp()}) //"#1 - Aviso: Nenhuma publicação retornada da Kurier."
Endif

//Varre os itens recebidos da Kurier e inclui na NR0.
For nCt := 1 To len(aDados)

	RecLock("NR0",.T.)
	
	NR0->NR0_FILIAL := xFilial("NR0")
	NR0->NR0_CODIMP := '    '
	NR0->NR0_CODSEQ := StrZero(nCodSeq,TamSX3('NR0_CODSEQ')[1])
	NR0->NR0_DTPUBL := J172GetValor(aDados[nCt], 'NWQ_DTPUBL', TamSX3('NR0_DTPUBL')[3])
	NR0->NR0_FILPRO := J172GetValor(aDados[nCt], 'NWQ_FILIAL', TamSX3('NR0_FILPRO')[3])
	NR0->NR0_CAJURI := J172GetValor(aDados[nCt], 'NWQ_CAJURI', TamSX3('NR0_CAJURI')[3])
	NR0->NR0_NUMPRO := J172GetValor(aDados[nCt], 'NWQ_NUMPRO', TamSX3('NR0_NUMPRO')[3])
	NR0->NR0_TEORPB := J172GetValor(aDados[nCt], 'NWQ_TEXTO', TamSX3('NR0_TEORPB')[3])
	NR0->NR0_CAJURP := J172GetValor(aDados[nCt], 'NWQ_PROCPROVAVEL', TamSX3('NR0_CAJURP')[3])
	NR0->NR0_OBS    := J172GetValor(aDados[nCt], 'NWQ_OBSER', TamSX3('NR0_OBS')[3])
	NR0->NR0_CCLIEN := J172GetValor(aDados[nCt], 'NWQ_CCLIEN', TamSX3('NR0_CCLIEN')[3]) 
	NR0->NR0_DCLIEN := J172GetValor(aDados[nCt], 'NWQ_DCLIEN', TamSX3('NR0_DCLIEN')[3])
	NR0->NR0_PROCO  := J172GetValor(aDados[nCt], 'NWQ_PROCO', TamSX3('NR0_PROCO')[3])
	NR0->NR0_DADVOG := J172GetValor(aDados[nCt], 'NWQ_DADVOG', TamSX3('NR0_DADVOG')[3])
	NR0->NR0_NOMEPC := J172GetValor(aDados[nCt], 'NWQ_NOMEPC', TamSX3('NR0_NOMEPC')[3])
	NR0->NR0_DADVPC := J172GetValor(aDados[nCt], 'NWQ_DADVPC', TamSX3('NR0_DADVPC')[3])
	NR0->NR0_NOMEPI := J172GetValor(aDados[nCt], 'NWQ_NOMEPI', TamSX3('NR0_NOMEPI')[3])
	NR0->NR0_FONTE  := J172GetValor(aDados[nCt], 'NWQ_FONTE', TamSX3('NR0_FONTE')[3])
	NR0->NR0_DTCHEG := Date()
	NR0->NR0_SIGLA := J172GetValor(aDados[nCt], 'NWQ_SIGLA_ADVG', TamSX3('NR0_SIGLA')[3])
	
	//define o status como provável ou localizada.
	If Empty(NR0->NR0_CAJURP)
		cSituac := '1'
	Else
		cSituac := '6'
	Endif
	
	NR0->NR0_SITUAC := cSituac
	
	NR0->(MsUnlock())
	
	nCodSeq := nCodSeq + 1
 
Next

If lRet
	JurConOut(STR0002,{JurTimeStamp(),len(aDados)}) //"#1 - Aviso: Foram importadas #2 publicações da Kurier."
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J172CodSeq
Funcao para pegar o proximo código de sequência que deve ser utilizado
para a gravação do campo NR0_CODSEQ
 
@author André Spirigoni Pinto
@since 25/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J172CodSeq()
Local nRet     := 1
Local aArea    := GetArea()
Local cQry     := GetNextAlias()

BeginSql Alias cQry
		SELECT MAX(NR0_CODSEQ) NR0_CODSEQ
		FROM %Table:NR0% NR0
		WHERE NR0.NR0_CODIMP	= '    '
		AND NR0.NR0_FILIAL  = %xFilial:NR0%
		AND NR0.%notDEL%
EndSql
dbSelectArea(cQry)

While !(cQry)->( EOF() )
	nRet := val((cQry)->NR0_CODSEQ)
	(cQry)->( dbSkip() )
End

(cQry)->( dbCloseArea() )
	
RestArea( aArea )

Return nRet+1

//-------------------------------------------------------------------
/*/{Protheus.doc} J172GetValor(oObj, cTag, cTipo)
Função para retornar o valor da tag informada caso ela exista no XML.

@param oObj Objeto onde existem as propriedades que foram lidas do Web Service
@param cTag Nome da tag que está sendo procurada
@param cTipo Tipo da informação que deve ser retornada

@return oObj Informação de retorno, que acompanhará o tipo informado no campo cTipo
 
@author André Spirigoni Pinto
@since 25/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J172GetValor(oObj, cTag, cTipo)
Local oRet     := ''
Local nChave	   := 0
Local aDados   := {}

aDados := ClassDataArr(oObj)
	
//valida se o tipo de variável do array é um objeto e se a tag recebida existe no Xml.
If (nChave := aScan( aDados, { | x |  valType(x[2]) == 'O' .And. x[2]:REALNAME == cTag } )) > 0
	
	//trata o tipo do campo conforme parâmetro cTipo e retorna a informação no tipo certo.
	Do Case
		Case cTipo == 'C'
	  	oRet := aDados[nChave][2]:Text
	  Case cTipo == 'D'
	  	oRet := IIF(aDados[nChave][2]:Text==Nil,'',SToD(STRTRAN(SubStr(aDados[nChave][2]:Text,1,10),'-','')))
	  Case cTipo == 'N'
	  	oRet := val(aDados[nChave][2]:Text)
		OtherWise
	  	oRet := aDados[nChave][2]:Text
	EndCase

Endif   

Return oRet