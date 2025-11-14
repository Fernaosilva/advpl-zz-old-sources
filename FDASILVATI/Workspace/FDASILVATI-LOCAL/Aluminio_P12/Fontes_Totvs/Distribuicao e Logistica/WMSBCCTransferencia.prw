#Include "Totvs.ch"  
#Include "WMSBCCTransferencia.ch"
#Define CLRF  Chr(13)+Chr(10)
#Define RELDETEST 9
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0008
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0008()
Return Nil
//---------------------------------------------
/*/{Protheus.doc} WMSBCCTransferencia
Classe para analise e geração dos movimentos de transferência
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
CLASS WMSBCCTransferencia FROM WMSDTCMovimentosServicoArmazem
	// Declaração dos Métodos da Classe
	METHOD New() CONSTRUCTOR
	METHOD SetOrdServ(nRecnoDCF)
	METHOD ExecFuncao()
	METHOD VldGeracao()
	METHOD ProcEstFis() 
	METHOD Destroy()
ENDCLASS

METHOD New() CLASS WMSBCCTransferencia	
	_Super:New()
Return

METHOD SetOrdServ(nRecnoDCF) CLASS WMSBCCTransferencia
	Self:oOrdServ:GoToDCF(nRecnoDCF)
	// Carrega dados endereço origem
	Self:oMovEndOri:SetArmazem(Self:oOrdServ:oOrdEndOri:GetArmazem())
	Self:oMovEndOri:SetEnder(Self:oOrdServ:oOrdEndOri:GetEnder())
	Self:oMovEndOri:LoadData()
	Self:oMovEndOri:ExceptEnd()
	// Carrega dados endereço destino
	Self:oMovEndDes:SetArmazem(Self:oOrdServ:oOrdEndDes:GetArmazem())
	Self:oMovEndDes:SetEnder(Self:oOrdServ:oOrdEndDes:GetEnder())
	Self:oMovEndDes:LoadData()	
	Self:oMovEndDes:ExceptEnd()
Return

METHOD Destroy() CLASS WMSBCCTransferencia
	FreeObj(Self)
Return

METHOD ExecFuncao() CLASS WMSBCCTransferencia
Local lRet    := .T.
	If Self:VldGeracao()
		lRet := Self:ProcEstFis()
	Else
		lRet := .F.
	EndIf
Return lRet

METHOD VldGeracao() CLASS WMSBCCTransferencia
Local aAreaAnt := GetArea()
Local lRet     := .T.
	
	If Empty(Self:oOrdServ:GetDocto())
		Self:cErro := STR0007 // Número do documento de transferência não informado!
		lRet := .F.
	EndIf
	
	If lRet .And. Empty(Self:oMovServic:GetServico())
		Self:cErro := STR0003 //Não foi informado um serviço de transferência
		lRet := .F.
	EndIf
	
	If lRet
		If Self:oMovServic:LoadData()
			If !Self:oMovServic:ChkTransf() .And. !((Self:oMovServic:ChkSepara() .And. !Empty(Self:oMovEndOri:GetEnder())) .Or. (Self:oMovServic:ChkRecebi() .And. !Empty(Self:oMovEndDes:GetEnder())))
				Self:cErro := STR0006 //Somente serviços WMS de transferência podem ser utilizados!
				lRet := .F.
			EndIf
		Else
			Self:cErro := STR0004 //Informe um serviço de transferência!
			lRet := .F.
		EndIf
	EndIf
	
	If lRet
		Self:oMovPrdLot:LoadData()
		lRet := Self:ChkEndOri(.T.)
		If lRet
			lRet := Self:ChkEndDes(.T.)
		EndIf
	EndIf
	RestArea(aAreaAnt)	
Return lRet

METHOD ProcEstFis() CLASS WMSBCCTransferencia
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local nCapEnder  := 0
Local nQtdNorma  := 0
Local nQtdEnd    := 0
	nCapEnder := DLQtdNorma(Self:oMovPrdLot:GetProduto(),Self:oMovEndDes:GetArmazem(),Self:oMovEndDes:GetEstFis(),/*cDesUni*/,.T.,Self:oMovEndDes:GetEnder()) //Considerar a qtd pelo nr de unitizadores
	// Se não utiliza percentual de ocupação utiliza a norma da estrutura, senão calcula a do endereço
	nQtdNorma := DLQtdNorma(Self:oMovPrdLot:GetProduto(), Self:oMovEndDes:GetArmazem(), Self:oMovEndDes:GetEstFis(), /*cDesUni*/, .F., Self:oMovEndDes:GetEnder()) //Considerar somente a norma
	// Verifica se a Atividade utiliza Radio Frequencia
	// Carregas as exceções das atividades no destino
	Self:oMovEndDes:ExceptEnd()	
	If QtdComp(nCapEnder) == QtdComp(0)
		lRet := .F.
		Self:cErro := STR0001 // Capacidade do endereço destino não cadastrada!
	EndIf	
	If QtdComp(nQtdNorma) == QtdComp(0)
		lRet := .F.
		Self:cErro := STR0002 // Norma do endereço destino não cadastrada!
	EndIf
	// Atividades do pedido
	If Self:oOrdServ:GetOrigem() == 'SC9'
		//Liberação do pedido
		Self:SetLibPed(Self:oMovServic:GetLibPed())
		// Servico monta volume
		Self:cMntVol  := IIf(Empty(Self:oMovServic:GetMntVol()),"0",Self:oMovServic:GetMntVol())				
		// Servico Distribui Separação
		Self:cDisSep  := IIf(Empty(Self:oMovServic:GetDisSep()),"2",Self:oMovServic:GetDisSep())
	EndIf
	// Atividades da requisição
	If Self:oOrdServ:GetOrigem() == 'DH1'
		// Baixa estoque movimento interno de requisição
		Self:cBxEsto  := IIf(Empty(Self:oMovServic:GetBxEsto()),"2",Self:oMovServic:GetBxEsto())
	EndIf			
	Do While lRet .And. Self:nQuant > 0 
		nQtdEnd   := Min(Self:nQuant,nCapEnder)			
		// Enquanto for maior que zero, vai endereçando a quantidade de uma norma ou o restante
		Do While lRet .And. QtdComp(nQtdEnd) > QtdComp(0)
			// Status Movimento
			Self:cStatus := IIf(Self:oMovServic:GetBlqSrv() == "1","2","4")		
			Self:nQtdMovto := Min(nQtdEnd,nQtdNorma)
			nQtdEnd  -= Self:nQtdMovto
			Self:nQuant -= Self:nQtdMovto
			// Gera a movimentação de estoque por endereco			
			If Self:oOrdServ:ChkDistr()
				If !Self:MakeInput()
					lRet := .F.
				EndIf
			EndIf			
			// Gera a movimentação de estoque por endereco
			If !Self:AssignD12()
				lRet := .F.
			EndIf
		EndDo
	EndDo
	RestArea(aAreaAnt)
Return lRet
