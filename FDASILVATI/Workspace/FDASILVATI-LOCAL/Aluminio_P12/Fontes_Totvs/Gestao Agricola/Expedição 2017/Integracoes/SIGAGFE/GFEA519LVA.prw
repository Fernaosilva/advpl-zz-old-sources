#include 'protheus.ch'
#include "GFEA519LVA.ch"
#include 'parmtype.ch'
#Include 'FWMVCDef.ch'


/* Função para executar bloco cadastrado na pergunta 
  Chamada ao alterar resposta movto x pto controle x pergunta - GX5_RESPOS
  grava parametros identicadores da gx5 aParam para gerar NJS
  executar bloco cadastrado na pergunta GVG_CODBLK se houver ação a ser tomada conforme 
  GVH_CODBLT //1-Não,2-Opc,3-Obrig
@param:     	oModel	    Recebe o oMOdel principal
@return:    .t.
@author:    Equipe AgroIndustria
@since:     01/2017
@Uso:       GFEA519B */

Function GFEA519LVA(oModelGX5)	
	Local cPtoCtl := oModelGX5:GetValue("GX5_CDPTCT")
	Local cPerg   := oModelGX5:GetValue("GX5_CDPERG")
	Local cResp   := oModelGX5:GetValue("GX5_RESPOS")   
	Local lRet    := .T.
	Local lReFnc 
	Private aParam 

	IF TYPE('M->GX5_RESPOS') == 'C'
	
		If M->GX5_RESPOS <> cResp //Alterou o conteúdo
			
			cExec := Posicione('GVH',1,xFilial('GVH') + cPerg + cPtoCtl ,'GVH_CODBLT') //1-Não,2-Opc,3-Obrig
			cAcao := Posicione('GVG',1,xFilial('GVG') + cPerg ,'GVG_CODBLK')
			aParam := {oModelGX5:GetValue("GX5_FILIAL"),oModelGX5:GetValue("GX5_NRMOV"),cPtoCtl,oModelGX5:GetValue("GX5_SEQ"),cPerg,M->GX5_RESPOS}	
			
			If cExec >= '2' .and. !empty(cAcao)
			
				If MsgYesNo(STR0001) //"Item possui ação relacionada. Deseja executar?"
					lReFnc := GFE519BLK(cAcao)
					If !lReFnc
						lRet := .F.
						Help( ,, STR0002,, STR0003, 1, 0) //AJUDA,'Retorno da ação relacionada não permite alteração de valor'                                                                                                                                                                                                                                                                                                                                                                                                                                                        
					EndIf
				Else
					IF cExec == '3'
						 lRet := .F.
						 Help( ,, STR0002,, STR0004, 1, 0) //'Valor deve ser alterado através da Ação Relacionada'
					EndIf
				EndIF
				
			EndIf
		EndIF
	EndIf

	
Return lRet


/* Função para executar  bloco cadastrado na pergunta 
@param:     
@return:    .t.
@author:    Equipe AgroIndustria
@since:     01/2017
@Uso:       GFEA519LVA */
Function GFE519BLK(cExecBlk)
      
      Local uRetExBlk   := NIL
      Local bExecBlk    := Nil
            
      If (("{" $ cExecBlk) .AND. ("}" $ cExecBlk) .AND. ("|" $ cExecBlk))
         cExecBlk := AllTrim(cExecBlk)
      Else
         cExecBlk := "{ || "+ IIf(Empty(cExecBlk),".T.",AllTrim( cExecBlk)) +" }"
      EndIf
      
      bExecBlk    := &( cExecBlk )
      uRetExBlk := Eval( bExecBlk, aParam )
      	
Return uRetExBlk

