#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

/*************************************************************/
Web Function PWSA001()

Local cHtml := ""

WEB EXTENDED INIT cHtml

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SESSION PARA VERIFICAR QUAL O TIPO DE TELA QUE SERA MOSTRADA  |
//³ PDP=PLANO DE DESENVOLVIMENTO PESSOAL; PM=PLANO DE METAS		  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
HttpSession->cTipoPlano := "PM"


//PARAMETRO QUE VERIFICA SE APROVACAO DE VERSAO PODE FUNCIONAR OU NAO
//SE RETORNO DO PARAMETRO VIER EM BRANCO, FUNCIONA NORMALMENTE A VERSAO
//CASO CONTRARIO, NAO EXISTIRAO APROVACOES DE VERSAO.
If oParam:GETPARAM( "MSALPHA", "MV_APRVPM" )
	HttpSession->cAprvPm := oParam:cGETPARAMRESULT
Else                     
	HttpSession->cAprvPm := ""
EndIf  


                             
cHtml += ExecInPage( "PWSA001" )

WEB EXTENDED END

Return cHtml