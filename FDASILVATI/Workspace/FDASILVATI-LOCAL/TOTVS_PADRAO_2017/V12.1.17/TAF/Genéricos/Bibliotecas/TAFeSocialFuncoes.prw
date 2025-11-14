#Include 'Protheus.ch'
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFESOCIALFUNCOES.CH" 

Static __lTAFConOut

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
Function FeSocCallV(cEvento,nRecNo,nOpc,nScan,cFilPos, nOwner)

Local aEvento := {}

Private oBrowse, oPanelBrw, oTree
Private nRecnoFunc
Private lPainel, lFirstOpe, lExistAlt	

Default nScan := 4
Default cFilPos := ''
Default nOwner	:= 2

//Se for enviada a filial eu troco antes de executar o painel do trabalhador
If !empty( cFilPos )
	cFilposAnt := cFilAnt 
	cFilAnt := cFilPos
EndIf

If cEvento == 'TAFAPNFUNC'
	DbSelectArea('C9V')     
	C9V->(DbGoTo(nRecNo))
	FWExecView('' ,cEvento, nOpc,, {|| .T. } ) 
Else
	aEvento := TAFRotinas(cEvento ,nScan,.F.,nOwner)
	DbSelectArea(aEvento[3])     
	(aEvento[3])->(DbGoTo(nRecNo))
	
	If !"C9V"$aEvento[3]
		FWExecView('' ,aEvento[1], nOpc,, {|| .T. } ) 
	Else
		AltCadTrab()
	EndIf	
	
EndIf

If !empty( cFilPos )
	cFilAnt := cFilposAnt
EndIf 
	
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
/*/{Protheus.doc} XVldAfastAf
Funcao utilizada para efetuar a validação de um funcionário,
verificando de já assiste um afastamento para o mesmo.

@return lRet - Retorno da validação efetuada.

@author Vitor Siqueira / Denis R. de Oliveira
@since 25/11/2015	/ 09/11/2017

@version 1.0
   
/*/
//-------------------------------------------------------------------
Function xVldAfastAf( cFunc, dDataDig, nTipo )
	
Local lRet			:= .T.
Local aAreaCM6		:=	{}
Local aArea 		:= GetArea()
Local dDtVincIni	:= STOD("")

Default cFunc	:= ""

C9V->( dBSetOrder(2) )
If C9V->( MSSeek(xFilial("C9V") + cFunc + "1" ) )
	If C9V->C9V_STATUS == "4"

		CUP->( dbSetOrder( 1 ) )
		If CUP->( MsSeek( xFilial( "CUP" ) + C9V->C9V_ID + C9V->C9V_VERSAO ) )
					
			//------------------------------------------------------------
			//Verifico se a data de afastamento do S-2200 esta preenchida
			//------------------------------------------------------------
			If !Empty( CUP->CUP_DTINIA )
				dDtVincIni := CUP->CUP_DTINIA
			EndIf
						
		ElseIf ALLTRIM(C9V->C9V_NOMEVE) == "S2300" //TSV

			CUU->( dbSetOrder( 1 ) )
			If CUU->( MsSeek( xFilial( "CUU" ) + C9V->C9V_ID ) )
				If !Empty( CUU->CUU_DTINIA )
					dDtVincIni := CUU->CUU_DTINIA
				EndIf
			EndIf

		EndIf

		lRet := TAFAfasCM6( cFunc, dDataDig, dDtVincIni, nTipo )
	
	EndIf
EndIf

/*
C9V->(DBSetOrder(2)) //C9V_FILIAL, C9V_ID, C9V_ATIVO, R_E_C_N_O_, D_E_L_E_T_
C9V->(MSSeek(xFilial("C9V") + cFunc + "1" ) )
	

//Posiciono no vinculo referente ao trabalhador
CUP->(DBSetOrder(1))
CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )

If C9V->C9V_STATUS == "4"

	aAreaCM6 :=	CM6->( GetArea() )
	//Verifico se existe afastamento para esse trabalhador
	CM6->( DbSetOrder( 9 ) )
	If CM6->( MsSeek( xFilial("CM6") + cFunc + "1" ) )
		
		If Empty(CUP->CUP_DTINIA) //Caso o funcionário não se encontre afastado (S-2200), continuo a validação
			If Empty(CM6->CM6_DTFAFA)
				Help( ,,STR0027,, xValStrEr("000748"), 1, 0 ) //"Atenção" # "Para incluir um novo registro para este trabalhador é necessario que todos os outros registros ativos estejam com a data de termino preenchida."
				lRet := .F.
			ElseIf	!CM6->CM6_STATUS == "4" 	
				Help( ,,STR0027,, xValStrEr("001065"), 1, 0 ) //"Atenção" # "Existe um afastamento vigente no TAF e pendente de envio ao Governo, até que o envio seja realizado não é possível a inclusão de um novo afastamento para esse trabalhador."
				lRet := .F.
			EndIf
		EndIf
	
	EndIf
	RestArea(aAreaCM6)
Else
	
	Help( ,,STR0027,, xValStrEr("001066"), 1, 0 ) //"Atenção" # "É necessário que o trabalhador esteja com status igual a '4'(Transmitido ao RET), antes que seja incluído um evento de afastamento."
	lRet := .F.
	
EndIF
*/

RestArea( aArea )
	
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
Local cEvento		:= ""

Private cOperEvnt	:= cOper

Default cOper		:= ""

aTafRot 	:= TAFRotinas(cNmFun,1,.F.,2)
cAlias		:= aTafRot[3]
cEvento	:= aTafRot[4]

// --> Só executa as validações de status, se o registro controlar esse tipo de status
If ColumnPos( (cAlias + "_STATUS" ) ) > 0

	If (cAlias)->&( cAlias + "_STATUS" ) ==  "2" 
		lVldOp := .F.
		msgAlert(xValStrEr("000727"))
	ElseIf (cAlias)->&( cAlias + "_STATUS" ) == "6"
		lVldOp := .F.
		msgAlert(xValStrEr("000728"))
	Elseif (cAlias)->&( cAlias + "_STATUS" ) == "7"	
		lVldOp := .F.					
		msgAlert(xValStrEr("000772"))
	Elseif (cAlias)->&( cAlias + "_STATUS" ) == "4"	 .And. (cAlias)->&( cAlias + "_EVENTO" ) == "E"	.And. (cAlias)->&( cAlias + "_ATIVO" ) == "2"	
		lVldOp := .F.					
		msgAlert(xValStrEr("001117"))		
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
			
			If cAlias == "CM6"
				If TafColumnPos( cAlias + "_XMLREC" )
					If (cAlias)->&( cAlias + "_XMLREC" ) == "COMP"
						Help( ,, STR0027,, STR0050, 1, 0 )//"Não é possível realizar um Término de Afastamento para um registro completo."
						lVldOp := .F.
					EndIf
				EndIf
			EndIF
		
			If !cAlias == "CM6"
				If (cAlias)->&( cAlias + "_EVENTO" ) <> "F" .AND. Empty( (cAlias)->&( cAlias + "_STATUS" ) )
					msgAlert(Iif(cAlias == "CM8",STR0009,STR0008))//"Não é possível cadastrar um evento de 'Finalização', enquanto houver outro evento pendente de transmissão."
					lVldOp := .F.
				Else
					cTitulo := IIF(cNmFun == "TAFA263",STR0003,STR0004) //"Cancelamento do Aviso Prévio" # "Finalização do Evento"
				Endif
			EndIf
		Endif
	Endif

EndIf

If lVldOp
	FWExecView(cTitulo,cNmFun,4)   
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} TafCloseTb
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
Function xTafTagGroup( cTagPai , aTagFilhas , cXml , aGrpFilhos , lGrpObrigat, lGrpComp )

	Local nX 			:= 0
	Local cAuxXml 		:= ""
	Local lExistVal 	:= .F.
	Local lExistGrp 	:= .F.

	Default cTagPai 	:= ""
	Default cXml 		:= ""
	Default aTagFilhas 	:= {}
	Default aGrpFilhos 	:= {}
	Default lGrpObrigat := .F.
	Default lGrpComp 	:= .F.
	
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
	
	If lExistVal .or. lGrpObrigat .or. (lGrpComp .and. lExistGrp)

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
Local cAlias2		:= cAlias + "2"

Default cEvento	:= "" 
Default cCPFDep 	:= ""
	
If cEvento $ "2299|1202|1200|2399"
	If !Empty( cCPFDep )
		cQuery := "SELECT " 
		cQuery += "COUNT(" + cAlias + "." + cAlias + "_CPFDEP) CONT" 
		cQuery += "FROM "
		cQuery += RetSqlName( cAlias ) + " " + cAlias  
		cQuery += "WHERE " 
		cQuery += cAlias + "." + cAlias	+ "_FILIAL='" + xFilial( cAlias )	+ "' AND "
		cQuery += cAlias + "." + cAlias	+ "_CPFDEP='" + cCPFDep				+ "' AND "
		
		If cEvento == "2399"
			cQuery += cAlias + "." + cAlias + "_VERSAO IN "
			cQuery += "(SELECT MAX(" + cAlias2 + "." + cAlias + "_VERSAO) VERSAO FROM "
			cQuery += RetSqlName( cAlias ) + " " + cAlias2 
			cQuery += " WHERE " + cAlias2 + "." + cAlias + "_FILIAL = " + cAlias +"." + cAlias + "_FILIAL AND " 
			cQuery += cAlias2 + "." + cAlias + "_ID =" + cAlias + "." + cAlias + "_ID AND " + cAlias2 + ".D_E_L_E_T_=' ' ) AND "
		EndIf 
		cQuery += cAlias + "." + "D_E_L_E_T_=' ' "
		cQuery := ChangeQuery( cQuery )
	
		dbUseArea( .T. , "TOPCONN" , TcGenQry( , , cQuery ) , cAliasQry ) 
				
		If (cAliasQry)->CONT > 1		
			cRet := .T.
		Endif			
	Endif
EndIf	
	
Return(cRet)


Function TAFGrvLog(cLog,cArquivo)

Local nHandle	:= 0
Local cPath := "\taflog\"


Default cLog := ""
Default cArquivo := "taf.log"

If !File(cPath + cArquivo)
	nHandle := FCREATE(cPath + cArquivo, FC_NORMAL) 
	
	if nHandle > 0
		ConOut("Criado arquivo  " + cArquivo)
	else
		ConOut("Erro ao criar arquivo  " + cArquivo)
	EndIf
	
	FCLOSE(nHandle)
EndIf

nHandle := FOpen(cPath + cArquivo, FO_READWRITE + FO_SHARED)
if nHandle > 0
	FSEEK(nHandle, 0, FS_END)
	FWrite(nHandle,cLog) 
	FClose(nHandle)
endIf	

Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} TafNormTelES
Realiza a Normalização do DDD e Telefone de uma String retornando
somente numeros.

@Param  cTelFull  -> String com o Telefone Completo

@Return aTel -> [1]DDD,[2]Telefone

@Author Evandro dos Santos Oliveira
@Since 06/10/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TafNormTelES(cTelFull)

	Local cDDD as character
	Local cTel as character
	Local nTamDDD as character
	Local aTel as array

	cDDD := ""
	cTel := ""
	aTel := Array(2)

	cTelFull := AllTrim(cTelFull)
	cTelFull := StrTran(cTelFull," ","")
	cTelFull := StrTran(cTelFull,"-","")
	cTelFull := StrTran(cTelFull,"(","")
	cTelFull := StrTran(cTelFull,")","")

	If Substr(cTelFull,1,1) == "0"
		nTamDDD := 3
	Else
		nTamDDD := 2
	EndIf

	cDDD := Substr(cTelFull,1,nTamDDD)
	cTel := Substr(cTelFull,nTamDDD+1)

	aTel[1] := cDDD
	aTel[2] := cTel

Return(aTel)

//-------------------------------------------------------------------
/*/{Protheus.doc} TafGetDtTab


@param cDataIni -> Data Inicial
@param cDataFim -> Data Final


@Return cXml -> Retorno do Xml

@Author Evandro dos Santos Oliveira
@Since 20/10/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TafGetDtTab(cDataIni,cDataFim)

	Local cXml := ""

	If !Empty(cDataIni)
		cDataIni := Substr(cDataIni,3,4) +"-"+ Substr(cDataIni,1,2)
	EndIf
	If !Empty(cDataFim)
		cDataFim := Substr(cDataFim,3,4) +"-"+ Substr(cDataFim,1,2)
	EndIf

	cXml +=	xTafTag("iniValid",cDataIni)
	cXml +=	xTafTag("fimValid",cDataFim,,.T.)

Return (cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFTabVig

Verifica se o registro referente ao evento de tabela do eSocial
está vigente no período de referência indicado.

@Param	cAlias		-	Alias referente a tabela do evento
		cID			-	ID do registro para verificação de vigência
		cPeriodo	-	Período de referência da pesquisa ( AAAAMM )
		lPosiciona	-	Indica se deve posicionar no registro pesquisado
						Obs: Para utilizar este parâmetro, deve-se realizar
						DBSelectArea e DBSetOrder previamente

@Return	lRet		-	Indica se o registro está vigente

@Author		Felipe C. Seolin
@Since		03/11/2017
@Version	1.0
/*/
//-------------------------------------------------------------------
Function TAFTabVig( cAlias, cID, cPeriodo, lPosiciona )

Local cAliasQry	as character
Local cSelect	as character
Local cFrom		as character
Local cWhere	as character
Local cPrefixo	as character
Local lRet		as logical

Default lPosiciona	:=	.F.

cAliasQry	:=	GetNextAlias()
cSelect		:=	""
cWhere		:=	""
cFrom		:=	""
cPrefixo	:=	cAlias + "." + cAlias
lRet		:=	.F.

cPeriodo := SubStr( cPeriodo, 5, 2 ) + SubStr( cPeriodo, 1, 4 )

cSelect	:= " " + cAlias + ".R_E_C_N_O_ RECNO "
cFrom	:= RetSqlName( cAlias ) + " " + cAlias + " "
cWhere	:= " " + cPrefixo + "_FILIAL = '" + xFilial( cAlias ) + "' "
cWhere	+= "AND " + cPrefixo + "_ID = '" + cID + "' "
cWhere	+= "AND ( SUBSTRING( " + cPrefixo + "_DTINI, 3, 4 ) < '" + SubStr( cPeriodo, 3 , 4 ) + "' OR ( SUBSTRING( " + cPrefixo + "_DTINI, 3, 4 ) = '" + SubStr( cPeriodo, 3 , 4 ) + "' AND SUBSTRING( " + cPrefixo + "_DTINI, 1, 2 ) <= '" + SubStr( cPeriodo, 1 , 2 ) + "' ) ) 
cWhere	+= "AND ( ( SUBSTRING( " + cPrefixo + "_DTFIN, 3, 4 ) > '" + SubStr( cPeriodo, 3 , 4 ) + "' OR ( SUBSTRING( " + cPrefixo + "_DTFIN, 3, 4 ) = '" + SubStr( cPeriodo, 3 , 4 ) + "' AND SUBSTRING( " + cPrefixo + "_DTFIN, 1, 2 ) > '" + SubStr( cPeriodo, 1 , 2 ) + "' ) ) OR " + cPrefixo + "_DTFIN = '' ) 
cWhere	+= "AND " + cPrefixo + "_ATIVO = '1' "
cWhere	+= "AND " + cAlias + ".D_E_L_E_T_ = '' "

cSelect	:= "%" + cSelect + "%"
cFrom	:= "%" + cFrom   + "%"
cWhere	:= "%" + cWhere  + "%"

BeginSql Alias cAliasQry

	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cFrom%
	WHERE
		%Exp:cWhere%

EndSql

If ( cAliasQry )->( !Eof() )
	lRet := .T.

	If lPosiciona
		( cAlias )->( DBGoTo( ( cAliasQry )->RECNO ) )
	EndIf
EndIf

( cAliasQry )->( DBCloseArea() )

Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} TafClearModel
Limpa modelo da memoria.

@param oModel - Modelo


@Return Nil 

@Author Evandro dos Santos Oliveira
@Since 25/11/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TafClearModel(oModel)

	FwFormCancel( oModel )
	FreeObj( oModel )

Return Nil 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFVAltEsocial
Funcao que verifica se alteração do evento é permitida e dispara mensagem na tela 
@param cAlias, character, (Alias do registro posicionado)
@Return .T.

@Author Vitor Henrique Ferreira
@Since 25/08/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TAFVAltEsocial(cAlias)
Local cNmFun  	:= FunName()
Local cTitulo  	:= STR0017

Default cAlias := ''

	/*---------------------------------------------------------
	Se o registro ja foi transmitido
	---------------------------------------------------------*/
	If (cAlias)->&(cAlias + '_STATUS') == ( "4" )
		MsgAlert(xValStrEr("000749")) //"Não é possível realizar alterações em registros já transmitidos." 

	ElseIf	(cAlias)->&(cAlias + '_STATUS') == ( "2" ) 
		MsgAlert(xValStrEr("000727")) //"Registro não pode ser alterado, pois se encontra em processo da transmissão."

	ElseIf (cAlias)->&(cAlias + '_STATUS') == ( "6" ) 
		MsgAlert(xValStrEr("000728")) //"Registro não pode ser alterado. Aguardando processo de transmissão do evento de Exclusão S-3000"
		
	ElseIf (cAlias)->&(cAlias + '_STATUS') == ( "7" )
		MsgAlert(xValStrEr("000772")) //"Registro não pode ser alterado, pois o evento de exclusão já se encontra na base do RET" 
		
	Else
		FWExecView(cTitulo,cNmFun,MODEL_OPERATION_UPDATE)
	Endif
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFVExcEsocial
Funcao que verifica se exclusão do evento é permitida e dispara mensagem na tela 
@param cAlias, character, (Alias do registro posicionado)
@Return .T.

@Author Vitor Henrique Ferreira
@Since 07/12/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TAFVExcEsocial(cAlias)
Local cNmFun  	:= FunName()
Local cTitulo  	:= STR0017

Default cAlias := ''

	/*---------------------------------------------------------
	Se o registro ja foi transmitido
	---------------------------------------------------------*/
	If (cAlias)->&(cAlias + '_STATUS') == ( "4" )
		MsgAlert(xValStrEr("001099")) //"Não é possível realizar a exclusão de um registros já transmitidos." 

	ElseIf	(cAlias)->&(cAlias + '_STATUS') == ( "2" ) 
		MsgAlert(xValStrEr("001100")) //"Registro não pode ser excluído, pois se encontra em processo da transmissão."

	ElseIf (cAlias)->&(cAlias + '_STATUS') == ( "6" ) 
		MsgAlert(xValStrEr("001101")) //"Registro não pode ser excluído. Aguardando processo de transmissão do evento de Exclusão S-3000"
		
	ElseIf (cAlias)->&(cAlias + '_STATUS') == ( "7" )
		MsgAlert(xValStrEr("001102")) //"Registro não pode ser excluído, pois o evento de exclusão já se encontra na base do RET" 
		
	Else
		FWExecView(cTitulo,cNmFun,MODEL_OPERATION_DELETE)
	Endif
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} VldEvTab
Funcao que valida a inclusão e alteração de eventos de tabelas do e-social

nChmd ->	1 - Dicionário
			2 - Integração	
			
nOper ->	3 - Inclusão	
		 	4 - Alteração
		 	5 - Exclusão

nEscopo	->	Escopo de agrupamento do Evento no TAFRotinas

@Return .T.

@Author Denis R. de Oliveira
@Since 19/12/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Function VldEvTab( cTabEvt, nIndice, cCodigo, cPerIni, cPerFin, nChmd, nOper, aIncons, cPerIniXML, nEscopo )

Local cLayout	as char
Local cChave	as char
Local cId		as char
Local cStatus	as char
Local cProtPn	as char
Local cDataIni	as char
Local nI		as numeric
Local nTam		as numeric
Local aCpoInd	as array
Local aAreaSX3	as array
Local aAreaAnt	as array
Local aAreaTab	as array
Local lRet		as logical

Default cTabEvt		:=	""
Default nIndice		:=	0
Default cCodigo		:=	""
Default cPerIni		:=	""
Default cPerFin		:=	""
Default nChmd		:=	1
Default nOper		:=	1
Default aIncons		:=	{}
Default cPerIniXML	:=	""
Default nEscopo		:=	2

cLayout		:=	TAFRotinas( cTabEvt, 3, .F., nEscopo )[4]
cChave		:=	""
cId			:=	""
cStatus		:=	""
cProtPn		:=	""
cDataIni	:=	""
nI			:=	1
nTam		:=	Len( xFilial( cTabEvt ) + cCodigo )
aCpoInd		:=	{}
aAreaSX3	:=	{}
aAreaAnt	:=	{}
aAreaTab	:=	( cTabEvt )->( GetArea() )
lRet		:=	.T.

If nChmd == 1 .and. ALTERA
	cStatus 	:= (cTabEvt)->&(cTabEvt + '_STATUS')
	cProtPn	:= (cTabEvt)->&(cTabEvt + '_PROTPN')
	cDataIni	:= (cTabEvt)->&(cTabEvt + '_DTINI' )
EndIf	

//Verifica a existência da tabela e indice
if TafIndexInDic(cTabEvt, nIndice, .T.)

	//Posiciono na tabela do evento
	(cTabEvt)->(DBSetOrder(nIndice))

	If (cTabEvt)->( MsSeek( xFilial(cTabEvt) + cCodigo )) 		

		//Controla a operação (1-Inclusão|2-Alteração|3-Exclusão)
		If nChmd == 1
			
			If INCLUI 
				nOper	:= 3
			ElseIf ALTERA 
				nOper	:= 4
				cId		:= M->&(cTabEvt + '_ID')
			Else
				nOper 	:= 5
			EndIf
		
		Else
			
			If nOper == 4
				aAreaAnt	:= (cTabEvt)->(GetArea())
				
				(cTabEvt)->(DBSetOrder(nIndice))
				
				If (cTabEvt)->( MsSeek( xFilial(cTabEvt) + cCodigo + cPerIniXML + "1")) 
					cId			:= (cTabEvt)->&(cTabEvt + '_ID')
					cStatus 	:= (cTabEvt)->&(cTabEvt + '_STATUS')
					cProtPn	:= (cTabEvt)->&(cTabEvt + '_PROTPN')
					cDataIni	:= (cTabEvt)->&(cTabEvt + '_DTINI')
				EndIf
				
				RestArea( aAreaAnt )	
			EndIf
		
		EndIf	
			
		//Pego o título dos campos da chave, exceto _DTINI e _DTFIN
		aAreaSX3	:=	SX3->( GetArea() )
			
		dbSelectArea('SX3')
		SX3->( dbSetOrder(2) )
		
		aCpoInd	:= StrTokArr( (cTabEvt)->(IndexKey()), "+" )
		For nI := 1 To Len(aCpoInd)
			If !Alltrim(Substr(aCpoInd[nI],5)) $ "FILIAL|ID|VERSAO|DTINI|DTFIN|ATIVO|"
				SX3->( dbSeek( aCpoInd[nI] ) )
				cChave := cChave + Alltrim(X3Titulo()) + Iif(Len(aCpoInd)>1, " e ", "")
			EndIf
		Next
		
		RestArea( aAreaSX3 )
		
		//Validação das regras dos eventos de tabela
		If nOper <> 5 

			While !(cTabEvt)->(Eof()) .AND. xFilial(cTabEvt) + cCodigo == Substr((cTabEvt)->&(IndexKey()),1,nTam)
				
				If (cTabEvt)->&(cTabEvt + '_ATIVO') == "1"

					If cTabEvt == "C1E" .And. (cTabEvt)->&(cTabEvt + '_STATUS') $ " |0|1|" //Desconsidera a regra para C1E/S-1000 enquanto não for transmitido
						Exit
					EndIf

					If nOper == 3 .AND. (cTabEvt)->&(cTabEvt + '_STATUS') == "2" 
					
						If nChmd == 1 
							Help( ,,"VLDDATA01",, STR0028 + cLayout + STR0029 + cChave + STR0030 , 1, 0  )//"Não é possível a inclusão do registro. Existe um evento " + cLayout + "na base, com o(a) mesmo(a) " + cChave + " transmitido e aguardando retorno do Governo."
							lRet	:= .F.	
						Else
							Aadd( aIncons, STR0028 + cLayout + STR0029 + cChave + STR0030) //"Não é possível a inclusão do registro. Existe um evento " + cLayout + "na base, com o(a) mesmo(a) " + cChave + " transmitido e aguardando retorno do Governo."
						EndIf
					
					ElseIf nOper == 3 .AND. (cTabEvt)->&(cTabEvt + '_STATUS') == "3" 
					
						If nChmd == 1 	
							Help( ,,"VLDDATA02",, STR0028 + cLayout + STR0029 + cChave + STR0031 , 1, 0  ) //"Não é possível a inclusão do registro. Existe um evento " + cLayout + "na base, com o(a) mesmo(a) " + cChave + " transmitido e não autorizado ( retornado com erro )."
							lRet	:= .F.	
						Else
							Aadd( aIncons, STR0028 + cLayout + STR0029 + cChave + STR0031) //"Não é possível a inclusão do registro. Existe um evento " + cLayout + "na base, com o(a) mesmo(a) " + cChave + " transmitido e não autorizado ( retornado com erro )." 
						EndIf
					
					ElseIf nOper == 3 .AND. (cTabEvt)->&(cTabEvt + '_STATUS') <> "4"  
					
						If nChmd == 1 
							Help( ,,"VLDDATA03",, STR0028 + cLayout + STR0029 + cChave + STR0032 , 1, 0  )//"Não é possível a inclusão do registro. Existe um evento " + cLayout + " na base, com o(a) mesmo(a) " + cChave + " não transmitido com sucesso ao RET." 
							lRet	:= .F.			 
						Else
							Aadd( aIncons, STR0028 + cLayout + STR0029 + cChave + STR0032) //"Não é possível a inclusão do registro. Existe um evento " + cLayout + " na base, com o(a) mesmo(a) " + cChave + " não transmitido com sucesso ao RET." 
						EndIf
				
					ElseIf ( nOper == 3 .OR. nOper == 4 ) .AND. cID <> (cTabEvt)->&(cTabEvt + '_ID') .AND. xPerToData(cPerIni) == xPerToData((cTabEvt)->&(cTabEvt + '_DTINI'))  
					
						If nChmd == 1 
							Help( ,,"VLDDATA04",, STR0034 + cLayout + STR0029 + cChave + STR0033 , 1, 0 ) //"Não é possível a inclusão/alteração do registro. Existe um evento " + cLayout + " na base, com o(a) mesmo(a) " + cChave + " com a mesma data de início de validade {iniValid}."
							lRet	:= .F.
						Else
							Aadd( aIncons, STR0034 + cLayout + STR0029 + cChave + STR0033) //"Não é possível a inclusão/alteração do registro. Existe um evento " + cLayout + " na base, com o(a) mesmo(a) " + cChave + " com a mesma data de início de validade {iniValid}."
						EndIf
			
					ElseIf ( nOper == 3 .OR. nOper == 4 ) .AND. cID <> (cTabEvt)->&(cTabEvt + '_ID') .AND. xPerToData(cPerIni) <= xPerToData((cTabEvt)->&(cTabEvt + '_DTFIN')) .AND. xPerToData(cPerIni) >= xPerToData((cTabEvt)->&(cTabEvt + '_DTINI'))
						
						If nChmd == 1
							Help( ,,"VLDDATA05",, STR0034 + cLayout + STR0029 + cChave + STR0041 , 1, 0 ) //"Não é possível a inclusão/alteração do registro. Existe um evento " + cLayout + " na base, com o(a) mesmo(a) " + cChave + " com a data final igual ou superior a data de início a desse registro"
							lRet	:= .F.
						Else
							Aadd( aIncons, STR0034 + cLayout + STR0029 + cChave + STR0035) //"Não é possível a inclusão/alteração do registro. Existe um evento " + cLayout + " na base, com o(a) mesmo(a) " + cChave + " com a data final igual ou superior a data de início do evento integrado."
						EndIf
					
					ElseIf nOper == 3 .AND. !Empty(cPerFin) .AND. xPerToData(cPerFin) <= xPerToData((cTabEvt)->&(cTabEvt + '_DTINI')) 
				
						If nChmd == 1 
							Help( ,,"VLDDATA06",, STR0028 + cLayout + STR0029 + cChave + STR0040 , 1, 0  ) //"Não é possível a inclusão do registro. Existe um evento " + cLayout + "na base, com o(a) mesmo(a) " + cChave + " com a data início igual ou superior a data final a desse registro"
							lRet	:= .F.
						Else
							Aadd( aIncons, STR0028 + cLayout + STR0029 + cChave + STR0036) //"Não é possível a inclusão do registro. Existe um evento " + cLayout + "na base, com o(a) mesmo(a) " + cChave + " com a data início igual ou superior a data final do evento integrado."
						EndIf
					
					ElseIf nOper == 4 .AND. cID <> (cTabEvt)->&(cTabEvt + '_ID') .AND. !Empty(cPerFin) .and. xPerToData(cPerIni) < xPerToData((cTabEvt)->&(cTabEvt + '_DTINI')) .AND. xPerToData(cPerFin) >= xPerToData((cTabEvt)->&(cTabEvt + '_DTINI')) 
				
						If nChmd == 1 
							Help( ,,"VLDDATA07",, STR0037 + cLayout + STR0029 + cChave + STR0038 , 1, 0  ) //"Não é possível a alteração do registro. Existe um evento " + cLayout + " na base, com o(a) mesmo(a) " + cChave + " com a data início igual ou inferior a data final a desse registro.
							lRet	:= .F.
						Else
							Aadd( aIncons, STR0037 + cLayout + STR0029 + cChave + STR0039) //"Não é possível a alteração do registro. Existe um evento " + cLayout + " na base, com o(a) mesmo(a) " + cChave + " com a data início igual ou inferior a data final do evento integrado."
						EndIf
						
					ElseIf nOper == 3 .AND. !Empty(cPerFin) .and. xPerToData(cPerIni) < xPerToData((cTabEvt)->&(cTabEvt + '_DTINI')) .AND. xPerToData(cPerFin) >= xPerToData((cTabEvt)->&(cTabEvt + '_DTINI')) 
				
						If nChmd == 1 
							Help( ,,"VLDDATA07",, STR0028 + cLayout + STR0029 + cChave + STR0044 , 1, 0  ) //"Não é possível a inclusão do registro. Existe um evento " + cLayout + " na base, com o(a) mesmo(a) " + cChave + " com a data início igual ou superior que a data início desse registro."
							lRet	:= .F.
						Else
							Aadd( aIncons, STR0028 + cLayout + STR0029 + cChave + STR0045 ) //"Não é possível a inclusão do registro. Existe um evento " + cLayout + " na base, com o(a) mesmo(a) " + cChave + " com a data início igual ou superior que a data início do evento integrado."
						EndIf
							
					EndIf
				
				EndIf	
				
				(cTabEvt)->(DbSkip())
			EndDo
				
		EndIf

	EndIf

Endif

RestArea( aAreaTab )

//Regra do bloqueio de alteração de data de início dos eventos de tabela

If nOper == 4 .AND. (cStatus == "4" .OR. !Empty(cProtPn)) .AND. xPerToData(cPerIni) <> xPerToData(cDataIni)

	If nChmd == 1
		Help( ,,"VLDDATA08",, STR0042 + cLayout + STR0043 , 1, 0 ) // "Não é possível a alteração da data de início de validade {iniValid} do evento " # ". Para uma nova data de início de validade, favor inclua um novo registro."
		lRet	:= .F.
	Else
		Aadd( aIncons, STR0042 + cLayout + STR0043 )
	EndIf	

EndIf

Return Iif ( nChmd == 1, lRet, aIncons )

//-------------------------------------------------------------------
/*/{Protheus.doc} TafAtDtVld
Funcao que verifica se houve alteração na dataFim do evento atual com o evento anterior (alterado, ativo = 2)  

@param cAlias	- Alias que a query erá trabalhar
@param cId		- Id do registro posicionado  
@param dNewDtIni,dNewDtFin - dataIni e dataFim do registro posicionado
@Return True/False

@Author Henrique Pereira
@Since 20/12/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TafAtDtVld(cAlias, cId, dNewDtIni, dNewDtFin, cVerAnt, lVldDtIni)

Local lRet 		as Logical
Local cAliasQry	as Character
Local cSelect		as Character
Local cFrom		as Character
Local cWhere		as Character
Local cOrderBy	as Character

lRet 		:= .F.
cAliasQry 	:= GetNextAlias()
cSelect	:= ""
cFrom		:= ""
cWhere		:= ""
cOrderBy	:= ""

Default cAlias	:= ""
Default cId		:= ""
Default cVerAnt	:= ""
Default lVldDtIni	:= .F.

If !Empty(cAlias) .AND. !Empty(cId) 
	
	cSelect	:= cAlias + "_DTINI, " + cAlias + "_DTFIN"
	cFrom		:= RetSqlName( cAlias ) + " " + cAlias
	cWhere 	:= cAlias + "." + cAlias + "_FILIAL = '" + xFilial( cAlias ) + "' "
	cWhere		+= " AND "+ cAlias + "." + cAlias + "_ID  = '" + cId + "'
	If !Empty(cVerAnt)
		cWhere		+= " AND "+ cAlias + "." + cAlias + "_VERSAO  = '" + cVerAnt + "'
	EndIf
	cWhere		+= " AND "+ cAlias + "." + cAlias + "_ATIVO  = '2'
	cWhere 	+= " AND "+ cAlias + ".D_E_L_E_T_ = ' ' "
	cOrderBy	+= cAlias + ".R_E_C_N_O_ "
	
	cSelect	:= "%" + cSelect 	+ "%"
	cFrom		:= "%" + cFrom   	+ "%"
	cWhere		:= "%" + cWhere  	+ "%"
	cOrderBy	:= "%" + cOrderBy	+ "%"
	
	BeginSql Alias cAliasQry
	
		SELECT
			%Exp:cSelect%
		FROM
			%Exp:cFrom%
		WHERE
			%Exp:cWhere%
		ORDER BY 
			%Exp:cOrderBy%
		DESC
	EndSql
	
	If (cAliasQry)->(!EOF())	
		If lVldDtIni
			If	(Alltrim(dNewDtIni) <> Alltrim((cAliasQry)->&(cAlias + "_DTINI"))) .Or. ;
				(Alltrim(dNewDtFin) <> Alltrim((cAliasQry)->&(cAlias + "_DTFIN"))) 	
					lRet := .T.
			EndIf			
		Else				
			If	Alltrim(dNewDtFin) <> Alltrim((cAliasQry)->&(cAlias + "_DTFIN")) 	
					lRet := .T.
			EndIf		
		EndIf
	EndIf
EndIf
	
Return lRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFGFilMatriz
Verifica qual é a Filial Matriz da Empresa/Grupo de Empresa

@return aFilMatriz [1] - Codigo da Empresa
				   [2] - Filial da Empresa
				   [3] - CNPJ 
				   [4] - IE
				   [5] - Status da Filial no Complemento de Empresa

@Author Evandro dos Santos Oliveira Teixeira
@Since 01/03/2018
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TAFGFilMatriz()

	Local cCnpj			as char
    Local aFilMatriz 	as array
	Local aAreaC1E		as array 
	Local aFilials		as array 
    Local nX 			as numeric 
    Local nTamFil 		as numeric 
    Local nSizeFil 		as numeric 
	Local aSM0			as array
	Local lForceSM0 	as logical
	
	cCnpj			:= Substr(SM0->M0_CGC,1,8) // Cnpj base da filial posicionada
    aFilMatriz 		:= {}
	aArea			:= {}
	aFilials		:= {}			
    nX 				:= 0
    nTamFil			:= 0 
    nSizeFil 		:= 0

	lForceSM0 := !IsInCallStack("TAFPROC4")
    aAreaC1E := C1E->(getArea())
	aSM0 := FWLoadSM0(lForceSM0)
    
	dbSelectArea("C1E")
    C1E->(dbSetOrder(3))

    nSizeFil := FWSizeFilial()

	For nX := 1 To Len(aSM0)
		If cCnpj == Substr(aSM0[nX][18],1,8)
			aAdd(aFilials;
				,{AllTrim(aSM0[nX][01]); 			//Codigo Grupo de Empresa
				,AllTrim(aSM0[nX][02]);  			//Codigo Filial	
				,AllTrim(aSM0[nX][18]);  			//CNPJ
				,retIESM0(AllTrim(aSM0[nX][22]))};	//IE		
				)
		EndIf 
	Next nX

    For nX := 1 To Len(aFilials)
         If MsSeek(xFilial("C1E")+PadR(aFilials[nX][2],nSizeFil)+"1")
            If C1E->C1E_MATRIZ 

                aFilMatriz := {  aFilials[nX][1];
								,aFilials[nX][2];
								,aFilials[nX][3];
								,aFilials[nX][4];
								,C1E->C1E_STATUS}

               nX := nX + Len(aFilials) // Só pode ter 1 Filial Marcada como Matriz
			   							// por isso posso sair do laço quando ha a ocorrência.
            EndIf
         Endif
    Next nX

    RestArea(aAreaC1E)
	
Return (aFilMatriz)


//-------------------------------------------------------------------
/*/{Protheus.doc} retIESM0
Normaliza a Inscrição Estadual Retornada pela função FWLoadSM0

@param cIEFWSM0 - Posição 22 de retorno da Função FWLoadSM0
@return cIE 	- Numero da Inscrição Estadual

@Author Evandro dos Santos Oliveira Teixeira
@Since 01/03/2018
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function retIESM0(cIEFWSM0)

	Local cIE := ""
	Local aAux := {}

	aAux := StrTokArr(cIEFWSM0,"_")

	If Len(aAux) > 1
		cIE := aAux[2]
	EndIf 

Return cIE


//-------------------------------------------------------------------
/*/{Protheus.doc} TAFTransFil
Verifica se deve ser permitido a transmissão de eventos pelas filiais,
o default é somente pela filial Matriz.

Permite a manipulação dos status válidos para a transmissao o default
é somente o 0 - Transmitido.

@return aFilMatriz [1] - Codigo da Empresa
				   [2] - Filial da Empresa
				   [3] - CNPJ 
				   [4] - IE

@Author Evandro dos Santos Oliveira Teixeira
@Since 01/03/2018
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TAFTransFil(lJob,cStatus)

	Local lTransFil as logical 
	Local nX 		as numeric 
	Local aParamTrs	as array 
	Local cStsParam	as char
	Local lVirgula	as logical

	Default cStatus := ""  
	Default lJob	:= .F.

	nX 			:= 0
	aParamTrs 	:= {}
	cStsParam 	:= ""
	lVirgula	:= .F. 
	lTransFil 	:= SuperGetMv('MV_TAFTFIL',.F.,.F.) //Permite que seja realizado a tranmissão pela filial

	If lJob

		lTransFil := .T. //Quando executado via schedule a transmissão é sempre realiza pela filial
						//Na função TAFRIdEnt foi inserido um tratamento para que o cnpj utilizado
						//na recuperação da entidade seja da matriz.

		cStsParam := SuperGetMv('MV_TAFSTRS',.F.,"'0'") 
		
		aParamTrs := StrTokArr(cStsParam,",")
		cStatus := ""

		For nX := 1 To Len(aParamTrs)

			Iif( lVirgula, cStatus += ",", )
			cStatus += aParamTrs[nX]
			lVirgula := .T. 	

		Next nX

	EndIf 

Return lTransFil 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFSetFilter
Não Apagar, esta função está sendo utilizada apenas para verificação
da existencia da rotina TAFBrwSetFilter
/*/
//-------------------------------------------------------------------
Function TAFSetFilter(cAlias,cRotina,cNomeEve)
Return TAFBrwSetFilter(cAlias,cRotina,cNomeEve)  

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFBrwSetFilter
Define o Filtro do objeto FwMBrowse

@param cAlias - Alias do Browse
@param cRotina - Nome da Rotina

@Author Evandro dos Santos Oliveira Teixeira
@Since 01/03/2018
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TAFBrwSetFilter(cAlias,cRotina,cNomeEve)    

	Local cFiltro := ""
	Default cNomeEve := "" 


	If cRotina == "TAFA421"

		cFiltro := "(C9V_ATIVO == '1'"
		cFiltro += " .And. C9V_NOMEVE <> 'S2399'"
		cFiltro += " .And. C9V_NOMEVE <> 'TAUTO')"

	ElseIf cNomeEve $ "S-1200|1210|1202"

		cNomeEve := StrTran(cNomeEve,"-","") 

		cFiltro := cAlias + "_ATIVO == '1'"
		cFiltro += " .And. " + cAlias + "_NOMEVE == '" + cNomeEve +  "'"

	Else

		cFiltro := cAlias + "_ATIVO == '1'"

	EndIf 
	
	cFiltro += " .Or. (" + cAlias + "_ATIVO == '2'" 
	
	If cRotina == "TAFA421" 
		cFiltro += " .And. C9V_NOMEVE <> 'S2399'"
		cFiltro += " .And. C9V_NOMEVE <> 'TAUTO'
	EndIf  

	If cAlias == 'C9V'	.And. TAFColumnPos( "C9V_IDTRAN" ) 
		cFiltro += " .And. (" + cAlias + "_EVENTO = 'E' .Or. " + cAlias + "_IDTRAN <> ''))" 
	Else
		cFiltro += " .And. " + cAlias + "_EVENTO = 'E')" 
	EndIF


Return cFiltro

//-------------------------------------------------------------------
/*/{Protheus.doc} TafAjustRecibo
Altera nome e Descrição do campo _PROTUL

@param oStruct - Estrutura que contem o campo _PROTUL
@param cAlias - Alias do Cadastro

@Author Evandro dos Santos Oliveira Teixeira
@Since 20/03/2018
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TafAjustRecibo(oStruct,cAlias)
	
	oStruct:SetProperty( cAlias+'_PROTUL', MVC_VIEW_TITULO ,STR0046) //"Nº Recibo"
	oStruct:SetProperty( cAlias+'_PROTUL', MVC_VIEW_DESCR  ,STR0047) //"Número do Recibo retornado pelo RET."

Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} TafNmFolder
Altera Descrição e Titulo das pastas MVC

@param cToken - Identificação do Titulo
@param nTipo - Tipo do Titulo (1=Titulo do Folder, 0=Titulo da Pasta)

@Author Evandro dos Santos Oliveira Teixeira
@Since 20/03/2018
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TafNmFolder(cToken,nTipo)

	Local cTitulo := ""
	Default nTipo := 0

	If cToken == 'recibo'
		If nTipo == 0
			cTitulo := STR0048 //"Número do Recibo"
		Else 
			cTitulo := STR0049 //"Recibo da última Transmissão"  
		EndIf 
	EndIf

Return cTitulo



//-------------------------------------------------------------------
/*/{Protheus.doc} TafLayESoc
Retorna se a versão do layout do eSocial é a versão necessária do parâmetro

@param cVersao - Identificação do Titulo
@param nTipo - Tipo do Titulo (1=Titulo do Folder, 0=Titulo da Pasta)

@Author Evandro dos Santos Oliveira Teixeira
@Since 20/03/2018
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TafLayESoc(cVerCompara)
Return (SuperGetMv('MV_TAFVLES',.F.,"02_04_02") >= cVerCompara)


//-------------------------------------------------------------------
/*/{Protheus.doc} TafDicInDb
Verifica se o Ambiente permite o uso de tabela temporaria no Banco

@Author Evandro dos Santos Oliveira Teixeira
@Since 11/04/2018
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TafDicInDb()

	Local lTempTable := .F.

	If Val(GetVersao(.F.)) > 11 .And. AllTrim(GetRpoRelease()) >= "12.1.005"
		lTempTable := .T.
	EndIf

Return(lTempTable)

//-------------------------------------------------------------------
/*/{Protheus.doc} TafDelTempTable
Apaga tabela temporário criada no Banco

@param cRealName - Nome da tabela no Banco de dados
@param cErroSQL - Mensagem de Erro (referência)

@Author Evandro dos Santos Oliveira Teixeira
@Since 11/04/2018
@Version 1.0
/*/
//-------------------------------------------------------------------
FuncTion TafDelTempTable(cRealName,cErroSQL)

	Local cQuery := ""
	Local lRet := .T. 

	cQuery := "DELETE FROM " + cRealName
	If TCSQLExec (cQuery) < 0
		cErroSQL := TCSQLError()
		lRet := .F. 
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFConOut
Printa mensagens no console Informando a Data e Hora

@param cMensagem - Mensagem a ser impressa

@Author Evandro dos Santos Oliveira Teixeira
@Since 17/04/2018
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TAFConOut(cMensagem,nTipoMsg)

	Local cDataBase := ""
	Local cTime := ""
	Local cTipoMsg := ""
	Local cValue := ""

	If __lTAFConOut == Nil
		__lTAFConOut := ( GetPvProfString("General","TafConOut","0",getAdv97()) == "1" )
	EndIf

	If __lTAFConOut

		Default nTipoMsg := 1 

		If nTipoMsg == 2 
			cTipoMsg := "TAFWARN"
		Else
			cTipoMsg := "TAFINFO"
		EndIf

		cDataBase := DTOC(Date())
		cTime := Time()
		
		ConOut("[" + cTipoMsg + "] " + cMensagem + " Date: " + cDataBase + " Time: " + cTime)

	EndIf

Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFAfasCM6
Retorna se pode incluir afastamento na data informada
@author  Victor A. Barbosa
@since   14/05/2018
@version 1
/*/
//-------------------------------------------------------------------
Static Function TAFAfasCM6( cIDFunc, dData, dDataIniAf, nTipo )

Local aArea			:= GetArea()
Local cNextAlias	:= GetNextAlias()
Local lRet			:= .T.
Local dDataAfas		:= Nil
Local dDataFim		:= Nil

// Início Afastamento
If nTipo == 1
	
	If dData < dDataIniAf
		Help( ,,"Atenção",,"Data informada é menor que a data inicial informada no evento S-2200", 1, 0 )
		lRet := .F.
	Else
		
		If Select( cNextAlias ) > 0
			(cNextAlias)->( DbCloseArea() )
		EndIf

		BeginSQL Alias cNextAlias
			SELECT CM6_DTAFAS, CM6_DTFAFA, CM6_EVENTO, CM6_STATUS FROM %table:CM6% CM6
			WHERE CM6.CM6_FILIAL = %xFilial:CM6%
			AND	CM6.CM6_FUNC = %exp:cIDFunc%
			AND CM6.%notdel%
			ORDER BY CM6_DTAFAS
		EndSQL

		(cNextAlias)->( dbGoTop() )

		While (cNextAlias)->( !Eof() )
				
			dDataAfas	:= STOD( (cNextAlias)->CM6_DTAFAS )
			dDataFim	:= STOD( (cNextAlias)->CM6_DTFAFA )

			If dData <= dDataAfas
				lRet := .T.
				Exit
			ElseIf dData >= dDataAfas .And. dData <= dDataFim
				Help( ,,"Atenção",,"Já existe um afastamento no período informado.", 1, 0 )
				lRet := .F.
				Exit
			EndIf 

			(cNextAlias)->( DbSkip() )
			
		EndDo

		(cNextAlias)->( DbCloseArea() )

	EndIf

//Término Afastamento
Else 
	
	// Se a data de início estiver vazia, é sinal que está informando o encerramento que foi iniciado no s-2200
	If !Empty( DTOS( dData ) )
		If Empty( M->CM6_DTAFAS )
			If dData < dDataIniAf
				Help( ,,"Atenção",,"Data final informada é menor que a data inicial informada no S-2200", 1, 0 )
				lRet := .F.
			ElseIf TAFMaxAfast( cIDFunc, DTOS( dData ) )
				Help( ,,"Atenção",,"Existe afastamento com data de início menor que a data de término informada.", 1, 0 )
				lRet := .F.
			EndIf
		ElseIf !Empty( M->CM6_DTAFAS ) .And. dData < M->CM6_DTAFAS
			Help( ,,"Atenção",,"Data final informada é menor que a data inicial.", 1, 0 )
			lRet := .F.
		EndIf
	EndIf
	
EndIf

RestArea( aArea )

Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFMaxAfast
Retorna se existe algum afastamento com data de início inferior aquela data de término.
@author  Victor A. Barbosa
@since   16/05/2018
@version 1
/*/
//-------------------------------------------------------------------
Static Function TAFMaxAfast( cIDFunc, cParamData )

Local aArea 		:= GetArea()
Local cAliasAfast	:= "AliasAfast"
Local lRet			:= .F.

If Select( cAliasAfast ) > 0
	(cAliasAfast)->( DbCloseArea() )
EndIf

BeginSQL Alias cAliasAfast
	SELECT R_E_C_N_O_ FROM %table:CM6% CM6
	WHERE CM6.CM6_FILIAL = %xFilial:CM6%
	AND	CM6.CM6_FUNC 	= %exp:cIDFunc%
	AND CM6.CM6_DTAFAS < %exp:cParamData%
	AND CM6_DTFAFA	= ''
	AND CM6_VERANT 	= ''
	AND CM6.%notdel%
	ORDER BY CM6_DTAFAS
EndSQL

(cAliasAfast)->( DbGoTop() )

If (cAliasAfast)->( !Eof() )
	lRet := .T.
EndIf

(cAliasAfast)->( DbCloseArea() )

RestArea( aArea )

Return( lRet )
