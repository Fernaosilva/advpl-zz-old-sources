#include 'protheus.ch'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSCENTEMAIL

Funcao generica para incluir historico da mudanca do status do compromisso 

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSCENTEMAIL()

//B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_STATUS
B3D->(dbSetOrder(2))
//Percorro todas as obrigações
If B3A->(MsSeek(xFilial("B3A")))
	Do While !B3A->(Eof()) 
		//Busco os compromissos que estão pendentes de envio (criticados ou não) e vejo se já devo mandar email de aviso de vcto
		//Aproveito para mandar o email dos compromissos criticados e os prontos para envio
		If B3D->(MsSeek(xFilial("B3D")+B3A->(B3A_CODOPE+B3A_CODIGO) ))
			Do While !B3D->(Eof()) .AND. B3D->(B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI)==xFilial("B3D")+B3A->(B3A_CODOPE+B3A_CODIGO);
									.AND. B3D->B3D_STATUS <= "3" 
				cDiasVcto := B3D->B3D_VCTO - dDataBase 
				PLCOMPENV(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,B3D->B3D_STATUS,ALLTRIM(B3A->B3A_DESCRI) + " - " + B3D->B3D_REFERE,cDiasVcto)
				B3D->(DbSkip())
			EndDo
		EndIf
		//Agora olho só os compromissos que tiveram críticas da ANS
		If B3D->(MsSeek(xFilial("B3D")+B3A->(B3A_CODOPE+B3A_CODIGO)+"5" ))
			Do While !B3D->(Eof()) .AND. B3D->(B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_STATUS)==xFilial("B3D")+B3A->(B3A_CODOPE+B3A_CODIGO+"5")
				//Enviar email de compromisso pronto para envio
				cDiasVcto := B3D->B3D_VCTO - dDataBase 
				PLCOMPENV(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,B3D->B3D_STATUS,ALLTRIM(B3A->B3A_DESCRI) + " - " + B3D->B3D_REFERE,cDiasVcto)
				B3D->(DbSkip())
			EndDo
		EndIf
		B3A->(DbSkip())
	EndDo
EndIf
	
Return 
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLCOMPENV

Funcao generica para incluir historico da mudanca do status do compromisso

@param cCodOpe		Numero de registro da operadora na ANS
@param cCodObri		Chave da obrigacao
@param cAno			Ano do compromisso
@param cCodComp		Chave do compromisso
@param cStatus		Status atual do compromisso
@param cDesc		Descricao / nome do compromisso
@param cDiasVcto	Dias para o vencimento

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLCOMPENV(cCodOpe,cCodObri,cAno,cCodComp,cStatus,cDesc,cDiasVcto)
Local cRemet		:= ""
Local cDestino		:= ""
Local cAssunto		:= "Report Central de Obrigações"
Local cBody			:= ""
DEFAULT cDiasVcto	:= 0
DEFAULT cDesc		:= ""

B3E->(dbSetOrder(1)) //B3E_FILIAL+B3E_CODOPE+B3E_CDOBRI+B3E_ANO+B3E_CDCOMP
//Posiciona na tabela de Contatos
If B3E->(MsSeek(xFilial("B3E")+cCodOpe+cCodObri+cAno+cCodComp ))
	Do While !B3E->(Eof()) .AND. B3E->(B3E_FILIAL+B3E_CODOPE+B3E_CDOBRI+B3E_ANO+B3E_CDCOMP)==xFilial("B3E")+cCodOpe+cCodObri+cAno+cCodComp

		cDestino += AllTrim(B3E->B3E_EMAIL) + ";"
		B3E->(dbSkip())
	EndDo
EndIf
//Posiciona na tabela da Operadora
//e retorna o email da operadora
BA0->(DbSetOrder(5))
If BA0->(MsSeek(xFilial("BA0")+cCodOpe) )
	cRemet := AllTrim(BA0->BA0_EMAIL)
EndIf
If cDestino <> ""
	cBody := "Prezado(a), <br><br>" 
	cBody := "O Compromisso " + cDesc + ": "
		
	Do Case
		Case cStatus == "2"
			cBody += "<br>- Possui críticas no processamento. Acesse a Central de Obrigações para mais detalhes."
		Case cStatus == "3"
			cBody += "<br>- Está pronto para o envio. Acesse a Central de Obrigações para gerar o arquivo XML."
		Case cStatus == "5"
			cBody += "<br>- Foi criticado pela ANS, providencie a correção e reenvio."
	End Case

	If cDiasVcto > 0
		cBody += "<br>- Vencerá em " + Alltrim(str(cDiasVcto)) + ". Providencie o envio do arquivo até a data estipulada pela ANS."
	ElseIf cDiasVcto == 0
		cBody += "<br>- Vence hoje. Providencie o envio do arquivo."
	ElseIf cDiasVcto < 0
		cBody += "<br>- Está vencido há " + Alltrim(str(abs(cDiasVcto))) + " dias. Providencie o envio do arquivo o mais breve possível."
	EndIf
	

	aCposEDataWF := {{"TEXTO",cBody}}
	PlsWFProc( "000001", "WF_Central_Obrigacoes" , cAssunto, "", cDestino,"" ,SuperGetMv("MV_RSPCMAIL",,"") ,"\workflow\WfRecCentralObrig.html" , aCposEDataWF , , ) //"WF - Recurso de glosa"
EndIf

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SchedDef

Funcao criada para definir o pergunte do schedule

@return aParam		Parametros para a pergunta do schedule 

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SchedDef()
Local aOrdem := {}
Local aParam := {}

aParam := { "P",;
			"PARAMDEF",;
			,;
			aOrdem,;
			""}

Return aParam