#INCLUDE "JURA233.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

Static cMasNumPro

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA233
Contem As Informacoes e-Social.

@author Reginaldo N Soares
@since 06/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA233(/*cCajuri, oModel095*/)
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "O08" )
oBrowse:SetLocate()
JurSetBSize( oBrowse ) 
oBrowse:Activate()

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Reginaldo N Soares
@since 06/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA233", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA233", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA233", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA233", 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA233", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Contem As Informacoes e-Social.

@author Reginaldo N Soares
@since 06/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA233" )
Local oStruct := FWFormStruct( 2, "O08" )

JurSetAgrp( 'O08',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA233_VIEW", oStruct, "O08MASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA233_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Contem As Informacoes e-Social."
oView:EnableControlBar( .T. )

oStruct:RemoveField( "O08_CAJURI" )
oStruct:RemoveField( "O08_FIMINS" )
oStruct:RemoveField( "O08_INIVAL" )


Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Contem As Informacoes e-Social.

@author Reginaldo N Soares
@since 06/04/17
@version 1.0

@obs O08MASTER - Dados do Contem As Informacoes e-Social.

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "O08" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA233", /*Pre-Validacao*/,{|oX| JA233TOK(oX)} /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "O08MASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Contem As Informacoes e-Social."
oModel:GetModel( "O08MASTER" ):SetDescription( STR0009 ) // "Dados de Contem As Informacoes e-Social."
JurSetRules( oModel, 'O08MASTER',, 'O08' )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} J233PRO(cTipoAS)
Retorna a mascara do campo O08_NUMPRO
Uso no cadastro de instancias do processo campo X3_PICTVAR
@return lValido	- Informa se o valor do campo foi aceito 
@since 06/04/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function J233PRO()
Return cMasNumPro

//-------------------------------------------------------------------
/*/{Protheus.doc} J233INDSUS()
Valida se o valor escolhido na lista de Indicativo de suspensão da exigibilidade é valido dependendo do Tipo do Processo

@param 	oModel  	Model a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não
@author Reginaldo N Soares
@since 26/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J233INDSUS(oModel)

Local lRet     := .T.
Local aArea    := GetArea()

	IF oModel:GetValue('O08MASTER','O08_TPPROC') == "1"
		IF !(oModel:GetValue('O08MASTER','O08_INDSUS') $ '03/14/90/92')
			lRet := .F.
			JurMsgErro(STR0036) //"O Indicativo Ação Judicial deve ser informado
		Endif
	Else
		IF !(oModel:GetValue('O08MASTER','O08_INDSUS') $ '01/02/04/05/08/09/10/11/12/13/90/92')
			lRet := .F.
			JurMsgErro(STR0037) //"O Indicativo Ação Judicial deve ser informado
		Endif
	Endif
		   
Return(lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} J233LstInd()
Rotina que contem array com a lista de Indicativo da matéria do processo ou alvará judicial.

@author Reginaldo N Soares
@since 06/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J233LstInd() 
Local aLstInd   := {} 
Local cRet      :="C"
Local nCont     := 0
Local cLstInd   := ""

aAdd(aLstInd,STR0012) //"01=Tributária ou relativa a FGTS"
aAdd(aLstInd,STR0013) //"02=Autorização de trabalho de menor"
aAdd(aLstInd,STR0014) //"03=Dispensa, ainda que parcial, de contratação de pessoa com deficiência (PCD)"
aAdd(aLstInd,STR0015) //"04=Dispensa, ainda que parcial, de contratação de aprendiz" 
aAdd(aLstInd,STR0016) //"05=Segurança e saúde do trabalhador"
aAdd(aLstInd,STR0017) //"06=Conversão de Licença Saúde em Acidente de Trabalho"
aAdd(aLstInd,STR0018) //"99=Outros assuntos"

For nCont := 1 To Len(aLstInd)
	cLstInd += aLstInd[nCont]+";"
Next

cLstInd := Substr(cLstInd,1,Len(cLstInd)-1)

Return Iif(Upper(cRet)=="C",cLstInd,aLstInd)


//-------------------------------------------------------------------
/*/{Protheus.doc} J233LstExi
Rotina que contem array com a lista de Indicativo de suspensão da exigibilidade.

@author Reginaldo N Soares
@since 06/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J233LstExi() 
Local aLstExi   := {}
Local cRet      :="C"
Local nCont     := 0
Local cLstExi   := ""

aAdd(aLstExi,STR0019) //"01=Liminar em Mandado de Segurança"
aAdd(aLstExi,STR0020) //"02=Depósito Judicial do Montante Integral"
aAdd(aLstExi,STR0021) //"03=Depósito Administrativo do Montante Integral"
aAdd(aLstExi,STR0022) //"04=Antecipação de Tutela" 
aAdd(aLstExi,STR0023) //"05=Liminar em Medida Cautelar"
aAdd(aLstExi,STR0024) //"08=Sentença em Mandado de Segurança Favorável ao Contribuinte"
aAdd(aLstExi,STR0025) //"09=Sentença em Ação Ordinária Favorável ao Contribuinte e Confirmada pelo TRF
aAdd(aLstExi,STR0026) //"10=Acórdão do TRF Favorável ao Contribuinte"
aAdd(aLstExi,STR0027) //"11=Acórdão do STJ em Recurso Especial Favorável ao Contribuinte"
aAdd(aLstExi,STR0028) //"12=Acórdão do STF em Recurso Extraordinário Favorável ao Contribuinte"
aAdd(aLstExi,STR0029) //"13=Sentença 1ª instância não transitada em julgado com efeito suspensivo"
aAdd(aLstExi,STR0030) //"14=Contestação Administrativa FAP"
aAdd(aLstExi,STR0031) //"90=Decisão Definitiva a favor do contribuinte"
aAdd(aLstExi,STR0032) //"92=Sem suspensão da exigibilidade"

For nCont := 1 To Len(aLstExi)
	cLstExi += aLstExi[nCont]+";"
Next

cLstExi := Substr(cLstExi,1,Len(cLstExi)-1)

Return Iif(Upper(cRet)=="C",cLstExi,aLstExi)


//-------------------------------------------------------------------
/*/{Protheus.doc} JA233TOK
Valida informações ao salvar

@param 	oModel  	Model a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não
@author Reginaldo N Soares
@since 26/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA233TOK(oModel)
Local lRet      := .T.
Local aArea     := GetArea()
Local cTpProc   := oModel:GetValue('O08MASTER','O08_TPPROC')
Local nOpc      := oModel:GetOperation()
Local nI        := 0
Local cDtIni    := dtoC(oModel:GetValue('O08MASTER','O08_INIVAL'))
Local cDtFim    := DtoC(oModel:GetValue('O08MASTER','O08_FIMINS'))
Local cDtIniVal := SubStr(cDtIni,7,4) + SubStr(cDtIni,4,2)
Local cDtFimVal := SubStr(cDtFim,7,4) + SubStr(cDtFim,4,2)
Local cIndAut   := oModel:GetValue('O08MASTER','O08_INDAUT')
Local cInfSus   := oModel:GetValue('O08MASTER','O08_INFSUS')
Local cIndMat   := oModel:GetValue('O08MASTER','O08_INDMAT')
Local cIndSusp  := oModel:GetValue('O08MASTER','O08_INDSUS')
Local cInDep    := oModel:GetValue('O08MASTER','O08_INDEP')
Local cDtIniAnt := ''
Local cDtFimAnt := ''


	If nOpc  == 3 .Or. nOpc  == 4
		
		If !Empty(cDtFimVal) .AND. (cDtFimVal < cDtIniVal)
			lRet := .F.
			JurMsgErro(STR0038) //"Data de Encerramento informada é menor que a data de inclusão
		Endif
		If lRet .AND. cTpProc =='2'
			If Empty(cIndAut)
				lRet := .F.
				JurMsgErro(STR0034) //"Informar o valor do Indicativo da autoria da Ação Judicial
			EndIf
		Endif

		If lRet .and. cInfSus =='1'
			If  cIndMat <> '01'
				lRet := .F.
				JurMsgErro("O campo Inf. Suspens só deve ser preenchido como 1 se o processo se referir a contestações relacionadas a contribuição previdenciária, IRRF e FGTS.")	
			EndIf
			If lRet .AND. cIndSusp == '90' 
				if cInDep <> '2'
					lRet := .F.
					JurMsgErro("Indicativo de Depósito deve ser 2 - Não")
				EndIf
			EndIf
			If lRet  
				If cIndAut == '1' 
					If cIndSusp == '02' .OR. cIndSusp == '03' 
						If cInDep <> '1'
							lRet := .F.
							JurMsgErro("Indicativo de Depósito deve ser 1 - Sim")
						EndIf
					EndIf
				Else
					If cInDep == '1'
						lRet := .F.
						JurMsgErro("Indicativo de Depósito deve ser 1 - Sim")
					EndIf
				EndIf
			EndIf
		
			If lRet
				lRet := J233INDSUS(oModel)
			EndIf
		EndIf
		if nOpc == 4
			cDtIniAnt := dtoC(oModel:GetValue('O08MASTER','O08_INIVAL'))//guarda a data atualmente cadastrada
			cDtFimAnt := dtoC(oModel:GetValue('O08MASTER','O08_FIMINS'))
			oModel:SetValue('O08MASTER','O08_INIVAL', Date())//atualiza a data para a atual do sistema
		ElseIf nOpc == 3
			oModel:SetValue('O08MASTER','O08_INIVAL', Date())
		Endif
		
	Endif
	If lRet 
		cXml   := JXmlEsocial(oModel,nOpc,cDtIniAnt,cDtFimAnt)
		aErros := TAFPrepInt(cEmpAnt,cFilAnt, cXml ,, "1", "S1070" )
		
		If Len( aErros ) <= 0 
			lRet := .T.
		Else
			For nI := 1 to Len(aErros)
				lRet := .F.
				JurMsgErro(aErros[nI])
			next nI
			
			
		EndIf
	EndIf
Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} J233IndDep
Rotina para verificação do valor informado do Indicativo de Depósito do Montante Integral (O08_INDEP) se satisfaz as condições estabelecidas. (1=Sim;2=Não)

@author Reginaldo N Soares
@since 06/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J233IndDep(cInDep,cIndSus,cIndAud) 
	Local lRet := .T.

	ParamType 0 Var cInDep  As Character optional Default ""
	ParamType 1 Var cIndSus As Character optional Default ""
	ParamType 2 Var cIndAud As Character optional Default ""


	IF cIndSus == "90" .And. cInDep == "1" //90 - Decisão Definitiva a favor do contribuinte
		JurMsgErro(STR0040) //"Quando o Indicativo de suspensão da exigibilidade for igual a [90] o Indicativo de Depósito do Montante Integral tem quer ser 'Não'"
		lRet := .F.
	Endif

	IF (cIndSus == "02" .Or. cIndSus == "03") .And. cInDep == "2" //02 - Depósito Judicial do Montante Integral; 03 - Depósito Administrativo do Montante Integral;
		JurMsgErro(STR0041) //"Quando o Indicativo de suspensão da exigibilidade for igual a [02 ou 03] o Indicativo de Depósito do Montante Integral tem quer ser 'Sim'"
		lRet := .F.
	Endif

	IF  cInDep == "1" .And. cIndAud == "2" //1 - Próprio contribuinte
		JurMsgErro(STR0042) //"O Indicativo de Depósito do Montante Integral tem quer ser 'Sim' se o Indicativo da autoria da Ação Judicial for o Próprio contribuinte"
		lRet := .F.
	Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JXmlEsocial
Função que monta o XML para a integração com o TAF

@param oModel modelo da JURA233
@return oXml Retorna o XMl
 
@author Beatriz Gomes
@since 28/05/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function JXmlEsocial(oModel, nOpc,cDtIniAnt,cDtFimAnt)

Local cXml, cXmlITag, cXmlFTag, cXmlP, cXmlFim, cXmlIni := ""
Local cDtIni     := dtoC(oModel:GetValue('O08MASTER','O08_INIVAL'))//data atual, que incluiu ou alterou
Local cDtFim     := DtoC(oModel:GetValue('O08MASTER','O08_FIMINS'))
Local cDtIniVal  := IIF(cDtIni <> "  /  /    ",SubStr(cDtIni,7,4) + '-'+ SubStr(cDtIni,4,2),'')
Local cDtFimVal  := IIF(cDtFim <>  "  /  /    ",SubStr(cDtFim,7,4) + '-'+ SubStr(cDtFim,4,2),'')
Local cDtIniVAnt := IIF(cDtIni <> "  /  /    ",SubStr(cDtIniAnt,7,4) + '-' + SubStr(cDtIniAnt,4,2),'')//data anterior(caso Alteração)
Local cDtFimVAnt := IIF(cDtFimAnt <> "  /  /    ",SubStr(cDtFimAnt,7,4) + '-' + SubStr(cDtFimAnt,4,2),'')//data anterior(caso Alteração)
Local cDtDeci    := DtoC(oModel:GetValue('O08MASTER','O08_DTDECI'))
Local cIndMat    := oModel:GetValue('O08MASTER','O08_INDMAT')
Default nOpc     := 3


cXmlITag := '<eSocial>'
cXmlITag += '<evtTabProcesso>' 			
cXmlITag += '<infoProcesso>' 
If nOpc == 3 
	cXmlIni := '<inclusao>'
	cXmlFim := '</inclusao>'
ElseIf nOpc == 4
	cXmlIni := '<alteracao>'
	cXmlFim := '</alteracao>'
ElseIf nOpc == 5
	cXmlIni := '<exclusao>'
	cXmlFim := '</exclusao>'
Endif

cXmlP := '        <ideProcesso>'
cXmlP += '             <tpProc>'+ oModel:GetValue('O08MASTER','O08_TPPROC') +'</tpProc>'
cXmlP += '             <nrProc>'+ AllTrim( oModel:GetValue('O08MASTER','O08_NUMPRO') ) + '</nrProc>'
cXmlP += '             <iniValid>'+ cDtIniVAnt +'</iniValid>'
cXmlP += '             <fimValid>'+ cDtFimVAnt +'</fimValid>'
cXmlP += '        </ideProcesso>'

cXmlDP := '        <dadosProc>' 
cXmlDP += '           <indAutoria>'+ oModel:GetValue('O08MASTER','O08_INDAUT') +'</indAutoria>'
cXmlDP += '           <indMatProc>'+ iiF(cIndMat != '99',SubStr(cIndMat,2,1),cIndMat)+'</indMatProc>'
cXmlDP += '           <dadosProcJud>'
cXmlDP += '              <ufVara>' + Alltrim(oModel:GetValue('O08MASTER','O08_UFVARA')) + '</ufVara>'
cXmlDP += '              <codMunic>'+ Alltrim(oModel:GetValue('O08MASTER','O08_CODMUN')) +'</codMunic>'
cXmlDP += '              <idVara>'+ Alltrim(oModel:GetValue('O08MASTER','O08_IDVARA')) +'</idVara>'
cXmlDP += '           </dadosProcJud>'
cXmlDP += '             <infoSusp>'
cXmlDP += '                <codsusp>'+ oModel:GetValue('O08MASTER','O08_CODSUS') +'</codsusp>'
cXmlDP += '                <indSusp>'+ oModel:GetValue('O08MASTER','O08_INDSUS')+'</indSusp>'
cXmlDP += '                <dtDecisao>'+ IIF(cDtDeci <> "  /  /    ",cDtDeci,'') +'</dtDecisao>'
cXmlDP += '                <indDeposito>'+ oModel:GetValue('O08MASTER','O08_INDEP') +'</indDeposito>'
cXmlDP += '             </infoSusp>'
cXmlDP += '        </dadosProc>'

cXmlAlt := '        <novaValidade>' 
cXmlAlt += '          <iniValid>'+ cDtIniVal +'</iniValid>'
cXmlAlt += '          <fimValid>'+ cDtFimVal +'</fimValid>'
cXmlAlt += '        </novaValidade>' 

cXmlFTag := '</infoProcesso>'   
cXmlFTag += '</evtTabProcesso>'						
cXmlFTag += '</eSocial>'


If nOpc == 3
	cXml := cXmlITag + cXmlIni + cXmlP + cXmlDP + cXmlFim + cXmlFTag
ElseIf nOpc == 4 
	cXml := cXmlITag + cXmlIni + cXmlP + cXmlDP + cXmlAlt + cXmlFim + cXmlFTag 
ElseIf nOpc == 5
	cXml := cXmlITag + cXmlIni + cXmlP + cXmlFim+ cXmlFTag
EndIf
 		 			
return cXml

//-------------------------------------------------------------------
/*/{Protheus.doc} J233SetMas
Seta a mascara de numero de processo utilizado pela instância

@param	 cMascara   - Mascara do processo utilizada na instância   
@return  cMasNumPro - Mascara que deverá ser aplicada no campo de numero do processo
@author  Rafael Tenorio
@since   24/10/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J233SetMas(cMascara)
	
	Default cMascara := ""
	
	If !Empty(cMascara)
		cMasNumPro := cMascara
	EndIf
		
Return cMasNumPro