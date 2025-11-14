#Include 'Protheus.ch'
#INCLUDE "TOPCONN.CH"
#INCLUDE "TAFESOCIALFUNCOES.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} FeSocCallV
Realiza a chamada da View de um determinado evento
de acordo com os parâmetros.
@author evandro.oliveira
@since 25/02/2016 
@version 1.0
@param cEvento, character, (Código do Evento e-Social)
@param nRecNo, numérico, (RecNo do registro a ser exibido)
@param nOpc, numérico, (Opção do Cadastro 2-Visualizar,4-Alterar etc...)
@param nScan, numérico, (Indice para busca no TafRotinas)
@param cFilPos, caracter, (Indica se deve posicionar na filial antes de executar o Painel do trabalhador, visto que internamente essa rotina faz filtro por filial )
@return ${Nil} 
/*/
//-------------------------------------------------------------------
Function FeSocCallV(cEvento,nRecNo,nOpc,nScan,cFilPos)

	Local aEvento := {}
	Private oBrowse, oPanelBrw, oTree
	Private nRecnoFunc
	Private lPainel, lFirstOpe, lExistAlt	
	
	Default nScan := 4
	Default cFilPos := ''
	
	//Se for enviada a filial eu troco antes de executar o painel do trabalhador
	if !empty( cFilPos )
		cFilposAnt := cFilAnt 
		cFilAnt := cFilPos
	endif

	If cEvento == 'TAFAPNFUNC'
		DbSelectArea('C9V')     
		C9V->(DbGoTo(nRecNo))
		FWExecView('' ,cEvento, nOpc,, {|| .T. } ) 
	Else
		aEvento := TAFRotinas(cEvento ,nScan,.F.,2)
		DbSelectArea(aEvento[3])     
		(aEvento[3])->(DbGoTo(nRecNo))
		
		If !"C9V"$aEvento[3]
			FWExecView('' ,aEvento[1], nOpc,, {|| .T. } ) 
		Else
			AltCadTrab()
		EndIf	
		
	EndIf
	
	if !empty( cFilPos )
		cFilAnt := cFilposAnt
	endif 	
Return Nil 
//-------------------------------------------------------------------
/*/{Protheus.doc} Ý
Verifica se o Servidor WS está no Ar
@author evandro.oliveira
@since 06/04/2016
@version 1.0
@param cUrl, character, (Url do Servidor TSS)
@param cMsg, character, (Mensagem em caso de erro (referência))
@return ${lRet}, ${Indica de houve conexão}
/*/
//-------------------------------------------------------------------
Function TafWVerUrl(cUrl,cMsg)

	Local lRet := .T.
	Local cCheckURL := ""
	
	Default cUrl := GetNewPar("MV_TAFSURL","")
	Default cMsg := ""
	
	If Empty(AllTrim(cUrl))
		cMsg := "O parâmetro MV_TAFSURL não está preenchido"
		xTAFMsgJob(cMsg)
		lRet := .F. 
	EndIf
	
	If lRet
		If  !("TSSWSSOCIAL.APW" $ Upper(cUrl)) 
			cCheckURL := cUrl
			cUrl += "/TSSWSSOCIAL.apw"
		Else
			cCheckURL := Substr(cUrl,1,Rat("/",cUrl)-1)
		EndIf
		
		If !TAFCTSpd(cCheckURL)
			cMsg := "Erro na conexão com o TSS. Verificar se o serviço está iniciado e se o parâmetro MV_TAFSURL está correto" 
			lRet := .F.
		EndIf 
		
	Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} XVldEmptyCmp
Funcao generica utilizada para efetuar a validação se um determinado
campo esta preenchido dentre os registros que estão ativos.

@param nIndice    - Indice de busca
@param cAlias	  - Alias de busca
@param cChv		  - Chave de busca
@param lStatus    - Variavel de controle para saber se inclui na busca o status

@return lRet - Retorno da validação efetuada.

@author Vitor Siqueira 
@since 25/11/2015
@version 1.0
   
/*/
//-------------------------------------------------------------------
Function XVldEmptyCmp(nIndice, cAlias, cChv, lStatus)
	Local lRet		  := .T.
	
	Default lStatus := .F.
	
	If lStatus
		cChv += "4"
	EndIf
		
	(cAlias)->( DbSetOrder( nIndice ) )
	If (cAlias)->( MsSeek( xFilial(cAlias) + cChv ) )
		MsgAlert(xValStrEr("000748"))
		lRet := .F.		
	EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} xTafAlt
Cria uma interface para a alteração do evento de acordo com o tipo de
operação 

@Param  cAlias	- Alias do Browse
		 nReg 	- Registro posicionado no Browse
		 nOpc	- Operação de Manutenção 

@Return Nil 

@Author Paulo V.B. Santana
@Since 27/01/2016
@Version 1.0
/*/
//------------------------------------------------------------------
Function xTafAlt(cOper)
Local cTitulo 	:= ""
Local cNmFun  	:= FunName()
Local aTafRot 	:= {}
Local cAlias		:= ""
Local lVldOp		:= .T.
Local nOpc			:= 0
Private cOperEvnt	:= cOper
Default cOper		:= ""

aTafRot 	:= TAFRotinas(cNmFun,1,.F.,2)
cAlias := aTafRot[3]

// --> Só executa as validações de status, se o registro controlar esse tipo de status
If ColumnPos( (cAlias + "_STATUS" ) ) > 0

	If (cAlias)->&( cAlias + "_STATUS" ) ==  "2" 
		lVldOp := .F.
		msgAlert(xValStrEr("000727"))
	ElseIf (cAlias)->&( cAlias + "_STATUS" ) == "6"
		lVldOp := .F.
		msgAlert(xValStrEr("000728"))
	Elseif (cAlias)->&( cAlias + "_STATUS" )	== "7"	
		lVldOp := .F.					
		msgAlert(xValStrEr("000772"))
	Endif

	If lVldOp
		If cOper == '1' .AND.(cAlias)->&( cAlias + "_STATUS" ) == '4'
			nOpc := Aviso( STR0001,STR0005, { "OK", "Cancelar" },3 )   // "Esta operação permite retificar o último evento transmitido, referente a este trabalhador. Para retificar outro evento é necessário excluir as informações enviadas após a transmissão do evento à ser retificado.")
			If nOpc <> 1
				lVldOp  := .F.
			Else
				cTitulo := STR0001 // "Retifição do Evento"
			Endif	
		ElseIf cOper == '2' 
			If (cAlias)->&( cAlias + "_EVENTO" ) <> "A" .And. Empty( (cAlias)->&( cAlias + "_STATUS" ) ) 
				msgAlert(STR0006) //"Não é possível cadastrar um evento de 'Alteração', enquanto houver outro evento pendente de transmissão."
				lVldOp := .F.
			ElseIf (cAlias)->&( cAlias + "_EVENTO" ) == "F"
				msgAlert(Iif(cAlias == "CM8",STR0010,STR0007))//"Não é possível cadastrar um evento de 'Alteração', enquanto houver um evento de 'Finalização' ativo."
				lVldOp := .F.
			Else
				cTitulo := STR0002 // "Alteração do Evento "
			Endif
		ElseIf cOper == '3'
			If (cAlias)->&( cAlias + "_EVENTO" ) <> "F" .AND. Empty( (cAlias)->&( cAlias + "_STATUS" ) )
				msgAlert(Iif(cAlias == "CM8",STR0009,STR0008))//"Não é possível cadastrar um evento de 'Finalização', enquanto houver outro evento pendente de transmissão."
				lVldOp := .F.
			Else
				cTitulo := IIF(cNmFun == "TAFA263",STR0003,STR0004) //"Cancelamento do Aviso Prévio" # "Finalização do Evento"
			Endif
		Endif
	Endif

EndIf

If lVldOp
	FWExecView(cTitulo,cNmFun,4)   
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} xTafAlt
Cria uma interface para a alteração do evento de acordo com o tipo de
operação 

@Param  cOrigem - Identifica a origem da chamada (I=integracao,C=Cadastro(tela))
		 oModel - Model do regitro Pai
		 cAlias - Alias do registro Pai
		 idModelo - Id do ModelocDt
		cDtOldFim - Data Fim do registro Anterior (somente eventos de tabelas)
		cDtNewReg - Valor do campo Data Inicial do registro Novo depois do input no campo (somente eventos de tabelas)
		cDtOldReg - Valor do campo Data Inicial do registro Novo antes do input no campo (somente eventos de tabelas)
		cDtFinR - Data para gravação do registro anterior (somente quando cOrigem for igual a I), passar por referência
@Return Nil 

@Author Evandro dos Santos Oliveira
@Since 13/05/2016
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TafCloseTb(cOrigem,oModel,cAlias,idModelo,cDtOldFim,cDtNewReg,cDtOldReg,cDtFinR)

	Local cMes := ""
	Local cAno := ""	
	Local cDtIni := ""
	Local cDtIniAnt := ""
	
	Default oModel := Nil 
	Default cDtOldFim := ""
	Default cDtNewReg := ""
	Default cDtOldReg := ""
	Default cDtFinR := ""
	
	
	If Empty(cDtOldFim)
		If cOrigem = 'I'
			cDtOldReg := StrZero(Month(cDtOldReg),2)+StrZero(Year(cDtOldReg),4)
		EndIf
		cDtIniAnt := Substr(cDtOldReg,3,4) + Substr(cDtOldReg,1,2)
		If Len(cDtNewReg) > 5 
			cDtIni := Substr(cDtNewReg,3,4) + Substr(cDtNewReg,1,2)
		EndIf
		If cDtIni == cDtIniAnt
			If cOrigem = 'I'
				cDtFinR := cDtNewReg	
			Else
				oModel:LoadValue(idModelo,cAlias+"_DTFIN",cDtNewReg)
			EndIf
		ElseIf cDtIni > cDtIniAnt
			cMes := Substr(cDtNewReg,1,2)
			cAno := Substr(cDtNewReg,3,4)
			cMes := StrZero((Val(cMes)-1),2)
			//Quando mês for 00 será igual a 12 e diminui um ano
			If(cMes == '00')
				cMes := '12'
				cAno := StrZero((Val(cAno)-1),4)
			EndIf 
			If cOrigem = 'I'
				cDtFinR := cMes+cAno
			Else
				oModel:LoadValue(idModelo,cAlias+"_DTFIN",cMes+cAno)
			EndIf
		EndIf
	EndIf

Return Nil	
//-------------------------------------------------------------------
/*/{Protheus.doc} TafCacheModel
Grava e Retorna dados do Modelo de acordo com os parâmetros
@type function
@author Evandro
@since 17/06/2016
@version 1.0
@param lForm, ${boolean}, (Define se o modelo é um formulário(.T.), no caso de ser uma grid utilizar .F.)
@param oModel, objeto, (Model do Fonte)
@param cModelTab, character, (Id do Modelo)
@param cAliasTab, character, (Alias do (Pai) do Modelo)
@param cExclCmp, character, (campos a serem desconsiderados(separar por pipe))
@return ${aCampos}, ${Campos com seus respectivos valores}
/*/
//-------------------------------------------------------------------
Function TafCacheModel(lForm,oModel,cModelTab,cAliasTab,cExclCmp)

	Local oModelTab 	:= Nil 
	Local aCampos  	:= {}
	Local aAuxCmps 	:= {}
	Local cCmpsExcl 	:= ""
	Local nX,nY		:= 0
	Default cExclCmp 	:= ""
	Default lForm		:= .F.

	cCmpsExcl := cAliasTab + "_FILIAL|"
	//cCmpsExcl += cAliasTab + "_ID|" //O campo Id foi retirado da lista pois estava gerando novo Id para novas versões do mesmo registro
	cCmpsExcl += cAliasTab + "_VERSAO|"
	cCmpsExcl += cAliasTab + "_VERANT|"
	cCmpsExcl += cAliasTab + "_PROTUL|"
	cCmpsExcl += cAliasTab + "_PROTPN|"
	cCmpsExcl += cAliasTab + "_ATIVO|"
	cCmpsExcl += cAliasTab + "_EVENTO|"
	cCmpsExcl += cExclCmp

	oModelTab := oModel:GetModel(cModelTab)
	If lForm
		//aEval(oModelTab:aDataModel[1][1],{|x|aAdd(aAuxCmps,{x[1],x[2]})}) 
		For nX := 1 To Len(oModelTab:aDataModel[1])
			If !(oModelTab:aDataModel[1][nX][1] $ cCmpsExcl)
				aAdd(aAuxCmps,{oModelTab:aDataModel[1][nX][1],oModelTab:aDataModel[1][nX][2]})
			EndIf
		Next nX
		aAdd(aCampos,aAuxCmps)
	Else
		For nX := 1 To Len(oModelTab:aCols) 
			For nY := 1 To (Len(oModelTab:aCols[1])-1)
				If !(oModelTab:aHeader[nY][2] $ cCmpsExcl)
					aAdd(aAuxCmps,{oModelTab:aHeader[nY][2],oModelTab:aCols[nX][nY]})
				EndIf
			Next nY
			aAdd(aCampos,aAuxCmps)
			aAuxCmps := {}
		Next nX
	EndIf

Return aCampos
//-------------------------------------------------------------------

/*/{Protheus.doc} TafSetModel
Atribui os valores do array aGrava no modelo passado pelo oModel e cIdModel.
@author Evandro
@since 20/06/2016
@version 1.0
@param lForm, ${boolean}, (Define se o modelo é um formulário(.T.), no caso de ser uma grid utilizar .F.)
@param oModel, objeto, (Model do Fonte)
@param cIdModel, character, (Id Do Model)
@param lDelRegs, boolean,(Indica se deve apagar os registros do Model antes da Inclusão)
@param aGrava, array, (Dados do Modelo)
@return ${boolean},, ${Informa que o processamento foi executado com sucesso}
/*/
//-------------------------------------------------------------------
Function TafSetModel(lForm,oModel,cIdModel,lDelRegs,aGrava)
	
	Local nJ,nI := 0
	Local lReturn := .F.
	Default lForm := .F.

	If lDelRegs
		For nJ := 1 to oModel:GetModel(cIdModel):Length()
			oModel:GetModel(cIdModel):GoLine(nJ)
			oModel:GetModel(cIdModel):DeleteLine()
		Next nJ
	EndIf
	
	For nI := 1 To Len(aGrava)
	
		If !lForm
			oModel:GetModel(cIdModel):lValid:= .T.
			oModel:GetModel(cIdModel):AddLine()
		EndIf

		For nJ := 1 To Len(aGrava[nI])
			oModel:LoadValue(cIdModel,aGrava[nI][nJ][1],aGrava[nI][nJ][2])
		Next nJ
	Next nI
	
	//Verifico se o laço foi executado até o fim
	lReturn := nI > Len(aGrava)

Return lReturn
//-------------------------------------------------------------------
/*/{Protheus.doc} TafGetAGrv
Retorna valor do campo contido no Array aGrava
@author Evandro
@since 20/06/2016
@version 1.0
@param aGrava, array, (Array Multidimensional com os dados do modelo sendo a primeira posicão o campo e a segunda o valor)
@param	cCampo, string, (Campo para busca no Array)
@return ${several types}, ${O Array de campos contem varios tipos de dados, por isso não é possivel especificar o retorno}
/*/
//-------------------------------------------------------------------
Function TafGetAGrv(aGrava,cCampo)

	Local nPos := 0
	Local xReturn := Nil
	
	nPos := aScan(aGrava,{|x|x[1] == cCampo})
	If nPos > 0
		xReturn := aGrava[nPos][2]
	EndIf
	
Return xReturn 
//-------------------------------------------------------------------
/*/{Protheus.doc} TafFormCommit

Executa o commit do processamento através do FWFormCommit e deve capturar possível 
erro de chave duplicada na integração.

@param	oModel - Model que sera realizado o commit

@author Vitor Siqueira 

@since 20/01/2017

@version 1.0

/*/
//-------------------------------------------------------------------
Function TafFormCommit( oModel )

Local lErroInt	:=	.F.
Local oError	:=	ErrorBlock( { |oError| TafTratFWForm( oError, @lErroInt ) } )

Begin Sequence
	FWFormCommit( oModel )
End Sequence

If lErroInt
	DisarmTransaction()
EndIf

oError := Nil

Return( lErroInt )

//-------------------------------------------------------------------
/*/{Protheus.doc} TafTratFWForm

Efetua tratamento de error log da chave duplicada

@param	oError - Objeto carrega erro

@author Vitor Siqueira 

@since 20/01/2017

@version 1.0

/*/
//-------------------------------------------------------------------
Function TafTratFWForm( oError, lErroInt )

Local cErr  := oError:Description
Local cErro := ""

lErroInt 	 := .T.
cErro :=  cErr + chr(10) + chr(13) 
ConOut(cErro)

Return( NIL )

//----------------------------------------------------------------------------
/*/{Protheus.doc} getTafDStatus 
Retorna a descrição do Status do registro no TAF.

@param cStatus 	- Código do Status

@return cDescr		- Descrição do Status

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0

/*/
//--------------------------------------------------------------------------- 
Function getTafDStatus(cStatus)

	Local cDescr as character
	
	cDescr := ""

	If Empty(AllTrim(cStatus))
		cDescr := STR0011 //"Registro Integrado"
	ElseIf AllTrim(cStatus) == "0"
		cDescr := STR0012 //"Registro Valido."
	ElseIf AllTrim(cStatus) == "1"
		cDescr := STR0013 //"Registro Invalido."
	ElseIf AllTrim(cStatus) == "2"
		cDescr := STR0014 //"Registro Transmitido."
	ElseIf AllTrim(cStatus) == "3"
		cDescr := STR0015 //"Registro Transmitido com inconsistência(s)."
	ElseIf AllTrim(cStatus) == "4"
		cDescr := STR0016 //"Registro Transmitido Válido."
	ElseIf AllTrim(cStatus) == "6"
		cDescr := STR0017 //"Registro Com Solicitação de Exclusão."
	ElseIf AllTrim(cStatus) == "7"
		cDescr := STR0018 //"Registro Com Solicitação de Exclusão e Transmitido."
	EndIf
	
Return (cDescr) 
//-------------------------------------------------------------------
/*/{Protheus.doc} xTafTagGroup
Verifica se existe foi criada pelo menos 1 tag Filha para a criação da
tag Pai. 
*Utilizado quando um registro tem ocorrência 0-1

@param cTagPai    	- Nome da Tag Pai
@param aTagFilhas	- array com as informações da Tag Filha
					  [n][1] - Nome da Tag Filha
					  [n][2] - Valor da Tag
					  [n][3] - Picture
					  [n][4] - Informa se a tag deve ser gerada somente
					  quando preenchida (ocorrência 0-1)
					  .T. - gera somente quando preenchida
					  .F. - gera independente se estiver preenchiada ou não
					  [n][5] - Indica se deve ser formatado os campos númerico conforme o Esocial
					  .T. - Troca virgula por ponto na casa de decimais
					  .F. - Mantem padrão do protheus.	  
					  [n][6] - Força a geração de tags numéricas com valor 0 (zero) 
					  .T. - gera tag numerica zerada
					  .F. - considera nulo o valor de tag numerica zerada
					  
@param cXml    	- String de geração do XML - (Passar como referência)
@param aGrpFilhos	- Array com Strings de grupos filhos
					  [n][1] - Nome da Tag Filha
					  [n][2] - Trecho do XML da tag Filha
					  Obs: Enviar String passada por parâmetro dentro desta
					  mesma função quando o Grupo Filho foi gerado. Obrigatoriamente
					  os grupos filhos devem ser gerados antes do Pai para possibilitar
					  a verificação de existência dos mesmos.
					  [n][3] - Ocorrência do Grupo (numérico)

@param lGrpObrigat	- Flag que indica se o grupo de tags eh obrigatorio e deverá ser
					  gerado independente se uma das tags tiver conteúdo.
					  
@return cRet - Retorno com a categoria encontrada.

@author Evandro dos Santos O. Teixeira
@since 27/04/2017
@version 1.0
@exemple 

xTafTagGroup("procAdmJudRat"	,{{"tpProc"		,cTpProc					,,.F.};
									, {"nrProc"		,nProcesso					,,.F.};
									, {"codSusp"	,Alltrim(C92->C92_CODSUF)	,,.T.}};
									, @cXmlProcRat)	
			  
xTafTagGroup("procAdmJudFap"	,{{"tpProc"		,cTpProc			,,.F.};
									, {"nrProc"		,nProcesso			,,.F.};
									, {"codSusp"	,C1E->C1E_VLRSUB	,,.T.}};
									, @cXmlProcFat)
														
xTafTagGroup("aliqGirat"			,{{"aliqRat"		,C92->C92_ALQRAT	,								,.F.}};
									, {"fap"			,C92->C92_FAP		,PesqPict("C92","C92_FAP")		,.T.};
									, {"aliqRatAjust"	,C92->C92_AJURAT	,PesqPict("C92","C92_AJURAT")	,.T.};
									, @cXml,{{"procAdmJudRat",cXmlProcRat,0},{"procAdmJudFap",cXmlProcFat,0}})	
   
/*/
//-------------------------------------------------------------------
Function xTafTagGroup( cTagPai , aTagFilhas , cXml , aGrpFilhos , lGrpObrigat )

	Local nX := 0
	Local cAuxXml := ""
	Local lExistVal := .F.
	Local lExistGrp := .F.

	Default cTagPai := ""
	Default aTagFilhas := {}
	Default aGrpFilhos := {}
	Default cXml := ""
	Default lGrpObrigat := .F.
	
	For nX := 1 To Len(aTagFilhas)
		If !Empty(aTagFilhas[nX][2])
			lExistVal := .T.
			Exit
		EndIf
	Next nX

	For nX := 1 To Len(aGrpFilhos)
		If !Empty(aGrpFilhos[nX][2])
			lExistGrp := .T.
			Exit
		EndIf
	Next nX
	
	If lExistVal .or. lGrpObrigat

		For nX := 1 To Len(aTagFilhas)	
			cAuxXml += xTafTag(	 aTagFilhas[nX][1];
									,aTagFilhas[nX][2];
									,IIf(Len(aTagFilhas[nX]) > 2,aTagFilhas[nX][3],Nil);
									,IIf(Len(aTagFilhas[nX]) > 3,aTagFilhas[nX][4],Nil);
									,IIf(Len(aTagFilhas[nX]) > 4,aTagFilhas[nX][5],Nil);
									,IIf(Len(aTagFilhas[nX]) > 5,aTagFilhas[nX][6],Nil))
		Next nX
		
		cXml += "<"+cTagPai+">"
		cXml += cAuxXml
		If lExistGrp
			For nX := 1 To Len(aGrpFilhos)
				If Empty(aGrpFilhos[nX][2])
					cXml += IIf(aGrpFilhos[nX][3] == 1,"<"+aGrpFilhos[nX][1]+"></"+aGrpFilhos[nX][1]+">","") //Se o Grupo for obrigatorio eu gero a tag em branco
				Else
					cXml += aGrpFilhos[nX][2]
				EndIf
			Next nX
		EndIf
		cXml += "</"+cTagPai+">"

	EndIf
	
	aSize(aTagFilhas,0)
	aSize(aGrpFilhos,0)
	
Return (cXml)

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAFGetDTpEvento 
Retorna a descrição do Tipode Evento do registro no TAF.

Return (cXml)
@return cDescr		- Descrição do Tipo de Evento

@author Luccas Curcio
@since 25/05/2017
@version 1.0

/*/
//--------------------------------------------------------------------------- 
function TAFGetDTpEvento( cTpEvento )

	local cDescr as character
	
	cDescr := ""

	if empty( allTrim( cTpEvento ) )
		cDescr := STR0019 //'Desconhecido'
	elseif allTrim( cTpEvento ) == "I"
		cDescr := STR0020 //'Inclusão'
	elseif allTrim( cTpEvento ) == "A"
		cDescr := STR0021 //'Alteração'
	elseif allTrim( cTpEvento ) == "E"
		cDescr := STR0022 //'Exclusão'
	elseif allTrim( cTpEvento ) == "R"
		cDescr := STR0023 //'Retificação'
	elseif allTrim( cTpEvento ) == "F"
		cDescr := STR0024 //'Finalização'
	elseif allTrim( cTpEvento ) == "C"
		cDescr := STR0025 //'Cancelamento'
	endif
	
return ( cDescr )

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAFGetLastRcn 
Retorna último recno de chave enviada como parâmetro

@return nMaxRec		- Ultimo recno desejado

@author Luccas Curcio
@since 25/05/2017
@version 1.0

/*/
//--------------------------------------------------------------------------- 
function TAFGetLastRcn( cTicket , cKey , lValido , nStartRecNo )

Local cQry 		as character
Local cWhere 		as character
Local cTafTicket	as character
Local cTafKey 	as character
Local cJoin 		as character
Local nMaxRec		as numeric

cQry 		:= ""
cWhere 	:= ""
cTafTicket	:= ""
cTafKey 	:= ""
nMaxRec	:= 0

Default cTicket := ""
Default cKey 	  := ""

cTafTicket	:= AllTrim(cTicket)
cTafKey 	:= AllTrim(cKey)

If !Empty(cTafTicket) .And.  !Empty(cTafKey)

	cWhere := " ST2.TAFTICKET =  '" + cTafTicket +  "'"
	cWhere += " AND ST2.TAFKEY = '" + cTafKey + "'"
	cWhere += " AND ST2.D_E_L_E_T_ <> '*'"
ElseIf !Empty(cTafTicket)

	cWhere := " ST2.TAFTICKET =  '" + cTafTicket +  "'"
	cWhere += " AND ST2.D_E_L_E_T_ <> '*'"
Else 

	cWhere := " ST2.TAFKEY = '" + cTafKey + "'"
	cWhere += " AND ST2.D_E_L_E_T_ <> '*'"
EndIf

If lValido
	cWhere += " AND ST2.TAFSTATUS = '3' AND XERP.TAFSTATUS = '1' "
EndIf

cWhere += " AND ST2.R_E_C_N_O_ >= " + AllTrim(Str(nStartRecNo))

cJoin := " LEFT JOIN TAFXERP XERP ON  ST2.TAFKEY = XERP.TAFKEY "
cJoin += " AND ST2.TAFTICKET = XERP.TAFTICKET "
cJoin += " AND XERP.D_E_L_E_T_ <> '*' "

cQry := " SELECT MAX(ST2.R_E_C_N_O_) RECNO"
cQry += " FROM TAFST2 ST2 "
cQry += cJoin
cQry += " WHERE "
cQry += cWhere

cQry := ChangeQuery(cQry)
dbUseArea( .T. , "TOPCONN" , TcGenQry(,,cQry) ,"MAXST2")

nMaxRec := MAXST2->RECNO

MAXST2->(dbCloseArea())

return ( nMaxRec )

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAFxSelMod 
Função que retorna o modelo de montagem de uma mensagem para retorno do WS

@return cMod		- Modelo de montagem da mensagem

@author Luccas Curcio
@since 25/05/2017
@version 1.0

/*/
//--------------------------------------------------------------------------- 
function TAFxSelMod( cTicket , cKey )

	Local cMod as character
	
	Default cTicket 	:= ""
	Default cKey 		:= ""

	cMod := ""

	If !Empty(AllTrim(cTicket)) .And. !Empty(AllTrim(cKey)) 
		cMod := 'both'
	ElseIf !Empty(AllTrim(cTicket)) .And. Empty(AllTrim(cKey))
		cMod := 'ticket'
	Else
		cMod := 'key'
	EndIf
	
return cMod

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAFSeek 
Seek performático para funcionalidades do TAF

@author Luccas Curcio
@since 25/05/2017
@version 1.0

/*/
//--------------------------------------------------------------------------- 
function TAFSeek( cAliasTXERP , cAliasTaf , nRecno )

	//Evito ficar abrindo a área desnecessariamente
	If cAliasTaf != cAliasTXERP
		cAliasTaf := cAliasTXERP
		dbSelectArea(cAliasTaf)
		dbSetOrder(1)
	EndIf
	(cAliasTaf)->(dbGoTo(nRecno))

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} xVldCPFDep
Verifica se já existe um CPF de Dependente na base.

@Param  cVlrOri  -> Valor do campo
@Param  nTpTrc   -> Tipo de Troca

@Return .T.

@Author Daniel Otero Schmidt
@Since 30/06/2017
@Version 1.0
/*/
//-------------------------------------------------------------------

Function xVldCPFDep(cAlias, cCPFDep, cEvento )

Local cAliasQry	:= GetNextAlias()
Local cQuery		:= ""
Local cRet			:= .F.

Default cEvento	:= "" 
Default cCPFDep 	:= ""
	
If cEvento $ "2299|1202|1200|2399"
	If !Empty( cCPFDep )
		cQuery := "SELECT " 
		cQuery += "COUNT(" + cAlias + "_CPFDEP) CONT" 
		cQuery += "FROM "
		cQuery += RetSqlName( cAlias ) + " " + cAlias  
		cQuery += "WHERE " 
		cQuery += cAlias	+ "_FILIAL='" + xFilial( cAlias )	+ "' AND "
		cQuery += cAlias	+ "_CPFDEP='" + cCPFDep				+ "' AND "  
		cQuery += "D_E_L_E_T_=' ' "
		cQuery := ChangeQuery( cQuery )
	
		dbUseArea( .T. , "TOPCONN" , TcGenQry( , , cQuery ) , cAliasQry ) 
				
		If (cAliasQry)->CONT > 1		
			cRet := .T.
		Endif			
	Endif
EndIf	
	
Return(cRet)
