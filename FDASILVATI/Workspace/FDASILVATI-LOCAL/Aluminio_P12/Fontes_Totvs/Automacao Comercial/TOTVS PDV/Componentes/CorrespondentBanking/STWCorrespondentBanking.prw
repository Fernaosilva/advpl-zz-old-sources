#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STWCORRESPONDENTBANKING.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} STWCorBank
Correspondente bancario. 
Responsavel por pagamento e extorno de contas ultilizando funcoes TEF 2.0

@param   oNewTEF 		Objeto TEF	
@author  	Varejo
@version 	P11.8
@since   	15/05/2012
@return  	Nil
@obs     	
@sample
/*/
//-------------------------------------------------------------------
Function STWCorBank( oNewTEF )

Local oDados 				:= Nil												//Instancia da classe de correspondente bancario
Local oRetTran			:= Nil												//Retorno da transacao 
Local aRet				:= {}												//Retorno da funcao
Local cStation			:= STFGetStat("CODIGO")                    //Codigo da estacao atual
Local cNumCup				:= space(STBLenReceipt())						//Numero do Cupom
Local cSimbCoin			:= ""												//Simbolo da moeda do pagamento
Local nDecimais 			:= 0   											//Decimais
Local aDados				:= {}               							//Array de dados

Default oNewTEF			:= Nil

If oNewTEF == Nil
	oNewTef		:= LJC_TEF():New(cStation) 
EndIf

If Type("nMoedaCor") <> "U"
	nDecimais  	:= MsDecimais(nMoedaCor)
Else
	nDecimais  	:= MsDecimais(1)
EndIf


aDados := {cNumCup, Nil}
aRet 	:= 	STFFireEvent(	ProcName(0)				,;		// Nome do processo
							"STGetReceipt"			,;		// Nome do evento
							aDados )

If Len(aRet) == 0 .OR. aRet[1] <> 0 .OR. Len(aDados) == 0      
   	MsgStop( STR0001 , "STGetReceipt" )    //"Falha na obtenção do cupom"
Else
	
	cNumCup 	:= aDados[1]
	oDados 	:= LJCDadosTransacaoCB():New( 0, Val(cNumCup)+1, Date(), Time())	
	
	oRetTran := oNewTef:CorrespBanc():EfetuaPgto(oDados) 
	
	
	If oRetTran:oRetorno:lTransOk
	
		// Pega pagamento utilizado 
		cSimbCoin :=	oNewTef:OCONFIG:OCB:OTRANSSITEF:CSIMBMOEDA
	
		//retorna a forma do CB bancario
			
		oNewTef:Cupom():Inserir(	"V"									,;
									oRetTran:oRetorno:oViaCaixa		,;
									oRetTran:oRetorno:oViaCliente	,;
									"B"									,;
			   				   		oNewTef:CorrespBanc():GetTotalizador(),;
			   				   		oNewTef:CorrespBanc():GetFormaPg(),;
			   				   		oRetTran:oRetorno:nVlrTotCB		,;
			   				   		1									,;
									0									) 
									
		If oNewTEF:Cupom():Imprimir()
			
			// Confirma transacao
			oNewTEF:Confirmar()  
			//Gravacao da transacao
			STBRecCorBank( oRetTran:oRetorno , cSimbCoin , AllTrim(Str(Val(cNumCup)+1)))
			
		Else 
			oNewTEF:Desfazer()
		EndIf	
		
	Else
		STFMessage("STCorBank","STOP", STR0002)	//"Atencao, Nao foi possivel realizar a transacao com correspondente bancario"
		STFShowMessage("STCorBank")	
	EndIf		

EndIf

FreeObj(oDados)
If ValType(oRetTran) == "O"
	FreeObj(oRetTran)
EndIf

Return Nil


