#INCLUDE "AP5MAIL.CH"
#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE 'TOPConn.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWCOMMAND.CH"
#INCLUDE "FILEIO.CH"

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : F0100106
// Param         : uParam
// Return        : NIL
// Ponto Entrada :
// Obs           : Observacoes cDoc,cSerie,cCodigo,cLoja,oXml
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 12/05/15 | eduardo.hubsch    | Realiza a validação do XML                  | 365934
//          | TOTVS             |                                             |
// ---------+-------------------+---------------------------------------------+---------------
// 06/10/17 | Amanda Silva      | Ajuste na validacao de fornecedor e pedido  | 369075
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
User Function F0100106()
	Local aArea		:= GetArea()
	Local aAreaSA1	:= SA1->(GetArea())
	Local aAreaSA2	:= SA2->(GetArea())
	Local aAreaSC7	:= SC7->(GetArea())
	Local aAreaAIC	:= AIC->(GetArea())
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local cDoc		:= PARAMIXB[1]
	Local cSerie	:= PARAMIXB[2]
	Local cCodigo	:= SDS->DS_FORNEC
	Local cLoja		:= SDS->DS_LOJA
	Local oXML		:= PARAMIXB[5]
	Local cPed		:= ''
	Local cItem		:= ""
	Local cProd		:= ""
	Local cGRPPrd	:= ""
	Local nVlrPC	:= 0
	Local nPerTol	:= 0
	Local nPrcUnit	:= 0
	Local nX		:= 0
	Local nY		:= 0
	Local nVlrXML	:= 0
	Local lFornHml	:= .F.
	Local lEmprFil	:= .F.
	Local lCont		:= .T.
	Local cTexto	:= ""
	Local nItens	:= 0
	Local lDupl 	:= .T.
	Local lPC		:= .T.
	Local cNomeFor	:= ""
	Local cPara		:= ""
	Local cAssunto	:= ""
	Local lToler	:= GetMV("FS_TOLER", .T., .F.)

	lEmprFil	:= FWxFilial() $ GetMV("FS_EMPRFIL") //verifica se a empresa e filial esta habilitada para a operação
	If SDS->DS_TIPO $ "DB" //faz a verificação se o fornecedor é homologado
		lFornHml := Posicione("SA1",1,xFilial("SA1")+cCodigo+cLoja,"A1_XHOMOLO") == '1'
	Else
		lFornHml := Posicione("SA2",1,xFilial("SA2")+cCodigo+cLoja,"A2_XHOMOLO") == '1'
	EndIf

	If lEmprFil .And. lFornHml .And. SDS->DS_TIPO == 'N'
		If !(ValType(XmlChildEx(oXML:_INFNFE,"_COBR")) == "O") .OR.;
			!(ValType(XmlChildEx(oXML:_INFNFE:_COBR, "_DUP")) $ "AO")
			lDupl := .F.
		EndIf
		DBSelectArea("SDT")
		SDT->(DBSetOrder(1))
		SDT->(MSSeek(FWxFilial("SDT") + SDS->DS_CNPJ + SDS->DS_FORNEC + SDS->DS_LOJA + SDS->DS_DOC + SDS->DS_SERIE))
		While ! SDT->(EOF()) .And. SDT->DT_FORNEC == SDS->DS_FORNEC .And. SDT->DT_LOJA == SDS->DS_LOJA .And.;
				SDT->DT_DOC == SDS->DS_DOC .And. SDT->DT_SERIE == SDS->DS_SERIE
			If Empty(SDT->DT_PEDIDO) .OR. Empty(SDT->DT_ITEMPC)
				lPC := .F.
			Else
				DBSelectArea("SC7")
				SC7->(DBSetorder(1))
				If (!Empty(SDT->DT_PEDIDO) .And. !Empty(SDT->DT_ITEMPC)) .And. SC7->(MSSeek(FWxFilial("SC7")+ SDT->(DT_PEDIDO + DT_ITEMPC) ))
					If SC7->C7_FORNECE == SDT->DT_FORNEC .And. SC7->C7_LOJA == SDT->DT_LOJA .And.;
								SC7->C7_PRODUTO == SDT->DT_COD .And.;
								(SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA) > 0 .And.;
								SC7->C7_ENCER != "E" .And. SC7->C7_RESIDUO != "S" .And.;
								((SuperGetMV("MV_RESTNFE") == "S" .And. SC7->C7_CONAPRO <> 'B') .Or.;
								(SuperGetMV("MV_RESTNFE") <> "S"))
						nVlrXML := SDT->DT_VUNIT
						If SC7->C7_MOEDA == 1
							nVlrPC	:= SC7->C7_PRECO
						Else
							nVlrPC	:= SC7->C7_PRECO * SC7->C7_TXMOEDA
						EndIf
						If SC7->C7_FORNECE <> SDT->DT_FORNEC .OR. SC7->C7_LOJA <> SDT->DT_LOJA // Amanda Silva - 05/10/17
							cAssunto := "Fornecedor informado no XML não confere com o do pedido de compras " + FWxFilial("SC7")
							GrvIncons(cAssunto)
							lCont := .F.
							Exit
						EndIf
						If nVlrPC <> nVlrXML
							If lToler
								cGRPPrd	:= Posicione("SB1", 1, FWxFilial("SB1")+ SDT->DT_COD, "B1_GRUPO")
								DBSelectArea("AIC")
								AIC->(DBSetOrder(2))
								If AIC->(MSSeek(FWxFilial("AIC")+ SDS->DS_FORNEC + SDS->DS_LOJA + SDT->DT_COD + cGRPPrd))
									nPerTol := AIC->AIC_PPRECO
								ElseIf AIC->(MSSeek(FWxFilial("AIC")+ SDS->DS_FORNEC + SDS->DS_LOJA + SDT->DT_COD))
									nPerTol := AIC->AIC_PPRECO
								ElseIf AIC->(MSSeek(FWxFilial("AIC")+ SDS->DS_FORNEC + SDS->DS_LOJA))
									nPerTol := AIC->AIC_PPRECO
								Else	//não tem tolerancia cadastrada
									lCont	:= .F.
								EndIf
								If (Abs(nVlrPC/nVlrXML-1) * 100) > nPerTol
									lCont	:= .F.
									cAssunto := "Divergência entre preço unitário do XML e do PC acima da tolerância permitida"
									GrvIncons(cAssunto)
									Exit
								Else
									RecLock("SDT", .F.)
										SDT->DT_XVLRDIV := nVlrPC - nVlrXML
									SDT->(MsUnlock())
								EndIf
							EndIf
						EndIf
					Else //não esta liberado
						lCont := .F.
						cAssunto := "Pedido de compras não aprovado ou com saldo indisponível"
						GrvIncons(cAssunto)
						Exit
					EndIf
				Else
					lCont := .F.
					GrvIncons("Pedido de compras e/ou item de compras não encontrado")
					Exit
				EndIf
			Endif
			SDT->(DBSkip())
		EndDo
		If !lCont .And. !Empty(cAssunto)
			cNomeFor	:= Posicione("SA2", 2, FWxFilial("SA2") + cCodigo + cLoja, "A2_NOME")
			cTexto 		:= SetMailTXT("1", {SC7->C7_NUM, cCodigo, cLoja, cNomeFor })
			cPara 		:= Posicione("SY1", 2, FWxFilial("SY1") + SC7->C7_A_COMP, "Y1_EMAIL")
			ConOut("","[F0100106] - " + Time()  +  " - ENVIANDO EMAIL","")
			ConOut("","[F0100106] - " + Time()  + " " + cAssunto,"")
			EnvMail(cPara,cAssunto,cTexto)
		EndIf
		If !lPc
			lCont := .F.
			GrvIncons("Não foi informado o pedido de compras ou o item")
		EndIf
	EndIf

	If lEmprFil .And. lFornHml .And. (lPc .Or. lDupl) .And. Empty(SDS->DS_XANDAM)
		DBSelectArea("SDS")
		Reclock("SDS", .F.)
			If lCont
				SDS->DS_XANDAM	:= '2'
				SDS->DS_XINCONS	:= "N"
			Else
				ConOut("","[F0100106] - " + Time()  +  " - GRAVANDO INCONSISTENCIA NA SDS","")
				SDS->DS_XANDAM := '1'
				SDS->DS_XINCONS	:= "S"
			EndIf
		SDS->(MsUnlock())
		If lCont .And. SDS->DS_TIPO == 'N'   //envia email para o fornecedor informando que pode efetuar a entrega
			cNomeFor:= Posicione("SA2", 1, FWXFilial("SA2")+ cCodigo + cLoja, "A2_NOME")
			cPara	:= Posicione("SA2", 1, FWXFilial("SA2")+ cCodigo + cLoja, "A2_EMAIL")
			cTexto := SetMailTXT("2", {cNomeFor, SDS->DS_CHAVENF})
			ConOut("","[F0100106] - " + Time()  +  " - ENVIA EMAIL PARA O FORNECEDOR","")
			EnvMail(cPara,cAssunto,cTexto)
		EndIf
	EndIf

	RestArea(aAreaSDT)
	RestArea(aAreaSDS)
	RestArea(aAreaAIC)
	RestArea(aAreaSC7)
	RestArea(aAreaSA2)
	RestArea(aAreaSA1)
	RestArea(aArea)

Return nil



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : GrvIncons
// Param         : cMotivo
// Return        : nil
// Ponto Entrada :
// Obs           : Observacoes cDoc,cSerie,cCodigo,cLoja,oXml
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 20/05/15 | eduardo.hubsch    | Realiza a gravação de inconsistencia        | 365934
//          | TOTVS             | na tabela de log do totvs colaboracao       |
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function GrvIncons(cMotivo)
	Local aArea	:= GetARea()
	ConOut("","[F0100106] - " + Time()  +  " - GRAVA INCONSISTENCIA NA ZA1","")
	Begin transaction
	RecLock("ZA1", .T.)
		ZA1->ZA1_FILIAL	:= FWXFilial("ZA1")
		ZA1->ZA1_CHAVE	:= SDS->DS_CHAVENF
		ZA1->ZA1_NUMNF	:= SDS->DS_DOC
		ZA1->ZA1_SERNF	:= SDS->DS_SERIE
		ZA1->ZA1_USR	:= PswRet(1)[1][1]
		ZA1->ZA1_NMUSR	:= PswRet(1)[1][2]
		ZA1->ZA1_DATA	:= Date()
		ZA1->ZA1_HORA	:= Subst(Time(), 1, 5)
		ZA1->ZA1_SIT	:= "1"
		ZA1->ZA1_MOTIVO	:= cMotivo
	ZA1->(MsUnlock())
	End Transaction
	RestArea(aArea)
Return Nil



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : SetMailTXT
// Param         : cTipo, aDados
// Return        : cRet
// Ponto Entrada :
// Obs           :
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 16/06/15 | eduardo.hubsch    | Realiza a criação do html para envio de     | 365934
//          | TOTVS             | email                                       |
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function SetMailTXT(cTipo, aDados)
	Local cRet	:= ""

	cRet := '<html><head><meta charset="UTF-8"></head><body>'

	If cTipo == "1"
		cRet += 'O pedido de compra n&uacutemero ' + aDados[1] + ' do fornecedor ' + aDados[2] + ' ' + aDados[3] + ' ' +  aDados[4]
		cRet += '<BR>possui diverg&ecircncia com a Nota Fiscal recebida via XML, favor verificar.'
	ElseIf cTipo == "2"
		cRet += 'Caro ' + aDados[1] + '<BR>'
		cRet += 'O XML cuja chave &eacute '+ aDados[2] + ' foi validado com sucesso. A Crown ficar&aacute no aguardo da mercadoria.'
	EndIf

	cRet += '</body></html>'

Return cRet



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : EnvMail
// Param         : cPara,cAssunto,cTexto
// Return        :
// Ponto Entrada :
// Obs           :
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 20/05/15 | eduardo.hubsch    | Realiza o envio de email                    | 365934
//          | TOTVS             |                                             |
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function EnvMail(cPara,cAssunto,cTexto)

	Local lOk           := .F.
	Local cErrorMsg		:= ""
	Local cDe        	:= GETMV("MV_EMCONTA")
	Private cAccount  	:= GETMV("MV_EMCONTA")
	Private cMailServer := GETMV("MV_RELSERV")
	Private cPassword  	:= GETMV("MV_EMSENHA")

	CONNECT SMTP SERVER cMailServer ACCOUNT cAccount PASSWORD cPassword RESULT lOk
	If lOk
		 If ! MailAuth(cAccount,cPassword)
			  Get Mail Error cErrorMsg
			  Conout("Error: "+cErrorMsg)
			  Disconnect Smtp Server Result lOk
			  If !lOk
				   Get Mail Error cErrorMsg
				   Conout("Error: "+cErrorMsg)
			  EndIf
			  Return
		 EndIf
		 Send Mail From cAccount To cPara BCC "" Subject cAssunto Body cTexto Result lOk
		 If ! lOk
			  Get Mail Error cErrorMsg
			  Conout("Error: "+cErrorMsg)
		 EndIf
	Else
		 Get Mail Error cErrorMsg
		 Conout("Error: "+cErrorMsg)
	EndIf
	Disconnect Smtp Server

Return