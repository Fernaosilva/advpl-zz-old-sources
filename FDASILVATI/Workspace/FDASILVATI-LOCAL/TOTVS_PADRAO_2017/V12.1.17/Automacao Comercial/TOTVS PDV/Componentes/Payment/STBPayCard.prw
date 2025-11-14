#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STBPAYCARD.CH"

Static oRetTef	:= Nil
Static aIDTEF	:= {0,0}	//[1]ID Cartão Crédito(CC) [2]ID Cartão Débito(CD)

//-------------------------------------------------------------------
/*/{Protheus.doc} STBRetTef
Valida a transacao

@param   	oRetTran - Objeto de retorno da transacao TEF
@param   	oTEF20 - Objeto TEF
@author  	Varejo
@version 	P11.8
@since   	20/02/2013
@return  	lRet - Retorna se validou a transacao
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STBRetTef( oRetTran, oTEF20 )   
  
Local nPosAdmin	:= 1	// Posicao da administradora
Local lRetAux	:= .F.
Local lRet		:= .T.	// TODO: se .F., desfaz a transacao TEF
Local aAdmSel	:= {}	// Administradora financeira selecionada manualmente
Local aAuxAdmin	:= {}	// Administradoras financeiras filtradas pela forma de pagamento
Local aAdminDesc:= {}	// Administradoras financeiras selecionadas com base em duas descricao
Local aAdmin	:= {}
Local lSelAdm	:= ExistFunc("STICrdSlAdm")
Local cFirst	:= STFGetCfg("cIntegration", "DEFAULT")
Local lFirst	:= .F.
Local nParcs	:= 1
Local nAdmRet	:= 0	//quantidade adm fin retornadas automaticamente
Local nI		:= 0	//contador
Local nTamAECOD := TamSX3("AE_COD")[1]
Local nTamL4ADM := TamSX3("L4_ADMINIS")[1]

Default oRetTran:= Nil
Default oTEF20	:= Nil

lFirst := ValType(cFirst) = "C" .AND. cFirst == "FIRST"

 //Integração com o FIRST não necessita de adm financeira
If lSelAdm	   
	lSelAdm := !lFirst
EndIf

LjGrvLog(Nil, "Transação TEF bem sucedida: ", oRetTran:oRetorno:lTransOk)
//se a transação TEF foi bem sucedida
If oRetTran:oRetorno:lTransOk                                                       
	
	//quantidade de Administradoras Financeiras retornadas de forma automatica
	nAdmRet := Len(oRetTran:oRetorno:aAdmin)

	/*
	Se foi retornada uma UNICA administradora, houve sucesso na obtenção automatica,
	já se NENHUMA ou MAIS DE UMA administradora foi retornada, a administradora deve ser selecionada manualmente.
	*/
	If nAdmRet == 1
	
		oRetTran:oRetorno:cAdmFin := PadR( PadR(oRetTran:oRetorno:aAdmin[1][1], nTamAECOD) + " - " + oRetTran:oRetorno:aAdmin[1][7], nTamL4ADM )
		lRetAux := .T.
		
		LjGrvLog(Nil, "Adm.Fin. retornada automaticamente pelo Cod.SITEF: ", oRetTran:oRetorno:cAdmFin)

	Else

		If nAdmRet == 0
		
			LjGrvLog(Nil, "Nenhuma Adm.Fin. foi retornada pelo Cod.SITEF")
			
			//obtemos todas as administradoras financeiras cadastradas
			aAdmin := aClone( oTEF20:Administradoras() )
			
			//filtramos as Administradora pela forma de pagamento da transação TEF
			For nI := 1 to Len(aAdmin)
				If AllTrim(aAdmin[nI][2]) == AllTrim(oRetTran:cFormaPgto)
					aAdd( aAuxAdmin, aAdmin[nI] )
				EndIf
			Next

		ElseIf nAdmRet > 1
			LjGrvLog(Nil, "Foi retornado mais de uma Adm.Fin. pelo Cod.SITEF: ", oRetTran:oRetorno:aAdmin)
			
			//obtemos somente as administradoras retornadas automaticamente
			aAuxAdmin := oRetTran:oRetorno:aAdmin
		EndIf

		/*
		Buscamos a Adm.Fin. comparando sua descrição [AE_DESC ou MDE_DESC(se AE_ADMCART estiver preenchida)]
		com a descrição da bandeira obtida pelo HashTable do LOJA1926.
		Caso nenhuma administradora seja encontrado, a administradora (L4_ADMINIS) terá como prefixo a string "TEF: ", 
		assim essa venda não será processada pelo LjGrvBatch, até que esse campo seja ajustado (AE_COD + ' - ' + AE_DESC')
		*/
		If !lRetAux .AND. Len(aAuxAdmin) > 0
			
			//
			//Seleção da Administradora Financeira pela Descricao da Bandeira
			//
			LjGrvLog(Nil, "Busca pela Adm.Fin. usando a descrição da bandeira", oRetTran:oRetorno:cAdmFin)

			If oRetTran:oRetorno:nParcs > 0
				nParcs := oRetTran:oRetorno:nParcs
			EndIf
			LjGrvLog(Nil, "Quantidade de Parcelas: ", nParcs )

			/*
			Para os casos onde a busca pela administradora financeira nao foi feita pelo Cod. SITEF(MDE_CODSIT), 
			a busca será feita comparando a descrição da bandeira retornada com MDE_DESC(se AE_ADMCART prenchida)/AE_DESC,
			além de comparar se a parcela retornada esta no range de parcelas configurada da administrada
			*/
			While nPosAdmin > 0
				nPosAdmin := Ascan( aAuxAdmin, {|x| oRetTran:oRetorno:cAdmFin $ x[7] .AND. (nParcs >= x[4] .AND. nParcs <= x[5])}, nPosAdmin )		
				If nPosAdmin > 0
					Aadd( aAdminDesc, aAuxAdmin[nPosAdmin] )
					nPosAdmin++
				EndIf
			EndDo
			
			If Len(aAdminDesc) == 1
				oRetTran:oRetorno:cAdmFin := PadR( PadR(aAdminDesc[1][1], nTamAECOD) + " - " + aAdminDesc[1][7], nTamL4ADM )
				lRetAux := .T.

				LjGrvLog(Nil, "Adm.Fin. retornada automaticamente pela descrição da bandeira: ", oRetTran:oRetorno:cAdmFin)
			ElseIf Len(aAdminDesc) == 0
				LjGrvLog( Nil, "Adm.Fin. nao encontrada ou as parcelas configuradas nao condizem com a retornada" )
			Else
				//filtramos pelas administradoras que tem a mesma descricao, para que o usuario possa selecionar uma delas
				aAuxAdmin := aClone( aAdminDesc )

				LjGrvLog( Nil, "Retornado mais de uma Adm. Fin com a mesma descrição (AE_DESC/MDE_DESC)", aAdminDesc )
			EndIf


			//
			//Seleção Manual da Administradora Financeira
			//
			LjGrvLog(Nil, "Escolha manual da Adm.Fin.: ", lSelAdm )

			If !lRetAux .AND. lSelAdm

				aAdmSel := STICrdSlAdm( aAuxAdmin, oRetTran:nValor, oRetTran:cAdmFin )

				If Len(aAdmSel) == 1
					oRetTran:oRetorno:aAdmin := aClone(aAdmSel)
					oRetTran:oRetorno:cAdmFin := PadR( PadR(aAdmSel[1][1], nTamAECOD) + " - " + aAdmSel[1][7], nTamL4ADM )
					
					lRetAux := .T.

					LjGrvLog(Nil, "Adm.Fin. escolhida: ", aAdmSel[1][3])
				Else
					LjGrvLog(Nil, "Nenhuma Adm.Fin. escolhida" )
				EndIf

			EndIf
			
			If !lRetAux
				oRetTran:oRetorno:cAdmFin := "TEF: " + oRetTran:oRetorno:cAdmFin

				LjGrvLog(Nil, "Nenhuma Adm.Fin. foi utilizada, portanto sera gravado TEF: + descrição, para que a venda possa ser ajustada")
			EndIf

		Else
			oRetTran:oRetorno:cAdmFin := "TEF: " + oRetTran:oRetorno:cAdmFin

			LjGrvLog(Nil, "Nenhuma Adm.Fin. disponivel para busca, portanto sera gravado TEF: + descrição, para que a venda possa ser ajustada")
		EndIf

	EndIf

	oTEF20:Cupom():Inserir(	"V"	,;
							oRetTran:oRetorno:oViaCaixa,; 
							oRetTran:oRetorno:oViaCliente,; 
							"C",;
							oTEF20:Cartao():GetTotalizador(),; 
							oTEF20:Cartao():GetFormaPgto(oRetTran, oTEF20:Formas()),;
							oRetTran:nValor,; 
							1,;
							0,;
							oRetTran:oRetorno:nVlrSaque,;
							oRetTran:oRetorno:nVlrVndcDesc,;
							oRetTran:oRetorno:nVlrDescTEF )
   	
   	lRet 		:= .T.
	oRetTef 	:= oRetTran:oRetorno
	If ExistFunc("STIBlqTlTef")
		STIBlqTlTef()
	EndIf
	
Else
	lRet := .F.
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STBGetRetTef
Faz o retorno das variaveis do TEF

@param   	
@author  	Varejo
@version 	P11.8
@since   	20/02/2013
@return  	oRetTef - Retorno do TEF com a transacao
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBGetRetTef()
Return oRetTef


//-------------------------------------------------------------------
/*/{Protheus.doc} STBSetRetTef
Limpa o array de retorno do TEF

@param   	lCancTrs - Cancela a transacoa TEF
@author  	Varejo
@version 	P11.8
@since   	20/02/2013
@return  lRet - Retorna se executou corretamente  	
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBSetRetTef(lCancTrs)

Local oTEF20			:= Nil									// Objeto TEF

Default lCancTrs := .F.

/*/
	Se cancelar a transação, Desfaz Transação TEF
/*/
If lCancTrs
	oTEF20 := STBGetTef()
	If ValType(oTEF20) == 'O'
		oTEF20:Desfazer()   
	EndIf
EndIf	

If oRetTef <> Nil
	FreeObj(oRetTef)
EndIf

Return .T.


//------------------------------------------------------------
/*/{Protheus.doc} STBSetIdTF
Controla os contadores dos IDs de cartões,
alimentando o array estatico aIDTEF

@param   	cTipoTEF - tipo do cartão (CC/CD)
@author  	Varejo
@version 	P11.8
@since   	11/08/2015
@return  	Nil  	
@obs     	Se passar cTipoTEF em branco, ele reseta todos IDs
/*/
//------------------------------------------------------------
Function STBSetIdTF(cTipoTEF)

Default cTipoTEF := ""

If cTipoTEF == "CC"
	aIDTEF[1] += 1
ElseIf cTipoTEF == "CD"
	aIDTEF[2] += 1
Else
	aIDTEF[1] := 0
	aIDTEF[2] := 0
EndIf

Return Nil


//-------------------------------------------------
/*/{Protheus.doc} STBGetIdTF
Retorna o ID atual do tipo de cartão requisitado

@param   	cTipoTEF - tipo do cartão (CC/CD)
@author  	Varejo
@version 	P11.8
@since   	11/08/2015
@return  	nIDTEF - ID atual do Cartão  	

/*/
//-------------------------------------------------
Function STBGetIdTF(cTipoTEF)

Local nIDTEF := 0

Default cTipoTEF := ""

If cTipoTEF == "CC"
	nIDTEF := aIDTEF[1]
ElseIf cTipoTEF == "CD"
	nIDTEF := aIDTEF[2]
EndIf

Return nIDTEF
