#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH" 
#INCLUDE "CARGAMKT.CH"
#INCLUDE "FWADAPTEREAI.CH"   
#DEFINE PULALINHA CHR(13)+CHR(10)     

//-------------------------------------------------------------------
/*/{Protheus.doc} CARGAMKT
Converte cadastros em mensagem única (XML) para serem importados no MarketPlace
@author Raphael Augusto Ferreira  
@since 20/06/2013
/*/
//-------------------------------------------------------------------
Main Function CARGAMKT()
Local lGravouLog := .F.
Local nTela		 := 0
Local nTamEmp	 := 0
Local nTamUni	 := 0
Local nTamFil	 := 0
Local oOk        := LoadBitmap( GetResources(), "LBOK" )
Local oNOk       := LoadBitmap( GetResources(), "LBNO" )
Local oList		 := NIL
Local oList2	 := NIL
Local cAux		 := ""

Private __cInterNet:= Nil
Private aEmpresas  := {}
Private aMessage  := {}

Private cTitulo    := STR0001//"Carga Market Place"
Private cAcao      := STR0002//"Carga de registos Market Place"
Private cArqEmp    := 'SIGAMAT.EMP'
Private cApresenta := ''
Private cItemAju   := STR0003//"Andamento da carga de cada tabela:"
Private cTerAceite := ''
Private cLogUpdate := ''

Private lConcordo  := .F.

Private nAtuTotal  := 0
Private nAtuParci  := 0

Private oTitulo
Private oAcao

Private oEmpAtu
Private oSelEmp

Private oMemo1
Private oMemo2
Private oMemo4

Private oDlgUpd

Private oPanel1
Private oPanel2
Private oPanel3
Private oPanel4
Private oPanel5
Private oPanel6

Private oMtTotal
Private oMtParci
Private oItemAju

Private oAtuTotal

Private oAtuParc1
Private oAtuParc2
Private oAtuParc3

Private oApresenta

Private oTerAceite
Private oChkAceite

Private oBtnAvanca
Private oBtnCancelar
Private oBtnMark

cApresenta := STR0004 +PULALINHA//"Este programa tem por objetivo gerar a carga de dados no MarketPlace."

cTerAceite := "Antes de iniciar a carga, leia integralmente o termo a seguir. Somente depois de aceitá-lo a carga poderá ser iniciada." +PULALINHA
//cTerAceite += PULALINHA
cTerAceite += Replicate("-",65) +PULALINHA
cTerAceite += PULALINHA
cTerAceite += STR0005 +PULALINHA//"Este programa tem por objetivo gera a cadta de dados do MarketPlace a partir dos cadastros já existentes."
cTerAceite += PULALINHA
cTerAceite += STR0006 +PULALINHA//"Os registros da base serão convertidos para o formato XML utilizando a estrutura e padrão de mensagem única sem sofrer nenhuma alteração."
cTerAceite += PULALINHA   
cTerAceite += STR0059 +PULALINHA//"Os arquivos no formato XML serão salvo na pasta 'CargaMkt' dentro da 'rootpath'."
cTerAceite += PULALINHA   
cTerAceite += STR0007 +PULALINHA//"Eventuais falhas durante o processamento da carga serão registradas em um arquivo de log para visualização ao término desta rotina."
cTerAceite += PULALINHA
cTerAceite += STR0008 +PULALINHA//"IMPORTANTE:"
cTerAceite += PULALINHA
cTerAceite += STR0009 +PULALINHA//"Os cadastros contemplados neste programa de carga são:"
cTerAceite += PULALINHA
cTerAceite += STR0010 +PULALINHA //"- Unidades de Medida"
cTerAceite += STR0011 +PULALINHA //"- Produto" 
cTerAceite += STR0012 +PULALINHA //"- Fornecedor"
cTerAceite += STR0013 +PULALINHA //"- Moeda contábil"
cTerAceite += STR0014 +PULALINHA //"- Condição de pagamento"
cTerAceite += STR0015 +PULALINHA //"- Compradores"
cTerAceite += STR0016 +PULALINHA //"- Centro de custo"
cTerAceite += STR0017 +PULALINHA //"- Produto x Fornecedor"


 // - [1]FLAG [2] DESCRICAO [3] ADAPTER [4] VERSÃO [5] NAME SERVICE [6] NOME DA PASTA [7] PREFIXO DO XML  [9] NOME DO ADAPTER
aAdd ( aMessage , {.F. , STR0010 , "QIEA030" , "1.000" , "UNITOFMEASURE" , "unitofmeasure" , "unitofmeasure_" ,"QIEI030"} ) //"- Unidades de Medida"
aAdd ( aMessage , {.F. , STR0011 , "MATA010" , "1.000" , "ITEM" , "item" , "item_" , "MATI010"} ) //"- Produto" 
aAdd ( aMessage , {.F. , STR0012 , "MATA020" , "2.000" , "CUSTOMERVENDOR" , "customervendor" , "customervendor_" , "MATI020" } ) //"- Fornecedor"
aAdd ( aMessage , {.F. , STR0013 , "CTBA140" , "1.000" , "CURRENCY" , "currency" , "currency_" , "CTBI140"} ) //"- Moeda contábil"
aAdd ( aMessage , {.F. , STR0014 , "MATA360" , "2.000" , "PAYMENTCONDITION" , "PaymentCondition" , "paymentcondition _" , "MATI360"} ) //"- Condição de pagamento"
aAdd ( aMessage , {.F. , STR0015 , "MATA087" , "4.001" , "USER" , "user" ,"user_" , "MATI087"} ) //"- Compradores"
aAdd ( aMessage , {.F. , STR0016 , "CTBA030" , "2.000" , "COSTCENTER", "costcenter" , "costcenter_" ,"CTBI030" } ) //"- Centro de custo"
aAdd ( aMessage , {.F. , STR0017 , "MATA060" , "2.000" , "PRODUCTSUPPLIERRELATIONSHIP" , "productsupplierrelationship" , "itemfor_" ,"MATI060" } ) //"- Produto x Fornecedor"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de Empresas de forma compartilhada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !OpenSM0(.T.)
	Final(STR0018)//"SIGAMAT.EMP com problemas!"
EndIf     
SM0->(dbGotop())
While !SM0->(EOF())
	If !SM0->(Deleted())
		cAux    := If(Empty(SM0->M0_LEIAUTE),"FF",SM0->M0_LEIAUTE)
		nTamEmp := 0
		nTamUni := 0
		nTamFil := 0
		While !Empty(cAux)
			If Substr(cAux,1,1) == "E"
				nTamEmp++
			ElseIf Substr(cAux,1,1) == "U"
				nTamUni++
			ElseIf Substr(cAux,1,1) == "F"
				nTamFil++
			EndIf
			cAux := Substr(cAux,2)
		End
		aAdd(aEmpresas, {.F.,SM0->M0_CODIGO,Substr(SM0->M0_CODFIL,1,nTamEmp),Substr(SM0->M0_CODFIL,1+nTamEmp,nTamUni),Substr(SM0->M0_CODFIL,1+nTamEmp+nTamUni,nTamFil),SM0->M0_FILIAL})
	EndIf
	SM0->(dbSkip())
End

//-- Abertura de tela
DEFINE DIALOG oDlgUpd TITLE STR0019 FROM 0, 0 TO 22, 75 SIZE 550, 350 PIXEL//"SIACOM - Carga MarketPlace"

@ 000,000 BITMAP oBmp RESNAME 'Login' OF oDlgUpd SIZE 095, oDlgUpd:nBottom NOBORDER WHEN .F. PIXEL
@ 005,070 SAY oTitulo VAR cTitulo OF oDlgUpd PIXEL FONT (TFont():New('Arial',0,-13,.T.,.T.))
@ 015,070 SAY oAcao VAR cAcao OF oDlgUpd PIXEL
@ 155,140 BUTTON oBtnCancelar PROMPT STR0020 SIZE 60,14 ACTION If(oBtnCancelar:cCaption == STR0020,oDlgUpd:End(),GravaLog(.T.,cLogUpdate,@lGravouLog)) OF oDlgUpd PIXEL//"Cancelar"
@ 155,210 BUTTON oBtnAvanca   PROMPT STR0021  SIZE 60,14 ACTION If(oBtnAvanca:cCaption  ==STR0022,(GravaLog(.F.,cLogUpdate,lGravouLog),oDlgUpd:End()),SelePanel(@nTela)) OF oDlgUpd PIXEL//"Avançar"//'&Finalizar'
oDlgUpd:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )


//-- INTRODUÇÃO
oPanel1 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oApresenta VAR STR0023 OF oPanel1 FONT (TFont():New('Arial',0,-13,.T.,.T.)) PIXEL//"Bem-Vindo!"
@ 015,005 GET oMemo1     VAR cApresenta  OF oPanel1 MEMO PIXEL SIZE 180,100 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo1:lReadOnly := .T.

//-- TERMO DE ACEITE
oPanel2 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oTerAceite VAR STR0024 OF oPanel2 FONT (TFont():New('Arial',0,-13,.T.,.T.)) PIXEL//"Atenção:"
@ 015,005 GET oMemo2     VAR cTerAceite  OF oPanel2 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
@ 107,107 CheckBox oChkAceite VAR lConcordo PROMPT STR0025 SIZE 80,10 Of oPanel2 PIXEL//"Sim, li e aceito o termo acima."
oMemo2:lReadOnly   := .T.
oChkAceite:bChange := {|| Concordo(lConcordo)}

//-- SELEÇÃO DE FILIAIS
oPanel3 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
oList := TWBrowse():New( 05, 05, 190, 110,,{"",STR0029,STR0027,STR0030,STR0028,STR0026},,oPanel3,,,,,,,,,,,,.F.,,.T.,,.F.,,,)//"Descrição"//"Empresa"//"Filial"//"Grupo"//"Unidade"
oList:SetArray(aEmpresas)
oList:bLine := {|| {If(aEmpresas[oList:nAT,1],oOk,oNOK),aEmpresas[oList:nAt,2],aEmpresas[oList:nAT,3],aEmpresas[oList:nAT,4],aEmpresas[oList:nAT,5],aEmpresas[oList:nAT,6]}}
oList:bLDblClick := {|| aEmpresas[oList:nAt,1] := !aEmpresas[oList:nAt,1]}
oTButMarDe := TButton():New(00,00, ,oList,{|| MarcaTodos(oList)},8,10,,,.F.,.T.,.F.,,.F.,,,.F.)


//-- SELEÇÃO DE MENSAGENS
oPanel6 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
oList2 := TWBrowse():New( 05, 05, 190, 110,,{"",STR0061},,oPanel6,,,,,,,,,,,,.F.,,.T.,,.F.,,,)//"Descrição"//"Empresa"//"Filial"//"Grupo"//"Unidade"
oList2:SetArray(aMessage)
oList2:bLine := {|| {If(aMessage[oList2:nAT,1],oOk,oNOK),aMessage[oList2:nAt,2]}}
oList2:bLDblClick := {|| aMessage[oList2:nAt,1] := !aMessage[oList2:nAt,1]}
oTButMar := TButton():New(00,00, ,oList2,{|| MarcaTodos(oList2)},8,10,,,.F.,.T.,.F.,,.F.,,,.F.)                            
							
//-- Execucao do ajuste
oPanel4 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 010,000 SAY oSay       VAR STR0031 OF oPanel4 PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))//"Atualizações Realizadas:"
@ 050,000 SAY oItemAju   VAR cItemAju OF oPanel4 PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))
@ 037,000 SAY oAtuTotal  VAR Space(40) OF oPanel4 PIXEL
@ 077,000 SAY oAtuParc1  VAR Space(40) OF oPanel4 PIXEL
@ 087,000 SAY oAtuParc2  VAR Space(40) OF oPanel4 PIXEL
@ 097,000 SAY oAtuParc3  VAR Space(40) OF oPanel4 PIXEL
@ 020,000 METER oMtTotal VAR nAtuTotal TOTAL 1000 SIZE 190, 15 OF oPanel4 UPDATE PIXEL
@ 060,000 METER oMtParci VAR nAtuParci TOTAL 1000 SIZE 190, 15 OF oPanel4 UPDATE PIXEL

//-- Tela Final
oPanel5 := TPanel():New( 028, 072, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
@ 002,005 SAY oLogUpdate VAR STR0031 OF oPanel5 FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL//"Atualizações Realizadas:"
@ 015,005 GET oMemo4     VAR cLogUpdate  OF oPanel5 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
oMemo4:lReadOnly   := .T.

ACTIVATE DIALOG oDlgUpd CENTER ON INIT SelePanel(@nTela)

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} SelePanel
Controla a atualizacao das interfaces visuais 
@author Raphael Augusto Ferreira  
@since 20/06/2013
/*/
//-------------------------------------------------------------------


Static Function SelePanel(nTela)
Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza variaveis da janela principal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTitulo:nLeft           := 120; oTitulo:Refresh()
oAcao:nLeft             := 120; oAcao:Refresh()
oBmp:lVisibleControl    := .T.
oPanel1:lVisibleControl := .F.
oPanel2:lVisibleControl := .F.
oPanel3:lVisibleControl := .F.
oPanel4:lVisibleControl := .F.
oPanel5:lVisibleControl := .F.
oPanel6:lVisibleControl := .F.

Do Case
	Case nTela == 0 //-- Apresentacao
		oPanel1:lVisibleControl := .T.
	Case nTela == 1 //-- Termo de aceite
		oPanel2:lVisibleControl := .T.
		oBtnAvanca:lActive      := .F.
	Case nTela == 2 //-- Selecao da empresa
		oPanel3:lVisibleControl := .T.
		cAcao                   := STR0032; oAcao:Refresh()//"Selecione as filiais para carga"
	Case nTela == 3 //-- Seleção de serviços
	   If (aScan(aEmpresas,{|x| x[1]}) > 0)			
			oPanel6:lVisibleControl := .T.
			cAcao                   := STR0033; oAcao:Refresh()//"Execução da carga"
		Else
			lRet := .F.
			oPanel3:lVisibleControl := .T.
			Alert(STR0036)//"Selecione as filiais a serem processadas"
		EndIf
	Case nTela == 4 // Geração da Carga Inicial
		If (aScan(aMessage,{|x| x[1]}) > 0)
			cAcao                   := STR0033; oAcao:Refresh()//"Execução da carga"
			oPanel4:lVisibleControl := .T.
			oBtnCancelar:lActive    := .F. //-- A partir deste ponto nao pode mais ser cancelado
			oBtnAvanca:lActive      := .F.
			CargaMktEA()
			cItemAju                := STR0046 ; oItemAju:Refresh()//"Andamento da carga de cada tabela:"
			oAtuTotal:cCaption      := STR0034; oAtuTotal:Refresh()//"Carga finalizada!"
			oAtuParc1:cCaption      := STR0035; oAtuParc1:Refresh()//"Carga das tabelas finalizada!"
			oAtuParc2:cCaption      := ''; oAtuParc2:Refresh()
			oAtuParc3:cCaption      := ''; oAtuParc3:Refresh()
			oBtnAvanca:lActive      := .T.
		Else
			lRet := .F.
			oPanel6:lVisibleControl := .T.
			Alert(STR0047) //"Selecione as filiais a serem processadas"
		EndIf			
	Case nTela == 5
		cAcao                   := STR0037; oAcao:Refresh()//"Carga finalizada!"
		oPanel5:lVisibleControl := .T.
		oBtnCancelar:cCaption   := STR0038//"&Salvar Log"
		oBtnCancelar:lActive    := .T.
		oBtnAvanca:cCaption     := STR0039//"&Finalizar"
EndCase

If lRet
	nTela ++
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} EAIMKT
Gera os XML que serão utilizados para fazer a carga de dados no Market Place
@author Raphael Augusto Ferreira
@since 20/06/2013
@version 1.0 
/*/
//-------------------------------------------------------------------

Static Function CargaMktEA()
Local nX         := 0
Local nEmp       := 0
Local nIniEmp	 := 0
Local aErros     := {}
Local cRoteiro   := ""
Local cErro		 := ""
Local cGrupo 	 := ""
Local cCodFil    := ""
Local cCodEmp	 := ""
Local aRetorno     := {}
Local cDir       := "\cargamkt"
Local cDirGrupo  := ""  
Local cDirService:= ""
Local cFile      := ""
Local cExt       := ".xml"
Local nHandle    := 0
Local cXmlMenUni := ""

Private dDate	    := NIL //-- Usada na A640IntSFC
Private cModulo     := 'COM'
Private lMsFinalAut := .F.
Private oMemoLog	:= NIL
PRIVATE INCLUI      := .T.


nAtuTotal       := 0
oMtTotal:nTotal := 0

aEval(aEmpresas,{|x| If(x[1],oMtTotal:nTotal++,NIL)})

cLogUpdate += STR0041 +DtoC(Date()) +STR0040 +SubStr(Time(), 1, 5) +PULALINHA//", as "//">> Carga iniciada em "
cLogUpdate += PULALINHA
cLogUpdate += STR0042  +PULALINHA//"LOG da carga SFC"
cLogUpdate += '======================'+PULALINHA

//-- METER
nAtuParci := 0
oMtParci:nTotal  := 8 

//-- CRIA DIRETÓRIO DA CARGA DE DADOS
If !File(cDir)
	MakeDir(cDir)
EndIf

For nEmp := 1 to Len(aEmpresas)
	//-- Verifica se a filial deve ser atualizada
	If aEmpresas[nEmp,1]
		
		cCodFil := aEmpresas[nEmp,3]+aEmpresas[nEmp,4]+aEmpresas[nEmp,5]
		
		oAtuParc3:cCaption := STR0043 +AllTrim(cCodFil +' - ' +aEmpresas[nEmp,6])//"Executando carga para a filial: "
		MsgRun(STR0045 +AllTrim(cCodFil +' - ' +aEmpresas[nEmp,6]) +'...',STR0044,{|| CursorWait(), AbreEmpre(aEmpresas[nEmp,2], cCodFil, cModulo) ,CursorArrow()})//"Aguarde"//"Iniciando ambiente para a filial "		
		
        //--CRIA DIRETÓRIO PARA CADA GRUPO DE EMPRESA
		cDirGrupo := cDir+"\"+ AllTrim(aEmpresas[nEmp][2])
  		If !File(cDirGrupo)
			If MakeDir(cDirGrupo) <>0
				cLogUpdate += PULALINHA
				cLogUpdate += "Não foi possível criar o diretório. Erro: " + cValToChar( FError() )
				cLogUpdate += PULALINHA
			EndIf
		EndIf
		

		//CRIA DIRETÓRIO PARA CADA EMPRESA
		cDirGrupo := cDirGrupo+"\"+AllTrim(cCodFil)
		If !File(cDirGrupo)
			If MakeDir(cDirGrupo) <> 0
				cLogUpdate += PULALINHA
				cLogUpdate += "Não foi possível criar o diretório. Erro: " + cValToChar( FError() )
				cLogUpdate += PULALINHA
			EndIf
		EndIf
		
		For nX := 1 To Len(aMessage)
					
			If nX == 1 .And. aMessage[nX][1] //"- Unidades de Medida" 
				//CRIA DIRETÓRIO EXCLUSIVO PARA CADA SERVIÇO
				cDirService := cDirGrupo+"\"+aMessage[nX][5]
				If !File(cDirService)
					If MakeDir(cDirService) <> 0
						cLogUpdate += PULALINHA
						cLogUpdate += "Não foi possível criar o diretório. Erro: " + cValToChar( FError() )
						cLogUpdate += PULALINHA							
					EndIf
				EndIf
				SAH->(dbSetOrder(1))
				SAH->(dbSeek(xFilial("SAH")))    				
				If FindFunction(aMessage[nX][8])
					While !SAH->(EOF()) .And. SAH->AH_FILIAL == xFilial("SAH")
						aRetorno := &( "STATICCALL(" + aMessage[nX][3] + ", IntegDef, NIL, '" + TRANS_SEND + "', '" + EAI_MESSAGE_BUSINESS + "')" )					
						If aRetorno[1]
							oFWEAI:= FWEAI():New()
							oFWEAI:SetFuncCode( aMessage[nX][5] )
							oFWEAI:SetFuncDescription( aMessage[nX][5] ) 
							oFWEAI:SetDocType( PROC_SYNC ) //< PROC_SYNC = Sincrono, PROC_ASYNC = Assincrono > ) // olhar a configuração do ADAPTER
							oFWEAI:AddLayout( "CARGAWBC", aMessage[nX][4], "", aRetorno[2] )
							oFWEAI:SetTypeMessage( EAI_MESSAGE_BUSINESS ) // olhar a configuração do ADAPTER para ver se é Mensagem ÚNICA ou MVC
							oFWEAI:SetSendChannel( EAI_CHANNEL_EAI )//< EAI_CHANNEL_ESB = ESB, EAI_CHANNEL_EAI = EAI > ) // olhar a configuração do ADAPTER para ver se é Mensagem ÚNICA ou MVC
							oFWEAI:Activate()											
							//--GRAVA XML NA PASTA              
							cFile := "\"+aMessage[nX][7]+AllTrim(SAH->AH_FILIAL)+"_"+AllTrim(SAH->AH_UNIMED)+cExt
							cXmlMenUni := oFWEAI:BuildBusiness() 
							If ValType( cXmlMenUni ) == "C"
								If (nHandle := MSFCREATE(cDirService+"\"+cFile))<> -1
									fWrite(nHandle , cXmlMenUni )  
									fClose(nHandle)	//Libera arquivo
								Else	
									cLogUpdate += PULALINHA
									cLogUpdate += STR0060 + AllTrim(cDirService) + "\" + AllTrim(cFile)
									cLogUpdate += PULALINHA
								EndIf										
							Else
								cLogUpdate += PULALINHA 
								cLogUpdate += "EndodeUTF8 - Caracter não permitido dentro da codificação CP1252, registro: " + Alltrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA)
								cLogUpdate += PULALINHA
							EndIf
						Else
								cLogUpdate += PULALINHA
								cLogUpdate += CargaLog( nX , AMessage , aRetorno)
								cLogUpdate += PULALINHA							
						EndIf
						SAH->(dbSkip())
					EndDo
				Else
					cLogUpdate += PULALINHA
					cLogUpdate += STR0057 + aMessage[nX][8] + STR0058
					cLogUpdate += PULALINHA	
				EndIf
				oMtParci:Set(++nAtuParci); SysRefresh()	
			EndIf
			
			If  nX == 2 .And. aMessage[nX][1] //"- Produto" 
				//CRIA DIRETÓRIO EXCLUSIVO PARA CADA SERVIÇO
				cDirService := cDirGrupo+"\"+aMessage[nX][5]
				If !File(cDirService)
					If MakeDir(cDirService) <> 0
						cLogUpdate += PULALINHA
						cLogUpdate += "Não foi possível criar o diretório. Erro: " + cValToChar( FError() )
						cLogUpdate += PULALINHA							
					EndIf
				EndIf
				SB1->(dbSetOrder(1))
				SB1->(dbSeek(xFilial("SB1")))   
				If FindFunction(aMessage[nX][8])				
					While !SB1->(EOF()) .And. SB1->B1_FILIAL == xFilial("SB1")
						aRetorno := &( "STATICCALL(" + aMessage[nX][3] + ", IntegDef, NIL, '" + TRANS_SEND + "', '" + EAI_MESSAGE_BUSINESS + "')" )					
						If aRetorno[1]
							oFWEAI:= FWEAI():New()
							oFWEAI:SetFuncCode( aMessage[nX][5] )
							oFWEAI:SetFuncDescription( aMessage[nX][5] ) 
							oFWEAI:SetDocType( PROC_SYNC )
							oFWEAI:AddLayout( "CARGAWBC", aMessage[nX][4], "", aRetorno[2] )
							oFWEAI:SetTypeMessage( EAI_MESSAGE_BUSINESS ) 
							oFWEAI:SetSendChannel( EAI_CHANNEL_EAI )
							oFWEAI:Activate()											
							//--GRAVA XML NA PASTA              
							cFile := "\"+aMessage[nX][7]+AllTrim(SB1->B1_FILIAL) + "_" + AllTrim(SB1->B1_COD)+cExt
							cXmlMenUni := oFWEAI:BuildBusiness() 
							If ValType( cXmlMenUni ) == "C"
								If (nHandle := MSFCREATE(cDirService+"\"+cFile))<> -1
									fWrite(nHandle , cXmlMenUni )  
									fClose(nHandle)	//Libera arquivo
								Else	
									cLogUpdate += PULALINHA
									cLogUpdate += STR0060 + AllTrim(cDirService) + "\" + AllTrim(cFile)
									cLogUpdate += PULALINHA
								EndIf										
							Else
								cLogUpdate += PULALINHA 
								cLogUpdate += "EndodeUTF8 - Caracter não permitido dentro da codificação CP1252, registro: " + Alltrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA)
								cLogUpdate += PULALINHA
							EndIf
						Else
							cLogUpdate += PULALINHA
							cLogUpdate += CargaLog( nX , AMessage , aRetorno)
							cLogUpdate += PULALINHA							
						EndIf
						SB1->(dbSkip())
					EndDo
				Else
					cLogUpdate += PULALINHA
					cLogUpdate += STR0057 + aMessage[nX][8] + STR0058
					cLogUpdate += PULALINHA	
				EndIf						
				oMtParci:Set(++nAtuParci); SysRefresh()	
			EndIf

			If nX == 3 .And. aMessage[nX][1] //"- Fornecedor"
				cDirService := cDirGrupo+"\"+aMessage[nX][5]
				If !File(cDirService)
					If MakeDir(cDirService) <> 0
						cLogUpdate += PULALINHA
						cLogUpdate += "Não foi possível criar o diretório. Erro: " + cValToChar( FError() )
						cLogUpdate += PULALINHA							
					EndIf
				EndIf			
				SA2->(dbSetOrder(1))
				SA2->(dbSeek(xFilial("SA2")))
				If FindFunction(aMessage[nX][8])	
					While !SA2->(EOF()) .And. SA2->A2_FILIAL == xFilial("SA2")
						If !Empty(AllTrim(SA2->A2_CGC)) .And. !Empty(SA2->A2_CONTATO) .And. !Empty(SA2->A2_EMAIL) 
							RegToMemory("SA2")
							aRetorno := &( "STATICCALL(" + aMessage[nX][3] + ", IntegDef, NIL, '" + TRANS_SEND + "', '" + EAI_MESSAGE_BUSINESS + "')" )					
							If aRetorno[1]
								oFWEAI:= FWEAI():New()
								oFWEAI:SetFuncCode( aMessage[nX][5] )
								oFWEAI:SetFuncDescription( aMessage[nX][5] ) 
								oFWEAI:SetDocType( PROC_SYNC )
								oFWEAI:AddLayout( "CARGAWBC", aMessage[nX][4], "", aRetorno[2] )
								oFWEAI:SetTypeMessage( EAI_MESSAGE_BUSINESS ) 
								oFWEAI:SetSendChannel( EAI_CHANNEL_EAI )
								oFWEAI:Activate()											
								//--GRAVA XML NA PASTA              
								cFile := "\"+aMessage[nX][7]+Alltrim(SA2->A2_FILIAL)+"_"+Alltrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA)+cExt
								cXmlMenUni := oFWEAI:BuildBusiness() 
								If ValType( cXmlMenUni ) == "C"
									If (nHandle := MSFCREATE(cDirService+"\"+cFile))<> -1
										fWrite(nHandle , cXmlMenUni )  
										fClose(nHandle)	//Libera arquivo
									Else	
										cLogUpdate += PULALINHA
										cLogUpdate += STR0060 + AllTrim(cDirService) + "\" + AllTrim(cFile)
										cLogUpdate += PULALINHA
									EndIf										
								Else
									cLogUpdate += PULALINHA 
									cLogUpdate += "EndodeUTF8 - Caracter não permitido dentro da codificação CP1252, registro: " + Alltrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA)
									cLogUpdate += PULALINHA
								EndIf
							Else
									cLogUpdate += PULALINHA
									cLogUpdate += CargaLog( nX , AMessage , aRetorno)
									cLogUpdate += PULALINHA							
							EndIf
						Else
							If Empty(AllTrim(SA2->A2_CGC)) .And. SA2->A2_TIPO <> "X"  
								cLogUpdate += PULALINHA
								cLogUpdate += "Preencha o campo CNPJ (A2_CGC) do cadastro de fornecedor: " + Alltrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA) 						
							EndIf
							If SA2->A2_TIPO <> "X" .And. Empty(SA2->A2_CONTATO)
								cLogUpdate += PULALINHA
								cLogUpdate += "Preencha o campo contato (A2_CONTATO) do cadastro de fornecedor: " + Alltrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA) 						
							EndIf 
							If SA2->A2_TIPO <> "X" .And. Empty(SA2->A2_EMAIL)
								cLogUpdate += PULALINHA
								cLogUpdate += "Preencha o campo Email (A2_EMAIL) do cadastro de fornecedor: " + Alltrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA) 						
							EndIf                  					
						EndIf
						SA2->(dbSkip())
					EndDo
				Else
					cLogUpdate += PULALINHA
					cLogUpdate += STR0057 + aMessage[nX][8] + STR0058
					cLogUpdate += PULALINHA	
				EndIf					
				oMtParci:Set(++nAtuParci); SysRefresh()	
			EndIf			
			
			If nX == 4 .And. aMessage[nX][1] //"- Moeda contábil"
				cDirService := cDirGrupo+"\"+aMessage[nX][5]
				If !File(cDirService)
					If MakeDir(cDirService) <> 0
						cLogUpdate += PULALINHA
						cLogUpdate += "Não foi possível criar o diretório. Erro: " + cValToChar( FError() )
						cLogUpdate += PULALINHA							
					EndIf
				EndIf
				CTO->(dbSetOrder(1))
				CTO->(dbSeek(xFilial("CTO")))
				If FindFunction(aMessage[nX][8])	
					While !CTO->(EOF()) .And. CTO->CTO_FILIAL == xFilial("CTO")
						aRetorno := &( "STATICCALL(" + aMessage[nX][3] + ", IntegDef, NIL, '" + TRANS_SEND + "', '" + EAI_MESSAGE_BUSINESS + "')" )					
						If aRetorno[1]
							oFWEAI:= FWEAI():New()
							oFWEAI:SetFuncCode( aMessage[nX][5] )
							oFWEAI:SetFuncDescription( aMessage[nX][5] ) 
							oFWEAI:SetDocType( PROC_SYNC ) 
							oFWEAI:AddLayout( "CARGAWBC", aMessage[nX][4], "", aRetorno[2] )
							oFWEAI:SetTypeMessage( EAI_MESSAGE_BUSINESS ) 
							oFWEAI:SetSendChannel( EAI_CHANNEL_EAI )
							oFWEAI:Activate()											
							//--GRAVA XML NA PASTA              
							cFile := "\"+aMessage[nX][7]+AllTrim(CTO->CTO_FILIAL)+"_"+AllTrim(CTO->CTO_MOEDA)+cExt
							cXmlMenUni := oFWEAI:BuildBusiness() 
							If ValType( cXmlMenUni ) == "C"
								If (nHandle := MSFCREATE(cDirService+"\"+cFile))<> -1
									fWrite(nHandle , cXmlMenUni )  
									fClose(nHandle)	//Libera arquivo
								Else	
									cLogUpdate += PULALINHA
									cLogUpdate += STR0060 + AllTrim(cDirService) + "\" + AllTrim(cFile)
									cLogUpdate += PULALINHA
								EndIf										
							Else
								cLogUpdate += PULALINHA 
								cLogUpdate += "EndodeUTF8 - Caracter não permitido dentro da codificação CP1252, registro: " + Alltrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA)
								cLogUpdate += PULALINHA
							EndIf
						Else
								cLogUpdate += PULALINHA
								cLogUpdate += CargaLog( nX , AMessage , aRetorno)
								cLogUpdate += PULALINHA							
						EndIf
						CTO->(dbSkip())
					EndDo  
				Else
					cLogUpdate += PULALINHA
					cLogUpdate += STR0057 + aMessage[nX][8] + STR0058
					cLogUpdate += PULALINHA	
				EndIf					
				oMtParci:Set(++nAtuParci); SysRefresh()	
			EndIf
			
			If nX == 5 .And.  aMessage[nX][1] //"- Condição de pagamento"
				cDirService := cDirGrupo+"\"+aMessage[nX][5]
				If !File(cDirService)
					If MakeDir(cDirService) <> 0
						cLogUpdate += PULALINHA
						cLogUpdate += "Não foi possível criar o diretório. Erro: " + cValToChar( FError() )
						cLogUpdate += PULALINHA							
					EndIf
				EndIf
				SE4->(dbSetOrder(1))
				SE4->(dbSeek(xFilial("SE4")))
				If FindFunction(aMessage[nX][8])	
					While !SE4->(EOF()) .And. SE4->E4_FILIAL == xFilial("SE4")
						aRetorno := &( "STATICCALL(" + aMessage[nX][3] + ", IntegDef, NIL, '" + TRANS_SEND + "', '" + EAI_MESSAGE_BUSINESS + "')" )					
						If aRetorno[1]
							oFWEAI:= FWEAI():New()
							oFWEAI:SetFuncCode( aMessage[nX][5] )
							oFWEAI:SetFuncDescription( aMessage[nX][5] ) 
							oFWEAI:SetDocType( PROC_SYNC ) 
							oFWEAI:AddLayout( "CARGAWBC", aMessage[nX][4], "", aRetorno[2] )
							oFWEAI:SetTypeMessage( EAI_MESSAGE_BUSINESS ) 
							oFWEAI:SetSendChannel( EAI_CHANNEL_EAI )
							oFWEAI:Activate()											
							//--GRAVA XML NA PASTA              
							cFile := "\"+aMessage[nX][7]+AllTrim(SE4->E4_FILIAL)+ "_" + AllTrim(SE4->E4_CODIGO)+cExt
							cXmlMenUni := oFWEAI:BuildBusiness() 
							If ValType( cXmlMenUni ) == "C"
								If (nHandle := MSFCREATE(cDirService+"\"+cFile))<> -1
									fWrite(nHandle , cXmlMenUni )  
									fClose(nHandle)	//Libera arquivo
								Else	
									cLogUpdate += PULALINHA
									cLogUpdate += STR0060 + AllTrim(cDirService) + "\" + AllTrim(cFile)
									cLogUpdate += PULALINHA
								EndIf										
							Else
								cLogUpdate += PULALINHA 
								cLogUpdate += "EndodeUTF8 - Caracter não permitido dentro da codificação CP1252, registro: " + Alltrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA)
								cLogUpdate += PULALINHA
							EndIf
						Else
								cLogUpdate += PULALINHA
								cLogUpdate += CargaLog( nX , AMessage , aRetorno)
								cLogUpdate += PULALINHA							
						EndIf
						SE4->(dbSkip())
					EndDo    
				Else
					cLogUpdate += PULALINHA
					cLogUpdate += STR0057 + aMessage[nX][8] + STR0058
					cLogUpdate += PULALINHA	
				EndIf										
				oMtParci:Set(++nAtuParci); SysRefresh()	
			EndIf
			
			If nX == 6 .And. aMessage[nX][1] //"- Compradores"
				cDirService := cDirGrupo+"\"+aMessage[nX][5]
				If !File(cDirService)
					If MakeDir(cDirService) <> 0
						cLogUpdate += PULALINHA
						cLogUpdate += "Não foi possível criar o diretório. Erro: " + cValToChar( FError() )
						cLogUpdate += PULALINHA							
					EndIf
				EndIf			
				SY1->(dbSetOrder(1))
				SY1->(dbSeek(xFilial("SY1")))
				If FindFunction(aMessage[nX][8])	
					While !SY1->(EOF()) .And. SY1->Y1_FILIAL == xFilial("SY1")
						aRetorno := &( "STATICCALL(" + aMessage[nX][3] + ", IntegDef, NIL, '" + TRANS_SEND + "', '" + EAI_MESSAGE_BUSINESS + "')" )					
						If aRetorno[1]
							oFWEAI:= FWEAI():New()
							oFWEAI:SetFuncCode( aMessage[nX][5] )
							oFWEAI:SetFuncDescription( aMessage[nX][5] ) 
							oFWEAI:SetDocType( PROC_SYNC ) 
							oFWEAI:AddLayout( "CARGAWBC", aMessage[nX][4], "", aRetorno[2] )
							oFWEAI:SetTypeMessage( EAI_MESSAGE_BUSINESS ) 
							oFWEAI:SetSendChannel( EAI_CHANNEL_EAI )
							oFWEAI:Activate()											
							//--GRAVA XML NA PASTA              
							cFile := "\"+aMessage[nX][7]+AllTrim(SY1->Y1_FILIAL) + "_" + AllTrim(SY1->Y1_COD)+cExt
							cXmlMenUni := oFWEAI:BuildBusiness() 
							If ValType( cXmlMenUni ) == "C"
								If (nHandle := MSFCREATE(cDirService+"\"+cFile))<> -1
									fWrite(nHandle , cXmlMenUni )  
									fClose(nHandle)	//Libera arquivo
								Else	
									cLogUpdate += PULALINHA
									cLogUpdate += STR0060 + AllTrim(cDirService) + "\" + AllTrim(cFile)
									cLogUpdate += PULALINHA
								EndIf										
							Else
								cLogUpdate += PULALINHA 
								cLogUpdate += "EndodeUTF8 - Caracter não permitido dentro da codificação CP1252, registro: " + Alltrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA)
								cLogUpdate += PULALINHA
							EndIf
						Else
								cLogUpdate += PULALINHA
								cLogUpdate += CargaLog( nX , AMessage , aRetorno)
								cLogUpdate += PULALINHA							
						EndIf
						SY1->(dbSkip())
					EndDo
				Else
					cLogUpdate += PULALINHA
					cLogUpdate += STR0057 + aMessage[nX][8] + STR0058
					cLogUpdate += PULALINHA	
				EndIf				
				oMtParci:Set(++nAtuParci); SysRefresh()	
			EndIf
			
			If nX == 7 .And. aMessage[nX][1] //"- Centro de custo"
				cDirService := cDirGrupo+"\"+aMessage[nX][5]
				If !File(cDirService)
					If MakeDir(cDirService) <> 0
						cLogUpdate += PULALINHA
						cLogUpdate += "Não foi possível criar o diretório. Erro: " + cValToChar( FError() )
						cLogUpdate += PULALINHA							
					EndIf
				EndIf
				CTT->(dbSetOrder(1))
				CTT->(dbSeek(xFilial("CTT")))
				If FindFunction(aMessage[nX][8])	
					While !CTT->(EOF()) .And. CTT->CTT_FILIAL == xFilial("CTT")
						aRetorno := &( "STATICCALL(" + aMessage[nX][3] + ", IntegDef, NIL, '" + TRANS_SEND + "', '" + EAI_MESSAGE_BUSINESS + "')" )					
						If aRetorno[1]
							oFWEAI:= FWEAI():New()
							oFWEAI:SetFuncCode( aMessage[nX][5] )
							oFWEAI:SetFuncDescription( aMessage[nX][5] ) 
							oFWEAI:SetDocType( PROC_SYNC ) 
							oFWEAI:AddLayout( "CARGAWBC", aMessage[nX][4], "", aRetorno[2] )
							oFWEAI:SetTypeMessage( EAI_MESSAGE_BUSINESS ) 
							oFWEAI:SetSendChannel( EAI_CHANNEL_EAI )
							oFWEAI:Activate()											
							//--GRAVA XML NA PASTA              
							cFile := "\"+aMessage[nX][7]+CTT->CTT_FILIAL+"_"+AllTrim(StrTran(CTT->CTT_CUSTO,".",""))+cExt
							cXmlMenUni := oFWEAI:BuildBusiness() 
							If ValType( cXmlMenUni ) == "C"
								If (nHandle := MSFCREATE(cDirService+"\"+cFile))<> -1
									fWrite(nHandle , cXmlMenUni )  
									fClose(nHandle)	//Libera arquivo
								Else	
									cLogUpdate += PULALINHA
									cLogUpdate += STR0060 + AllTrim(cDirService) + "\" + AllTrim(cFile)
									cLogUpdate += PULALINHA
								EndIf										
							Else
								cLogUpdate += PULALINHA 
								cLogUpdate += "EndodeUTF8 - Caracter não permitido dentro da codificação CP1252, registro: " + Alltrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA)
								cLogUpdate += PULALINHA
							EndIf
						Else
								cLogUpdate += PULALINHA
								cLogUpdate += CargaLog( nX , AMessage , aRetorno)
								cLogUpdate += PULALINHA							
						EndIf
						CTT->(dbSkip())
					EndDo
				Else
					cLogUpdate += PULALINHA
					cLogUpdate += STR0057 + aMessage[nX][8] + STR0058
					cLogUpdate += PULALINHA	
				EndIf				
				oMtParci:Set(++nAtuParci); SysRefresh()	
			EndIf
			
			If nX == 8 .And. aMessage[nX][1] //"- Produto x Fornecedor"	
				cDirService := cDirGrupo+"\"+aMessage[nX][5]
				If !File(cDirService)
					If MakeDir(cDirService) <> 0
						cLogUpdate += PULALINHA
						cLogUpdate += "Não foi possível criar o diretório. Erro: " + cValToChar( FError() )
						cLogUpdate += PULALINHA							
					EndIf
				EndIf
				SA5->(dbSetOrder(1))
				SA5->(dbSeek(xFilial("SA5")))
				If FindFunction(aMessage[nX][8])	
					While !SA5->(EOF()) .And. SA5->A5_FILIAL == xFilial("SA5")
						aRetorno := &( "STATICCALL(" + aMessage[nX][3] + ", IntegDef, NIL, '" + TRANS_SEND + "', '" + EAI_MESSAGE_BUSINESS + "')" )					
						If aRetorno[1]
							oFWEAI:= FWEAI():New()
							oFWEAI:SetFuncCode( aMessage[nX][5] )
							oFWEAI:SetFuncDescription( aMessage[nX][5] ) 
							oFWEAI:SetDocType( PROC_SYNC ) 
							oFWEAI:AddLayout( "CARGAWBC", aMessage[nX][4], "", aRetorno[2] )
							oFWEAI:SetTypeMessage( EAI_MESSAGE_BUSINESS ) 
							oFWEAI:SetSendChannel( EAI_CHANNEL_EAI )
							oFWEAI:Activate()											
							//--GRAVA XML NA PASTA              
							cFile := "\"+aMessage[nX][7]+AllTrim(SA5->A5_FILIAL)+"_" + AllTrim(SA5->A5_PRODUTO)+"_"+AllTrim(SA5->A5_FORNECE)+cExt
							cXmlMenUni := oFWEAI:BuildBusiness() 
							If ValType( cXmlMenUni ) == "C"
								If (nHandle := MSFCREATE(cDirService+"\"+cFile))<> -1
									fWrite(nHandle , cXmlMenUni )  
									fClose(nHandle)	//Libera arquivo
								Else	
									cLogUpdate += PULALINHA
									cLogUpdate += STR0060 + AllTrim(cDirService) + "\" + AllTrim(cFile)
									cLogUpdate += PULALINHA
								EndIf										
							Else
								cLogUpdate += PULALINHA 
								cLogUpdate += "EndodeUTF8 - Caracter não permitido dentro da codificação CP1252, registro: " + Alltrim(SA2->A2_COD)+AllTrim(SA2->A2_LOJA)
								cLogUpdate += PULALINHA
							EndIf
						Else
								cLogUpdate += PULALINHA
								cLogUpdate += CargaLog( nX , AMessage , aRetorno)
								cLogUpdate += PULALINHA							
						EndIf
						SA5->(dbSkip())
					EndDo     
				Else
					cLogUpdate += PULALINHA
					cLogUpdate += STR0057 + aMessage[nX][8] + STR0058
					cLogUpdate += PULALINHA	
				EndIf				
				oMtParci:Set(++nAtuParci); SysRefresh()	
			EndIf						
		Next

		oMtTotal:Set(++nAtuTotal); SysRefresh()	
		MsgRun(STR0048+AllTrim(cCodFil +' - ' +aEmpresas[nEmp,6]),STR0049,{|| RpcClearEnv()})//"Aguarde..."//"Finalizando ambiente da filial "
		oMtParci:Set(0); SysRefresh()
	EndIf
Next nEmp

Return Nil



//-------------------------------------------------------------------
/*/{Protheus.doc} OpenSM0
Efetua a abertura do SM0 exclusivo 
@author Microsiga
@since 20/06/2013
@version 1.0 
/*/
//-------------------------------------------------------------------

Static Function OpenSM0(lCompart)
Local lOpen      := .F.
Local nLoop      := 0

If Select('SM0') > 0
	dbSelectArea('SM0')
	dbCloseArea()
EndIf

For nLoop := 1 To 20
	dbUseArea(.T.,, 'SIGAMAT.EMP', 'SM0', lCompart, lCompart )
	If Select('SM0') > 0
		lOpen := .T.
		dbSetIndex('SIGAMAT.IND')
		Exit
	EndIf
	Sleep(500)
Next nLoop

Return lOpen




//-------------------------------------------------------------------
/*/{Protheus.doc} AbreEmpre
Funcao que abre conexao para a empresa selecionad
@author Microsiga
@since 20/06/2013
@version 1.0 
/*/
//-------------------------------------------------------------------

Static Function AbreEmpre(cCodEmp, cCodFil, cModulo)

RpcSetType(3) //-- Nao consome licensas
RpcSetEnv(cCodEmp, cCodFil,,,cModulo) //-- Inicializa as variaveis genericas e abre a empresa/filial

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} Concordo
Funcao para controlar a marcacao do checkbox
@author Microsiga
@since 20/06/2013
@version 1.0 
/*/
//-------------------------------------------------------------------

Static Function Concordo(lConcordo)

If lConcordo
	oBtnAvanca:lActive := .T.
Else
	oBtnAvanca:lActive := .F.
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GravaLog
Funcao para gerar o arquivo de log do update.
@author Microsiga   
@since 20/06/2013
@version 1.0 
/*/
//-------------------------------------------------------------------

Static Function GravaLog(lSalvaUsu, cTexto, lRet)
Local cFile  := ''
Local cMask	 := STR0056//"Arquivos de Log (*.LOG) |*.log|"
Local nOcorr := 0

If !lRet
	If lSalvaUsu
		cFile := cGetFile(cMask, '')
	EndIf	
	If Empty(cFile)
		cFile := 'MKT'+Right(CriaTrab(,.F.), 3)+'.LOG'
		Do While File(cFile)
			cFile := 'MKT'+Right(CriaTrab(,.F.), 3)+'.LOG'
		EndDo
		nOcorr := 1
	ElseIf !(Upper(Right(cFile, 3))=='.LOG')	
		cFile += '.LOG'
		nOcorr := 2
	EndIf	
	lRet := MemoWrite(cFile, cTexto)	
EndIf	

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} CargaLog
Gera um padrão de log.
@author Raphael Augusto Ferreira
@since 20/06/2013
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function CargaLog( nX , aMessage , aRetorno )
Local cRet       := ""

cRet       += STR0050 + CRLF 							// "Erro na geração da XML: "
cRet       += STR0051 + cEmpAnt +"/"+ cFilAnt + CRLF    // "Empresa | Filial:	" 
cRet       += STR0052 +  aMessage[nX][3] + CRLF         // "Adapter:			"
cRet       += STR0053 +  aMessage[nX][5] + CRLF         // "Serviço:			"
cRet       += STR0054 +  aMessage[nX][6] + CRLF         // "Pasta:			"
cRet       += STR0055 + aRetorno[2]   	 + CRLF         // "Erro:			"

Return cRet              


//-------------------------------------------------------------------
/*/{Protheus.doc} MarcaTodos
Marca todos os itens do Browser
@author Raphael Augusto Ferreira
@since 20/06/2013
/*/
//-------------------------------------------------------------------
Static Function MarcaTodos( oBrowse )

If aScan(oBrowse:aArray, {|x| !x[1] }) > 0
	aEval(@oBrowse:aArray, {|x| x[1] := .T.})
Else
	aEval(@oBrowse:aArray, {|x| x[1] := .F.})
EndIf

oBrowse:Refresh()

Return NIL