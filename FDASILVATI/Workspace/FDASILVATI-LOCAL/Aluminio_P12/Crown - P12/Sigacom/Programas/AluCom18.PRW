#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#Include "TbiCode.ch"
#INCLUDE "TOPCONN.CH"
#Include "Ap5mail.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³AluCom18  ³AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 30/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Workflow para aprovacao da inclusao de novos fornecedores  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alexandre      ³14/09/10³Ajuste de Filial                              ³±±
±±³Alexandre      ³06/10/10³Ajuste para aprovacao ser via link            ³±±
±±³Fernando Avelar³17/05/11³Ajuste p/ enviar e-mail de recusa de aprovação³±±
±±³Fernando Avelar³24/05/11³ Enviar e-mail com copia oculta               ³±±
±±³Fernando Avelar³28/02/12³ Acrescentar coluna condição de pagamento     ³±±
±±³               ³        ³ Chamado 238806                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Fernando Avelar³05/11/12³Substituicao da funcao EMBARALHA() pela funcao³±±
±±³                        ³FWLEUSERLG() devido mudança da funcao no P11. ³±±
±±³                        ³Chamado 254853.                               ³±±
±±³Fernando Avelar³04/02/13³Ajuste da funcao EMBARALHA para envio de email³±±
±±³               ³        ³a users que cadastraram o fornecedor.CH 258132³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³21/03/13³ PROJETO ARUMA TERESINA - CHAMADO 265299	  ³±±
±±³               ³        ³Ajuste de dbseek apos compartilhamento do ca- ³±±
±±³               ³        ³dastro de clientes, fornecedores e transporta-³±±
±±³               ³        ³doras										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³06/07/15³ CHAMADO: 325229, alterado para rotina        ³±±
±±³               ³        ³ automatica para aprovacao de fornedeores,	  ³±±
±±³               ³        ³ assim valida consistencias existentes, 	  ³±±
±±³               ³        ³ exemplo, validacao no GFE 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³19/08/15³ CHAMADO: 328158. Correção ao gerar conout.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³02/06/16³ CHAMADO:348446. Antigo CH 325189 PRJ A001/16 ³±±
±±³               ³        ³ Nao envia mais link p/ aprovacao, somente    ³±±
±±³               ³        ³ aviso de novos fornecedores.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function AluCom18(_cEmp, _cFil, _oProcess)

Local _lForExc := .T.

_cAssunto	:= "Novos Fornecedores Cadastrados - Bloqueados"
_cTo		:= ""
_cBcc       := "" //Fernando Avelar 05/11/12 Ch 254853
_cUser		:= ""
_cLogin		:= ""

If valtype(_cEmp) == "A" .or.  valtype(_cEmp) == "U"
	_cFil := _cEmp[2]
	_cEmp := _cEmp[1]
Else
	_cEmp  	:= "01"
	_cFil  	:= "02"
EndIf

If Select("SX2") == 0
	prepare environment empresa _cEmp filial _cFil funname "SigaCOM"
EndIf

//Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA2
dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SA2")
If SX2->X2_MODO == "C"
	_lForExc := .F.
EndIf

//_cTo:= alltrim(GetMV("CE_APRFOR"))
_cTo   := alltrim(GetMV("CE_VISFOR"))
_cBCC  := alltrim(GetMv("CE_WFCBCC")) //Fernando Avelar 05/11/12 Ch 254853
cDtIni := alltrim(GetMv("CE_DTINFOR"))

If Empty(alltrim(_cTo))
	Return()
EndIf

_cQuery:= " "
_cQuery+= " SELECT A.*,A.R_E_C_N_O_ REC " //Fernando Avelar 05/11/12 Ch 254853
_cQuery+= " FROM " + RetSqlName('SA2') + " A "
//Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA2
If _lForExc
	_cQuery+= " where  A2_FILIAL = '" +_cFil+ "' and A2_MSBLQL = '1' and A2_APROV = 'N' "
Else
	//_cQuery+= " where  A2_FILIAL = ' ' and A2_MSBLQL = '1' and A2_APROV = 'N' " Alex Borges 17/06/16 Chamado 348446
	_cQuery+= " where  A2_FILIAL = ' ' and A2_MSBLQL = '1' "
EndIf
_cQuery+= " and A2_A_MDESB = ' ' AND A2_BANCO = ' ' AND A2_AGENCIA = ' ' AND A2_NUMCON = ' '  AND A2_A_DTAN = ' ' and A2_A_DTC >= '"+cDtIni+"' " //Alex Borges 17/06/16 Chamado 348446
_cQuery+= " and A.D_E_L_E_T_ <> '*' "
_cQuery+= " order by A2_FILIAL, A2_COD "
_cQuery:=Changequery(_cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,,_cQuery), 'TRB1', .F., .T.)

dbSelectArea("TRB1")
dbGoTop()
If TRB1->(!Eof())
	
	_oProcess:=TWFProcess():New( "LVISFOR", "Fornecedores Cadastrados para Aprovacao" )
	_oProcess:NewTask( "100110", "\WORKFLOW\WfVisFor.htm" )
	_oHtml:=_oProcess:oHtml
	_oHtml:ValByName("lbMotivo" , " "  )
	
	While TRB1->(!Eof())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona SA2 ....     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SA2")
		dbSetOrder(1)
		dbGoto(TRB1->REC)
		
		_cUser  := UsrRetName(SubStr(Embaralha(A2_USERLGI,1),3,6)) //Fernando Avelar 04/02/13 Ch 258132
		//_cLogin := Alltrim(Substr(_cUser,1, len(_cUser) - 2))
		_cLogin := Alltrim(_cUser)
		
		PswOrder(2) //por login
		If PswSeek( _cLogin, .T. )
			_aArray := {}
			_aArray := PSWRET() // Retorna vetor com informações do usuário
			If Len(_aArray) > 0
				_cUser  := _aArray[1][4]
			EndIf
		EndIf
		
		dbSelectArea("SM0")
		dbGoTop()
		While SM0->(!Eof())
			
			//Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA2
			If _lForExc
				If SM0->M0_CODIGO == _cEmp .and. SM0->M0_CODFIL == TRB1->A2_FILIAL
					exit
				EndIf
			Else
				If SM0->M0_CODIGO == _cEmp //.and. SM0->M0_CODFIL == TRB1->A2_FILIAL
					exit
				EndIf
			EndIf
			
			dbSelectArea("SM0")
			SM0->(dbSkip())
			
		End
		
		AAdd(_oHtml:valbyname("ped.emp"    		)   , SM0->M0_FILIAL )
		AAdd(_oHtml:valbyname("ped.cod"    		)   , TRB1->A2_COD + "-" + TRB1->A2_LOJA )
		AAdd(_oHtml:valbyname("ped.cnpj"   		)   , TRB1->A2_CGC )
		AAdd(_oHtml:valbyname("ped.nome"   		)   , TRB1->A2_NOME )
		AAdd(_oHtml:valbyname("ped.ramo"   		)   , alltrim(TRB1->A2_RAMO) )
		AAdd(_oHtml:valbyname("ped.tel"    		)   , /*"+" +*/ TRB1->A2_DDI + " ("+ TRB1->A2_DDD + ") " + TRB1->A2_TEL )
		AAdd(_oHtml:valbyname("ped.email"  		)   , TRB1->A2_EMAIL )
		AAdd(_oHtml:valbyname("ped.user" 		)   , _cUser )
		AAdd(_oHtml:valbyname("ped.login"  		)   , _clogin )
		AAdd(_oHtml:valbyname("ped.condp"  		)   , TRB1->A2_COND )
		
		dbSelectArea("TRB1")
		TRB1->(dbSkip())
		
	end
	
	_oProcess:cTo      := _cTo
	_oProcess:cBCC     := _cBcc //GetMv("CE_WFCBCC")     //Fernando Avelar 05/11/12 Ch 254853
	_oProcess:cSubject := "Visualização de " + _cAssunto //Fernando Avelar 05/11/12 Ch 254853
	
	//Dispara o email
	cMailID := _oProcess:Start()
	cProcID := _oProcess:fProcessID
	
EndIf

dbSelectArea("TRB1")
TRB1->(dbCloseArea())

WFSendMail()

Return()