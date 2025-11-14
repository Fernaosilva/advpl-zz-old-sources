#Include "Protheus.ch"

/*
============================================================================================
Programa.:              MATI681INT
Autor....:              Fernando Silva
Data.....:              15/08/2019
Descricao / Objetivo:   PE na integração de XML de apontamento
Doc. Origem:               
Solicitante:            Cliente doremus
Uso......:              Atualização de empenhos sem apontamento de produção
Obs......:              Objetivo: Atualizar empenho sem a finalização do processo produtivo
============================================================================================
*/
User Function MATI681INT()

	Local aRet	:= {}

    //Private oXML      := ParamIXB 

    ConOut("MATI681INT")
	If FindFunction("U_CMVPCP11")
		ConOut("MATI681INT - U_CMVPCP11 - "+DTOC(Date()) + " - " + Time())
		aRet := U_CMVPCP11(oXML)
	Else
		ConOut("MATI681INT - SEM U_CMVPCP11")
	    aAdd(aRet, .T.) // Irá executar a rotina padrão
	    aAdd(aRet, .T.) // XML importado com sucesso
	    aAdd(aRet, " ") // Como não houve erro, o terceiro parâmetro deve estar em branco.
	Endif		

Return aRet
