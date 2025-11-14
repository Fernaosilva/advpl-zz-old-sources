#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} RhContExt( cCNPJ )
- Bloqueio de acesso às rotinas anuais através do CNPJ. 
@Type Function
@author:	Oswaldo Leite	
@param: cCNPJ - CNPJ da empresa utilizada.
@version 1.0
@return lRetorno - Verdadeiro se CNPJ está autorizado a utilizar a rotina.
/*/
Function RhContExt( cCNPJ )

Local aCNPJ		:= {}					// Array com os CNPJs com contrato extendido
Local nPos		:= 0					// Posicao do array de CNPJs
Local lRetorno 	:= .F.					// Retorno da funcao
Local cCodCNPJ	:= Left( cCNPJ, 8 )		// Considera apenas os 8 primeiros digitos do CNPJ, que é o codigo de inscricao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona no array os CNPJs que estao em Regime Especial³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   

//TOTVS
aAdd( aCNPJ, { "53113791" } )

//AVIBRAS - 12.1.14
aAdd( aCNPJ, { "60181468" } )
aAdd( aCNPJ, { "59814046" } )
aAdd( aCNPJ, { "43268960" } )
aAdd( aCNPJ, { "50459080" } )
aAdd( aCNPJ, { "00435091" } )
aAdd( aCNPJ, { "49531536" } )
aAdd( aCNPJ, { "71855340" } )
aAdd( aCNPJ, { "47897731" } )
aAdd( aCNPJ, { "55574503" } )
aAdd( aCNPJ, { "56755184" } )
aAdd( aCNPJ, { "53350526" } )


//EMATER-EMP.ASSIST.TECNICA EST. MG
aAdd( aCNPJ, { "19198118" } )

//SEST SERVICO SOCIAL DO TRANSPORTE/Serviço Nacional de Aprendizagem do Transporte (SEST / SENAT)
aAdd( aCNPJ, { "73471963" } )
aAdd( aCNPJ, { "73471989" } )

//EMPRESA DE TECNOLOGIA E INFORMACOES DA PREVIDENCIA SOCIAL DATAPREV
aAdd( aCNPJ, { "42422253" } )

//EMPRESA DE TECNOLOGIA DA INFORMACAO E COMUNICACAO DO MUNICIPIO DE SAO PAULO - PRODAM-SP AS
aAdd( aCNPJ, { "43076702" } )

//FEDERACAO DAS INDUSTRIAS DO ESTADO DE SAO PAULO - TEZBIV
aAdd( aCNPJ, { "62225933" } )
aAdd( aCNPJ, { "61029427" } )

//BRASPE
aAdd( aCNPJ, { "01019747" } )
aAdd( aCNPJ, { "16850970" } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica no array de CNPJs se o CNPJ passado como     ³
//³parametro tem contrato extendido.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPos := aScan( aCNPJ, { |x| x[1] == cCodCNPJ } )

If nPos > 0
   lRetorno := .T.				//O CNPJ pode gerar arquivo magnetico
Else
	lRetorno := .F.				//O CNPJ nao pode gerar arquivo magnetico	
Endif 

Return( lRetorno )
