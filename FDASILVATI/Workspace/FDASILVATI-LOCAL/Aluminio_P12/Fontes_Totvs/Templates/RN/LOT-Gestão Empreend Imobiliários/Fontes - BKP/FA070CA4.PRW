#Include "Rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA070CA4  ºAutor  ³ Marcel Yamamoto    º Data ³  07/05/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se no momento do cancelamento do titulo, ja exis- º±±
±±º          ³ tem baixas de pagamento aos participantes.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRotina    ³ FINA070 - Baixa a Receber                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Cia City de Desenvolvimento                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function FA070CA4()

Local _aArea		:=	GetArea()
Local _lRet			:= .T.
Local _cNumTit		:=	SE1->E1_NUM
//Local _cPrefixo		:=	SE1->E1_PREFIXO
Local _cParcela		:=	SE1->E1_PARCELA
Local _lMulta 		:= .F.
Local _cSequencia	:= Space(02)
Local _lParticip 	:= .F.
Local _nQtdMulta := 0

// Variaveis utilizadas na atualizacao dos campos especificos E5 para o registro de estorno TIPODOC = 'ES'
Public _nEsE5_PREFIXO := SE5->E5_PREFIXO 
Public _nEsE5_NUMERO  := SE5->E5_NUMERO  
Public _nEsE5_PARCELA := SE5->E5_PARCELA 
Public _nEsE5_CLIFOR  := SE5->E5_CLIFOR  
Public _nEsE5_LOJA    := SE5->E5_LOJA    
Public _nEsE5_SEQ     := SE5->E5_SEQ     

// Verifica se a parcela nao foi renegociada por Aditivo
_cQry := "SELECT LF7_VALOR, LF7_VLRENE"
_cQry += " FROM "+RetSqlName("LEB")+" EB "+RetSqlName("LF7")+" F7"
_cQry += " WHERE EB.D_E_L_E_T_ <> '*' AND EB.LEB_FILIAL = '"+xFilial("LEB")+"'"
_cQry += " AND EB.LEB_CONTRA = '"+_cNumTit+"'"
_cQry += " AND Z7.D_E_L_E_T_ <> '*' AND Z7.LF7_FILIAL = '"+xFilial("LF7")+"'"
_cQry += " AND Z7.LF7_PROPOS = EB.LEF_PROPOS"
_cQry += " AND Z7.LF7_PARCEL = '"+_cParcela+"'"

_cQry := ChangeQuery(_cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB1", .F., .T.)

TRB1->(DbGoTop())
if !TRB1->(Eof())                                                         			

	if TRB1->LF7_VALOR = 0
   		Aviso("Atencao", "Parcela Totalmente Renegociada. Não será possével cancelar a baixa!", {"Ok"} )	
	   _lRet := .F.
	
	Elseif TRB1->LF7_VALOR > 0	.AND. TRB1->LF7_VLRENE > 0
		If !MsgYesNo("Muita Atenção. Parcela parcialmente baixada por Renegociação, certifique-se de que você não esta cancelando o valor renegociado da parcela!","Confirmação")	
		   _lRet := .F.    
	    EndIf	
	EndIf
		
EndIf

TRB1->(DbCloseArea())


// Verifica o Status do Contrato
dbSelectArea("LEB")
dbSetOrder(2)
dbSeek(xFilial("LEB") + _cNumTit )

If LEB->LEB_STATUS == "5"
	If !MsgYesNo("Contrato ENCERRADO, o cancelamento desta baixa, reabrira o contrato. Confirma assim mesmo ?","Confirmação")	
	   _lRet := .F.    
    EndIf
    
ElseIf LEB->LEB_STATUS == "6"
   	Aviso("Atencao", "Contrato CANCELADO, nao sera possivel cancelar a baixa!", {"Ok"} )	
   _lRet := .F.
Endif 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Proibe o cancelamento de baixas anteriores a ultima baixa ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if _lRet
	If SE5->E5_DATA < SE1->E1_BAIXA
		MsgInfo("Existem baixas posterior a " + Subs(cListBox,36,8))
		Return(.F.)	
	Else
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existem titulos no contas a pagar, para os participantes ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SE5")

		dbSelectArea("SE2")
		SE2->(DbOrderNickName("TPL1"))		//dbSetOrder(12)
		If dbSeek(xFilial("SE2") + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA + SE5->E5_SEQ )
			
			Do While SE5->E5_PREFIXO == SE2->E2_PREFIXO .AND. SE5->E5_NUMERO == SE2->E2_CYNUM .AND. ;
				SE5->E5_PARCELA == SE2->E2_CYPARC .AND. SE5->E5_SEQ == SE2->E2_CYSEQUE .and. !SE2->(Eof())
				
				If !Empty(SE2->E2_BAIXA) // Titulo Baixado
					_lRet	:=	.F.
					Exit
				Else
					_lRet	:=	.T.
				EndIf
				SE2->(dbSkip())
			EndDo
		EndIf
		
		RestArea(_aArea)
		
		If _lRet = .F.  	// Existem titulos baixados no SE2 para os participantes.
			MsgBox("Existem pagamentos para esse título","Atenção!!!", "INFO")
		Else
			
			RecLock("SE5",.F.)        	// Grava flag na baixa cancelada.
			SE5->E5_CYESTOR	:=	"S"		// Esta posicionada no SE5 na baixa cancelada, do E5_TIPODOC = "VL"
			SE5->(MsUnLock())
			
			dbSelectArea("SE5")
			dbSetOrder(7)
			dbSeek(xFilial("SE5") + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO + SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_CYSEQUE )
			
			dbSelectArea("LEB")			// Contratos de Vendas - Cabecalho
			dbSetOrder(2)
			dbSeek(xFilial("LEB") + _cNumTit )
			
			dbSelectArea("LEC") 		// Contratos de Vendas - Itens
			dbSetOrder(1)
			dbSeek(xFilial("LEC") + LEB->LEB_PROPOS )
			Do While LEB->LEB_PROPOS == LEC->LEC_PROPOS .and. !LEC->(Eof())
				
				dbSelectArea("LE8")    // Cadastro de Imoveis
				dbSetOrder(1)
				dbSeek(xFilial("LE8") + LEC->LEC_IMOVEL )
				
				_lParticip := .F.
				
				dbSelectArea("LE7")    // Cadastro de Participantes.
				dbSetOrder(1)
				dbSeek(xFilial("LE7") + LE8->LE8_PARTRE )
				Do While LE7->LE7_GRUPO == LE8->LE8_PARTRE .and. !LE7->(Eof())
				
					_lParticip := .T.	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Exclui titulos do Contas a Pagar da empresa corrente				  ³
					//³ Exclui titulos do Contas a Receber das empresas que sao participantes ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					dbSelectArea("SE2")
					SE2->(DbOrderNickName("TPL1"))			//dbSetOrder(12)
					dbSeek(xFilial("SE2") + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA + SE5->E5_SEQ )
   		             _nRecSE2    := SE2->(Recno())                				
					_aAreaSE2	:=	GetArea()
					
					Do While SE5->E5_PREFIXO == SE2->E2_PREFIXO .AND. SE5->E5_NUMERO == SE2->E2_CYNUM .AND. ;
						SE5->E5_PARCELA == SE2->E2_CYPARC .AND. SE5->E5_SEQ == SE2->E2_CYSEQUE .and. !SE2->(Eof())
						
						If !Empty(LE7->LE7_EMPRES)
							cQry := "DELETE FROM SE1"+LE7->LE7_EMPRES+"0"
							cQry += " WHERE E1_PREFIXO = '"+SE2->E2_PREFIXO+"'"
							cQry += " AND E1_NUM = '"+SE2->E2_NUM+"'"
							cQry += " AND E1_PARCELA = '"+SE2->E2_PARCELA+"'"
							cQry += " AND E1_CYSEQUE = '"+SE2->E2_CYSEQUE+"'"
							_cQuery	:= FCreate("ExcQrySE1.Txt")
							FWrite(_cQuery,cQry)
							FClose(_cQuery)
							TCSQLExec(cQry)
							TCSQLEXEC("commit")
							SE1->(MsUnLock())
						EndIf
						SE2->(dbSkip())
					EndDo
					LE7->(dbSkip())
				EndDo
				
				If _lParticip             
					SE2->(DbGoto(_nRecSE2))
//					RestArea(_aAreaSE2)
					Do While SE5->E5_PREFIXO == SE2->E2_PREFIXO .AND. SE5->E5_NUMERO == SE2->E2_CYNUM .AND. ;
						SE5->E5_PARCELA == SE2->E2_CYPARC .AND. SE5->E5_SEQ == SE2->E2_CYSEQUE .and. !SE2->(Eof())
						RecLock("SE2",.F.)
						SE2->(DbDelete())
						SE2->(MsUnLock())
						SE2->(dbSkip())
					EndDo
				EndIf
				LEC->(dbSkip())
			EndDo
		EndIf
		RestArea(_aArea)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe multa para o titulo a receber, para tirar a flag  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_nQtdMulta := 0
		dbSelectArea("SE5")
		dbSetOrder(2)
		If dbSeek(xFilial("SE5") + "MT" + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO)
			Do While SE5->E5_FILIAL == xFilial("SE5") .And. SE5->E5_TIPODOC == "MT" .AND. SE5->E5_PREFIXO == SE1->E1_PREFIXO .AND. SE5->E5_NUMERO == SE1->E1_NUM .AND. SE5->E5_PARCELA == SE1->E1_PARCELA .AND. SE5->E5_TIPO == SE1->E1_TIPO .AND. !SE5->(Eof())
           	 	if SE5->E5_CLIFOR == SE1->E1_CLIENTE .AND. SE5->E5_LOJA == SE1->E1_LOJA .AND. SE5->E5_SITUACA == " "
					_nQtdMulta += 1
				EndIf
				SE5->(DbSkip())
			EndDo
		EndIf
		if _nQtdMulta < 2
			_lMulta	:=	.T.
		EndIf
		
		dbSelectArea("SE2")
		SE2->(DbOrderNickName("TPL1"))			//dbSetOrder(12)
		dbSeek(xFilial("SE2") + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA )
		Do While SE1->E1_PREFIXO == SE2->E2_PREFIXO .And. SE1->E1_NUM == SE2->E2_CYNUM ;
			.And. SE1->E1_PARCELA == SE2->E2_CYPARC
			_cSequencia	:=	SE2->E2_CYSEQUE
			SE2->(dbSkip())
		EndDo
	
		RecLock("SE1",.F.)
		SE1->E1_CYFLPEN		:=	Iif(_lMulta = .T. .AND. !Empty(SE1->E1_CYFLPEN)," ",SE1->E1_CYFLPEN )
		SE1->E1_CYSEQUE		:=	_cSequencia
		MsUnLock()
	
	EndIf

EndIf
             
// Volta o status do contrato
If _lRet
   dbSelectArea("LEB")
   dbSetOrder(2)
   dbSeek(xFilial("LEB") + _cNumTit )

   If LEB->LEB_STATUS == "5"
      T_StatusProposta(LEB->LEB_PROPOS,"3")
   Endif 
Endif

RestArea(_aArea)

Return(_lRet)
