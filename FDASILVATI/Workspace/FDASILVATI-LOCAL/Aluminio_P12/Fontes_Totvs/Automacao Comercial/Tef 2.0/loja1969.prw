#INCLUDE "PROTHEUS.CH"  
#INCLUDE "MSOBJECT.CH"
#INCLUDE "DEFTEF.CH" 
#DEFINE PG_ARQUIVO "pgncncnf.001"         

Function LOJA1969 ; Return  // "dummy" function - Internal Use  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออัอออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJCTransPayGoMbl บAutorณVENDAS CRM     บ Data ณ  26/02/16   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออฯอออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณResponsavel em processar as informacoes comuns das          บฑฑ 
ฑฑบ          ณtransacoes de tef.                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿     
*/
Class LJCTransPayGoMbl

	Data oCliPgMbl					//Objeto do tipo LJCComClisitef
	Data cSimbMoeda                 //Simbolo da moeda corrente
	
	Method New()
	Method TratarRet()
    Method Confirmar()
    Method Desfazer()
	Method CarregCup()
	Method TratPad()
	Method ConfPend()

EndClass         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNew          บAutor  ณVendas CRM       บ Data ณ  26/02/16   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodo construtor da classe LJCTransPayGoMbl.               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method New(oCliPgMbl) Class LJCTransPayGoMbl

	Default oCliPgMbl := NIl

	Self:oCliPgMbl := oCliPgMbl
    
	Self:cSimbMoeda := SuperGetMV("MV_SIMB1") + " "

Return Self

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNew          บAutor  ณVendas CRM       บ Data ณ  26/02/16   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTrata e cria os objetos de retorno para cada tipo de        บฑฑ
ฑฑบ          ณoperacao sitef                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method TratarRet(oDadosTran, cFuncao) Class LJCTransPayGoMbl
	
		Local oRetSitef := Nil				//Objeto do tipo LJCRetornoSitef	
		
		Default cFuncao := "ADMINISTRATIVA"
		Default oDadosTran := NIL
			
		Do Case
		
			Case cFuncao = "VENDA"
				 
				 //Cria o objeto de retorno para cartao
				 oDadosTran:oRetorno := LJCRetTransacaoCCCD():New()
				 
				 //Alimenta os dados padrao do retorno
				 Self:TratPad(@oDadosTran, @oRetSitef)
				 
				oDadosTran:oRetorno:cAdmFin		:= oRetSitef:cAdmFin 
				oDadosTran:oRetorno:lJurosLoja	:= oRetSitef:lJurosLoja			        
	   			oDadosTran:oRetorno:cParcTEF	:= IIF( oRetSitef:lJurosLoja, "0","1")+StrZero(oRetSitef:nParcelas,2)
	   			oDadosTran:oRetorno:cTipCart    := oRetSitef:cInstit
	   			oDadosTran:oRetorno:aAdmin		:= aClone( oRetSitef:aAdmin ) 
	   			oDadosTran:oRetorno:nParcs		:= oRetSitef:nParcelas 
	   			
	   			oDadosTran:oRetorno:cFormaPgto := oRetSitef:cFormaPgto
	   			

			
			Case cFuncao = "ADMINISTRATIVA"
		    	
		    	//Cria o objeto de retorno para funcoes administrativa
				 oDadosTran:oRetorno := LJCRetTransacaoADM():New()
				 
				 //Alimenta os dados padrao do retorno
				 Self:TratPad(@oDadosTran, @oRetSitef)
		    	
		EndCase

Return oDadosTran

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTratPad      บAutor  ณVendas CRM       บ Data ณ  26/02/16   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTrata o retorno padrao das transacoes PAY&GO		          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method TratPad(oDadosTran, oRetSitef) Class LJCTransPayGoMbl

	Default oDadosTran := NIL
	Default oRetSitef := NIL

	//Armazena o retorno do SITEF
	oRetSitef := Self:oCliPgMbl:GetRetorno() 	
	
	oDadosTran:oRetorno:oViaCaixa	:= Self:CarregCup(oRetSitef:cViaCaixa)
	oDadosTran:oRetorno:oViaCliente	:= Self:CarregCup(oRetSitef:cViaCliente)
	oDadosTran:oRetorno:lTransOK	:= oRetSitef:lTransOK
	oDadosTran:oRetorno:dData		:= oRetSitef:dData
	oDadosTran:oRetorno:cHora		:= oRetSitef:cHora
    oDadosTran:oRetorno:cAutoriz	:= oRetSitef:cCodAuto
	oDadosTran:oRetorno:cViaCaixa	:= oRetSitef:cViaCaixa
	oDadosTran:oRetorno:cViaCliente	:= oRetSitef:cViaCliente  
   
	oDadosTran:oRetorno:cNsu		:= oRetSitef:cNsuSitef
	oDadosTran:oRetorno:cRede		:= oRetSitef:cRede 
	oDadosTran:oRetorno:cNsuAutor   := oRetSitef:cNsuAuto

	oDadosTran:oRetorno:cDocCanc    := oRetSitef:cDocCanRei
	oDadosTran:oRetorno:dDataCanc   := oRetSitef:dDataCanRei
	oDadosTran:oRetorno:lPendente   := oRetSitef:lPendente
	
	If SuperGetMV("MV_LJHMTEF", ,.F.) 
	//Somente alimenta variแveis de saque e desconto se for homologa็ใo TEF
	//TO DO: Tratar movimenta็ใo financeira SL4/SE5 quando for saque/desconto

		oDadosTran:oRetorno:nVlrSaque		:= oRetSitef:nVlrSaque
		oDadosTran:oRetorno:nVlrVndcDesc	:= oRetSitef:nVlrVndcDesc
		oDadosTran:oRetorno:nVlrDescTEF		:= oRetSitef:nVlrDescTEF
	
	EndIf
	
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCarregCup    บAutor  ณVendas CRM       บ Data ณ  26/02/16   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega o cupom do SITEF no objeto LJCList		          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method CarregCup(cRetCupom) Class LJCTransPayGoMbl
	
	Local oCupom 	:= LJCList():New()							//Objeto do tipo LJCList para armazenar o espelho do cupom de TEF
	Local cDelimit 	:= CHR(10)									//Delimitador
	Local lLoop		:= .T.                 						//Variavel auxiliar utilizada no while
	Local nPos		:= 0				   						//Variavel auxiliar que guarda a posicao do delimitador na string
	Local cAux		:= ""										//Variavel auxiliar que guarda linha do cupom
	Local nTam   := Len(cDelimit)
	
	Default cRetCupom := ""
			
	//Retira o delimitador do inicio da string
	If Left(cRetCupom, nTam) == cDelimit
		cRetCupom := Substr(cRetCupom, nTam+1)
	EndIf

	//Retira o delimitador do fim da string
	If Right(cRetCupom, nTam) == cDelimit
		cRetCupom := Substr(cRetCupom, 1, Len(cRetCupom) - nTam)
	EndIf
    	
	While lLoop
	    //Procura o delimitador na string
		nPos := At(cDelimit, cRetCupom)
	    
	    //Verifica se encontrou o delimitador
		If nPos > 0 
			cAux := Substr(cRetCupom, 1, nPos-1)
			cRetCupom := Substr(cRetCupom, nPos + nTam)
			
			
			If cAux != cDelimit //.AND. cAux != CHR(13)// .AND. cAux != CHR(10)
				oCupom:Add(cAux)
			Endif
		Else
			If !Empty(cRetCupom)
				oCupom:Add(cRetCupom)
			EndIf
			
			lLoop := .F.
		EndIf
	End    
	
Return oCupom

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |Confirmar    บAutor  ณVendas CRM       บ Data ณ  26/02/16   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConfirmar as operacoes pendentes.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method Confirmar(oTransacao) Class LJCTransPayGoMbl 
	
	Local nCount := 0				//Variavel auxiliar contador
	Local lRet   := .T.
	Local oArqDes			:= LJCArquivo():New("" + PG_ARQUIVO) 
	
	
	Default oTransacao := NIL
		
	For nCount := oTransacao:Count() To 1 STEP -1
	    //Seta a transacao
	    If oTransacao:Elements(nCount):lPendente
			LjGrvLog( "Funcoes - Credito", "Antes adicionar na cole็ใo" + cValtoChar(oTransacao:Elements(nCount):lPendente), oTransacao )  //Gera LOG					
	
			Self:oCliPgMbl:SetTrans(oTransacao:Elements(nCount))
		    //Confirma a transacao
			lRet := lRet .AND. Self:oCliPgMbl:FinTrans(1)
		EndIf
		
		//Exit
	Next
	
	If lRet
		If oArqDes:Existe()  
			oArqDes:Apagar()
		EndIf
	EndIf
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |Desfazer     บAutor  ณVendas CRM       บ Data ณ  26/02/16   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDesfaz as operacoes pendentes.                    		  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method Desfazer(oTransacao) Class LJCTransPayGoMbl 
   	
	Local nCount := 0				//Variavel auxiliar contador
	Local oArqDes			:= LJCArquivo():New("" + PG_ARQUIVO) 	
	Local lRet				:= .T. //Transacao desfeita

	Default oTransacao := NIL
	
	For nCount := oTransacao:Count() To 1 STEP -1
	    //Seta a transacao
		Self:oCliPgMbl:SetTrans(oTransacao:Elements(nCount))
	    //Desfaz a transacao
		lRet := lRet .AND. Self:oCliPgMbl:FinTrans(0)
		//Exit
		sleep(1000)
	Next
	
	If lRet
		If oArqDes:Existe()  
			oArqDes:Apagar()
		EndIf 
	EndIf  	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |ConfPend     บAutor  ณVendas CRM       บ Data ณ  26/02/16   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConfirma as operacoes pendentes.                    		  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Method ConfPend(oTransacao) Class LJCTransPayGoMbl 
   	
	Local nCount := 0				//Variavel auxiliar contador
	Local lRet := .T.				//Retorno da rotina

	Default oTransacao := NIL
		
	For nCount := oTransacao:Count() To 1 STEP -1
	    //Desfaz a transacao
		If oTransacao:Elements(nCount):lPendente
			Self:oCliPgMbl:SetTrans(oTransacao:Elements(nCount))
			
			If Self:oCliPgMbl:ConfPend()
				oTransacao:Elements(nCount):lPendente := .f.

			Else
				lRet := .F.
				Exit
			EndIf
		
		EndIf
	 		
	Next
   	
Return lRet
