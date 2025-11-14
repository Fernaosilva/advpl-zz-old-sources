#INCLUDE "PROTHEUS.CH"
#INCLUDE "LJSCFUNCS.CH"

//------------------------------------------
/*/{Protheus.doc} LjGetDPLj
Retorna os dados da tabela De/Para			
@author  Vendas & CRM
@version P11.5
@since   27/09/2012
@return  aRet	Registro da tabela De/Para
/*/
//------------------------------------------
Function LjSCGetDP()

Local aDPLoja	:= {}			//retorno da função com os dados da tabela De/Para
Local aArea		:= GetArea()	//armazena a area do Alias ativo
Local cCodEmp	:= CEMPANT		//variavel publica - codigo do Grupo de Empresa
Local cCodFil	:= CFILANT		//variavel publica - codigo da Filial
Local lOk		:= .T.			//indica se todos os campos estão preenchidos
Local nI		:= 0			//contador

DbSelectArea("MBM")
MBM->( DbSetOrder(1) ) //MBM_FILIAL + MBM_CODEMP + MBM_CODFIL

If MBM->( DbSeek(xFilial("MBM") + cCodEmp + cCodFil) )
	
	For nI := 2 to MBM->( FCount() )
		//comecamos do 2, pois o campo _FILIAL nao sera verificado
		If Empty( &(FieldName(nI)) )
			lOk := .F.			
			LjSIACWrite(STR0003  + FieldName(nI) + STR0004)	//#"O campo "  #" não está preenchido"
			Alert(STR0003  + FieldName(nI) + STR0004)
			Exit
		Else
			//registramos no log o registro da tabela De/Para
			LjSIACWrite( FieldName(nI) + " = " + AllTrim(&(FieldName(nI))) )
		EndIf
	Next nI

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se todos os campos estiverem preenchidos, carregamos aRet³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lOk
		Aadd(aDPLoja, MBM->MBM_CODEMP			)	//Codigo Grupo de Empresa
		Aadd(aDPLoja, MBM->MBM_CODFIL			)	//Codigo Filial
		Aadd(aDPLoja, AllTrim(MBM->MBM_LJSIAC)	)	//Codigo da Loja SIAC
		Aadd(aDPLoja, AllTrim(MBM->MBM_IPWS)	)	//IP do Web Services SIAC
	EndIf

Else	
	LjSIACWrite( STR0005 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (cCodEmp + cCodFil) )	//"Chave do Índice: = "
	LjSIACWrite( STR0006 )	//"Registro Não Localizado"	
	LjSIACWrite( STR0007 )	//"Grupo de Empresa e Filial não cadastrados"
	Alert( STR0007 )
EndIf

RestArea(aArea)

Return aDPLoja


//----------------------------------------------------------------------
/*/{Protheus.doc} LjSCGetPWS
Retorna os dados para preenchimento do cabecalho do WS
@author  Vendas & CRM
@version P11.5
@since   23/03/2013
@return  aParamWS	vetor com as informacoes da tabela DP e usuario/senha do WS
/*/
//----------------------------------------------------------------------
Function LjSCGetPWS()

Local aParamWS	:= {}	//vetor com os parametros do cabecalho do Web Services SIAC
Local aDPLoja	:= {}	//contem as informacoes referente a tabela De/Para EmpFil x Loja
Local cMvUsrWS	:= SuperGetMV("MV_SCUSR",, "admin")
Local cMvPasWS	:= SuperGetMV("MV_SCPAS",, "admin")

//retorna os dados da tabela De/Para do
aDPLoja := LjSCGetDP()

If Empty(aDPLoja)	
	LJSIACWrite( STR0008 + FWX2Nome("MBM") )	//"Há inconsistências na tabela "
Else
	//"setamos" o array estatico aParamWS	
	Aadd(aParamWS, aDPLoja)					//dados da tabela De/Para
	Aadd(aParamWS, {cMvUsrWS, cMvPasWS}	)	//dados de usuario e senha para autenticacao do WS SIAC
EndIf

Return aParamWS


//-----------------------------------
/*/{Protheus.doc} LjQryToTrb
Transforma o result set de uma query em um arquivo de trabalho 
@param cAliasTRB	nome do alias temporario que sera criado
@param cAliasQRY	nome do alias gerado pela query
@param cIndexTRB	chave do indice a ser criado
@param aStructQry	vetor com os campos e suas respectivas tabelas que formarao o arquivo TRB
					[1]-nome da tabela [2]-vetor com o nome dos campos
@param aStructCst	vetor com as estruturas de campos customizados
@author  Vendas & CRM
@version P11.5
@since   29/03/2012
@return  Nil
/*/
//-----------------------------------
Function LjQryToTrb( cAliasTRB	, cAliasQRY, cIndexTRB, aStructQry,;
					 aStructCst	)

Local cArqTrb	:= ""	//nome do arquivo da tabela temporaria
Local xValor	:= ""	//valor de determinado campo da tabela gerada pela query
Local nI		:= 0	//contador
Local nX 		:= 0	//contador
Local nCamposTRB:= 0	//quantidade de campos da tabela temporaria
Local aStruct	:= {}	//vetor com a estrutura de todos os campos de uma tabela
Local aStructTRB:= {}	//vetor com a estrutura dos campos que irao gerar a tabela temporaria

Default cAliasTRB := ""
Default cAliasQRY := ""
Default cIndexTRB := ""
Default aStructQry:= {}
Default aStructCst:= {}

BEGIN SEQUENCE 

	For nI := 1 to Len(aStructQry)

		//obtemos a estrutura da tabela
		aStruct := &( aStructQry[nI][1] )->( DbStruct() )

		//obtemos a estrutura dos campos que foram utilizados na query
		For nX := 1 to Len( aStructQry[nI][2] )
			//procuramos o campo utilizado na query, na estrutura retornada pelo DbStruct
			nPos := Ascan( aStruct, {|x| x[1] == aStructQry[nI][2][nX]} )
			If nPos > 0
				//adicionamos a estrutura do campo ao array aStructTRB
				Aadd( aStructTRB, aStruct[nPos] )
			Else
				//"O campo " #"não foi encontrado na tabela"
				conout(STR0003 + aStructQry[nI][2][nX] + STR0009 + aStructQry[nI][1] )
				LjSIACWrite(STR0003 + aStructQry[nI][2][nX] + STR0009 + aStructQry[nI][1])
				BREAK
			EndIf
		Next
	Next
	
	//adicionamos a estrutura dos campos customizados
	If !Empty(aStructCst)
		For nI := 1 to Len(aStructCst)
			Aadd(aStructTRB, aStructCst[nI])
		Next
	EndIf

	//criamos uma tabela temporaria
	cArqTrb := CriaTrab( aStructTRB, .T.)
	dbUseArea( .T., , cArqTrb, cAliasTRB, .F., .F. )

	//criamos o indice para a tabela temporaria
	If !Empty( cIndexTRB )
		IndRegua( cAliasTRB, cArqTrb, cIndexTRB )
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimentamos a tabela temporaria com	|
	//|o result set retornado pela query 	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cAliasTRB)
	
	//obtemos a quantidade de campos da tabela temporaria
	nCamposTRB := &(cAliasTRB)->( FCount() )
	
	// como os campos estao na ordem e os campos customizados foram adicionados por ultimo,
	// subtraimos pela quantidade de campos customizados, pois esses campos nao estao na query
	nCamposTRB := nCamposTRB - Len(aStructCst)
	
	While &(cAliasQry)->( !EoF() )		
		RecLock(cAliasTRB, .T.)
			For nI := 1 to nCamposTRB
				xValor := &( cAliasQry + "->" + FieldName(nI) )
				//adiciona xValor ao campo atual (FieldName(x))
				FieldPut( nI, xValor)
			Next
		MsUnlock()
		&(cAliasQry)->( DbSkip() )
	EndDo
	
	//fechamos a tabela gerada pela query
	&(cAliasQry)->( DbCloseArea() )
	
	DbSelectArea(cAliasTRB)
	&(cAliasTRB)->( DbGoTop() )

END SEQUENCE

Return cArqTrb
