#include "FiveWin.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ MTA410T  บ Autor ณ Thiago Barreto     บ Data ณ  20/03/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ P.E. Apos Confirmacao da Incl e Alt e Liberacao do Pedido  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especกfico Hilti do Brasil                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณ Joao Marcelo - BI - Workflow em 29-10-02                   บฑฑ
ฑฑบ          ณ Felipe Fernandes - Geracao do Template em 05/03/03.        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function MTA410T()
Local caUser := RetCodUsr()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณO comando abaixo faz a verificacao se o template tem autorizacao para funcionar.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//CHKTEMPLATE("VIAC") 
ConOut(FunName())
IF FUNNAME() <> 'TECA450'
	                            
	ConOut("Entrando no PE T_MTA410T")
	_aAreaSC5 	:= GetArea("SC5")
	
	IF INCLUI
		DBSelectArea("SC5")
		RECLOCK("SC5",.F.)
		SC5->C5_USER 	:= caUser
		MSUnlock()
	ENDIF
	
	//------------- LOCALIZA NO ARQUIVO DE USUARIOS DE VENDAS SE O USUARIO ESTA CADASTRADO OU SE Hม GRUPO DE APROVADOR
	DBSelectArea("SY1")
	DBSetOrder(3)
	MSSeek(xFilial("SY1")+caUser)
	
	IF !EMPTY(SY1->Y1_APCRED)
		_cHoraLib	:= Time()
		
		_nTotal		:= 0
		
		DbSelectArea("SC9")
		aAliasSC9	:= GetArea()
		DbSetOrder(1)
		If MSSeek(xFilial("SC9")+SC5->C5_NUM,.t.)
			lCredito	:= .F.
			
			While !SC9->(Eof()) .And. xFilial("SC9") == SC9->C9_FILIAL .AND. SC5->C5_NUM == SC9->C9_PEDIDO
				IF !EMPTY(SC9->C9_WFID)	 // SE HOUVER UM PROCESSO DE WORKFLOW
					WFKillProcess(SC9->C9_WFID)
				ENDIF
				
				RecLock("SC9",.F.)
				SC9->C9_APCRED 	:= SY1->Y1_APCRED
				SC9->C9_HORALIB := _cHoraLib
				SC9->C9_WF		:= ""
				SC9->C9_WFID	:= ""
				MsUnlock()
				
				_nTotal		+= (SC9->C9_QTDLIB * SC9->C9_PRCVEN)
				
				_lCredito 	:= IIF(!SC9->C9_BLCRED=='  '.And.SC9->C9_BLCRED<>'10', .T., .F.)
				
				SC9->(DBSKIP())
			EndDo
			ConOut("Analisando Credito")
			IF _lCredito   // AC-Aprovacao de Credito - Utiliza o estorno (codigo 5) para incluir automaticamente, se existir deleta o registro
			    ConOut("Gerando SCR")
				lEstorno  := MaAlcDoc({SC5->C5_NUM,"AC",_nTotal,,,SY1->Y1_APCRED,,SC5->C5_MOEDA,SC5->C5_TXMOEDA,SC5->C5_EMISSAO},dDataBase,5)
			ENDIF
		ENDIF
		RestArea(aAliasSC9)
	ELSE
		Aviso("Atencao!","Seu login NAO ESTA incluido no cadastro de Usuarios de Vendas,"+ CHR(13)+"por esse motivo este pedido nao sera aprovado via WORKFLOW"+CHr(13)+"Solicite o cadastro ao Administrador e altere novamente este pedido",{"Ok"},2)
	EndIf
	
	RestArea( _aAreaSC5 )
EndIf

Return
