#Include 'Protheus.ch'
#Include 'SmInterfaceUtil.ch'

/*/{Protheus.doc} SmGetDados
Função para obtenção de dados do usuário, via uma array
	
@author thiago.santos
@since 18/10/2013
@version 1.0
		
@param aHeader, array, Header
@param aCols, array, Matriz a alterar
@param bValid, booleano, Validação de linha
@param cTitle, character, Título da janela
@param cDescricao, character, Descrição
@param aAlter, array, Campos alteráveis (não informar para todos)

@return boolean, Se a operação foi concluída
/*/
Function SmGetDados(aHeader, aCols, bValid, cTitle, cDescricao, bVldLine, aAlter)
Local oDlg
Local oGetDad
Local nOpc       := 0 
Local lRet       := .F.
Default bValid := {||.T.}
Default bVldLine := {|| .T.}

Private bSmIntVld := bVldLine //Para uso na validação

DEFINE MSDIALOG oDlg FROM 100,100 TO 350,600 TITLE cTitle Of oMainWnd PIXEL
@ 20, 5 SAY cDescricao SIZE 200,13 OF oDlg PIXEL
//         MsGetDados():New(nTop,nLeft	,nBottom,nRight	,uAlias		,nMode,aAlter	,aNotUsed	,cLinhaOk   ,cTudoOk,cIniCpos	,lDeleta,nFreeze,lEmpty,nIncLinha	)
oGetDad := MsGetDados():New(030	,005	,105	,245	, aHeader	,    3,aAlter	,			,"smInUtil99",		,			,.F.    ,       ,      ,1			)
oGetDad:aCols := aCols
aHeader := oGetDad:aHeader

oGetDad:aHeader[1,14] := .T. //Desabilita edição do campo de Produto
oGetDad:aHeader[2,14] := .T. //Desabilita edição do campo de TRT
oGetDad:aHeader[3,14] := .T. //Desabilita edição do campo de Local

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||IIF( Eval(bValid, oGetDad),(lRet:=.T.,oDlg:End()),(nOpcA:=0))},{||lRet:=.F.,oDlg:End()},,)

Return lRet

/*/{Protheus.doc} smInUtil99
Função auxiliar para validação
	
@author thiago.santos
@since 18/10/2013
@version 1.0
		
@param oGetDados, objeto, MSGetDados

@return undefined, Resultado do bloco de código bSmIntVld
/*/
Function smInUtil99(oGetDados)

Return Eval(bSmIntVld, oGetDados)

/*/{Protheus.doc} CondHelp
Tratamento para a mensagem de help ser exibida apenas se a condição informada for verdadeira

@param lShowNF Condição para exibição do help
@param nNum1, Primeiro parâmetro a passar para a função Help
@param cPar2, Segundo parâmetro da Help
@param cProblema, character, Descrição do problema
@param cSolucao, character, Descrição da solução
@param cLog, character, Para preenchimento de log. Parâmetro de saída.

@author thiago.santos
@since 23/05/2013
@version 1.0
/*/
Function CondHelp(lInterface, nNum1, cStr1, cProblema, cSolucao, cLog)

If lInterface
	Help(nNum1, cStr1, cProblema, cSolucao)
ElseIf ValType(cLog) == "C"
	cLog := STR0001 + cProblema
	If !Empty(cSolucao)
		cLog += CRLF + STR0002 + cSolucao
	EndIf
EndIf

Return