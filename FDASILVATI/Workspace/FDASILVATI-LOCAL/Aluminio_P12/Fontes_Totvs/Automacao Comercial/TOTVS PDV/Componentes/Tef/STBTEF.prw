#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STBTEF.CH"

Static oTEF := Nil		// Objeto TEF2.0

//-------------------------------------------------------------------
/*/{Protheus.doc} STBGetTEF
Retorna objeto TEF

@param   	
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return  lRet				Retorna objeto TEF  
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBGetTef()

Return oTEF


//-------------------------------------------------------------------
/*/{Protheus.doc} STBSetTef
Seta objeto TEF

@param   oObjTEF			Objeto Tef a ser setado   	
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return   
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBSetTef(oObjTEF)

oTEF := oObjTEF

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} STBFunAdm
Abre Funcoes administrativas do TEF CLisitef

@param   oObjTEF			Objeto Tef a ser setado   	
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return   
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBFunAdm(oObjTEF,lSTDSatRecovery)

Local oRetTran			:= Nil				//Retorno da transacao 
Local oDados 			:= Nil				//Dados da Instancia da classe
Local lMobile			:= STFGetCfg("lMobile", .F.) //PDV Mobile?

Default oObjTEF 		:= Nil				//Objeto TEF
Default lSTDSatRecovery	:= .F.

If ValType(lMobile) <> "L"
	lMobile := .F.
EndIf

If oObjTEF == Nil
	oObjTEF := STBGetTEF()
	If oObjTEF == Nil
		oObjTEF		:= LJC_TEF():New(cEstacao) 
		If lMobile
			STBSetTef(oObjTEF)
		EndIf
	EndIf
EndIf

If !lMobile
	oDados := LJCDadosTransacaoADM():New(0,0, Date(), Time(), .T.) 
EndIf	

If oObjTEF <> Nil .AND. oObjTEF:lAtivo  // Caso o TEF nao esteja ativo

	LjGrvLog( "STBTEF" , "TEF Ativo" )
	
	If lMobile
		oDados := LJCDadosTransacaoADM():New(0,0, Date(), Time(), .T.) 
	EndIf
		
	oRetTran := oObjTEF:Cartao():FuncoesAdm(oDados)
	
	LjGrvLog(,"STBTEF - Retorno do que foi solicitado pelo TEF-GERENCIAIS oRetTran", oRetTran)

	If oRetTran:oRetorno:lTransOk  
	
		LjGrvLog(,"STBTEF - Valida se nao esta vazio os valores cViacliente e cViaCaixa para impressao")
		LjGrvLog(,"STBTEF - oRetTran:oRetorno:cViacliente",oRetTran:oRetorno:cViacliente)
		LjGrvLog(,"STBTEF - oRetTran:oRetorno:cViaCaixa",oRetTran:oRetorno:cViaCaixa)
		
		If !Empty(oRetTran:oRetorno:cViacliente) .OR. !Empty(oRetTran:oRetorno:cViaCaixa)
			
			LjGrvLog(,"STBTEF - Prepara para imprimir")
			LjGrvLog(,"STBTEF - oRetTran:oRetorno:oViaCaixa",oRetTran:oRetorno:oViaCaixa)
			LjGrvLog(,"STBTEF - oRetTran:oRetorno:oViaCliente",oRetTran:oRetorno:oViaCliente)
				
			oObjTEF:Cupom():Inserir("G"	,	oRetTran:oRetorno:oViaCaixa	, oRetTran:oRetorno:oViaCliente	, "A"	,;
		   							   ""	,		""							, oRetTran:nValor					, 1		,;
										0	)
		       
		   If oObjTEF:Cupom():Imprimir(,lSTDSatRecovery)
		      	oObjTEF:Confirmar()
		   Else
		   		//Para transacoes administrativas de cancelamento tem q reimprimir o ultimo  
		   		//comprovante em caso de erro de impressao e confirmar a transacao mesmo com erro de impressao.
		   		If !Empty(oRetTran:oRetorno:cDocCanc) .or. lMobile
		   			oObjTEF:Confirmar()
					STFMessage("TEF", "POPUP", STR0001 )//"Transação TEF comfirmada. Favor reimprimir ultimo comprovante."
					STFShowMessage( "TEF")			 	
				Else		
			      	oObjTEF:Desfazer()
			      	STFMessage("TEF", "POPUP", STR0002 )  //"Transação não foi efetuada. Favor reter o cupom."
					STFShowMessage( "TEF")	
				EndIf	
		   EndIf
		   
		Else
			
			//Confirma transacoes OK que nao tem impressao
			oObjTEF:Confirmar()
		   
		EndIf   
	
	Else
		oObjTEF:Desfazer()
	EndIf 

	oRetTran 	:= FreeObj(oRetTran)
Else

	If !oObjTEF:lAtivo 
		STFMessage("TEF", "ALERT", STR0004 )//"TEF não está ativo."
		STFShowMessage( "TEF")
		LjGrvLog( "STBTEF" , STR0004 )
	Else
		STFMessage("TEF", "ALERT", STR0003 )//"TEF não configurado para a estação."
		STFShowMessage( "TEF")
		LjGrvLog( "STBTEF" , STR0003 )//"TEF não configurado para a estação."
	EndIf	 	
	
EndIf	       

//Seta a quantidade de cartoes da venda para zero
//usado na homologacao TEF
STISetUsedCard()

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} STBVldParc
Funcao de validacao da Qtde de parcelas informada na tela do TEF.

@param      	
@author  Varejo
@version P12
@since   02/04/2015
@return  .T. se a parcela digitada for válida / .F. Se a parcela digitada NÃO for válida.
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBVldParc( cGetValue, cAdmFin, cRede, cTpCartao )
Local lRet 	:= .T.

If ExistBlock("STTefPar")
	lRet := ExecBlock("STTefPar",.F.,.F.,{cGetValue, cAdmFin, cRede, cTpCartao})
	
	If ValType(lRet) <> "L"
		MsgStop("Retorno inválido no Ponto de Entrada 'STTefPar'. Informe ao administrador do sistema.")
		lRet := .T. //Caso o tipo de retorno venha inválido por erro de programação da customização, força o retorno .T. (true)
	EndIf
Endif

Return lRet