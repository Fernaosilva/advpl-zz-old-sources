#INCLUDE "sm2m020.ch"
#include "PROTHEUS.ch"
#include "SDIC.ch"
#include "ISAMQry.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2M020

Gera Solicitações de Compras baseado no Ponto de Pedido

@author Wanderley Goncalves
@since 30/01/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM2M020
                                   
Local nOpc 		:= 0
Local oDados 	:= SmRestContent()
Local lRet		:= .T.      
Local oDlg

M020PERG("M2M020")

//Abre o Video de Treinamento da rotina
If EMPTY(oDados) //Chamada pelo First

	M2M020Video(.F.)

	DbSelectArea("SB1")    
	DEFINE MSDIALOG oDlg FROM 147,140 TO 385,520 TITLE STR0004  PIXEL //'Solicitacao de Compras por Ponto de Pedido '
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	
	@ 1,2 SAY STR0005 of oDlg //"Este programa tem como objetivo gerar Solicitacoes de Compra para"
	@ 2,2 SAY STR0006 of oDlg //"os materiais  que atingiram o Ponto de Pedido.  Ele ira considerar o"
	@ 3,2 SAY STR0007 of oDlg //"Lote Economico, Estoque de Seguranca e o Lote Minimo."
	
	@100,70 BUTTON STR0008 SIZE 35 ,10   FONT oDlg:oFont  OF oDlg PIXEL ACTION PERGUNTE("M2M020",.T.) 
	@100,107 BUTTON STR0022 SIZE 35 ,10   FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL //'<< Cancela'
	@100,145 BUTTON STR0023 SIZE 35 ,10   FONT oDlg:oFont ACTION (nOpc:=1,oDlg:End())  OF oDlg PIXEL //'Confirma >>'
	@100,7 BUTTON STR0028 SIZE 60 ,10   FONT oDlg:oFont OF oDlg PIXEL ACTION M2M020Video(.T.)  //"Vídeo de Treinamento"
	
	ACTIVATE MSDIALOG oDlg CENTERED

	If nOpc = 1
		Processa({|lFim| lRet := M020GERA(oDados,, @lFim)}, STR0004, "Processando...Aguarde...", .T.)
	EndIf
	
ElseIf !SMRESTSTART("SM2M020", 1, "M020REST", oDados)
	HELP(2, "NOLOCK", "Não foi possível iniciar o processo.", "Verifique se ele já está em execução.")
	lRet := .F.
EndIf
	
Return lRet

Function M020REST(cDados, cNewEmp, cNewFil)

Return SmRestBackground(cDados, "SM2M020", STR0004, "PurchaseRequestbyPo", cNewEmp, cNewFil, {|| M020GERA() })

//-------------------------------------------------------------------
/*/{Protheus.doc} M020GERA

Função para geração das Solicitações de Compras baseado no Ponto de Pedido

@author Wanderley Goncalves
@since 30/01/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Function M020GERA(lFinaliz, cNewEmp, cNewFil)

Local oDados    := SmRestContent()
Local lRet   	:= .T.
Local lAvalSc	:= .F.
Local nSaldo 	:= 0                   
Local nQuant 	:= 0    
Local nNumSolic := 0 
Local nX		:= 0
Local aQuant    := {1}
Local cFilSB1   := xFilial("SB1")
Local cFiltAnt  := SB1->(dbFilter())
Local cQuebraSC := GetMv("MV_QUEBRSC")
Local cLocal    := ""
Local nTamReg	:= 0
Local lTela		:= .T.
Local cMsgRet	:= ""
Local oModel
Local oModelSC0
Local oModelSC1
Local cResp		:= ""
Local aErro
Local oModelWeb
Local oModelZ10
Local cNumSolic	:= "["
Local cFilter		

Default lFinaliz:= .F.

lTela := EMPTY(oDados)

oModel 	:= FwLoadModel("SM2M010MVC")
oModelSC0 := oModel:GetModel("SC0MASTER")
oModelSC1 := oModel:GetModel("SC1DETAIL")

If !lTela
	M020PERG("M2M020")
EndIf

cFilter   := UnQuotTran("B1_FILIAL == ?xFilial('SB1')? " ;
				+".And. B1_CODPROD >= ?mv_par01? .And. B1_CODPROD <= ?mv_par02? " ;
				+".And. B1_CODGRP >= ?mv_par07? .And. B1_CODGRP <= ?mv_par08? " ;
   				+".And. B1_TIPO   >= ?mv_par09? .And. B1_TIPO   <= ?mv_par10? " ;
   				+".And. B1_LOCAL >= ?mv_par03? .And. B1_LOCAL <= ?mv_par04? " ;
   				+".And. B1_TIPO != '7' .And. B1_TIPO != '6'") //6 e 7 É sempre ignorado porque é SERVIÇO

dbSelectArea("SB1")
dbSetOrder(1)
ApplyFilter(cFilter)

If lTela //Chamada pelo First
	dbGoTop()
	Count to nTamReg
	Procregua(nTamReg)
EndIf

dbGoTop()
  
While !Eof()

	If lTela //Chamada pelo First
		If lFinaliz
			Exit
		EndIf
		IncProc("Processando o Produto "+ALLTRIM(SB1->B1_CODPROD))		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula o saldo atual de todos os almoxarifados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSaldo := XSELECT #SUM(SMSaldoSB2()) ;
					FROM (TAB SB2 ;
				WHERE 	B2_FILIAL+B2_CODPROD == ?xFilial("SB2")+SB1->B1_CODPROD? ;
						.And. B2_LOCAL >= ?mv_par03? .And. B2_LOCAL <= ?mv_par04? ;
				ORDER 1)

	If (Round(nSaldo,4) # 0) .Or. (mv_par05 == 1)
		Do Case
			Case ( SB1->B1_EMIN != 0 .And. mv_par05 == 1 )
				nNeces := If((nSaldo < 0), Abs(nSaldo) + SB1->B1_EMIN, (SB1->B1_EMIN - nSaldo))
			Case ( SB1->B1_EMIN != 0 .And. mv_par05 == 2 )
				nNeces := If((nSaldo < 0), Abs(nSaldo), (SB1->B1_EMIN - nSaldo))
			Case ( SB1->B1_LE != 0 .And. (nSaldo < 0  .or. mv_par05 == 2) )
				If ( mv_par06 == 1 .And. nSaldo < 0 )
					nNeces := Abs(nSaldo) + SB1->B1_LE
				Else
					nNeces := If(Abs(nSaldo) < SB1->B1_LE, SB1->B1_LE, if(nSaldo < 0, Abs(nSaldo), 0))
				EndIf
			OtherWise
				nNeces := IF(mv_par05 == 1, IIf(nSaldo < 0, Abs(nSaldo), 0), 0)
		EndCase
	Else
		If SB1->B1_EMIN != 0
			nNeces := SB1->B1_EMIN
		Else
			nNeces := 0
		Endif
	EndIf

	If nNeces > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se produto tem estrutura                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aQtdes := SMCLcLote(SB1->B1_CODPROD, nNeces, "C")
		For nX := 1 to Len(aQtdes)
			nQuant += aQtdes[nX]
		Next
		
		If cQuebraSC == "S"
			aQuant := aQtdes
		EndIf
	EndIf
	
	dbSelectArea("SB1")
	
	If SB1->B1_CQ == "1"
		If mv_par11 == 1
			cLocal := SB1->B1_LOCAL
		Else
			cLocal := "CQ"
		EndIf
	ElseIf SB1->B1_CQ == "2"
		cLocal := SB1->B1_LOCAL
	Else
		cLocal := "CQ"
	EndIf

	If nQuant > 0
		
		oModel:SetOperation(3) //MODEL_OPERATION_INSERT

		If oModel:Activate()
	
			For nX := 1 to Len(aQuant)		
				SLEEP(100)	
				Begin Transaction
					oModelSC0:LoadValue("C0_EMISSAO", dDataBase())
					oModelSC0:LoadValue("C0_STATUS"	, "1")
					oModelSC0:LoadValue("C0_SOLICIT", SUBSTR(cUsuario(), 1, TamSX3("C0_SOLICIT")[1]))
					
					oModelSC1:LoadValue("C1_ITEM"	, "01")
					oModelSC1:LoadValue("C1_CODPROD", SB1->B1_CODPROD)
					oModelSC1:LoadValue("C1_LOCAL"	, cLocal)
					oModelSC1:LoadValue("C1_CODUM"	, SB1->B1_CODUM)
					oModelSC1:LoadValue("C1_DESCRI"	, SB1->B1_DESCRI)
					oModelSC1:LoadValue("C1_QUANT"	, IIF(cQuebraSC == "S", aQuant[nX], nQuant))
					oModelSC1:LoadValue("C1_OBS"	, STR0024) //"Solicitacao p/Ponto de Pedido"
					oModelSC1:LoadValue("C1_DATPRF"	, dDataBase())
					oModelSC1:LoadValue("C1_SEGUM"	, SB1->B1_SEGUM)
					oModelSC1:LoadValue("C1_UNSVEN"	, SMConvUM(SC1->C1_CODPROD, SC1->C1_QUANT, "2"))
					
					If !lTela .AND. EMPTY(SUBSTR(cUsuario(), 1, TamSX3("C0_SOLICIT")[1]))
						oModelSC0:LoadValue("C0_SOLICIT", SUBSTR("Administrador", 1, TamSX3("C0_SOLICIT")[1]))
					EndIf
					
					If lRet := oModel:VldData()
						// Se os dados foram validados faz-se a gravação efetiva dos
						// dados (commit)
						If oModel:CommitData()						
							dbSelectArea("SC1")
							lAvalSc := SMAvalSC(1, "SC1") .Or. lAvalSc
						EndIf
					Else
						aErro := oModel:GetErrorMessage()
					EndIf

					If !lRet .AND. lTela
						// Se os dados não foram validados obtemos a descrição do erro para gerar
						// LOG ou mensagem de aviso
						
						AutoGrLog("Id do campo de origem: " + ' [' + AllToChar(aErro[2]) + ']' )
						AutoGrLog("Id do campo de erro: " + ' [' + AllToChar( aErro[4]) + ']')
						AutoGrLog("Id do erro: " + ' [' + AllToChar(aErro[5]) + ']')
						AutoGrLog("Mensagem do erro: " + ' [' + AllToChar(aErro[6]) + ']')
						AutoGrLog("Mensagem da solução: " + ' [' + AllToChar(aErro[7]) + ']')
						AutoGrLog("Valor atribuído: " + ' [' + AllToChar(aErro[8]) + ']' )
						AutoGrLog("Valor anterior: " + ' [' + AllToChar(aErro[9]) + ']' )
						MostraErro()
					EndIf
					
					// Desativamos o Model
					oModel:DeActivate()
																																												
				End Transaction
		
				nNumSolic += 1
				
				If nNumSolic > 1
					cNumSolic += ","
				EndIf
				
				cNumSolic += SmTrimJson(SC0->C0_NUMSOL)
			Next
		
		Else
			SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
		EndIf
			
	Endif
				
	nQuant := 0
	nSaldo := 0
	
	dbSelectArea("SB1")
	dbSkip()	
EndDo

If lAvalSc
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

ApplyFilter(cFiltAnt)

dbSelectArea("SC1")
dbGotop()

If lTela

	If nNumSolic > 0
		cMsgRet := STR0025+" " +Alltrim(Str(nNumSolic,5))+" "+STR0026
	
		MsgInfo(cMsgRet) //"Foram geradas "###"solicitação(es) de compras."
		lRet := .T.
	Else
		MsgInfo(STR0027) // "Nenhuma solicitação de compras foi gerada!"
		lRet := .F.
	EndIf

Else

	If nNumSolic > 0
		cNumSolic += "]"

		SmRestResponse(cNumSolic)
	Else
		Help(2, "ERROR", STR0027, "")
		lRet := .F.		
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SMCLCLOTE

Calcula a Necessidade para Geracao de Ordens de Producao ou Solicitacoes de Compra de acordo com o Lote Economico.

@author Wanderley Goncalves
@since 01/02/2002
@param cProduto,  Tipo Caracter, Produto a ser pesquisado
@param nNeces, Tipo Numerico, Necessidade de Producao.
@param cModo, Tipo Caracter, "C" - Comprado ou "F" - Fabricado. 
@version 1.0
/*/
//-------------------------------------------------------------------
Function SMClcLote(cProduto, nNeces, cModo)

Local aQtd 		:= {}
Local cAlias 	:= Alias()
Local nRecno 	:= Recno()
Local nIndice 	:= IndexOrd()
Local nQtdUlt 	:= 0

nNeces  :=IIF( nNeces > 0 , nNeces , 0 )

DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+cProduto)
If Found()

	If B1_LE > 0
		// Tenta Lote Minimo e apos isso Lote Economico
		If nNeces <= B1_LM 
			Aadd(aQtd, B1_LM)
			nNeces := 0
		ElseIf nNeces < B1_LE
			Aadd(aQtd, B1_LE)
			nNeces := 0
		EndIf
		While nNeces > 0
			If nNeces < B1_LE
				If B1_LM > 0
					If nNeces <= B1_LM
						Aadd(aQtd, B1_LM)
					Else
						If nNeces > (Round(nNeces / B1_LM ,0) * B1_LM)
							nQtdUlt := (Round(nNeces / B1_LM ,0) +1) * B1_LM
						Else
							nQtdUlt := Round(nNeces / B1_LM ,0) * B1_LM
						EndIf
						Aadd(aQtd, nQtdUlt)
					EndIf
				Else
					Aadd(aQtd,nNeces)
				EndIf
			Else
				// Prote‡„o contra usu rios que fa‡am bobagem, caso a necessidade for maior que
				// 4096 vezes o Lote Econ“mico, antes de estourar este Array, jogo o restante da
				// necessidade no £ltimo elemento.
				If Len(aQtd) > 4094
					Aadd(aQtd, nNeces)
				Else
					Aadd(aQtd, B1_LE)
				EndIf
			EndIf
			nNeces -= aQtd[Len(aQtd)]
		End
	Else
		Aadd(aQtd, Max(B1_LM, nNeces))
	EndIf
Else
	Aadd(aQtd, nNeces)
EndIf

DbSelectArea(cAlias)
DbSetOrder(nIndice)
DbGoTo(nRecno)

Return aQtd 

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M020VIDEO

Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Janaina Jesus
@since 06/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2M020Video(lForce)
Local aPage 	:= {}

Default lForce 	:= .F.

aPage:= {STR0001, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/jqtgO-c_Nt8"},;
			{"SHARE","http://www.youtube.com/watch?v=jqtgO-c_Nt8"},;
			{"FORCE",lForce}}}

WizVideo(aPage)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M020PERG

Criação das Perguntas da rotina

@author Allan Constantino Bonfim
@since 02/12/2015
@version 1.0
/*/
//------------------------------------------------------------------- 
Function M020PERG(cPerg, nOpcRest)

Local aPerg		:= {}
Local oDados 	:= SmRestContent()
Local lRet		:= .T.
Local cResp		:= ""
Local aValParam	:= {}
Local cMensagem
Local nA

Default cPerg	:= "M2M020"
Default nOpcRest:= 0

//FDelSX1(cPerg)

Aadd(aPerg,{cPerg,"01","De produto         ?","De Producto        ?","From Product       ?","mv_ch1","C",15,0,0,"G"," ","mv_par01"," "," "," ","               "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{cPerg,"02","Ate produto        ?","A Producto         ?","To Product         ?","mv_ch2","C",15,0,0,"G"," ","mv_par02"," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{cPerg,"03","De armazém         ?","De Deposito        ?","From Warehouse     ?","mv_ch3","C",02,0,0,"G"," ","mv_par03"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"04","Ate armazém        ?","A Deposito         ?","To Warehouse       ?","mv_ch4","C",02,0,0,"G"," ","mv_par04"," "," "," ","ZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"05","Consid.Necess.Bruta?","Consid.Neces.Bruta ?","Consider Gross Nec.?","mv_ch5","N",01,0,1,"C","M020VLPERG('MV_PAR05')","mv_par05","Sim","Si","Yes"," "," ","Não","No","No"," "," ","","",""," "," ","","",""," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"06","Saldo Neg Considera?","Neg.Bal. Consider  ?","Neg.Bal. Consider  ?","mv_ch6","N",01,0,1,"C","M020VLPERG('MV_PAR06')","mv_par06","Sim","Si","Yes"," "," ","Não","No","No"," "," ","","",""," "," ","","",""," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"07","De Grupo Produtos  ?","De Grupo Produtos  ?","De Grupo Produtos  ?","mv_ch7","C",04,0,0,"G"," ","mv_par07"," "," "," ",SPACE(04) ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SBM"})
Aadd(aPerg,{cPerg,"08","Ate Grupo Produtos ?","Ate Grupo Produtos ?","Ate Grupo Produtos ?","mv_ch8","C",04,0,0,"G"," ","mv_par08"," "," "," ","ZZZZ"    ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SBM"})
Aadd(aPerg,{cPerg,"09","De Tipo Produtos   ?","De Tipo Produtos   ?","De Tipo Produtos   ?","mv_ch9","C",01,0,0,"G"," ","mv_par09"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"10","Ate Tipo Produtos  ?","Ate Tipo Produtos  ?","Ate Tipo Produtos  ?","mv_chA","C",01,0,0,"G"," ","mv_par0A"," "," "," ","Z"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"11","Gera Sol Armazem CQ?","Gera Sol Armazem CQ?","Gera Sol Armazem CQ?","mv_chB","N",01,0,2,"C","M020VLPERG('MV_PAR11')","mv_par11","Sim","Si","Yes"," "," ","Não","No","No"," "," ","","",""," "," ","","",""," "," "," "," "," "," "," "}) //Um ou mais produtos em ponto de pedido sugerem controle de qualidade. Deseja gerar a solicitação no armazém CQ?"

CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg, .F.)

If !Empty(oDados)
	If nOpcRest == 1 //GET
	
		cResp := '{'			
		cResp += ' "initproduct":' + SmTrimJson(MV_PAR01)
		cResp += ',"finalproduct":' + SmTrimJson(MV_PAR02)
		cResp += ',"initwarehouse":' + SmTrimJson(MV_PAR03)
		cResp += ',"finalwarehouse":' + SmTrimJson(MV_PAR04)
		cResp += ',"grossrequirement":' + SmTrimJson(MV_PAR05)
		cResp += ',"negativebalance":' + SmTrimJson(MV_PAR06)
		cResp += ',"initproductgroup":' + SmTrimJson(MV_PAR07)
		cResp += ',"finalproductgroup":' + SmTrimJson(MV_PAR08)
		cResp += ',"initproducttype":' + SmTrimJson(MV_PAR09)
		cResp += ',"finalproducttype":' + SmTrimJson(MV_PAR10)
		cResp += ',"qualitycontrolwarehouse":' + SmTrimJson(MV_PAR11)
		cResp += '}'

		SmRestResponse(cResp)	
	
	ElseIf nOpcRest == 2 //PUT
		
		AADD(aValParam, oDados[#"initproduct"])
		AADD(aValParam, oDados[#"finalproduct"])
		AADD(aValParam, oDados[#"initwarehouse"])
		AADD(aValParam, oDados[#"finalwarehouse"])
		AADD(aValParam, oDados[#"grossrequirement"])
		AADD(aValParam, oDados[#"negativebalance"])
		AADD(aValParam, oDados[#"initproductgroup"])
		AADD(aValParam, oDados[#"finalproductgroup"])
		AADD(aValParam, oDados[#"initproducttype"])
		AADD(aValParam, oDados[#"finalproducttype"])
		AADD(aValParam, oDados[#"qualitycontrolwarehouse"])
				
		lRet := WritePergunte(cPerg, aValParam, @cMensagem, @nA)

		If !lRet
			Help(2, "Parametros", cMensagem+" "+STR(nA), "")
		EndIf
	
	EndIf
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M020VLPERG

Validação das Perguntas da rotina

@author Allan Constantino Bonfim
@since 02/12/2015
@version 1.0
/*/
//------------------------------------------------------------------- 
FUNCTION M020VLPERG(cMvPar)

Local lRet	:= .F.

If UPPER(ALLTRIM(cMvPar)) == "MV_PAR05"
	If MV_PAR05 == 1 .OR. MV_PAR05 == 2
		lRet := .T.
	EndIf 
ElseIf UPPER(ALLTRIM(cMvPar)) == "MV_PAR06"
	If MV_PAR06 == 1 .OR. MV_PAR06 == 2
		lRet := .T.
	EndIf
ElseIf UPPER(ALLTRIM(cMvPar)) == "MV_PAR11"
	If MV_PAR11 == 1 .OR. MV_PAR11 == 2
		lRet := .T.
	EndIf
EndIf

Return lRet