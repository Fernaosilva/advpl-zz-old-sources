#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} STBValOpCash
Valida se o caixa ja esta aberto, caso não esteja, libera o usuario
para abertura do caixa, caso contrario bloqueia  

@param 	
@author  	Varejo
@version 	P11.8
@since   	04/04/2012
@return  	cChave - Retorna a chave da SLW
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBValOpCash()

Local cChave		:= ""								//Recebe a chave da SLW que esta pendente
Local aId			:= STBInfoEst( 1, .F., .T. )	//Array com informacoes da SLG
Local cNumMov		:= AllTrim(STDNumMov()) 			//Retorno o numero do movimento atual
Local uRet			:= Nil								//Retorno da funcao LjUltMovAb


LjGrvLog( "Abertura de caixa", "[STBValOpCash] - Inicio da consultando abertura de caixa na retaguarda...", FWTimeStamp(2) )  //Gera LOG

lContinue := STBRemoteExecute(	"LjUltMovAb"					,;
									{2,aId[1][1],"","","",.T.}	,;
									Nil								,;
									.F. 							,;
									@uRet			 				)

LjGrvLog( "Abertura de caixa", "[STBValOpCash] - Fim da consultando abertura de caixa na retaguarda...", FWTimeStamp(2) )  //Gera LOG
LjGrvLog( "Abertura de caixa", "[STBValOpCash] - Resultado da consulta de abertura de caixa na retaguarda (" + Iif(lContinue,"SUCESSO","FALHA")+") - retorno:", uRet)  //Gera LOG

cChave := uRet

If lContinue

	If Empty(cChave)
	
		//Executa a função no PDV
		If Empty(cNumMov)

			cChave := STDUtMovAb(2,aId[1][1],"","","",.T.)	

			LjGrvLog( "Abertura de caixa", "[STBValOpCash] - Consultando abertura de caixa no pdv. Chave:", cChave)  //Gera LOG
		EndIf
	
	EndIf

EndIf

Return cChave