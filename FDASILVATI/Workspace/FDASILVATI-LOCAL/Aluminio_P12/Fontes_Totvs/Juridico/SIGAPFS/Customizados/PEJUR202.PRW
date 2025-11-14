#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMBROWSE.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'PARMTYPE.CH'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PEJUR202 ³ Autor ³ Alexandre B. Silva    ³ Data ³17/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pontos de Entrada da Revisao de Pre-Faturas                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA202()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPFS - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function JURA202()

Local aArea		:= GetArea()
Local aAreaRD0	:= RD0->(GetArea())
Local aAreaNUR	:= NUR->(GetArea())
Local xRet		:= .T.
Local lRet		:= .T.
Local lSeekNX0  := .T.
Local aParam	:= {}
Local oObj		:= ''
Local cIdPonto	:= ''
Local cIdModel	:= ''
Local DataIni   := NX0->NX0_DINITS

Local nQtdLinha := 0 //Para Grids
Local nLinha	:= 0 //Para Grids
Local oStrucNX1 := nil

If PARAMIXB != Nil
	
	
	aParam := aClone(PARAMIXB)
	oObj		:= aParam[1]
	cIdPonto	:= aParam[2]
	cIdModel	:= aParam[3]
	
	Do Case
		
		Case cIdPonto == "BUTTONBAR" //Barra de botoes
			
			//Verifica permissao do usuario atual, se tiver acesso total tem que usar a opcao do browse (nao mostra botoes)
			RD0->(DbOrderNickName('RD0_0D'))
			
			If RD0->(DbSeek(xFilial('RD0') + __cUserID))
				
				NUR->(DbSetOrder(1))
				NUR->(DbSeek(xFilial('NUR')+RD0->RD0_CODIGO))
				
				lRet := NUR->NUR__TOTRE == '1' //Acesso total a revisao
				
			EndIf
			
			If !lRet .And. oObj:nOperation != 1 //1=Visualizar
				
				xRet := { 	{ "Aprovar","BPMSREC",{ || U_AJR202MN(1) },"Aprova para Faturamento"},;
				{ "Ret.Apr.","BPMSREC",{ || U_AJR202MN(2) },"Retira aprovação para Faturamento" } }
				
			Else
				
				xRet := {}
				
			EndIf

			/************************* ============================================================ *******************************
			Incluido Campo Time Sheet na Regra de Campos ( Enchoice Bar ) na Operacao de Pre-Fatura - Karlla Honorio - 26/07/2012
			Retirado Campo Time Sheet na Regra de Campos ( Enchoice Bar ) na Operacao de Pre-Fatura - Karlla Honorio - 06/08/2012
			Motivo : O mesmo entrará para o padrao!
			************************** ============================================================ ******************************/
			
			aAdd(xRet,{ "Cons.Ap.","PARAMETROS_OCEAN",{ || U_AJR202CS() },"Consulta Aprovadores"})
			//Botao para alterar o Valor de Desconto Linear
			If oObj:nOperation == 4 //4=Alterar
				aAdd(xRet,{ "Desc.Lin.","SIMULACA",{ || U_J202ADLX() },"Alt.Desc.Linear"})
			EndIf

			aAdd(xRet,{ "Res.Qtde.","PARAMETROS_OCEAN",{ || U_J202RESQ() },"Resumo Quantidades"})
			
			//If oObj:nOperation == 4 //4=Alterar  
			//	aAdd(xRet,{ "Desc.Lin.","SIMULACA",{ || U_J202ADLX() },"Alt.Desc.Linear"})
			//EndIf
			
			If Type("NUECCASO__") == "U"                   	
				U_CriaCASo()
			EndIf
			
		Case cIdPonto == "FORMPOS" .And. cIdModel == "NX0MASTER"
		
			If !(FwFldGet("NX0_COD") == NX0->NX0_COD)
				NX0->(DbSetOrder(1))
				lSeekNX0 := NX0->(DbSeek( xFilial("NX0")+FwFldGet("NX0_COD") ))
			EndIf
		
			If FwFldGet("NX0__STRAD") $ "2,3,4" .And. lSeekNX0

				If (FwFldGet("NX0__STRAD") == "3" .And. NX0->NX0__STRAD <> "3") .Or. (FwFldGet("NX0__STRAD") == "4" .And. NX0->NX0__STRAD <> "4") //Alterando o status para 3 ou 4
					cErro := "Só é possível alteração para a situação 1=Não traduzir ou 2=Tradução pendente"
					lRet  := .F.
				EndIf

				If lRet
					If Empty( FwFldGet("NX0__CPTRD") )
						cErro := "Esta fatura está configurada para ser traduzida, informe o participante que efetuará a tradução."
						lRet  := .F.

//        JAX: Retirado o campo NX0__TPTRD, pois sempre será do tipo free translation
//					ElseIf Empty( FwFldGet("NX0__TPTRD") )
//						cErro := "Esta fatura está configurada para ser traduzida, informe o tipo de tradução."
//						lRet  := .F.

					ElseIf Empty( FwFldGet("NX0__PRTRD") )
						cErro := "Esta fatura está configurada para ser traduzida, informe a prioridade da tradução."
						lRet  := .F.

					ElseIf Empty( FwFldGet("NX0__DMTRD") )
						cErro := "Esta fatura está configurada para ser traduzida, informe a data máxima para tradução."
						lRet  := .F.
					EndIf
					
					If (FwFldGet("NX0__STRAD") == "2" .And. NX0->NX0__STRAD <> "2")
						oObj:SetValue( "NX0__DITRD", Date()   )
						oObj:SetValue( "NX0__HITRD", Time()   )
						oObj:SetValue( "NX0__DFTRD", CtoD("") )
						oObj:SetValue( "NX0__HFTRD", ""       )
					EndIf					
				EndIf

			EndIf
			
			If !lRet
				JurMsgErro(cErro)
				xRet := lRet
			EndIf   
			
		Case cIdPonto ==  'MODELVLDACTIVE'
			//Verifica se esta sendo traduzido ou bloqueia a tradução.
			If oObj:nOperation != 1 //1=Visualizar
			
				xRet := LockByName( 'TRADUCAO_PREFATURA' + NX0->NX0_COD , .T., .F. )
			
				If !xRet .And. NX0->NX0__STRAD <> '' 
				//Alterado para que também olhe se o campo NX0__STRAD está vazio, ou seja, para trazer a mensagem tem que esta em tradução 
					cErro := 'Esta Pré-fatura esta em tradução ou em revisão por outro usuário, não pode ser alterada no momento.'
					JurMsgErro(cErro)
				EndIf
				
				oStrucNX1 := oObj:GetModel('NX1DETAIL'):GetStruct()
				oStrucNX1:SetProperty( 'NX1_VDESCO' , MODEL_FIELD_NOUPD, .F. )
				oStrucNX1:SetProperty( 'NX1_VDESCO' , MODEL_FIELD_WHEN, {|| .T.} )
			 
			EndIf
		
			If xRet
			
				// Cria total de Casos
				//oObj:AddCalc( 'NUECALC', 'NX1DETAIL', 'NX1DETAIL', 'NX1_VTS', 'CASOC', 'COUNT',,,"Caso(s)" ) // " Time Sheet(s)"
				//oCalc1 := FWCalcStruct( oObj:GetModel( 'NUECALC') )
				
			
		
		
		
				//Grava o Tipo de Honorario no Contrato da Pre-fatura.
				If (NX8->(FieldPos("NX8_CTPHON")) > 0)
					u_AJNX8HON(@oObj)
				EndIf
				         
					
				
				
				//Verifica e Grava o Cliente A/C em pagadores NXG.
				If (NXG->(FieldPos("NXG_CLIAC")) > 0)
					u_AJNXGCLI(@oObj)
				EndIf                     
				
				
				
				//Verifica o Desconto Especial.
				If (NX0->(FieldPos("NX0_PDESCH")) > 0)
					u_AJDESESP(@oObj)  
				EndIf
			EndIf

		Case cIdPonto ==  'MODELCOMMITNTTS'
		
		
			//Desbloqueia a 

			If oObj:nOperation != 1 //1=Visualizar

				UnlockByName( 'TRADUCAO_PREFATURA' + NX0->NX0_COD , .T., .F. )
			
			EndIf
			
	   Case cIdPonto == 'FORMCANCEL'
	   
	   		UnlockByName( 'TRADUCAO_PREFATURA' + NX0->NX0_COD , .T., .F. )
			

	EndCase
	
EndIf


NUR->(RestArea(aAreaNUR))
RD0->(RestArea(aAreaRD0))
RestArea(aArea)


Return xRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AJR202MN ³ Autor ³ Alexandre B. Silva    ³ Data ³17/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de aprovacao/retirada de aprovacao de revisao       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA202()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPFS - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function AJR202MN(nTipo)

Local aArea 	:= GetArea()
Local aAreaAux	:= {}
Local aAreaRD0	:= RD0->(GetArea())
Local aAreaNUR	:= NUR->(GetArea())
Local lRet		:= .T.
Local cAlias	:= GetNextAlias()
Local cQuery	:= ''
Local nRecZB8	:= 0
Local aRevisor	:= {}
Local cRevisor	:= ''

RD0->(DbOrderNickName('RD0_0C'))
If (lRet := RD0->(DbSeek(xFilial('RD0') + __cUserID)) )
	
	aAreaAux := GetArea()
	
	//Verifica se e revisor de algum caso
	cQuery += "Select Count(*) TOTAL "
	cQuery += "  From " + RetSqlName('ZB4') + " ZB4 "
	cQuery += " Where ZB4_FILIAL = '" + xFilial('ZB4') + "' "
	cQuery += "   And ZB4_CODREV = '" + RD0->RD0_CODIGO + "' "
	cQuery += "   And ZB4_CODCAS In ( "
	cQuery += "                       Select NX1_CCASO "
	cQuery += "                         From " + RetSqlName('NX1') + " NX1 "
	cQuery += "                        Where NX1_FILIAL = '" + NX0->NX0_FILIAL + "' "
	cQuery += "                          And NX1_CPREFT = '" + NX0->NX0_COD + "' "
	cQuery += "                          And NX1.D_E_L_E_T_ = ' ' ) "
	cQuery += "   And ZB4.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf
	
	dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )
	
	TcSetField(cAlias,'TOTAL','N',12,0)
	
	If (cAlias)->TOTAL > 0
		cRevisor := RD0->RD0_CODIGO
	EndIf
	
	(cAlias)->(DbCloseArea())
	
	RestArea(aAreaAux)
	
	If Empty(cRevisor) //Nao e revisor
		
		//Verifica se e excecao de algum revisor
		aAreaAux := GetArea()
		
		cQuery := "Select ZB7_CODREV "
		cQuery += "  From " + RetSqlName('ZB7') + " ZB7 "
		cQuery += " Where ZB7_FILIAL = '" + xFilial('ZB7') + "' "
		cQuery += "   And ZB7_CODINT = '" + RD0->RD0_CODIGO + "' "
		cQuery += "   And Exists ("
		cQuery += "                Select 1 "
		cQuery += "                  From " + RetSqlName('ZB4') + " ZB4 "
		cQuery += "                 Where ZB4_FILIAL = '" + xFilial('ZB4') + "' "
		cQuery += "                   And ZB4_CODREV = ZB7_CODREV "
		cQuery += "                   And ZB4_CODCAS In ( "
		cQuery += "                                       Select NX1_CCASO "
		cQuery += "                                         From " + RetSqlName('NX1') + " NX1 "
		cQuery += "                                        Where NX1_FILIAL = '" + NX0->NX0_FILIAL + "' "
		cQuery += "                                          And NX1_CPREFT = '" + NX0->NX0_COD + "' "
		cQuery += "                                          And NX1.D_E_L_E_T_ = ' ' ) "
		cQuery += "                   And ZB4.D_E_L_E_T_ = ' ' ) "
		cQuery += "   And ZB7.D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery(cQuery)
		
		If Select(cAlias) > 0
			(cAlias)->(DbCloseArea())
		EndIf
		
		dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )
		
		(cAlias)->(DbEval( { || aAdd(aRevisor,(cAlias)->ZB7_CODREV) } ) )
		
		(cAlias)->(DbCloseArea())
		
		RestArea(aAreaAux)
		
		If Len(aRevisor) > 0
			
			If Len(aRevisor) > 1
				
				cRevisor := SelRev(aRevisor)
				
			Else
				
				cRevisor := aRevisor[1]
				
			EndIf
			
		EndIf
		
	EndIf
	
	If !Empty(cRevisor)
		
		//Verifica se ja existe registro de liberacao
		aAreaAux := GetArea()
		
		cQuery := "Select R_E_C_N_O_ NUMREC "
		cQuery += "  From " + RetSqlName('ZB8') + " ZB8 "
		cQuery += " Where ZB8_FILIAL = '" + NX0->NX0_FILIAL + "' "
		cQuery += "   And ZB8_CPREFT = '" + NX0->NX0_COD + "' "
		cQuery += "   And ZB8_CODREV = '" + cRevisor + "' "
		cQuery += "   And D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery(cQuery)
		
		If Select(cAlias) > 0
			(cAlias)->(DbCloseArea())
		EndIf
		
		dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )
		
		TcSetField(cAlias,'NUMREC','N',12,0)
		
		nRecZB8 := If(!(cAlias)->(Eof()),(cAlias)->NUMREC,0)
		
		(cAlias)->(DbCloseArea())
		
		RestArea(aAreaAux)
		
		If nTipo == 1 .And. nRecZB8 > 0 //Aprovar
			
			lRet := .F.
			JurMsgErro('Já existe aprovação para esta pré-fatura efetuada para o revisor ' + cRevisor + '.')
			
		ElseIf nTipo == 2 .And. nRecZB8 == 0 //Retirar Aprovacao
			
			lRet := .F.
			JurMsgErro('Não existe aprovação para esta pré-fatura efetuada para o revisor ' + cRevisor + '.')
			
		EndIf
		
	Else //!Empty(cRevisor)
		
		lRet := .F.
		JurMsgErro('Não existe cadastro de revisor ou exceção para este usuário em nenhum caso da pré-fatura.')
		
	EndIf
	
Else
	
	JurMsgErro('Usuário não possui amarração com o cadastro de participantes')
	
EndIf

If lRet .And. MsgYesNo("Deseja realmente " + ;
	IIf(nTipo==1,"liberar a ","retirar a aprovação da ") + ;
	"pré-fatura para faturamento?")
	
	Jr202Lib(nTipo,cRevisor,RD0->RD0_CODIGO,nRecZB8)
	
	
	
EndIf //lRet

NUR->(RestArea(aAreaNUR))
RD0->(RestArea(aAreaRD0))
RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SelRev   ³ Autor ³ Alexandre B. Silva    ³ Data ³28/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Seleciona revisor entre uma lista de possiveis             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA202()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPFS - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SelRev(aRevisor)

Local cRet		:= ''
Local aBrowse	:= {}
Local oBrowse
Local oDlg
Local oMainPanel
Local oBtnPanel1
Local oBtn1
Local oBtn2
Local aArea		:= GetArea()
Local aAreaRD0	:= RD0->(GetArea())

RD0->(DbSetOrder(1))

aEval(aRevisor, { | _cRev | RD0->(DbSeek(xFilial('RD0')+_cRev)), aAdd(aBrowse,{_cRev,RD0->RD0_SIGLA, RD0->RD0_NOME} ) } )

DEFINE MSDIALOG oDlg FROM 00,00 TO 390,515 TITLE "Selecione um Revisor" PIXEL

oDlg:SetMinimumSize(515,390)

@00,00 MSPANEL oMainPanel SIZE 250,39

oMainPanel:Align := CONTROL_ALIGN_ALLCLIENT

@00,00 MSPANEL oBtnPanel1 SIZE 250,15

oBtnPanel1:Align := CONTROL_ALIGN_BOTTOM

@00,00 LISTBOX oBrowse FIELDS HEADER "Código","Sigla", "Nome Revisor" PIXEL OF oMainPanel SIZE 200,200

oBrowse:SetArray(aBrowse)

oBrowse:bLine := {|| {aBrowse[oBrowse:nAt][1],aBrowse[oBrowse:nAt][2],aBrowse[oBrowse:nAt][3]}}

oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

oBrowse:bLDblClick := {|| cRet := aBrowse[oBrowse:nAt][1],oDlg:End()}

If oBrowse:nAt == 0
	oBrowse:nAt := 1
EndIf

DEFINE SBUTTON oBtn1 FROM 02,02 TYPE 1 ENABLE OF oBtnPanel1 ONSTOP "Ok - <Ctrl-O>" ;                //"Ok - <Ctrl-O>"
ACTION (cRet := aBrowse[oBrowse:nAt][1],oDlg:End())

oBtn1:lAutDisable := .F.

DEFINE SBUTTON oBtn2 FROM 02,32 TYPE 2 ENABLE OF oBtnPanel1 ONSTOP "Cancelar - <Ctrl-X>" ;     //"Cancelar - <Ctrl-X>"
ACTION oDlg:End()

ACTIVATE MSDIALOG oDlg CENTER ON INIT (SetKey(15,oBtn1:bAction),SetKey(24,oBtn2:bAction),;
oDlg:bSet15 := oBtn1:bAction,oDlg:bSet24 := oBtn2:bAction)


RD0->(RestArea(aAreaRD0))
RestArea(aArea)

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Jr202Lib ³ Autor ³ Alexandre B. Silva    ³ Data ³28/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de aprovacao/retirada de aprovacao de revisao       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA202()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPFS - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Jr202Lib(nTipo,cRevisor,cCodPart,nRecZB8)

Local aArea	:= GetArea()
Local aAreaRD0 := RD0->(GetArea())

If nTipo == 1
	
	RD0->(DbSetOrder(1))
	
	Begin Transaction
	
	ZB8->(RecLock('ZB8',.T.))
	
	ZB8->ZB8_FILIAL := NX0->NX0_FILIAL
	ZB8->ZB8_CPREFT := NX0->NX0_COD
	ZB8->ZB8_CODREV := cRevisor
	RD0->(DbSeek(xFilial('RD0')+cRevisor))
	ZB8->ZB8_NOMREV := RD0->RD0_NOME
	ZB8->ZB8_DATLIB := dDataBase
	ZB8->ZB8_HORLIB := Time()
	ZB8->ZB8_CODAPR := cCodPart
	RD0->(DbSeek(xFilial('RD0')+cCodPart))
	ZB8->ZB8_NOMAPR := RD0->RD0_NOME
	
	
	ZB8->(MsUnlock())
	
	End Transaction
	
	AtuNX0(nTipo) //Aqui tem que ser fora da transacao para que o registro entre na apuracao de liberacao
	
Else
	
	Begin Transaction
	
	ZB8->(DbGoTo(nRecZB8))
	ZB8->(RecLock('ZB8',.F.))
	ZB8->(DbDelete())
	ZB8->(MsUnlock())
	
	AtuNX0(nTipo)
	
	End Transaction
	
EndIf

RD0->(RestArea(aAreaRD0))
RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AtuNX0   ³ Autor ³ Alexandre B. Silva    ³ Data ³28/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de aprovacao/retirada de aprovacao de revisao       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA202()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPFS - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AtuNX0(nTipo)

Local aArea		:= GetArea()
Local aAreaZB8	:= ZB8->(GetArea())
Local lTodos	:= .T.
Local cQuery	:= ''
Local cAlias	:= GetNextAlias()

If nTipo == 1 //Liberacao
	
	//Query para retornar todos os revisores dos casos da pre-fatura
	cQuery := "Select Distinct ZB4_CODREV "
	cQuery += "  From " + RetSqlName('ZB4') + " ZB4 "
	cQuery += " Where ZB4_FILIAL = '" + xFilial('ZB4') + "' "
	cQuery += "   And ZB4_CODCAS In ( "
	cQuery += "                       Select NX1_CCASO "
	cQuery += "                         From " + RetSqlName('NX1') + " NX1 "
	cQuery += "                        Where NX1_FILIAL = '" + NX0->NX0_FILIAL + "' "
	cQuery += "                          And NX1_CPREFT = '" + NX0->NX0_COD + "' "
	cQuery += "                          And NX1.D_E_L_E_T_ = ' ' ) "
	cQuery += "   And ZB4.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf
	
	dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )
	
	ZB8->(DbOrderNickName('ZB8_CODREV'))
	
	While !(cAlias)->(Eof())
		
		//Se apenas um revisor não estiver com revisao registrada, nao libera pre-fatura
		If !(lTodos := ZB8->(DbSeek(NX0->NX0_FILIAL+NX0->NX0_COD+(cAlias)->ZB4_CODREV)) )
			
			Exit
			
		EndIf
		
		(cAlias)->(DbSkip())
		
	EndDo
	
	(cAlias)->(DbCloseArea())
	
Else //Retirar liberacao, atualiza direto como nao liberada
	
	lTodos := .F.
	
EndIf

//Atualiza situacao e tipo de emissao da pre-fatura
NX0->(RecLock('NX0',.F.))

NX0->NX0_TPEMI := If(lTodos,'1','3')
NX0->NX0_SITUAC := If(lTodos,'4','1')

NX0->(MsUnlock())

ZB8->(RestArea(aAreaZB8))
RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AJR202CS ³ Autor ³ Alexandre B. Silva    ³ Data ³17/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para consulta de aprovacao de revisao               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA202()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPFS - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function AJR202CS

Local oDlg
Local oGetZB8
Local aColsZB8	:= {}
Local aHeadZB8	:= {}

Local cTitulo	:= "Aprovações já realizadas"

Local cSeek		:= ''
Local bWhile	:= ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Implementacao da FillGetDados para uso com Walk Thru          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSeek  := NX0->NX0_FILIAL + NX0->NX0_COD
bWhile := "ZB8->ZB8_FILIAL+ZB8->ZB8_CPREFT"

ZB8->(DbSetOrder(1))

FillGetDados(2,"ZB8",1,cSeek,{ || &bWhile },{|| .T.},,,,,,.F.,aHeadZB8, aColsZB8,,,,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abertura dos Objetos                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0, 0 TO 500, 800 of oMainWnd PIXEL

oGetZB8 := MsNewGetDados():New(1,1,1,316,0,,,,,,9999,,,,oDlg,aHeadZB8,aColsZB8)

AlignObject( oDlg, {oGetZB8:oBrowse},1, ,{100} )

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg, { || oDlg:End() }, { || oDlg:End() } )

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ABMTXMOE ³ Autor ³ Alexandre B. Silva    ³ Data ³10/10/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para retornar a taxa da moeda                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA202()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPFS - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ABMTXMOE(cMoeda,dDtPesq)

Local nRet := 0.00
Local nMoeda	:= Val(cMoeda)
Local aArea 		:= GetArea()
Local cQuery		:= ''
Local cCpoMoeda	:= 'M2_MOEDA' + AllTrim(Str(nMoeda))
Local cAlias		:= GetNextAlias()
Local aTamCpo		:= TamSX3(cCpoMoeda)

DEFAULT dDtPesq := dDataBase

cQuery := "Select Top 1 " + cCpoMoeda + " VALOR "
cQuery += "  From " + RetSqlName('SM2') + " SM2 "
cQuery += " Where " + cCpoMoeda + " > 0 "
cQuery += "   And M2_DATA <= '" + dtos(dDtPesq) + "' "
cQuery += "   And D_E_L_E_T_ = ' ' "
cQuery += " Order by M2_DATA Desc "

If Select(cAlias) > 0
	(cAlias)->(DbCloseArea())
EndIf

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )

TcSetField(cAlias,'VALOR','N',aTamCpo[1],aTamCpo[2])

If !(cAlias)->(Eof())
	
	nRet := (cAlias)->VALOR
	
EndIf

(cAlias)->(DbCloseArea())

RestArea(aArea)


Return nRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValDtPreNota ³ Autor ³ Karlla Honorio     ³ Data ³22/08/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Validacao dos campos de data para Time Sheet   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA202()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPFS - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
// CRIADO FUNCOES SEPARADAS PARA VALIDACAO DOS CAMPOS PARA MELHOR MANUNTENCAO
User Function ValDtTS(cTipo)
//cTipo = 1=DataIni / 2=DataFin
Local cQuery  := ""
Local dDtIni  := FWFLDGET("NX0_DINITS")
Local dDtFim  := FWFLDGET("NX0_DFIMTS")
Local dData   := IIF(cTipo == '1', dDtIni, dDtFim)
Local cAlias  := GetNextAlias()
Local cMsgErr := ""
Local lRet    := .T.
//Local nCount  := 0

cQuery := " select" + CRLF
cQuery += "    " + IIf(cTipo == "1", "min(NUE_DATATS)", "max(NUE_DATATS)") + " as NUE_DATATS" + CRLF
cQuery += " from" + CRLF
cQuery += "    " + RetSqlName('NUE') + " NUE" + CRLF
cQuery += " where" + CRLF
cQuery += "    NUE_FILIAL = '" + xFilial('NUE') + "'" + CRLF
cQuery += "    and NUE_CPREFT =  '" + FwFldGet('NX0_COD') + "'" + CRLF
cQuery += "    and D_E_L_E_T_ =  ' '" + CRLF

cQuery := ChangeQuery(cQuery)  //**** Tira os espaços da string fazendo a ficar menor ***

If Select(cAlias) < 0
	(cAlias)->(DBCloseArea())
EndIf

DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.T.,.T.)

TcSetField(cAlias, "NUE_DATATS", "D", 8, 0)

If dDtFim < dDtIni .And. !Empty(dDtIni) .And. !Empty(dDtFim)
	cMsgErr := "A data final deve ser maior ou igual a data inicial."
	lRet := .F.
Else
	If !Empty((cAlias)->NUE_DATATS)
		If cTipo =='1'
			If dData > (cAlias)->NUE_DATATS
				cMsgErr := "A data de início não pode ser MAIOR que a data do primeiro lançamento vinculado a esta pré-fatura. (" + DtoC((cAlias)->NUE_DATATS) + ")"
				lRet := .F.
			EndIf

		Else
			If dData < (cAlias)->NUE_DATATS
				cMsgErr := "A data final não pode ser MENOR que a data do último lançamento vinculado a esta pré-fatura. (" + DtoC((cAlias)->NUE_DATATS) + ")"
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

(cAlias)->(DBCloseArea())

If !lRet
	JurMsgError(cMsgErr)
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValDtPreNtDs ³ Autor ³ Karlla Honorio     ³ Data ³24/08/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Validacao dos campos de data para Despesa      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA202()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPFS - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

// CRIADO FUNCOES SEPARADAS PARA VALIDACAO DOS CAMPOS PARA MELHOR MANUNTENCAO
User Function ValDtDP(cTipo)
Local cQuery  := ""
Local dDtIni  := FWFLDGET("NX0_DINIDP")
Local dDtFim  := FWFLDGET("NX0_DFIMDP")
Local dData   := IIF(cTipo == '1', dDtIni, dDtFim)
Local cAlias  := GetNextAlias()
Local cMsgErr := ""
Local lRet    := .T.
//Local nCount  := 0

cQuery := " select" + CRLF
cQuery += "    " + IIf(cTipo == "1", "min(NVY_DATA)", "max(NVY_DATA)") + " as NVY_DATA" + CRLF
cQuery += " from" + CRLF
cQuery += "    " + RetSqlName('NVY') + " NVY" + CRLF
cQuery += " where" + CRLF
cQuery += "    NVY_FILIAL = '" + xFilial('NVY') + "'" + CRLF
cQuery += "    and NVY_CPREFT =  '" + FwFldGet('NX0_COD') + "'" + CRLF
cQuery += "    and D_E_L_E_T_ =  ' '" + CRLF

cQuery := ChangeQuery(cQuery)  //**** Tira os espaços da string fazendo a ficar menor ***

If Select(cAlias) < 0
	(cAlias)->(DBCloseArea())
EndIf

DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.T.,.T.)

TcSetField(cAlias, "NVY_DATA", "D", 8, 0)

If dDtFim < dDtIni .And. !Empty(dDtIni) .And. !Empty(dDtFim)
	cMsgErr := "A data final deve ser maior ou igual a data inicial."
	lRet := .F.
Else
	If !Empty((cAlias)->NVY_DATA)
		If cTipo =='1'
			If dData > (cAlias)->NVY_DATA
				cMsgErr := "A data de início não pode ser MAIOR que a data do primeiro lançamento vinculado a esta pré-fatura. (" + DtoC((cAlias)->NVY_DATA) + ")"
				lRet := .F.
			EndIf
		Else
			If dData < (cAlias)->NVY_DATA
				cMsgErr := "A data final não pode ser MENOR que a data do último lançamento vinculado a esta pré-fatura. (" + DtoC((cAlias)->NVY_DATA) + ")"
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

(cAlias)->(DBCloseArea())

If !lRet
	JurMsgError(cMsgErr)
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValDtPreNtTb ³ Autor ³ Karlla Honorio     ³ Data ³24/08/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Validacao dos campos de data para Tabelado     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA202()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPFS - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
// CRIADO FUNCOES SEPARADAS PARA VALIDACAO DOS CAMPOS PARA MELHOR MANUNTENCAO
User Function ValDtTB(cTipo)
Local cQuery  := ""
Local dDtIni  := FWFLDGET("NX0_DINITB")
Local dDtFim  := FWFLDGET("NX0_DFIMTB")
Local dData   := IIF(cTipo == '1', dDtIni, dDtFim)
Local cAlias  := GetNextAlias()
Local cMsgErr := ""
Local lRet    := .T.
//Local dDato   := IIF(FWFLDGET("NV4_CCLIEN") == ' ',FWFLDGET("NX0_DINITB"), FWFLDGET("NX0_DFIMTB"))
//Local cValid  := IIF(FWFLDGET("NV4_CCLIEN") == ' ',FWFLDGET("NV4_CGRUPO"),FWFLDGET("NV4_DGRUPO"))

cQuery := " select" + CRLF
cQuery += "    " + IIf(cTipo == "1", "min(NV4_DTLANC)", "max(NV4_DTLANC)") + " as NV4_DTLANC" + CRLF
cQuery += " from" + CRLF
cQuery += "    " + RetSqlName('NV4') + " NV4" + CRLF
cQuery += " where" + CRLF
cQuery += "    NV4_FILIAL = '" + xFilial('NV4') + "'" + CRLF
cQuery += "    and NV4_CPREFT =  '" + FwFldGet('NX0_COD') + "'" + CRLF
//cQuery += "    and NV4_CCASO =  '" + FwFldGet('NV4_CCASO') + "'" + CRLF
//cQuery += "    and NV4_COD =  '" + FwFldGet('NV4_COD') + "'" + CRLF
cQuery += "    and D_E_L_E_T_ =  ' '" + CRLF

cQuery := ChangeQuery(cQuery)  //**** Tira os espaços da string fazendo a ficar menor ***

If Select(cAlias) < 0
	(cAlias)->(DBCloseArea())
EndIf

DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.T.,.T.)

TcSetField(cAlias, "NV4_DTLANC", "D", 8, 0)

If dDtFim < dDtIni .And. !Empty(dDtIni) .And. !Empty(dDtFim)
	cMsgErr := "A data final deve ser maior ou igual a data inicial."
	lRet := .F.
Else
	If !Empty((cAlias)->NV4_DTLANC)
		If cTipo =='1'
			If dData > (cAlias)->NV4_DTLANC
				cMsgErr := "A data de início não pode ser MAIOR que a data do primeiro lançamento vinculado a esta pré-fatura. (" + DtoC((cAlias)->NV4_DTLANC) + ")"
				lRet := .F.
			EndIf
		Else
			If dData < (cAlias)->NV4_DTLANC
				cMsgErr := "A data final não pode ser MENOR que a data do último lançamento vinculado a esta pré-fatura. (" + DtoC((cAlias)->NV4_DTLANC) + ")"
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

(cAlias)->(DBCloseArea())

If !lRet
	JurMsgError(cMsgErr)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J202ADLX
OperaÃ§Ã£o da PrÃ©-Fatura - Altera Valor do Desconto Linear no NX0 e NX1

@author Andre Lago
@since 18/07/13
@version 1.0
/*/
//-------------------------------------------------------------------
User Function J202ADLX()
Local aArea      := GetArea()
Local nLinhaNX1  := 0
Local oModel     := FWModelActive()
Local oModelNX0  := oModel:GetModel( 'NX0MASTER' )
Local oModelNX1  := oModel:GetModel( 'NX1DETAIL' )
Local oModelNX8  := oModel:GetModel( 'NX8DETAIL' )
Local lRet       := .T.
Local nI         := 0
Local nJ         := 0
Local nCt        := 0
Local lAchou     := .F.
Local aCalculo	:= {}
Local nDesconto	:= 0
Local oDesconto
Local oDlg2
Local nOpc			:= 0
Local nOldDesc	:= FwFldGet( 'NX0_DESCON' )
Local aDescTS		:= {}
Local nAux			:= 0
Local oStrNX0Model := oModel:GetModel( 'NX0MASTER' ):GetStruct()
Local oStrNX1Model := oModel:GetModel( 'NX1DETAIL' ):GetStruct()
Local nValTotTS, nPercTS, nValDescLin, nPercDescLin  

Begin Sequence

   oStrNX0Model:SetProperty( 'NX0_DESCON' , MODEL_FIELD_WHEN, {|| .T.} )
   oStrNX1Model:SetProperty( 'NX1_VDESCO' , MODEL_FIELD_WHEN, {|| .T.} )
   oStrNX1Model:SetProperty( 'NX1_PDESCH' , MODEL_FIELD_WHEN, {|| .T.} )

   Define MsDialog oDlg2 Title 'Novo Valor Desconto Linear' From 0, 0 To 80, 200 Pixel

      @ 005, 010 MsGet oDesconto Var nDesconto Size 050,008 COLOR CLR_BLACK Valid u_vldvlr(@nDesconto,oModelNX0:GetValue( 'NX0_VTS' )) Picture "@E 999,999,999.99" PIXEL 
      @ 022, 010 Button 'Confirmar' 	Size 037, 012 Pixel Of oDlg2  Action { ||nOpc:=1,oDlg2:End()}
      @ 022, 050 Button 'Sair' 		Size 037, 012 Pixel Of oDlg2  Action oDlg2:End()

   Activate MsDialog oDlg2 Centered
 
   If nOpc == 0
      Break
   EndIf

   If nDesconto < 0  
      JurMsgErro("O valor de desconto não pode ser negativo.")
      Break
   EndIf 

   If nDesconto <> nOldDesc
      
      If nDesconto == 0
         // Zera todos os valores de desconto linear.
         For nI := 1 To  oModelNX1:GetQtdLine()
             oModelNX1:GoLine( nI )
             oModelNX1:SetValue( 'NX1_VDESCO', 0) // Valor do Desconto Linear 
             oModelNX1:SetValue( 'NX1_PDESCH', 0) // Percentual do Desconto Linear
             lRet := JA202VDESC("NX1_PDESCH")   
         Next
         oModelNX1:GoLine( 1 )
         
         Break
      EndIf

      aDescTS   := {}
      nValTotTS := 0
      For nI := 1 To  oModelNX1:GetQtdLine()
          oModelNX1:GoLine( nI )
          Aadd(aDescTS,{oModelNX1:GetValue( 'NX1_VTS' ),; // Valor Linear do Time Sheet
                                                      0,; // Valor Linear do Desconto
                                                      0,; // Percentual do Desconto Linear
                                                      0}) // Percentual Val.Linear TS X Soma dos Val. TS
          nValTotTS +=  oModelNX1:GetValue( 'NX1_VTS' )
      Next

      For nI := 1 To Len(aDescTS)
          nPercTS := aDescTS[nI,1] / nValTotTS        // Percentual Val.Linear TS X Soma dos Val. TS 
          nValDescLin := nPercTS * nDesconto  //aDescTS[nI,1]      // Valor Linear do Desconto
          nPercDescLin := nValDescLin / aDescTS[nI,1] // Percentual do Desconto Linear
          *
          aDescTS[nI,2] := nValDescLin                // Valor do Desconto Linear 
          aDescTS[nI,3] := nPercDescLin * 100         // Percentual do Desconto Linear
          aDescTS[nI,4] := nPercTS                    // Percentual Val.Linear TS X Soma dos Val. TS
      Next

      // Zera todos os valores de desconto.
      For nI := 1 To  oModelNX1:GetQtdLine()
          oModelNX1:GoLine( nI )
          oModelNX1:SetValue( 'NX1_VDESCO', 0) // Valor do Desconto Linear 
          oModelNX1:SetValue( 'NX1_PDESCH', 0) // Percentual do Desconto Linear
          lRet := JA202VDESC("NX1_PDESCH")   
      Next

      // Grava todos os valores de desconto calculados, já com os devidos rateios.
      For nI := 1 To  oModelNX1:GetQtdLine()
          oModelNX1:GoLine( nI )
          oModelNX1:SetValue( 'NX1_VDESCO', aDescTS[nI,2]) // Valor do Desconto Linear 
          oModelNX1:SetValue( 'NX1_PDESCH', aDescTS[nI,3]) // Percentual do Desconto Linear
          lRet := JA202VDESC("NX1_PDESCH")   
      Next
      oModelNX1:GoLine( 1 )
    
   EndIf

End Sequence

RestArea( aArea )

Return Nil


//------------------------------------------------//
User Function VldVlr(nDesconto, nValor)

Local lRet := .F.

If nDesconto <= nValor
	lRet := .T.
Else
	MsgInfo("Valor maior que o permitido","Atenção")
	nDesconto:=0
EndIf

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} AJNX8HON
OperaÃ§Ã£o da PrÃ©-Fatura - Completa Tipo honorario se nao existir

@author Andre Lago
@since 18/07/13
@version 1.0
/*/
//-------------------------------------------------------------------

User Function AJNX8HON(oObj)
Local aArea      		:= GetArea()
Local aAreaNX8   		:= NX8->(GetArea())
Local aAreaNT0   		:= NT0->(GetArea())

NX8->(dbSetOrder(1))  //NX8_FILIAL+NX8_CPREFT+NX8_CCONTR
NX8->(DbSeek( xFilial("NX8") +  NX0->NX0_COD )   )
While !NX8->(eof()) .and. ( NX8->(NX8_FILIAL + NX8_CPREFT) == xFilial("NX8") + NX0->NX0_COD )
				
	If Empty(NX8->NX8_CTPHON)
		NT0->(dbSetOrder(1))  //NT0_FILIAL+NT0_COD
		If NT0->(DbSeek( xFilial("NT0") +  NX8->NX8_CCONTR )   )
			RecLock("NX8",.F.)
				NX8->NX8_CTPHON := NT0->NT0_CTPHON
			NX8->(MsUnlock())
		EndIf
	EndIf
	NX8->(DbSkip())
	
EndDo			


RestArea( aAreaNX8 )
RestArea( aAreaNT0 )
RestArea( aArea )

Return                                              





//-------------------------------------------------------------------
/*/{Protheus.doc} AJNXGCLI
OperaÃ§Ã£o da PrÃ©-Fatura - Verifica e completa o Cliente A/C

@author Andre Lago
@since 14/08/13
@version 1.0
/*/
//-------------------------------------------------------------------

User Function AJNXGCLI(oObj)
Local aArea      		:= GetArea()
Local aAreaNXG   		:= NXG->(GetArea())
Local aAreaNXP   		:= NXP->(GetArea())

NXG->(dbSetOrder(2))  //NX8_FILIAL+NX8_CPREFT+NX8_CCONTR
NXG->(DbSeek( xFilial("NXG") +  NX0->NX0_COD )   )
While !NXG->(eof()) .and. ( NXG->(NXG_FILIAL + NXG_CPREFT) == xFilial("NXG") + NX0->NX0_COD )
				
	If Empty(NXG->NXG_CLIAC)
		If Empty(NX0->NX0_CJCONT)
			NXP->(dbSetOrder(2))  //NXP_FILIAL+NXP_CCONTR+NXP_CLIPG+NXP_LOJAPG
			If NXP->(DbSeek( xFilial("NXP") +  NX0->NX0_CCONTR + NXG->NXG_CLIPG + NXG->NXG_LOJAPG )   )
				If !Empty(NXP->NXP_CLIAC)
					RecLock("NXG",.F.)
						NXG->NXG_CLIAC 	:= NXP->NXP_CLIAC
						NXG->NXG_LOJAAC 	:= NXP->NXP_LOJAAC
					NXG->(MsUnlock())
				EndIf
			EndIf
		Else
			NXP->(dbSetOrder(1))  //NXP_FILIAL+NXP_CJCONT+NXP_CLIPG+NXP_LOJAPG                                                                                                                      
			If NXP->(DbSeek( xFilial("NXP") +  NX0->NX0_CJCONT + NXG->NXG_CLIPG + NXG->NXG_LOJAPG )   )
				If !Empty(NXP->NXP_CLIAC)
					RecLock("NXG",.F.)
						NXG->NXG_CLIAC 	:= NXP->NXP_CLIAC
						NXG->NXG_LOJAAC 	:= NXP->NXP_LOJAAC
					NXG->(MsUnlock())
				EndIf
			EndIf		
		EndIf
	EndIf
	NXG->(DbSkip())
	
EndDo			


RestArea( aAreaNXG )
RestArea( aAreaNXP )
RestArea( aArea )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AJDESESP
OperaÃ§Ã£o da PrÃ©-Fatura - Ajusta Valor do Desconto Especial no NX0,NX1 e NX8

@author Andre Lago
@since 24/09/13
@version 1.0
/*/
//-------------------------------------------------------------------
User Function AJDESESP(oObj)

Local aArea      		:= GetArea()
Local aAreaNX0   		:= NX0->(GetArea())
Local aAreaNX1   		:= NX1->(GetArea())
Local aAreaNX8   		:= NX8->(GetArea())
Local aAreaNT0   		:= NT0->(GetArea())
Local nDescTot			:= 0
Local nDescCon			:= 0
Local nDesc				:= 0      

If NX0->NX0_PDESCH == 0 .and. NX0->NX0_DEATUA <> 'S'

	NX8->(dbSetOrder(1))  //NX8_FILIAL+NX8_CPREFT+NX8_CCONTR
	NX8->(DbSeek( xFilial("NX8") +  NX0->NX0_COD )   )
	While !NX8->(eof()) .and. ( NX8->(NX8_FILIAL + NX8_CPREFT) == xFilial("NX8") + NX0->NX0_COD )
			
		NT0->(dbSetOrder(1))  //NT0_FILIAL+NT0_COD
		If NT0->(DbSeek( xFilial("NT0") +  NX8->NX8_CCONTR )   )
			If NT0->NT0_DESESP > 0
				NX1->(dbSetorder(1)) //			NX1_FILIAL+NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO
				NX1->(DbSeek( xFilial("NX1") +  NX8->(NX8_CPREFT + NX8_CCLIEN + NX8_CLOJA + NX8_CCONTR )))
				While !NX1->(eof()) .and. xFilial("NX1") + NX8->(NX8_CPREFT + NX8_CCLIEN + NX8_CLOJA + NX8_CCONTR ) == NX1->(NX1_FILIAL + NX1_CPREFT + NX1_CCLIEN + NX1_CLOJA + NX1_CCONTR)
				   nDesc := NoRound(NX1->NX1_VTS * (NT0->NT0_DESESP /100),2)
					RecLock("NX1",.F.)
						NX1->NX1_VLDESC := nDesc
						NX1->NX1_PCDESC := NT0->NT0_DESESP
					NX1->(MsUnlock())
					nDescTot += nDesc
					nDescCon += nDesc
									   
					NX1->(DbSkip())
				EndDo

				RecLock("NX8",.F.)
					NX8->NX8_VLDESC := nDescCon
					NX8->NX8_VDESCT := (NX8->NX8_VLDESC + NX8->NX8_VDESCO)
				NX8->(MsUnlock())
				nDescCon := 0		
			EndIf	
		EndIf
		NX8->(DbSkip())
	
	EndDo			

	If nDescTot > 0
		RecLock("NX0",.F.)                  
			NX0->NX0_TPDESC 	:= '2'
			NX0->NX0_DESCH 	:= nDescTot
			NX0->NX0_PDESCH	:= NoRound((nDescTot/NX0->NX0_VLFATH)*100,8)
			NX0->NX0_VDESCT 	:= NX0->NX0_DESCON + NX0->NX0_DESCH 
			NX0->NX0_DEATUA   := 'S'
		NX0->(MsUnlock())	              
	EndIf

EndIf
	
RestArea( aAreaNX0 )
RestArea( aAreaNX1 )
RestArea( aAreaNX8 )
RestArea( aAreaNT0 )
RestArea( aArea )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J202RESQ
OperaÃ§Ã£o da PrÃ©-Fatura - Resumo de Quantidades

@author Andre Lago
@since 27/09/13
@version 1.0
/*/
//-------------------------------------------------------------------
User Function J202RESQ()

Local aArea 		:= GetArea()

Local oModel		:= FWModelActive()
Local oModelNX0	:= oModel:GetModel( 'NX0MASTER' )
Local oModelNX1	:= oModel:GetModel( 'NX1DETAIL' )
Local oModelNX2	:= oModel:GetModel( 'NX2DETAIL' )
Local oModelNX8	:= oModel:GetModel( 'NX8DETAIL' )
Local oModelCalc	:= oModel:GetModel( 'NUECALC' )

Local nContratos	:= oModelNX8:GetQtdLine()
Local nCasos		:= oModelNX1:GetQtdLine()
Local nCasosTot	:= 0
Local nTIMESC		:= oModelCalc:GetValue( 'TIMESC' )
Local nTIMESCTot	:= 0
Local nDESPC		:= oModelCalc:GetValue( 'DESPC' )
Local nDESPCTot	:= 0
Local nTABEC		:= oModelCalc:GetValue( 'TABEC' )
Local nTABECTot	:= 0
Local nHrsLanc		:= 0 //oModelnx2:GetValue( 'NX2_HFLANC' )
Local nHrsLancT	:= 0
Local nHrsRev		:= 0 //oModelnx2:GetValue( 'NX2_TEMPOR' )
Local nHrsRevT		:= 0
Local nVLHonor		:= oModelNX0:GetValue( 'NX0_VLFATH' )
Local nVTS			:= oModelNX0:GetValue( 'NX0_VTS' )
Local nDesp			:= oModelNX0:GetValue( 'NX0_VLFATD' )
Local nTabelados	:= oModelNX0:GetValue( 'NX0_VLFATH' ) - oModelNX0:GetValue( 'NX0_VTS' )

Local lRet			:= .T.
Local nI				:= 0
Local nJ				:= 0
Local nK				:= 0
Local oDlg2

// Soma horas posicionado
For nK := 1 To  oModelNX2:GetQtdLine()
	
	oModelNX2:GoLine( nK )
	nHrsLanc		+= oModelnx2:GetValue( 'NX2_HFLANC' )
	nHrsRev		+= oModelnx2:GetValue( 'NX2_TEMPOR' )
				
Next 

//Soma quantidade totais
For nI := 1 To  oModelNX8:GetQtdLine()

	oModelNX8:GoLine( nI )
	nCasosTot		+= oModelNX1:GetQtdLine()

	For nJ := 1 To  oModelNX1:GetQtdLine()

		oModelNX1:GoLine( nJ )

		nTIMESCTot		+= oModelCalc:GetValue( 'TIMESC' )
		nDESPCTot		+= oModelCalc:GetValue( 'DESPC' )
		nTABECTot		+= oModelCalc:GetValue( 'TABEC' )
		
		For nK := 1 To  oModelNX2:GetQtdLine()
	
			oModelNX2:GoLine( nK )
			nHrsLancT	+= oModelnx2:GetValue( 'NX2_HFLANC' )
			nHrsRevT		+= oModelnx2:GetValue( 'NX2_TEMPOR' )

		Next
		
	Next
	
Next				
			
Define MsDialog oDlg Title 'Quantidades da Pré-fatura' From 0, 0 To 400,400 Pixel

@ 005,080 Say "Posicionado" Size 060,008 PIXEL OF oDlg
@ 005,140 Say "Total Pré-fatura" Size 060,008 PIXEL OF oDlg

@ 017,005 Say "Contratos" Size 080,008 PIXEL OF oDlg
@ 017,080 MsGet oGet1 Var nContratos Picture '@E 999,999,999.99' When .F.  Size 060,009 PIXEL OF oDlg 

@ 029,005 Say "Caso(s)" Size 080,008 PIXEL OF oDlg
@ 029,080 MsGet oGet2 Var nCasos 	Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 
@ 029,140 MsGet oGet3 Var nCasosTot Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 

@ 041,005 Say "Time Sheet(s)" Size 080,008 PIXEL OF oDlg
@ 041,080 MsGet oGet4 Var nTIMESC 	Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 
@ 041,140 MsGet oGet5 Var nTIMESCTot Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 

@ 053,005 Say "Despesa(s)" Size 080,008 PIXEL OF oDlg
@ 053,080 MsGet oGet6 Var nDESPC 	Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 
@ 053,140 MsGet oGet7 Var nDESPCTot Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 

@ 065,005 Say "Lanc.Tabelados(s)" Size 080,008 PIXEL OF oDlg
@ 065,080 MsGet oGet8 Var nTABEC 	Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 
@ 065,140 MsGet oGet9 Var nTABECTot Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 

@ 077,080 Say "Profissionais" Size 080,008 PIXEL OF oDlg
@ 089,005 Say "Horas Lançadas" Size 080,008 PIXEL OF oDlg
@ 089,080 MsGet oGet10 Var nHrsLanc 	Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 
@ 089,140 MsGet oGet11 Var nHrsLancT Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 

@ 101,005 Say "Horas Revisadas" Size 080,008 PIXEL OF oDlg
@ 101,080 MsGet oGet12 Var nHrsRev 	Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 
@ 101,140 MsGet oGet13 Var nHrsRevT Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 

@ 113,080 Say "Valores" Size 080,008 PIXEL OF oDlg
@ 125,005 Say "Pré-Fatura" Size 080,008 PIXEL OF oDlg
@ 125,080 MsGet oGet14 Var nVLHonor 	Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 

@ 137,005 Say "Time Sheet" Size 080,008 PIXEL OF oDlg
@ 137,080 MsGet oGet15 Var nVTS 	Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 

@ 149,005 Say "Despesas" Size 080,008 PIXEL OF oDlg
@ 149,080 MsGet oGet16 Var nDesp	Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 

@ 161,005 Say "Lanc.Tabelados" Size 080,008 PIXEL OF oDlg
@ 161,080 MsGet oGet17 Var nTabelados Picture '@E 999,999,999.99' When .F. Size 060,009 PIXEL OF oDlg 

@ 185,080 Button 'Sair' 		Size 057, 012 Pixel Of oDlg  Action oDlg:End()

Activate MsDialog oDlg Centered
 
RestArea( aArea )

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} J202VlCpo
Permitir a validação customizada de campos.
@param  cCampo Campo que disparou a validação.
@return .T./.F. Verdadeiro / Falso

@author Julio de Paula Paz
@since 10/03/2015
@version 1.0
/*/
//-------------------------------------------------------------------
User Function J202VlCpo(cCampo)
Local lRet := .T.
Local oModel    := FWModelActive()
Local oModelNX1 := oModel:GetModel( 'NX1DETAIL' )
Local nValDesc, nPercDesc, nValTS

Begin Sequence
   Do Case
      Case cCampo == "NX1_VDESCO"
           nValDesc := oModelNX1:GetValue('NX1_VDESCO')
           nValTS   := oModelNX1:GetValue('NX1_VTS')
           If nValDesc < 0
              JurMsgErro("O valor do desconto linear não pode ser negativo.")
              lRet := .F.
              Break
           ElseIf nValDesc == 0
              oModelNX1:SetValue('NX1_PDESCH', 0)
              Break
           ElseIf nValDesc > nValTS     
              JurMsgErro("O valor do desconto linear não pode ser superior ao valor linear do Time Sheet.")
              lRet := .F.
              Break
           EndIf
           If nValTS == 0
              JurMsgErro("O valor linear do Time Sheet está zerado. Não é possível aplicar o valor de desconto linear.")
              lRet := .F.
              Break
           EndIf
           
           nPercDesc := nValDesc / nValTS * 100
           oModelNX1:SetValue('NX1_PDESCH', nPercDesc)
           
           lRet := JA202VDESC("NX1_PDESCH")
           
   EndCase

End Sequence

Return lRet