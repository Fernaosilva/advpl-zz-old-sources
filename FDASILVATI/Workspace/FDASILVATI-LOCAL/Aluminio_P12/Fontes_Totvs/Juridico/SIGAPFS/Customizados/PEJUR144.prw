#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PEJUR144 ³ Autor ³ Alexandre B. Silva    ³ Data ³09/02/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pontos de Entrada do Timesheet do Faturamento              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA144()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function JURA144

Local aArea		:= GetArea()
Local xRet		:= .T.
Local aParam	:= {}
Local oObj		:= Nil
Local cIdPonto	:= ""
Local cIdModel	:= ""
Local cErrMsg	:= ""

Local NUEDATATS	:= ""
Local NUECCASO	:= ""
Local NUECPART1	:= ""
Local cCodTabH	:= ""
Local cCodCatg	:= ""

Local nRET2		:= 0

Local nQtdLinha	:= 0 //Para Grids
Local nLinha	:= 0 //Para Grids

Local nTpEmail	:= GetNewPar('MV_ADVEMTS',0) //Verifica se envia e-mail ou nao: 0=Nunca;1=Somente TS em pre-fatura;2=Todos TS

Local cStack	:= IIf(IsInCallStack('JURA144'),'JURA144',IIf(IsInCallStack('JURA063'),'JURA063',''))

Local oModel    := Nil
Local oStrucNUE := Nil
Local oModelNX1 := Nil
Local cClient   := ""
Local cLoja     := ""
Local cCaso     := ""

Local nQtdLinha := 0 //Para Grids
Local nLinha	:= 0 //Para Grids   
Local nJ := 0             

Local oModelNue          // Local oModelZA2 := oModel:GetModel( 'ZA1MASTER' )


PRIVATE NUEDATATS_ := ""
PRIVATE NUECCASO_  := ""
PRIVATE NUECPART1_ := ""   



If PARAMIXB != Nil
	
	aParam   := aClone(PARAMIXB)
	oObj     := aParam[1]
	cIdPonto := aParam[2]
	cIdModel := aParam[3]

	
	If !IsInCallStack("U_MJUR001")
		Do Case                           
		
 			Case cIdPonto == 'MODELVLDACTIVE'//'MODELPRE' //Chamada inicial, com os valores corretos
		
         
				If IsInCallStack("JURA202")  

					oModel	  := FWModelActive()
					oModelNX1 := oModel:GetModel('NX1DETAIL') 
					cClient   := oModelNX1:GetValue('NX1_CCLIEN')
			 		cLoja     := oModelNX1:GetValue('NX1_CLOJA')
			 		cCaso     := oModelNX1:GetValue('NX1_CCASO')
				  
					oStrucNUE := oObj:GetModel( 'NUEMASTER' ):GetStruct()
					
					//Altera o inicializador padrão dos campos do TimeSheet conforme SM PFS148
					oStrucNUE:SetProperty( 'NUE_CCLIEN', MODEL_FIELD_INIT, FwBuildFeature( STRUCT_FEATURE_INIPAD, "'"+cClient+"'" ) )
					oStrucNUE:SetProperty( 'NUE_CLOJA' , MODEL_FIELD_INIT, FwBuildFeature( STRUCT_FEATURE_INIPAD, "'"+cLoja+"'"   ) )
					oStrucNUE:SetProperty( 'NUE_CCASO' , MODEL_FIELD_INIT, FwBuildFeature( STRUCT_FEATURE_INIPAD, "'"+cCaso+"'"   ) )
					oStrucNUE:SetProperty( 'NUE_CATIVI', MODEL_FIELD_INIT, FwBuildFeature( STRUCT_FEATURE_INIPAD, "'"+"0001"+"'"  ) )
					oStrucNUE:SetProperty( 'NUE_DATATS', MODEL_FIELD_INIT, FwBuildFeature( STRUCT_FEATURE_INIPAD, "'"+""+"'"      ) )
								
			    EndIf
           
		
			Case cIdPonto == 'MODELPRE' //Chamada inicial, com os valores corretos

				
				If !Empty(cStack) .And. Type('_cCasoAnt') == 'U'
					_SetNamedPrvt('_cCasoAnt',NUE->NUE_CCASO, cStack)
				EndIf
			
			Case cIdPonto == 'FORMPRE' .And. cIdModel == 'NUEMASTER' .And. oObj:oFormModel:nOperation == 3
			
			Case cIdPonto == "FORMPOS" .And. cIdModel == "NX0MASTER"			
				oObj:LoadValue('NUE_SITUAC','1')
				oObj:LoadValue('NUE_CPREFT',Space(TamSX3('NUE_CPREFT')[1]))
				oObj:LoadValue('NUE_DATAIN',dDataBase)
		  		oObj:LoadValue('NUE_HORAIN',time())   

			Case cIdPonto = 'FORMCANCEL' .And. cIdModel == 'NUEMASTER' .And. oObj:oFormModel:nOperation == 3

  	
				
			Case cIdPonto == 'FORMCOMMITTTSPOS' .And. cIdModel == 'NUEMASTER' //Apos gravacao do modelo, fora da transacao
				
				If oObj:oFormModel:nOperation == 4 .And. ;
					Type('_cCasoAnt') != 'U' .And. ;//Somente para alteracao
					(nTpEmail == 2 .Or. (nTpEmail==1 .And. !Empty(NUE->NUE_CPREFT) ) ) .And. ; //Se envia para todos ou se envia para pre-fatura
					NUE->NUE_CCASO != _cCasoAnt //Mudou o caso, vai disparar e-mail
					
					U_ADVMailTS(_cCasoAnt,NUE->NUE_CCASO)     
							
				EndIf
		EndCase
	EndIf
	//DGF 24/04/13 - validar somente na inclusão - para inportação do Pine.	
	If !Empty(oObj) .AND. oObj:GetOperation() == 3 .AND. !IsInCallStack("JURA063") .And. !IsInCallStack("U_PNAPFS01") .And. cIdPonto = 'FORMPOS' .And. cIdModel == 'NUEMASTER' .And. GetMv('PN_VERHON')
		NUEDATATS := oObj:GetValue('NUE_DATATS')
		NUECCASO  := oObj:GetValue('NUE_CCASO')
		NUECPART1 := oObj:GetValue('NUE_CPART1')
		
		
		nret2 := VER_HONO(NUEDATATS,NUECCASO,NUECPART1)
		
		If !(xRet := nret2 > 0)
			cCodTabH := GetTabH(NUECCASO,NUEDATATS)
			cCodCatg := GetCatg(NUECCASO,NUECPART1,NUEDATATS)
			
			cErrMsg := "Não foi possível encontrar Histórico de Valor de Honorários." + CRLF
			cErrMsg += "Caso.........: " + AllTrim(NUECCASO) + "-" + AllTrim(oObj:GetValue("NUE_DCASO")) + CRLF
			cErrMsg += "Tab Honorario: " + AllTrim(cCodTabH) + CRLF
			cErrMsg += "Data.........: " + DtoC(NUEDATATS) + CRLF
			cErrMsg += "Participante.: " + AllTrim(NUECPART1) + "-" + AllTrim(oObj:GetValue("NUE_DPART1")) + CRLF
			cErrMsg += "Categoria....: " + AllTrim(cCodCatg) + CRLF + CRLF
			cErrMsg += "O processo de "
			cErrMsg += IIf(INCLUI,"Inclusão","Alteração")
			cErrMsg += " foi interrompido!"
			
			Conout(cErrMsg)
			JurMsgErro(cErrMsg)
			xRet := .F.
		EndIf
	EndIf

	
EndIf

RestArea(aArea)    
Return xRet            



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ADVMailTS ³ Autor ³ Alexandre B. Silva    ³ Data ³09/02/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para disparar e-mail de alerta de alteracao do TS   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA144()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ADVMailTS(cCasoAnt,cCasoNew)

Local cAssunto	:= ''
Local cMsgMail	:= ''
Local aDestin	:= {}
Local aAnexos	:= {}
Local aArea		:= GetArea()
Local aAreaNVE	:= NVE->(GetArea())
Local cRevAnt	:= ''
Local cRevNew	:= ''
Local cCliAnt	:= ''
Local cCliNew	:= ''
Local cQuery	:= ''
Local cAlias	:= GetNextAlias()
Local aCodInt	:= {}
Local aAreaAux	:= {}
Local aInfAdic	:= {}
Local nLoop		:= {}

//Define ordens dos arquivos
NVE->(DbSetOrder(3)) //Casos - Ordem por numero de caso
SA1->(DbSetOrder(1)) //Clientes - Ordem por codigo + loja
RD0->(DbSetOrder(1)) //Participantes - Ordem por codigo

//Selecao de multiplos revisores e excecoes
cQuery := "SELECT ZB4_CODREV, ZB7_CODINT "
cQuery += "  FROM " + RetSqlName('ZB4') + " ZB4 "
cQuery += "  LEFT OUTER JOIN " + RetSqlName('ZB7') + " ZB7 "
cQuery += "    ON ZB7_CODREV = ZB4_CODREV "
cQuery += "   AND ZB7_FILIAL = ZB4_FILIAL "
cQuery += "   AND ZB7.D_E_L_E_T_ = ' ' "
cQuery += " WHERE ZB4_FILIAL = '" + xFilial('ZB4') + "' "
cQuery += "   AND ZB4_CODCAS IN ('" + cCasoAnt + "','"+ cCasoNew + "') "
cQuery += "   AND ZB4.D_E_L_E_T_ = ' '

cQuery := ChangeQuery(cQuery)

aAreaAux := GetArea()

If Select(cAlias) > 0
	(cAlias)->(DbCloseArea())
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )

(cAlias)->(DbEval( { || IIf(aScan(aCodInt,(cAlias)->ZB4_CODREV)==0,aAdd(aCodInt,(cAlias)->ZB4_CODREV),Nil),IIf(aScan(aCodInt,(cAlias)->ZB7_CODINT)==0,aAdd(aCodInt,(cAlias)->ZB7_CODINT),Nil) } ) )

(cAlias)->(DbCloseArea())

//Selecao dos responsaveis por faturamento
cQuery := "SELECT DISTINCT ZB2_CODPAR "
cQuery += "  FROM " + RetSqlName('ZB2') + " ZB2 "
cQuery += " INNER JOIN " + RetSqlName('ZB1') + " ZB1 "
cQuery += "    ON ZB1_CODIGO = ZB2_CODIGO "
cQuery += "   AND ZB1_FILIAL = ZB2_FILIAL "
cQuery += "   AND ZB1.D_E_L_E_T_ = ' ' "
cQuery += " INNER JOIN " + RetSqlName('NT0') + " NT0 "
cQuery += "    ON NT0_GRPRES = ZB1_CODIGO "
cQuery += "   AND NT0_FILIAL = '" + xFilial('NT0') + "' "
cQuery += "   AND NT0.D_E_L_E_T_ = ' ' "
cQuery += " INNER JOIN " + RetSqlName('NUT') + " NUT "
cQuery += "    ON NUT_CCONTR = NT0_COD "
cQuery += "   AND NUT_FILIAL = NT0_FILIAL "
cQuery += "   AND NUT_CCASO IN ('" +cCasoAnt + "','" + cCasoNew + "') "
cQuery += "   AND NUT.D_E_L_E_T_ = ' ' "
cQuery += " WHERE ZB2_FILIAL = '" + xFilial('ZB2') + "' "
cQuery += "   AND ZB2.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select(cAlias) > 0
	(cAlias)->(DbCloseArea())
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )

(cAlias)->(DbEval( { || IIf(aScan(aCodInt,(cAlias)->ZB2_CODPAR)==0,aAdd(aCodInt,(cAlias)->ZB2_CODPAR),Nil) } ) )

(cAlias)->(DbCloseArea())

RestArea(aAreaAux)

//Busca e-mail dos participantes
aEval(aCodInt, { | _cCod | RD0->(DbSeek(xFilial('RD0')+_cCod)), IIf(!Empty(RD0->RD0_EMAIL), (aAdd(aDestin,AllTrim(RD0->RD0_EMAIL)), aAdd(aInfAdic,AllTrim(RD0->RD0_SIGLA) + ' - ' + AllTrim(RD0->RD0_NOME))), Nil) } )

//Busca cliente anterior
NVE->(DbSeek(xFilial('NVE')+cCasoAnt))
SA1->(DbSeek(xFilial('SA1') + NVE->NVE_CCLIEN + NVE->NVE_LCLIEN))
cCliAnt := AllTrim(SA1->A1_COD) + '/' + AllTrim(SA1->A1_LOJA) + ' - ' + AllTrim(SA1->A1_NOME)

//Busca novo cliente
NVE->(DbSeek(xFilial('NVE')+cCasoNew))
SA1->(DbSeek(xFilial('SA1') + NVE->NVE_CCLIEN + NVE->NVE_LCLIEN))
cCliNew := AllTrim(SA1->A1_COD) + '/' + AllTrim(SA1->A1_LOJA) + ' - ' + AllTrim(SA1->A1_NOME)

//Assunto do e-mail
cAssunto := "Notificação Automática de Tranferência de Time Sheet"
//Corpo do e-mail
cMsgMail := '<html>'
cMsgMail += ''
cMsgMail += '<head>'
cMsgMail += '<meta http-equiv="Content-Language" content="pt-br">'
cMsgMail += '<meta name="GENERATOR" content="Microsoft FrontPage 5.0">'
cMsgMail += '<meta name="ProgId" content="FrontPage.Editor.Document">'
cMsgMail += '<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">'
cMsgMail += '<title>Transferência de Time Sheet</title>'
cMsgMail += '</head>'
cMsgMail += ''
cMsgMail += '<body>'
cMsgMail += ''
cMsgMail += '<p align="center"><b><font face="Tahoma" size="2">Notificação de Transferência '
cMsgMail += 'via sistema Protheus</font></b></p>'
cMsgMail += '<p><font face="Tahoma" size="2">O Time Sheet <font color="#000080">'+AllTrim(NUE->NUE_COD)+'</font> '
cMsgMail += 'de <font color="#000080">'+dtoc(NUE->NUE_DATATS)+'</font>, foi transferido do caso <font color="#000080">' + AllTrim(cCasoAnt)
cMsgMail += '</font> do cliente <font color="#000080">' + cCliAnt + '</font>, para o caso <font color="#000080">'+AllTrim(cCasoNew)
cMsgMail += '</font> do cliente <font color="#000080">' + cCliNew + '</font>, pelo usuário: <font color="#000080">'+AllTrim(cUserName)+'</font>, '
cMsgMail += 'às <font color="#000080">'+Time()+'</font> de <font color="#000080">' + dtoc(dDataBase) + '</font>.'
cMsgMail += '</font></p>'
cMsgMail += ''
cMsgMail += '<p><font face="Tahoma" size="2">Descrição do Time Sheet:<br>'
cMsgMail += '<font color="#000080">'+NUE->NUE_DESC+'</font>.</font></p>'
cMsgMail += ''
cMsgMail += '<p><font face="Tahoma" size="2">Envolvidos neste e-mal:<br>'
cMsgMail += '<font color="#000080">'
For nLoop := 1 To Len(aInfAdic)
	cMsgMail += aInfAdic[nLoop]+'<br>'
Next nLoop
cMsgMail += '</font>.</font></p>'
cMsgMail += ''
cMsgMail += '<p align="justify"><font size="1">* Este e-mail foi enviado pelo sistema Protheus - '
cMsgMail += 'SIGAPFS - Pré-Faturamento de Serviço.</font></p>'
cMsgMail += ''
cMsgMail += '</body>'
cMsgMail += ''
cMsgMail += '</html>'

//Verifica se existem destinatários
If !Empty(aDestin)
	
	//Envia e-mail
	U_ADVMail(	aDestin,;
	cAssunto,;
	cMsgMail,;
	aAnexos,;
	aInfAdic )
	
EndIf

NVE->(RestArea(aAreaNVE))
RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ABMGatAp  ³ Autor ³ Alexandre B. Silva    ³ Data ³09/02/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para disparar inicializadores padrao na replica     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA144()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ABMGatAp(cCampoOri,cCampoDes)

Local cRet		:= ''

Local aArea		:= GetArea()
Local aAreaRD0	:= RD0->(GetArea())
Local aAreaNSB	:= NSB->(GetArea())
Local aAreaCTO	:= CTO->(GetArea())
Local aAreaACY	:= ACY->(GetArea())
Local aAreaNV4	:= NV4->(GetArea())
Local oModel	:= FWModelActive()
Local oModelNUE	:= oModel:GetModel('NUEMASTER')
Local xCampo	:= oModelNUE:GetValue(cCampoOri)

DEFAULT cCampoDes := ''

If !Empty(xCampo)
	
	Do Case
		
		Case cCampoOri $ 'NUE_CPART1|
			'
			
			RD0->(DbSetOrder(1))
			RD0->(DbSeek(xFilial('RD0')+xCampo))
			
			cRet	:= IIf(Empty(cCampoDes),RD0->RD0_NOME,IIf(cCampoDes $ 'NUE_SIGLA1|NUE_SIGLA2',RD0->RD0_SIGLA,''))
			
		Case cCampoOri == 'NUE_CRETIF'
			
			NSB->(DbSetOrder(1))
			NSB->(DbSeek(xFilial('NSB')+xCampo))
			
			cRet := NSB->NSB_DESC
			
		Case cCampoOri $ 'NUE_CMOEDA|NUE_CMOED1'
			
			CTO->(DbSetOrder(1))
			CTO->(DbSeek(xFilial('CTO')+xCampo))
			
			cRet	:= CTO->CTO_SIMB
			
		Case cCampoOri == 'NUE_CGRPCL'
			
			ACY->(DbSetOrder(1))
			ACY->(DbSeek(xFilial('ACY')+xCampo))
			
			cRet := ACY->ACY_DESCRI
			
		Case cCampoOri == 'NUE_CLTAB'
			
			NV4->(DbSetOrder(1))
			NV4->(DbSeek(xFilial('NV4')+xCampo))
			
			cRet := NV4->NV4_DESCRI
			
		Case cCampoOri$'NUE_CATIVI|NUE_CCASO|NUE_CCLIEN|NUE_CFASE|NUE_CTAREF'
			
			Do Case
				
				Case cCampoOri == 'NUE_CATIVI'
					
					cRet := JA144DESCS('NUE_DATIVI')
					
				Case cCampoOri == 'NUE_CCASO'
					
					cRet := JA144DESCS('NUE_DCASO')
					
				Case cCampoOri == 'NUE_CCLIEN'
					
					cRet := JA144DESCS('NUE_DCLIEN')
					
				Case cCampoOri == 'NUE_CFASE'
					
					cRet := JA144DESCS('NUE_DFASE')
					
				Case cCampoOri == 'NUE_CTAREF'
					
					cRet := JA144DESCS('NUE_DTAREF')
					
			EndCase
			
	EndCase
	
EndIf

NV4->(RestArea(aAreaNV4))
ACY->(RestArea(aAreaACY))
CTO->(RestArea(aAreaCTO))
NSB->(RestArea(aAreaNSB))
RD0->(RestArea(aAreaRD0))
RestArea(aArea)

Return cRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VER_HONO ³ Autor ³ Alexandre G. Felicio  ³ Data ³ 23/03/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se existe Honorarios para o Caso no TimeSheet     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ 					                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/             ////nret2 := VER_HONO(NUEDATATS,NUECCASO,NUECPART1)
Static Function VER_HONO(NUEDATATS_,NUECCASO_,NUECPART1_)
Local nRet      := 0
Local nValorH   := 0
Local cMoeda    := ""
Local cCliente  := ""
Local cloja     := ""
Local cCasos    := ""
Local cCat    	:= ""
Local cDataTS  	:= ""
Local cPart2   	:= ""
Local nVlTemp   := 0
Local cRegra    := ""
Local cExcCat   := ""
Local nVlHnCaso := 0
Local aRet      := {}
Local aArea     := GetArea()
Local cQry1     := ""
Local cQryNVE   := GetNextAlias()
Local cQry2     := ""
Local cQryNUU   := GetNextAlias()
Local cQry3     := ""
Local cQryNUW   := GetNextAlias()
Local cQry4     := ""
Local cQryNV0   := GetNextAlias()
Local cQrPart   := ''

cQrPart := IIf( Empty(NUECPART1_), "NVE.NVE_CPART2", "'" + NUECPART1_ + "'" )

// Seleciona o Caso com as informaçoes necessárias

cQry1 := " select" + CRLF
cQry1 += "     NVE.NVE_CPART2," + CRLF
cQry1 += "     NVE.NVE_CCLIEN," + CRLF
cQry1 += "     NVE.NVE_LCLIEN," + CRLF
cQry1 += "     substring(NVE.NVE_DTENTR, 1, 6) as NVE_DTENTR," + CRLF
cQry1 += "     NUU.NUU_CTABH," + CRLF
cQry1 += "     NUU.NUU_TPHORA," + CRLF
cQry1 += "     NTU.NTU_VALORH," + CRLF
cQry1 += "     NTV.NTV_COD," + CRLF
cQry1 += "     NTV.NTV_CMOEDA," + CRLF
cQry1 += "     NUS.NUS_CCAT" + CRLF
cQry1 += " from" + CRLF
cQry1 += "     " + RetSqlName("NVE") + " NVE (nolock)" + CRLF // --Caso
cQry1 += "     inner join " + RetSqlName("NUU") + " NUU (nolock)" + CRLF // --Historico do Caso
cQry1 += "         on( NUU.NUU_FILIAL     = '" + xFilial("NUU") +"'" + CRLF
cQry1 += "             and NUU.NUU_CCASO  = NVE.NVE_NUMCAS" + CRLF
cQry1 += "             and NUU.NUU_CCLIEN = NVE.NVE_CCLIEN" + CRLF
cQry1 += "             and NUU.NUU_CLOJA  = NVE.NVE_LCLIEN" + CRLF
cQry1 += "             and ( '" + Left(DtoS(NUEDATATS_),6) + "' between NUU.NUU_AMINI and case when NUU.NUU_AMFIM = '' then '999999' else NUU.NUU_AMFIM end )" + CRLF
cQry1 += "             and NUU.D_E_L_E_T_ = ' ')" + CRLF
cQry1 += " " + CRLF
cQry1 += "     inner join " + RetSqlName("NTV") + " NTV (nolock)" + CRLF //--Hist¢rico da Tabela de Honor rios
cQry1 += "         on( NTV.NTV_FILIAL     = '" + xFilial("NTV") +"'" + CRLF
cQry1 += "             and NTV.NTV_CTAB   = NUU.NUU_CTABH" + CRLF
cQry1 += "             and ( '" + Left(DtoS(NUEDATATS_),6) + "' between NTV.NTV_AMINI and case when NTV.NTV_AMFIM = '' then '999999' else NTV.NTV_AMFIM end )" + CRLF
cQry1 += "             and NTV.D_E_L_E_T_ = ' ')" + CRLF
cQry1 += " " + CRLF
cQry1 += "     inner join " + RetSqlName("NUS") + " NUS (nolock)" + CRLF //--Hist¢rico dos Participantes
cQry1 += "         on( NUS.NUS_FILIAL     = '" + xFilial("NUS") +"'" + CRLF
cQry1 += "             and NUS.NUS_CPART  = " + cQrPart + CRLF
cQry1 += "             and ( '" + Left(DtoS(NUEDATATS_),6) + "' between NUS.NUS_AMINI and case when NUS.NUS_AMFIM = '' then '999999' else NUS.NUS_AMFIM end )" + CRLF
cQry1 += "             and NUS.D_E_L_E_T_ = ' ')" + CRLF
cQry1 += " " + CRLF
cQry1 += "     inner join " + RetSqlName("NTU") + " NTU (nolock)" + CRLF //--Hist¢rico de Honor rios por Categoria
cQry1 += "         on( NTU.NTU_FILIAL     = '" + xFilial("NTU") +"'" + CRLF
cQry1 += "             and NTU.NTU_CHIST  = NTV.NTV_COD" + CRLF
cQry1 += "             and NTU.NTU_CCAT   = NUS.NUS_CCAT" + CRLF
cQry1 += "             and NTU.NTU_CTAB   = NUU.NUU_CTABH" + CRLF
cQry1 += "             and NTU.D_E_L_E_T_ = ' ')" + CRLF
cQry1 += " " + CRLF
cQry1 += " where" + CRLF
cQry1 += "     NVE.NVE_FILIAL = '" + xFilial("NVE") +"'" + CRLF
cQry1 += "     and NVE.NVE_NUMCAS = '" + NUECCASO_ + "'" + CRLF
cQry1 += "     and NVE.D_E_L_E_T_ = ' '" + CRLF

cQry1 := ChangeQuery(cQry1, .F.)
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry1 ), cQryNVE, .T., .F. )

nValorH  := (cQryNVE)->NTU_VALORH
cMoeda   := (cQryNVE)->NTV_CMOEDA

cCliente := (cQryNVE)->NVE_CCLIEN
cloja    := (cQryNVE)->NVE_LCLIEN
cCasos   := NUECCASO_
cCat	   := (cQryNVE)->NUS_CCAT
cDataTS  := ALLTRIM(STR(YEAR(NUEDATATS_)) + STRZERO(month(NUEDATATS_),2))

cPart2   := IIf( Empty(NUECPART1_), (cQryNVE)->NVE_CPART2, NUECPART1_ )


While !(cQryNVE)->(EOF())
	
	nVlTemp := POSICIONE('NTT',2,xFilial('NTT')+(cQryNVE)->NUU_CTABH+(cQryNVE)->NTV_COD+cPart2,'NTT_VALORH')   // mudar indice 2 NTT_FILIAL+NTT_CTAB+NTT_CHIST+NTT_CPART
	
	if !Empty(nVlTemp) .and. nVlTemp != 0
		nValorH := nVlTemp
	EndIf
	
	// verifica se existe exceção de honorários na tabela de Histórico do Caso
	
	if (cQryNVE)->NUU_TPHORA != " "
		
		cQry2  := "	SELECT NUU.NUU_VLHORA "+CRLF
		cQry2  += "		FROM " + RetSqlName("NUU") + " NUU (NOLOCK) "+CRLF
		cQry2  += " 		WHERE NUU.NUU_FILIAL = '" + xFilial("NUU") + "' "+CRLF
		cQry2  += "			AND NUU.NUU_CCASO  = '"+ cCasos +"' "+CRLF
		cQry2  += "         AND NUU.NUU_CCLIEN = '"+ cCliente +"' "+CRLF
		cQry2  += "			AND NUU.NUU_CLOJA  = '"+ cloja +"' "+CRLF
		cQry2  += "			AND (( NUU.NUU_AMINI <= '"+ cDataTS +"' "+CRLF
		cQry2  += "				   AND NUU.NUU_AMFIM = ' ') OR "+CRLF
		cQry2  += "			     ( NUU.NUU_AMINI >='"+ cDataTS +"' "+CRLF
		cQry2  += "                AND NUU.NUU_AMFIM <='"+ cDataTS +"')) "+CRLF
		cQry2  += "			AND NUU.D_E_L_E_T_ = ' ' "
		
		cQry2 := ChangeQuery(cQry2, .F.)
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry2 ), cQryNUU, .T., .F. )
		
		if !(cQryNUU)->(EOF())
			nVlTemp := (cQryNUU)->NUU_VLHORA
		Else
			nVlTemp := 0
		EndIf
		
		if (cQryNVE)->NUU_TPHORA == "1"
			nValorH := nVlTemp
		ElseIf ((cQryNVE)->NUU_TPHORA == "2") .and. (nVlTemp > 0) .and. ((cQryNVE)->NTU_VALORH > nVlTemp)
			nValorH := nVlTemp
		Endif
		
	EndIf
	
	// verifica se existe exceção de honorários na tabela de Categoria
	
	cQry3  := "	SELECT  NUW.NUW_REGRA, NUW.NUW_VALOR2 "+CRLF
	cQry3  += "		FROM " + RetSqlName("NUW") + " NUW (NOLOCK) "+CRLF
	cQry3  += " 		WHERE NUW.NUW_FILIAL = '" + xFilial("NUW") + "' "+CRLF
	cQry3  += "			AND NUW.NUW_CCASO  = '"+ cCasos +"' "+CRLF
	cQry3  += "         AND NUW.NUW_CCLIEN = '"+ cCliente +"' "+CRLF
	cQry3  += "			AND NUW.NUW_CLOJA  = '"+ cloja +"' "+CRLF
	cQry3  += "			AND NUW_CCAT = '"+ cCat +"' "+CRLF
	cQry3  += "			AND (( NUW.NUW_AMINI <= '"+ cDataTS +"' "+CRLF
	cQry3  += "				   AND NUW.NUW_AMFIM = ' ') OR "+CRLF
	cQry3  += "			     ( NUW.NUW_AMINI <='"+ cDataTS +"' "+CRLF
	cQry3  += "                AND NUW.NUW_AMFIM >='"+ cDataTS +"')) "+CRLF
	cQry3  += "			AND NUW.D_E_L_E_T_ = ' ' "
	
	cQry3 := ChangeQuery(cQry3, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry3 ), cQryNUW, .T., .F. )
	
	if !(cQryNUW)->(EOF())
		cRegra  := (cQryNUW)->NUW_REGRA
		nVlTemp := (cQryNUW)->NUW_VALOR2
	Else
		cRegra  := " "
		nVlTemp := 0
	EndIf
	
	nVlHnCaso :=  nValorH // guarda o valor de hornarios da tabela de Histórico do Caso
	
	Do Case
		Case cRegra == "1" .and. nVlTemp != 0
			nValorH := nValorH + (nValorH * nVlTemp/100)
		Case cRegra == "2" .and. nVlTemp != 0
			nValorH := nValorH + nVlTemp
		Case cRegra == "3" .and. nVlTemp != 0
			nValorH := nVlTemp
	EndCase
	
	// verifica se existe exceção de honorários na tabela de Participante
	
	cQry4  := "	SELECT NV0.NV0_REGRA, NV0.NV0_EXCCAT, NV0.NV0_VALOR2 "+CRLF
	cQry4  += "		FROM " + RetSqlName("NV0") + " NV0 (NOLOCK) "+CRLF
	cQry4  += " 		WHERE NV0.NV0_FILIAL = '" + xFilial("NV0") + "' "+CRLF
	cQry4  += "			AND NV0.NV0_CCASO  = '"+ cCasos +"' "+CRLF
	cQry4  += "         AND NV0.NV0_CCLIEN = '"+ cCliente +"' "+CRLF
	cQry4  += "			AND NV0.NV0_CLOJA  = '"+ cloja +"' "+CRLF
	cQry4  += "			AND NV0.NV0_CPART = '"+ cPart2 +"' "+CRLF
	cQry4  += "			AND (( NV0.NV0_AMINI <= '"+ cDataTS +"' "+CRLF
	cQry4  += "				   AND NV0.NV0_AMFIM = ' ') OR "+CRLF
	cQry4  += "			     ( NV0.NV0_AMINI <='"+ cDataTS +"' "+CRLF
	cQry4  += "                AND NV0.NV0_AMFIM >='"+ cDataTS +"')) "+CRLF
	cQry4  += "			AND NV0.D_E_L_E_T_ = ' ' "
	
	cQry4 := ChangeQuery(cQry4, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry4 ), cQryNV0, .T., .F. )
	
	if !(cQryNV0)->(EOF())
		cRegra  := (cQryNV0)->NV0_REGRA
		nVlTemp := (cQryNV0)->NV0_VALOR2
		cExcCat := (cQryNV0)->NV0_EXCCAT
	Else
		cRegra  := " "
		nVlTemp := 0
		cExcCat := " "
	EndIf
	
	Do Case
		Case cRegra == "1" .and. nVlTemp != 0 .and. cExcCat == "1"
			nValorH := nValorH + (nValorH * nVlTemp/100)
		Case cRegra == "1" .and. nVlTemp != 0 .and. cExcCat == "2"
			nValorH := nVlHnCaso + (nVlHnCaso * nVlTemp/100)
			
		Case cRegra == "2" .and. nVlTemp != 0 .and. cExcCat == "1"
			nValorH := nValorH + nVlTemp
		Case cRegra == "2" .and. nVlTemp != 0 .and. cExcCat == "2"
			nValorH := nVlHnCaso + nVlTemp
			
		Case cRegra == "3" .and. nVlTemp != 0
			nValorH := nVlTemp
			
		Case cRegra == "4" .and. nVlTemp != 0
			nValorH := nVlTemp
	EndCase
	
	if Select(cQryNUU) > 0
		(cQryNUU)->( dbcloseArea() )
	EndIf
	
	if Select(cQryNUW) > 0
		(cQryNUW)->( dbcloseArea() )
	EndIf
	
	if Select(cQryNV0) > 0
		(cQryNV0)->( dbcloseArea() )
	EndIf
	
	aAdd(aRet,cMoeda)
	aAdd(aRet,nValorH)
	
	(cQryNVE)->(dbSkip())
	
EndDo
/*
IF len(aRet) == 0
cMoeda	:= POSICIONE('NUE',1,xFilial('NUE')+cCodTS  ,'NUE_CMOEDA')
nValorH	:= POSICIONE('NUE',1,xFilial('NUE')+cCodTS  ,'NUE_VALORH')

aAdd(aRet,cMoeda)
aAdd(aRet,nValorH)
EndIF
*/

IF len(aRet) > 0
	nRET := 1
ENDIF

(cQryNVE)->( dbcloseArea() )

RestArea(aArea)

///Return aRet
Return(nRET)

//-------------------------------------------------------------------
/*{Protheus.doc}  GetTabH()
Retorna a Tabela de Honorarios e a Descricao para o Caso informado
conforme o historico

@params	cCodCaso	Codigo do Caso
@params	dDataTS  	Data do Historico

@Return cRet 		Codigo+Descricao da Tabela de Honorarios

@author Daniel Magalhaes
@since 21/09/2012
@version 1.0
*/
//-------------------------------------------------------------------
Static Function GetTabH(cCodCaso, dDataTS)
Local cQrAlias:= GetNextAlias()
Local cQry    := ""
Local cRet    := ""
Local cAnoMes := Left(DtoS(dDataTS),6)

cQry := " select" + CRLF
cQry += "     NUU.NUU_CTABH," + CRLF
cQry += "     NRF.NRF_DESC" + CRLF
cQry += " from" + CRLF
cQry += "     " + RetSqlName("NVE") + " NVE (nolock)" + CRLF //--Caso
cQry += "     inner join " + RetSqlName("NUU") + " NUU (nolock)" + CRLF //--Historico do Caso
cQry += "         on( NUU.NUU_FILIAL     = '" + xFilial("NUU") + "'" + CRLF
cQry += "             and NUU.NUU_CCASO  = NVE.NVE_NUMCAS" + CRLF
cQry += "             and NUU.NUU_CCLIEN = NVE.NVE_CCLIEN" + CRLF
cQry += "             and NUU.NUU_CLOJA  = NVE.NVE_LCLIEN" + CRLF
cQry += "             and ( '" + cAnoMes + "' between NUU.NUU_AMINI and case when NUU.NUU_AMFIM = '' then '999999' else NUU.NUU_AMFIM end )" + CRLF
cQry += "             and NUU.D_E_L_E_T_ = ' ')" + CRLF
cQry += "     inner join " + RetSqlName("NRF") + " NRF (nolock)" + CRLF //--Historico do Caso
cQry += "         on( NRF.NRF_FILIAL     = '" + xFilial("NRF") + "'" + CRLF
cQry += "             and NRF.NRF_COD    = NUU.NUU_CTABH" + CRLF
cQry += "             and NRF.D_E_L_E_T_ = ' ')" + CRLF
cQry += " where" + CRLF
cQry += "     NVE.NVE_FILIAL     = '" + xFilial("NVE") + "'" + CRLF
cQry += "     and NVE.NVE_NUMCAS = '" + cCodCaso + "'" + CRLF
cQry += "     and NVE.NVE_SITUAC = '1'" + CRLF
cQry += "     and NVE.D_E_L_E_T_ = ' '" + CRLF

cQry := ChangeQuery(cQry, .F.)
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), cQrAlias, .T., .F. )

If !(cQrAlias)->(Eof())
	cRet := AllTrim((cQrAlias)->NUU_CTABH) + "-" + AllTrim((cQrAlias)->NRF_DESC)
EndIf

(cQrAlias)->(DbCloseArea())

Return cRet

//-------------------------------------------------------------------
/*{Protheus.doc}  GetCatg()
Retorna a Categoria e a Descricao para o Caso/Participante informado
conforme o historico

@params	cCodCaso	Codigo do Caso
@params	cCodPart  	Codigo do Participante
@params	dDataTS  	Data do Historico

@Return cRet 		Codigo+Descricao da Categoria

@author Daniel Magalhaes
@since 21/09/2012
@version 1.0
*/
//-------------------------------------------------------------------
Static Function GetCatg(cCodCaso, cCodPart, dDataTS)
Local cQrAlias:= GetNextAlias()
Local cQry    := ""
Local cRet    := ""
Local cQrPart := IIf( Empty(cCodPart), "NVE.NVE_CPART2", "'" + cCodPart + "'" )
Local cAnoMes := Left(DtoS(dDataTS),6)

cQry := " select" + CRLF
cQry += "     NUS.NUS_CCAT," + CRLF
cQry += "     NRN.NRN_DESC" + CRLF
cQry += " from" + CRLF
cQry += "     " + RetSqlName("NVE") + " NVE (nolock)" + CRLF //--Caso
cQry += "     inner join " + RetSqlName("NUS") + " NUS (nolock)" + CRLF //--Hist¢rico dos Participantes
cQry += "         on( NUS.NUS_FILIAL     = '" + xFilial("NUS") + "'" + CRLF
cQry += "             and NUS.NUS_CPART  = " + cQrPart + CRLF
cQry += "             and ( '" + cAnoMes + "' between NUS.NUS_AMINI and case when NUS.NUS_AMFIM = '' then '999999' else NUS.NUS_AMFIM end )" + CRLF
cQry += "             and NUS.D_E_L_E_T_ = ' ')" + CRLF
cQry += "     inner join " + RetSqlName("NRN") + " NRN (nolock)" + CRLF //--Categorias dos Participantes
cQry += "         on( NRN.NRN_FILIAL     = '" + xFilial("NRN") + "'" + CRLF
cQry += "             and NRN.NRN_COD    = NUS.NUS_CCAT" + CRLF
cQry += "             and NRN.D_E_L_E_T_ = ' ')" + CRLF
cQry += " where" + CRLF
cQry += "     NVE.NVE_FILIAL     = '" + xFilial("NVE") + "'" + CRLF
cQry += "     and NVE.NVE_NUMCAS = '" + cCodCaso + "'" + CRLF
cQry += "     and NVE.NVE_SITUAC = '1'" + CRLF
cQry += "     and NVE.D_E_L_E_T_ = ' '" + CRLF

cQry := ChangeQuery(cQry, .F.)
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), cQrAlias, .T., .F. )

If !(cQrAlias)->(Eof())
	cRet := AllTrim((cQrAlias)->NUS_CCAT) + "-" + AllTrim((cQrAlias)->NRN_DESC)
EndIf

(cQrAlias)->(DbCloseArea())

Return cRet


//-------------------------------------------------------------------
/*{Protheus.doc}  CriaCASO()
Cria variavel NEUCCASO


@author
@since 17/12/2013
@version 1.0
*/
//-------------------------------------------------------------------

User Function CriaCASO
Public NUECCASO__ := ""

return

